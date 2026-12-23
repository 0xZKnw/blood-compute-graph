BLOOD ?= $(HOME)/.blood/bin/blood

.PHONY: all check lint test release-test verify clean

all: verify

check:
	$(BLOOD) check

lint:
	$(BLOOD) lint

test:
	$(BLOOD) test

release-test:
	$(BLOOD) test --release

verify: check lint test release-test

clean:
	rm -rf .blood
