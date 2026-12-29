# Blood's toolchain, and the C compiler it builds with. Clang 23.1.6 miscompiles some loops, and Blood
# warns about it, so 22 is preferred while it is installed.
BLOOD ?= $(firstword $(shell command -v blood) $(HOME)/.blood/bin/blood)
BLOOD_CC ?= $(firstword $(wildcard /usr/lib/llvm/22/bin/clang) clang)
export BLOOD_CC
export BLOOD_TOOLCHAIN_AUTO = 0

CC ?= cc
PKGS = libavformat libavcodec libavutil libswresample libswscale
SRC = $(filter-out offsets.blood,$(wildcard *.blood))

tunes: $(SRC) offsets.blood
	$(BLOOD) build -o $@

# where ffmpeg's structs keep their fields, from the headers installed: build again after an ffmpeg update
offsets.blood: tools/offsets.c $(wildcard /usr/include/libavformat/version*.h /usr/include/libavcodec/version*.h)
	$(CC) -Wall $(shell pkg-config --cflags $(PKGS)) -o tools/offsets $<
	tools/offsets > $@.new
	mv $@.new $@
	rm -f tools/offsets

test: offsets.blood
	$(BLOOD) test

BINDIR ?= $(HOME)/.local/bin

# a link, not a copy: tunes keeps its library next to where it really is
install: tunes
	mkdir -p $(BINDIR)
	ln -sf $(CURDIR)/tunes $(BINDIR)/tunes

clean:
	rm -f tunes offsets.blood

.PHONY: test install clean
