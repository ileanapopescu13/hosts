#!/bin/bash

verifica_ip() {
	local nume ="$1"
	local ip = "$2"
	local dns = "$3"
	local ipgasit =$(nslookup "$nume" 2>/dev/null | awk '/^Address: / { if (s) print $2; s=1 }')
	if [[ "$ipgasit" != "" && "$ipgasit" != "$ip" ]]; then
		echo "Bogus IP for $nume in /etc/hosts!"
	fi
}

dns_server="8.8.8.8"	
cat /etc/hosts | while read ip nume rest;do
		if [[ "$ip" == "" || "$ip" =~ ^# ]]; then
		continue
		fi
		verifica_ip "$nume" "$ip" "$dns_server"
		done
exit 0
