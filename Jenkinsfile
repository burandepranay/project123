pipeline {
    agent {
        docker {
            image 'node:26-alpine'
            args '-u 0:0 -v /var/run/docker.sock:/var/run/docker.sock'
        }
    }

    environment {
        DOCKER_IMAGE = "project123:${BUILD_NUMBER}"
    }

    stages {
        stage('Install dependencies') {
            steps {
                sh 'apk add --no-cache docker-cli'
                sh 'npm ci'
            }
        }

        stage('Test') {
            steps {
                sh 'npm test -- --watch=false'
            }
        }

        stage('Build Docker image') {
            steps {
                sh 'docker build -f dockerfile -t "$DOCKER_IMAGE" .'
            }
        }

        post {
            always {
                sh 'chown -R 1000:1000 "$WORKSPACE"'
            }
        }
    }
}
