project_name := $(shell node -e "console.log(require('./package.json').name);")

current_dir := $(shell pwd)


# wiki updater info
APP_NAME="tapdaq/wiki-updater"
REPO="303712249125.dkr.ecr.us-east-2.amazonaws.com"

# ENV="production"

.PHONY: build_wiki run

build_wiki:
	aws ecr get-login --region us-east-2 --no-include-email | /bin/bash	
	docker pull ${REPO}/${APP_NAME}:${ENV}

run:
	docker run --env NODE_ENV=${ENV} -v "${current_dir}/docs":/app/docs -t ${REPO}/${APP_NAME}:${ENV} node lib/build.js -r $(project_name)