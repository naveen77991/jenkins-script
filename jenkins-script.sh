#!/bin/bash

# Step 1 — Update system
sudo dnf update -y

# Step 2 — Install Java 21 (Amazon Corretto) FIRST
sudo dnf install java-21-amazon-corretto -y

# Step 3 — Verify Java version (must show 21)
java -version

# Step 4 — Add Jenkins repo
sudo wget -O /etc/yum.repos.d/jenkins.repo \
    https://pkg.jenkins.io/redhat-stable/jenkins.repo

# Step 5 — Import Jenkins GPG key
sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key

# Step 6 — Install Jenkins LTS
sudo dnf install jenkins -y

# Step 7 — Start & enable Jenkins
sudo systemctl daemon-reload
sudo systemctl enable jenkins
sudo systemctl start jenkins

# Step 8 — Check status
sudo systemctl status jenkins

# Step 9 — Get initial admin password
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
