valid_ip(){
  local name="$1"
  local ip="$2"
  local dns="$3"

  nslookup "$name" "$dns" 2>dev>null | grep "Address: $ip$" > /dev/null }

cat /etc/hosts | while read ip name rest
do
  if [ -z "$ip"] || [ "${ip:0:1}" = "#" ]; then
    continue
  fi
  if ! valid_ip "$name" "$ip" 8.8.8.8; then
    echo "Bogus IP for $name in /etc/hosts!"
  fi
done
echo "slicean"
