#!/bin/bash

read -p "Введите адресс для пинга: " HOST

fail_count=0

while true;
do
    result=$(ping -c 1 "$HOST")
    time=$(echo "$result" | grep "time=" | awk -F'time=' '{print $2}' | awk '{print $1}')

        if [ -n "$time" ] && echo "$time > 100" | bc -l | grep -q 1; then
	echo "Пинг превышает  100 мс: $time ms"
	fi

	if [ -z "$time" ]; then
	echo "Пинг не  удался"
	(( fail_count++ ))
	else
	echo "Пинг прошел успешно: $time ms"
	fail_count=0
	fi

	if [ $fail_count -ge 3 ]; then
        echo "Не удалось выполнить пинг 3 раза в подряд"
        fail_count=0
	fi

        sleep 1

done

