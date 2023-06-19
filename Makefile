IMAGE = "${CI_REGISTRY}:${CI_PROJECT_NAME}-${CI_PIPELINE_ID}"
NAME = code-tools
NAMESPACE = ps-docker-images

AWS_ECR_REGION = eu-west-1
AWS_ECR_ACCOUNT_ID_PUSH = 501698892924
REPOSITORY_NAME = ${NAMESPACE}/${NAME}
DOCKER_REGISTRY_PUSH = ${AWS_ECR_ACCOUNT_ID_PUSH}.dkr.ecr.${AWS_ECR_REGION}.amazonaws.com
DOCKER_REPO_PUSH = ${DOCKER_REGISTRY_PUSH}/${NAMESPACE}/${NAME}
ECR_PERMISSIONS_POLICY_FILE = policies/ecr-repository-policy.json
ECR_LIFECYCLE_POLICY_FILE = policies/ecr-lifecycle-policy.json

AWSCLIV2=$(shell aws --version | grep '^aws-cli/2\.' >/dev/null && echo 1)

.PHONY: ecr-login ecr-create-repo build release

aws_ecr_login_v1 = $(shell aws ecr get-login --no-include-email --region ${AWS_ECR_REGION} --registry-ids $(1))
aws_ecr_login_v2 = aws ecr get-login-password --region ${AWS_ECR_REGION} | docker login --username AWS --password-stdin $(1)

ecr-login:
ifeq (${AWSCLIV2}, 1)
	$(call aws_ecr_login_v2, ${DOCKER_REGISTRY_PUSH})
else	
	$(call aws_ecr_login_v1, ${AWS_ECR_ACCOUNT_ID_PUSH})
endif

ecr-create-repo:
	@aws ecr create-repository --repository-name ${REPOSITORY_NAME} --region ${AWS_ECR_REGION} --image-scanning-configuration scanOnPush=true >/dev/null 2>&1 || true
	@aws ecr set-repository-policy --repository-name ${REPOSITORY_NAME} --policy-text file://${ECR_PERMISSIONS_POLICY_FILE} >/dev/null 2>&1
	@aws ecr put-lifecycle-policy --repository-name ${REPOSITORY_NAME} --lifecycle-policy-text file://${ECR_LIFECYCLE_POLICY_FILE} >/dev/null 2>&1

ecr-push:
	@docker pull ${IMAGE}
	@docker tag ${IMAGE} ${DOCKER_REPO_PUSH}:latest
	@docker push ${DOCKER_REPO_PUSH}:latest

build:
	@docker build --tag ${IMAGE} .
	@docker push ${IMAGE}

release: ecr-push
	[ -n "${SLACK_URL}" ] && \
		curl -H 'Content-Type: application/json' ${SLACK_URL} \
		-d '{"text":"code-tools:latest image is released","channel":"#payops-notifications","username":"code-tools","icon_url":"https://www.php.net/images/logos/php-icon.png"}'

