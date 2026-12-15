#!/usr/bin/env sh

### /// install.sh for libexecinfo // ConzZah ///

#### NOTE: ORIGINAL AUTHOR OF LIBEXECINFO: Maxim Sobolev <sobomax@FreeBSD.org> ####

[ "$(id -u)" = "1000" ] && {
doso="sudo"
[ -f "/etc/alpine-release" ] && \
{ ! command -v sudo >/dev/null && doso="doas" ;}
}

[ -f "/etc/alpine-release" ] && $doso apk add git build-base

[ ! -d ".git" ] && {
git clone "https://github.com/conzzah/libexecinfo"
cd "libexecinfo" || exit 1
}

make && $doso make install || exit 1
exit 0
