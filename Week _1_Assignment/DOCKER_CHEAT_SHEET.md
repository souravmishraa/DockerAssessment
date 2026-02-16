# Docker Cheat Sheet (My Notes)

## Basic Docker Commands

# Images
docker build -t myimage .
docker images
docker pull nginx
docker rmi image_id

# Containers
docker run -d --name mycontainer image_name
docker ps
docker ps -a
docker stop container_id
docker start container_id
docker rm container_id
docker logs container_id
docker exec -it container_id /bin/sh

# Volumes
docker volume create myvolume
docker volume ls

# Networks
docker network create mynetwork
docker network ls


## Week 1 Assignment – Containers Used

# Nginx (Port 8080)
docker run -d --name nginx-container -p 8080:80 -v ./html:/usr/share/nginx/html nginx

# PostgreSQL (Port 5432)
docker run -d --name postgres-container -p 5432:5432 -e POSTGRES_USER=admin -e POSTGRES_PASSWORD=admin123 postgres

# Redis (Port 6379)
docker run -d --name redis-container -p 6379:6379 redis

# Node.js App (Port 3000)
docker run -d --name node-container -p 3000:3000 node

# Portainer (Port 9000)
docker run -d --name portainer -p 9000:9000 -v /var/run/docker.sock:/var/run/docker.sock portainer/portainer-ce


## Clean Up

docker stop nginx-container postgres-container redis-container node-container portainer
docker rm nginx-container postgres-container redis-container node-container portainer
