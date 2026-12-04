# Changelog

## mdrb 0.0.10

- The package has a logo: the peaks of the `metabodeconplus` logo in
  rust colors.

## mdrb 0.0.9

- The documentation now refers to `metabodeconplus`, the successor of
  the archived `metabodecon` package. The examples in `README.md` and
  `CONTRIBUTE.md` were updated and run against it.

## mdrb 0.0.8

- Updated the Rust bindings from `extendr-api` 0.7.1 to 0.9.0, which no
  longer calls the non-API entry points of R (`BODY`, `CLOENV`,
  `DATAPTR`, `ENCLOS`, `FORMALS`, `R_NamespaceRegistry`,
  `Rf_findVarInFrame`) that `R CMD check` warns about. The deconvolution
  code and the R interface are unchanged, and all results are identical
  to the previous version.

- The static Rust library is removed after linking, so that
  `R CMD check` no longer warns about `abort`, `exit` and `_exit` from
  the Rust standard library.

## mdrb 0.0.6

- Fixed the build on Windows with Rust 1.100 and newer, which failed at
  link time with `undefined reference to WaitOnAddress`. The library
  `synchronization` is now linked as well.

## mdrb 0.0.1

- No changes except bump to version 0.0.1 (to comply with semantic
  versioning).

## mdrb 0.0.0.9004

- Improved formatting of README.md and NEWS.md.

## mdrb 0.0.0.9003

- Added pkgdown site.

## mdrb 0.0.0.9002

- Initial version.
