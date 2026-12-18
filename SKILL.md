---
name: uxd-iconography-illustration-consistency
description: >-
  Use when: Standardizing a mixed bag of icons sourced from multiple libraries or custom SVGs. Establishes unified iconography and UI illustration standards covering optical bounding boxes, stroke weights, corner radii, sizing tiers, and semantic usage. Produces: 24x24px master icon grid and keyline template with stroke/cap/radius rules. | Kích hoạt khi cần: Chuẩn hóa lưới Icon, độ dày nét vẽ và quy tắc minh họa UI đồng nhất - Thiết lập bộ quy chuẩn biểu tượng và minh họa giao diện thống nhất về khung bao quang học, độ dày nét, bán kính bo góc, phân cấp kích thước và ngữ nghĩa sử dụng..
---

# Consistent Icon Grids, Stroke Weights, and UI Illustration Rules (Chuẩn hóa lưới Icon, độ dày nét vẽ và quy tắc minh họa UI đồng nhất)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** UI/UX & Design Systems | **Repository:** `vbc-official/uxd-iconography-illustration-consistency`
> **VI Summary:** Thiết lập bộ quy chuẩn biểu tượng và minh họa giao diện thống nhất về khung bao quang học, độ dày nét, bán kính bo góc, phân cấp kích thước và ngữ nghĩa sử dụng.

## 1. When to Use / Khi nào kích hoạt
- Standardizing a mixed bag of icons sourced from multiple libraries or custom SVGs.
- Creating a custom icon set or onboarding/empty-state illustration system for a design system.
- Fixing blurry, misaligned, or visually imbalanced icons next to text labels.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Maintain uniform visual weight across all icons by balancing stroke thickness, corner radius, and optical area inside a shared keyline grid.
- Never mix outline and filled styles arbitrarily within the same UI context; reserve filled variants strictly for active/selected states.
- Treat UI illustrations as functional communication (empty states, onboarding), keeping them lightweight, theme-aware, and free of text baked into SVGs.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Icon Library / Style** | Base set (Lucide, Phosphor, Heroicons, Tabler, or custom) and style (outline, duotone, solid). |
| **UI Size Tiers** | Standard icon sizes used in the product (e.g., 16px inline, 20px buttons/nav, 24px headers). |
| **Brand Visual Tone** | Geometric/sharp vs. friendly/rounded, affecting cap, join, and corner-radius rules. |
| **Illustration Contexts** | Where spot illustrations appear (empty states, 404s, onboarding cards, feature banners). |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Optical Padding Rule: Maintain >= 2px clear padding inside a 24x24px viewBox (20x20px max artwork).
- Stroke-to-Size Ratio: 1.5px stroke for 16-20px icons; 1.75px-2px stroke for 24px icons; never scale strokes non-uniformly.
- Icon-Only Accessibility: Any interactive icon without visible text MUST have an accessible name (aria-label) and >= 44x44px tap target.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Mixing 1px thin icons from one pack with 2.5px chunky icons from another on the same toolbar.
- [!] Exporting icons with hardcoded fill='#111827', breaking dark mode and hover color inheritance.
- [!] Using ambiguous abstract icons (e.g., lightning bolt, magic wand, gear) without text labels or tooltips.

### Verification Checklist
- [ ] 24x24px master icon grid and keyline template with stroke/cap/radius rules.
- [ ] Icon sizing and text-pairing token table (16px, 20px, 24px).
- [ ] UI illustration style guide with dark-mode color mapping.
- [ ] SVG hygiene & accessibility checklist (currentColor, aria-hidden vs. aria-label, SVGO optimization).
