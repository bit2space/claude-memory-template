#!/bin/bash

# Memory System Utilities Library
# Shared functions for memory-checkpoint and memory-start scripts

# Error log location
ERROR_LOG="$HOME/.claude/memory-errors.log"

# Get project root by finding .claude directory
get_project_root() {
    local current_dir="$PWD"

    # Try to find .claude directory going up from current directory
    while [[ "$current_dir" != "/" ]]; do
        if [[ -d "$current_dir/.claude" ]]; then
            echo "$current_dir"
            return 0
        fi
        current_dir=$(dirname "$current_dir")
    done

    # If not found, log error
    echo "ERROR: Could not find .claude directory" >> "$ERROR_LOG" 2>&1
    return 1
}

# Get NOW.md path
get_now_path() {
    local project_root
    project_root=$(get_project_root) || return 1
    echo "$project_root/.claude/NOW.md"
}

# Check if NOW.md exists
now_exists() {
    local now_path
    now_path=$(get_now_path) || return 1
    [[ -f "$now_path" ]]
}

# Get current timestamp in HH:MM format
get_timestamp() {
    date '+%H:%M'
}

# Get current date in YYYY-MM-DD format
get_date() {
    date '+%Y-%m-%d'
}

# Check if entry was recently added (within last N minutes)
# Args: $1=file_path, $2=minutes (default 5)
is_recent_duplicate() {
    local file_path="$1"
    local minutes="${2:-5}"
    local now_path
    local filename

    now_path=$(get_now_path) || return 1
    filename=$(basename "$file_path")

    # Look for this filename in COMPLETED section within last N minutes
    # This is a simple check - could be improved with actual time comparison
    grep -q "Modified $filename\|Created $filename\|Edited $filename" "$now_path" 2>/dev/null
}

# Append to a section in NOW.md
# Args: $1=section_header (e.g., "## ✅ COMPLETED"), $2=content_to_append
append_to_section() {
    local section_header="$1"
    local content="$2"
    local now_path
    local temp_file

    now_path=$(get_now_path) || return 1
    temp_file=$(mktemp)

    # Simpler approach: just append after the section header and blank line
    awk -v section="$section_header" -v new_content="$content" '
        BEGIN { section_found=0 }

        # Found the target section
        $0 ~ section {
            section_found=1
            print $0
            # Read and print the next line (usually blank)
            getline
            print $0
            # Now add our new content
            print new_content
            next
        }

        # Print all other lines as-is
        { print $0 }

        END {
            if (!section_found) {
                print "ERROR: Section not found: " section > "/dev/stderr"
            }
        }
    ' "$now_path" > "$temp_file"

    # Atomic move
    mv "$temp_file" "$now_path"
}

# Update "Last Updated" timestamp
update_last_updated() {
    local now_path
    local current_date
    local temp_file

    now_path=$(get_now_path) || return 1
    current_date=$(get_date)
    temp_file=$(mktemp)

    # Replace the last "**Last Updated**:" line
    sed "s/^\*\*Last Updated\*\*:.*/\*\*Last Updated\*\*: $current_date/" "$now_path" > "$temp_file"

    # Atomic move
    mv "$temp_file" "$now_path"
}

# Add file to RELATED FILES section if not already there
# Args: $1=file_path
add_related_file() {
    local file_path="$1"
    local now_path
    local filename

    now_path=$(get_now_path) || return 1
    filename=$(basename "$file_path")

    # Check if file already listed in RELATED FILES
    if grep -q "^- .*$filename" "$now_path" 2>/dev/null; then
        return 0  # Already listed, skip
    fi

    # Append to RELATED FILES section
    append_to_section "## 🔗 RELATED FILES" "- $file_path"
}

# Log action to COMPLETED section
# Args: $1=action_description (e.g., "Modified centrum-dowodzenia.html")
log_action() {
    local action="$1"
    local timestamp
    local entry

    timestamp=$(get_timestamp)
    entry="- [$timestamp] $action"

    append_to_section "## ✅ COMPLETED" "$entry"
}

# Determine action verb based on tool name
# Args: $1=tool_name
get_action_verb() {
    local tool="$1"

    case "$tool" in
        Write) echo "Created" ;;
        Edit) echo "Modified" ;;
        Bash) echo "Ran" ;;
        NotebookEdit) echo "Edited notebook" ;;
        *) echo "Updated" ;;
    esac
}

# Log error to error log file
# Args: $1=error_message
log_error() {
    local error_msg="$1"
    local timestamp

    timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] $error_msg" >> "$ERROR_LOG" 2>&1
}

# Export functions for use in other scripts
export -f get_project_root
export -f get_now_path
export -f now_exists
export -f get_timestamp
export -f get_date
export -f is_recent_duplicate
export -f append_to_section
export -f update_last_updated
export -f add_related_file
export -f log_action
export -f get_action_verb
export -f log_error
