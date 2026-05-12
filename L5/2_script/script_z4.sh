#!/bin/bash

if [ "$#" -ne 3 ] && [ "$#" -ne 4 ]; then #проверяем, нужное ли количество аргументов введено
    echo "You need to enter: $0 original_str start_num end_num"
    echo "If you want to delete part of string - use [-d]"
    exit 1
fi

del=false
original_str="$1"
start_num="$2"
end_num="$3"

if [ "$#" -eq 4 ] && [ "$4" == "-d" ]; then # если элемента 4 и 4 элемент -d - del=true 
    del=true
fi

# проверям, что номера символов являются целыми числами
if ! [[ "$start_num" =~ ^[0-9]+$ ]] || ! [[ "$end_num" =~ ^[0-9]+$ ]]; then
    echo "Wrong. Numbers must be integers"
    exit 1
fi

# проверяем правильность введенных значение: 1. первый номер должен быть не больше
# последнего. 2. последний не должен быть больше последнего символа всей строки
if [ "$start_num" -gt "$end_num" ]; then
    echo "Wrong: start_num must be less than or equal to end_num"
    exit 1
fi

str_length=${#original_str}
if [ "$end_num" -gt "$str_length" ]; then
    echo "Wrong: end_num bigger then str_length"
    exit 1
fi

#процесс удаления
if $del; then 
	part1=$(echo "$original_str" | cut -c 1-"$start_num")
	part2=$(echo "$original_str" | cut -c "$((end_num + 1))"-) 
	result="$part1$part2"
	echo "Delete sctring from $start_num to $end_num"
	echo "Original string: $original_str"
	echo "After deletion: $result" 
else

# выделяем подстроку
new_str="${original_str:$start_num:$((end_num - start_num + 1))}"
	echo "Selected part from $start_num to $end_num"
	echo "Original string: $original_str"
	echo "Part from $start_num to $end_num: $new_str"
fi




