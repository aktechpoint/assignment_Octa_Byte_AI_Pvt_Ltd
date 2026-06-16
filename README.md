# Octa Byte AI Project

This repository contains the full-stack application and infrastructure code for the Octa Byte AI product service.

## What’s included

- `Productservice/`: Spring Boot backend service with a Maven build, REST APIs, and application configuration.
- `angular/`: Angular frontend application for managing products and viewing service data.
- `terraform-kubernetes/`: Terraform code for provisioning AWS infrastructure, EKS cluster resources, Helm releases, and related AWS services.
- `argocd/`: Argo CD deployment manifests for GitOps-based application delivery.
- `jenkins/`: CI/CD pipeline definitions for build and deployment automation.

## Purpose

The project is built to demonstrate a cloud-native product service deployment using AWS, Kubernetes, and modern DevOps tooling. It includes backend, frontend, infrastructure, and deployment configurations all in one place.

## Notes

- The root `README.md` is the only top-level project description file.
- Infrastructure changes are managed in `terraform-kubernetes/` and should be reviewed before applying.
- The Angular app is in `angular/` and the backend service is in `Productservice/`.
