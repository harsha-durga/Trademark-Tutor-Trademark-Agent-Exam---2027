# Trade Mark Tutor (Trademark Agent Exam - 2027) - index.html is the working file. Just download and open in Chrome browser.

A self-contained, interactive single-page web application designed as a personalized study companion for the **Indian Trade Marks Agent Examination (2027)** *(Geographical Indications excluded)*.

## Features
- **5 Comprehensive Knowledge Bases**:
  - The Trade Marks Act, 1999 (Sections 1–159)
  - The Trade Marks Rules, 2017 (with Schedules)
  - TM Manual (Practice & Procedure)
  - NICE Classification (13th Edition)
  - Madrid Protocol
- **Interactive Learning Modes**:
  - **Grid Map**: Visual chapter/section matrix with progress tracking and keyword highlighting.
  - **Interactive Trees**: Hierarchical breakdown of statutory provisions with direct bare-act text lookup.
  - **Practice Quiz**: Shufflable MCQ practice pool filterable by chapter and section.
  - **Summary Table**: Searchable quick-reference table with exam & practice notes.
  - **Progress Chart**: Chapter-wise completion tracker stored locally in the browser.

## Project Structure
```text
.
├── .github/
│   └── workflows/
│       └── docker-and-pages.yml   # CI/CD: Validates Docker build & deploys GitHub Pages
├── .dockerignore                  # Excludes non-runtime files from Docker context
├── .gitignore                     # Standard Git ignore rules
├── Dockerfile                     # Lightweight Nginx Alpine container build
├── docker-compose.yml             # One-command local container orchestration
├── nginx.conf                     # Gzip compression & security headers config
├── index.html                     # Self-contained Trade Mark Tutor web application
└── README.md                      # Project documentation
```

## Running with Docker

### Option 1: Docker Compose (Recommended)
```bash
docker compose up -d --build
```
Access the app at **http://localhost:8080**.

### Option 2: Docker CLI
```bash
docker build -t trademark-tutor .
docker run -d -p 8080:80 --name trademark-tutor-app trademark-tutor
```

## Deploying to GitHub & GitHub Pages
1. Initialize Git and push to your GitHub repository:
   ```bash
   git init
   git add .
   git commit -m "Initial commit: Trade Mark Tutor with Docker & GitHub workflows"
   git branch -M main
   git remote add origin https://github.com/<your-username>/<your-repo>.git
   git push -u origin main
   ```
2. In your GitHub repository, navigate to **Settings → Pages**, and under **Build and deployment**, set **Source** to **GitHub Actions**. Every push to `main` will automatically validate the Docker build and publish the site.
