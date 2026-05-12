import os #для работы ping через python-скрипт

adr = input("Введите IP-адреса через пробел: ").split()

with open("ping_test.xt", "w") as file:
    for ip in adr: # цикл для проверки введенных адресов
        
        response = os.system(f"ping -c 1 {ip} > /dev/null 2>&1") #настройка параметров для команды ping 
        
        status = "+++" if response == 0 else "---" # + если доступен адрес, - не доступен
        file.write(f"{ip} - {status}\n")