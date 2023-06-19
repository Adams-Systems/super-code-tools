# Code Tools Image

## About

The goal of this project is provide useful tools that help with common tasks (_Refactor, Fixers etc.)_ and tools that helps to improve our code quality in the projects regarding the languages used by them. Providing a custom docker image, we can run either in our pipelines or local development.

### PHP Tools

-   [PHP Code Sniffer](https://github.com/squizlabs/PHP_CodeSniffer)
-   [PHP Psalm](https://psalm.dev/)
-   [PHP Stan](https://phpstan.org/)
-   [PHP Mess Detector](https://phpmd.org/)

### JS Tools

-   [ESLint](https://eslint.org/)
-   [Prettier](https://prettier.io/)

## Requirements

-   [Docker Compose](https://docs.docker.com/compose/)
-   [Docker](https://docs.docker.com/get-docker/)

## Getting started

This image provides useful aliases that can be used either in your pipeline or local development.

1. Pull the docker image in your CI/CD or local development using docker

`docker pull code-tools:latest`

2. Run the image against your directories and files using the available commands:

-   `docker run --rm code-tools:latest php-analyzer src/app`

-   `docker run --rm code-tools:latest js-analyzer src/app`

### Available commands

-   **php-analyzer**

    -   Run all available php tools against the directories and files for PHP.
    -   Uses pre-defined configuration on image for the tools.
        -   [phpcs.xml](https://https://github.com/adamaraujodelima/code-tools/tools/phpcs.xml)
        -   [phpmd.xml](https://https://github.com/adamaraujodelima/code-tools/tools/phpmd.xml)
        -   [psalm.xml](https://https://github.com/adamaraujodelima/code-tools/tools/psalm.xml)
        -   [phpstan.neon](https://https://github.com/adamaraujodelima/code-tools/tools/phpstan.neon)
    -   Example: `docker run --rm code-tools:latest php-analyzer {FILES_OR_DIRECTORIES}`

-   **js-analyzer**
    -   Run all available JS tools against the directories and files for JS and Typescript.
    -   Uses our pre-defined configuration on image for the tools.
        -   [.eslintrc.json](https://https://github.com/adamaraujodelima/code-tools/tools/.eslintrc.json)
        -   [.prettierrc.json](_https://https://github.com/adamaraujodelima/code-tools/tools/.prettierrc.json_)
        -   Example: `docker run --rm code-tools:latest js-analyzer {FILES_OR_DIRECTORIES}`

Furthermore, there are available aliases that can be used if you want to use one or more available tools instead all the tools:

-   `phpcs-check  `
-   `phpstan-check`
-   `psalm-check`
-   `phpmd-check`
-   `eslint-check`
-   `prettier-check`

**Note:** _These aliases above will use our custom configuration in the respective tool._

Example:

-   `docker run --rm code-tools:latest {phpcs-check, phpstan-check, eslint-check etc} {FILES_OR_DIRECTORIES}`

---

**Note:** The image provides the default aliases for the tools as well. These aliases allow you to inform your custom arguments and configuration files according the used tool.

Available tools: `phpcs, psalm, phpstan, phpmd, npx eslint, npx prettier.`

Examples:

-   `docker run --rm code-tools:latest phpcs --extensions=php --colors --config /app/config/phpcs.xml {FILES_OR_DIRECTORIES}`

-   `docker run --rm code-tools:latest psalm --config=/app/config/psalm.xml --show-info=true {FILES_OR_DIRECTORIES}`
