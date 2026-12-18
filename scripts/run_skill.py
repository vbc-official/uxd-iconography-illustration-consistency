#!/usr/bin/env python3
"""Python runner and input validator for uxd-iconography-illustration-consistency."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "295",
  "slug": "uxd-iconography-illustration-consistency",
  "title": "Consistent Icon Grids, Stroke Weights, and UI Illustration Rules",
  "description": "Establishes unified iconography and UI illustration standards covering optical bounding boxes, stroke weights, corner radii, sizing tiers, and semantic usage.",
  "category": "UI/UX & Design Systems",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Icon Library / Style",
      "detail": "Base set (Lucide, Phosphor, Heroicons, Tabler, or custom) and style (outline, duotone, solid)."
    },
    {
      "field": "UI Size Tiers",
      "detail": "Standard icon sizes used in the product (e.g., 16px inline, 20px buttons/nav, 24px headers)."
    },
    {
      "field": "Brand Visual Tone",
      "detail": "Geometric/sharp vs. friendly/rounded, affecting cap, join, and corner-radius rules."
    },
    {
      "field": "Illustration Contexts",
      "detail": "Where spot illustrations appear (empty states, 404s, onboarding cards, feature banners)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Define the Master Grid & Optical Keylines",
      "actions": [
        "Standardize on a 24x24px (or 20x20px) master artboard with a 2px live-area padding (20x20px active zone inside 24x24px).",
        "Use keyline guides (circle, square, vertical/horizontal rectangles) so wide, tall, and round icons share equal optical mass."
      ]
    },
    {
      "stepTitle": "Lock Stroke, Cap, Join, and Radius Rules",
      "actions": [
        "Set a consistent stroke weight (e.g., 1.5px at 16-20px, 2px at 24px) and consistent stroke-linecap/linejoin (round vs. square).",
        "Align horizontal and vertical strokes to whole pixel coordinates to avoid sub-pixel anti-aliasing blur."
      ]
    },
    {
      "stepTitle": "Standardize Sizing Tiers & Text Alignment",
      "actions": [
        "Map icon sizes to typography tiers (e.g., 16px icon for 14px body/buttons, 20px icon for 16px nav/inputs, 24px for standalone header actions).",
        "Vertically center icons against text cap-height/x-height and apply currentColor so icons inherit semantic text tokens."
      ]
    },
    {
      "stepTitle": "Define Illustration Palette & Theme Rules",
      "actions": [
        "Limit UI illustrations to 2-3 brand/neutral semantic colors so they adapt cleanly to dark mode and never clash with status alerts.",
        "Keep illustrations clean SVG vectors (< 15-30KB) without embedded raster bitmaps or hardcoded text."
      ]
    },
    {
      "stepTitle": "Audit Accessibility & SVG Hygiene",
      "actions": [
        "Mark decorative icons (paired with visible text) aria-hidden='true'; require descriptive aria-label or <title> on standalone icon-only buttons.",
        "Strip unnecessary editor metadata, hidden layers, and inline fixed fills from exported SVGs."
      ]
    }
  ],
  "rules": [
    "Optical Padding Rule: Maintain >= 2px clear padding inside a 24x24px viewBox (20x20px max artwork).",
    "Stroke-to-Size Ratio: 1.5px stroke for 16-20px icons; 1.75px-2px stroke for 24px icons; never scale strokes non-uniformly.",
    "Icon-Only Accessibility: Any interactive icon without visible text MUST have an accessible name (aria-label) and >= 44x44px tap target."
  ],
  "pitfalls": [
    "Mixing 1px thin icons from one pack with 2.5px chunky icons from another on the same toolbar.",
    "Exporting icons with hardcoded fill='#111827', breaking dark mode and hover color inheritance.",
    "Using ambiguous abstract icons (e.g., lightning bolt, magic wand, gear) without text labels or tooltips."
  ],
  "checklist": [
    "24x24px master icon grid and keyline template with stroke/cap/radius rules.",
    "Icon sizing and text-pairing token table (16px, 20px, 24px).",
    "UI illustration style guide with dark-mode color mapping.",
    "SVG hygiene & accessibility checklist (currentColor, aria-hidden vs. aria-label, SVGO optimization)."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
