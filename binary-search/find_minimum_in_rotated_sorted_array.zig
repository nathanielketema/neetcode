const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;
const Io = std.Io;
const Allocator = std.mem.Allocator;

const Solution = struct {
    fn find_min(nums: []const i32) i32 {
        assert(nums.len >= 1);
        assert(nums.len <= 1000);

        var lhs: usize = 0;
        var rhs: usize = nums.len - 1;
        while (lhs < rhs) {
            const mid = lhs + @divTrunc((rhs - lhs), 2);
            switch (std.math.order(nums[mid], nums[rhs])) {
                .lt => rhs = mid,
                .eq, .gt => lhs = mid + 1,
            }
        }

        return nums[lhs];
    }
};

test "solution" {
    const T = struct {
        fn check(nums: []const i32, want: i32) !void {
            const got = Solution.find_min(nums);
            std.debug.print("{any}: {d}\n", .{ nums, got });
            try testing.expectEqual(want, got);
        }
    };

    try T.check(&.{ 3, 4, 5, 6, 1, 2 }, 1);
    try T.check(&.{ 4, 5, 6, 1, 2, 3 }, 1);
    try T.check(&.{ 5, 1, 2, 3, 4 }, 1);
    try T.check(&.{-2}, -2);
    try T.check(&.{ 99, 1000, -999, -69 }, -999);
    try T.check(&.{ 4, 5, 0, 1, 2, 3 }, 0);
}
