#!/bin/bash
set -euo pipefail

# Install Java 21
sudo apt-get update -y
sudo apt-get install -y openjdk-21-jdk fontconfig curl wget

# Verify Java
java -version

# Add Jenkins LTS repository
sudo install -d -m 0755 /etc/apt/keyrings

curl -fsSL \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key \
  | sudo tee /etc/apt/keyrings/jenkins-keyring.asc > /dev/null

echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
  | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

# Allow upgrades if Jenkins was previously held
sudo apt-mark unhold jenkins 2>/dev/null || true

# Install latest Jenkins LTS
sudo apt-get update -y
sudo apt-get install -y jenkins

# Enable and start Jenkins
sudo systemctl daemon-reload
sudo systemctl enable jenkins
sudo systemctl restart jenkins

# Verify
sudo systemctl status jenkins --no-pager

echo "=================================="
echo "Jenkins installation completed"
echo "=================================="

echo "Java version:"
java -version

echo "Access Jenkins at http://localhost:8080 after opening the SSH tunnel."

echo "Initial admin password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
