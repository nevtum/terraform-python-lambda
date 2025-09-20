TARGET_BUILD_DIR := .build/my_terraform_lambda

.PHONY: venv pre-build run build run-build package deploy undeploy clean

venv:
	uv venv

pre-build:
	uv pip install --upgrade pip && \
	uv pip install ruff && \
	uv pip install -r src/requirements.txt

format:
	ruff format src

run:
	@cd src && \
	python -m my_terraform_lambda.handler

build:
	mkdir -p $(TARGET_BUILD_DIR) && \
	cp -r src/* $(TARGET_BUILD_DIR) && \
	uv pip install -r $(TARGET_BUILD_DIR)/requirements.txt --target $(TARGET_BUILD_DIR)

run-build:
	@cd $(TARGET_BUILD_DIR) && \
	python -m my_terraform_lambda.handler

package:
	cd terraform && \
	terraform init && \
	terraform plan

deploy:
	cd terraform && \
	terraform apply -auto-approve

undeploy:
	cd terraform && \
	terraform destroy -auto-approve

clean:
	rm -rf .build terraform/.terraform terraform/.terraform.lock.hcl && \
	find src -type d -name __pycache__ | xargs rm -rf
