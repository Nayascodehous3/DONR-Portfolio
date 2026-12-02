# DONR — Donation & Volunteer Resource Network

A Flask + MySQL web application for connecting donors, volunteers, and community organizations.

## Included features

- Registration and login with unique email addresses and Werkzeug password hashing
- Session-based authentication and account-role access control
- Volunteer opportunity browsing, category/search filters, registration and cancellation
- Organization opportunity publishing and volunteer attendance/hour tracking
- Donation need listings (Food, Clothing, Hygiene, Household, Other)
- Donor pledges and organization pledge-status updates
- Organization impact summary reports
- Personalized, transparent category-based recommendations (runs locally; no AI API key required)
- Demo seed opportunities and donation listings

## 1. Requirements

- Python 3.10+ (recommended)
- MySQL Server 8.x running locally
- VS Code or another editor

## 2. Install Python packages

From the project folder in the VS Code terminal:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
```

Edit `.env` and set `FLASK_SECRET_KEY`, `DB_USER`, and `DB_PASSWORD` to your local settings.

## 3. Create database and least-privilege app user

Log in to MySQL as an administrator:

```bash
mysql -u root -p
```

Run these SQL commands (replace the example password with a strong local password):

```sql
CREATE DATABASE IF NOT EXISTS donr CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'donr_app'@'localhost' IDENTIFIED BY 'change_this_password';
CREATE USER IF NOT EXISTS 'donr_app'@'127.0.0.1' IDENTIFIED BY 'change_this_password';
GRANT SELECT, INSERT, UPDATE, DELETE ON donr.* TO 'donr_app'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON donr.* TO 'donr_app'@'127.0.0.1';
FLUSH PRIVILEGES;
EXIT;
```

Then load the schema and demo data from the project directory:

```bash
mysql -u root -p < schema.sql
```

Make `.env` match the application account you just created:

```env
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=donr_app
DB_PASSWORD=change_this_password
DB_NAME=donr
```

The SQL file creates the tables and adds demo opportunities/donation needs. It does **not** create a demo login account.

## 4. Run DONR

```bash
flask --app app run --debug
```

Open http://127.0.0.1:5000. Create your own volunteer, donor, or organization account.

## 5. Demo flow

1. Register a new organization account.
2. Publish a volunteer opportunity and a donation need.
3. Register a volunteer account and sign up for the opportunity.
4. Log back in as the organization, mark attendance, and record hours.
5. Register a donor account, browse donation needs, and pledge a quantity.
6. Log back in as the organization and mark a pledge received.
7. Open Reports and Recommendations.

## Recommendation feature note

The recommendation page uses a small explainable, local ranking algorithm based on categories a user has previously engaged with. It is a practical personalized recommendation feature and does not call a hosted generative-AI model. If the course requires an actual AI/ML model, replace this component with a trained model or an approved API and disclose its data/API requirements.

## Security and production notes

- Never commit `.env` or real passwords to GitHub.
- Passwords are hashed; they are never stored in plaintext.
- The included Flask debug server is for local development only. Use a production WSGI server and HTTPS for deployment.
- Before public deployment, add email verification, password reset, CSRF protection, rate limiting, stronger validation, and privacy/terms pages.
- This is a course project starter. Review and test every workflow before presenting.
