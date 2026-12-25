# Wisecow Kubernetes Deployment

A containerized Wisecow application deployed on Kubernetes using Docker, GitHub Actions, GitHub Container Registry (GHCR), and NGINX Ingress with TLS.

## Project Overview

Wisecow is a simple web application that displays random fortunes with ASCII cow art.

This project demonstrates containerization, Kubernetes orchestration, CI/CD automation, and secure HTTPS communication.

## Architecture

Developer → GitHub Repository → GitHub Actions → Docker Build → GHCR → Self-hosted Runner → Kubernetes Deployment → NGINX Ingress → HTTPS

## Technologies Used

- Docker
- Kubernetes
- Minikube
- GitHub Actions
- GitHub Container Registry (GHCR)
- NGINX Ingress Controller
- TLS/SSL
- Ubuntu / WSL2
- Bash

## Project Structure

```text
wisecow/
├── .github/
│   └── workflows/
│       └── ci-cd.yaml
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── ingress.yaml
├── certs/
│   ├── tls.crt
│   └── tls.key
├── Dockerfile
├── .dockerignore
├── .gitignore
├── wisecow.sh
└── README.md

Note: The certs directory is excluded from Git using .gitignore. The TLS private key must never be committed.

## Docker Setup

Build the Docker image:

    docker build -t wisecow:v1 .

Run the container:

    docker run -d -p 4499:4499 --name wisecow wisecow:v1

Access: http://localhost:4499

## Kubernetes Deployment

Start Minikube:

    minikube start --driver=docker

Apply the manifests:

    kubectl apply -f k8s/deployment.yaml
    kubectl apply -f k8s/service.yaml

Verify:

    kubectl get deployments
    kubectl get pods
    kubectl get services

The application runs with two replicas.

## CI/CD Pipeline

GitHub Actions automates these steps whenever changes are pushed to main:

1. Checks out source code.
2. Builds the Docker image.
3. Tags the image with latest and Git commit SHA.
4. Pushes the image to GitHub Container Registry.
5. Uses a self-hosted runner to access the local Kubernetes cluster.
6. Updates the Kubernetes Deployment.
7. Verifies rollout status.

Container image:

    ghcr.io/rasika0068/wisecow-kubernetes-deployment:latest

Workflow: .github/workflows/ci-cd.yaml

## HTTPS / TLS Configuration

NGINX Ingress Controller exposes the application securely.

Enable Ingress:

    minikube addons enable ingress

Create the Kubernetes TLS Secret:

    kubectl create secret tls wisecow-tls \
  --cert=certs/tls.crt \
  --key=certs/tls.key

Apply Ingress:

    kubectl apply -f k8s/ingress.yaml

For Windows local access, add this line to the Windows hosts file:

    127.0.0.1 wisecow.local

Start port forwarding:

    kubectl port-forward -n ingress-nginx service/ingress-nginx-controller 8443:443

Open:

    https://wisecow.local:8443

Note: A self-signed certificate is used for local testing. Browsers may display a security warning. A publicly trusted certificate requires a domain and suitable public deployment.

## Verification

    kubectl get deployments
    kubectl get pods
    kubectl get services
    kubectl get ingress

Check rollout:

    kubectl rollout status deployment/wisecow

Test HTTPS:

    curl -k https://wisecow.local:8443

## Author

Rasika Vasule

GitHub: https://github.com/rasika0068

Project Repository: https://github.com/rasika0068/Wisecow-Kubernetes-Deployment
```

