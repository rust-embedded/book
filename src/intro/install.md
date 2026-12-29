# Installing the tools

This page contains OS-agnostic installation instructions for a few of the tools:

### Rust Toolchain

Install rustup by following the instructions at [https://rustup.rs](https://rustup.rs).

**NOTE** Make sure you have a compiler version equal to or newer than `1.31`. `rustc
-V` should return a date newer than the one shown below.

``` text
$ rustc -V
rustc 1.31.1 (b6c32da9b 2018-12-18)
```

By default, `rustup` installs support for the host platform. To cross-compile
for the STM32F3DISCOVERY board used in this book, add the following target:

```console
rustup target add thumbv7em-none-eabihf
```

For a different Cortex-M board, see the [Arm bare-metal targets] in the
rustc book. Choose the target that matches your processor and floating-point
ABI, then use its name in the command above.

[Arm bare-metal targets]: https://doc.rust-lang.org/rustc/platform-support/arm-none-eabi.html

### `cargo-binutils`

``` text
cargo install cargo-binutils

rustup component add llvm-tools
```
WINDOWS: prerequisite C++ Build Tools for Visual Studio 2019 is installed. https://visualstudio.microsoft.com/thank-you-downloading-visual-studio/?sku=BuildTools&rel=16 
### `cargo-generate`

We'll use this later to generate a project from a template.

``` console
cargo install cargo-generate
```

Note: on some Linux distros (e.g. Ubuntu) you may need to install the packages `libssl-dev` and `pkg-config` prior to installing cargo-generate.

### OS-Specific Instructions

Now follow the instructions specific to the OS you are using:

- [Linux](install/linux.md)
- [Windows](install/windows.md)
- [macOS](install/macos.md)
