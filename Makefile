SPEC_DIRS := $(wildcard specs/*)
PROFILE ?= source
OUT_DIR ?= build

.PHONY: gate validate diagram

gate: validate

validate:
	@if [ -z "$(SPEC_DIRS)" ]; then \
		echo "No specification directories found under specs/."; \
	else \
		for dir in $(SPEC_DIRS); do \
			echo "Validating $$dir (profile=$(PROFILE))"; \
			adhcl validate --profile $(PROFILE) "$$dir" || exit $$?; \
		done; \
	fi

diagram:
	@mkdir -p $(OUT_DIR)
	@if [ -z "$(SPEC_DIRS)" ]; then \
		echo "No specification directories found under specs/."; \
	else \
		for dir in $(SPEC_DIRS); do \
			name=$$(basename "$$dir"); \
			echo "Rendering $(OUT_DIR)/$$name.html (profile=$(PROFILE))"; \
			adhcl diagram --profile $(PROFILE) -o "$(OUT_DIR)/$$name.html" "$$dir" || exit $$?; \
		done; \
	fi
