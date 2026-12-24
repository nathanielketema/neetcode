const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;
const Allocator = std.mem.Allocator;

const Solution = struct {
    fn search(xs: []const i64, target: i64) i64 {
        var lhs: usize = 0;
        var rhs: usize = xs.len - 1;
        while (lhs < rhs) {
            const mid = lhs + (rhs - lhs) / 2;
            if (xs[mid] <= xs[rhs]) {
                rhs = mid;
            } else lhs = mid + 1;
        }

        const pivot = lhs;
        if (pivot == 0) {
            lhs = 0;
            rhs = xs.len - 1;
        } else if (target >= xs[0] and target <= xs[pivot - 1]) {
            lhs = 0;
            rhs = pivot - 1;
        } else {
            lhs = pivot;
            rhs = xs.len - 1;
        }

        while (lhs < rhs) {
            const mid = lhs + (rhs - lhs) / 2;
            if (target <= xs[mid]) {
                rhs = mid;
            } else lhs = mid + 1;
        }
        return if (xs[lhs] == target) @intCast(lhs) else -1;
    }
};

test {
    const T = struct {
        fn check(xs: []const i64, target: i64) !void {
            const want: i64 = blk: {
                for (0..xs.len) |i| {
                    if (xs[i] == target) break :blk @intCast(i);
                } else break :blk -1;
            };
            const got = Solution.search(xs, target);
            try testing.expectEqual(want, got);
        }
    };

    // @breakpoint();
    try T.check(&.{ 3, 4, 5, 6, 1, 2 }, 1);
    try T.check(&.{ 3, 5, 6, 0, 1, 2 }, 4);
    try T.check(&.{ 6, 1, 2, 3, 4, 5 }, 6);
    try T.check(&.{ 4, 5, 6, 1, 2, 3 }, 6);
    try T.check(&.{ 4, 5, 6, 1, 2, 3 }, 3);
    try T.check(&.{ 1, 2, 3, 4, 5, 6 }, 6);
}
