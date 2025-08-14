#!/bin/bash

rm -rf /root/bin/hosts


HOSTS=hosts
/bin/cp /etc/hosts /root/bin/$HOSTS

NET=172.16.6.
start=200
end=230
IP=$(ip a show ens192 | grep 'inet ' | awk '{print $2}' | awk -F/ '{print $1}' | awk -F. '{print $4}')


if grep -q -w linux230 "$HOSTS" ; then
    echo "[  info  ] 내용이 미리 등록된 것 같습니다."
    exit
fi


for i in $(seq $start $end)
do
    [ "$IP" -eq "$i" ] && continue
    echo "$NET$i linux.$i.example.com linux$i" >> $HOSTS
done
