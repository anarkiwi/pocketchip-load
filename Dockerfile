FROM debian:trixie AS deps
RUN apt-get update && apt-get install -y --no-install-recommends build-essential debhelper
FROM deps AS package
WORKDIR /build/pocketchip-load
COPY pocketchip-load/ ./
RUN dpkg-buildpackage -b -us -uc
FROM debian:trixie AS test
COPY --from=package /build/*.deb /build/
RUN dpkg-deb -x /build/*.deb / && test -x /usr/sbin/pocketchip-load
COPY tests/ /tests/
RUN timeout 5 sh /tests/keymap.sh /usr/sbin/pocketchip-load
