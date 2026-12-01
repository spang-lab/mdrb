# mdrb 0.0.7

- On Windows arm64 and WebAssembly, where the Rust library cannot be built, mdrb is now built with a stand-in.
  The package installs and loads there, but every method stops with an error saying that the platform is not supported.

# mdrb 0.0.6

- Fixed the build on Windows with Rust 1.100 and newer, which failed at link time with `undefined reference to WaitOnAddress`.
  The library `synchronization` is now linked as well.

# mdrb 0.0.1

- No changes except bump to version 0.0.1 (to comply with semantic versioning).

# mdrb 0.0.0.9004

- Improved formatting of README.md and NEWS.md.

# mdrb 0.0.0.9003

- Added pkgdown site.

# mdrb 0.0.0.9002

- Initial version.
