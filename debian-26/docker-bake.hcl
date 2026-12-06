variable "NODE_VERSION" {
  default = "26.14.0"
}

variable "REPOSITORIES" {
  default = [
    "docker.io/nethost/node",
    "ghcr.io/nethost/node",
    "quay.io/nethost/node",
    "registry.cn-shanghai.aliyuncs.com/nethost/node",
  ]
}

group "default" {
  targets = ["base"]
}

target "slim" {
  context    = "."
  dockerfile = "Dockerfile"
  target     = "runtime"
  platforms  = ["linux/amd64", "linux/arm64"]
  args       = { NODE_VERSION = NODE_VERSION }
  tags = [for repository in REPOSITORIES : "${repository}:${regex("^[0-9]+", NODE_VERSION)}-slim"]
}

target "base" {
  context    = "."
  dockerfile = "Dockerfile.base"
  target     = "runtime"
  platforms  = ["linux/amd64", "linux/arm64"]
  args       = { NODE_VERSION = NODE_VERSION }
  tags = flatten([for repository in REPOSITORIES : [
    "${repository}:${regex("^[0-9]+", NODE_VERSION)}-base",
    "${repository}:${regex("^[0-9]+", NODE_VERSION)}",
  ]])
}
