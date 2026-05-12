---
name: Village Arena
colors:
  surface: '#131313'
  surface-dim: '#131313'
  surface-bright: '#393939'
  surface-container-lowest: '#0e0e0e'
  surface-container-low: '#1b1b1b'
  surface-container: '#1f1f1f'
  surface-container-high: '#2a2a2a'
  surface-container-highest: '#353535'
  on-surface: '#e2e2e2'
  on-surface-variant: '#bccbb9'
  inverse-surface: '#e2e2e2'
  inverse-on-surface: '#303030'
  outline: '#869585'
  outline-variant: '#3d4a3d'
  surface-tint: '#4ae176'
  primary: '#4be277'
  on-primary: '#003915'
  primary-container: '#22c55e'
  on-primary-container: '#004b1e'
  inverse-primary: '#006e2f'
  secondary: '#ffb3ad'
  on-secondary: '#68000a'
  secondary-container: '#a40217'
  on-secondary-container: '#ffaea8'
  tertiary: '#c7c7c7'
  on-tertiary: '#2f3131'
  tertiary-container: '#abacac'
  on-tertiary-container: '#3e4041'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#6bff8f'
  primary-fixed-dim: '#4ae176'
  on-primary-fixed: '#002109'
  on-primary-fixed-variant: '#005321'
  secondary-fixed: '#ffdad7'
  secondary-fixed-dim: '#ffb3ad'
  on-secondary-fixed: '#410004'
  on-secondary-fixed-variant: '#930013'
  tertiary-fixed: '#e2e2e2'
  tertiary-fixed-dim: '#c6c6c7'
  on-tertiary-fixed: '#1a1c1c'
  on-tertiary-fixed-variant: '#454747'
  background: '#131313'
  on-background: '#e2e2e2'
  surface-variant: '#353535'
typography:
  display:
    fontFamily: Lexend
    fontSize: 48px
    fontWeight: '800'
    lineHeight: '1.1'
    letterSpacing: -0.04em
  h1:
    fontFamily: Lexend
    fontSize: 32px
    fontWeight: '700'
    lineHeight: '1.2'
    letterSpacing: -0.02em
  h2:
    fontFamily: Lexend
    fontSize: 24px
    fontWeight: '700'
    lineHeight: '1.2'
  body-lg:
    fontFamily: Lexend
    fontSize: 18px
    fontWeight: '500'
    lineHeight: '1.5'
  body-md:
    fontFamily: Lexend
    fontSize: 16px
    fontWeight: '400'
    lineHeight: '1.5'
  button:
    fontFamily: Lexend
    fontSize: 18px
    fontWeight: '700'
    lineHeight: '1'
  label-sm:
    fontFamily: Lexend
    fontSize: 12px
    fontWeight: '600'
    lineHeight: '1'
    letterSpacing: 0.05em
spacing:
  unit: 4px
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 40px
  gutter: 16px
  margin: 20px
---

## Brand & Style

This design system is built on the raw energy of community athletics. It rejects polished corporate minimalism in favor of a **Neo-Brutalist** aesthetic that mirrors the grit of a local sports ground. The visual language is high-impact, utilizing heavy strokes and a "notice board" layout logic that prioritizes immediate utility and legibility.

The target audience is grassroots athletes and village sports organizers who need a rugged, reliable tool that feels like it belongs in a stadium locker room or a community center. The emotional response is one of adrenaline, urgency, and communal pride. Surfaces are flat, borders are thick, and the information hierarchy is unapologetically loud.

## Colors

The palette is driven by the binary nature of sports: Win/Loss, Available/Occupied, In/Out. 

- **Primary (Grass Green):** Used for "Available" slots, success states, and primary action confirmation. It represents the field of play.
- **Secondary (Energetic Red):** Used for "Occupied" slots, competitive match markers, and high-energy alerts.
- **Backgrounds:** A deep, absolute black (#000000) provides the highest possible contrast for the vibrant accents.
- **Foregrounds:** Crisp white (#FFFFFF) is used for primary text and knockout elements to ensure readability under outdoor sunlight.

## Typography

**Lexend** was chosen for its athletic DNA and exceptional readability. The type scale is aggressive, with tight leading and negative letter-spacing on large headings to mimic sports jersey numbering and stadium signage. 

All headings and buttons must be set in Bold or ExtraBold weights. Labels use uppercase styling with increased letter spacing to create a rugged, systematic feel characteristic of community notice boards.

## Layout & Spacing

The design system utilizes a **Fixed Grid** model for mobile (4-column) and a **Fluid Grid** for larger surfaces (12-column). Spacing is strictly mathematical, moving in 4px increments to maintain a tight, disciplined appearance.

Layouts should feel dense and informative. Rather than using whitespace for "breathing room," use it as a structural divider. Gutters are kept narrow (16px) to maximize the "touch area" of interactive components, ensuring athletes can navigate the app easily while on the move or wearing sports gear.

## Elevation & Depth

This system avoids shadows and blurs entirely. Depth is communicated through **Bold Borders** and **Offset Stacks**.

1.  **Level 0:** The base black canvas.
2.  **Level 1:** Containers with a 2px solid white border.
3.  **Level 2 (Interactive):** Elements that appear "pushed" or "stacked." Active buttons should feature a 4px solid offset shadow in the primary color (Green) or secondary color (Red) to indicate their physical presence.

This "hard-edge" approach ensures the UI remains legible in high-glare environments, such as outdoor sports grounds.

## Shapes

The shape language is strictly **Sharp (0px)**. No rounded corners are permitted. Every button, card, and input field is a hard rectangle. This reinforces the rugged, "unrefined" village sports vibe and contrasts with the soft, rounded aesthetic of typical modern apps. This geometric rigidity makes the app feel like a digital extension of the physical scoreboard or field markings.

## Components

- **Buttons:** Massive, full-width blocks with 24px vertical padding. Primary buttons use a solid Green background with Black text. Secondary/Action buttons use a Red background. All buttons feature a 3px Black internal border to separate them from the background.
- **Booking Cards:** High-contrast containers with thick 2px white borders. Use "Grass Green" for the top border of available slots and "Energetic Red" for occupied matches.
- **Chips/Status Badges:** Solid blocks of color with uppercase Bold text. No outlines; use background color to communicate status immediately.
- **Input Fields:** Large, 60px height fields with white borders and a 4px green "focus" offset.
- **Match Organizer (The "Notice Board"):** A list-based component where rows are separated by 2px white lines. Each row features a "Match Type" label in the corner and a large "Join" or "Book" button on the right.
- **Scoreboard Indicators:** Large-format numerals for counts (e.g., "5 Slots Left") using the Display typography weight to mimic a digital scoreboard.