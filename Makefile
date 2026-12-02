INCDIRS += -Itat/
INCDIRS += -Ivendor/vterm/include/

SRCDIRS += tests/expect_string
SRCDIRS += tests/send_key
SRCDIRS += tests/start_program

BUILDDIR=build

CC=gcc
OPT=-O0
DEPFLAGS=-MP -MD

CFLAGS += -Wall -Wextra -Werror -g
CFLAGS += -D_GNU_SOURCE
CFLAGS += $(INCDIRS)
CFLAGS += $(OPT)
CFLAGS += $(DEPFLAGS)
CFLAGS += -fsanitize=address

CFILES=$(foreach D, $(SRCDIRS), $(wildcard $(D)/*.c))

TESTS=$(patsubst %.c, $(BUILDDIR)/%, $(CFILES))

.PHONY: clean all amalgamate test compdb $(addsuffix .test, $(TESTS))

all: amalgamate

amalgamate:
	./scripts/amalgamate.sh

test: $(addsuffix .test, $(TESTS))

$(addsuffix .test, $(TESTS)): %.test: %
	./$<

$(BUILDDIR)/%: %.c
	mkdir -p $(@D)
	$(CC) $(CFLAGS) -o $@ $<

clean:
	rm -rf $(BUILDDIR)

compdb:
	@printf '%s\n' $(CFLAGS) > compile_flags.txt
