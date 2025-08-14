#!/bin/bash

start=200
end=230
net=172.16.6
FILE=/root/bin/ping.txt

for i in $(seq $start $end)
do
    ping -c 1 -W 0.5 $net.$i >/dev/null 2>&1 \

    if [ $? -eq 0 ]; then
        # echo " [   OK   ] $net.$i" 
        sed -i "s/$i/000/" $FILE
    else
        # echo " [  FAIL  ] $net.$i"
        sed -i "s/$i/XXX/" $FILE
    fi

done 
echo "자리 배치도"
cat position.txt
echo
cat ping.txt
echo