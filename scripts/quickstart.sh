#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="295"
SKILL_SLUG="uxd-iconography-illustration-consistency"
REPO_URL="https://github.com/vbc-official/uxd-iconography-illustration-consistency.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Icon Library / Style" "Base set (Lucide, Phosphor, Heroicons, Tabler, or custom) and style (outline, duotone, solid)."
  printf '  - %s: %s\n' "UI Size Tiers" "Standard icon sizes used in the product (e.g., 16px inline, 20px buttons/nav, 24px headers)."
  printf '  - %s: %s\n' "Brand Visual Tone" "Geometric/sharp vs. friendly/rounded, affecting cap, join, and corner-radius rules."
  printf '  - %s: %s\n' "Illustration Contexts" "Where spot illustrations appear (empty states, 404s, onboarding cards, feature banners)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] 24x24px master icon grid and keyline template with stroke/cap/radius rules."
  printf '%s\n' "2. [ ] Icon sizing and text-pairing token table (16px, 20px, 24px)."
  printf '%s\n' "3. [ ] UI illustration style guide with dark-mode color mapping."
  printf '%s\n' "4. [ ] SVG hygiene & accessibility checklist (currentColor, aria-hidden vs. aria-label, SVGO optimization)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
