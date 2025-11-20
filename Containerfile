ARG ALPINE_VERSION
ARG TARGETARCH

FROM alpine:${ALPINE_VERSION} as PROCURE

ARG TW_VERSION
ARG TW_ARCH
WORKDIR /opt/tailwindcss/
ADD \
	https://github.com/tailwindlabs/tailwindcss/releases/download/v${TW_VERSION}/tailwindcss-linux-${TW_ARCH}-musl \
	https://github.com/tailwindlabs/tailwindcss/releases/download/v${TW_VERSION}/sha256sums.txt \
	/opt/tailwindcss/
RUN grep -F "tailwindcss-linux-${TW_ARCH}-musl" sha256sums.txt | sha256sum -sc /dev/stdin

FROM alpine:${ALPINE_VERSION} as BASE

ARG ALPINE_VERSION
ARG TW_VERSION
ARG TW_ARCH

LABEL version "${TW_VERSION}"
LABEL alpine_version "${ALPINE_VERSION}"
LABEL author "Kevin Samuel <developer@kevinnlsamuel.com>"
LABEL homepage "https://github.com/kevinnlsamuel/tailwindcss-docker"

COPY --from=PROCURE --chmod=0755 \
	/opt/tailwindcss/tailwindcss-linux-${TW_ARCH}-musl \
	/usr/local/bin/tailwindcss

RUN apk add --no-cache libstdc++ libgcc

VOLUME /src/
WORKDIR /src/

ENTRYPOINT ["tailwindcss" ]
