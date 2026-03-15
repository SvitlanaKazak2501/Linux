#!/bin/bash

DATE=$(date +%T)

	for x in {1..10}
	do
	echo $DATE
#	sleep 5
	done

	cat /proc/cpuinfo > cpu.txt
	cat /etc/os-release | grep -w NAME=
	cat /etc/os-release | grep -w NAME= | sed 's/"/ /' | awk '{print $2}'

	for y in {50..100}
	do
	touch "${y}.txt"
	done
