from jinja2 import Environment, FileSystemLoader

# Создаем список пользователей
users = [
    {"name": "Sasha", "email": "sasha@example.com"},
    {"name": "Masha", "email": "masha@example.com"},
    {"name": "Dasha", "email": "dasha@example.com"}
]

env = Environment(loader=FileSystemLoader('.'))
template = env.get_template('template.html')


output = template.render(users=users)

print(output)