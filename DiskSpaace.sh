#! /bin/bash

THRESHOLD=80
PARTITIONS=("/" "/home" "/var")

for PART in "${PARTITIONS[@]}";do
	USAGE=$(df -h "$PART" | awk 'NR==2 {print $5}' | sed 's/%//')

	if [ "$USAGE" -ge "$THRESHOLD" ];then
		echo "ALERT: Partition $PART is at ${USAGE}% usage!"
	else
		echo "OK:  Partition $PART is at ${USAGE}% usage."
	fi
done

