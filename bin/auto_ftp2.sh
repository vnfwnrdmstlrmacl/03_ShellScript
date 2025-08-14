#!/bin/bash

ServerFile=/root/shell/server.txt
FILE=/test/linux201.txt

cat $ServerFile

cat $ServerFile | while read Server
do
    ftp -n  $Server 21 << EOF
    user root soldesk1.
    cd /tmp
    lcd /test
    bin
    hash
    prompt
    mput $FILE
    quit
EOF
done

