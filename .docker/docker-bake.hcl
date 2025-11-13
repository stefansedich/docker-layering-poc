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
  output     = ["type=cacheonly"]
  
  args = {
    PYTHON_IMAGE = "python:3.14-trixie"
  }
}

target "base-slim" {
  dockerfile = "cwd://.docker/Dockerfile"
  target     = "base"
  output     = ["type=cacheonly"]

  args = {
    PYTHON_IMAGE = "python:3.14-slim-trixie"
  }
}

target "build-base" {
  dockerfile = "cwd://.docker/Dockerfile"
  target     = "build"
  output     = ["type=cacheonly"]

  contexts = {
    base = "target:base"
  }
}

target "build" {
  inherits   = ["_common"]
  dockerfile = "cwd://Dockerfile"
  target     = "build"

  contexts = {
    build-base = "target:build-base"
  }
}

target "package-base" {
  dockerfile = "cwd://.docker/Dockerfile"
  target     = "package-stage"
  output     = ["type=cacheonly"]

  contexts = {
    base      = "target:base"
    base-slim = "target:base-slim"
  }
}

target "package-stage" {
  dockerfile = "cwd://Dockerfile"
  target     = "package"
  output     = ["type=cacheonly"]
  
  contexts = {
    build-base   = "target:build"
    package-base = "target:package-base"
  }
}

target "package" {
  inherits   = ["_common"]
  dockerfile = "cwd://.docker/Dockerfile"
  target     = "package"

  contexts = {
    base          = "target:base"
    base-slim     = "target:base-slim"
    package-stage = "target:package-stage"
  }
}

group "default" {
  targets = ["build"]
}
