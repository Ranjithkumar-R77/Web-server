# Web Server using Docker

## 1. Project overview
This project deploys a static website using Nginx inside a Docker container. It demonstrates image creation, container lifecycle commands, port mapping, health checks, logs, troubleshooting, and Docker Compose.

## 2. Requirements
- Windows 10/11, Linux, or macOS
- Docker Desktop (Windows/macOS) or Docker Engine (Linux)
- Docker Compose plugin (included with current Docker Desktop)

Verify installation:
```bash
docker --version
docker compose version
```

## 3. Run the project (recommended: Docker Compose)
Open a terminal in this project folder and run:
```bash
docker compose up -d --build
```
Open this URL in your browser:
`http://localhost:8080`

Check status:
```bash
docker compose ps
```
The service should show as running and, after its first health check, healthy.

## 4. Run with Docker commands (without Compose)
Build the image:
```bash
docker build -t web-server-docker:1.0 .
```
Run the container:
```bash
docker run -d --name docker-web-server -p 8080:80 --restart unless-stopped web-server-docker:1.0
```
Open `http://localhost:8080`.

## 5. Container lifecycle and management
```bash
docker ps                         # Running containers
docker ps -a                      # All containers
docker stop docker-web-server     # Stop
docker start docker-web-server    # Start again
docker restart docker-web-server # Restart
docker logs docker-web-server     # View logs
docker logs -f docker-web-server  # Follow live logs
docker inspect docker-web-server  # Detailed configuration/health
docker stats docker-web-server    # Live resource usage
docker rm -f docker-web-server    # Remove container
```

When using Docker Compose:
```bash
docker compose logs -f
docker compose restart
docker compose stop
docker compose start
docker compose down
```
`docker compose down` removes the project container and network, but keeps the built image unless you add `--rmi`.

## 6. Health monitoring
The Dockerfile defines a health check that requests the local Nginx page. Check health with:
```bash
docker inspect --format='{{.State.Health.Status}}' docker-web-server
```
With Compose:
```bash
docker compose ps
```
Possible states include `starting`, `healthy`, and `unhealthy`.

## 7. Troubleshooting
**Port 8080 is already in use**
- Change the left side of the port mapping in `docker-compose.yml`, for example `"8081:80"`.
- Run `docker compose up -d --build` again.
- Open `http://localhost:8081`.

**Docker daemon is not running**
- Start Docker Desktop on Windows/macOS, or start the Docker service on Linux.
- Retry `docker info`.

**Container exits or is unhealthy**
```bash
docker compose ps
docker compose logs web
docker inspect docker-web-server
```
Check the error shown in the logs. Rebuild after changing files:
```bash
docker compose down
docker compose up -d --build
```

**Browser cannot open the page**
- Confirm the container is running: `docker ps`.
- Confirm port mapping shows host port `8080` mapped to container port `80`.
- Try `http://127.0.0.1:8080`.

## 8. Best practices demonstrated
- Use a small official Alpine-based image.
- Keep the container process in the foreground.
- Add a health check.
- Use a restart policy.
- Expose only the required host port.
- Keep build context clean with `.dockerignore`.
- Prefer Compose for repeatable local deployment.
- For production, pin image versions/digests, use HTTPS through a reverse proxy, scan images, avoid running as root where practical, and maintain a patch/update process.

## 9. Stop and clean up
```bash
docker compose down
```
To also remove the locally built image:
```bash
docker compose down --rmi local
```

## 10. Expected result
A browser page titled **Dockerized Web Server** appears at `http://localhost:8080` and displays **Deployment successful!** This confirms that the Nginx web server is serving the site from the Docker container.

## 11. Learning outcomes
After completing this task, you should be able to:
1. Explain images and containers.
2. Build an image from a Dockerfile.
3. Publish a container port.
4. Start, stop, restart, inspect, and remove containers.
5. Read logs and check container health.
6. Deploy and manage a service with Docker Compose.
