# LTI ATS — MVP Definition
Description: LTI is an AI-native Applicant Tracking System designed for SMBs. Unlike competitors that bolt AI onto legacy workflows, LTI is built from the ground up with AI at its core — making every step of hiring smarter, faster, and more collaborative. It targets companies with 10-200 employees where HR teams are lean and can't afford manual, time-consuming processes.
Competitive Advantages:

AI-native architecture — AI isn't a premium add-on. From day one, every candidate is auto-screened, scored, and matched. Job descriptions are AI-generated. The system learns from each company's hiring patterns to improve recommendations over time.
Real-time recruiter-manager collaboration — Most ATS treat hiring managers as passive reviewers. LTI makes them active participants with live scorecards, contextual chat per candidate, and structured feedback that doesn't require training.
Zero-config simplicity — Competitors like Greenhouse require weeks of setup. LTI targets fast onboarding with smart defaults, guided setup, and AI-suggested pipeline templates.

Main Value Proposition: LTI eliminates the manual grind of screening, scheduling, and chasing feedback — so small HR teams can recruit like enterprises without the enterprise complexity or cost.

## LTI ATS — MVP main Features

1. AI-Powered Candidate Screening
Automatic resume parsing, skills extraction, and candidate scoring against job requirements. No manual filtering.
2. AI Job Description Generator
Generate optimized job postings from minimal input (role title + a few key requirements). Suggests skills, responsibilities, and salary ranges based on market data.
3. Customizable Hiring Pipeline
Drag-and-drop Kanban board with configurable stages per role. AI-suggested templates by job type (engineering, sales, etc.).
4. Automated Interview Scheduling
Calendly integration for self-scheduling. Candidates pick from available slots directly. Automatic reminders and rescheduling.
5. Multi-Channel Job Posting
Publish to major job boards (LinkedIn, Indeed, etc.) from a single interface. Track source effectiveness per channel.
6. AI Candidate Matching
Proactive suggestions from the existing applicant pool when new positions open. Surfaces candidates who applied previously and match new roles.
7. Automated Communication Workflows
Configurable email sequences triggered by pipeline stage changes: application received, interview scheduled, rejection, offer — all customizable.
8. Analytics Dashboard
Real-time metrics: time-to-hire, pipeline conversion rates, source attribution, bottleneck detection per stage.
9. Smart Candidate Profile
Unified candidate view with parsed resume, AI-generated summary, evaluation history, communication log, and interview feedback in one place.


## Business model Notion Lean Canvas: 
https://www.notion.so/LTI-ATS-Lean-Canvas-3417e9fdf766818b89aec185ca487376

## Main use cases:

Recruiters:

1. Create job posting with AI — Recruiter inputs role title and basic requirements; AI generates a complete, optimized job description.
2. Publish to multiple job boards — Distribute a job posting to LinkedIn, Indeed, and other boards from a single action.
3. Review AI-screened candidates — View auto-scored and ranked candidate list for a position, with AI-generated summaries explaining each score.
4. Manage hiring pipeline — Move candidates through customizable Kanban stages (applied → screening → interview → offer → hired).
5. Schedule interviews via Calendly — Send candidates a Calendly link so they self-schedule; system syncs the event automatically.
6. View candidate profile — Access a unified view with parsed resume, AI summary, evaluation history, and communication log.
7. Find matching candidates for new roles — AI surfaces past applicants from the existing pool who fit a newly opened position.
8. Track hiring metrics — Monitor time-to-hire, pipeline conversion, source effectiveness, and bottlenecks on the analytics dashboard.

Hiring Managers:
9. Review assigned candidates — See candidates forwarded by the recruiter with AI summaries and evaluation scorecards.
10. Submit structured feedback — Fill in scorecards and leave evaluation notes directly on the candidate profile.
Candidates:
11. Apply to a job — Submit application and resume through a branded job portal.
12. Self-schedule interview — Pick an available interview slot via Calendly integration.

Admin:
13. Configure pipeline templates — Set up and customize hiring stages per role type, with AI-suggested defaults.

## Main use cases details
### Use Case 1: Create Job Posting with AI
**Actor**: Recruiter.                
**Precondition:** Recruiter is logged in and has permissions to create jobs.

#### Main Flow:

Recruiter clicks "New Job" and enters minimal input: job title, department, and 3-5 key requirements.
System's AI generates a complete job description including: role summary, responsibilities, required/preferred skills, and suggested salary range based on market data.
Recruiter reviews, edits if needed, and confirms.
System saves the job posting and makes it ready for publishing.

