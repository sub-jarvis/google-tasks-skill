---
name: google-tasks
description: Interact with Google Tasks to manage task lists, add/update/complete tasks, and sync task management with Google Tasks API via the gog CLI tool.
---

# Google Tasks Skill

This skill provides workflows for managing tasks in Google Tasks using the `gog` CLI tool.

## Prerequisites

- `gog` CLI installed and authenticated with Google account
- Account configured: `chatt.s.alt@gmail.com`
- Environment variable support for account switching if needed

## Quick Reference

### List all task lists
```bash
gog tasks lists list --account chatt.s.alt@gmail.com --plain
```

### List tasks in a list
```bash
gog tasks list <list-id> --account chatt.s.alt@gmail.com --plain
```

### Add a task with due date
```bash
gog tasks add <list-id> --account chatt.s.alt@gmail.com \
  --title "[P1] Task title here" \
  --notes "Additional context" \
  --due "2026-03-15"
```

### Mark task complete
```bash
gog tasks done <list-id> <task-id> --account chatt.s.alt@gmail.com
```

### Update task
```bash
gog tasks update <list-id> <task-id> --account chatt.s.alt@gmail.com \
  --title "Updated title" \
  --due "2026-03-20"
```

## Common Workflows

### Sync Action Items to Google Tasks

When user asks to track something:

1. Identify which list (Jarvis Ops, Subhadip Priorities, or Follow-ups)
2. Add task with appropriate priority prefix: `[P1]`, `[P2]`, or `[P3]`
3. Always include due date when available
4. Add context in notes field
5. Confirm creation with task link

### Complete a Task

When user confirms something is done:

1. Find the task by listing and filtering
2. Use `gog tasks done` to mark complete
3. Verify with list command
4. Update user

### Update Task Due Date

When dates change:

1. Get task ID from list
2. Use `gog tasks update` with `--due` flag
3. Due format: `YYYY-MM-DD` or RFC3339 with time

## Task List Mapping

Standard lists for this user:

| List Name | List ID | Purpose |
|-----------|---------|---------|
| Jarvis Ops | TVZUWXdOYUIyVkhaX0x3bQ | My operational tasks |
| Subhadip Priorities | OFRiTjIzc3hWRWUwekYyVg | User's priority actions |
| Follow-ups | QlNfN3ZIY25wOXhMMEtjQg | Follow-up reminders |

Load from `references/task-lists.json` if available.

## Best Practices

- Always use `--plain` flag for readable output
- Include priority tags in titles: `[P1]`, `[P2]`, `[P3]`
- Set due dates when timing is known
- Add notes for context
- Confirm account: `chatt.s.alt@gmail.com`
- Use date format `YYYY-MM-DD` for due dates (time component may be ignored by Google Tasks)

## Error Handling

If gog commands fail:
1. Check authentication: `gog auth list`
2. Verify list ID is correct
3. Check account has Tasks API access
4. Re-auth if needed: `gog auth add chatt.s.alt@gmail.com --services tasks`