pipeline {
  agent any
  triggers {
    GenericTrigger(
     genericVariables: [
      [key: 'ref', value: '$.ref']
     ],
     causeString: 'Triggered on $ref',
     token: 'BICENGDOC2023',
     printContributedVariables: true,
     printPostContent: true,
     silentResponse: false,
     regexpFilterText: '$ref',
     regexpFilterExpression: 'refs/heads/' + BRANCH_NAME
    )
  }

  options {
    buildDiscarder logRotator(
      daysToKeepStr: '7',
      numToKeepStr: '3'
      )
    }

  stages {

    stage('Redmine') {
      steps {
                sh """
                # (cd /var/www/html/web/BICDOC; git fetch)
                """        
            }
    }

    stage('Master') {
      when  {
                branch 'master'
            }

      steps {
                sh """
                make back_deploy -f Makefile_jenkins
                """
            }

      post  {
            failure {
              // 附件中携带构建LOG
              emailext attachLog: true,
              // 邮件内容
              // body: '构建失败日志请参考附件',
              body: '${FILE, path="email.html"}',
              // 邮件接收人,culprits包含了近期提交人员和触发人员
              recipientProviders: [culprits()],
              subject: 'Jenkins构建通知 - $PROJECT_NAME - Build # $BUILD_NUMBER - $BUILD_STATUS!',
              to: 'qi0523@163.com; cc:chentong_biology@163.com'
			  qyWechatNotification failNotify: true, webhookUrl: 'https://qyapi.weixin.qq.com/cgi-bin/webhook/send?key=d5a55eed-d1e0-434b-afc8-1da74eec9b50', moreInfo:'Jenkins'
				}
				success {
					qyWechatNotification failNotify: true, webhookUrl: 'https://qyapi.weixin.qq.com/cgi-bin/webhook/send?key=d5a55eed-d1e0-434b-afc8-1da74eec9b50', moreInfo:'Jenkins'
          }
      }
    }

    stage('Front') {
      when  {
                branch 'front'
            }

      steps {
                sh """
                make install
                """

                sh """
                make build2
                """

                sh """
                make front_deploy
                """
            }

      post  {
            failure {
              emailext attachLog: true,
              // 邮件内容
              //body: '构建失败日志请参考附件',
              body: '${FILE, path="email.html"}',
              // 邮件接收人,culprits包含了近期提交人员和触发人员
              recipientProviders: [culprits()],
              subject: 'Jenkins构建通知 - $PROJECT_NAME - Build # $BUILD_NUMBER - $BUILD_STATUS!',
              to: 'qi0523@163.com; cc:chentong_biology@163.com'
			  qyWechatNotification failNotify: true, webhookUrl: 'https://qyapi.weixin.qq.com/cgi-bin/webhook/send?key=d5a55eed-d1e0-434b-afc8-1da74eec9b50', moreInfo:'Jenkins'
				}
				success {
					qyWechatNotification failNotify: true, webhookUrl: 'https://qyapi.weixin.qq.com/cgi-bin/webhook/send?key=d5a55eed-d1e0-434b-afc8-1da74eec9b50', moreInfo:'Jenkins'
				}
      }
    }
  }
}
