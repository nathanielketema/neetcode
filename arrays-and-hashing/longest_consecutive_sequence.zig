const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;

const Io = std.Io;
const Allocator = std.mem.Allocator;

const Solution = struct {
    fn longest_consecutive(arena: Allocator, nums: []const i8) !usize {
        var seen: std.AutoHashMap(i8, void) = .init(arena);
        for (nums) |num| try seen.put(num, {});

        var longest: usize = 0;
        for (nums) |num| {
            if (!seen.contains(num - 1)) {
                var long: usize = 0;
                var i: i8 = 0;
                while (seen.contains(num + i)) : (i += 1) {
                    long += 1;
                }
                longest = @max(longest, long);
            }
        }

        return longest;
    }
};

test "solution" {
    const T = struct {
        fn check(nums: []const i8, count: usize) !void {
            var arena_instance: std.heap.ArenaAllocator = .init(testing.allocator);
            defer arena_instance.deinit();
            const arena = arena_instance.allocator();

            const longest = try Solution.longest_consecutive(arena, nums);
            try testing.expectEqual(count, longest);

            std.debug.print("{any}: {d}\n", .{ nums, longest });
        }
    };

    try T.check(&.{ 2, 20, 4, 10, 3, 4, 5 }, 4);
    try T.check(&.{}, 0);
    try T.check(&.{ 0, 3, 2, 5, 4, 6, 1, 1 }, 7);
}
