# LHM Actions

[[toc]]

This repository contains and provides actions to

- Build Maven projects and deploy them to Maven Central
- Build npm projects and deploy them to npmjs
- Build Docker images and push them to GitHub Container Registry
- Create GitHub releases
- Build VitePress documentation and deploy it to GitHub Pages
- You can use CodeQL to identify vulnerabilities and errors in your code. The results are shown as code scanning alerts in GitHub.

## Usage

<!-- start-action-actionlint -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-actionlint

Action to lint your workflows using [actionlint](https://github.com/rhysd/actionlint)

No Inputs

No Outputs

Executes the following steps:

1. Checkout code
2. Run actionlint on your workflow files

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-actionlint -->

Workflows using that action need the following permissions:

| Permission             | Purpose                                                      | Required |
| ---------------------- | ------------------------------------------------------------ | :------: |
| `contents: read`       | Checkout repository contents                                 |   Yes    |
| `pull-requests: write` | needed to annotate the files in a pull request with comments |   Yes    |

<!-- start-action-build-docs -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-build-docs

Build docs with VitePress or VuePress

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `docs-path` | Path to VitePress docs project | <span v-pre>`./docs`</span> | False |
| `node-version` | Node version. If node-version and node-version-file are both provided the action will use version from node-version. | n/a | False |
| `build-cmd` | Build command to run (e.g. for VuePress use: vuepress build) | <span v-pre>`build`</span> | False |
| `dist-path` | VitePress output path that will be uploaded as artifact. Output directory that will be uploaded to GitHub Pages | <span v-pre>`.vitepress/dist`</span> | False |
| `npm-ci-parameter` | Disallow external scripts during npm ci <https://about.gitlab.com/blog/pipeline-security-lessons-from-march-supply-chain-incidents/#use-case-2-detect-dependency-tampering-and-lockfile-manipulation> | <span v-pre>`--ignore-scripts`</span> | False |

No Outputs

Executes the following steps:

1. Checkout repository
2. Setup Node
3. Enables GitHub Pages
4. Build VitePress docs project
5. Uploads the build output as an artifact. The uploaded artifact can be used to deploy the docs to a web page.

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-build-docs -->

Workflows using that action need the following permissions:

| Permission       | Purpose                      | Required |
| ---------------- | ---------------------------- | :------: |
| `contents: read` | Checkout repository contents |   Yes    |

<!-- start-action-build-image -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-build-image

Action to build a multi-architecture Docker image with multi-architecture support and push it to a registry.

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `registry` | Image registry to push image to | <span v-pre>`ghcr.io`</span> | True |
| `registry-username` | Username to authenticate against image registry | n/a | True |
| `registry-password` | Password to authenticate against image registry | n/a | True |
| `image-tags` | Tags to tag image with | <span v-pre>`type=raw,value=latest`</span> | False |
| `image-labels` | Labels or OCI manifest annotations to add to image | <span v-pre>`org.opencontainers.image.description=See ${{ github.server_url}}/${{ github.repository }}`</span> | False |
| `path` | Path to the build context directory (containing the Dockerfile) | n/a | True |
| `image-name` | Name to give the image | n/a | True |
| `artifact-name` | Name of artifact to download  | n/a | True |
| `platforms` | List of comma separated Docker platforms to build images for, e.g. linux/amd64,linux/arm64. Note: This also requires a compatible base image in the Dockerfile of the application | <span v-pre>`linux/amd64`</span> | False |

No Outputs

Executes the following steps:

1. Checkout code
2. Download a single artifact from previous job
3. Setup QEMU emulation to support multi-architecture builds
4. Setup buildx build tool
5. Login to Registry
6. Extract metadata (tags, labels, annotations) for Docker
7. Build and push image to a registry

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-build-image -->

Workflows using that action need the following permissions:

| Permission        | Purpose                             | Required |
| ----------------- | ----------------------------------- | :------: |
| `contents: read`  | Checkout repository contents        |   Yes    |
| `packages: write` | Pushes the image to GitHub Packages |   Yes    |

<!-- start-action-checkout -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-checkout

Action to wrap GitHub Action Checkout using current branch with default values.

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `persist-credentials` | Whether to persist your credentials or not | <span v-pre>`false`</span> | False |

No Outputs

Executes the following steps:

1. If input persitent-credentials is false, checkout repository without persisting credentials
2. If input persitent-credentials is true, checkout repository with persisting credentials

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-checkout -->

Workflows using that action need the following permissions:

| Permission       | Purpose                      | Required |
| ---------------- | ---------------------------- | :------: |
| `contents: read` | Checkout repository contents |   Yes    |

<!-- start-action-dockercompose-healthcheck -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-dockercompose-healthcheck

Validates a Docker compose stack using its defined health checks

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `max-retries` | Maximum number of retry attempts | <span v-pre>`10`</span> | False |
| `retry-interval` | Interval between retries in seconds | <span v-pre>`10`</span> | False |
| `compose-file-path` | Path to the Docker compose file | <span v-pre>`./`</span> | False |
| `compose-file-name` | Name of the Docker compose file | <span v-pre>`docker-compose.yml`</span> | False |
| `skip-exited` | Skip checking exited containers  (useful for init containers) | <span v-pre>`false`</span> | False |
| `skip-no-healthcheck` | Skip checking containers without health checks. Note: This applies to both persistent and existing containers. | <span v-pre>`false`</span> | False |

No Outputs

Executes the following steps:

1. Checkout repository
2. Start the Docker Compose stack
3. Run health check against the started services

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-dockercompose-healthcheck -->

Workflows using that action need the following permissions:

| Permission       | Purpose                      | Required |
| ---------------- | ---------------------------- | :------: |
| `contents: read` | Checkout repository contents |   Yes    |

**Note**: It is suggested to use images that provide a predefined health check.
Alternatively a [custom healthcheck](https://github.com/peter-evans/docker-compose-healthcheck) should be defined.
In some cases (e.g. when a barebone Unix image (like `alpine`) is used) health check might not be possible due to missing binaries
such as `wget` or `curl`. In this case `skip-no-healthcheck: true` can be used.

<!-- start-action-filter -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-filter

GitHub Action paths-filter with input of filters. It enables conditional execution of workflow steps and jobs, based on the files modified by a pull request, on a feature branch, or by the recently pushed commits.

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `base` | Branch, tag, or commit SHA against which the changes will be detected. | "" | False |
| `filters` | Defines filters applied to detected changed files. Each filter has a name and a list of rules. Rule is a glob expression - paths of all changed files are matched against it. Rule can optionally specify if the file should be added, modified, or deleted. For each filter, there will be a corresponding output variable to indicate if there's a changed file matching any of the rules. Optionally, there can be a second output variable set to list all files matching the filter. Filters can be provided inline as a string (containing valid YAML document), or as a relative path to a file (e.g.: .github/filters.yaml). Filters syntax is documented by example - see examples section. | <span v-pre>`java:`<br>`  - '**/*.java'`<br>`javascript-typescript-vue:`<br>`  - '**/*.js'`<br>`  - '**/*.cjs'`<br>`  - '**/*.mjs'`<br>`  - '**/*.ts'`<br>`  - '**/*.cts'`<br>`  - '**/*.mts'`<br>`  - '**/*.vue'`<br>`python:`<br>`  - '**/*.py'`<br>`actions:`<br>`  - '.github/**/*.yml'`<br>`  - '.github/**/*.yaml'`</span> | False |

| Outputs | Description |
| :----- | :------- |
| `java` | Name of the Java artifact upload |
| `javascript-typescript-vue` | Name of the Vue artifact upload |
| `python` | Name of the python artifact upload |
| `actions` | Whether an Actions or workflow file changed |
| `changes` | JSON array of filter names that have matched changes |

Executes the following steps:

1. Check changed files and directories

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-filter -->

Workflows using that action need the following permissions:

| Permission            | Purpose                              |                                        Required                                         |
| --------------------- | ------------------------------------ | :-------------------------------------------------------------------------------------: |
| `contents: read`      | Checkout repository contents         | Optional. Necessary to detect changes against long-lived branches (main, releases etc.) |
| `pull-requests: read` | Ability to read pull request content |       Optional. Necessary to detect changes against the pull request base branch        |

<!-- start-action-codeql -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-codeql

Scans a repository using provided CodeQL language, buildmode and query scan set

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `codeql-language` | CodeQL language name to scan with (e.g java-kotlin, javascript-typescript, python, ...) | n/a | True |
| `codeql-buildmode` | Build mode to use when scanning the source code (e.g. none, autobuild, manual) | <span v-pre>`none`</span> | False |
| `codeql-query` | Query set to use when analyzing the source code (e.g. default, security-extended, security-and-quality) | <span v-pre>`security-and-quality`</span> | False |
| `java-version` | Temurin JDK version to use for autobuild (only when codeql-language is java-kotlin and codeql-build is set to autobuild). If not set extract the version from the `pom.xml` on the attribute `java.version`. | n/a | False |
| `path` | Path to scan files in | <span v-pre>`.`</span> | False |

No Outputs

Executes the following steps:

1. Checkout repository
2. Extract Java Version from pom.xml
3. Set up JDK
4. Initialize CodeQL for $inputs.codeql-language
5. Build using autobuild
6. Perform CodeQL analysis for $inputs.codeql-language

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-codeql -->

Workflows using that action need the following permissions:

| Permission               | Purpose                                                    | Required |
| ------------------------ | ---------------------------------------------------------- | :------: |
| `contents: read`         | Checkout repository contents                               |   Yes    |
| `security-events: write` | Report security problems (e.g. "Security and quality" tab) |   Yes    |

<!-- start-action-create-github-release -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-create-github-release

Creates a GitHub release from a downloaded artifact

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `artifact-name` | Name of the artifact to download | n/a | True |
| `tag-name` | Name of a tag (e.g. sps-1.0.0 or myproject-1.0.0) | n/a | True |
| `artifact-path` | Path to the artifacts (e.g. ./target/*.jar) | n/a | False |
| `draft` | Whether it is a draft release or not | <span v-pre>`false`</span> | False |
| `prerelease` | Whether it is a prerelease or not | <span v-pre>`false`</span> | False |
| `generate-release-notes` | Generate release notes | <span v-pre>`false`</span> | False |
| `skip-artifact-decompress` | Whether to skip decompressing a ZIP file (if detected). If true, the downloaded artifact will not be automatically extracted/decompressed. This is useful when you want to handle the artifact as-is without extraction. | <span v-pre>`false`</span> | False |

No Outputs

Executes the following steps:

1. Download a single artifact
2. Create GitHub release

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-create-github-release -->

Workflows using that action need the following permissions:

| Permission        | Purpose                   | Required |
| ----------------- | ------------------------- | :------: |
| `contents: write` | Create the GitHub Release |   Yes    |

<!-- start-action-dependency-review -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-dependency-review

The dependency review action scans your pull requests for dependency changes, and will raise an error if any invalid licenses are being used. It will always use the baseline configuration in <https://github.com/it-at-m/.github/blob/main/workflow-configs/dependency_review.yaml>. If you use the action with a matrix, you should watch out that the path is different for each call.

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `allow-dependencies-licenses` | Additional comma separated string of packages to be ignored by the dependency check (see https://github.com/package-url/purl-spec for more information) | "" | False |
| `vulnerability-check` | Enables/Disables vulnerability scanning of dependencies | <span v-pre>`false`</span> | False |
| `allow-ghsas` | Additional comma separated string of GHSAs (see https://github.com/advisories) to be suppressed by the vulnerability check. For CVEs, the corresponding GHSA ID has to be used instead of directly using the CVE identifier. | "" | False |

No Outputs

Executes the following steps:

1. Checkout repository
2. Execute dependency review check

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-dependency-review -->

Workflows using that action need the following permissions:

| Permission             | Purpose                       |                                             Required                                             |
| ---------------------- | ----------------------------- | :----------------------------------------------------------------------------------------------: |
| `contents: read`       | Checkout repository contents  |                                               Yes                                                |
| `pull-requests: write` | Write comment to pull request | Optional. Necessary, if configuration `comment-summary-in-pr` is set to `always` or `on-failure` |

<!-- start-action-deploy-docs -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-deploy-docs

Action to deploy a docs artifact to a web page.

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `artifact_name` | The name of the artifact to deploy | <span v-pre>`github-pages`</span> | False |
| `deploy-branch` | Branch to deploy documentation from | <span v-pre>`main`</span> | False |

No Outputs

Executes the following steps:

1. Deploy to GitHub Pages

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-deploy-docs -->

Workflows using that action need the following permissions:

| Permission        | Purpose                                                     | Required |
| ----------------- | ----------------------------------------------------------- | :------: |
| `pages: write`    | Deploy to GitHub Pages                                      |   Yes    |
| `id-token: write` | Verify the deployment originates from an appropriate source |   Yes    |

<!-- start-action-maven-build -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-maven-build

Executes a Maven build.

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `java-version` | Java version to use for the build. If not set extract the version from the `pom.xml` on the attribute `java.version`. | n/a | False |
| `app-path` | Path to pom.xml file of the project | n/a | True |

| Outputs | Description |
| :----- | :------- |
| `artifact-name` | Name of the artifact upload |
| `cyclone-artifact-id` | ID of the sbom artifact |
| `sbom-path` | path of the sbom |

Executes the following steps:

1. Checkout repository
2. Extract Java Version from pom.xml
3. Set up JDK
4. Build with Maven
5. Set output variable $GITHUB_OUTPUT
6. Upload artifact
7. upload-sbom-artifact

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-maven-build -->

Workflows using that action need the following permissions:

| Permission       | Purpose                      | Required |
| ---------------- | ---------------------------- | :------: |
| `contents: read` | Checkout repository contents |   Yes    |

<!-- start-action-maven-release -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-maven-release

Action to create a Maven release. By default deploy to Maven Central is skipped.

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `java-version` | Java version to use for the build. If not set extract the version from the `pom.xml` on the attribute `java.version`. | n/a | False |
| `app-path` | Path to pom.xml file of the project | n/a | True |
| `release-method` | If releaseVersion is empty, the release version is taken from pom.xml without -SNAPSHOT. release-method calculates the release version: patch, minor, or major. | <span v-pre>`patch`</span> | False |
| `releaseVersion` | Version to be released. The value is calculated if not set. Deprecated: releaseVersion should be generated | "" | False |
| `developmentVersion` | Deprecated: Next SNAPSHOT-version | "" | False |
| `skipDeployment` | Deprecated: Use mavenDArgsInput instead. Skip deployment to Maven Central | <span v-pre>`true`</span> | False |
| `use-pr` | Use PR for version bump instead of direct push | <span v-pre>`false`</span> | False |
| `mavenDArgsInput` | Additional maven arguments. Example (skip unit tests, skip deployment) | "" | False |
| `GPG_PRIVATE_KEY` | GPG private key to import | n/a | False |
| `SIGN_KEY_PASS` | Environment variable name for the GPG private key passphrase | n/a | False |
| `CENTRAL_USERNAME` | Environment variable name for the username for authentication to Maven Central | n/a | False |
| `CENTRAL_PASSWORD` | Environment variable name for password or token for authentication to Maven Central | n/a | False |

| Outputs | Description |
| :----- | :------- |
| `java-version` | java version from pom |
| `MVN_ARTIFACT_ID` | Artifact name from pom |
| `artifact-name` | Name of the artifact upload |
| `FINAL_RELEASE_VERSION` | Calculated release version |
| `DEVELOPMENT_VERSION` | Calculated development version |

Executes the following steps:

1. Checkout repository
2. Extract Java Version from pom.xml
3. Set up JDK
4. calculate release- and development-version
5. Execute Maven release and deploy it to Maven Central
6. Set output variable $GITHUB_OUTPUT
7. Upload artifact
8. Push changes to release branch and create pull request

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-maven-release -->

Workflows using that action need the following permissions:

| Permission             | Purpose                          |                             Required                             |
| ---------------------- | -------------------------------- | :--------------------------------------------------------------: |
| `contents: write`      | Change artifact's version number |                               Yes                                |
| `pull-requests: write` | Create a pull request            | Optional. Necessary if input parameter `use-pr` is set to `true` |

<!-- start-action-npm-build -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-npm-build

Executes an npm build.

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `node-version` | Node Version to use. If node-version and node-version-file are both provided the action will use version from node-version. | n/a | False |
| `app-path` | Path to package.json file | n/a | True |
| `run-lint` | Controls the execution of the 'npm run lint' script | <span v-pre>`true`</span> | False |
| `run-test` | Controls the execution of the 'npm run test' script | <span v-pre>`true`</span> | False |
| `npm-ci-parameter` | Disallow external scripts during npm ci <https://about.gitlab.com/blog/pipeline-security-lessons-from-march-supply-chain-incidents/#use-case-2-detect-dependency-tampering-and-lockfile-manipulation> | <span v-pre>`--ignore-scripts=true`</span> | False |

| Outputs | Description |
| :----- | :------- |
| `artifact-name` | Name of the artifact upload |
| `cyclone-artifact-id` | ID of the sbom artifact |
| `sbom-path` | path of the sbom |

Executes the following steps:

1. Set up Node.js
2. Install dependencies
3. Run lint
4. Run test
5. Run build
6. Sets output variable $GITHUB_OUTPUT
7. Upload artifact
8. Upload SBOM artifact

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-npm-build -->

Workflows using that action need the following permissions:

| Permission       | Purpose                      | Required |
| ---------------- | ---------------------------- | :------: |
| `contents: read` | Checkout repository contents |   Yes    |

<!-- start-action-npm-release -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-npm-release

Action to create an npm release. By default the upload of the generated artifact to npm is skipped.

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `node-version` | Node Version to use. If node-version and node-version-file are both provided the action will use version from node-version. | n/a | False |
| `app-path` | Path to package.json file. Would be equal to './package.json' and './test-frontend/package.json' for 'test-frontend'. | n/a | True |
| `releaseVersion` | Level of release. Select version increment type (follows Semantic Versioning). Specifies how the version is increased. Options: patch, minor, major | n/a | True |
| `use-pr` | Use a PR for the version bump instead of directly pushing it | <span v-pre>`false`</span> | False |

| Outputs | Description |
| :----- | :------- |
| `ARTIFACT_VERSION` | Version number of the artifact upload |

Executes the following steps:

1. Checkout repository
2. Set up Node.js
3. Bump version and create Git tag
4. Push changes to current branch
5. Push changes to release branch and create pull request

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-npm-release -->

Workflows using that action need the following permissions:

| Permission             | Purpose                          |                             Required                             |
| ---------------------- | -------------------------------- | :--------------------------------------------------------------: |
| `contents: write`      | Change artifact's version number |                               Yes                                |
| `pull-requests: write` | Create a pull request            | Optional. Necessary if input parameter `use-pr` is set to `true` |

<!-- start-action-pr-checklist -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-pr-checklist

Action to enforce ticking of all checklist items inside a PR (useful for PR templates)

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `fail-missing` | Whether the action should fail if the PR contains no checklist | <span v-pre>`false`</span> | False |

No Outputs

Executes the following steps:

1. Configure checklist requirement

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-pr-checklist -->

Workflows using that action do not require any explicit additional permissions.

<!-- start-action-pr-labeler -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-pr-labeler

Action to automatically label pull requests using the configuration file in `.github/labeler.yml` of the repositories. More information about the configuration of the `labeler.yml` file can be found in [official documentation](https://github.com/actions/labeler)

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `configuration-path` | Path to the configuration file inside the repository | <span v-pre>`.github/labeler.yml`</span> | False |
| `repository` | Optional repository to checkout to reference external configuration file | "" | False |

No Outputs

Executes the following steps:

1. Checkout external repository
2. Label PR

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-pr-labeler -->

Workflows using that action need the following permissions:

| Permission             | Purpose                      | Required |
| ---------------------- | ---------------------------- | :------: |
| `contents: read`       | Checkout repository contents |   Yes    |
| `pull-requests: write` | Add labels to pull requests  |   Yes    |
| `issues: write`        | Create labels if not exist   |   Yes    |

<!-- start-action-trivy -->

<!-- markdownlint-disable -->

<!-- prettier-ignore-start -->

### action-trivy

Action to run a security check with [Trivy](https://trivy.dev/latest/) on the Code.

| Input | Description | Default  | Required |
| :----- | :------- | :----- | :------ |
| `trivyignore-files` | Path(s) to .trivyignore file(s) to ignore known CVEs (comma- or newline-separated) | <span v-pre>`.trivyignore`</span> | False |
| `timeout` | Timeout for Trivy scan | <span v-pre>`15m0s`</span> | False |
| `path` | Path to scan with Trivy. For scan-type=sbom, this must point to a specific SBOM file (e.g. sbom.cdx.json), not a directory. | <span v-pre>`.`</span> | False |
| `scan-type` | scan type, e.g. fs or sbom | <span v-pre>`fs`</span> | False |

No Outputs

Executes the following steps:

1. Checkout repository
2. Run Trivy vulnerability scanner in repository mode
3. Convert output format to txt and sarif
4. Upload Vulnerability Scan Results
5. Upload Trivy scan results to GitHub Security tab

<!-- prettier-ignore-end -->
<!-- markdownlint-enable -->
<!-- end-action-trivy -->

Workflows using that action need the following permissions:

| Permission               | Purpose                                                   | Required |
| ------------------------ | --------------------------------------------------------- | :------: |
| `contents: read`         | Checkout repository contents                              |   Yes    |
| `security-events: write` | Upload SARIF results to GitHub "Security and quality" tab |   Yes    |
