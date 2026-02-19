SUBDIRS := $(sort $(wildcard [0-9]*))

.PHONY: all clean $(SUBDIRS)

$(SUBDIRS):
	@echo "========================================"
	@echo "Building Project: $@"
	@echo "========================================"
	$(MAKE) -C $@

clean:
	@echo "Cleaning all directories..."
	@for dir in $(SUBDIRS); do \
		echo "--- Cleaning $$dir ---"; \
		$(MAKE) -C $$dir clean; \
	done
	@echo "All Clean."