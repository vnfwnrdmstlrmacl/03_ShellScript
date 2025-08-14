#!/bin/bash


echo -n "Enter A : "
read A
echo -n "Enter Operator : "
read B
echo -n "Enter C : "
read C

case $B in
    '+')echo "$A + $C = $(expr $A + $C)" ;;
    '-')echo "$A - $C = $(expr $A - $C)" ;;
    '*')echo "$A x $C = $(expr $A \* $C)" ;;
    '/')echo "$A / $C = $(expr $A / $C)" ;;
    *) echo "부호가 틀렷음" 
        exit 1;;
esac

