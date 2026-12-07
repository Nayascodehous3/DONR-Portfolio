# DONR — Volunteer and Donation Tracker

## Project Overview

DONR is a volunteer and donation tracking platform designed to connect volunteers, donors, and nonprofit organizations.

The goal is to help organizations manage volunteer opportunities and donation needs while allowing community members to find ways to contribute.

## Team Members

- Xavier Baines
- Kyle Holmes
- Anaya Efferson
- Kasaan Dornelus

## Technologies Used

- Python
- Flask
- MySQL
- HTML
- CSS
- JavaScript

## Features

The project includes features such as:

- User registration and login
- Different user roles: volunteer, donor, and organization
- Volunteer opportunity listings
- Volunteer registration for opportunities
- Donation need listings
- Donation tracking
- Organization features and dashboards

Only list features that are actually implemented in the current version of the project.

## Requirements

Before running the project, install:

- Python 3
- MySQL Community Server
- Git
- Visual Studio Code (recommended)

## Getting Started

### 1. Clone the repository

Open a terminal and run:

```bash
git clone https://github.com/xbaines42/DONR
```

Enter the project folder:

```bash
cd DONR_complete
```

The folder name may be different depending on where you cloned the repository.

### 2. Create a virtual environment

On macOS:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

On Windows:

```bash
python -m venv .venv
.venv\Scripts\activate
```

### 3. Install dependencies

```bash
pip install -r requirements.txt
```

### 4. Set up the MySQL database

Start MySQL and create the DONR database using the project's SQL file.

From the project folder, run:

```bash
mysql -u root -p < schema.sql
```

Enter your own MySQL password when prompted.

This imports the database tables and any included demo data.

### 5. Configure environment variables

Create a local `.env` file in the project folder.

Add the database settings required by the application, such as the database host, database name, username, and password.

Use your own local MySQL credentials.

**Do not upload your `.env` file to GitHub.**

### 6. Run the application

With your virtual environment activated, run:

```bash
python app.py
```

Open the local address shown in the terminal, commonly:

```text
http://127.0.0.1:5000
```

## Working With GitHub

Before starting work, pull the latest changes:

```bash
git pull origin main
```

After making changes:

```bash
git add .
git commit -m "Describe your changes"
git push origin main
```

For larger features, create a separate branch and open a pull request before merging into `main`.

## Database Notes

Each team member should configure their own local MySQL database.

The database is not hosted by GitHub. GitHub stores the project files, while MySQL stores the application's user accounts and other data.

Do not commit database passwords or private user data.

## Project Status

This project is being developed for COSC 458 Software Engineering.

Features may change as development continues.
st every workflow before presenting.
