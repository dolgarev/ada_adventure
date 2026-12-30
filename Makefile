IMAGE ?= ada-adventure-gnat
DOCKER ?= docker
HOST_UID := $(shell id -u)
HOST_GID := $(shell id -g)

DOCKER_RUN = $(DOCKER) run --rm \
	--user $(HOST_UID):$(HOST_GID) \
	-e HOME=/tmp \
	-v "$(CURDIR)":/src \
	-w /src \
	$(IMAGE)

.PHONY: build image run clean

image:
	$(DOCKER) build -t $(IMAGE) .

build: image
	mkdir -p dest
	$(DOCKER_RUN) gprbuild -P ada_adventure.gpr

run: build
	$(DOCKER_RUN) -it ./dest/main

clean:
	rm -rf dest
