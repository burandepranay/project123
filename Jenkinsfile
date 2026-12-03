pipeline {
    agent {
        docker {
            image 'node:26-alpine'
            args '-u 0:0 -v /var/run/docker.sock:/var/run/docker.sock'
        }
    }

    environment {
        DOCKER_IMAGE = "YOUR_DOCKERHUB_USERNAME/project123:${BUILD_NUMBER}"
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

        stage('Push Docker image') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKERHUB_USERNAME',
                    passwordVariable: 'DOCKERHUB_TOKEN'
                )]) {
                    sh '''
                        set +x
                        printf '%s' "$DOCKERHUB_TOKEN" | docker login --username "$DOCKERHUB_USERNAME" --password-stdin
                        docker push "$DOCKER_IMAGE"
                        docker logout
                    '''
                }
            }
        }
    }

    post {
        always {
            sh 'chown -R 1000:1000 "$WORKSPACE"'
        }
    }
}
