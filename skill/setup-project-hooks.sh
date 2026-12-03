#!/bin/bash
# Instala os hooks do Agent Watch só numa pasta, em <pasta>/.claude/settings.local.json.
# Não mexe no ~/.claude/settings.json global (evita brigar com outros hooks de aprovação).
#
# Uso:  ./setup-project-hooks.sh /caminho/da/pasta            instala
#       ./setup-project-hooks.sh /caminho/da/pasta --remove   remove

set -e
DIR="${1:?Uso: $0 /caminho/da/pasta [--remove]}"
DIR="$(cd "$DIR" && pwd)"
mkdir -p "$DIR/.claude"

export CLAUDE_WATCH_SETTINGS="$DIR/.claude/settings.local.json"
export CLAUDE_WATCH_SKIP_CODEX=1

if [ "$2" = "--remove" ]; then
  exec "$(dirname "$0")/setup-hooks.sh" --remove
fi
exec "$(dirname "$0")/setup-hooks.sh"
