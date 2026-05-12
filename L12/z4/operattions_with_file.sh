#!/bin/bash 


read -p "Введите имя файла для вывода в формате: text.txt:" file
read -p "Введите директорию для поиска: /home/zhenya :" dir
read -p "Введите расширение файлов в формате: txt, docx и так далее:" ext
find "$dir" -name "*.$ext" > "$file"
