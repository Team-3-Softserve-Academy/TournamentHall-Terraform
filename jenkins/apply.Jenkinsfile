pipeline {
    agent any

    options {
        disableConcurrentBuilds()
    }

    parameters {
        choice(name: 'ENVIRONMENT', choices: ['dev'], description: 'Environment to apply')
        choice(name: 'STACK', choices: ['terraform/env_setup'], description: 'Terraform folder to apply')
        booleanParam(name: 'TEST', defaultValue: true, description: 'run plan only for testing')
    }

    environment {
        VAR_FILE = "workspace_vars/${params.ENVIRONMENT}.tfvars"
    }

    stages {
        stage('Plan') {
            steps {
                dir(params.STACK) {
                    sh 'terraform init -input=false -var-file="$VAR_FILE"'
                    sh 'terraform workspace select -or-create "$ENVIRONMENT"'
                    sh 'terraform plan -input=false -var-file="$VAR_FILE" -out=tfplan'
                }
            }
        }

        stage('Apply') {
            when { expression { !params.TEST } }
            steps {
                dir(params.STACK) {
                    sh 'terraform apply -input=false tfplan'
                }
            }
        }
    }
}
