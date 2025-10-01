DEST_DIR ?= local-export

HW_DIRS := $(shell ls -d hw*)
LAB_DIRS := $(shell ls -d lab*)

$(DEST_DIR):
	@echo "Creating destination directory"
	# copy all homework directories to the destination directory
	mkdir -p $(DEST_DIR)
	# cp -r $(HW_DIRS) $(DEST_DIR)

.PHONY: export-org
export-org: $(DEST_DIR)
	@echo "Export org file"
	@if command -v emacs >/dev/null 2>&1; then \
		PUBLISH_DIR="$(DEST_DIR)/" emacs --batch --load elisp/export-org.el; \
	else \
		echo "Emacs not found. Install emacs." \
		exit 1; \
	fi
