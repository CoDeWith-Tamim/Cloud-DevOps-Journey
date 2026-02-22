#!/bin/bash

# =====Challange script starting =====
create_project_folder() {
    local folder_name="$1"

    if [[ -d "$folder_name" ]]; then
        echo "📁 Folder already exists: $folder_name"
    else
        mkdir -p "$folder_name"
        echo "✅ Folder created: $folder_name"
    fi

    local file_path="$folder_name/created.txt"

    {
        echo "Folder Name : $folder_name"
        echo "Created At  : $(date '+%Y-%m-%d %H:%M:%S')"
        echo "Created By  : $USER"
    } > "$file_path"

    echo "📝 created.txt file generated inside $folder_name"
}

# ===== Main Script =====

read -rp "Enter folder name: " user_folder

if [[ -z "$user_folder" ]]; then
    echo "❌ Folder name cannot be empty!"
    exit 1
fi

create_project_folder "$user_folder"
