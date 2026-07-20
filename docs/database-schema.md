# HireAlert AI - Database Schema

## Overview

HireAlert AI uses PostgreSQL (Supabase) as its primary database.

The database is designed around seven core entities:

- Users
- Watchlists
- Watchlist Preferences
- Companies
- Watchlist Companies
- Jobs
- Notifications

This structure allows the platform to scale while keeping the data normalized, maintainable, and extensible for future integrations.

---

# Entity Relationship

```text
User
 │
 ├── Watchlists
 │       │
 │       ├── Watchlist Preferences
 │       └── Watchlist Companies
 │
 └── Notifications

Companies
 │
 └── Jobs
```

---

# 1. Users

Stores registered users.

### Fields

- id
- full_name
- email
- phone_number
- created_at

---

# 2. Watchlists

A user can create multiple watchlists.

### Example

- Dream Companies
- Remote Jobs
- Product Companies

### Fields

- id
- user_id
- name
- status
- notification_frequency
- created_at

---

# 3. Watchlist Preferences

Stores the filters associated with a watchlist.

### Fields

- id
- watchlist_id
- preferred_roles
- preferred_locations
- experience_level
- employment_type
- required_skills
- remote_preference

---

# 4. Companies

Stores companies supported by HireAlert.

### Fields

- id
- company_name
- career_page_url
- search_strategy
- active

---

# 5. Watchlist Companies

Associates one or more companies with a watchlist.

This allows each watchlist to monitor multiple companies.

### Fields

- watchlist_id
- company_id

---

# 6. Jobs

Stores every job collected from supported sources.

Version 1 uses company career pages as the only source.

### Fields

- id
- company_id
- title
- location
- experience
- employment_type
- job_url
- description
- source
- posted_date
- scraped_at

---

# 7. Notifications

Tracks every notification sent to users and prevents duplicate alerts.

### Fields

- id
- user_id
- job_id
- notification_channel
- status
- sent_at

### Status Values

- Pending
- Sent
- Failed

---

# Design Principles

- A user can own multiple watchlists.
- A watchlist can monitor multiple companies.
- Each watchlist has its own preferences.
- A company can publish multiple jobs.
- Jobs are stored only once, regardless of how many users match them.
- Notifications prevent duplicate job alerts.
- Future integrations (LinkedIn, Naukri, Indeed, Wellfound, etc.) will reuse the same Jobs table without changing the database structure.

---

# Version 1 Scope

Version 1 supports:

- User management
- Multiple watchlists
- Company career page monitoring
- AI-powered job matching
- WhatsApp notifications

Future versions will add additional job sources and notification channels without requiring changes to the core database schema.