pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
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
    }

    post {
        success {
            echo 'React application pipeline completed successfully!'
        }
        failure {
            echo 'Pipeline failed. Check the Jenkins console output.'
        }
    }
}
