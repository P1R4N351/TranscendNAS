# AI-NOTICE:Schema-Version=0.1
# AI-NOTICE:Copyright-Holder=Transcend Spectrum Inc.
# AI-NOTICE:License=AGPL-3.0-or-later
# AI-NOTICE:Project=geNASis
# AI-NOTICE:Repository=https://github.com/pi0n00r/genasis

.DEFAULT_GOAL := help
.PHONY: help prepare checkout verify

help:
	@printf '%s\n' 'make prepare  Fetch the pinned build recipe and container recipes' \
		'make checkout Fetch and check the build recipe source revisions' \
		'make verify   Check the pinned submodules and build recipe sources'

prepare:
	git submodule update --init --recursive

checkout: prepare
	$(MAKE) -C scale-build checkout

verify:
	@status=$$(git submodule status --recursive); \
		printf '%s\n' "$$status"; \
		if printf '%s\n' "$$status" | grep -Eq '^[+U-]'; then \
			echo 'Submodule checkout differs from the geNASis checkpoint' >&2; \
			exit 1; \
		fi
	$(MAKE) -C scale-build verify_fork_payload
	$(MAKE) -C scale-build verify_source_revisions
