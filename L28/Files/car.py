class Car:
    def __init__(self, brand, model, col, year):
        self.brand = brand
        self.model = model
        self.color = col
        self.year = year
    
    def get_info(self):
        return f"{self.brand} {self.model}, {self.color}, {self.year} год"
    
    def set_brand(self, new_brand):
        self.brand = new_brand
    
    def set_model(self, new_model):
        self.model = new_model
    
    def set_color(self, new_color):
        self.color = new_color
    
    def set_year(self, new_year):
        self.year = new_year


car1 = Car("VW", "Golf 3.2", "синий", 2020)
car2 = Car("DODGE", "RAM TRX", "черный", 2018)

print(f"\nАвтомобиль 1: {car1.get_info()}")
car1.set_color("красный")
print(f"После изменения цвета: {car1.get_info()}")

print(f"\nАвтомобиль 2: {car2.get_info()}")
car2.set_year(2019)
print(f"После изменения года: {car2.get_info()}")