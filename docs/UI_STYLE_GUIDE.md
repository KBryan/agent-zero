# Agent Zero UI Style Guide

> *Clean UI enables flow. Flow enables the future of generative engineering.*

This document establishes the design system and styling conventions for Agent Zero's WebUI. It ensures visual consistency, maintainability, and enables developers to move fast without breaking the experience.

---

## Table of Contents

1. [Design Philosophy](#design-philosophy)
2. [CSS Architecture](#css-architecture)
3. [Design Tokens](#design-tokens)
4. [Component Patterns](#component-patterns)
5. [Theming](#theming)
6. [Naming Conventions](#naming-conventions)
7. [Responsive Design](#responsive-design)
8. [Animation Guidelines](#animation-guidelines)

---

## Design Philosophy

### Core Principles

1. **Dark Mode First** — The default experience is dark. Light mode is an enhancement.
2. **Content First** — Chrome should recede; content should shine.
3. **Minimal Friction** — Every interaction should feel instantaneous and responsive.
4. **Accessibility** — Colors meet WCAG contrast standards; interactions work with keyboard/screen readers.

### Visual Language

- **Depth through layers** — Backgrounds stack: `--bg-base` → `--bg-surface` → `--bg-elevated`
- **Subtle borders** — 1px borders with partial opacity create definition without heaviness
- **Rounded warmth** — Consistent border radius softens the technical feel
- **Typography hierarchy** — Rubik for UI, Roboto Mono for code/data

---

## CSS Architecture

### File Organization

```
webui/
├── index.css              # Core variables, reset, base styles
├── css/
│   ├── tokens.css         # Design tokens (colors, spacing, type) — NEW
│   ├── messages.css       # Chat/message components
│   ├── modals.css         # Modal/dialog components
│   ├── buttons.css        # Button variants
│   ├── forms.css          # Input, textarea, select — NEW
│   ├── tables.css         # Data tables and lists
│   ├── settings.css       # Settings-specific styles
│   └── utilities.css      # Utility classes — NEW
└── components/**/
    └── *.css              # Component-scoped styles (co-located)
```

### Guidelines

- **No CSS frameworks** — We use vanilla CSS with custom properties
- **Native CSS nesting** — Use `&` selector for component organization (modern browser support)
- **Co-locate component styles** — Keep component CSS in `components/ComponentName/ComponentName.css`
- **Avoid deep nesting** — Max 3 levels deep for maintainability

---

## Design Tokens

### Color System

Colors are semantic and theme-aware. Always use CSS custom properties, never hardcoded values.

#### Background Layers

| Token | Dark | Light | Usage |
|-------|------|-------|-------|
| `--bg-base` | `#131313` | `#fafafa` | Page background |
| `--bg-surface` | `#1a1a1a` | `#f0f0f0` | Panels, cards |
| `--bg-elevated` | `#212121` | `#ffffff` | Chat area, modals |
| `--bg-input` | `#131313` | `#e4e4e4` | Form inputs |

#### Content Colors

| Token | Dark | Light | Usage |
|-------|------|-------|-------|
| `--text-primary` | `#ffffff` | `#333333` | Headings, primary text |
| `--text-secondary` | `#d4d4d4` | `#666666` | Body text, descriptions |
| `--text-muted` | `#a0a0a0` | `#888888` | Placeholders, hints |
| `--text-disabled` | `#666666` | `#bbbbbb` | Disabled states |

#### Accent Colors

| Token | Dark | Light | Usage |
|-------|------|-------|-------|
| `--accent-primary` | `#737a81` | `#384653` | Primary buttons, links |
| `--accent-highlight` | `#2b5ab9` | `#2563eb` | Active states, selection |
| `--accent-error` | `#cf6679` | `#b00020` | Errors, destructive |
| `--accent-success` | `#4caf50` | `#4caf50` | Success states |
| `--accent-warning` | `#e79c23` | `#f9a825` | Warnings |

#### Border Colors

| Token | Dark | Light | Usage |
|-------|------|-------|-------|
| `--border-default` | `#444444a8` | `#bdbdbdcf` | Default borders |
| `--border-hover` | `#666666` | `#999999` | Hover states |
| `--border-focus` | `#737a81` | `#384653` | Focus states |

### Spacing Scale

Use the 8px grid system for consistent spacing.

| Token | Value | Usage |
|-------|-------|-------|
| `--space-0` | `0` | None |
| `--space-1` | `4px` (0.25rem) | Tight gaps, icon padding |
| `--space-2` | `8px` (0.5rem) | Small gaps, button padding |
| `--space-3` | `12px` (0.75rem) | Medium gaps |
| `--space-4` | `16px` (1rem) | Standard padding |
| `--space-5` | `24px` (1.5rem) | Section padding |
| `--space-6` | `32px` (2rem) | Large gaps |
| `--space-8` | `48px` (3rem) | Extra large |
| `--space-10` | `64px` (4rem) | Section breaks |

### Border Radius Scale

| Token | Value | Usage |
|-------|-------|-------|
| `--radius-sm` | `4px` | Small elements, tags |
| `--radius-md` | `8px` | Buttons, inputs |
| `--radius-lg` | `12px` | Cards, panels |
| `--radius-xl` | `18px` | Large cards, messages |
| `--radius-full` | `9999px` | Pills, avatars |

### Typography Scale

| Token | Size | Weight | Usage |
|-------|------|--------|-------|
| `--text-xs` | `0.75rem` (12px) | 400 | Captions, timestamps |
| `--text-sm` | `0.875rem` (14px) | 400 | Body secondary |
| `--text-base` | `1rem` (16px) | 400 | Body text |
| `--text-lg` | `1.125rem` (18px) | 500 | Subheadings |
| `--text-xl` | `1.25rem` (20px) | 600 | Headings |
| `--text-2xl` | `1.5rem` (24px) | 700 | Large headings |

### Transitions

| Token | Value | Usage |
|-------|-------|-------|
| `--transition-fast` | `0.15s ease` | Micro-interactions |
| `--transition-base` | `0.2s ease` | Standard transitions |
| `--transition-slow` | `0.3s ease` | Page transitions |
| `--transition-bounce` | `0.3s cubic-bezier(0.4, 0, 0.2, 1)` | Buttons, playful |

---

## Component Patterns

### Button Patterns

```css
/* Base button */
.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: var(--space-2);
  padding: var(--space-2) var(--space-4);
  border-radius: var(--radius-md);
  font-size: var(--text-sm);
  font-weight: 500;
  transition: all var(--transition-bounce);
}

/* Variants */
.btn--primary { /* Filled, accent color */ }
.btn--secondary { /* Outlined */ }
.btn--ghost { /* Minimal */ }
.btn--danger { /* Destructive */ }

/* Sizes */
.btn--sm { padding: var(--space-1) var(--space-3); }
.btn--md { /* default */ }
.btn--lg { padding: var(--space-3) var(--space-5); }

/* With icon */
.btn--icon { padding: var(--space-2); border-radius: var(--radius-full); }
```

### Form Patterns

```css
/* Input base */
.input {
  width: 100%;
  padding: var(--space-2) var(--space-3);
  border: 1px solid var(--border-default);
  border-radius: var(--radius-md);
  background: var(--bg-input);
  color: var(--text-primary);
  transition: border-color var(--transition-base), box-shadow var(--transition-base);

  &:focus {
    border-color: var(--border-focus);
    box-shadow: 0 0 0 2px var(--accent-primary);
    outline: none;
  }

  &::placeholder {
    color: var(--text-muted);
  }
}

/* States */
.input--error { border-color: var(--accent-error); }
.input--disabled { opacity: 0.5; cursor: not-allowed; }
```

### Card/Panel Patterns

```css
.card {
  background: var(--bg-surface);
  border: 1px solid var(--border-default);
  border-radius: var(--radius-lg);
  padding: var(--space-4);
}

.card--elevated {
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

.card--interactive:hover {
  border-color: var(--border-hover);
}
```

---

## Theming

### Theme Structure

Themes are CSS class-based. The `<body>` element receives either `.theme-dark` or `.theme-light`.

```css
/* Default (dark) */
:root {
  --bg-base: #131313;
  --bg-surface: #1a1a1a;
  /* ... all tokens ... */
}

/* Light mode override */
.theme-light {
  --bg-base: #fafafa;
  --bg-surface: #f0f0f0;
  /* ... overrides only ... */
}
```

### Adding a New Theme

1. Create CSS class with variable overrides
2. Apply class to `<body>` via JavaScript
3. Persist preference in `localStorage`

### Device Detection

The `<body>` also receives device classes for input-specific styling:

```css
.device-pointer { /* Mouse/touchpad users */ }
.device-touch { /* Touch device users */ }
```

---

## Naming Conventions

### BEM Methodology

We follow a simplified BEM (Block, Element, Modifier) approach:

```css
/* Block */
.modal { }

/* Element (child of block) */
.modal__header { }
.modal__content { }
.modal__footer { }

/* Modifier (variant of block/element) */
.modal--large { }
.modal--fullscreen { }
.modal__button--primary { }
```

### State Classes

Use semantic state classes, not style descriptions:

```css
/* Good */
.is-active { }
.is-disabled { }
.is-loading { }
.has-error { }

/* Avoid */
.red { }
.bold { }
.hidden { } /* use attribute or utility instead */
```

### Utility Classes

Use sparingly for one-off adjustments:

```css
.u-sr-only { /* Screen reader only */ }
.u-text-center { }
.u-mt-4 { margin-top: var(--space-4); }
.u-visually-hidden { }
```

---

## Responsive Design

### Breakpoints

| Name | Value | Usage |
|------|-------|-------|
| `sm` | `640px` | Large phones |
| `md` | `768px` | Tablets |
| `lg` | `1024px` | Laptops |
| `xl` | `1280px` | Desktops |

### Mobile-First Approach

```css
.component {
  /* Base mobile styles */
  padding: var(--space-4);

  /* Tablet and up */
  @media (min-width: 768px) {
    padding: var(--space-6);
  }

  /* Desktop and up */
  @media (min-width: 1024px) {
    max-width: 1200px;
    margin: 0 auto;
  }
}
```

### Touch vs Pointer

```css
/* Hover effects only for pointer devices */
@media (hover: hover) and (pointer: fine) {
  .btn:hover {
    background: var(--bg-surface-hover);
  }
}

/* Always show actions on touch */
.device-touch .message-actions {
  opacity: 1;
}
```

---

## Animation Guidelines

### Principles

1. **Purposeful** — Animations guide attention or provide feedback
2. **Subtle** — Never distracting or excessive
3. **Performant** — Use `transform` and `opacity` only (GPU-accelerated)
4. **Respectful** — Honor `prefers-reduced-motion`

### Standard Durations

| Type | Duration | Use For |
|------|----------|---------|
| Micro | `0.15s` | Button states, focus rings |
| Standard | `0.2s` | Hover, toggles |
| Page | `0.3s` | Page transitions, modals |

### Keyframe Animations

```css
@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}

@keyframes slideUp {
  from { 
    opacity: 0;
    transform: translateY(10px);
  }
  to { 
    opacity: 1;
    transform: translateY(0);
  }
}

/* Reduced motion support */
@media (prefers-reduced-motion: reduce) {
  *,
  *::before,
  *::after {
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
  }
}
```

---

## Implementation Checklist

When creating new components:

- [ ] Use semantic HTML elements
- [ ] Apply BEM naming convention
- [ ] Use CSS custom properties for all values
- [ ] Support both dark and light modes
- [ ] Include focus styles for accessibility
- [ ] Test at all breakpoints
- [ ] Verify reduced motion preference
- [ ] Add component to this guide if reusable

---

## Migration Guide

### From Old Styles

| Old Pattern | New Pattern |
|-------------|-------------|
| `--color-background-dark` | `--bg-base` |
| `--color-text-dark` | `--text-primary` |
| `--spacing-md` | `--space-4` |
| `--border-radius` | `--radius-xl` |
| `.button` | `.btn` |
| `.message-user` | `.message--user` |

---

*Last updated: 2026-04-05*
*Maintained by: Agent Zero Core Team*
