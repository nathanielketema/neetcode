const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;
const Allocator = std.mem.Allocator;

const lru_cache_capacity_max = 3000;

const Key = u32;
const Value = u32;

pub const LRUCache = struct {
    cache: std.AutoHashMap(Key, Node),
    nodes: []Node.Data,
    count: u32,
    free: Node = .invalid,
    lru: Node = .invalid,
    mru: Node = .invalid,

    const Node = enum(Key) {
        invalid = std.math.maxInt(Key),
        _,

        const Data = struct {
            key: Key,
            val: Value,
            nxt: Node = .invalid,
            prv: Node = .invalid,
        };
    };

    pub fn init(gpa: Allocator, capacity: u32) !LRUCache {
        assert(capacity > 0);
        assert(capacity <= lru_cache_capacity_max);
        var cache: std.AutoHashMap(Key, Node) = .init(gpa);
        errdefer cache.deinit();
        try cache.ensureTotalCapacity(capacity);

        const nodes = try gpa.alloc(Node.Data, capacity);
        errdefer gpa.free(nodes);
        return .{
            .cache = cache,
            .nodes = nodes,
            .count = 0,
        };
    }

    pub fn deinit(lru: *LRUCache, gpa: Allocator) void {
        lru.cache.deinit();
        gpa.free(lru.nodes);
        lru.* = undefined;
    }

    // O(1)
    // Returns value else -1
    pub fn get(lru: *LRUCache, key: Key) i64 {
        if (lru.cache.get(key)) |value| {
            lru.detach(value);
            lru.update_mru(value);
            return @intCast(lru.get_data(value).val);
        }
        return -1;
    }

    // O(1)
    // Updates value if key exists else
    // add the new pair to cache
    // - If capacity is reached, remove the least
    //   recently used key
    pub fn put(lru: *LRUCache, key: Key, value: Value) void {
        if (lru.cache.get(key)) |val| {
            lru.get_data(val).val = value;
            lru.detach(val);
            lru.update_mru(val);
            return;
        }

        // Evict the least recently used entry if full.
        if (lru.count == lru.nodes.len) lru.evict(lru.lru);

        const node = lru.new_node(.{ .key = key, .val = value });
        lru.cache.putAssumeCapacity(key, node);
        lru.update_mru(node);
    }

    fn get_data(lru: *LRUCache, node: Node) *Node.Data {
        assert(@backingInt(node) < lru.nodes.len);
        return &lru.nodes[@backingInt(node)];
    }

    fn new_node(lru: *LRUCache, node: Node.Data) Node {
        assert(lru.count < lru.nodes.len);

        if (lru.free != .invalid) {
            const index = lru.free;
            lru.free = lru.get_data(index).nxt;
            lru.nodes[@backingInt(index)] = node;
            lru.count += 1;
            return index;
        }

        const index: Node = @fromBackingInt(lru.count);
        lru.nodes[@backingInt(index)] = node;
        lru.count += 1;
        return index;
    }

    fn detach(lru: *LRUCache, node: Node) void {
        const data = lru.get_data(node);
        if (data.prv != .invalid) {
            lru.get_data(data.prv).nxt = data.nxt;
        } else lru.lru = data.nxt;

        if (data.nxt != .invalid) {
            lru.get_data(data.nxt).prv = data.prv;
        } else lru.mru = data.prv;

        data.prv = .invalid;
        data.nxt = .invalid;
    }

    // Append to the most recently used end.
    fn update_mru(lru: *LRUCache, node: Node) void {
        const data = lru.get_data(node);
        data.prv = lru.mru;
        data.nxt = .invalid;

        if (lru.mru != .invalid) {
            lru.get_data(lru.mru).nxt = node;
        } else lru.lru = node;

        lru.mru = node;
    }

    fn evict(lru: *LRUCache, node: Node) void {
        lru.detach(node);
        const removed = lru.cache.remove(lru.get_data(node).key);
        assert(removed);
        lru.get_data(node).nxt = lru.free;
        lru.free = node;
        lru.count -= 1;
    }
};

test {
    var lru_cache: LRUCache = try .init(testing.allocator, 2);
    defer lru_cache.deinit(testing.allocator);

    lru_cache.put(1, 10);
    try testing.expectEqual(10, lru_cache.get(1));
    lru_cache.put(2, 20);
    lru_cache.put(3, 30);
    try testing.expectEqual(20, lru_cache.get(2));
    try testing.expectEqual(-1, lru_cache.get(1));
}
