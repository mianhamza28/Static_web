pipeline {
  agent any
  stages {
    stage('Build') {
      steps {
        sh 'docker build -t static-web:latest .'
      }
    }
    stage('Deploy') {
      steps {
        sh '''
          docker rm -f static-web || true
          docker run -d --name static-web -p 8082:80 static-web:latest
        '''
      }
    }
  }
}
