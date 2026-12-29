# SmartCampus - SOA & Microservices practical exam

Ticket Service (Flask) with PostgreSQL, run with Docker Compose and on Kubernetes (kind) behind an NGINX gateway.

| File | Question |
|---|---|
| `Dockerfile` | Q1, Q2 |
| `compose.yaml`, `.env.example` | Q3, Q4 |
| `k8s/deployment.yaml` | Q5, Q7, Q8 |
| `k8s/service.yaml` | Q6 |
| `k8s/gateway-config.yaml` | Q9 |
| `report/` | Report and command evidence |

## Run with Compose

1. Copy `.env.example` to `.env` and set the lab password.
2. `docker build -t ticket-service:1.0.0 .`
3. `docker compose up -d --wait`
4. `curl http://localhost:8000/health`
