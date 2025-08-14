#!/bin/bash
SERVERLIST=/root/bin/server.list

cat << EOF > $SERVERLIST
192.168.10.20
192.168.10.30
EOF

for SERVER in $(cat $SERVERLIST)
    do
        ssh $SERVER hostname
        ssh $SERVER poweroff
        
        sleep 3
    done

sleep 2
echo "main"
ssh main poweroff