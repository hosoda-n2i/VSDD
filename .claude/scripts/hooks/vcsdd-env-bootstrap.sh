#!/usr/bin/env bash
# VCSDD project-local bootstrap (SessionStart hook).
# VCSDD's slash commands resolve their runtime via:
#   process.env.CLAUDE_PLUGIN_ROOT || ~/.claude/plugins/vcsdd-claude-code
# In a project-local install the runtime lives in <project>/.claude, so we
# export CLAUDE_PLUGIN_ROOT pointing there. This makes the install portable:
# it self-heals to the real project path even if the repo is moved/cloned.
set -euo pipefail

# CLAUDE_PROJECT_DIR is provided by Claude Code to hook commands.
# CLAUDE_ENV_FILE is provided to SessionStart hooks; exports written here
# persist into the environment of subsequent Bash commands in the session.
if [[ -n "${CLAUDE_ENV_FILE:-}" && -n "${CLAUDE_PROJECT_DIR:-}" ]]; then
  printf 'export CLAUDE_PLUGIN_ROOT=%q\n' "${CLAUDE_PROJECT_DIR}/.claude" >> "${CLAUDE_ENV_FILE}"
fi

exit 0
