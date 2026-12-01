#include "../include/tat.h"

#if defined(TAT_IMPLEMENTATION) && !defined(TAT_IMPLEMENTATION_INCLUDED)
#define TAT_IMPLEMENTATION_INCLUDED

#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wmissing-field-initializers"
#pragma GCC diagnostic ignored "-Wunused-parameter"
#pragma GCC diagnostic ignored "-Wempty-body"
#pragma GCC diagnostic ignored "-Wsign-compare"
#pragma GCC diagnostic ignored "-Wold-style-declaration"
#pragma GCC diagnostic ignored "-Wimplicit-fallthrough"

/* libvterm implementation */
#include "encoding.c"
#include "keyboard.c"
#include "mouse.c"
#include "parser.c"
#include "pen.c"
#include "screen.c"
#include "state.c"
#include "unicode.c"
#include "vterm.c"

#pragma GCC diagnostic pop

/* tat implementation */
#include "../lib/tat.c"

#endif /* TAT_IMPLEMENTATION */
