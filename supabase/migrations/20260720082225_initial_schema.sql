-- Enable UUID generation
CREATE EXTENSION IF NOT EXISTS pgcrypto;

--------------------------------------------------
-- USERS
--------------------------------------------------

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    full_name TEXT NOT NULL,

    email TEXT NOT NULL UNIQUE,

    phone_number TEXT NOT NULL UNIQUE,

    created_at TIMESTAMPTZ DEFAULT now()
);

--------------------------------------------------
-- COMPANIES
--------------------------------------------------

CREATE TABLE companies (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    company_name TEXT NOT NULL UNIQUE,

    career_page_url TEXT NOT NULL,

    search_strategy TEXT NOT NULL,

    active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ DEFAULT now()
);

--------------------------------------------------
-- WATCHLISTS
--------------------------------------------------

CREATE TABLE watchlists (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,

    name TEXT NOT NULL,

    preferred_roles TEXT[],

    preferred_locations TEXT[],

    experience_level TEXT,

    employment_type TEXT,

    required_skills TEXT[],

    remote_preference BOOLEAN NOT NULL DEFAULT FALSE,

    status TEXT NOT NULL DEFAULT 'active'
        CHECK (status IN ('active', 'paused')),

    notification_frequency TEXT NOT NULL DEFAULT 'instant'
        CHECK (
            notification_frequency IN (
                'instant',
                'daily',
                'weekly'
            )
        ),

    created_at TIMESTAMPTZ DEFAULT now()
);

--------------------------------------------------
-- WATCHLIST COMPANIES
--------------------------------------------------

CREATE TABLE watchlist_companies (
    watchlist_id UUID NOT NULL REFERENCES watchlists(id) ON DELETE CASCADE,

    company_id UUID NOT NULL REFERENCES companies(id) ON DELETE CASCADE,

    PRIMARY KEY (watchlist_id, company_id)
);

--------------------------------------------------
-- JOBS
--------------------------------------------------

CREATE TABLE jobs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    company_id UUID NOT NULL REFERENCES companies(id) ON DELETE CASCADE,

    title TEXT NOT NULL,

    location TEXT,

    experience_level TEXT,

    employment_type TEXT,

    salary TEXT,

    application_deadline DATE,

    job_url TEXT NOT NULL UNIQUE,

    description TEXT,

    source TEXT NOT NULL DEFAULT 'company_careers',

    posted_date DATE,

    scraped_at TIMESTAMPTZ DEFAULT now()
);

--------------------------------------------------
-- NOTIFICATIONS
--------------------------------------------------

CREATE TABLE notifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,

    job_id UUID NOT NULL REFERENCES jobs(id) ON DELETE CASCADE,

    notification_channel TEXT NOT NULL DEFAULT 'whatsapp',

    status TEXT NOT NULL DEFAULT 'pending'
        CHECK (
            status IN (
                'pending',
                'sent',
                'failed'
            )
        ),

    sent_at TIMESTAMPTZ,

    created_at TIMESTAMPTZ DEFAULT now(),

    UNIQUE (user_id, job_id)
);