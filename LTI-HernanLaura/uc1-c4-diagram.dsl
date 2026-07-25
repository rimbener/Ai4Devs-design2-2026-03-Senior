workspace "LTI ATS - UC1: Create Job Posting with AI" {

    model {
        recruiter = person "Recruiter" "HR team member who creates and manages job postings"

        ltiAts = softwareSystem "LTI ATS" "AI-native Applicant Tracking System for SMBs" {
            spa = container "Recruiter Dashboard" "Single Page Application for recruiters to manage hiring" "React / TypeScript" "WebBrowser"
            api = container "Backend API" "REST API handling business logic, auth, and orchestration" "NestJS / Node.js" {
                authGuard = component "Auth Guard" "JWT validation and role-based access control" "NestJS Guard"
                jobsController = component "Jobs Controller" "Handles HTTP requests for job CRUD operations" "NestJS Controller"
                jobsService = component "Jobs Service" "Business logic for job creation, validation, and publishing" "NestJS Service"
                aiService = component "AI Service" "Orchestrates LLM calls for content generation" "NestJS Service"
                prismaService = component "Prisma Service" "Database access layer with type-safe queries" "Prisma Client"
            }
            queue = container "Job Queue" "Processes async tasks like job board distribution" "Bull / Redis"
            db = container "Database" "Stores job postings, candidates, applications, and tenant data" "PostgreSQL" "Database"
            cache = container "Cache / Queue Store" "Backs the Bull queue and caches frequent queries" "Redis" "Database"
        }

        llmProvider = softwareSystem "AI Provider" "LLM API for job description generation and content optimization" "External"
        jobBoards = softwareSystem "Job Boards" "External platforms for job distribution (LinkedIn, Indeed)" "External"

        # Relationships - Person to System
        recruiter -> ltiAts "Creates and publishes job postings"

        # Relationships - Person to Container
        recruiter -> spa "Fills job form, triggers AI generation, reviews and saves" "HTTPS"

        # Relationships - Container to Container
        spa -> api "Sends job data, requests AI generation" "REST / JSON / JWT"
        api -> db "Reads/writes job postings" "Prisma / TCP"
        api -> queue "Enqueues job board distribution tasks" "Bull"
        queue -> cache "Stores job queue state" "Redis Protocol"
        queue -> jobBoards "Publishes job to external boards" "REST / JSON"

        # Relationships - Component level
        spa -> authGuard "Sends authenticated requests" "HTTPS + JWT"
        authGuard -> jobsController "Forwards authorized requests"
        jobsController -> jobsService "Delegates business logic"
        jobsService -> aiService "Requests AI-generated job description"
        jobsService -> prismaService "Persists job posting to database"
        aiService -> llmProvider "Sends prompt, receives generated description" "REST / JSON"
        prismaService -> db "Executes queries" "Prisma / TCP"
    }

    views {
        systemContext ltiAts "UC1_SystemContext" {
            include *
            description "System Context: Recruiter creates a job posting using LTI ATS with AI assistance"
        }

        container ltiAts "UC1_Containers" {
            include *
            description "Container view: How the React SPA, NestJS API, PostgreSQL, and external services interact"
        }

        component api "UC1_Components" {
            include *
            description "Component view: Internal structure of the NestJS API for job posting creation"
        }

        styles {
            element "Person" {
                shape Person
                background #4dabf7
                color #ffffff
            }
            element "Software System" {
                background #1971c2
                color #ffffff
            }
            element "External" {
                background #ae3ec9
                color #ffffff
            }
            element "Container" {
                background #69db7c
                color #1e1e1e
            }
            element "WebBrowser" {
                shape WebBrowser
                background #4dabf7
                color #ffffff
            }
            element "Database" {
                shape Cylinder
                background #dee2e6
                color #1e1e1e
            }
            element "Component" {
                background #b197fc
                color #1e1e1e
            }
        }
    }

}
