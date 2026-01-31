#!/bin/bash



sudo apt-get update -y



sudo apt-get install apache2 -y



sudo systemctl start apache2



sudo systemctl enable apache2







HOSTNAME=$(hostname)







cat <<EOF | sudo tee /var/www/html/index.html



<html>



<head>



  <title>Terraform Web Server</title>



</head>



<body style="font-family: Arial; text-align:center;">



  <h1>✅ Web Server Deployed using Terraform</h1>



  <h2>Apache is running successfully!</h2>



  <p><b>Server Hostname:</b> $HOSTNAME</p>



</body>



</html>



EOF




