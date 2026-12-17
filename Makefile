component = shipping

.PHONY: build run docker-build db-init clean

build:
	mvn clean package -DskipTests

run:
	DB_HOST=localhost mvn spring-boot:run

docker-build:
	docker build -t 241227969816.dkr.ecr.us-east-1.amazonaws.com/$(component) .
	docker push 241227969816.dkr.ecr.us-east-1.amazonaws.com/$(component):latest

db-init:
	mysql -h $${MYSQL_HOST:-localhost} -u root -pRoboShop@1 < db/app-user.sql
	mysql -h $${MYSQL_HOST:-localhost} -u root -pRoboShop@1 < db/schema.sql

clean:
	mvn clean

helm-install:
	helm repo add roboshop s3://rdbh3-helm/ --force-update
	helm repo update
	helm upgrade -i $(component) roboshop/roboshop -f helm/$(env).yaml