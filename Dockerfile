FROM alpine:3.24.4 AS build
WORKDIR /build
RUN wget -q https://ziglang.org/download/0.17.0/zig-x86_64-linux-0.17.0.tar.xz -O zig.tar.xz \
    && echo "1cbe9df9f27e6b78d14ccbca43b6703a404ef79ef1c463de901d7f088d4e2026  zig.tar.xz" | sha256sum -c - \
    && tar -xf zig.tar.xz && mv zig-x86_64-linux-0.17.0 /opt/zig
ENV PATH="/opt/zig:${PATH}"
COPY build.zig build.zig.zon ./
RUN zig build --fetch
RUN zig build zx -- version
COPY app/ ./app/
RUN zig build zx -- build --release=safe
RUN zig build zx -- bundle

FROM alpine:3.24.4
WORKDIR /app
COPY --from=build /build/bundle/ /app/
ENV HOST=0.0.0.0
EXPOSE 8080
ENTRYPOINT ["/app/ziex_app"]
