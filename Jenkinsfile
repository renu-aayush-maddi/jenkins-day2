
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
        stage('Approval') {
            when {
                branch 'master'
            }
            input {
                message 'Approve S3 bucket creation?'
                ok 'Approve'
            }
            steps {
                echo 'Approved'
            }
        }
        stage('Apply') {
            when {
                branch 'master'
            }
            steps {
                sh 'terraform apply -auto-approve'
            }
        }
    }
}
