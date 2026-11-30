pipeline {
    agent any

    parameters {
        choice(name: 'action', choices: ['apply', 'destroy'], description: 'Terraform action to run')
    }

    environment {
        TF = 'C:\\terraform\\terraform.exe'
    }

    stages {
        stage('Checkout') {
            steps {
                // Replace with the URL of YOUR repository containing these files
                git branch: 'main', url: 'https://github.com/<your-username>/<your-repo>'
            }
        }

        stage('Check Terraform') {
            steps {
                bat 'whoami'
                bat '"%TF%" -version'
            }
        }

        stage('Terraform Format') {
            steps { bat '"%TF%" fmt -recursive' }
        }

        stage('Terraform Init') {
            steps { bat '"%TF%" init' }
        }

        stage('Terraform Validate') {
            steps { bat '"%TF%" validate' }
        }

        stage('Terraform Plan') {
            steps {
                script {
                    def flag = (params.action == 'destroy') ? '-destroy ' : ''
                    bat "\"%TF%\" plan ${flag}-out=tfplan"
                }
            }
        }

        stage('Approval') {
            steps {
                input message: "Review the plan above. Proceed with terraform ${params.action}?", ok: 'Confirm'
            }
        }

        stage('Terraform Apply') {
            steps { bat '"%TF%" apply tfplan' }
        }
    }

    post {
        success { echo 'Terraform workflow completed successfully.' }
        failure { echo 'Pipeline failed. Check the console output above for details.' }
    }
}
