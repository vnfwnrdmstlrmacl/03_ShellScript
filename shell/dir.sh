#!/bin/bash

echo -n "파일 이름 입력 : "
read FILENAME
# echo $FILENAME

if [ -f "$FILENAME" ]; then
    echo "[  OK  ] 일반 파일 입니다"

elif [ -d "$FILENAME" ]; then
    echo "[  OK  ] 디렉터리 파일 입니다"
else
    echo "[ FAIL ] 잘못된 파일 입니다"
    exit 1
fi
