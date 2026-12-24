class Solution:
    def carFleet(self, target: int, position: list[int], speed: list[int]) -> int:
        cars = sorted(zip(position, speed), reverse=True)

        stack = []
        for position, speed in cars:
            time = (target - position) / speed
            stack.append(time)

            if len(stack) >= 2 and stack[-1] <= stack[-2]:
                stack.pop()
        return len(stack)


solution = Solution()
target, position, speed = 10, [4, 1, 0, 7], [2, 2, 1, 1]
assert solution.carFleet(target, position, speed) == 3
print("It worked")
