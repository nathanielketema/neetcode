const std = @import("std");
const assert = std.debug.assert;
const ascii = std.ascii;
const testing = std.testing;
const Io = std.Io;
const Allocator = std.mem.Allocator;

const Solution = struct {
    fn is_palindrome(s: []const u8) bool {
        assert(s.len >= 1);
        assert(s.len <= 1000);

        var lo: usize = 0;
        var hi: usize = s.len - 1;
        while (lo < hi) {
            while (lo < hi and !ascii.isAlphanumeric(s[lo])) lo += 1;
            while (lo < hi and !ascii.isAlphanumeric(s[hi])) hi -= 1;

            if (ascii.toLower(s[lo]) != ascii.toLower(s[hi])) {
                return false;
            }

            lo += 1;
            hi -= 1;
        }

        return true;
    }
};

test "solution" {
    const T = struct {
        fn check(s: []const u8, want: bool) !void {
            const got = Solution.is_palindrome(s);
            std.debug.print("{s}: {any}\n", .{ s, got });
            try testing.expectEqual(want, got);
        }
    };

    try T.check("Was it a car or a cat I saw?", true);
    try T.check("tab a cat", false);
    try T.check("123321", true);
}
