const std = @import("std");
const testing = std.testing;
const Allocator = std.mem.Allocator;

const Tuple = @Tuple(&.{ i64, ?usize });

const Node = struct {
    val: i64,
    next: ?*Node = null,
    random: ?*Node = null,

    fn build(arena: Allocator, input: []const Tuple) ![]*Node {
        const nodes = try arena.alloc(*Node, input.len);

        for (input, 0..) |item, index| {
            nodes[index] = try arena.create(Node);
            nodes[index].* = .{ .val = item[0] };
        }

        for (input, 0..) |item, index| {
            if (index + 1 < input.len) nodes[index].next = nodes[index + 1];
            nodes[index].random = if (item[1]) |random| nodes[random] else null;
        }

        return nodes;
    }
};

const Solution = struct {
    fn copy_random_list(arena: Allocator, input: []const Tuple) ![]const Tuple {
        if (input.len == 0) return &.{};

        const nodes = try Node.build(arena, input);
        const head = nodes[0];

        var old_to_new: std.AutoHashMap(*Node, *Node) = .init(arena);
        defer old_to_new.deinit();

        var current: ?*Node = head;
        while (current) |curr| {
            const copy = try arena.create(Node);
            copy.* = .{ .val = curr.val };
            try old_to_new.put(curr, copy);
            current = curr.next;
        }

        current = head;
        while (current) |curr| {
            const copy = old_to_new.get(curr).?;
            copy.next = if (curr.next) |next| old_to_new.get(next) else null;
            copy.random = if (curr.random) |random| old_to_new.get(random) else null;
            current = curr.next;
        }

        // Map copied node pointers to their indices.
        var new_to_index: std.AutoHashMap(*Node, usize) = .init(arena);
        defer new_to_index.deinit();

        current = old_to_new.get(head);
        var i: usize = 0;
        while (current) |curr| {
            try new_to_index.put(curr, i);
            current = curr.next;
            i += 1;
        }

        const result = try arena.alloc(Tuple, input.len);
        current = old_to_new.get(head);
        i = 0;
        while (current) |curr| {
            result[i] = .{
                curr.val,
                if (curr.random) |random| new_to_index.get(random).? else null,
            };
            current = curr.next;
            i += 1;
        }

        return result;
    }
};

test {
    const T = struct {
        fn check(input: []const Tuple, want: []const Tuple) !void {
            var arena_instance: std.heap.ArenaAllocator = .init(testing.allocator);
            defer arena_instance.deinit();
            const arena = arena_instance.allocator();

            const got = try Solution.copy_random_list(arena, input);
            try testing.expectEqualSlices(Tuple, want, got);
        }
    };

    try T.check(
        &.{ .{ 3, null }, .{ 7, 3 }, .{ 4, 0 }, .{ 5, 1 } },
        &.{ .{ 3, null }, .{ 7, 3 }, .{ 4, 0 }, .{ 5, 1 } },
    );

    try T.check(&.{}, &.{});
    try T.check(&.{.{ 10, null }}, &.{.{ 10, null }});
    try T.check(&.{.{ 10, 0 }}, &.{.{ 10, 0 }});
}
