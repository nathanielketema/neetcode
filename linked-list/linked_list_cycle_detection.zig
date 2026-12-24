const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;
const Allocator = std.mem.Allocator;

const Node = struct {
    val: i64,
    next: ?*Node = null,
};

const Solution = struct {
    fn has_cycle(head: ?*Node) bool {
        if (head == null) return false;

        var slow = head;
        var fast = head;
        while (fast) |fst| {
            if (fst.next) |fst_nxt| {
                slow = slow.?.next;
                fast = fst_nxt.next;
                if (slow == fast) return true;
            } else break;
        }
        return false;
    }
};
