#!/bin/bash

source ./methodes.sh

gen_ip() {
  echo "$((RANDOM % 256)).$((RANDOM % 256)).$((RANDOM % 256)).$((RANDOM % 256))"
}

gen_code() {
  echo "${codes[$((RANDOM % ${#codes[@]}))]}"
}

gen_methods() {
  echo "${methods[$((RANDOM % ${#methods[@]}))]}"
}

gen_agents() {
  echo "${agents[$((RANDOM % ${#agents[@]}))]}"
}

gen_proto() {
  echo "${proto[$((RANDOM % ${#proto[@]}))]}"
}

gen_url() {
  echo "${url[$((RANDOM % ${#url[@]}))]}"
}

gen_log(){
  time_f=$(date -d "-$((5 - day)) days $((RANDOM % 24)):$((RANDOM % 60)):$((RANDOM % 60))" +"%d/%b/%Y:%H:%M:%S %z")
  ip=$(gen_ip)
  code=$(gen_code)
  meth=$(gen_methods)
  agent=$(gen_agents)
  prot=$(gen_proto)
  var_url=$(gen_url)
  echo "$ip - - [$time_f] \"$meth $var_url $prot\" $code $size \"-\" \"$agent\""  >> "$logfile"
}

