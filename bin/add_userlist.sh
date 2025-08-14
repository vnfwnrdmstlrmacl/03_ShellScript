#!/bin/bash


USERLIST=/root/bin/user.list
> $USERLIST

for i in {1..50}
do
    echo "user$i user$i" >> $USERLIST
done