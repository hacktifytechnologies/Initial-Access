#!/bin/bash
# T1078.001 Setup Script (Linux)
# Scenario: A mock Tomcat administration panel that grants access if the default credentials are provided via Basic Auth.
mkdir -p /opt/tomcat_mock
cat << 'EOF' > /opt/tomcat_mock/server.py
import http.server
import socketserver
import base64

class DefaultAuthHandler(http.server.SimpleHTTPRequestHandler):
    def do_GET(self):
        auth_header = self.headers.get('Authorization')
        # Check for HTTP Basic Auth: tomcat:tomcat (Base64: dG9tY2F0OnRvbWNhdA==)
        if auth_header == 'Basic dG9tY2F0OnRvbWNhdA==':
            self.send_response(200)
            self.end_headers()
            self.wfile.write(b"Tomcat Manager Access Granted. flag{default_tomcat_creds_1078}")
        else:
            self.send_response(401)
            self.send_header('WWW-Authenticate', 'Basic realm="Tomcat Manager Application"')
            self.end_headers()
            self.wfile.write(b"401 Unauthorized")

PORT = 8080
with socketserver.TCPServer(("0.0.0.0", PORT), DefaultAuthHandler) as httpd:
    httpd.serve_forever()
EOF

# Run the mock service in the background
nohup python3 /opt/tomcat_mock/server.py > /dev/null 2>&1 &
echo "T1078.001 Setup Complete."