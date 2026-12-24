FROM debian:bookworm

ARG osv_scanner_VERSION
ARG BUILD_VERSION
ARG FULL_VERSION
ARG ARCH
ARG osv_scanner_RELEASE

RUN mkdir -p /output/usr/bin
RUN mkdir -p /output/usr/share/doc/osv-scanner
RUN mkdir -p /output/DEBIAN

# osv-scanner has no self-updater and ships no shell completions or man page;
# the binary goes straight into /usr/bin.
COPY ${osv_scanner_RELEASE}/osv-scanner /output/usr/bin/osv-scanner

COPY output/DEBIAN/control /output/DEBIAN/
COPY output/DEBIAN/postinst /output/DEBIAN/postinst
COPY output/copyright /output/usr/share/doc/osv-scanner/
COPY output/changelog.Debian /output/usr/share/doc/osv-scanner/
COPY output/README.md /output/usr/share/doc/osv-scanner/

# COPY keeps the host's file modes; normalise them (a 002 umask would leave
# group-writable files), then restore the executables.
RUN chmod -R u=rwX,go=rX /output \
 && chmod 755 /output/usr/bin/osv-scanner /output/DEBIAN/postinst

RUN sed -i "s/FULL_VERSION/$FULL_VERSION/" /output/usr/share/doc/osv-scanner/changelog.Debian
RUN sed -i "s/osv_scanner_VERSION/$osv_scanner_VERSION/" /output/DEBIAN/control
RUN sed -i "s/BUILD_VERSION/$BUILD_VERSION/" /output/DEBIAN/control
RUN sed -i "s/SUPPORTED_ARCHITECTURES/$ARCH/" /output/DEBIAN/control

RUN dpkg-deb -Zxz --build /output /osv-scanner_${FULL_VERSION}.deb
