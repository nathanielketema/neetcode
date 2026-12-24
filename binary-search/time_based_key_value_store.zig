const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;
const Allocator = std.mem.Allocator;

const TimeMap = struct {
    storage: std.array_hash_map.String(std.ArrayList(@Tuple(&.{ []const u8, u32 }))),
    arena: Allocator,

    fn init(arena: Allocator) TimeMap {
        return .{
            .storage = .empty,
            .arena = arena,
        };
    }

    fn set(tm: *TimeMap, key: []const u8, value: []const u8, timestamp: u32) !void {
        const key_duped = try tm.arena.dupe(u8, key);
        const value_duped = try tm.arena.dupe(u8, value);

        const result = try tm.storage.getOrPut(tm.arena, key_duped);
        if (result.found_existing) {
            try result.value_ptr.append(tm.arena, .{ value_duped, timestamp });
        } else {
            result.value_ptr.* = .empty;
            try result.value_ptr.append(tm.arena, .{ value_duped, timestamp });
        }
    }

    fn get(tm: *const TimeMap, key: []const u8, timestamp: u32) []const u8 {
        const result = tm.storage.get(key) orelse return "";

        var lhs: usize = 0;
        var rhs: usize = result.items.len - 1;
        while (lhs < rhs) {
            const mid = lhs + (rhs - lhs) / 2;
            if (timestamp <= result.items[mid][1]) {
                rhs = mid;
            } else lhs = mid + 1;
        }
        return result.items[lhs][0];
    }
};

test {
    var arena_instance: std.heap.ArenaAllocator = .init(testing.allocator);
    defer arena_instance.deinit();
    const arena = arena_instance.allocator();

    var tm: TimeMap = .init(arena);
    try testing.expectEqualSlices(u8, "", tm.get("alice", 1));
    try tm.set("alice", "happy", 1);
    try testing.expectEqualSlices(u8, "happy", tm.get("alice", 1));
    try testing.expectEqualSlices(u8, "happy", tm.get("alice", 2));

    try tm.set("alice", "sad", 3);
    try testing.expectEqualSlices(u8, "sad", tm.get("alice", 3));
}
