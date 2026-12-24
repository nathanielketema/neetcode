# Definition for singly-linked list.
# class ListNode:
#     def __init__(self, val=0, next=None):
#         self.val = val
#         self.next = next


class Solution:
    def reverseKGroup(self, head: Optional[ListNode], k: int) -> Optional[ListNode]:
        stack: list[ListNode] = []
        dummy = ListNode()
        prev = dummy

        curr = head
        while curr:
            for _ in range(k):
                if not curr:
                    break
                stack.append(curr)
                curr = curr.next

            if len(stack) == k:
                while stack:
                    prev.next = stack.pop()
                    prev = prev.next
            else:
                for node in stack:
                    prev.next = node
                    prev = prev.next
                stack.clear()
        prev.next = None
        return dummy.next


# A better solution
class Solution2:
    def reverseKGroup(self, head: Optional[ListNode], k: int) -> Optional[ListNode]:
        dummy = ListNode(0, head)
        groupPrev = dummy

        while True:
            kth = self.getKth(groupPrev, k)
            if not kth:
                break
            groupNext = kth.next

            prev, curr = kth.next, groupPrev.next
            while curr != groupNext:
                tmp = curr.next
                curr.next = prev
                prev = curr
                curr = tmp

            tmp = groupPrev.next
            groupPrev.next = kth
            groupPrev = tmp
        return dummy.next

    def getKth(self, curr, k):
        while curr and k > 0:
            curr = curr.next
            k -= 1
        return curr