#### Alternative Flows:

Recruiter can skip AI and write the description manually.
Recruiter can regenerate the AI description with adjusted parameters (tone, seniority level, remote/on-site).

**Postcondition:** A complete job posting exists in draft or published state, ready to be distributed to job boards.

**Diagram**:
```text
uc1-create-job-posting.excalidraw.json
```

### Use Case 3: Review AI-Screened Candidates
**Actor**: Recruiter
**Precondition**: A job posting has received applications and the AI screening has processed them.
#### Main Flow:

Recruiter opens a job position and sees the candidate list ranked by AI score (0-100).
For each candidate, the system displays: name, AI score, a short AI-generated summary explaining the match (key strengths, gaps, and fit rationale).
Recruiter can filter/sort by score, skills, experience, or location.
Recruiter selects a candidate to view the full Smart Candidate Profile.
Recruiter decides to advance, reject, or save for later — moving the candidate in the pipeline.

#### Alternative Flows:

Recruiter disagrees with AI score and manually overrides it. System learns from this feedback to improve future scoring.
Recruiter flags a candidate for hiring manager review.

**Postcondition**: Candidates are triaged into pipeline stages based on recruiter decisions informed by AI insights.

**Diagram**:
```text
uc3-review-ai-screened-candidates.excalidraw.json
```

### Use Case 11: Apply to a Job
**Actor**: Candidate
**Precondition**: A job posting is published and publicly accessible.
#### Main Flow:

Candidate finds the job listing via a job board or the company's branded career page.
Candidate clicks "Apply" and is presented with a simple application form: name, email, phone, resume upload, and optional cover letter.
System parses the resume in real time, extracting skills, experience, and education.
Candidate reviews the extracted profile, confirms or corrects, and submits.
System confirms submission and the candidate enters the pipeline at the "Applied" stage.

#### Alternative Flows:

Candidate applies via LinkedIn (one-click apply) — system pulls profile data automatically.
Candidate uploads a non-standard file format — system notifies and asks for PDF/DOCX.

**Postcondition**: Candidate application is stored, resume is parsed, AI screening score is generated, and the candidate appears in the recruiter's pipeline.

**Diagram**:
```text
uc11-apply-to-job.excalidraw.json
```

## Data model
```mermaid
erDiagram
    COMPANY {
        uuid id PK
        string name
        datetime created_at
    }
    JOB_POSTING {
        uuid id PK
        uuid company_id FK
        string title
        string department
        text description
        text requirements
        text ai_generated_description
        string salary_range
        string seniority_level
        string work_mode "remote/hybrid/onsite"
        string status "draft/published/closed"
        datetime created_at
        datetime published_at
        uuid recruiter_id FK
    }

    CANDIDATE {
        uuid id PK
        uuid company_id FK
        string first_name
        string last_name
        string email
        string phone
        string linkedin_url
        text resume_raw
        text resume_parsed
        json extracted_skills
        json extracted_experience
        json extracted_education
        string source "linkedin/indeed/careers_page"
        datetime created_at
    }

    APPLICATION {
        uuid id PK
        uuid company_id FK
        uuid candidate_id FK
        uuid job_posting_id FK
        text cover_letter
        string status "applied/screening/interview/offer/hired/rejected"
        float ai_score "0-100"
        text ai_summary
        text ai_strengths
        text ai_gaps
        boolean score_overridden
        float manual_score
        datetime applied_at
        datetime updated_at
    }

    RECRUITER {
        uuid id PK
        uuid company_id FK
        string name
        string email
        string role "recruiter/admin"
        datetime created_at
    }

    COMPANY ||--o{ RECRUITER : "has"
    COMPANY ||--o{ JOB_POSTING : "owns"
    COMPANY ||--o{ CANDIDATE : "owns"
    COMPANY ||--o{ APPLICATION : "owns"
    JOB_POSTING ||--o{ APPLICATION : "receives"
    CANDIDATE ||--o{ APPLICATION : "submits"
    RECRUITER ||--o{ JOB_POSTING : "creates"
```

## System architecture

