# Terraform Lambda Deployment Boilerplate

## Overview
This project provides a boilerplate for deploying a Python Lambda function using Terraform.

## Dependencies
- Python 3.13 or higher
- uv (Python package manager)
- terraform
- make

## Instructions

1. Ensure you have `make` and the required dependencies installed.

2. Set up local virtualenv and install application dependencies:

```bash
make venv
source venv/bin/activate
make pre-build
```

3. Build, package and deploy:

```bash
make build package deploy
```

4. To destroy the Terraform plan:

```bash
make undeploy
```
