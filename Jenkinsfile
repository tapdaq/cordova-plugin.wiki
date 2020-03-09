pipeline {
    agent {
        label 'java'
    }

    stages {
        stage ('Start') {
            steps {
                slackSend (color: '#E3E4E6', message: "${env.JOB_NAME} test build #${env.BUILD_NUMBER} (<${env.BUILD_URL}|open>)".replaceAll("%2F", "/"))
            }
        }

        stage('DeployStaging') {
            when {
                expression {
                    env.BRANCH_NAME == "develop"
                }
            }
            steps {
                echo "Pulling wiki_updater from ECR..."
                script { currentBuild.description = "Pulling Staging Wiki Updater" }
                ansiColor('xterm') {
                    sh 'make ENV=staging build_wiki'
                    sh 'make ENV=staging run'
                }
                slackSend (color: '#41AA58', message: "${env.JOB_NAME} Wiki updater deployed (<${env.BUILD_URL}|open>)".replaceAll("%2F", "/"))
            }
        }
        stage('DeployProduction') {
            when {
                expression {
                    env.BRANCH_NAME == "master"
                }
            }
            steps {
                echo "Pulling wiki_updater from ECR..."
                script { currentBuild.description = "Pulling Staging Wiki Updater" }
                ansiColor('xterm') {
                    sh 'make ENV=production build_wiki'
                    sh 'make ENV=production run'
                }
                slackSend (color: '#41AA58', message: "${env.JOB_NAME} Wiki updater deployed (<${env.BUILD_URL}|open>)".replaceAll("%2F", "/"))
            }
        }
    }
}