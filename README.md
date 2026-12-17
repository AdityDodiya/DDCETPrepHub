# DDCETPrepHub — Exam-Prep Platform for DDCET Aspirants

> 🚧 **Status: In active development.** The core test engine and analysis are working. Login/registration and the full database setup are in progress.

## Why I am building this

Every year, diploma students in Gujarat take **DDCET** (Diploma to Degree Common Entrance Test) to get direct admission to the 2nd year of a degree course.

Most DDCET preparation happens in **paid private coaching**. Many students from small towns and low-income families cannot afford it, and there is no common online place where they can practise topic by topic and find their weak areas.

DDCETPrepHub aims to give these students that place, and to give faculty a quick way to make question papers for their own classes.

I studied through the diploma route myself and mentored 300+ diploma students, so I have seen this gap first-hand.

## What works today

### For students
- **Custom tests by topic, chapter, subject, or a full mock.** Students pick subjects, chapters and topics.
- **Timed test window** with a live timer, auto-save, and **resume** if the browser closes.
- **Analysis engine** (`app/models/AnalysisEngine.php`) after every test:
  - marks each topic, chapter, subject and difficulty level as **Strong (≥75%)**, **Average (40–74%)** or **Weak (<40%)**
  - keeps a **topic heatmap** that updates across tests
  - gives written insights, an improvement plan, an exam-readiness level, and a priority list of topics to fix first
  - only judges the questions the student actually attempted, with no guesses about the rest of the syllabus
- **Answer key** with the correct options after submission
- **Downloadable PDF diagnostic report**, made with Python ReportLab (`generate_pdf.py`)
- **Progress tracking**, saved in the database after every test

### For faculty
- **Generate question papers** by subject, chapters, topics, difficulty, number of questions, and random or fixed order
- **Generate the matching answer key**, with the institute name and exam title printed on it

## In progress

- [ ] Login and registration (student / faculty roles)
- [ ] Home routing and clean URLs
- [ ] Database schema and sample question bank in `database/`
- [ ] Hosting the site so students can use it online

## Tech stack

PHP (MVC structure) · MySQL (mysqli) · JavaScript / AJAX · Tailwind CSS · Python (ReportLab) for PDF reports

## Project structure

```
DDCETPrepHub/
├── app/
│   ├── controllers/   StudentController, FacultyController (AJAX + form actions)
│   ├── models/        Question, AnalysisEngine (the diagnostics logic)
│   └── views/         student, faculty, home, layouts
├── assets/            logo and static files
├── config/            database.example.php → copy to database.php
├── database/          SQL schema (coming soon)
└── generate_pdf.py    PDF diagnostic report generator
```

## Run locally (XAMPP / WAMP)

1. Copy the project into `htdocs/ddcet`.
2. Create a MySQL database named `ddcet_portal` and import the schema from `database/`.
3. Copy `config/database.example.php` to `config/database.php` and set your MySQL user and password.
4. Install the PDF library: `pip install -r requirements.txt`
5. Open `http://localhost/ddcet/` in your browser.

## Author

**Aditya Dodiya**, M.Tech Cyber Security, Nirma University
[GitHub](https://github.com/AdityDodiya) · [LinkedIn](https://www.linkedin.com/in/adityadodiya/)
