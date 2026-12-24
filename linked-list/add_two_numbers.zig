const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;
const Allocator = std.mem.Allocator;

const Solution = struct {
    fn add(gpa: Allocator, lst1: []const i64, lst2: []const i64) ![]const i64 {
        assert(lst1.len >= 1 and lst1.len <= 100);
        assert(lst2.len >= 1 and lst2.len <= 100);
        for (lst1) |val| assert(val >= 0 and val <= 9);
        for (lst2) |val| assert(val >= 0 and val <= 9);

        var result: std.ArrayList(i64) = try .initCapacity(gpa, lst1.len + lst2.len);
        defer result.deinit(gpa);

        var i: usize = 0;
        var j: usize = 0;
        var carry: i64 = 0;
        while (i < lst1.len and j < lst2.len) {
            defer {
                i += 1;
                j += 1;
            }
            const sum = lst1[i] + lst2[j] + carry;
            carry = @divFloor(sum, 10);
            result.appendAssumeCapacity(@mod(sum, 10));
        }

        while (i < lst1.len) {
            defer i += 1;
            const sum = lst1[i] + carry;
            carry = @divFloor(sum, 10);
            result.appendAssumeCapacity(@mod(sum, 10));
        }
        while (j < lst2.len) {
            defer j += 1;
            const sum = lst2[j] + carry;
            carry = @divFloor(sum, 10);
            result.appendAssumeCapacity(@mod(sum, 10));
        }
        if (carry != 0) result.appendAssumeCapacity(carry);

        return try result.toOwnedSlice(gpa);
    }
};

test {
    const T = struct {
        fn check(lst1: []const i64, lst2: []const i64, want: []const i64) !void {
            const got = try Solution.add(testing.allocator, lst1, lst2);
            defer testing.allocator.free(got);
            try testing.expectEqualSlices(i64, want, got);
        }
    };
    try T.check(&.{ 1, 2, 3 }, &.{ 4, 5, 6 }, &.{ 5, 7, 9 });
    try T.check(&.{ 9, 9, 9 }, &.{ 9, 9, 9, 9 }, &.{ 8, 9, 9, 0, 1 });
    try T.check(&.{ 9, 9, 9 }, &.{ 9, 9, 9 }, &.{ 8, 9, 9, 1 });
    try T.check(&.{9}, &.{9}, &.{ 8, 1 });
}
