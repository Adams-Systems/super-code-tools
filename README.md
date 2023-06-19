# Code Tools Image
[![pipeline status](https://gitlab.goodgamestudios.com/ps-docker-images/codethooloo/badges/main/pipeline.svg)](https://gitlab.goodgamestudios.com/ps-docker-images/codethooloo/-/commits/main)

## About

The goal of this project is provide useful tools that help with common tasks (_Refactor, Fixers etc.)_ and tools that helps to improve our code quality in the projects regarding the languages used by them. Providing a custom docker image, we can run either in our pipelines or local development.

The docker image will be hosted by **AWS ECR**, so to be able to use this image, you should have permissions in our AWS ECR domains.

### PHP Tools

- [PHP Code Sniffer](https://github.com/squizlabs/PHP_CodeSniffer)
- [PHP Psalm](https://psalm.dev/)
- [PHP Stan](https://phpstan.org/)
- [PHP Mess Detector](https://phpmd.org/)

### JS Tools

- [ESLint](https://eslint.org/)
- [Prettier](https://prettier.io/)

### AWS Info

- Repository: [https://eu-west-1.console.aws.amazon.com/ecr/repositories/private/501698892924/ps-docker-images/code-tools?region=eu-west-1](https://eu-west-1.console.aws.amazon.com/ecr/repositories/private/501698892924/ps-docker-images/code-tools?region=eu-west-1)
- Image tag: `501698892924.dkr.ecr.eu-west-1.amazonaws.com/ps-docker-images/code-tools:latest`

## Requirements

- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)
- [Docker](https://docs.docker.com/get-docker/) 

## Getting started

This image provides useful aliases that can be used either in your pipeline or local development. Once we use PHP and JS in most projects, we implemented some commands that use a default configuration according the tool.

1. Pull the docker image in your CI/CD or local development using docker

`docker pull 501698892924.dkr.ecr.eu-west-1.amazonaws.com/ps-docker-images/code-tools:latest`

2. Run the image against your directories and files using the available commands:

- `docker run --rm 501698892924.dkr.ecr.eu-west-1.amazonaws.com/ps-docker-images/code-tools:latest php-analyzer src/app`

- `docker run --rm 501698892924.dkr.ecr.eu-west-1.amazonaws.com/ps-docker-images/code-tools:latest js-analyzer src/app`

### Available commands

- **php-analyzer**
  - Run all available php tools against the directories and files for PHP.
  - Uses our pre-defined configuration on image for the tools. 
    - [phpcs.xml](https://gitlab.goodgamestudios.com/ps-docker-images/codethooloo/-/blob/main/code-tools/phpcs.xml)
    - [phpmd.xml](https://gitlab.goodgamestudios.com/ps-docker-images/codethooloo/-/blob/main/code-tools/phpmd.xml)
    - [psalm.xml](https://gitlab.goodgamestudios.com/ps-docker-images/codethooloo/-/blob/main/code-tools/psalm.xml)
    - [phpstan.neon](https://gitlab.goodgamestudios.com/ps-docker-images/codethooloo/-/blob/main/code-tools/phpstan.neon)
  - Example: `docker run --rm 501698892924.dkr.ecr.eu-west-1.amazonaws.com/ps-docker-images/code-tools:latest php-analyzer {FILES_OR_DIRECTORIES}`

- **js-analyzer**
    - Run all available JS tools against the directories and files for JS and Typescript.
    - Uses our pre-defined configuration on image for the tools.
      - [.eslintrc.json](https://gitlab.goodgamestudios.com/ps-docker-images/codethooloo/-/blob/main/code-tools/.eslintrc.json)
      - [.prettierrc.json](_https://gitlab.goodgamestudios.com/ps-docker-images/codethooloo/-/blob/main/code-tools/.prettierrc.json_)
      - Example: `docker run --rm 501698892924.dkr.ecr.eu-west-1.amazonaws.com/ps-docker-images/code-tools:latest js-analyzer {FILES_OR_DIRECTORIES}`

Furthermore, there are available aliases that can be used if you want to use one or more available tools instead all the tools:

- `phpcs-check  `
- `phpstan-check`
- `psalm-check`
- `phpmd-check`
- `eslint-check`
- `prettier-check`
 
**Note:** _These aliases above will use our custom configuration in the respective tool._

Example: 

- `docker run --rm 501698892924.dkr.ecr.eu-west-1.amazonaws.com/ps-docker-images/code-tools:latest {phpcs-check, phpstan-check, eslint-check etc} {FILES_OR_DIRECTORIES}`

---

**Note:** The image provides the default aliases for the tools as well. These aliases allow you to inform your custom arguments and configuration files according the used tool.

Available tools: `phpcs, psalm, phpstan, phpmd, npx eslint, npx prettier.`

Examples:

- `docker run --rm 501698892924.dkr.ecr.eu-west-1.amazonaws.com/ps-docker-images/code-tools:latest phpcs --extensions=php --colors --config /app/config/phpcs.xml {FILES_OR_DIRECTORIES}`


- `docker run --rm 501698892924.dkr.ecr.eu-west-1.amazonaws.com/ps-docker-images/code-tools:latest psalm --config=/app/config/psalm.xml --show-info=true {FILES_OR_DIRECTORIES}`

## Using GitLab CI/CD template

You can use our GitLab CI [template](https://gitlab.goodgamestudios.com/ps-docker-images/codethooloo/-/blob/main/templates/.code-quality.gitlab-ci.yml) to add the job to run the available tools in your pipeline.

The template will run 2 jobs in your pipeline: `code_quality` and `project_quality` by default:

`code_quality`

- Run only in `merge_requests` events by default
- Try to get the changed files from merge request to run the tools against
- Run `php-analyzer` and `js-analyzer` commands

`project_quality`

- Run only the merge request is merged in main branch
- Used to check all files in your application
- Try to run the tools against your application directory folder. So, you have to set the variable `APP_DIR` with you respective application path
- Run `php-analyzer` and `js-analyzer` commands

**Notes:**
- You can either disable or modify the job overriding the configuration



Example:

```
include:
  - project: 'ps-docker-images/codethooloo'
    file: '/templates/.code-quality.gitlab-ci.yml'

...

code_quality:
  stage: quality  
  before_script:
    - composer config ...
    - composer install --ignore-platform-req=ext-phalcon
    - cd app
  needs:
    - build

project_quality:
  stage: quality
  variables: 
    APP_DIR: '${CI_PROJECT_DIR}/app'
  before_script:
    - composer config ...
    - composer install --ignore-platform-req=ext-phalcon
    - cd $APP_DIR
  needs:
    - build
```

See more how to include template from remote repository on this [link](https://docs.gitlab.com/ee/ci/yaml/index.html#includefile)






