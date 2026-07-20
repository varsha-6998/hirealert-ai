# HireAlert AI - System Architecture

## Overview

HireAlert AI is a cloud-native job monitoring platform that continuously tracks job openings from company career pages, matches them against user preferences using AI, and sends real-time WhatsApp notifications.

The system follows a modular, serverless architecture where each component has a single responsibility, making the platform scalable, maintainable, and easy to extend.

---

# System Architecture

```
                    User
                      │
                      ▼
                 Botpress Cloud
                      │
                      ▼
              Supabase Backend
                      │
        ┌─────────────┼─────────────┐
        │             │             │
        ▼             ▼             ▼
 Job Ingestion   AI Matching   Notification
    Service         Service        Service
        │
        ▼
 Company Career Pages
```

---

## Core Components

### 1. Botpress (Conversation Layer)

Responsible for interacting with users.

### Responsibilities

- User onboarding
- Collecting user preferences
- Updating watchlists
- Calling backend APIs
- Displaying responses to users

---

### 2. Supabase Backend

Responsible for the application's business logic and data management.

### Responsibilities

- Store user information
- Store watchlists
- Store job postings
- Execute backend logic
- Trigger scheduled tasks
- Communicate with AI and notification services

---

### 3. Job Ingestion Service

Responsible for collecting and standardizing job postings from supported sources.

### Version 1

- Company Career Pages

### Future Versions

- LinkedIn
- Naukri
- Apna
- Indeed
- Wellfound
- Company APIs

---

### 4. AI Matching Service

Responsible for determining whether a job matches a user's preferences.

### Inputs

- Job description
- User preferences
- Watchlist filters

### Outputs

- Match Score
- Missing Skills
- Matching Decision (Notify / Ignore)

---

### 5. Notification Service

Responsible for sending notifications to users.

### Version 1

- WhatsApp Notifications

### Future Versions

- Email
- Telegram
- Discord
- Mobile Push Notifications

---

# Data Flow

1. A user registers through Botpress.
2. User preferences and watchlists are stored in Supabase.
3. The Job Ingestion Service periodically scans supported company career pages.
4. Newly discovered jobs are stored in the Jobs database.
5. The AI Matching Service compares each new job against every user's watchlist.
6. If a job satisfies the matching criteria, a notification is created.
7. The Notification Service sends a WhatsApp alert to the user.

---

# Architecture Principles

- Modular Design
- Single Responsibility Principle
- Cloud-Native Architecture
- Event-Driven Processing
- AI-Assisted Decision Making
- Scalable Service-Oriented Design
- Extensible Data Sources

---

# Version 1 Scope

The first version of HireAlert AI includes:

- User onboarding
- Multiple watchlists per user
- Company career page monitoring
- AI-powered job matching
- WhatsApp notifications

The following features are intentionally excluded from Version 1 and are planned for future releases:

- LinkedIn integration
- Naukri integration
- Resume analysis
- Resume optimization
- Cover letter generation
- Interview preparation
- Analytics dashboard