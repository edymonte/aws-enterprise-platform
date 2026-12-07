SHELL := /bin/bash
.DEFAULT_GOAL := help

ENV            ?= prod
TF_STATE_BUCKET ?= your-tf-state-bucket
TF_DIR         := terraform
AWS_REGION     := us-east-1

# ─────────────────────────────────────────────────────────────────────────────
# Helpers
# ─────────────────────────────────────────────────────────────────────────────

.PHONY: help
help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-18s\033[0m %s\n", $$1, $$2}'

# ─────────────────────────────────────────────────────────────────────────────
# Terraform
# ─────────────────────────────────────────────────────────────────────────────

.PHONY: init
init: ## terraform init  (ENV=prod TF_STATE_BUCKET=bucket-name)
	terraform -chdir=$(TF_DIR) init \
		-backend-config="bucket=$(TF_STATE_BUCKET)" \
		-backend-config="key=bia/$(ENV)/terraform.tfstate" \
		-backend-config="region=$(AWS_REGION)" \
		-reconfigure

.PHONY: fmt
fmt: ## terraform fmt -recursive
	terraform -chdir=$(TF_DIR) fmt -recursive

.PHONY: validate
validate: ## terraform validate
	terraform -chdir=$(TF_DIR) validate

.PHONY: plan
plan: ## terraform plan  (ENV=prod)
	terraform -chdir=$(TF_DIR) plan \
		-var="environment=$(ENV)" \
		-out=tfplan

.PHONY: apply
apply: ## terraform apply from saved plan  (ENV=prod)
	terraform -chdir=$(TF_DIR) apply tfplan

.PHONY: apply-auto
apply-auto: ## terraform apply without saved plan — skip for production  (ENV=prod)
	terraform -chdir=$(TF_DIR) apply \
		-var="environment=$(ENV)" \
		-auto-approve

.PHONY: destroy
destroy: ## terraform destroy — IRREVERSIBLE  (ENV=prod)
	@read -p "Type DESTROY to confirm teardown of $(ENV): " confirm; \
	[[ "$$confirm" == "DESTROY" ]] || (echo "Aborted." && exit 1)
	terraform -chdir=$(TF_DIR) destroy \
		-var="environment=$(ENV)" \
		-auto-approve

.PHONY: output
output: ## Print a single output value  (ENV=prod OUTPUT=alb_dns_name)
	@terraform -chdir=$(TF_DIR) output -raw $(OUTPUT)

.PHONY: outputs
outputs: ## Print all outputs  (ENV=prod)
	terraform -chdir=$(TF_DIR) output

# ─────────────────────────────────────────────────────────────────────────────
# Docker / App
# ─────────────────────────────────────────────────────────────────────────────

.PHONY: build
build: ## Build Docker image locally
	docker build -t bia-app:local ./app

.PHONY: run
run: ## Run app locally on port 8080
	docker run --rm -p 8080:8080 \
		-e APP_ENV=local \
		-e APP_VERSION=dev \
		bia-app:local

.PHONY: test-local
test-local: ## Smoke-test locally running app
	curl -sf http://localhost:8080/healthz && echo " /healthz OK"
	curl -sf http://localhost:8080/api/versao | python3 -m json.tool
