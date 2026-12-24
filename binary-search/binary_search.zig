const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;
const Io = std.Io;
const Allocator = std.mem.Allocator;

const Solution = struct {
    fn search(nums: []const i32, target: i32) i32 {
        assert(nums.len >= 1);
        assert(nums.len <= 1e4);

        var lhs: usize = 0;
        var rhs: usize = nums.len - 1;
        while (lhs <= rhs) {
            const mid: usize = lhs + @divTrunc((rhs - lhs), 2);
            switch (std.math.order(nums[mid], target)) {
                .lt => lhs = mid + 1,
                .gt => rhs = mid - 1,
                .eq => return @as(i32, @intCast(mid)),
            }
        }

        return -1;
    }
};

test "solution" {
    const T = struct {
        fn check(nums: []const i32, target: i32, want: i32) !void {
            const got = Solution.search(nums, target);
            std.debug.print("{any}, {d} -> {d}\n", .{nums, target, got});
            try testing.expectEqual(want, got);
        }
    };

    try T.check(&.{ -1, 0, 2, 4, 6, 8 }, 4, 3);
    try T.check(&.{ -1, 0, 2, 4, 6, 8 }, 3, -1);
}
