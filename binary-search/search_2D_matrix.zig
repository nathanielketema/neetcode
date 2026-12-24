const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;
const Allocator = std.mem.Allocator;

const Solution = struct {
    fn search_matrix(
        matrix: []const i64,
        target: i64,
        row: usize,
        col: usize,
    ) bool {
        if (matrix.len == 0) return false;
        const stride = col;

        var lhs: usize = 0;
        var rhs: usize = row - 1;
        var row_maybe: ?usize = null;
        while (lhs < rhs) {
            const mid = lhs + (rhs - lhs) / 2;
            if (target < matrix[mid * stride]) {
                rhs = mid;
            } else if (target > matrix[mid * stride + col - 1]) {
                lhs = mid + 1;
            } else {
                row_maybe = mid;
                break;
            }
        } 
        const row_picked = row_maybe orelse lhs;

        lhs = row_picked * stride;
        rhs = row_picked * stride + col;
        while (lhs < rhs) {
            const mid = lhs + (rhs - lhs) / 2;
            if (target <= matrix[mid]) {
                rhs = mid;
            } else lhs = mid + 1;
        }

        return if (matrix[lhs] == target) true else false;
    }
};

test {
    const T = struct {
        fn check(matrix: []const i64, target: i32, row: usize, col: usize) !void {
            const want = blk: {
                for (matrix) |val| {
                    if (val == target) break :blk true;
                } else break :blk false;
            };
            const got = Solution.search_matrix(matrix, target, row, col);
            try testing.expectEqual(want, got);
        }
    };

    try T.check(&.{
        1,  2,  4,  8,
        10, 11, 12, 13,
        14, 20, 30, 40,
    }, 10, 3, 4);

    try T.check(&.{
        1,  2,  4,  8,
        10, 11, 12, 13,
        14, 20, 30, 40,
    }, 15, 3, 4);

    try T.check(&.{}, 67, 3, 3);

    // @breakpoint();
    try T.check(&.{
        1,  4,
        7,  9,
        15, 62,
    }, 9, 3, 2);
}
