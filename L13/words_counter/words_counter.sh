#!/bin/bash
read -p "вводим текст: " words
echo $(echo "$words" | grep -oE '[а-яА-ЯёЁa-zA-Z]+(-[а-яА-ЯёЁa-zA-Z]+)*' | wc -w)
