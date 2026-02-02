#!/bin/bash

i=1
while [ $i -le "$1" ]
do
  mkdir -p ex_$(printf "%02d" $i)
  i=$((i + 1))
done
