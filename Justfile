ALPINE_VERSION := '3.22'
VERSION := '4.1.17'
ARCH := 'amd64'
TW_ARCH := if ARCH == "amd64" { 'x64' } else { ARCH }


build:
	podman build \
		--arch {{ARCH}} \
		--build-arg TW_ARCH={{TW_ARCH}} \
		--build-arg TW_VERSION={{VERSION}} \
		--build-arg ALPINE_VERSION={{ALPINE_VERSION}} \
		--manifest docker.io/kevinnlsamuel/tailwindcss:{{VERSION}} \
		.
