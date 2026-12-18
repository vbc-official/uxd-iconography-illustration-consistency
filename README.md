# Consistent Icon Grids, Stroke Weights, and UI Illustration Rules (Chuẩn hóa lưới Icon, độ dày nét vẽ và quy tắc minh họa UI đồng nhất)

> **Category / Danh mục:** UI/UX & Design Systems | **Repository:** `vbc-official/uxd-iconography-illustration-consistency` | **License:** MIT

- **EN:** Establishes unified iconography and UI illustration standards covering optical bounding boxes, stroke weights, corner radii, sizing tiers, and semantic usage.
- **VI:** **Chuẩn hóa lưới Icon, độ dày nét vẽ và quy tắc minh họa UI đồng nhất** - Thiết lập bộ quy chuẩn biểu tượng và minh họa giao diện thống nhất về khung bao quang học, độ dày nét, bán kính bo góc, phân cấp kích thước và ngữ nghĩa sử dụng.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Consistent Icon Grids, Stroke Weights, and UI Illustration Rules** (**Chuẩn hóa lưới Icon, độ dày nét vẽ và quy tắc minh họa UI đồng nhất**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Standardizing a mixed bag of icons sourced from multiple libraries or custom SVGs.
- Creating a custom icon set or onboarding/empty-state illustration system for a design system.
- Fixing blurry, misaligned, or visually imbalanced icons next to text labels.

**Sample Prompts (EN / VI):**
- *"Use `uxd-iconography-illustration-consistency` to execute Consistent Icon Grids, Stroke Weights, and UI Illustration Rules for my current project."*
- *"Áp dụng skill `uxd-iconography-illustration-consistency` (Chuẩn hóa lưới Icon, độ dày nét vẽ và quy tắc minh họa UI đồng nhất) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Consistent Icon Grids, Stroke Weights, and UI Illustration Rules."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Maintain uniform visual weight across all icons by balancing stroke thickness, corner radius, and optical area inside a shared keyline grid.
- Never mix outline and filled styles arbitrarily within the same UI context; reserve filled variants strictly for active/selected states.
- Treat UI illustrations as functional communication (empty states, onboarding), keeping them lightweight, theme-aware, and free of text baked into SVGs.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Icon Library / Style** | Base set (Lucide, Phosphor, Heroicons, Tabler, or custom) and style (outline, duotone, solid). |
| **UI Size Tiers** | Standard icon sizes used in the product (e.g., 16px inline, 20px buttons/nav, 24px headers). |
| **Brand Visual Tone** | Geometric/sharp vs. friendly/rounded, affecting cap, join, and corner-radius rules. |
| **Illustration Contexts** | Where spot illustrations appear (empty states, 404s, onboarding cards, feature banners). |

**Sample JSON Payload (`input.json`):**
```json
{
  "Icon Library / Style": "<Base set (Lucide, Phosphor, Heroicons, Tabler, o>",
  "UI Size Tiers": "<Standard icon sizes used in the product (e.g., 1>",
  "Brand Visual Tone": "<Geometric/sharp vs. friendly/rounded, affecting >",
  "Illustration Contexts": "<Where spot illustrations appear (empty states, 4>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Define the Master Grid & Optical Keylines
  - Standardize on a 24x24px (or 20x20px) master artboard with a 2px live-area padding (20x20px active zone inside 24x24px).
  - Use keyline guides (circle, square, vertical/horizontal rectangles) so wide, tall, and round icons share equal optical mass.

### Step 2: Lock Stroke, Cap, Join, and Radius Rules
  - Set a consistent stroke weight (e.g., 1.5px at 16-20px, 2px at 24px) and consistent stroke-linecap/linejoin (round vs. square).
  - Align horizontal and vertical strokes to whole pixel coordinates to avoid sub-pixel anti-aliasing blur.

### Step 3: Standardize Sizing Tiers & Text Alignment
  - Map icon sizes to typography tiers (e.g., 16px icon for 14px body/buttons, 20px icon for 16px nav/inputs, 24px for standalone header actions).
  - Vertically center icons against text cap-height/x-height and apply currentColor so icons inherit semantic text tokens.

### Step 4: Define Illustration Palette & Theme Rules
  - Limit UI illustrations to 2-3 brand/neutral semantic colors so they adapt cleanly to dark mode and never clash with status alerts.
  - Keep illustrations clean SVG vectors (< 15-30KB) without embedded raster bitmaps or hardcoded text.

### Step 5: Audit Accessibility & SVG Hygiene
  - Mark decorative icons (paired with visible text) aria-hidden='true'; require descriptive aria-label or <title> on standalone icon-only buttons.
  - Strip unnecessary editor metadata, hidden layers, and inline fixed fills from exported SVGs.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Optical Padding Rule: Maintain >= 2px clear padding inside a 24x24px viewBox (20x20px max artwork).
- Stroke-to-Size Ratio: 1.5px stroke for 16-20px icons; 1.75px-2px stroke for 24px icons; never scale strokes non-uniformly.
- Icon-Only Accessibility: Any interactive icon without visible text MUST have an accessible name (aria-label) and >= 44x44px tap target.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Mixing 1px thin icons from one pack with 2.5px chunky icons from another on the same toolbar.
- [!] Exporting icons with hardcoded fill='#111827', breaking dark mode and hover color inheritance.
- [!] Using ambiguous abstract icons (e.g., lightning bolt, magic wand, gear) without text labels or tooltips.

### Verification Checklist
- [ ] 24x24px master icon grid and keyline template with stroke/cap/radius rules.
- [ ] Icon sizing and text-pairing token table (16px, 20px, 24px).
- [ ] UI illustration style guide with dark-mode color mapping.
- [ ] SVG hygiene & accessibility checklist (currentColor, aria-hidden vs. aria-label, SVGO optimization).

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/uxd-iconography-illustration-consistency.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\uxd-iconography-illustration-consistency` (Windows) or `~/.gemini/config/plugins/uxd-iconography-illustration-consistency` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/uxd-iconography-illustration-consistency/` into `.agents/skills/uxd-iconography-illustration-consistency` or `.claude/skills/uxd-iconography-illustration-consistency`.

### Repository Layout / Cấu trúc tệp
```text
uxd-iconography-illustration-consistency/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/uxd-iconography-illustration-consistency/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
