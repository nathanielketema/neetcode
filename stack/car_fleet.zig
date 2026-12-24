const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;
const Io = std.Io;
const Allocator = std.mem.Allocator;

const Solution = struct {
    fn car_fleet(arena: Allocator, target: u32, position: []u32, speed: []const u32) !usize {
        assert(position.len == speed.len);
        assert(target > 0 and target <= 1000);

        const Car = struct {
            position: u32,
            speed: u32,
        };

        var cars: []Car = try arena.alloc(Car, position.len);
        for (position, speed, 0..) |po, sp, i| {
            cars[i] = Car{
                .position = po,
                .speed = sp,
            };
        }
        std.mem.sort(Car, cars, {}, struct {
            fn descending(_: void, lhs: Car, rhs: Car) bool {
                return std.math.order(lhs.position, rhs.position) == .gt;
            }
        }.descending);

        var stack: std.ArrayList(f64) = try .initCapacity(arena, position.len);
        for (cars) |car| {
            const time = @as(f64, @floatFromInt(target - car.position)) /
                @as(f64, @floatFromInt(car.speed));

            if (stack.getLastOrNull()) |item| {
                if (time <= item) continue;
            }
            try stack.append(arena, time);
        }

        return stack.items.len;
    }
};

test "solution" {
    const T = struct {
        fn check(target: u32, position: []const u32, speed: []const u32, want: usize) !void {
            var arena_instance: std.heap.ArenaAllocator = .init(testing.allocator);
            defer arena_instance.deinit();
            const arena = arena_instance.allocator();

            const duped_position = try arena.dupe(u32, position);

            const got = try Solution.car_fleet(arena, target, duped_position, speed);
            std.debug.print("target = {d}, position = {any}, speed: {any} -> {d}\n", .{
                target,
                position,
                speed,
                got,
            });
            try testing.expectEqual(want, got);
        }
    };

    try T.check(10, &.{ 4, 1, 0, 7 }, &.{ 2, 2, 1, 1 }, 3);
}
