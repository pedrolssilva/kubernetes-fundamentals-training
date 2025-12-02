#! /bin/bash
echo "Creating images..."

docker build -t pedrolssilva/project-backend:1.0 ./backend/.
docker build -t pedrolssilva/project-database:1.0 ./database/.

echo "Pushing images to Docker Hub..."

docker push pedrolssilva/project-backend:1.0
docker push pedrolssilva/project-database:1.0

echo "Images created and pushed successfully."

echo "Creating services..."
kubectl apply -f ./services.yml

echo "Deploying to Kubernetes cluster..."
kubectl apply -f ./deployment.yml

echo "Deployment and services created successfully."