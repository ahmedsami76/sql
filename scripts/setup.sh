#!/bin/bash

# Start a MySQL container
docker run -d \
  --name mysql \
  -e MYSQL_ROOT_PASSWORD=1234 \
  -p 3306:3306 \
  mysql:8

echo "Waiting for MySQL to start..."
sleep 20

echo "Connect using:"
echo "docker exec -it mysql mysql -u root -p"
echo ""
echo "Password: 1234"