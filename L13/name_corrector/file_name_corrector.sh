#!/bin/bash

# обработка .log файла
for f in *.log; do
	mv "$f" "${f%.log}_$(date +"%Y-%m-%d_%H-%M-%S").log" #находим все файлы .log, но без .log в конце. mv - перемименование. (date +"%Y-%m-%d_%H-%M-%S") - timestamp( ч.м.д_ч.м.с)
done

# обраюотка .py файла
for f in *.py; do
	mv "$f" "${f%.py}_$(git rev-parse --short HEAD 2>/dev/null || echo 'nogit').py" # поиск .py файлов, берем им без .py. git rev-parse - берет хэш коммита (7 символов) .
done											# 2>/dev/null перенаправляет ошибку в /dev/null если нет git 
