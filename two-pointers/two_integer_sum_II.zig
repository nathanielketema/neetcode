const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;
const Io = std.Io;
const Allocator = std.mem.Allocator;

const Solution = struct {
    fn two_sum(numbers: []const i32, target: i32) [2]usize {
        assert(numbers.len >= 2);
        assert(numbers.len <= 1000);
        assert(target >= -1000);
        assert(target <= 1000);

        var lo: usize = 0;
        var hi: usize = numbers.len - 1;
        while (lo < hi) {
            const sum = numbers[lo] + numbers[hi];
            switch (std.math.order(sum, target)) {
                .lt => lo += 1,
                .gt => hi -= 1,
                .eq => return .{ lo + 1, hi + 1 },
            }
        }

        unreachable; // per instruction
    }
};

test "solution" {
    const T = struct {
        fn check(numbers: []const i32, target: i32, want: [2]usize) !void {
            const got = Solution.two_sum(numbers, target);
            std.debug.print("{any}, {d}: {any}\n", .{ numbers, target, got });
            try testing.expectEqual(want, got);
        }
    };

    try T.check(&.{ 1, 2, 3, 4 }, 3, .{ 1, 2 });
}
