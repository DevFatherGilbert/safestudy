# Mini-Capstone Assignment: Your App — Parts A–D
## Mobile Application Development with Flutter & Dart
### University of Rwanda · BSc Information Technology

---

## 1. Overview

| | |
|---|---|
| **Assignment Type** | Group Mini-Capstone (Project-Based) |
| **Teams** | Same teams formed in the earlier progressive project stages (2–3 students per team) |
| **Due Date** | **Indicated on MS Teams **  |
| **Weight** | **15% of Continuous Assessment** |
| **LOs Assessed** | LO1, LO2, LO3, LO4, LO9 |
| **Submission via** | MS Teams Assignment |

---

## 2. What This Assignment Is

This is your first major integration milestone. This mini-capstone brings together four assessed parts:

- **Part A** — Dart fundamentals: variables, null safety, control flow, functions, collections
- **Part B** — Object-oriented Dart: classes, constructors, inheritance, mixins, async/await
- **Part C** — Flutter widgets and UI: the widget tree, layouts, Material Design 3, custom reusable widgets
- **Part D** — Navigation and forms: multi-screen flows, named routes, data passing, form validation

This assignment asks your team to demonstrate all four of these skill areas **inside your own group project app** — the real local-commerce app you have been building through your earlier progressive project work.

There is no template app. There is no pre-defined feature list beyond the technical requirements below. Your team decides what your app does, what it looks like, and how it works. The requirement is that your app must demonstrate the listed technical skills in a meaningful way.

---

## 3. Your Project Choice

Your team works within the **local commerce domain** — apps that connect buyers and sellers in a community context. You have already started developing this through your earlier progressive project work. By this mini-capstone submission your app should have a name, a clearly defined user problem, and a data model based on your field research notes.

If your team has not yet fully decided on a domain, finalise it before starting this assignment. Use the field research, concept notes, and earlier design work already completed in your project. The following areas have all worked well for previous cohorts:

| Domain Example | Friction it Solves |
|---|---|
| Fresh produce at Kimironko or Nyabugogo Market | Buyers cannot compare prices across stalls; vendors cannot communicate stock availability |
| Campus food vendors near UR | Students do not know what is available before they walk to the vendor |
| Second-hand textbooks and electronics at UR | No central visibility — students rely on WhatsApp groups |
| Handcraft cooperatives | Cooperative members cannot reach buyers outside their district |
| Farm supply shops in rural areas | Farmers travel far before discovering an item is out of stock |

**Your domain is not limited to this list.** Any genuine local-commerce friction is valid.

---

### Use Your Existing Repository

- Continue in the same GitHub Classroom repository your team has already been using.
- Do not create a new repository for this mini-capstone.
- Keep earlier artifacts such as research notes, concept docs, wireframes, and reflections in the repo.
- This submission is a new checkpoint in the same project, not a separate project.

---

## Phase 0 — Design Mockups with Google Stitch (Before You Code)

> **Note:** Google Stitch is not one of the assessed technical sections in this mini-capstone. This phase is a **professional design practice** used in industry to align a team visually before writing a single line of code. The tool is free, browser-based, and takes less than one session to learn. A full how-to guide is provided: [Stitch_Guide.md](Stitch_Guide.md)

### What You Have to Do

Before your team opens VS Code and starts writing Flutter code, you must:

