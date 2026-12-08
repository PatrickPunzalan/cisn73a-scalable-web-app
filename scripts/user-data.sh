#!/bin/bash
dnf update -y
dnf install -y httpd php
systemctl start httpd
systemctl enable httpd

cat << 'PHP' > /var/www/html/index.php
<?php
$token = shell_exec('curl -s -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600"');
$instance_id = trim(shell_exec("curl -s -H \"X-aws-ec2-metadata-token: $token\" http://169.254.169.254/latest/meta-data/instance-id"));
$az = trim(shell_exec("curl -s -H \"X-aws-ec2-metadata-token: $token\" http://169.254.169.254/latest/meta-data/placement/availability-zone"));
?>
<!DOCTYPE html>
<html>
<head><title>CISN 73A Scalable Web App - Part A</title></head>
<body style="font-family: Arial, sans-serif; margin: 40px;">
  <h1>CISN 73A Scalable Web App (Part A: EC2 + ALB + ASG)</h1>
  <p><strong>Version:</strong> 1.0</p>
  <p><strong>Instance ID:</strong> <?php echo htmlspecialchars($instance_id); ?></p>
  <p><strong>Availability Zone:</strong> <?php echo htmlspecialchars($az); ?></p>
</body>
</html>
PHP