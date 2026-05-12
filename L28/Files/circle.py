import math

class circle:
    def __init__(self, radius, color):
        self.rad = radius
        self.col = color
    
    def area(self):
        return math.pi * self.rad ** 2
    
    def circumference(self):
        return 2 * math.pi * self.rad
    
circle1 = circle(8, "ЗЕЛЕНЫЙ")
circle2 = circle(4, "ЖЕЛТЫЙ")

print(f"круг 1: РАДИУС {circle1.rad}, ЦВЕТ {circle1.col}")
print(f"площадь: {circle1.area():.2f}, длина окружности: {circle1.circumference():.2f}")

print(f"\nкруг 2: радиус {circle2.rad}, цвет {circle2.col}")
print(f"площадь: {circle2.area():.2f}, длина окружности: {circle2.circumference():.2f}")