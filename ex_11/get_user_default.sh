#!/bin/bash

usr="$1"

repertoir(){
local line=$(grep "^$1:" /etc/passwd)
 if [ -z "$1" ] || [ -z "$line" ]; then
    echo "Error." >&2
    exit 1
 fi

grep "^$1:" /etc/passwd | sed 's,^.*:.*:.*:.*:.*:\([^:]*\):\([^:]*\)$,Home Directory: \1\nDefault Shell: \2,'

}
repertoir "$usr"

