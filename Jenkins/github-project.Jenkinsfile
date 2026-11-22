pipeline {
    agent {
        label "navneet"
    }

    stages {

        stage("code") {
            steps {
                echo "This is cloning the code"

                git url: "https://github.com/LondheShubham153/django-notes-app",
                    branch: "main"

                echo "Code cloned successfully"
            }
        }

        stage("build") {
            steps {
                echo "Building Docker images"

                sh "docker build -t django_app:latest ."
            }
        }

        stage("test") {
            steps {
                echo "This is testing the code"
            }
        }

        stage("push") {
            steps {
                echo "Pushing images to Docker Hub"

                withCredentials([
                    usernamePassword(
                        credentialsId: "DockerHubCredentials",
                        usernameVariable: "DOCKER_USERNAME",
                        passwordVariable: "DOCKER_PASSWORD"
                    )
                ]) {

                    sh '''
                        docker login -u ${env.DOCKER_USERNAME} -p ${env.DOCKER_PASSWORD}

                        docker tag django_app:latest cuoda/django_app:latest
                        docker tag mysql:latest cuoda/mysql:latest
                        docker tag nginx:latest cuoda/nginx:latest

                        docker push cuoda/django_app:latest
                        docker push cuoda/mysql:latest
                        docker push cuoda/nginx:latest

                        docker logout
                    '''
                }
            }
        }

        stage("deploy") {
            steps {
                echo "Deploying the application"

                sh "docker compose up -d"
            }
        }
    }
}
