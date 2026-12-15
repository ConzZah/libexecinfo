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

[ -f "stacktraverse.c" ] && \
[ -f "stacktraverse.h" ] && \
[ -f "execinfo.c" ] && \
[ -f "execinfo.h" ] && \
[ -f "Makefile" ] && \
[ -f "gen.py" ] && \
make clean && make all && $doso make install || exit 1
exit 0
