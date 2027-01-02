# DESIGN.md - Very Berry Days

## Brand Concept

One little berry at a time.

Small accomplishments grow into something
beautiful.

The purple grape app icon is the primary
reference for the entire visual identity.

## Design Principles

1. Delight through simplicity.
2. Celebrate small accomplishments.
3. Make every action effortless.
4. Never create productivity pressure.
5. Keep the grape bunch as the visual hero.

## Color Palette

- Background: #FBF8FF
- Surface: #FFFFFF
- Soft Lilac: #E7D8FA
- Primary Berry Purple: #9454D1
- Deep Grape: #602BA0
- Leaf Green: #83AC46
- Primary Text: #38234F
- Secondary Text: #79678E
- Border: #E5DCEF

Use lavender as a soft background.

Use purple for primary actions and
completed states.

Use green sparingly for grape leaves
and natural accents.

Do not overuse the purple gingham pattern
from the logo.

## Typography

Preferred Latin font: Nunito

Japanese fallback: Noto Sans JP
Korean fallback: Noto Sans KR

Verify commercial-use font licenses.

Use rounded, friendly typography.

Avoid overly decorative fonts.

Recommended sizes:

- Brand title: 28sp
- Page title: 24sp
- Section title: 18sp
- Body: 16sp
- Caption: 12-14sp

Support system font scaling.

## Layout

- Screen horizontal padding: 20dp
- Section spacing: 20-24dp
- Item spacing: 8-12dp
- Corner radius: 12-20dp
- Minimum touch target: 48dp

Prioritize the todo list.

The grape illustration must not consume
too much vertical screen space.

## Grape Illustration

Inspired by the original app icon.

Characteristics:

- Rounded purple grapes
- Soft highlights
- Gentle dimensional appearance
- Green curved stem
- One simple green leaf
- Playful organic arrangement

Use Flutter CustomPainter or lightweight
native rendering where practical.

Reuse suitable existing grape artwork
when available.

Do not use generic emoji as the main
grape growth illustration.

## Grape Animation

When a todo is completed:

- Add one grape to the bunch.
- Animate from a small scale to normal size.
- Use a gentle easing curve.
- Duration: approximately 200-350ms.

When all todos are completed:

- Add subtle sparkles.
- Display a short celebration message.
- Keep the animation under one second.

Do not block further interaction.

Respect reduced-motion preferences.

## Todo Components

Use a rounded checkbox and readable text.

Incomplete state:

- Clear text
- Empty checkbox

Completed state:

- Purple checked circle
- Subtle text strikethrough

Adding a todo should require only one input.

Editing and deletion should be accessible
through clear, discoverable actions.

## Calendar

Use a minimal calendar design.

- Today: purple outline
- Selected date: soft purple background
- Completed activity: small berry indicator
- No activity: neutral appearance

Keep the calendar lightweight.

## Navigation

Three tabs:

- Today: Sun icon
- Planner: Calendar icon
- Intentions: Sprout icon

Active tab: Berry Purple
Inactive tab: Muted neutral

Avoid oversized navigation bars.

## Microcopy

English:

- A fresh little day.
- One little win!
- Look at your berries grow!
- You did it!
- One little berry at a time.

Japanese:

- 新しい一日のはじまり。
- 小さな達成！
- ぶどうが少しずつ育っていくね。
- できたね！

Korean:

- 새로운 하루의 시작.
- 작은 성취 하나!
- 포도송이가 자라고 있어요.
- 오늘도 해냈어요!

Avoid negative messages about
unfinished todos.

## Overall Mood

Cute but not childish.

Playful but not distracting.

Simple enough to use every day.

Distinct enough to be remembered.

## Responsive Design System

Maintain a consistent grape-inspired
visual identity across all screen sizes.

### Responsive Breakpoints

- Mobile: below 600px
- Tablet: 600px to 1023px
- Desktop: 1024px and above

Adapt navigation and layouts to available space.

### Desktop Layout

- Left sidebar: Today, Planner, Intentions
- Main area: Calendar and daily todos
- Side panel: Grape bunch and monthly goals

Use available screen space without creating
unnecessary dashboard components.

### Desktop Interaction

- Visible hover states.
- Keyboard navigation.
- Enter to add a todo.
- Clear keyboard focus indicators.
- Smooth window resizing.

### Localization Typography

- English: Nunito
- Japanese: Noto Sans JP
- Korean: Noto Sans KR

Verify text wrapping, line height,
and readability in every language.

Keep the same colors, grape illustrations,
and visual identity on every platform.
