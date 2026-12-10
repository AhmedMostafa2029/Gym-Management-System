# Gym Management System

A web-based Gym Management System built with **ASP.NET Core MVC**, **Entity Framework Core**, and **SQL Server**, following **N-Tier Architecture**.

The system provides a centralized platform for managing members, trainers, sessions, membership plans, subscriptions, bookings, attendance, and health records while applying real-world business rules and clean software development practices.

The project also includes a containerized local deployment using **Docker**, **Docker Compose**, and **Nginx**, with persistent storage and automated database readiness checks.

---

## Table of Contents

- [Live Demo](#live-demo)
- [Screenshots](#screenshots)
- [Features](#features)
- [Architecture](#architecture)
- [Technologies & Tools](#technologies--tools)
- [Project Structure](#project-structure)
- [Business Rules](#business-rules)
- [Getting Started](#getting-started)
- [Containerized Deployment](#containerized-deployment-docker--nginx)
- [Future Improvements](#future-improvements)
- [Author and Contributors](#author-and-contributors)
- [License](#license)

---

## Live Demo

The application is deployed and available online for testing.

**Live Application:**
[Live Demo](https://bit.ly/4ycxZd3)

### Demo Credentials

These are the original public demo credentials, not the local SQL Server password.

- **Email:** admin@gmail.com
- **Password:** P@ssw0rd
- **Role:** Admin

> The demo account has restricted permissions based on the Admin role. The application also supports a Super Admin role with full system access.

---

## Screenshots

### Login

![Login](screenshots/login.png)

### Dashboard

![Dashboard](screenshots/dashboard.png)
![Dashboard](screenshots/dashboard2.png)
![Dashboard](screenshots/dashboard3.png)

### Member Management

![Members](screenshots/members.png)
![Members](screenshots/members1.png)

### Trainer Management

![Trainers](screenshots/trainers.png)

### Session Management

![Sessions](screenshots/sessions.png)

### Membership Plans

![Plans](screenshots/plans.png)
![Plans](screenshots/plans1.png)

### Membership Management

![Memberships](screenshots/memberships.png)

### Booking & Attendance Management

![Bookings](screenshots/bookings.png)
![Bookings](screenshots/bookings1.png)

![Attendance](screenshots/attendance.png)

---

## Features

### Member Management

- Create, view, update, and delete members
- Upload and update member profile photos
- Manage member health records
- Search members by name, email, or phone
- Filter members by city and gender
- Server-side pagination
- Prevent duplicate emails and phone numbers
- Prevent deletion of members with future bookings

### Trainer Management

- Create, view, update, and delete trainers
- Upload and manage trainer profile photos
- Assign trainers to training categories
- Manage trainer information

### Session Management

- Create and manage training sessions
- Assign trainers and categories
- Filter sessions
- Track session status
- Manage session capacity and available slots

### Membership & Plan Management

- Create and manage member subscriptions
- Assign membership plans
- Track membership start and expiration dates
- Activate and deactivate plans
- Prevent assigning inactive plans to new memberships
- Apply membership-related business rules

### Booking & Attendance

- Manage member session bookings
- View upcoming and ongoing sessions
- Track available session capacity
- Manage member attendance
- Prevent invalid bookings

### Authentication & Authorization

- Secure user authentication
- Role-Based Access Control
- Super Admin and Admin roles
- Full system access for Super Admin
- Restricted permissions for Admin users
- Authorization based on user roles

---

## Architecture

The project follows **N-Tier Architecture** and is divided into three main layers:

### Data Access Layer (DAL)

- Entity Models
- Entity Configurations
- DbContext
- Entity Framework Core
- Generic Repository
- Unit of Work
- Database Migrations

### Business Logic Layer (BLL)

- Application Services
- Service Interfaces
- Business Rules
- ViewModels
- AutoMapper
- Result Pattern
- Pagination and Filtering
- File Attachment Services

### Presentation Layer (PL)

- MVC Controllers
- Razor Views
- Form Validation
- Responsive User Interface

---

## Technologies & Tools

### Backend

- C#
- ASP.NET Core MVC
- Entity Framework Core
- LINQ
- AutoMapper

### Database

- SQL Server
- EF Core Code First
- Database Migrations

### Frontend

- Razor Views
- HTML5
- CSS3
- Bootstrap
- Bootstrap Icons
- JavaScript

### Patterns & Practices

- N-Tier Architecture
- Generic Repository Pattern
- Unit of Work Pattern
- Dependency Injection
- Result Pattern
- ViewModel Pattern
- Asynchronous Programming
- CancellationToken
- Server-Side Pagination
- Filtering and Searching

### Deployment & Hosting

- IIS Deployment
- Cloud Hosting
- Production Configuration
- SQL Server Database Deployment
- Connection String Configuration

### DevOps & Containerization

- Docker and multi-stage builds
- Docker Compose
- Nginx reverse proxy
- Docker bridge networking and named volumes
- SQL Server readiness checks
- Git and GitHub

### Authentication & Authorization

- Authentication
- Role-Based Authorization
- Super Admin & Admin Roles

---

## Project Structure

```text
Gym-Management-System/
│
├── GymSystem.DAL
│   ├── Contexts
│   ├── Models
│   ├── Configurations
│   ├── Repositories
│   └── Migrations
│
├── GymSystem.BLL
│   ├── Common
│   ├── Services
│   ├── Utilities
│   └── ViewModels
│
├── GymSystem
│   ├── Controllers
│   ├── Views
│   ├── wwwroot
│   └── Program.cs
│
├── screenshots
├── GymSystem.slnx
├── Dockerfile
├── .dockerignore
├── docker-compose.yml
├── nginx/
│   └── default.conf
└── README.md
```

---

## Business Rules

The application implements several business rules to maintain data consistency:
- Duplicate member emails and phone numbers are prevented
- Members with future bookings cannot be deleted
- Inactive plans cannot be assigned to new memberships
- Plan modifications are restricted when active memberships exist
- Session capacity and available slots are tracked
- Member bookings are validated before creation
- Booking and attendance management are handled separately
- Member and trainer images are managed through a dedicated attachment service

---

## Getting Started

The following instructions describe the original, non-containerized development workflow. For the Docker-based setup, see [Containerized Deployment](#containerized-deployment-docker--nginx).

### Prerequisites

- .NET SDK
- SQL Server
- Visual Studio

### Installation

1. Clone the repository:

```bash
git clone https://github.com/AhmedMostafa2029/Gym-Management-System.git
```

2. Navigate to the project directory:

```bash
cd Gym-Management-System
```

3. Configure the database connection string in `appsettings.json`.

4. Apply database migrations:

```bash
dotnet ef database update
```

5. Run the application using Visual Studio or:

```bash
dotnet run
```

---

## Containerized Deployment (Docker & Nginx)

The repository includes a Docker-based deployment workflow for running the existing ASP.NET Core application, SQL Server, and Nginx as a single local stack. The application source code and its N-Tier Architecture remain unchanged.

### Deployment Architecture

```mermaid
flowchart LR
    U[Browser] -->|HTTP 8081| N[NGINX :80]
    subgraph Docker[Docker Compose - gym-network]
        N -->|HTTP 8080| A[ASP.NET Core 8]
        A -->|TCP 1433| D[(SQL Server 2022)]
        A --- V1[(Uploaded images)]
        A --- V2[(Data Protection keys)]
        D --- V3[(Database files)]
    end
```

| Service | Technology | Network access |
| --- | --- | --- |
| `nginx` | Nginx Alpine | `127.0.0.1:8081` → container port `80` |
| `gym-app` | ASP.NET Core 8 / Kestrel | Internal port `8080` |
| `gym-db` | SQL Server 2022 Developer | Internal port `1433` |

All services communicate over a dedicated Docker bridge network using service names. Only Nginx publishes a host port; the application and database do not publish their ports directly.

### DevOps Implementation

- **Multi-stage Docker build:** restores dependencies and publishes the application in a .NET 8 SDK stage, then copies the published output into a smaller ASP.NET Core runtime image.
- **Build caching:** project files are copied before dependency restoration so Docker can reuse the restore layer when dependencies have not changed.
- **Docker Compose:** defines service configuration, networking, environment variables, persistent storage, and startup dependencies.
- **Database readiness:** a SQL Server health check executes `SELECT 1`; the application waits until the database is healthy before starting.
- **Persistent storage:** external named volumes retain database files, uploaded images, and ASP.NET Core Data Protection keys across container recreation.
- **Reverse proxy:** Nginx forwards requests to the application, preserves the host header, supplies forwarded headers, and allows request bodies up to 10 MB.
- **Configuration separation:** database connection settings are passed through environment files rather than requiring changes to the application source.

### Deployment Files

```text
Gym-Management-System/
├── Dockerfile
├── .dockerignore
├── docker-compose.yml
├── nginx/
│   └── default.conf
├── .env                 # Local only; create before startup
├── .env.app             # Local only; create before startup
└── README.md
```

### Docker Quick Start

#### 1. Prerequisites

- Docker Engine and Docker Compose v2.30.0 or later (`env_file` raw format support).
- Git and an x86-64 Linux environment or compatible Docker installation capable of running the SQL Server Linux image.
- Sufficient memory and disk space for SQL Server and the .NET build images.

A host installation of the .NET SDK or SQL Server is not required for the containerized workflow.

#### 2. Clone the deployment branch

```bash
git clone -b devops https://github.com/AhmedMostafa2029/Gym-Management-System.git
cd Gym-Management-System
```

Once the deployment changes are merged into the default branch, that branch can be cloned instead.

#### 3. Configure local environment files

Before creating the files, exclude them from Git locally:

```bash
printf '\n/.env\n/.env.app\n' >> .git/info/exclude
```

Create `.env` in the repository root:

```dotenv
ACCEPT_EULA=Y
MSSQL_PID=Developer
MSSQL_SA_PASSWORD=REPLACE_WITH_STRONG_PASSWORD
```

Create `.env.app` in the same directory:

```dotenv
ASPNETCORE_ENVIRONMENT=Production
ConnectionStrings__DefaultConnection=Server=gym-db,1433;Database=GymSystemDb;User Id=sa;Password=REPLACE_WITH_STRONG_PASSWORD;Encrypt=True;TrustServerCertificate=True;
```

Replace both placeholders with the same strong, unique password that satisfies SQL Server's password policy. For this example, use a long password containing upper- and lowercase letters, digits, and safe punctuation such as `!` or `@`; avoid whitespace, dollar signs, semicolons and quotation marks to prevent parsing issues. Do not commit either file. On Linux, restrict their permissions:

```bash
chmod 600 .env .env.app
git check-ignore .env .env.app
```

Both filenames should be printed by the last command. SQL Server uses its existing credentials when an initialized database volume is reused; changing an environment file alone does not reliably reset the existing password.

#### 4. Create persistent volumes

The Compose configuration references external volumes, so they must exist before the first startup:

```bash
docker volume create gym-db-data
docker volume create gym-app-uploads
docker volume create gym-app-keys
```

| Volume | Container mount | Purpose |
| --- | --- | --- |
| `gym-db-data` | `/var/opt/mssql` | Database and SQL Server files |
| `gym-app-uploads` | `/app/wwwroot/Files/Images` | Uploaded application images |
| `gym-app-keys` | `/root/.aspnet/DataProtection-Keys` | Authentication and antiforgery protection keys |

Do not attach the database volume to multiple running SQL Server instances at the same time.

#### 5. Build and start the stack

```bash
docker compose config --quiet
docker compose up -d --build
docker compose ps
```

For an already built local application image, use `docker compose up -d --no-build` instead. On initial startup, SQL Server must become healthy before the application starts its database initialization. Application readiness may take additional time.

#### 6. Access the application

Open [http://localhost:8081](http://localhost:8081) on the Docker host. Nginx forwards requests to the internal application service. The original hosted demo is separate from this local deployment.

### Verification and Operations

| Command | Purpose |
| --- | --- |
| `docker compose ps` | Inspect service status and published ports |
| `docker compose logs --tail 50 gym-app` | Review application startup and errors |
| `docker compose logs --tail 50 gym-db` | Review SQL Server startup |
| `docker compose logs --tail 50 nginx` | Inspect reverse proxy logs |
| `docker compose exec nginx nginx -t` | Validate Nginx configuration |
| `docker compose stop` | Stop services without removing containers |
| `docker compose up -d --no-build` | Start the existing deployment |
| `docker compose down` | Remove Compose containers and its network; external volumes remain |

Verify the entry point and the login page:

```bash
curl -I --max-time 10 http://localhost:8081
curl -sS -o /dev/null -w '%{http_code}\n' \
  --max-time 10 http://localhost:8081/Account/Login
```

An unauthenticated request to the root should normally return `302 Found` and redirect to the login page. The login page should return `200` for a GET request. Direct access via `http://localhost:8080` should fail on the host unless another unrelated service is using that port. SQL Server should report `healthy` in Compose.

```bash
# Expected to fail: the application port is not published.
curl -I --max-time 10 http://localhost:8080
```

After recreating the application container, restart Nginx to refresh upstream name resolution with the current proxy configuration:

```bash
docker compose restart nginx
```

### Troubleshooting

| Symptom | Action |
| --- | --- |
| SQL Server is unhealthy | Inspect database logs, check the configured password and available resources. |
| Nginx returns `502 Bad Gateway` | Check whether the application has finished starting; inspect logs and restart Nginx if the application container was recreated. |
| Login endpoint returns `405` with `curl -I` | Use a GET request; `-I` sends HEAD. |
| Old cookies or antiforgery tokens fail | Clear site cookies or use a private window; keep the Data Protection volume attached to retain subsequent keys. |
| Application exits unexpectedly | Inspect Compose logs, container state, available memory and disk space before rebuilding or deleting anything. |

### Deployment Scope and Security Notes

This setup is intended for local development, integration testing, and portfolio demonstration. It uses loopback-only HTTP, SQL Server Developer Edition, and a trusted-server-certificate connection for the local database. It is not a hardened public production deployment. The `sa` account, unencrypted key storage, lack of TLS, and mutable image tags are limitations to address before public deployment. External volumes provide persistence, not backups; protect and back up their contents separately. Never publish real environment credentials or Data Protection keys.

---

## Future Improvements

- ASP.NET Core Identity
- Advanced Dashboard Analytics
- Email Notifications
- Membership Expiration Notifications
- Reporting and Data Export
- Automated Testing
- Global Exception Handling

---

## Author and Contributors

### Application Development

**Ahmed Mostafa Mohamed**

Backend .NET Developer

GitHub: **AhmedMostafa2029**

### DevOps & Containerization

**Kasem** — Docker, Docker Compose, persistent storage, SQL Server integration, and Nginx reverse proxy.

GitHub: [a-e-kasem](https://github.com/a-e-kasem)

---

## License

This project was developed for educational and portfolio purposes.
