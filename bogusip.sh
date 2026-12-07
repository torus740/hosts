cat /etc/hosts | while read ip name rest
do
  if [ -z "$ip"] || [ "${ip:0:1}" = "#" ]; then
    continue
  fi
  if ! nslookup "$name" 8.8.8.8 2>/dev/null | grep "Address: $ip$" > /dev/null; then
    echo "Bogus IP for $name in /etc/hosts!"
  fi
done
