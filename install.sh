#!/usr/bin/env bash
set -euo pipefail

# Deploy finalized global research rules, preferences, 13 agents, and skills into ~/.gemini/config/.
# Default mode uses symlinks so `git pull` keeps local machines and remote servers in sync.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_ROOT="${HOME}/.gemini/config"
MODE="symlink"
FORCE=0
ACTION="install"
INIT_HOST_ENV=0

usage() {
  cat <<'EOF'
Usage: ./install.sh [options]

Options:
  --symlink         Link files into ~/.gemini/config/ (default; best with git pull)
  --copy            Copy files into ~/.gemini/config/ instead of symlinking
  --target DIR      Override target directory (default: ~/.gemini/config)
  --init-host-env   Create local rules/host-env.md from template if missing (untracked by Git)
  --force           Back up conflicting non-managed files and replace them
  --uninstall       Remove symlinks pointing to this repository from target directory
  -h, --help        Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --symlink) MODE="symlink"; shift ;;
    --copy) MODE="copy"; shift ;;
    --target)
      [[ $# -ge 2 ]] || { echo "Error: --target requires a directory" >&2; exit 1; }
      TARGET_ROOT="$2"
      shift 2
      ;;
    --init-host-env) INIT_HOST_ENV=1; shift ;;
    --force) FORCE=1; shift ;;
    --uninstall) ACTION="uninstall"; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

BACKUP_SUFFIX=".bak.$(date +%Y%m%d%H%M%S)"

install_item() {
  local src="$1"
  local dst="$2"
  local dst_dir
  dst_dir="$(dirname "$dst")"
  mkdir -p "$dst_dir"

  if [[ -L "$dst" ]]; then
    local current_target
    current_target="$(readlink -f "$dst" 2>/dev/null || readlink "$dst")"
    if [[ "$current_target" == "$src" && "$MODE" == "symlink" ]]; then
      echo "[ok]      already linked: $dst"
      return 0
    fi
    if [[ $FORCE -eq 1 ]]; then
      rm -f "$dst"
    else
      echo "[skip]    existing symlink at $dst (use --force to replace)"
      return 0
    fi
  elif [[ -e "$dst" ]]; then
    if [[ $FORCE -eq 1 ]]; then
      mv "$dst" "${dst}${BACKUP_SUFFIX}"
      echo "[backup]  ${dst} -> ${dst}${BACKUP_SUFFIX}"
    else
      echo "[skip]    existing file/dir at $dst (use --force to back up and replace)"
      return 0
    fi
  fi

  if [[ "$MODE" == "symlink" ]]; then
    ln -s "$src" "$dst"
    echo "[linked]  $dst -> $src"
  else
    cp -r "$src" "$dst"
    echo "[copied]  $dst"
  fi
}

uninstall_item() {
  local src="$1"
  local dst="$2"
  if [[ -L "$dst" ]]; then
    local current_target
    current_target="$(readlink -f "$dst" 2>/dev/null || readlink "$dst")"
    if [[ "$current_target" == "$src" ]]; then
      rm -f "$dst"
      echo "[removed] $dst"
    else
      echo "[skip]    symlink points elsewhere: $dst"
    fi
  elif [[ -e "$dst" ]]; then
    echo "[skip]    not a symlink (leaving untouched): $dst"
  else
    echo "[absent]  $dst"
  fi
}

run_action() {
  local fn="$1"

  # 1. Core global rules
  "$fn" "${SCRIPT_DIR}/AGENTS.md" "${TARGET_ROOT}/AGENTS.md"

  # 2. Modular rules (personal preferences + optional untracked host-env.md)
  for rule_file in "${SCRIPT_DIR}"/rules/*.md; do
    [[ -f "$rule_file" ]] || continue
    "$fn" "$rule_file" "${TARGET_ROOT}/rules/$(basename "$rule_file")"
  done

  # 3. Thirteen general agents
  for agent_file in "${SCRIPT_DIR}"/agents/*.md; do
    [[ -f "$agent_file" ]] || continue
    "$fn" "$agent_file" "${TARGET_ROOT}/agents/$(basename "$agent_file")"
  done

  # 4. Global skills
  for skill_dir in "${SCRIPT_DIR}"/skills/*/; do
    [[ -d "$skill_dir" ]] || continue
    local skill_name
    skill_name="$(basename "$skill_dir")"
    "$fn" "${skill_dir%/}" "${TARGET_ROOT}/skills/${skill_name}"
  done
}

if [[ "$ACTION" == "uninstall" ]]; then
  echo "Uninstalling links pointing to ${SCRIPT_DIR} from ${TARGET_ROOT}..."
  run_action uninstall_item
else
  if [[ $INIT_HOST_ENV -eq 1 && ! -f "${SCRIPT_DIR}/rules/host-env.md" ]]; then
    cp "${SCRIPT_DIR}/templates/host-env.md.example" "${SCRIPT_DIR}/rules/host-env.md"
    echo "[created] ${SCRIPT_DIR}/rules/host-env.md (edit for this server; excluded from Git)"
  fi

  echo "Installing (${MODE}) global research agents from ${SCRIPT_DIR} to ${TARGET_ROOT}..."
  mkdir -p "${TARGET_ROOT}/rules" "${TARGET_ROOT}/agents" "${TARGET_ROOT}/skills"
  run_action install_item

  if [[ ! -f "${SCRIPT_DIR}/rules/host-env.md" ]]; then
    echo ""
    echo "[tip]     Per-server config not found. Run './install.sh --init-host-env' to create"
    echo "          rules/host-env.md (untracked by Git) for this server's public data paths & scheduler."
  fi

  echo ""
  echo "Done. Installed:"
  echo "  - Core rules:   AGENTS.md"
  echo "  - Preferences:  rules/user-preferences.md"
  echo "  - Agents (13):  prompt-refiner, research-planner, literature-data-manager, method-critic,"
  echo "                  execution-orchestrator, agent-builder, env-deployer, data-analyst,"
  echo "                  acceptance-auditor, project-recorder, result-presenter, project-archiver,"
  echo "                  team-optimizer"
  echo "  - Skills (3):   /team-builder, /design-interview, /skill-discovery"
  echo ""
  echo "Notes:"
  echo "  - On older Linux/HPC hosts without sandbox support, CLI automatically falls back to request-review."
  echo "  - For hosted cloud Remote Agents (agy --remote-agent / antigravity.google.com),"
  echo "    upload skills via Plugins > Skills or place rules/agents inside your attached Git repository."
fi
