# HireAlert AI - API Design

## Overview

HireAlert AI exposes REST APIs through Supabase Edge Functions.

These APIs allow Botpress to communicate with the backend while keeping the business logic centralized and independent of the chatbot.

All APIs accept and return JSON.

---

# Base URL

Development

```
https://<project-ref>.supabase.co/functions/v1
```

Production

```
https://api.hirealert.ai
```

---

# API Endpoints

## 1. Register User

Registers a new user in the system.

### Endpoint

```
POST /register-user
```

### Request Body

```json
{
  "fullName": "Varsha R",
  "email": "varsha@example.com",
  "phoneNumber": "+919876543210"
}
```

### Success Response

```json
{
  "success": true,
  "message": "User registered successfully.",
  "userId": "uuid"
}
```

---

## 2. Create Watchlist

Creates a new watchlist for a user.

### Endpoint

```
POST /create-watchlist
```

### Request Body

```json
{
  "userId": "uuid",
  "name": "Dream Companies"
}
```

### Success Response

```json
{
  "success": true,
  "watchlistId": "uuid"
}
```

---

## 3. Update Watchlist Preferences

Updates the filters associated with a watchlist.

### Endpoint

```
POST /update-watchlist
```

### Request Body

```json
{
  "watchlistId": "uuid",
  "preferredRoles": [
    "Software Engineer"
  ],
  "preferredLocations": [
    "Bangalore"
  ],
  "experienceLevel": "0-1 Years",
  "employmentType": "Full-Time",
  "requiredSkills": [
    "Java",
    "SQL"
  ],
  "remotePreference": true
}
```

### Success Response

```json
{
  "success": true,
  "message": "Watchlist updated successfully."
}
```

---

## 4. Add Companies to Watchlist

Associates one or more companies with a watchlist.

### Endpoint

```
POST /watchlist-companies
```

### Request Body

```json
{
  "watchlistId": "uuid",
  "companyIds": [
    1,
    2,
    3
  ]
}
```

### Success Response

```json
{
  "success": true,
  "message": "Companies added successfully."
}
```

---

## 5. Get User Watchlists

Returns all watchlists created by a user.

### Endpoint

```
GET /watchlists/{userId}
```

### Success Response

```json
{
  "success": true,
  "watchlists": [
    {
      "id": "uuid",
      "name": "Dream Companies",
      "status": "Active"
    }
  ]
}
```

---

# Future Endpoints (V2)

The following APIs are planned for future releases:

- Pause Watchlist
- Delete Watchlist
- Resume Upload
- Resume Analysis
- Search Companies
- Notification History
- AI Interview Preparation

---

# API Design Principles

- RESTful architecture
- JSON request and response format
- Stateless endpoints
- UUID-based resource identification
- Clear success and error messages
- Versioned through Supabase Edge Functions