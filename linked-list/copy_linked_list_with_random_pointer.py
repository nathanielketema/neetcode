# Definition for a Node.


class Solution:
    def copyRandomList(self, head: "Optional[Node]") -> "Optional[Node]":
        old_to_new = {None: None}

        curr = head
        while curr:
            new_copy = Node(cur.val)
            old_to_new[cur] = new_copy
            curr = curr.next

        curr = head
        while curr:
            new_copy = old_to_new[curr]
            new_copy.next = old_to_new[curr.next]
            new_copy.random = old_to_new[curr.random]
            curr = curr.next

        return old_to_new[head]
