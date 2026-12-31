SPEC_DIRS := $(wildcard specs/*)
PROFILE ?= source
OUT_DIR ?= build
EU_GDPR_CONTEXTS ?= context.normal_processing context.breach_incident

.PHONY: gate validate diagram

gate: validate

validate:
	@if [ -z "$(SPEC_DIRS)" ]; then \
		echo "No specification directories found under specs/."; \
	else \
		for dir in $(SPEC_DIRS); do \
			if [ "$$dir" = "specs/eu-gdpr" ]; then \
				for ctx in $(EU_GDPR_CONTEXTS); do \
					echo "Validating $$dir (profile=$(PROFILE), context=$$ctx)"; \
					adhcl validate --profile $(PROFILE) --context "$$ctx" "$$dir" || exit $$?; \
				done; \
			else \
				echo "Validating $$dir (profile=$(PROFILE))"; \
				adhcl validate --profile $(PROFILE) "$$dir" || exit $$?; \
			fi; \
		done; \
	fi

diagram:
	@mkdir -p $(OUT_DIR)
	@if [ -z "$(SPEC_DIRS)" ]; then \
		echo "No specification directories found under specs/."; \
	else \
		for dir in $(SPEC_DIRS); do \
			name=$$(basename "$$dir"); \
			ctx_arg=""; \
			if [ "$$dir" = "specs/eu-gdpr" ]; then \
				ctx_arg="--context context.normal_processing"; \
			fi; \
			echo "Rendering $(OUT_DIR)/$$name.html (profile=$(PROFILE))"; \
			adhcl diagram --profile $(PROFILE) $$ctx_arg -o "$(OUT_DIR)/$$name.html" "$$dir" || exit $$?; \
		done; \
	fi
