DOCKER_IMAGE ?= docker-layering-poc
DOCKER_IMAGE_TAG ?= latest
DOCKER_TARGET ?= build

docker:
	IMAGE=$(DOCKER_IMAGE) \
	IMAGE_TAG=$(DOCKER_IMAGE_TAG) \
	docker buildx bake --file .docker/docker-bake.hcl build $(DOCKER_TARGET)