1. **Generate 3 screen mockups** in Google Stitch ([stitch.withgoogle.com](https://stitch.withgoogle.com)):

   | Screen | What it must show |
   |---|---|
   | **Home Screen** | The main landing screen of your app — product/vendor grid or featured items |
   | **Detail Screen** | A product detail page, vendor profile, or service detail — whatever your app concept uses |
   | **Form Screen** | A registration, checkout, or booking form — any screen with user input fields |

2. **Write a `DESIGN.md`** file that documents your app's design system — colour palette (with hex codes), typography choices, corner radius, and card style. Template is in the [Stitch Guide](Stitch_Guide.md).

3. **Write a brief rationale note** (4–8 sentences, free-form) inside your DESIGN.md explaining: *Why did your team choose this visual direction? What colours, mood, or real-world reference influenced your design?*

### Where to Put the Files

```
your-app/
├── lib/
├── design/                   ← create this folder
│   ├── 01_home_screen.png
│   ├── 02_detail_screen.png
│   └── 03_form_screen.png
├── DESIGN.md                 ← in the repo root (not inside /design/)
├── pubspec.yaml
└── ...
```

If teams already have earlier folders such as `docs/` or `wireframes/`, they should keep them and add the new `/design/` folder and `DESIGN.md` alongside the existing project files.

Commit and push both the `/design/` folder and `DESIGN.md` to GitHub before submitting.

### Why This Matters

- Mockups surface layout and navigation decisions **before** you commit to code — changes at the design stage cost minutes, not hours of refactoring.
- Your DESIGN.md colour palette maps directly into Flutter's `ThemeData.colorScheme` (Section C4).
- The screens give your whole team a shared visual target while working in parallel on different parts of the app.
- In your video demo, you will briefly show the mockups alongside the finished app — demonstrating that your implementation was intentional, not accidental.

---

## 4. Technical Requirements

Your submitted app must demonstrate all of the following. These are the items your rubric is based on.

### Section A — Dart Fundamentals

Your project must include at least **one standalone Dart file** (or a clearly identifiable section of your codebase) that demonstrates Dart fundamentals. This is not required to be a user-facing screen — it can be utility functions, helper classes, or data generators used by the app.

| Requirement | What to Show |
|---|---|
| **A1** | Variables with explicit types, `var`, and `final`/`const`; null-safe types (`?`, `!`, `??`) used correctly |
| **A2** | At least one function using named parameters, optional parameters, or arrow syntax |
| **A3** | A `List`, a `Map`, and a `Set` used somewhere in the app logic (e.g., product list, category map, tag set) |
| **A4** | At least one control flow structure using `if/else`, `switch`, or a ternary operator in a non-trivial context |

> **Demonstrate in video**: Run the app and point to the screen where these Dart features are being used live. For utility functions, briefly show the code in your IDE.

---

### Section B — OOP & Data Models

Your domain model must be designed with proper OOP. You are not building toy classes — you are building the real data layer of your app.

| Requirement | What to Show |
|---|---|
| **B1** | At least **3 domain model classes** relevant to your app (e.g., `Product`, `Vendor`, `Order` — or equivalents for your domain) |
| **B2** | At least one **inheritance relationship** between two of your model classes (parent/child with a meaningful reason) |
| **B3** | At least one use of a **mixin** or **abstract class** to share behaviour across classes |
| **B4** | Constructors that use **named parameters** with appropriate default values or required annotations |
| **B5** | At least one **`Future`** — either a method that simulates delayed data loading (e.g., `Future.delayed`) or an `async/await` function that will later connect to an API |

> **Demonstrate in video**: Show the class files in your IDE. Briefly explain the inheritance/mixin decision: why did your team design it this way?

---

### Section C — Flutter UI & Widgets

Your app must have a real, working user interface — not placeholder boxes or filler text.

| Requirement | What to Show |
|---|---|
| **C1** | A **home screen** that reflects your app's purpose; should display real or realistic dummy data (product list, vendor grid, etc.) |
| **C2** | Use of at least two layout widgets: `Row`, `Column`, `Stack`, `ListView`, `GridView` — each used appropriately for what it is laying out |
| **C3** | At least **one custom reusable widget** that your team defined — not a built-in widget used directly, but a widget class you created that accepts parameters and is used in more than one place |
| **C4** | Material Design 3 theme applied: `ColorScheme`, appropriate `TextTheme` usage, and at least one Material component (`Card`, `ElevatedButton`, `AppBar`, `BottomNavigationBar`, etc.) |
| **C5** | Your app must run without red-screen errors during the demo |

> **Demonstrate in video**: Navigate through the UI live. Point out your custom widget and briefly explain what problem it solves (why you extracted it).

---

### Section D — Navigation & Forms

Your app must be multi-screen with working flows.

| Requirement | What to Show |
|---|---|
| **D1** | At least **3 screens** connected using Flutter's **named routes** (`initialRoute`, `routes` map, `Navigator.pushNamed`) |
| **D2** | Data passed between at least **two screens** during navigation (e.g., tapping a product card to view product detail, passing the product object) |
| **D3** | At least **one form** using `Form`, `GlobalKey<FormState>`, `TextFormField` with a `validator`, and a submit button that calls `form.validate()` before processing |
| **D4** | The form must have at least **4 fields** with meaningful validation (e.g., not just "must not be empty" — include format, length, or pattern checks on at least 2 fields) |
| **D5** | Proper **back navigation** — the back button and `Navigator.pop` work correctly and do not break app state |

> **Demonstrate in video**: Walk through the navigation flow live. Demonstrate the form — intentionally trigger 2 validation errors, then submit successfully.

---

## 5. Video Demo Requirements

**Every team must submit a video demo hosted on YouTube.** This is not optional.

### Why YouTube

YouTube makes it easy for your instructor to review at 1.25× speed, add timestamps, and return to specific sections for rubric marking. An unlisted video is fine — it does not have to be public. Do not email video files or upload directly to Teams.

### Video Length

**8–12 minutes total.** Shorter is better if you cover everything. Do not pad.

### Required Video Structure

Your video must follow this sequence. Sections do not need hard dividers but all content must appear:

| # | Section | Duration | Who Speaks |
|---|---------|----------|-----------|
| 1 | **Introduction**: team name, app name, the user problem you are solving, and each team member introduces themselves | ~1 min | All members |
| 2 | **Design Mockups walkthrough**: show your 3 Stitch screens side-by-side with the running app (or as stills); briefly explain one design decision the mockup influenced (e.g., colour choice, layout, a screen you added or removed) | ~1 min | One member |
| 3 | **Dart Fundamentals demo**: show the Dart code listed in Section A; briefly explain the null-safety decisions or collection usage | ~1.5 min | One member (rotate this across assignments) |
| 4 | **OOP & Data Models demo**: show your model classes in the IDE; explain your inheritance and mixin design decision | ~2 min | One member |
| 5 | **UI walkthrough**: navigate through the home screen and all screens; highlight your custom reusable widget; mention Material Design 3 theming choices | ~2.5 min | One member |
| 6 | **Navigation & Forms demo**: walk through all named routes live; demonstrate data passing; trigger form validation errors, then submit successfully | ~2 min | One member |
| 7 | **Team reflection**: one thing that surprised you technically, one design decision you would change, and what you are most proud of | ~1 min | All members briefly |

### Participation Rule

**Every team member must speak on camera** (or clearly on microphone) during at least two sections. A video where one person presents everything will lose participation marks for the non-participating members. Show your faces if your setup allows it — this builds presentation confidence. Audio over screen recording is also acceptable if camera is not available.

### Recording Tips

- Use **Loom**, **OBS Studio** (free), or Microsoft Teams' own "Record" feature during a team call
- Test your audio before recording — quiet room, avoid echo
- Show your code in VS Code at a font size readable on video (Cmd/Ctrl +, zoom to at least 16pt)
- Have the app running on a **real device or a named emulator** — not a random `emulator-5554`
- Keep the terminal visible briefly when you run `flutter run` so the instructor can see there are no errors

### YouTube Upload Instructions

1. Upload to YouTube (your personal or team YouTube account)
2. Set visibility to **Unlisted** (anyone with the link can watch, but it won't appear in search)
3. Add a clear title: `[CourseCode] Mini-Capstone Parts A-D — [Team App Name] — [Your Names]`
4. Copy the YouTube URL

---

## 6. What to Submit on MS Teams

Submit **one submission per team** via the MS Teams Assignment by the due date. Include all of the following:

### How to Separate This Submission in a Progressive Repo

- When your team is ready to submit, mark the exact submission checkpoint with a Git tag.
- Required tag name: `mini-capstone-part-a-d`
- Push the tag to GitHub before submitting on Teams.
- In your Teams submission text, include the repository URL, the tag name, and the commit SHA for the tagged submission.
- I will grade the tagged snapshot for this mini-capstone, even if your repository continues to grow later.

```
Mini-Capstone Submission Checklist

□ YouTube video URL (unlisted, 8-12 minutes, all members visible/audible)
□ GitHub repository URL — use the same repository from your earlier progressive project work
□ Git tag pushed to GitHub: mini-capstone-part-a-d
□ Commit SHA for the tagged submission
□ DESIGN.md in the repo root — colour palette with hex codes, typography,
  component style, and a 4-8 sentence rationale explaining your design choices
□ /design/ folder in the repo containing:
    □ 01_home_screen.png (Stitch mockup)
    □ 02_detail_screen.png (Stitch mockup)
    □ 03_form_screen.png (Stitch mockup)
□ README.md in the repo root — must include:
    □ App name and the user problem it solves (2-3 sentences)
    □ Team members and their primary contributions (bullet list)
    □ How to run the app (flutter run instructions, any setup notes)
    □ Screenshot of flutter doctor showing no errors
    □ Mini-Capstone Snapshot section — briefly state what was added for Parts A–D in this submission
□ Peer Evaluation Form — each member fills out the team contribution form
   (link to MS Forms in the Teams assignment post)
```

```bash
git tag mini-capstone-part-a-d
git push origin mini-capstone-part-a-d
git rev-parse HEAD
```

> One team member submits, but include all names & Registration Numbers in the submission text box.

---

## 7. Resources

Everything your team needs to complete this assignment is linked below.

### Dart Fundamentals (Section A)

| Resource | What it covers | Link |
|---|---|---|
| Dart Language Tour: Variables | Variable types, `final`, `const`, `late` | [dart.dev/language/variables](https://dart.dev/language/variables) |
| Dart Null Safety | `?`, `!`, `??`, null-aware operators | [dart.dev/null-safety](https://dart.dev/null-safety) |
| Dart Functions | Named/optional params, arrow syntax, closures | [dart.dev/language/functions](https://dart.dev/language/functions) |
| Dart Collections | List, Map, Set — constructors, methods | [dart.dev/language/collections](https://dart.dev/language/collections) |
| Dart in 100 Seconds | Quick overview — great for the intro section of your video | [youtube.com/watch?v=NrO0CJCbYLA](https://www.youtube.com/watch?v=NrO0CJCbYLA) |
| freeCodeCamp Dart Full Course (Chapters 1–4) | Deep dive — Dart fundamentals | [youtube.com/watch?v=Ej_Pcr4uC2Q](https://www.youtube.com/watch?v=Ej_Pcr4uC2Q) |
| DartPad | Online Dart editor — test snippets without running Flutter | [dartpad.dev](https://dartpad.dev) |

---

### OOP & Data Models (Section B)

| Resource | What it covers | Link |
|---|---|---|
| Dart Classes | Constructors, named params, getters/setters | [dart.dev/language/classes](https://dart.dev/language/classes) |
| Dart Inheritance | `extends`, `super`, `@override` | [dart.dev/language/extend](https://dart.dev/language/extend) |
| Dart Mixins | `with`, `on` clause, when to use mixins vs inheritance | [dart.dev/language/mixins](https://dart.dev/language/mixins) |
| Dart Abstract Classes | `abstract`, interface patterns | [dart.dev/language/class-modifiers](https://dart.dev/language/class-modifiers) |
| Dart Async/Await | `Future`, `async`, `await`, error handling | [dart.dev/language/async](https://dart.dev/language/async) |
| Effective Dart: Design | When to use which OOP construct | [dart.dev/effective-dart/design](https://dart.dev/effective-dart/design) |
| Flutter Custom Classes (video, 8 min) | Classes in Flutter project context | [youtube.com/watch?v=QgQJJ0y0A6w](https://www.youtube.com/watch?v=QgQJJ0y0A6w) |
| Dart Mixins Explained (video, 10 min) | Practical mixins walkthrough | [youtube.com/watch?v=pJHTyhzt9JU](https://www.youtube.com/watch?v=pJHTyhzt9JU) |

---

### Flutter Widgets & UI (Section C)

| Resource | What it covers | Link |
|---|---|---|
| Flutter Widget Catalog | Full list of available widgets | [docs.flutter.dev/ui/widgets](https://docs.flutter.dev/ui/widgets) |
| Layouts in Flutter | Row, Column, Stack, constraints | [docs.flutter.dev/ui/layout](https://docs.flutter.dev/ui/layout) |
| ListView & GridView (video, 10 min) | Scrollable lists and grids | [youtube.com/watch?v=KJpkjHGiI5A](https://www.youtube.com/watch?v=KJpkjHGiI5A) |
| Creating Reusable Widgets | Extracting widgets, passing parameters | [docs.flutter.dev/ui/widgets/basics](https://docs.flutter.dev/ui/widgets/basics) |
| Material Design 3 | Color system, typography, components | [material.io/design](https://material.io/design) |
| Material Design 3 in Flutter (video, 8 min) | Implementing M3 themes in code | [youtube.com/watch?v=4fFM0OjFMBs](https://www.youtube.com/watch?v=4fFM0OjFMBs) |
| ThemeData & ColorScheme | Applying a consistent theme | [api.flutter.dev/flutter/material/ThemeData-class.html](https://api.flutter.dev/flutter/material/ThemeData-class.html) |
| Flutter Widget of the Week (playlist) | 1-min explainers for specific widgets | [YouTube playlist](https://www.youtube.com/playlist?list=PLjxrf2q8roU23XGwz3Km7sQZFTdB996iG) |
| Flutter Layout Codelab | Interactive layout practice | [docs.flutter.dev/codelabs/layout-basics](https://docs.flutter.dev/codelabs/layout-basics) |

---

### Navigation & Forms (Section D)

| Resource | What it covers | Link |
|---|---|---|
| Navigation & Routing Overview | Named routes, Navigator, MaterialApp routes | [docs.flutter.dev/ui/navigation](https://docs.flutter.dev/ui/navigation) |
| Navigation Basics Cookbook | `Navigator.push`, `Navigator.pop` | [docs.flutter.dev/cookbook/navigation/navigation-basics](https://docs.flutter.dev/cookbook/navigation/navigation-basics) |
| Named Routes Cookbook | `routes` map, `Navigator.pushNamed` | [docs.flutter.dev/cookbook/navigation/named-routes](https://docs.flutter.dev/cookbook/navigation/named-routes) |
| Pass Arguments to Route | `RouteSettings`, `ModalRoute.of(context)` | [docs.flutter.dev/cookbook/navigation/navigate-with-arguments](https://docs.flutter.dev/cookbook/navigation/navigate-with-arguments) |
| Build a Form with Validation | `Form`, `GlobalKey`, `TextFormField`, `validator` | [docs.flutter.dev/cookbook/forms/validation](https://docs.flutter.dev/cookbook/forms/validation) |
| Flutter Navigation Guide (video, 15 min) | Named routes in a real project | [youtube.com/watch?v=nyvwx7o277U](https://www.youtube.com/watch?v=nyvwx7o277U) |
| Forms & Validation (video, 12 min) | Form setup, validation, controllers | [youtube.com/watch?v=2rn3XbBijII](https://www.youtube.com/watch?v=2rn3XbBijII) |

---

### Design Mockups — Phase 0 (Google Stitch)

| Resource | What it covers | Link |
|---|---|---|
| Google Stitch | AI-powered screen mockup generator — create your 3 required screens here | [stitch.withgoogle.com](https://stitch.withgoogle.com) |
| Stitch Guide (this course) | Full how-to: prompts, DESIGN.md template, Flutter widget mapping, best practices | [Stitch_Guide.md](Stitch_Guide.md) |
| Material Design 3 Colour System | Background reading: how colour roles work (useful when writing DESIGN.md) | [m3.material.io/styles/color](https://m3.material.io/styles/color/the-color-system/color-roles) |
| Google Fonts | Free fonts to reference in your DESIGN.md typography section | [fonts.google.com](https://fonts.google.com) |

---

### Tools & Setup

| Tool | Purpose | Link |
|---|---|---|
| Flutter SDK | Your development environment | [docs.flutter.dev/get-started/install](https://docs.flutter.dev/get-started/install) |
| Flutter Doctor | Verify your environment is set up correctly | Run `flutter doctor` in your terminal |
| VS Code Flutter Extension | IDE support, hot reload, Dart analysis | [marketplace.visualstudio.com](https://marketplace.visualstudio.com/items?itemName=Dart-Code.flutter) |
| GitHub | Version control and repository hosting | [github.com](https://github.com) |
| Loom | Free screen + camera recording for video demo | [loom.com](https://www.loom.com) |
| OBS Studio | Free screen recording / streaming | [obsproject.com](https://obsproject.com) |
| YouTube Studio | Upload and set video to Unlisted | [studio.youtube.com](https://studio.youtube.com) |

---

## 8. Rubric

**Total: 110 marks — counts as 10% of Continuous Assessment**

---

### Phase 0 — UI Mockup Design with Stitch (10 marks)

| Criterion | Excellent (9–10) | Good (7–8) | Adequate (4–6) | Needs Work (0–3) |
|---|---|---|---|---|
| **Three required screens** | All 3 screens present (Home, Detail, Form); each clearly represents a distinct screen in the team's specific app concept | 3 screens present; one is generic or only loosely related to the app concept | 2 screens present, or 3 screens but all look like defaults with no app-specific content | Fewer than 2 screens, or screens do not reflect the app concept at all |
| **DESIGN.md quality** | Colour palette table with hex codes and named roles (6+ entries); typography and component style documented; 4–8 sentence rationale explains design choices with reasoning | Colour palette present with hex codes; rationale present but brief or generic | Colour names without hex codes; typography or component style missing; rationale is 1–2 sentences | DESIGN.md absent, or contains only the template headings with no content filled in |
| **Design consistency** | All 3 screens share the same colour palette, corner radius, and visual style — screens look like they belong to one app | 2 of 3 screens visually consistent; one screen has a noticeably different palette or style | Screens look like 3 unrelated mockups with no shared visual system | No evidence of a shared design system across screens |

---

### A. Dart Fundamentals (15 marks)

| Criterion | Excellent (13–15) | Good (10–12) | Adequate (6–9) | Needs Work (0–5) |
|---|---|---|---|---|
| **Null safety** | Correct use of `?`, `!`, `??` in context; no null errors at runtime | Mostly correct; one minor misuse | Present but not consistently applied | Null safety absent or causes errors |
| **Types & collections** | `List`, `Map`, `Set` all used appropriately in real app data structures | Two types used well | One type used or used superficially (e.g., empty list never mutated) | Collections not present or incorrect |
| **Functions** | Named/optional params or arrow syntax used where appropriate | Present in at least one function | Present but used incorrectly or unnecessarily | Plain positional-param functions only; no variety |

---

### B. OOP & Data Models (20 marks)

| Criterion | Excellent (17–20) | Good (13–16) | Adequate (8–12) | Needs Work (0–7) |
|---|---|---|---|---|
| **Class design** | 3+ model classes; properties typed and null-safe; named constructors used appropriately | 3 classes; minor issues with types or constructor params | 2 classes; constructors work but design is shallow | 1 class or classes are poorly designed |
| **Inheritance / mixin** | Inheritance relationship is meaningful (not forced); mixin or abstract class adds real reuse | One of the two present and used correctly | Present but relationship is contrived or incorrect | Neither present |
| **Async** | `Future` or `async/await` used correctly; loading state or error is handled | Present and works | Present but not integrated into the UI or app flow | Absent |

---

### C. Flutter UI & Widgets (25 marks)

| Criterion | Excellent (21–25) | Good (16–20) | Adequate (10–15) | Needs Work (0–9) |
|---|---|---|---|---|
| **Home screen & data display** | Home screen reflects the app's purpose with real or realistic dummy data; layout is appropriate | Home screen present with data, minor design issues | Home screen present but no data or misaligned with app purpose | Placeholder / blank screen |
| **Layout variety** | Two or more layout widgets used correctly for their purpose; not interchangeable | Two layouts present, one minor misuse | Only one layout widget used | Only `Column` wrapping everything |
| **Custom widget** | Custom widget has a clear purpose; accepts parameters; used in 2+ places | Custom widget defined and used once | Custom widget present but essentially wraps a single child with no real purpose | No custom widget defined |
| **Material Design 3** | App has a consistent theme; M3 `ColorScheme` applied; at least one M3 component used correctly | Theme applied with minor inconsistencies | Some Material components but no coherent theme | Default Flutter blue theme, no customization |

---

### D. Navigation & Forms (20 marks)

| Criterion | Excellent (17–20) | Good (13–16) | Adequate (8–12) | Needs Work (0–7) |
|---|---|---|---|---|
| **Named routes** | 3+ screens; `routes` map is correct; `Navigator.pushNamed` used throughout | 3 screens; minor inconsistency (one `push` instead of `pushNamed`) | 2 screens connected; routes work | Only one screen or nav is broken |
| **Data passing** | Data passed correctly using route arguments; received and used on destination screen | Data passed but minor handling issue | Data passed but not displayed or used correctly | No data passing between screens |
| **Form & validation** | Form has 4+ fields; `validator` functions check format/length/pattern on 2+ fields; `form.validate()` called correctly | 4 fields; validators present but only "required" checks | Form present with fewer than 4 fields or validators missing | Form is a column of TextFields with no validation |

---

### E. Video Demo (15 marks)

> Video section numbers in the rubric refer to the updated 7-section sequence (Section 2 = Design Mockup walkthrough; Sections 3–6 = Technical demos; Section 7 = Team reflection).

| Criterion | Marks | Excellent | Good | Adequate | Needs Work |
|---|---|---|---|---|---|
| **All members participate** | 5 | Every member speaks substantively in at least two sections; contributions are distinct | All members present and speaking; one is briefly silent in some sections | One member barely present or only speaks in introduction | One or more members absent from video entirely |
| **Demo completeness** | 5 | Phase 0 mockups shown + all Sections A–D demonstrated live; app runs without crashes | All sections shown including mockups; one brief error recovered cleanly | Mockup walkthrough skipped OR two or fewer technical sections skipped; one crash without recovery | Demo is substantially incomplete or app does not run |
| **Clarity of explanation** | 3 | Technical explanations are clear, specific, and accurate; design decisions explained with reasoning | Mostly clear; one section rushed or unclear | Partially clear; viewers must guess what is being shown | Hard to follow; no explanations given |
| **Video quality & YouTube submission** | 2 | Clear audio, readable code font, correct YouTube URL submitted, title follows naming convention | Minor quality issue (brief echo, one slightly blurry section) | Watchable but poor audio or very small code font | File not on YouTube, broken link, or unviewable |

---

### F. Code Quality & Version Control (5 marks)

> Includes presence of `/design/` folder and `DESIGN.md` in the repository, plus a clearly marked checkpoint in the progressive repo.

| Score | Descriptor |
|---|---|
| 5 | Clean code: consistent naming (`camelCase` for variables, `PascalCase` for classes), no unused variables, no commented-out blocks; repo history is continuous; git history shows regular commits from at least 2 team members; README is complete; `/design/` folder and `DESIGN.md` are present; required submission tag `mini-capstone-part-a-d` is visible in the repo |
| 3–4 | Mostly clean; one naming or formatting issue; README present; some commits from multiple members; design files present; tag or README snapshot may be incomplete |
| 1–2 | Inconsistent naming; README incomplete; only one member's commits visible; submission checkpoint is unclear or weakly evidenced; design files may be missing |
| 0 | No README; no meaningful commit history; code is a single file dump; no design files |

---

## 9. Academic Integrity

- This is a **team** assignment. All code in your repository should be written by your team.
- Use of AI code assistants (GitHub Copilot, ChatGPT, etc.) is **permitted for understanding and learning** — it is not permitted to generate complete screens or model classes for you. If you use an AI suggestion, you must be able to explain every line of the code in your video.
- Your video demo is your proof of understanding. If you cannot explain code in the video, the marks for that section will not be awarded.
- Do not copy code from other teams. Your apps are in the same domain but must reflect your team's field research and design decisions.

---

## 10. Late Submission Policy

Consistent with the course policy:
- Submissions up to 24 hours late: **maximum 70%** of the available marks
- Submissions 24–48 hours late: **maximum 50%**
- Submissions more than 48 hours late: **0 marks**, but submission is still required to pass the course

Contact your instructor **before** the deadline if you have a genuine reason for lateness.

---

## 11. Frequently Asked Questions

**Q: Can our app use a different domain than local commerce?**
No — all teams work within the local commerce domain as specified in the Progressive Project Guide. However, your team's specific focus within that domain is entirely your choice.

**Q: Do we need a backend / database for this submission?**
No. This mini-capstone focuses on the front-end and data-model layer. You may use hardcoded dummy data (a list of `Product` objects defined in code). API integration and data persistence come in later course components.

**Q: Do we need to create a new repository for this mini-capstone?**
No. Keep using the same GitHub Classroom repository from your earlier progressive project work.

**Q: How do we separate this submission from our previous project work?**
Use the required Git tag `mini-capstone-part-a-d` on your final submission commit, push the tag to GitHub, and include the commit SHA in your Teams submission.

**Q: Our team only has 2 people — does the "every member speaks" rule still apply?**
Yes. In a 2-person team, both members must speak in the video across multiple sections. Divide the sections between you.

**Q: Can we record the video in Kinyarwanda or French?**
You may present in your preferred language, but the **YouTube video title and description must be in English** so the instructor can confirm the submission.

**Q: Our YouTube upload requires a phone number verification — what do we do?**
Use one team member's phone and upload from their account. Set the video to Unlisted. Only the instructor and people with the link will see it.

**Q: Can we use `GoRouter` instead of `Navigator` named routes?**
For this assignment, please use Flutter's built-in `Navigator` and the `routes` map in `MaterialApp`. GoRouter is covered in later coursework.

**Q: What if the emulator crashes during our demo?**
Recover and continue. One clean recovery with a brief explanation ("our emulator crashed so we restarted") does not cost marks. Stopping the demo or apologising for the entire remainder of the video does.

**Q: Is Google Stitch free? Do we need an account?**
Yes, Stitch is free. You need a Google account to sign in — a personal Gmail account is fine. No payment details are required. See the [Stitch Guide](Stitch_Guide.md) for a step-by-step getting-started walkthrough.

**Q: Can we use Figma or another design tool instead of Stitch?**
For this assignment, Google Stitch is the required tool. It is free, browser-based, and uses AI to generate screens from text prompts — which is the specific practice this phase introduces. If Stitch is genuinely inaccessible (e.g., unavailable in your region), contact your instructor before the deadline to discuss an alternative.

**Q: Do our Flutter screens need to look exactly like the Stitch mockups?**
No. Your implementation will naturally evolve as you discover what is easy or hard to build in Flutter. What matters is that the mockups were used to make deliberate decisions — layout, colour, screen structure. Small differences are expected and acceptable; the mockup is a guide, not a contract.

**Q: Can we use our DESIGN.md colours in Flutter code?**
Yes — and you should. Translate the colour palette in your DESIGN.md directly into your `ThemeData.colorScheme` in Flutter. This connects Phase 0 to Section C4 (Material Design 3 theme) and is exactly how professional teams keep design and code aligned.
