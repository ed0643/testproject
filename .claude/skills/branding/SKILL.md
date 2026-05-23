---
name: branding
description: Apply brand identity and colour scheme to this Next.js project. Updates globals.css (Tailwind v4 CSS variables) and layout.tsx metadata. Invoke with /branding or describe what you want ("make it dark blue and orange", "use brand name Acme, primary #E63946").
---

## What this skill does

Applies branding to two files:

- `src/app/globals.css` — colour tokens and typography via Tailwind v4 `@theme`
- `src/app/layout.tsx` — site title and description metadata

## Step 1: Gather requirements

If the user invoked `/branding` with no arguments, ask them for:

- **Brand name** — used as the site `<title>` (e.g. "Acme", "RedGrice")
- **Tagline / description** — one line for the meta description
- **Primary colour** — hex, named colour, or plain English (e.g. "deep navy", "#E63946")
- **Accent colour** (optional) — for buttons, links, highlights; defaults to a complementary hue
- **Dark mode** — should colours invert for dark mode? (yes/no, default yes)

If the user described colours in plain English, pick a specific hex value that matches the intent and state your choice before applying.

## Step 2: Derive the colour palette

From the primary (and optional accent), derive a full set of tokens:

| Token                | Purpose                                                          |
| -------------------- | ---------------------------------------------------------------- |
| `--color-primary`    | Main brand colour — headers, key UI                              |
| `--color-primary-fg` | Text on top of primary (white or dark, whichever passes WCAG AA) |
| `--color-accent`     | CTAs, links, interactive elements                                |
| `--color-accent-fg`  | Text on top of accent                                            |
| `--color-background` | Page background                                                  |
| `--color-foreground` | Body text                                                        |
| `--color-muted`      | Subtle backgrounds, borders                                      |
| `--color-muted-fg`   | Placeholder / secondary text                                     |

Rules:

- `--color-primary-fg` and `--color-accent-fg` must have ≥4.5:1 contrast ratio against their background (WCAG AA). Pick white or a near-black.
- For dark mode: darken backgrounds (~#0a0a0a base), lighten foreground (~#ededed), adjust primary/accent brightness so they remain readable.
- Keep the existing `--font-sans` and `--font-mono` variables unless the user specifies fonts.

## Step 3: Update globals.css

Replace the `:root`, `@theme inline`, and `@media (prefers-color-scheme: dark)` blocks. Preserve the `@import "tailwindcss"` line and any `body` rules. Use this structure:

```css
@import "tailwindcss";

:root {
  --background: #ffffff;
  --foreground: #171717;
  --muted: #f5f5f5;
  --muted-fg: #737373;
  --primary: /* chosen hex */;
  --primary-fg: /* white or dark */;
  --accent: /* chosen hex */;
  --accent-fg: /* white or dark */;
}

@theme inline {
  --color-background: var(--background);
  --color-foreground: var(--foreground);
  --color-muted: var(--muted);
  --color-muted-fg: var(--muted-fg);
  --color-primary: var(--primary);
  --color-primary-fg: var(--primary-fg);
  --color-accent: var(--accent);
  --color-accent-fg: var(--accent-fg);
  --font-sans: var(--font-geist-sans);
  --font-mono: var(--font-geist-mono);
}

@media (prefers-color-scheme: dark) {
  :root {
    --background: #0a0a0a;
    --foreground: #ededed;
    --muted: #1a1a1a;
    --muted-fg: #a3a3a3;
    --primary: /* dark-mode adjusted */;
    --primary-fg: /* dark-mode adjusted */;
    --accent: /* dark-mode adjusted */;
    --accent-fg: /* dark-mode adjusted */;
  }
}

body {
  background: var(--background);
  color: var(--foreground);
  font-family: Arial, Helvetica, sans-serif;
}
```

## Step 4: Update layout.tsx metadata

Update the `metadata` export only — do not touch fonts, imports, or JSX:

```ts
export const metadata: Metadata = {
  title: "<Brand name>",
  description: "<Tagline>",
};
```

## Step 5: Summarise

After writing both files, tell the user:

- The exact hex values chosen for each token (light and dark mode)
- Which file was changed and what
- That they can run `npm run dev` to preview, or use `/verify` to confirm it looks right
- That they can re-run `/branding` anytime to iterate
