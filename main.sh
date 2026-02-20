#!/bin/bash

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Load config
source "$BASE_DIR/config.sh"

load_folder() {
    local folder="$1"
    if [ -d "$folder" ]; then
        for file in "$folder"/*.sh; do
            [ -f "$file" ] && source "$file"
        done
    fi
}

# Conditional loading
[ "$ENABLE_ALIASES" = true ] && load_folder "$BASE_DIR/aliases"
[ "$ENABLE_FUNCTIONS" = true ] && load_folder "$BASE_DIR/functions"
[ "$ENABLE_PROJECTS" = true ] && load_folder "$BASE_DIR/projects"