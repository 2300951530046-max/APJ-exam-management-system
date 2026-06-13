# APJ University — Exam Management System

A full-stack web application to manage the complete examination lifecycle — from scheduling and seating allocation to invigilation assignment, attendance recording, and analytics reporting.

---

## Features

- **Admin Authentication** — Secure JWT-based login with Google OAuth support
- **Student Management** — Add, edit, delete, and bulk import student records
- **Faculty Management** — Manage faculty profiles with availability tracking and duty count
- **Room Management** — Configure examination halls with capacity and seating layout
- **Exam Scheduling** — Schedule exams with subject, date, shift, branches, and semester
- **Seating Allocation** — Auto-generate interleaved seating plans to prevent copying
- **Invigilation Assignment** — Auto-assign chief and assistant invigilators per room with load balancing
- **Attendance Management** — Digital attendance sheets with real-time marking
- **Summary & Reports** — Printable seating plans, attendance summaries, and analytics dashboard

---

## Tech Stack

| Layer | Technology |
|---|---|
| Frontend | React.js, Vite, Tailwind CSS |
| Backend | PHP 8.1+, Apache |
| Database | MySQL / MariaDB |
| Auth | JWT (JSON Web Tokens) |
| Dev Environment | XAMPP |

---

## Getting Started

### Prerequisites
- [Node.js](https://nodejs.org/) 18+
- [XAMPP](https://www.apachefriends.org/) (Apache + MySQL + PHP 8.1+)

### 1. Clone & Place in XAMPP

```bash
git clone <repo-url>
# Move/copy the project folder into your XAMPP htdocs:
# C:\xampp\htdocs\exam-manager-main\
```

### 2. Database Setup

Start XAMPP (Apache + MySQL), then import the schema via phpMyAdmin:

- Open `http://localhost/phpmyadmin`
- Click **Import** → select `backend/database/schema.sql` → **Go**

Default admin login:
- **Email:** `admin@aktu.ac.in` (or `admin` as username)
- **Password:** `admin123`

### 3. Backend Configuration

Create a `.env.backend` file in the project root:

```env
DB_HOST=127.0.0.1
DB_PORT=3306
DB_NAME=exam_manager
DB_USER=root
DB_PASS=
JWT_SECRET=your-long-random-secret-key-min-32-chars
JWT_EXPIRY=86400
```

> ⚠️ `.env.backend` is in `.gitignore` — never commit secrets.

### 4. Frontend Setup

```bash
npm install
npm run dev
```

App runs at **http://localhost:5173**

Backend API at **http://localhost/exam-manager-main/backend**

### 5. Production Build

```bash
npm run build
```

Output in `dist/` folder.

---

## Project Structure

```
exam-manager-main/
├── backend/
│   ├── config/           # Database and CORS config
│   ├── controllers/      # API controllers
│   ├── database/
│   │   └── schema.sql    # Full DB schema + seed admin user
│   ├── helpers/          # JWT, response, rate limiting
│   ├── middleware/        # JWT auth middleware
│   ├── index.php         # Entry point
│   └── router.php        # URL router
├── src/
│   ├── app/
│   │   ├── components/   # React page components
│   │   ├── lib/          # API client, global store, utilities
│   │   └── routes.jsx    # React Router routes
│   ├── assets/           # Logo and images
│   └── styles/           # Tailwind CSS + theme
├── .env.backend          # ← create this locally (not in repo)
├── .gitignore
├── package.json
└── vite.config.js
```

---

## Database Tables

| Table | Description |
|---|---|
| `admin_login` | User authentication |
| `students` | Student academic records |
| `faculty` | Faculty profiles & availability |
| `rooms` | Exam hall configuration (rows × cols) |
| `exams` | Scheduled examinations |
| `seating_allocations` | Student seat assignments |
| `invigilation_allocations` | Faculty room assignments |
| `attendance_records` | Per-student attendance per exam |

---

## Environment Variables

| Variable | Description | Default |
|---|---|---|
| `DB_HOST` | MySQL host | `127.0.0.1` |
| `DB_PORT` | MySQL port | `3306` |
| `DB_NAME` | Database name | `exam_manager` |
| `DB_USER` | MySQL user | `root` |
| `DB_PASS` | MySQL password | _(blank)_ |
| `JWT_SECRET` | Secret key for JWT signing | _(must set)_ |
| `JWT_EXPIRY` | Token expiry in seconds | `86400` |
| `VITE_API_BASE` | Frontend API base URL override | _(optional)_ |
| `VITE_GOOGLE_CLIENT_ID` | Google OAuth client ID | _(optional)_ |
