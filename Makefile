PDP7_URL := https://github.com/dspinellis/unix-history-repo.git
PDP7_BRANCH := Research-PDP7-Snapshot-Development
PDP7_COMMIT := d0d404ce50489bf40a96165ff2fa7291194301b1

.PHONY: all
all: pdp7/.git

pdp7/.git:
	@set -eu; \
	stage=$$(mktemp -d .pdp7.XXXXXXXX); \
	trap 'rm -rf "$$stage"' EXIT; \
	git clone --no-checkout --single-branch --branch $(PDP7_BRANCH) $(PDP7_URL) "$$stage"; \
	git -C "$$stage" checkout --quiet --detach $(PDP7_COMMIT); \
	mv -nT "$$stage" pdp7; \
	test -d pdp7/.git


.PHONY: db
db: ; @cat -- README.md
