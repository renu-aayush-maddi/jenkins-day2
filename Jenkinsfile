
pipeline {
    agent any

    stages {
        stage('Init') {
            steps {
                sh 'terraform init'
            }
        }

        stage('Plan') {
            steps {
                sh 'terraform plan'
            }
        }

        stage('Credential Test') {
            environment {
                DEMO_SECRET = credentials('test')
            }
                steps {
                    sh 'echo "Credential accessed successfully"'
                }
        }

        stage('Approval') {
            when {
                branch 'main'
            }
            steps {
                input message: 'Approve s3 bucket '
                }
        }

        stage('Apply') {
            when {
                branch 'main'
            }
            steps {
                sh 'terraform apply -auto-approve'
            }
        }
    }
}
