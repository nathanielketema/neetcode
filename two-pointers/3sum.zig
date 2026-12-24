const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;
const Io = std.Io;
const Allocator = std.mem.Allocator;

const Solution = struct {
    fn three_sum(arena: Allocator, nums: []i32) ![][3]i32 {
        assert(nums.len >= 3 and nums.len <= 1000);
        std.mem.sort(i32, nums, {}, std.sort.asc(i32));

        var result: std.ArrayList([3]i32) = .empty;
        if (nums[0] > 0) return result.items;

        for (0..nums.len - 2) |i| {
            if (i != 0 and nums[i] == nums[i - 1]) continue;

            var lo: usize = i + 1;
            var hi: usize = nums.len - 1;
            while (lo < hi) {
                const sum = nums[i] + nums[lo] + nums[hi];
                switch (std.math.order(sum, 0)) {
                    .lt => lo += 1,
                    .gt => hi -= 1,
                    .eq => {
                        try result.append(arena, .{ nums[i], nums[lo], nums[hi] });
                        lo += 1;
                        hi -= 1;
                        while (lo < hi and nums[lo] == nums[lo + 1]) lo += 1;
                        while (lo < hi and nums[hi] == nums[hi - 1]) hi -= 1;
                    },
                }
            }
        }

        return result.items;
    }
};

test "solution" {
    const T = struct {
        fn check(nums: []const i32, want: []const [3]i32) !void {
            var arena_instance: std.heap.ArenaAllocator = .init(testing.allocator);
            defer arena_instance.deinit();
            const arena = arena_instance.allocator();

            const duped = try arena.dupe(i32, nums);

            const got = try Solution.three_sum(arena, duped);
            std.debug.print("{any}: {any}\n", .{ nums, got });
            try testing.expectEqual(want.len, got.len);
        }
    };

    try T.check(&.{ -1, 0, 1, 2, -1, -4 }, &.{ .{ -1, -1, 2 }, .{ -1, 0, 1 } });
    try T.check(&.{ 0, 1, 1 }, &.{});
    try T.check(&.{ 0, 0, 0 }, &.{.{ 0, 0, 0 }});
    try T.check(&.{ 0, 0, 0, 0 }, &.{.{ 0, 0, 0 }});
}
