#!/bin/bash
yum update -y
yum install docker -y

sudo service docker start
sudo systemctl enable docker
docker --version

mkdir sqldata

docker pull arifvalidation/myapp-hello:0.0.1
docker pull mysql:latest

docker run --name app-database -p 3306:3306  \
-e MYSQL_ROOT_PASSWORD='rootlogin@123' \
-e MYSQL_DATABASE='geeklogin' \
-v sqldata:/var/lib/mysql \
-d mysql:latest

docker run --name myapp-container \
--network=host \
arifvalidation/myapp-hello:0.0.1






#yum install -y httpd
#yum install git -y
#systemctl start httpd
#systemctl enable httpd
#echo "<h1>Hello World from (private IP address) $(hostname -f)</h1>" > /var/www/html/index.html