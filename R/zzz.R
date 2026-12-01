#' @noRd
#' @title Check whether the Rust library is part of this build
#' @description
#' On platforms where the Rust library cannot be built (Windows on arm64 and
#' WebAssembly), mdrb is built with a stand-in that registers no routines. This
#' function returns `FALSE` for such a build.
has_rust_library <- function() {
    ns <- asNamespace("mdrb")
    exists("wrap__Deconvoluter__new", envir = ns, inherits = FALSE)
}

#' @noRd
#' @title Make a build without the Rust library fail with a clear message
#' @description
#' In a build without the Rust library, every method is replaced by a function
#' that stops with a clear message, instead of failing with a missing symbol.
.onLoad <- function(libname, pkgname) {
    if (has_rust_library()) return(invisible())
    ns <- asNamespace(pkgname)
    not_supported <- function(...) stop(
        "mdrb was built without its Rust library, because this platform (",
        R.version$platform, ") is not supported.",
        call. = FALSE
    )
    for (class in c("Deconvoluter", "Deconvolution", "Lorentzian", "Spectrum")) {
        env <- get(class, envir = ns)
        for (method in ls(env)) assign(method, not_supported, envir = env)
    }
    invisible()
}
