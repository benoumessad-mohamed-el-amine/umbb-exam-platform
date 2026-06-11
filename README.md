# 📝 UniExam – Web-Based Online Examination Platform

UniExam is a professional, high-fidelity web-based online examination portal designed for academic institutions to conduct, evaluate, and manage quizzes and tests. Originally developed as a university course project, it has been modernized into a state-of-the-art web application with robust user-space database automation, high-end styling, and secure candidate session management.

---

## 📌 Features & Enhancements

### 👨‍🎓 Candidate (Student) Dashboard
- **Sleek Profile Banner:** Displays user details, section, and academic group with automated name-initial avatar generation.
- **Dynamic Exam Hub:** View active tests (WAD, OOP, THL) featuring dynamic status badges:
  - **Available:** Unlocked for participation.
  - **Completed (Score: X/20):** Locked post-submission to prevent multiple attempts.
- **Live Performance Tracker:** Progress bar charts summarizing student grades dynamically fetched from the database.
- **Multi-Pane Exam Environment:**
  - **Left Navigation Sidebar:** Interactively tracks answered questions (bubbles turn green) and enables fast scroll navigation.
  - **Right Digital Widget:** Highlights time remaining with glowing alerts during low-time situations.
  - **Secure Strict Selection:** Upgraded input selections to radio groups to ensure strict single-choice answers.

### 👨‍🏫 Administrator & Professor Control Panel
- **Institutional Statistical Monitors:** Overview cards compiling Total Registered Students, Exams Completed, and Average Student Scores computed in real-time.
- **Searchable Student Registry:** Instant filtration and sorting (by name, section, group, grades, or email) to manage records dynamically.
- **Overlay Action Modal:** Sleek popup drawer forms for registering, modifying, or deleting candidate account details.
- **Instant Result Feed:** Automated polling system updating active candidate submissions dynamically.

---

## 🔑 Authentication Credentials

For testing and evaluation, please use the following credentials.

### 1. 👨‍🎓 Candidate (Student) Account
- **Username:** `student1`
- **Password:** `student123`
- **Identity:** Mohamed El Amine (Group A, Section 1)

### 2. 👨‍🏫 Administrator / Professor Account
- **Username:** `admin`
- **Password:** `admin123`
- **Role Access:** Full Candidate Registration, Grading Logs, Search Metrics, and Database Control.

---

## ⚙️ Project Architecture & Stack

- **Backend:** Node.js (Express framework)
- **Database:** MariaDB / MySQL (mysql2/promise wrapper)
- **Frontend:** Vanilla HTML5, High-Fidelity CSS3 (featuring HSL color palettes, Glassmorphism backdrop-filters, custom radio inputs, and interactive animations), and Native Client JavaScript.

---

## 🚀 Getting Started

### 📋 Prerequisites
Ensure that the following system binaries are installed on your Linux environment:
- `node` & `npm`
- `mariadbd` (MariaDB database server)
- `mysqladmin` (MariaDB management tools)

### 💻 Starting the Application
To run the project instantly without configuring system-wide databases or requiring `sudo`/root privileges, use the automated startup script:

1. Open your terminal in the project directory.
2. Grant executable permissions to the runner script:
   ```bash
   chmod +x run.sh
   ```
3. Run the automation runner script:
   ```bash
   ./run.sh
   ```

#### What does `run.sh` automate?
- Checks and initializes a local database directory (`data/db`) inside your project using `mariadb-install-db`.
- Launches a user-space MariaDB daemon listening on localhost (port `3306`) in the background.
- Creates database `exam_platform`, configures the security credentials for database user `API` (password: `password`), and grants all necessary access privileges.
- Seeds the database schemas and candidate accounts from `SqlScript.txt` automatically.
- Launches the Express web server on port `3000`.

Open your browser and navigate to **[http://localhost:3000](http://localhost:3000)** to launch the platform.
