In this DevOps task, you need to build and deploy a full-stack CRUD application using the MEAN stack (MongoDB, Express, Angular 15, and Node.js). The backend will be developed with Node.js and Express to provide REST APIs, connecting to a MongoDB database. The frontend will be an Angular application utilizing HTTPClient for communication.  

The application will manage a collection of tutorials, where each tutorial includes an ID, title, description, and published status. Users will be able to create, retrieve, update, and delete tutorials. Additionally, a search box will allow users to find tutorials by title.

## Project setup

### Node.js Server

cd backend

npm install

You can update the MongoDB credentials by modifying the `db.config.js` file located in `app/config/`.

Run `node server.js`

### Angular Client

cd frontend

npm install

Run `ng serve --port 8081`

You can modify the `src/app/services/tutorial.service.ts` file to adjust how the frontend interacts with the backend.

Navigate to `http://localhost:8081/`

## Docker, Deployment and CI/CD (added files)

This repository now includes containerization, Docker Compose and a CI/CD workflow designed for easy deployment to an Ubuntu VM.

- Dockerfiles:
	- `backend/Dockerfile` - builds the Node.js backend image.
	- `frontend/Dockerfile` - multi-stage build that compiles the Angular app and serves with Nginx.

- Compose files:
	- `docker-compose.yml` - local compose (builds images from source). Exposes port 80 via the `nginx` service.
	- `docker-compose.prod.yml.template` - template for production; replace `YOUR_DOCKERHUB_USER` with your Docker Hub username.

- Nginx reverse proxy:
	- `nginx/default.conf` - reverse-proxies `/api` to backend and `/` to frontend.

- CI/CD:
	- `.github/workflows/ci-cd.yml` - GitHub Actions workflow that builds and pushes images to Docker Hub and SSHes to a remote VM to deploy.

### How to use (summary)

1. Create a GitHub repository and push this project.
2. On Docker Hub, create a repository (or use your account). Note your Docker Hub username.
3. On GitHub, add the following repository secrets:
	 - `DOCKERHUB_USERNAME` - your Docker Hub username
	 - `DOCKERHUB_TOKEN` - a Docker Hub access token or password
	 - `SSH_HOST` - public IP or hostname of your Ubuntu VM
	 - `SSH_USER` - SSH username (e.g., `ubuntu`)
	 - `SSH_PRIVATE_KEY` - private key for the SSH user (PEM/OPENSSH format)
	 - `SSH_PORT` - (optional) SSH port, default `22`

4. Prepare the Ubuntu VM (one-time):
	 - Install Docker and Docker Compose plugin (use Docker's official install script or distro packages).
	 - Make sure your SSH user can run `docker` (either use `sudo docker` or add user to `docker` group).

5. Push commits to `main` branch. The GitHub Action will:
	 - Build and push `YOUR_USER/crud-dd-backend` and `YOUR_USER/crud-dd-frontend` images (tags: `latest` and commit SHA).
	 - SSH into the VM, create a production `docker-compose.prod.yml` and nginx config, then `docker compose pull` and `docker compose up -d`.

6. Access the app at `http://<VM_IP>/` (port 80).

### Notes and placeholders

- The CI workflow uses `appleboy/ssh-action` to run remote commands; secrets must be provided on GitHub for it to work.
- The production compose file generated on the VM contains tags built using the commit SHA. You can change tags or use `latest` by editing the generated file on the server.
- Keep the cloud VM available (do not delete) so you can demonstrate the pipeline live.

### Helpful local commands

Run locally (build and start):
```powershell
cd <repo-root>
docker compose up --build
```

Deploy from the VM (if you've placed the `docker-compose.prod.yml` there):
```powershell
ssh user@your-vm-ip 'bash -s' < deploy/deploy.sh
```

If you want me to: I can (1) finish wiring the GitHub repository (pushing the code), or (2) generate exact commands for creating an Ubuntu VM on AWS/Azure and show how to set secrets. Tell me which you'd like next.
