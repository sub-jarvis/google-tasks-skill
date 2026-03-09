---
name: google-tasks
description: Interact with Google Tasks to manage task lists, add/update/complete tasks, and sync task management with Google Tasks API via the gog CLI tool.
---

# Google Tasks Skill

This skill provides workflows for managing tasks in Google Tasks using the `gog` CLI tool.

## Prerequisites

- `gog` CLI installed and authenticated with Google accounts
- **Two accounts configured:**
  1. `chatt.s.alt@gmail.com` - For Jarvis operational tasks only
  2. `subhadipsas642@gmail.com` - For tasks assigned to Subhadip
- Task list IDs should be stored in `references/task-lists.json`

**Jarvis Tasks (AI operational work):**
```bash
gog auth list
# Should show: chatt.s.alt@gmail.com with tasks scope
```

**Subhadip's Tasks (headless VPS-friendly auth):**
```bash
# Step 1: print auth URL
# gog auth add subhadipsas642@gmail.com --services tasks --remote --step 1

# Step 2: after user completes browser consent and sends back the localhost callback URL
# gog auth add subhadipsas642@gmail.com --services tasks --remote --step 2 --auth-url '<callback-url>'
```

## Quick Reference

### Jarvis Ops (AI work) — chatt.s.alt@gmail.com
```bash
# List all task lists
gog tasks lists list --account chatt.s.alt@gmail.com --plain

# List tasks in Jarvis Ops
gog tasks list TVZUWXdOYUIyVkhaX0x3bQ --account chatt.s.alt@gmail.com --plain

# Add a task with due date
gog tasks add TVZUWXdOYUIyVkhaX0x3bQ --account chatt.s.alt@gmail.com \
  --title "[P1] Task for Jarvis" \
  --notes "Additional context" \
  --due "2026-03-15"

# Mark task complete
gog tasks done TVZUWXdOYUIyVkhaX0x3bQ <task-id> --account chatt.s.alt@gmail.com

# Update task
gog tasks update TVZUWXdOYUIyVkhaX0x3bQ <task-id> --account chatt.s.alt@gmail.com \
  --title "Updated title" \
  --due "2026-03-20"
```

### Subhadip Tasks (Your action items) — subhadipsas642@gmail.com
```bash
# List all task lists
gog tasks lists list --account subhadipsas642@gmail.com --plain

# Add a task to Subhadip Chatterjee's list
# List ID: MDMyNTE3NzkwNTAzNzQ2NDkwNDk6NTc3NjUwNDE5MDExNDEyMDow
gog tasks add MDMyNTE3NzkwNTAzNzQ2NDkwNDk6NTc3NjUwNDE5MDExNDEyMDow --account subhadipsas642@gmail.com \
  --title "[P1] Action item for Subhadip" \
  --notes "Additional context" \
  --due "2026-03-15"

# List tasks in Subhadip Chatterjee's list
gog tasks list MDMyNTE3NzkwNTAzNzQ2NDkwNDk6NTc3NjUwNDE5MDExNDEyMDow --account subhadipsas642@gmail.com --plain
```


## Common Workflows

### Sync Action Items to Google Tasks

**When assigning to Subhadip:**
1. Use account: `subhadipsas642@gmail.com`
2. Use list: `Subhadip Chatterjee's list`
3. List ID: `MDMyNTE3NzkwNTAzNzQ2NDkwNDk6NTc3NjUwNDE5MDExNDEyMDow`
4. Add task with priority prefix: `[P1]`, `[P2]`, or `[P3]`
5. Always include due date when available
6. Add context in notes field
7. Confirm creation
8. Do **not** create Subhadip-assigned tasks in `chatt.s.alt@gmail.com`

**When tracking Jarvis operational work:**
1. Use account: `chatt.s.alt@gmail.com`
2. Use list: Jarvis Ops (`TVZUWXdOYUIyVkhaX0x3bQ`)
3. Same priority and due date conventions
4. Keep only Jarvis-owned tasks in this account

### One-Time Migration Rule

If older Subhadip tasks still exist in Jarvis's legacy list (`Subhadip Priorities` in `chatt.s.alt@gmail.com`):
1. List open tasks in the legacy list
2. Re-create each open task in `subhadipsas642@gmail.com` → `Subhadip Chatterjee's list`
3. Preserve title, due date, and useful notes/context
4. Verify the new copy exists
5. Delete the old open copy from Jarvis's legacy list only after verification
6. Leave completed historical tasks alone unless explicitly asked to clean them up

### Complete a Task

When user confirms something is done:

1. Determine ownership first:
   - If it is a Jarvis/internal task, use `chatt.s.alt@gmail.com`
   - If it is a task assigned to Subhadip, use `subhadipsas642@gmail.com` → `Subhadip Chatterjee's list`
2. Find the task by listing and filtering
3. Use `gog tasks done` to mark complete
4. Verify with list command
5. Update user

### Update Task Due Date

When dates change:

1. Determine the correct account/list from ownership
2. Get task ID from list
3. Use `gog tasks update` with `--due` flag
4. Due format: `YYYY-MM-DD` or RFC3339 with time

## Task List Mapping

### Jarvis Ops (chatt.s.alt@gmail.com)

| List Name | List ID | Purpose |
|-----------|---------|---------|
| Jarvis Ops | TVZUWXdOYUIyVkhaX0x3bQ | My operational tasks |
| Subhadip Priorities | OFRiTjIzc3hWRWUwekYyVg | Legacy user actions (old account) |
| Follow-ups | QlNfN3ZIY25wOXhMMEtjQg | Follow-up reminders |

### Subhadip Lists (subhadipsas642@gmail.com)

| List Name | List ID | Purpose |
|-----------|---------|---------|
| My Tasks | MDMyNTE3NzkwNTAzNzQ2NDkwNDk6MDow | Personal/general tasks owned by Subhadip |
| Subhadip Chatterjee's list | MDMyNTE3NzkwNTAzNzQ2NDkwNDk6NTc3NjUwNDE5MDExNDEyMDow | Tasks assigned to Subhadip by Jarvis |
| Old Google Keep reminders | d080MTE1aXdmU2VUR29UTA | Legacy list; avoid unless explicitly needed |

Load/store list IDs in `references/task-lists.json`.

## Best Practices

- Always use `--plain` flag for readable output
- Include priority tags in titles: `[P1]`, `[P2]`, `[P3]`
- Set due dates when timing is known
- Add notes for context
- Confirm the **correct account and list** before actions (Jarvis vs Subhadip)
- Default rule: if Jarvis is assigning work to Subhadip, use `subhadipsas642@gmail.com` → `Subhadip Chatterjee's list`
- Keep Jarvis-owned tasks only in `chatt.s.alt@gmail.com`
- Avoid using `My Tasks` for Jarvis-assigned items unless explicitly requested
- Use date format `YYYY-MM-DD` for due dates (time component may be ignored by Google Tasks)

## Error Handling

If gog commands fail:
1. Check authentication: `gog auth list`
2. Verify list ID is correct
3. Check account has Tasks API access
4. On a headless VPS, prefer remote/manual re-auth:
   - `gog auth add chatt.s.alt@gmail.com --services tasks --remote --step 1`
   - `gog auth add subhadipsas642@gmail.com --services tasks --remote --step 1`
   - then complete with `--remote --step 2 --auth-url '<callback-url>'`