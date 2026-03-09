#!/usr/bin/env bash
# Google Tasks Helper Script
# Common operations for managing Google Tasks

set -euo pipefail

ACCOUNT="${GOOGLE_TASKS_ACCOUNT:-chatt.s.alt@gmail.com}"
CONFIG_FILE="${GOOGLE_TASKS_CONFIG:-$HOME/.openclaw/workspace/skills/google-tasks/references/task-lists.json}"

# Load list IDs from config
load_list_id() {
    local list_name="$1"
    if command -v jq >/dev/null 2>&1; then
        jq -r ".lists[\"$list_name\"].id" "$CONFIG_FILE" 2>/dev/null || echo ""
    else
        grep -A2 "\"$list_name\"" "$CONFIG_FILE" | grep '"id"' | cut -d'"' -f4
    fi
}

JARVIS_OPS_ID=$(load_list_id "Jarvis Ops")
SUBHADIP_PRIORITIES_ID=$(load_list_id "Subhadip Priorities")
FOLLOWUPS_ID=$(load_list_id "Follow-ups")

usage() {
    cat <<EOF
Usage: $0 <command> [options]

Commands:
  lists                          List all task lists
  list <list-name>               List tasks in a list
  add <list-name> <title>        Add a new task
  done <list-name> <task-id>     Mark task complete
  update <list-name> <task-id>   Update task
  
Options:
  --notes "text"                 Add notes to task
  --due YYYY-MM-DD               Set due date
  --priority P1|P2|P3            Add priority prefix

Examples:
  $0 list "Subhadip Priorities"
  $0 add "Subhadip Priorities" "Doctor appointment" --due 2026-03-15 --priority P1
  $0 done "Subhadip Priorities" abc123def
EOF
}

cmd_lists() {
    gog tasks lists list --account "$ACCOUNT" --plain
}

cmd_list() {
    local list_name="$1"
    local list_id=$(load_list_id "$list_name")
    if [[ -z "$list_id" ]]; then
        echo "Error: Unknown list '$list_name'" >&2
        exit 1
    fi
    gog tasks list "$list_id" --account "$ACCOUNT" --plain
}

cmd_add() {
    local list_name="$1"
    shift
    local title="$1"
    shift
    local list_id=$(load_list_id "$list_name")
    
    if [[ -z "$list_id" ]]; then
        echo "Error: Unknown list '$list_name'" >&2
        exit 1
    fi
    
    local notes=""
    local due=""
    local priority=""
    
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --notes)
                notes="$2"
                shift 2
                ;;
            --due)
                due="$2"
                shift 2
                ;;
            --priority)
                priority="$2"
                shift 2
                ;;
            *)
                shift
                ;;
        esac
    done
    
    # Add priority prefix if provided
    if [[ -n "$priority" ]]; then
        title="[$priority] $title"
    fi
    
    local cmd="gog tasks add \"$list_id\" --account \"$ACCOUNT\" --title \"$title\""
    
    if [[ -n "$notes" ]]; then
        cmd="$cmd --notes \"$notes\""
    fi
    
    if [[ -n "$due" ]]; then
        cmd="$cmd --due \"$due\""
    fi
    
    eval "$cmd"
}

cmd_done() {
    local list_name="$1"
    local task_id="$2"
    local list_id=$(load_list_id "$list_name")
    
    if [[ -z "$list_id" ]]; then
        echo "Error: Unknown list '$list_name'" >&2
        exit 1
    fi
    
    gog tasks done "$list_id" "$task_id" --account "$ACCOUNT"
}

# Main
case "${1:-}" in
    lists)
        cmd_lists
        ;;
    list)
        shift
        cmd_list "$@"
        ;;
    add)
        shift
        cmd_add "$@"
        ;;
    done)
        shift
        cmd_done "$@"
        ;;
    *)
        usage
        exit 1
        ;;
esac