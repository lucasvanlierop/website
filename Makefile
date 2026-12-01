SHELL=/bin/bash
.DELETE_ON_ERROR:

# FTP settings, put them in a (git ignored) .env file, e.g.:
#   FTP_HOST=ftp.example.transip.nl
#   FTP_USER=...
#   FTP_PASSWORD=...
#   FTP_REMOTE_DIR=/www
-include .env
export

FTP_REMOTE_DIR ?= /www
ZOLA ?= zola

.PHONY: all
all: build

.PHONY: build
build:
	$(ZOLA) build

.PHONY: serve
serve:
	$(ZOLA) serve --drafts

.PHONY: check
check:
	$(ZOLA) check

.PHONY: clean
clean:
	rm -rf public

# Usage: make new-post TITLE="My new post"
.PHONY: new-post
new-post:
	@test -n "$(TITLE)" || (echo 'Usage: make new-post TITLE="My new post"' && exit 1)
	@slug=$$(echo "$(TITLE)" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-|-$$//g'); \
	file=content/blog/$$slug.md; \
	test ! -e $$file || (echo "$$file already exists" && exit 1); \
	d=$$(date +%Y-%m-%d); \
	printf '+++\ntitle = "%s"\ndate = %s\npath = "blog/%s/%s/"\ndraft = true\n\n[taxonomies]\ncategories = []\ntags = []\n\n[extra]\n# image = "/images/blog/..."\n# image_alt = ""\n+++\n\n' \
		"$(TITLE)" "$$d" "$$(echo $$d | tr - /)" "$$slug" > $$file; \
	echo "Created $$file"

# Uploads the generated site via FTP(S) using lftp (mirror only uploads changes)
.PHONY: deploy
deploy: clean build
	@test -n "$(FTP_HOST)" -a -n "$(FTP_USER)" -a -n "$(FTP_PASSWORD)" || (echo "Set FTP_HOST, FTP_USER and FTP_PASSWORD (see Makefile)" && exit 1)
	lftp -u "$(FTP_USER),$(FTP_PASSWORD)" "$(FTP_HOST)" -e "\
		set ssl:verify-certificate yes; \
		mirror --reverse --delete --verbose --parallel=4 public/ $(FTP_REMOTE_DIR)/; \
		bye"
