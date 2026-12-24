from collections import defaultdict


class TimeMap:
    def __init__(self):
        self.hash_map: defaultdict[str, list[tuple[str, int]]] = defaultdict(list)

    def set(self, key: str, value: str, timestamp: int) -> None:
        self.hash_map[key].append((value, timestamp))

    def get(self, key: str, timestamp: int) -> str:
        value_pairs = self.hash_map[key]
        left, right = 0, len(value_pairs) - 1

        while left <= right:
            mid = left + ((right - left) // 2)
            if value_pairs[mid][1] == timestamp:
                return value_pairs[mid][0]
            elif value_pairs[mid][1] < timestamp:
                left = mid + 1
            else:
                right = mid - 1
        found = ""
        for i in range(len(value_pairs) - 1, -1, -1):
            if value_pairs[i][1] < timestamp:
                found = value_pairs[i][0]
        return found


solution = TimeMap()

solution.set("alice", "happy", 1)
assert solution.get("alice", 1) == "happy"
assert solution.get("alice", 2) == "happy"

solution.set("alice", "sad", 3)
assert solution.get("alice", 3) == "sad"
