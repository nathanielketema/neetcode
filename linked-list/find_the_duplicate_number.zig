const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;

// Floyd's tortoise and hare algorithm.
const Solution = struct {
    fn find_duplicate(nums: []const u32) u32 {
        assert(nums.len > 1);

        // Step 1: Find an intersection inside the cycle.
        var slow: usize = 0;
        var fast: usize = 0;
        while (true) {
            slow = nums[slow];
            fast = nums[nums[fast]];
            if (slow == fast) break;
        }

        // Step 2: Find the start to the cycle.
        slow = 0;
        while (slow != fast) {
            slow = nums[slow];
            fast = nums[fast];
        }

        return @intCast(slow);
    }
};

test "find duplicate" {
    const T = struct {
        fn check(nums: []const u32, want: u32) !void {
            const got = Solution.find_duplicate(nums);
            try testing.expectEqual(want, got);
        }
    };

    try T.check(&.{ 1, 2, 3, 2, 2 }, 2);
    try T.check(&.{ 1, 2, 3, 4, 4 }, 4);
    try T.check(&.{ 1, 3, 4, 2, 2 }, 2);
}
