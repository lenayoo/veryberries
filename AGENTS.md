# AGENTS.md - Very Berry Days

## 1. Project Overview

- Brand: Verydays
- Existing App: Very Berry Days
- Project: /Users/lena/verydays/veryberries
- Framework: Flutter

Very Berry Days is a simple personal planner
where small daily accomplishments become
berries on a growing bunch of grapes.

Core philosophy:

"One little berry at a time."

Every small accomplishment matters.

The application must feel joyful, friendly,
simple, and free from productivity pressure.

## 2. Update Strategy

Redesign the existing application.

- Inspect the existing project first.
- Preserve existing user data.
- Preserve existing bundle IDs.
- Preserve existing signing configuration.
- Preserve existing platform support.
- Preserve the original grape app icon.
- Preserve existing localization.
- Do not create a separate application.
- Do not rename the published app without approval.

Visual redesign and new features described
in this document are allowed.

## 3. Core User Experience

The user should only need to:

1. Open the application.
2. Add a todo.
3. Complete the todo.
4. Enjoy watching their grapes grow.

No unnecessary steps.

No mandatory login, onboarding questionnaires,
categories, difficulty ratings, or complex
productivity systems.

The core application must work offline.

## 4. Navigation

Use three bottom navigation tabs:

1. Today
2. Planner
3. Intentions

Today opens by default.

## 5. Today Screen

Display the following components:

1. Current date and month
2. Compact interactive calendar
3. Daily grape bunch
4. Monthly goals
5. Daily todo list

### Calendar

- Default to today's date.
- Highlight the selected date.
- Allow users to select another date.
- Load data for the selected date.

### Todo Management

Support:

- Add a todo using a simple input.
- Edit a todo.
- Delete a todo.
- Complete a todo with one tap.
- Undo completion.
- Move a todo to another date.

Avoid requiring descriptions, categories,
priorities, or additional information.

The title and date are sufficient to create
a todo.

### Monthly Goals

- Display monthly goals.
- Allow creation, editing, and deletion.
- Preserve previous monthly goals.
- Show goals belonging to the selected
  year and month.

## 6. Grape Growth System

The grape bunch is the central visual identity
of the application.

### Core Rules

- One completed daily todo equals one grape.
- Completing a todo adds one grape.
- Uncompleting a todo removes one grape.
- Deleting a completed todo updates the bunch.
- Moving a completed todo updates both dates.
- Monthly goals do not create daily grapes.
- Personal intentions do not create grapes.

### Data Integrity

The grape count must be derived directly
from completed todos for the selected date.

Do not maintain a separate grape counter
that can become inconsistent.

Repeated taps must not generate duplicate grapes.

Empty dates must display an empty grape stem
or a gentle starting state.

### Visual Feedback

When completing a todo:

- Animate a grape appearing on the bunch.
- Use a short, gentle pop animation.
- Update the completed task count immediately.
- Use optional light haptic feedback.

When all daily todos are completed:

- Show a completed bunch.
- Display a short positive message.
- Play a small celebration animation.

Do not show completion celebrations when
there are zero todos.

A complete day means all todos for that
date are currently completed.

### Large Todo Counts

When many todos are completed:

- Keep the grape illustration compact.
- Display up to 12 individual grapes.
- Display additional completed todos as +N.
- Always preserve the actual completed count.

Do not encourage users to create unnecessary
tasks just to collect more grapes.

### Psychology

Do not implement:

- Lost streak penalties.
- Competitive rankings.
- Productivity scores.
- Countdown pressure.
- Punishments for incomplete tasks.

Celebrate progress without creating guilt.

## 7. Planner Screen

Provide two calendar views.

### Weekly View

- Default planner view.
- Monday through Sunday.
- Display todos grouped by date.
- Display a small grape completion indicator.
- Navigate to previous and next weeks.
- Allow users to select and edit daily todos.

### Monthly View

Use a calendar icon to switch between
weekly and monthly views.

- Display a complete monthly calendar.
- Highlight today.
- Display a small berry indicator for
  dates with completed todos.
- Navigate between months.
- Select any date to view its todos.

All screens must share the same todo data.

## 8. Intentions Screen

A simple space for personal commitments
and life principles.

- Add intentions.
- Edit intentions.
- Delete intentions.
- Reorder intentions.
- Store intentions permanently until deleted.

Intentions are not todos.

Do not add checkboxes, streaks,
or grape rewards to intentions.

## 9. Date-Based Storage

Maintain the original date-based storage rules.

