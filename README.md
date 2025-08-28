# Vulnerable Sample App

It contains vulnerabilities in **Python code**, **Dockerfile**, and **Terraform**.  
Use it only for **testing security scanners** like:
- Amazon Inspector
- Trivy
- Checkov
- SonarQube
- Bandit

## Vulnerabilities
- Hardcoded secrets
- SQL injection
- Outdated dependencies
- Running container as root
- Public S3 bucket
- Open Security Groups

## Usage
```bash
# Run the Python app
docker build -t vuln-app .
docker run -p 5000:5000 vuln-app
