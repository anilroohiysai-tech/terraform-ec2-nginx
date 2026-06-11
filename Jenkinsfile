pipeline {

    agent any

    parameters {
        choice(
            name: 'ENV',
            choices: ['dev','prod'],
            description: 'Environment'
        )
    }

    environment {
	    AWS_ACCESS_KEY_ID     = credentials('aws-access-key')
		AWS_SECRET_ACCESS_KEY = credentials('aws-secret-key')
        AWS_DEFAULT_REGION = 'ap-south-1'
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Terraform Init') {
            steps {
                dir("environments/${params.ENV}") {
                    sh 'terraform init'
                }
            }
        }

        stage('Terraform Format') {
            steps {
                sh 'terraform fmt -recursive -check'
            }
        }

        stage('Terraform Validate') {
            steps {
                dir("environments/${params.ENV}") {
                    sh 'terraform validate'
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir("environments/${params.ENV}") {
                    sh 'terraform plan -out=tfplan'
                }
            }
        }

        stage('Approval') {
            when {
                expression { params.ENV == 'prod' }
            }
            steps {
                input 'Deploy to Production?'
            }
        }

        stage('Terraform Apply') {
            steps {
                dir("environments/${params.ENV}") {
                    sh 'terraform apply -auto-approve tfplan'
                }
            }
        }

        stage('Terraform Output') {
            steps {
                dir("environments/${params.ENV}") {
                    sh 'terraform output'
                }
            }
        }
    }

    post {
        success {
            echo 'Deployment Successful'
        }

        failure {
            echo 'Deployment Failed'
        }
    }
}
