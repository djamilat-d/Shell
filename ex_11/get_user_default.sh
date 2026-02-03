#!/bin/bash

if [ -z "$1" ]; then
  echo "Error." >&2
  exit 1
fi

line=$(grep "^$1:" /etc/passwd)

if [ -z "$line" ]; then
  echo "Error." >&2
  exit 1
fi

home=$(echo "$line" | sed 's/^[^:]*:[^:]*:[^:]*:[^:]*:[^:]*:\([^:]*\):.*$/\1/')
shell=$(echo "$line" | sed 's/.*:\([^:]*\)$/\1/')

echo "Home Directory: $home"
echo "Default Shell: $shell"
