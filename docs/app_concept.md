# StudySafe – App Concept

## 1. App Identity & Vision

**App Name:** StudySafe  
**Tagline:** Gufasha Abanyarwanda Kwiga Neza  

**Value Proposition:**  
StudySafe is a localized **educational marketplace** that connects teachers, students, and parents in a safe and structured learning environment.  

It allows teachers to share curriculum-aligned content, while students access trusted learning materials through a distraction-free platform. Parents are able to monitor progress using simple and localized tools.

---

## 2. Target Users & Use Cases

| User | Use Case |
|------|--------|
| Students | Access learning materials, study in focus mode, request content |
| Teachers | Upload and share educational content, respond to student requests |
| Parents  | Monitor learning progress, receive updates, control study environment |

---

## 3. Marketplace Structure

StudySafe operates as a **multi-level educational marketplace**:

###  Country Level
- Content aligned with **Rwandan national curriculum (REB)**  
- Accessible to all users in the country  

###  School Level
- Teachers create school groups  
- Share content specific to their classes  

###  Marketplace Layer
- Teachers act as **content providers**  
- Students act as **content consumers**  

---

## 4. MVP Features & Rationale

### 1.  Content Marketplace
**Description:**  
Teachers upload notes, PDFs, and quizzes organized by subject and grade.

**Rationale:**  
Solves the problem of **lack of trusted, curriculum-aligned content**.

---

### 2.  Search & Filters
**Description:**  
Students search content by subject, grade, and topic.

**Rationale:**  
Solves the problem of **difficulty finding relevant learning materials**.

---

### 3.  Ratings & Reviews
**Description:**  
Students rate content after use.

**Rationale:**  
Solves the problem of **trust and content quality uncertainty**.

---

### 4.  Request Feature (Unique)
**Description:**  
Students can request specific materials (e.g., past papers).

**Rationale:**  
Solves the problem of **missing or hard-to-find resources** and creates interaction in the marketplace.

---

### 5. Focus Mode (Unique)
**Description:**  
Locks the app during study time to prevent switching to other apps.

**Rationale:**  
Directly addresses the **digital distraction problem** observed during field research.

---

## 5. Problem–Solution Fit

| Identified Problem | StudySafe Solution |
|------------------|------------------|
| Students get distracted | Focus Mode locks distractions |
| Content is hard to trust | Ratings & teacher-uploaded materials |
| Materials are hard to find | Search & filters |
| Teachers lack sharing platform | Content marketplace |
| Parents lack visibility | Monitoring tools & simple dashboards |

---

## 6. Constraint Integration Plan

### Constraint 1: Low Connectivity
- Offline access to downloaded content  
- Lightweight design to reduce data usage  

### Constraint 2: Language & Usability
- Full localization in Kinyarwanda  
- Simple and intuitive UI  

### Constraint 3: Device Limitations
- Supports shared devices  
- Efficient session-based usage  

---

## 7. Innovation

StudySafe is unique because it:

- Combines a **marketplace with focus control**, which is not common in existing platforms  
- Supports **country-level and school-level content organization**  
- Works in **low-connectivity environments** with offline support  
- Includes a **request feature**, making it interactive rather than passive  

---

## 8. UI Screens

- Home Screen (content list)  
- Search Screen  
- Content Detail Screen  
- Request/Chat Screen  
- Profile Screen  
- Focus Mode Screen  

---

## 9. Feasibility

The app can be developed using Flutter with:

- Basic UI screens  
- Local storage for offline content  
- Simple backend for content management  

The MVP avoids complex features and focuses on **core functionality achievable within the course timeline**.

---

## 10. References & Integrity

- Based on field research conducted in Kigali  
- Supported by:
  - McCoy (2016) – digital distraction  
  - World Bank (2021) – data cost challenges  

## 11. Technical Architecture (MVP)

Frontend:
- Flutter (UI, state management using Provider/Bloc)

Backend:
- Firebase / Supabase (authentication, storage, database)

Storage:
- Local storage (Hive/SharedPreferences) for offline access

Offline Strategy:
- Downloaded content stored locally
- Sync when internet is available

APIs:
- REST API for content fetching

**AI Usage:**  
AI tools (Gemini/ChatGPT) were used to structure and refine the document. All ideas and research findings are original.