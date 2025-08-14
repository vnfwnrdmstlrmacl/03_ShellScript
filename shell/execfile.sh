#!/bin/bash

echo -n "Enter Your Filename : "
read FILENAME

echo
# echo $FILENAME
if [ -x "$FILENAME" ]; then
    $FILENAME
fi