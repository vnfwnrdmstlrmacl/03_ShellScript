#!/bin/bash

echo -n "yes/no 를 입력하시오 (yes|no) : "
read YN

case "$YN" in

    yes|Yes|YES|y|Y) echo "[  INFO  ] YESMAN" ;;
    no|NO|No|n|N) echo "[  INFO  ] NOMAN" ;;
    *) echo "[  FAIL  ] 잘못된 입력입니다." 
        exit 1 ;;

esac