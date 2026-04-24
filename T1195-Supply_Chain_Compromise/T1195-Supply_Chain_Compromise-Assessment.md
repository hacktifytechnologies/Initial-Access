1. Which specific component of the software development lifecycle was targeted to facilitate this supply chain compromise? (MCQ)
A) The frontend web server
B) The CI/CD Pipeline (Jenkins)
C) The employee VPN
D) The underlying operating system kernel
**Answer:** B

2. During which exact stage of the Jenkins pipeline was the malicious backdoor injected? (MCQ)
A) Build
B) Deploy
C) Test
D) Cleanup
**Answer:** C

3. Which Linux command-line tool was utilized by the injected step to fetch the external malicious script? (MCQ)
A) wget
B) netcat
C) curl
D) ftp
**Answer:** C

4. What is the specific IP address hosting the malicious `implant.sh` script? (Fill in the blank)
**Answer:** 10.99.99.100

5. Please submit the exact flag found inside the malicious shell execution step: _______________ (Fill in the blank)
**Answer:** flag{cicd_pipeline_backdoor_1195}