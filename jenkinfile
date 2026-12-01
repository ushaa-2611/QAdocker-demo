
pipeline {
    agent any

    environment {
        AWS_REGION = 'ap-south-1'
        ECR_REGISTRY = '738385002979.dkr.ecr.ap-south-1.amazonaws.com'
        ECR_REPO = 'myapp'
    }

    stages {

        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/ushaa-2611/QAdocker-demo.git'
            }
        }

        stage('Docker Build') {
            steps {
                sh '''
                    docker build -f dockerfile \
                    -t java-multistage-app:v${BUILD_NUMBER} .
                '''
            }
        }

        stage('AWS Identity') {
            steps {
                sh 'aws sts get-caller-identity'
            }
        }

        stage('ECR Login') {
            steps {
                sh '''
                    aws ecr get-login-password --region "$AWS_REGION" |
                    docker login --username AWS --password-stdin "$ECR_REGISTRY"
                '''
            }
        }

        stage('Tag Image') {
            steps {
                sh '''
                    docker tag java-multistage-app:v${BUILD_NUMBER} \
                    "$ECR_REGISTRY/$ECR_REPO:v${BUILD_NUMBER}"
                '''
            }
        }

        stage('Push to ECR') {
            steps {
                sh '''
                    docker push "$ECR_REGISTRY/$ECR_REPO:v${BUILD_NUMBER}"
                '''
            }
        }

        stage('Deploy to Kubernetes') {
            steps {
                sh '''
                    kubectl set image deployment/myapp \
                    myapp=$ECR_REGISTRY/$ECR_REPO:v${BUILD_NUMBER}

                    kubectl rollout status deployment/myapp
                '''
            }
        }
    }
}
