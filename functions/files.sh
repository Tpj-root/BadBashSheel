#!/bin/bash

mkcd() {
    mkdir -p "$1" && cd "$1"
}

backup_file() {
    if [ -f "$1" ]; then
        cp "$1" "$1.bak"
        echo "Backup created: $1.bak"
    else
        echo "File not found"
    fi
}