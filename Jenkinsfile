
pipeline {
    agent any

    tools {
        nodejs 'NodeJS-24'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
                echo 'Source code checked out from GitHub'
            }
        }

        stage('Environment Check') {
            steps {
                bat 'node --version'
                bat 'npm --version'
            }
        }

        stage('Install Dependencies') {
            steps {
                bat 'npm ci'
            }
        }

        stage('Code Quality Check') {
            steps {
                bat 'npm run lint'
            }
        }

        stage('Build React Application') {
            steps {
                bat 'npm run build'
            }
        }

        stage('SonarQube Analysis') {
            steps {
                script {
                    def scannerHome = tool 'SonarScanner'
                    withSonarQubeEnv('SonarQube') {
                        bat "\"${scannerHome}\\bin\\sonar-scanner.bat\""
                    }
                }
            }
        }

        stage('Docker Build') {
            steps {
                bat 'docker build -t vijaybharathi/react-cicd-app:latest .'
            }
        }

        stage('Trivy Security Scan') {
            steps {
                bat 'C:\\Tools\\trivy\\trivy.exe image --severity HIGH,CRITICAL vijaybharathi/react-cicd-app:latest'
            }
        }

        stage('Docker Hub Push') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-credentials',
                    usernameVariable: 'DOCKERHUB_USER',
                    passwordVariable: 'DOCKERHUB_TOKEN'
                )]) {
                    bat '''
                        @echo off
                        echo %DOCKERHUB_TOKEN% | docker login -u %DOCKERHUB_USER% --password-stdin
                        if errorlevel 1 exit /b 1

                        docker push vijaybharathi/react-cicd-app:latest
                        if errorlevel 1 (
                            docker logout
                            exit /b 1
                        )

                        docker logout
                    '''
                }
            }
        }

        stage('Kubernetes Deployment') {
            steps {
                bat 'powershell.exe -NoProfile -ExecutionPolicy Bypass -File scripts\\deploy-k8s.ps1'
            }
        }
    }

    post {
        success {
            echo 'React build, SonarQube analysis, Docker build, Trivy scan, Docker Hub push and Kubernetes deployment completed successfully!'
        }
        failure {
            echo 'Pipeline failed. Check the Jenkins console output.'
        }
    }
}

      

