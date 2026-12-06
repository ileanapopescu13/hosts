#!/bin/bash

cat /etc/hosts | while read ip nume rest;do
		if [[ "$ip" == "" || "$ip" =~ ^# ]]; then
		continue
		fi
		ipgasit=$(nslookup "$nume" 2>/dev/null | awk '/^Address: / { if (s) print $2; s=1 }')
		if [[ "$ipgasit" != "" && "$ipgasit" != "$ip" ]]; then
			echo "Bogus IP for $nume in /etc/hosts!"
		fi
		done
exit 0
