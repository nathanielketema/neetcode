# Brute force O(n^2)

# Two pointers O(n)
class Solution:
    def maxProfit(self, prices: list[int]) -> int:
        left, right = 0, 1
        max_profit = 0

        while right < len(prices):
            if prices[left] < prices[right]:
                max_profit = max(max_profit, prices[right] - prices[left])
            else:
                left = right
            right += 1
        return max_profit


solution = Solution()
prices = [10, 1, 5, 6, 7, 1]
assert solution.maxProfit(prices) == 6

prices = [10, 8, 7, 5, 2]
assert solution.maxProfit(prices) == 0
