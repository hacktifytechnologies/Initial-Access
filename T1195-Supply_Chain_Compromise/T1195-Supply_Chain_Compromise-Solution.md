# Solution Walkthrough: T1195 (Supply Chain Compromise)

### Step 1: Reconnaissance
Supply chain attacks often involve compromising a company's Continuous Integration/Continuous Deployment (CI/CD) pipeline. By backdooring the build process, the attacker ensures the malware is signed and distributed by the target themselves.
Examine the CI/CD pipeline script:
`cat /opt/repo/corporate_app/Jenkinsfile`

### Step 2: Pipeline Analysis
Review the `stages` defined in the Jenkinsfile. The `Build` and `Deploy` stages appear normal. However, look closely at the `Test` stage.

### Step 3: Vulnerability Identification
Injected directly after the legitimate `make test` command is an unauthorized `sh` step. This malicious line silently downloads and executes an implant from an external IP (`10.99.99.100`) right before the application is deployed. The flag is embedded in this malicious bash execution string.