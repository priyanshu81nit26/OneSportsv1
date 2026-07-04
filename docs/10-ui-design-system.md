# 10 — UI Design System & Premium-Feel Checklist

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Design + Architect. Last updated: 2026-07-04. Theme: **dark glassmorphism**, unified across every screen. Single token source in `packages/design_system`; features consume tokens only.

## 1. Color tokens
**Dark (default)**
```
bg.base #0D1117 · bg.elevated #131A24
glass.fill rgba(255,255,255,0.06–0.14) · glass.stroke 1px gradient hairline
text.primary #F2F5F9 · text.secondary #A7B0BE · text.tertiary #6B7482
accent.gradient #2E8BFF→#23E0C8 (blue→cyan, primary CTA/active)
accent.alt #8B5CF6→#EC4899 (purple→pink, highlights)
success #22C55E · warning #F5A524 · error #F04438 · info #2E8BFF
```
**Light** mirrors semantics: bg.base #F6F8FB, bg.elevated #FFFFFF, glass fill rgba(13,17,23,0.04–0.08), text.primary #0D1117, same accents. All pairings pass **WCAG AA** (≥4.5:1 body, ≥3:1 large) — contrast is a token-review gate.

## 2. Spacing (8px grid) & radius
```
space xs4 sm8 md12 lg16 xl24 2xl32 3xl48 · screen pad 16 · card pad 16 · section gap 24
radius sm8 md12 lg16 xl20 2xl24 pill999 · cards 16–24 · buttons pill · sheets top24 · inputs12
```

## 3. Glass surfaces
`GlassCard`: BackdropFilter blur σ18–24, glass.fill, 1px gradient stroke, radius lg/xl, inner top highlight, shadow y+8 blur24 @30%. Gradient-corner glow used sparingly. Max 2 blur layers (low-end perf).

## 4. Typography (Inter or Outfit; Noto Sans Devanagari for Hindi)
```
display 32/700/-0.5 · h1 24/700 · h2 20/600 · title 17/600 · body 15/400/1.4 · label 13/500 · caption 12/400
```
Test Hindi vertical metrics/overflow.

## 5. Motion
```
duration fast120 base220 slow360 · curve standard easeOutCubic · emphasized easeInOutCubicEmphasized
Uses: page transitions (shared-element event cards), button press (scale0.97), skeleton shimmer,
pull-to-refresh, success checkmark+confetti. Honor reduce-motion.
```

## 6. Iconography
Rounded/filled — **Phosphor** (primary) / Lucide. 24px grid, touch ≥48dp. Category colors: sports=blue, cultural=purple, fitness=green, academic=orange, eSports=red (matches map pins + calendar).

## 7. Core components (`ui_kit`)
GlassCard · GradientButton (pill, glow) · PillChip/FilterChip · SkeletonLoader · EmptyState · ErrorState · OfflineBanner · AvatarStack (social proof) · StatCard · ScoreTile · RadiusSlider · EventCard · BottomSheetCard · SegmentedToggle (map↔list) · QrTicket · SyncStatusDot. Each ships all UX states + light/dark.

## 8. Illustrations
V1: a **licensed library** (e.g. Storyset/unDraw) recolored to the dark-glass tokens (onboarding, empty, error, offline), bundled as assets; a **bespoke set is commissioned post-launch** once brand identity settles ([ADR-008](ADR/ADR-008-v1-design-scope.md)). One consistent style regardless of source.

## 9. Theming implementation
`ThemeExtension` tokens read by Material + `ui_kit`. **V1 ships dark-only**; the token system is fully theme-able but the **light toggle is hidden until post-launch** ([ADR-008](ADR/ADR-008-v1-design-scope.md)) — Settings shows "Dark" without an active switch. No feature declares raw `Color`/`TextStyle`/`EdgeInsets`. The light-token column above is defined so light mode is a config, not a rewrite, when enabled.

---

## 10. Premium-feel checklist (gate before a screen is "done")
**Five states:** ☐ loading skeleton ☐ empty (illustration+CTA) ☐ error (illustration+retry) ☐ no-network (banner+cached+auto-retry) ☐ success (checkmark+confetti+haptic).
**Micro-interactions:** ☐ button press scale+glow ☐ shared-element card→detail ☐ pull-to-refresh + swipe-bookmark ☐ spring bottom sheets ☐ reduce-motion honored.
**Haptics:** ☐ selection light ☐ payment/registration success ☐ conflict/error warning.
**Visual polish:** ☐ consistent glass+hairline ☐ strict 8px rhythm ☐ realistic content (no lorem) ☐ shareable artifacts pixel-crafted (stat card, event share card, live-score OG).
**Performance (India):** ☐ FMP<2s on 3G ☐ progressive images (blur→med→full) ☐ lazy-load + WebP 3 sizes ☐ 60fps on 2GB/Android8 ☐ low-bandwidth mode ☐ cold-start budget, no white flash.
**Accessibility (AA):** ☐ contrast ☐ ≥48dp targets ☐ screen-reader labels + focus order ☐ text scaling (Hindi overflow) ☐ not color-only.
**Nav/gestures:** ☐ 5-tab consistent ☐ swipe tabs ☐ long-press quick actions ☐ pinch-zoom ☐ deep links land + back-stack.
**Copy:** ☐ human microcopy EN+HI ☐ errors say what to do next.
**Sign-off:** reviewed on a real low-end device, EN+HI, dark+light.
