
# DONR | Volunteer & Donation Management Platform

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Flask](https://img.shields.io/badge/Flask-000000?style=for-the-badge&logo=flask&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)
![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white)

## Project Overview

DONR is a collaborative full-stack web application designed to connect nonprofit organizations, volunteers, and donors through a centralized community engagement platform.

The application helps organizations manage volunteer opportunities and donation needs while providing community members with accessible ways to contribute.

Developed as part of COSC 458 Software Engineering at Morgan State University, DONR demonstrates practical experience in full-stack development, relational databases, collaborative software engineering, and Agile project management.

## Project Objectives

- Simplify nonprofit organization management.
- Connect volunteers with available opportunities.
- Improve visibility into organizational donation needs.
- Centralize volunteer and donation information.
- Provide role-specific application functionality.
- Support community engagement through technology.

## Core Features

| Feature | Description |
|---|---|
| User Authentication | User registration and login |
| Role-Based Functionality | Volunteer, donor, and organization roles |
| Volunteer Management | Browse and register for volunteer opportunities |
| Donation Management | View organizational donation needs and track contributions |
| Organization Dashboard | Manage organizational activities |
| Database Integration | Persistent data storage using MySQL |

## Technology Stack

| Category | Technologies |
|---|---|
| Frontend | HTML5, CSS3, JavaScript |
| Backend | Python, Flask |
| Database | MySQL |
| Authentication | Werkzeug password hashing |
| Configuration | Environment variables |
| Version Control | Git, GitHub |
| Project Management | Trello, Agile workflows |
| Development Environment | Visual Studio Code |

## System Architecture

```mermaid
flowchart TD
    A[Users] --> B[Web Interface]
    B --> C[Flask Application]
    C --> D[Authentication and User Roles]
    C --> E[Volunteer Management]
    C --> F[Donation Management]
    C --> G[Organization Dashboard]
    D --> H[(MySQL Database)]
    E --> H
    F --> H
    G --> H
```

## User Roles

### Volunteer

- Browse volunteer opportunities.
- Register for available opportunities.
- Participate in community initiatives.

### Donor

- Browse organizational donation needs.
- Contribute to nonprofit initiatives.
- Access donation-related functionality.

### Organization

- Manage volunteer opportunities.
- Manage donation needs.
- Access organizational dashboard functionality.

## My Portfolio Focus

**Anaya Efferson — Computer Science, Morgan State University**

My portfolio work on DONR focuses on:

- Full-stack application development.
- MySQL database configuration and integration.
- Application troubleshooting and debugging.
- Environment configuration.
- Collaborative software development.
- Application workflow review.
- Project demonstrations and technical documentation.
- Security and repository improvements.

This independent portfolio repository preserves the original collaborative project history while showcasing my continued technical development.

## Security Practices

- Environment-based application configuration.
- Password hashing using Werkzeug.
- Sensitive environment files excluded from version control.
- Required Flask secret key configuration.
- Separate environment configuration template.
- Local database credentials excluded from public documentation.

## Software Development Process

DONR was developed using collaborative software engineering practices, including:

- Agile project planning.
- Trello task management.
- User stories.
- Git branching.
- Collaborative development.
- Application integration.
- Debugging and troubleshooting.
- Project demonstrations.

## Installation and Setup

### Prerequisites

- Python 3
- MySQL Community Server
- Git
- Visual Studio Code (optional)

### 1. Clone the Repository

```bash
git clone https://github.com/Nayascodehous3/DONR-Portfolio.git
cd DONR-Portfolio
```

### 2. Create a Virtual Environment

Windows PowerShell:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

macOS or Linux:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure MySQL

Start your local MySQL server and import the provided `schema.sql` file using MySQL Workbench or the MySQL command-line client.

### 5. Configure Environment Variables

Create a local `.env` file using `.env.example` as a template.

Windows PowerShell:

```powershell
Copy-Item .env.example .env
```

macOS or Linux:

```bash
cp .env.example .env
```

Configure your local database credentials and generate a secure Flask secret key:

```bash
python -c "import secrets; print(secrets.token_hex(32))"
```

Never commit your personal `.env` file.

### 6. Run the Application

```bash
python app.py
```

Open:

http://127.0.0.1:5000

## Future Enhancements

- Expanded automated test coverage.
- Enhanced donation analytics.
- Improved accessibility.
- Additional dashboard visualizations.
- Mobile-responsive interface improvements.
- Cloud deployment.
- Continuous integration and deployment.

## Development Team

| Contributor |
|---|
| Xavier Baines |
| Kyle Holmes |
| Anaya Efferson |
| Kasaan Dornelus |

## Academic Information

- **Institution:** Morgan State University
- **Course:** COSC 458 — Software Engineering
- **Semester:** Fall 2026
- **Project Type:** Collaborative Full-Stack Application

## Original Repository

https://github.com/xbaines42/DONR

This repository is an independent portfolio copy of a collaborative academic project. Original contributor attribution is preserved.

## Connect With Me

**Anaya Efferson**

- [GitHub](https://github.com/Nayascodehous3)
- [LinkedIn](https://www.linkedin.com/in/anayaefferson/)
- Email: nayascodehous3@gmail.com

---

Developed to demonstrate how technology can support nonprofit organizations and strengthen community engagement.
