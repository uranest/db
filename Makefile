# db
# Native C libraries for this ura package: sqlite and postgres.

DEPS ?= $(HOME)/.ura/deps
.PHONY: all native check clean help

all: native

help:
	@echo "make         install sqlite and postgres C libraries if they are missing"
	@echo "make check   report os, arch, and whether the libraries are present"
	@echo "make clean   drop native copies in the drivers"

native:
	@$(MAKE) -C "$(DEPS)/sqlite@0.0.1" native
	@$(MAKE) -C "$(DEPS)/postgres@0.0.1" native

check:
	@$(MAKE) -C "$(DEPS)/sqlite@0.0.1" check
	@$(MAKE) -C "$(DEPS)/postgres@0.0.1" check

clean:
	@$(MAKE) -C "$(DEPS)/sqlite@0.0.1" clean
	@$(MAKE) -C "$(DEPS)/postgres@0.0.1" clean
