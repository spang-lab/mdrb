// Stand-in for the Rust library on platforms where it cannot be built
// (Windows on arm64 and WebAssembly). It registers no routines, so the package
// installs and loads, but every method stops with an error (see R/zzz.R).

#include <R.h>
#include <R_ext/Rdynload.h>

void R_init_mdrb_extendr(DllInfo *dll) {
    R_registerRoutines(dll, NULL, NULL, NULL, NULL);
    R_useDynamicSymbols(dll, FALSE);
}