- Daily todos: yyyy-MM-dd
- Monthly goals: yyyy-MM
- Intentions: independent storage

On launch, resume, and date change:

- Detect the current local date and month.
- Refresh data for the appropriate date.
- Display today's todos by default.
- Preserve explicitly selected historical dates.

Past todos and monthly goals must remain stored.

Never delete previous records as part of
daily or monthly reset behavior.

A new day starts with its own todo list
and its own grape bunch.

## 10. Localization

Support:

- English
- Japanese
- Korean

Follow the system language automatically.

Unsupported languages default to English.

Localize all user-facing interface strings,
including:

- Navigation tabs
- Dates
- Calendar labels
- Todo actions
- Monthly goals
- Personal intentions
- Empty states
- Celebration messages
- Error and confirmation dialogs

Do not hardcode UI strings inside widgets.

Do not translate user-generated content.

Use locale-aware calendar formatting.

Weeks start on Monday.

## 11. Design Requirements

Use the frontend-design skill.

Read DESIGN.md before implementing UI.

Preserve the identity of the existing
purple grape app icon.

Design should feel:

- Cute
- Playful
- Soft
- Friendly
- Minimal
- Refined

The grape bunch must be the main playful
element of the interface.

Keep all other components calm and simple.

Avoid generic AI-generated dashboards,
excessive cards, and unnecessary decorations.

## 12. External Calendar Integration

Not included in this release.

Future updates may investigate:

- Native device calendars
- Google Calendar API
- Google Tasks API

Do not create fake calendar integrations.

## 13. Development Rules

- Reuse existing architecture where practical.
- Keep dependencies minimal.
- Maintain a single source of truth.
- Preserve existing stored records.
- Use safe data migrations when necessary.
- Support accessible text sizes.
- Support reduced motion.
- Use commercially licensed fonts and assets.
- Do not change signing or bundle identifiers.
- Do not publish without approval.

## 14. Testing

Test:

- Todo CRUD operations.
- Todo completion and undo.
- Correct grape count.
- Duplicate completion prevention.
- Deleting completed todos.
- Moving todos between dates.
- Daily and monthly date changes.
- Historical date navigation.
- Monthly goal persistence.
- Personal intention persistence.
- English, Japanese, and Korean.
- English fallback.
- Existing user data migration.
- Application restart persistence.

Run:

flutter analyze
flutter test

Verify builds on all existing supported platforms.

## 15. Definition of Done

- Three working navigation tabs.
- Simple calendar-based todo management.
- Functional grape growth animation.
- Accurate completion state.
- Preserved historical data.
- Complete localization.
- Consistent grape-inspired visual identity.
- Passing tests and build checks.
- Reviewed final screenshots.

## 16. Cross-Platform Support

Target platforms:

- iOS
- Web
- macOS
- Existing supported Android platform, if any

Use a shared Flutter codebase.

Preserve existing platform configurations.

## 17. Automatic Language Detection

Supported languages:

- English (en)
- Japanese (ja)
- Korean (ko)

### Web

- Automatically detect the browser's preferred language.
- Display Japanese for Japanese browser settings.
- Display English for English browser settings.
- Display Korean for Korean browser settings.
- Fall back to English for unsupported languages.

### iOS and macOS

- Automatically follow the system language.
- Update localization when the system locale changes.

Use a shared localization system across all platforms.

Do not maintain separate translation files
for web and native applications.

## 18. Responsive Layout

Support mobile, tablet, web, and macOS layouts.

### Mobile

- Single-column layout.
- Bottom navigation.
- Compact grape illustration.
- Scrollable todo list.

### Desktop and macOS

- Responsive window resizing.
- Left sidebar navigation on wider screens.
- Calendar and todo list displayed side by side.
- Dedicated space for the daily grape bunch.
- Comfortable keyboard and mouse interactions.

Do not simply stretch the mobile layout
across the entire desktop window.

### Data Persistence

Preserve local data on every platform.

- Mobile and macOS: compatible local storage.
- Web: persistent browser storage.
- Verify persistence after application restart
  or browser refresh.

Do not require account registration or introduce
cloud synchronization in this release.

## 19. Cross-Platform Testing

Verify:

- English browser language.
- Japanese browser language.
- Korean browser language.
- Unsupported language fallback.
- macOS system language detection.
- Responsive desktop layouts.
- Window resizing.
- Keyboard and mouse interactions.
- Browser refresh persistence.
- Grape animation across platforms.

Build and verify web, macOS, and iOS.
