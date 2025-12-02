pipeline {
    agent any

    tools {
        // MUST MATCH the Maven name in Jenkins (you already use Maven-3)
        maven 'Maven-3'
    }

    environment {
        // Tomcat webapps directory
        TOMCAT_WEBAPPS = 'C:\\Program Files\\Apache Software Foundation\\Tomcat 9.0\\webapps'
        // Your app / WAR name
        APP_NAME = 'student-attendance'
    }

    stages {
        stage('Checkout') {
            steps {
                // ⬇️ Replace with your real student-attendance repo URL
                git branch: 'main', url: 'https://github.com/<your-username>/student-attendance.git'
            }
        }

        stage('Build with Maven') {
            steps {
                // Build WAR file
                bat 'mvn -f pom.xml clean package'
            }
        }

        stage('Deploy to Tomcat') {
            steps {
                // Copy WAR into Tomcat webapps
                bat 'copy target\\student-attendance.war "%TOMCAT_WEBAPPS%\\student-attendance.war" /Y'
            }
        }
    }
}
