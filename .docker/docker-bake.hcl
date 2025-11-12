variable "IMAGE" {
  type = string
}

variable "IMAGE_TAG" {
  type = string
}

target "_common" {
  tags = [
    "${IMAGE}:${IMAGE_TAG}"
  ]
}

target "base" {
  dockerfile = "cwd://.docker/Dockerfile"
  target     = "base"
  
  args = {
    BASE_IMAGE = "python:3.14-trixie"
  }
}

target "base-slim" {
  dockerfile = "cwd://.docker/Dockerfile"
  target     = "base"

  args = {
    BASE_IMAGE = "python:3.14-slim-trixie"
  }
}

target "build-base" {
  dockerfile = "cwd://.docker/Dockerfile"
  target     = "build"

  contexts = {
    base = "target:base"
  }
}

target "build" {
  inherits   = ["_common"]
  dockerfile = "cwd://Dockerfile.build"

  contexts = {
    base = "target:build-base"
  }
}

target "package-base" {
  dockerfile = "cwd://.docker/Dockerfile"
  target     = "package"

  contexts = {
    base      = "target:base"
    base-slim = "target:base-slim"
  }
}

target "package" {
  inherits = ["_common"]
  dockerfile = "cwd://Dockerfile.package"
  
  contexts = {
    base      = "target:package-base"
  }
} 

group "default" {
  targets = ["build"]
}
