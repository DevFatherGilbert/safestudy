# StudySafe – Educational Marketplace App

![StudySafe Logo](assets/logo.png) <!-- Optional, add if you have a logo -->

## Table of Contents
- [Project Overview](#project-overview)
- [Problem Statement](#problem-statement)
- [Value Proposition](#value-proposition)
- [Target Users](#target-users)
- [MVP Features](#mvp-features)
- [Marketplace Structure](#marketplace-structure)
- [Technical Architecture](#technical-architecture)
- [Constraints & Solutions](#constraints--solutions)
- [Team & Roles](#team--roles)
- [Project Roadmap](#project-roadmap)
- [Phase 4 Success Criteria](#phase-4-success-criteria)
- [UI Screens / Wireframes](#ui-screens--wireframes)
- [Academic Integrity & References](#academic-integrity--references)

---

## Project Overview
**StudySafe** is a localized educational marketplace app for Rwanda that connects students, parents, and teachers. It provides **trusted curriculum-aligned content**, **focus mode for distraction-free studying**, and **parent monitoring tools**.  

The app is designed to address **digital learning challenges** like internet cost, device sharing, distractions, and lack of parental visibility.

---

## Problem Statement
> Students in Rwanda struggle to maintain consistent and focused digital learning due to distractions, high data costs, and unreliable internet access, while parents lack simple, localized tools to monitor progress and ensure effective learning environments.

**Key Friction Points Observed**
- Digital distraction during study sessions  
- Slow internet and high data costs  
- Limited device access  
- Lack of parent visibility and monitoring  
- Non-localized or complex app interfaces  

---

## Value Proposition
StudySafe allows students to study efficiently, teachers to share curriculum-aligned materials, and parents to track progress—all through a **simple, localized, and offline-capable platform**.

---

## Target Users

| User | Use Case |
|------|----------|
| Students | Access materials, study in focus mode, request content |
| Teachers | Upload content, respond to student requests |
| Parents  | Monitor learning progress, control study environment |

---

## MVP Features

1. **Content Marketplace** – Teachers upload PDFs, notes, and quizzes organized by subject and grade.  
2. **Search & Filters** – Find content quickly by topic, grade, or subject.  
3. **Ratings & Reviews** – Students rate materials to ensure quality.  
4. **Request Feature** – Students can request specific materials (e.g., past papers).  
5. **Focus Mode** – Locks the app to prevent distractions during study sessions.  

---

## Marketplace Structure
- **Country Level** – Curriculum-aligned content accessible nationwide  
- **School Level** – Teachers create school groups for class-specific content  
- **Marketplace Layer** – Teachers provide content; students consume content  

---

## Technical Architecture

**Frontend:** Flutter  
**State Management:** Bloc / Provider (MVP level)  
**Backend:** Firebase / Supabase (Authentication, Storage, Database)  
**Offline Storage:** Hive / SharedPreferences for offline content  
**API:** REST API for content fetching and updates  
**Offline Strategy:** Download content for offline use, sync when connected  

---

## Constraints & Solutions

| Constraint | Solution in StudySafe |
|------------|---------------------|
| Slow internet / High data cost | Lightweight design, offline content |
| Language & Usability | Full localization in Kinyarwanda, simple UI |
| Shared devices | Efficient session-based usage, Focus Mode |

---

## Team & Roles

| Member | Role & Responsibilities |
|--------|------------------------|
| Gilbert Nshimyimana | Developer (Backend & Integration) – Core app logic, offline support, GitHub management |
| Grace Uwimpuhwe | UI/UX Designer – Flutter screens, localization, testing, usability |

---

## Project Roadmap (Weeks 1–9)

| Week | Activity |
|------|---------|
| 1 | Project ideation, field research, documentation |
| 2 | UI wireframes and user flow design |
| 3 | Flutter project setup and navigation |
| 4 | Implement Content Marketplace UI |
| 5 | Add Search & Filter functionality |
| 6 | Implement Request Feature and Ratings |
| 7 | Develop Focus Mode functionality |
| 8 | Testing, bug fixing, UI improvements |
| 9 | Final integration, demo preparation, presentation |

---

## Phase 4 Success Criteria

- Students can browse and access learning materials  
- Focus Mode works to reduce distractions  
- Teachers can upload and manage content  
- Students can search and request content  
- Parents can monitor basic progress  
- Offline access for at least 3 lessons  
- Simple, localized UI (Kinyarwanda)  

---

## UI Screens / Wireframes
- **Home Screen:** Subject list, search bar, content cards  
- **Focus Mode Screen:** Timer, lock message, active session  
- **Statistics / Progress Screen:** Study time, completed lessons, parent view  

[View StudySafe UI Wireframes in Figma](https://www.figma.com/design/VztNNhqZdJtzZKUPPSyYHo/SafeStudy?node-id=0-1&m=dev&t=5LqTo0yLGKENv5wX-1)

---

## Academic Integrity & References

**Original Research:** Conducted by the StudySafe team in Kigali, Rwanda  
**Supporting References:**
- McCoy, B. R. (2016). Research on digital distraction in learning environments  
- World Bank (2021). Rwanda Digital Acceleration Project  



---