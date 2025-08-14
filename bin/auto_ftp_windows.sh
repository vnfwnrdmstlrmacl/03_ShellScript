#!/bin/bash

FTPSERVER=172.16.6.3
ftp -n $FTPSERVER 21 << EOF
user01 user01
lcd /test 
cd test
bin
bash
prompt
mput linux201.txt
quit
EOF
