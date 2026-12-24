const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;
const Io = std.Io;
const Allocator = std.mem.Allocator;

const Solution = struct {
    fn min_eating_speed(piles: []const i32, hours: usize) usize {
        assert(piles.len >= 1);
        assert(piles.len <= 1_000);
        assert(hours >= piles.len);
        assert(hours <= 1_000_000);

        var lhs: usize = 1;
        var rhs: usize = r: {
            var pile_max: usize = 0;
            for (piles) |pile| pile_max = @max(pile_max, pile);
            break :r pile_max;
        };

        while (lhs < rhs) {
            const mid: usize = @intCast(lhs + @divFloor((rhs - lhs), 2));
            if (feasible(mid, piles, hours)) {
                rhs = mid;
            } else lhs = mid + 1;
        }

        return lhs;
    }

    pub fn feasible(speed: u32, piles: []const u32, hours: u32) bool {
        assert(speed > 0);
        const speed_float: f32 = @floatFromInt(speed);

        var h: u32 = 0;
        for (piles) |pile| {
            const pile_float: f32 = @floatFromInt(pile);

            h += @ceil(pile_float / speed_float);
            if (h > hours) return false;
        }
        return true;
    }
};

test "solution" {
    const T = struct {
        fn check(piles: []const i32, hours: usize, want: usize) !void {
            const got = Solution.min_eating_speed(piles, hours);
            try testing.expectEqual(want, got);
            std.debug.print("{any}, {d}: {d}\n", .{ piles, hours, got });
        }
    };

    try T.check(&.{ 1, 4, 3, 2 }, 9, 2);
    try T.check(&.{ 25, 10, 23, 4 }, 4, 25);
}
