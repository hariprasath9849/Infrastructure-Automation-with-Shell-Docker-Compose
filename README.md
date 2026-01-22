# Project 04 - Infrastructure Automation with Shell + Docker Compose

## Objective

Simulate a local DevOps environment without cloud services by running and automating multiple services using Docker Compose and a shell script.

## Services Used

- Nginx - Reverse proxy
- Flask App - Sample Python application
- Redis - In-memory database
- Jenkins - CI/CD automation server
- Docker and Docker Compose - Container orchestration

## Environment

- OS: WSL Ubuntu
- Containerization: Docker
- Orchestration: Docker Compose

## Step-by-Step Process Followed

1) Set up WSL Ubuntu environment.

- Opened WSL Ubuntu terminal.
- Updated system packages:

```bash
sudo apt update
sudo apt upgrade -y
```

2) Installed Docker and Docker Compose.

```bash
sudo apt install -y docker.io docker-compose
sudo systemctl enable --now docker
sudo usermod -aG docker $USER
newgrp docker
```

Verified installation:

```bash
docker --version
docker-compose --version
```

3) Created project directory structure.

```
Project04/
│-- app/
│   ├-- app.py
│   └-- requirements.txt
│-- nginx/
│   └-- conf/
│       └-- default.conf
│-- docker-compose.yml
│-- setup.sh
│-- README.md
```

4) Developed the Flask application.

- Created a simple Flask app.
- Connected it to Redis.
- Incremented a counter on each page visit.

Key point: the Flask app connects to Redis using the Docker Compose service name, not localhost.

5) Configured Redis service.

- Used the official Redis Docker image.
- Exposed Redis internally for the Flask app.
- Stored page visit count in Redis.

6) Configured Nginx as a reverse proxy.

- Nginx listens on port 8080.
- Forwards requests to the Flask app internally.

Flow:

Browser -> Nginx -> Flask -> Redis

7) Defined all services in docker-compose.yml.

Services:

- Jenkins
- Redis
- Flask App
- Nginx

Benefits:

- Single command to start all services.
- Automatic Docker networking.
- Clean service-to-service communication.

8) Automated setup using shell script (setup.sh).

The script:

- Updates the system.
- Installs Docker and Docker Compose.
- Starts Docker.
- Brings up all containers.

```bash
./setup.sh
```

9) Debugged and fixed real issues.

Issues encountered:

- 502 Bad Gateway -> Flask app not running.
- 500 Internal Server Error -> Redis hostname mismatch.
- pip externally-managed-environment error -> Avoided host pip, used container pip.
- requirements.txt not found -> Fixed volume mount and working directory.

Fixes applied:

- Checked container logs.
- Matched service names correctly.
- Restarted affected containers.

10) Verified all services.

Checked running containers:

```bash
docker ps
```

Verified in browser:

Service | Status | URL
Nginx | Up | http://localhost:8080
Flask App | Up | via Nginx
Redis | Up | Internal
Jenkins | Up | http://localhost:8081

11) Unlocked Jenkins.

- Opened Jenkins at http://localhost:8081.
- Retrieved initial admin password from the container.
- Installed suggested plugins.
- Created admin user.
- Completed Jenkins setup.

## Final Outcome

- All services are running successfully.
- Full infrastructure is automated.
- Stack starts with a single command.
- Demonstrates DevOps concepts: containerization, reverse proxy, service networking, automation, and debugging.

## One-Line Project Summary (Interview)

"I built a complete local DevOps environment using Docker Compose with Nginx, Flask, Redis, and Jenkins, automated the setup using a shell script, and debugged real container and networking issues."