## LTI ATS — High-Level System Design
### Architecture Overview
The system follows a 3-tier architecture with a clear separation between frontend, backend API, and data layer, plus an external AI service layer.
Frontend (React SPA — Netlify)
Single Page Application serving two distinct interfaces: the Recruiter Dashboard (job management, candidate review, pipeline, analytics) and the Candidate Portal (public careers page, application form). Communicates with the backend exclusively via REST API. Authentication via JWT tokens. Deployed as static assets on Netlify with CDN distribution.
Backend (NestJS — REST API)
Modular monolith organized by domain: Jobs, Candidates, Applications, AI, and Auth modules. Each module encapsulates its own controllers, services, and DTOs. The API handles all business logic, orchestrates AI calls, and enforces authorization via guards. Deployed on a cloud provider (AWS/GCP/Railway).
Data Layer (PostgreSQL + Prisma)
PostgreSQL as the primary database, accessed through Prisma ORM. Prisma handles migrations, type-safe queries, and schema management. File storage (resumes, attachments) offloaded to S3-compatible object storage.

### External Services
- OpenAI/Anthropic API — Job description generation, resume parsing, candidate scoring
- Calendly API — Interview scheduling
- Job Board APIs — LinkedIn, Indeed posting distribution
- Email Service (SendGrid/SES) — Transactional emails

### Key Design Decisions
- Monolith-first — No microservices for MVP. NestJS modules provide clear boundaries for future extraction if needed.
- AI as a service layer — All AI operations go through a dedicated AiModule that abstracts the LLM provider, making it swappable.
- Async processing — Resume parsing and AI scoring run asynchronously via a Bull queue (Redis-backed) to avoid blocking the API.
- Multi-tenant — Each company gets isolated data via a company_id tenant key on all tables.

```mermaid
graph TB
    subgraph "Frontend — Netlify CDN"
        RD["Recruiter Dashboard<br/>(React SPA)"]
        CP["Candidate Portal<br/>(React SPA)"]
    end

    subgraph "Backend — NestJS API"
        GW["API Gateway<br/>Auth Guards / JWT"]

        subgraph "Domain Modules"
            JM["Jobs Module<br/>CRUD, publishing"]
            CM["Candidates Module<br/>profiles, applications"]
            AM["Applications Module<br/>pipeline, status"]
            AIM["AI Module<br/>scoring, parsing, generation"]
            ATH["Auth Module<br/>JWT, roles, multi-tenant"]
        end

        Q["Bull Queue<br/>(async jobs)"]
    end

    subgraph "Data Layer"
        DB[("PostgreSQL<br/>(Prisma ORM)")]
        S3["S3 Object Storage<br/>(resumes, files)"]
        RD_CACHE["Redis<br/>(queue, cache)"]
    end

    subgraph "External Services"
        LLM["AI Provider<br/>(OpenAI / Anthropic)"]
        CAL["Calendly API"]
        JB["Job Boards API<br/>(LinkedIn, Indeed)"]
        EMAIL["Email Service<br/>(SendGrid / SES)"]
    end

    RD -->|REST API + JWT| GW
    CP -->|REST API| GW

    GW --> JM
    GW --> CM
    GW --> AM
    GW --> AIM
    GW --> ATH

    JM --> DB
    CM --> DB
    AM --> DB
    ATH --> DB

    CM --> S3
    Q --> JB
    AM --> EMAIL
    AM --> CAL

    AIM --> LLM
    AIM --> Q
    Q --> RD_CACHE
    Q --> DB

    style RD fill:#4dabf7,stroke:#1971c2,color:#fff
    style CP fill:#4dabf7,stroke:#1971c2,color:#fff
    style GW fill:#495057,stroke:#343a40,color:#fff
    style JM fill:#69db7c,stroke:#2f9e44,color:#1e1e1e
    style CM fill:#69db7c,stroke:#2f9e44,color:#1e1e1e
    style AM fill:#69db7c,stroke:#2f9e44,color:#1e1e1e
    style AIM fill:#b197fc,stroke:#7048e8,color:#1e1e1e
    style ATH fill:#ffd43b,stroke:#f08c00,color:#1e1e1e
    style Q fill:#ffa94d,stroke:#e8590c,color:#1e1e1e
    style DB fill:#dee2e6,stroke:#868e96,color:#1e1e1e
    style S3 fill:#dee2e6,stroke:#868e96,color:#1e1e1e
    style RD_CACHE fill:#dee2e6,stroke:#868e96,color:#1e1e1e
    style LLM fill:#e599f7,stroke:#ae3ec9,color:#1e1e1e
    style CAL fill:#e599f7,stroke:#ae3ec9,color:#1e1e1e
    style JB fill:#e599f7,stroke:#ae3ec9,color:#1e1e1e
    style EMAIL fill:#e599f7,stroke:#ae3ec9,color:#1e1e1e
```

## C4 diagram

```text
uc1-c4-diagram.dsl
```