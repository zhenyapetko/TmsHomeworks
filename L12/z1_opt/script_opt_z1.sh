#!/bin/bash

read -p "Введи директорию, например: /home/zhenya/tms-git: " folder_name

for file in $(find "$folder_name" -type f); do
	ls -lh "$file" | cut -d' ' -f5,1,9-   #выделяем нужные нам поля при выводе информации с помощью ls -lh (5 - размер, 1 - права, 9-  - имя файла целиком, если вдруг пробелы есть)
done
