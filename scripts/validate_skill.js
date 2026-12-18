#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
