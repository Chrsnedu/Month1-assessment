#!/bin/bash
#  Update and install Apache
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd

# Create dbuser with password for bastion access
# Create user
useradd -m -s /bin/bash webuser

# Set password
echo "webuser:${web_user_pass}" | chpasswd

# Ensure SSH allows password authentication
sed -i 's/^#PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config
sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Restart SSH service
systemctl restart sshd

# Get the Token for IMDSv2
TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

# Get the Instance ID using the Token
INSTANCE_ID=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)


cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TechCorp Web Server</title>
    <style>
    body {
        font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
        /* Soft, professional off-white/blue tint */
        background-color: #f8fafc; 
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
        /* Slate gray for better readability */
        color: #1e293b; 
    }
    .card {
        background: #ffffff;
        padding: 2.5rem;
        border-radius: 16px;
        /* Softer, more modern shadow */
        box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.05), 0 10px 10px -5px rgba(0, 0, 0, 0.02);
        text-align: center;
        /* Elegant Indigo accent */
        border-top: 6px solid #6366f1; 
        max-width: 400px;
    }
    h1 {
        margin-top: 0;
        /* Darker slate for contrast */
        color: #0f172a;
        font-size: 1.6rem;
        font-weight: 700;
        letter-spacing: -0.025em;
    }
    p {
        font-size: 1rem;
        /* Muted cool gray */
        color: #64748b;
        margin-bottom: 1.5rem;
        line-height: 1.5;
    }
    .instance-badge {
        display: inline-block;
        /* Subtle indigo background */
        background: #eef2ff;
        padding: 0.5rem 1rem;
        border-radius: 8px;
        font-family: 'SFMono-Regular', Consolas, 'Liberation Mono', monospace;
        font-weight: 600;
        /* Deep indigo text */
        color: #4338ca;
        border: 1px solid #e0e7ff;
    }
</style>

</head>
<body>
    <div class="card">
        <h1>TechCorp Web Server</h1>
        <p>Month 1 Assessment Deployment successful. Your current instance is running.</p>
        <div class="instance-badge">ID: $INSTANCE_ID</div>
    </div>
</body>
</html>
EOF

#Ensure permissions are correct for Apache to read the file
chown apache:apache /var/www/html/index.html