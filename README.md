 # AlSalah-QuranCenter-DB

![Docker CI](https://github.com/naeemriad152-sys/AlSalah-QuranCenter-DB/actions/workflows/docker-ci.yml/badge.svg)

An Arabic (RTL) web application for managing a Quran memorization center —
**Al-Salah Center for Teaching the Holy Quran and Sunnah (Gaza, Palestine)**.
It lets supervisors manage the students database, search records, book
recitation (Sard) sessions and exams, and generate printable certificates.
The app is fully containerized: anyone can run it with a single Docker command.

---

## Features
- Main students database (add / edit / delete records)
- Fast search across students
- Recitation (Sard) and exam booking
- Certificate generation and printing
- Light / dark theme
- Works offline — data is saved locally in the browser

## Tech Stack
| Layer | Technology |
|---|---|
| Frontend | HTML5, CSS3, vanilla JavaScript (single-page, RTL Arabic UI) |
| Storage | Browser `localStorage` / `IndexedDB` (no backend required) |
| Web server | Nginx 1.27 (Alpine) |
| Containers | Docker (multi-stage build), Docker Compose |
| CI | GitHub Actions |

## Project Structure
```
AlSalah-QuranCenter-DB/
├─ src/
│  └─ index.html              # the web application
├─ nginx/
│  └─ default.conf            # Nginx config (+ /health endpoint, gzip)
├─ docs/
│  ├─ screenshots/            # assignment screenshots
│  └─ notes.md                # technical notes
├─ .github/workflows/
│  └─ docker-ci.yml           # CI: build + run + smoke test
├─ Dockerfile                 # multi-stage build with HEALTHCHECK
├─ docker-compose.yml
├─ Makefile
├─ .dockerignore
├─ .gitignore
└─ README.md
```

## Prerequisites
- Docker 20.10+ (Docker Compose v2 for the compose option)
- Or simply open the repo in **GitHub Codespaces** (Docker is preinstalled)

---

## Quick Start (Docker)
```bash
# 1) Clone the repository
git clone https://github.com/naeemriad152-sys/AlSalah-QuranCenter-DB.git
cd AlSalah-QuranCenter-DB

# 2) Build the image
docker build -t alsalah-quran-center-db:1.0 .

# 3) Run the container
docker run -d --name alsalah-app -p 8080:80 alsalah-quran-center-db:1.0
```
Open **http://localhost:8080** in your browser.

## Run with Docker Compose (Bonus)
```bash
docker compose up -d --build      # start
docker compose ps                 # status
docker compose down               # stop
```
Use a different host port: `APP_PORT=9090 docker compose up -d`

## Run with Makefile (Bonus)
```bash
make build     # build the image
make run       # run on port 8080
make health    # check /health
make logs      # follow logs
make stop      # stop & remove container
make clean     # remove container + image
make up        # docker compose up
make down      # docker compose down
```

## Stop & Clean Up
```bash
docker stop alsalah-app
docker rm alsalah-app
docker rmi alsalah-quran-center-db:1.0
```

---

## Configuration
| Setting | Value |
|---|---|
| Container port | `80` (Nginx) |
| Host port | `8080` (change with `-p <port>:80` or `APP_PORT`) |
| Health endpoint | `GET /health` → `{"status":"ok"}` |
| Environment variables | None required |
| Data persistence | Stored in the user's browser (localStorage / IndexedDB) |

## How to Test
1. **Health check**
   ```bash
   curl http://localhost:8080/health
   # {"status":"ok","service":"alsalah-quran-center-db"}
   ```
2. **Container health** — `docker ps` should show `(healthy)` in STATUS.
3. **UI test** — open http://localhost:8080 then:
   - add a new student in the main database
   - search for the student by name
   - book a recitation / exam session
   - open the certificate page and print / preview it

## Screenshots
| Docker build | Container running |
|---|---|
| ![build](docs/screenshots/01-docker-build.png) | ![running](docs/screenshots/02-container-running.png) |

| App in browser | GitHub Actions CI |
|---|---|
| ![app](docs/screenshots/03-app-running.png) | ![ci](docs/screenshots/04-github-actions.png) |

## Docker Design Notes
- **Multi-stage build:** stage 1 (Alpine) validates the source and pre-compresses
  `index.html` with gzip; stage 2 ships only the static files on `nginx:alpine`.
  Final image ≈ **23 MB**.
- **HEALTHCHECK** calls `/health` every 30s.
- **.dockerignore** keeps docs, Git data and CI files out of the build context.

More details: [docs/notes.md](docs/notes.md)

## Attribution
This is an original project developed for Al-Salah Center. It is **not** based
on any third-party open-source project. Base images: official `nginx` and
`alpine` images from Docker Hub.

## Author
**naeemriad152-sys** — OS LAB, Assignment #2 (Docker & GitHub)

