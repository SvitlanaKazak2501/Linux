#!/bin/bash

DIR="/opt/281125-wdm/Svitlana"

	if [ -d "$DIR" ]; then
		echo "Это директория.Проверяю файлы на формат."
		for file in "$DIR"/*.sh;
		do
			if [ -f "$file" ]; then
				echo "Вывожу права файлоd: $file"
		                ls -l "$file"
				echo "Меняю права файлов: $file"
				chmod ugo+x "$file"
				echo "Права изменены:"
				ls -l "$file"
			fi
		done
	 fi

