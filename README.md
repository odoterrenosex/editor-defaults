# editor-defaults

Editor defaults for mixed-language repositories. The entry point is `.editorconfig`: it defines base whitespace rules and per-language overrides for Python, Go, Rust, TypeScript, JSON, YAML, shell, Markdown, Solidity, and Makefiles.

## Quick start

Audit the checked-in configuration:

```sh
./scripts/check-defaults.sh .editorconfig
```

Expected output:

```text
checked .editorconfig: 9 sections, base keys present
```

Install the same baseline into another checkout:

```sh
./scripts/apply-defaults.sh ../rpc-gateway
```

```text
wrote ../rpc-gateway/.editorconfig
```

## How it works

The `.editorconfig` file is the source of truth. The base section fixes UTF-8, LF line endings, final newlines, and trailing whitespace. Language sections then adjust indentation: four spaces for Python and Rust, tabs for Go and Makefiles, two spaces for TypeScript, JSON, YAML, shell, and Markdown, and four spaces for Solidity.

`scripts/check-defaults.sh` reads a config path and verifies that the required base keys and language sections are present. `scripts/apply-defaults.sh` copies the repository config into a target directory and refuses to overwrite an existing file unless forced.

## Options

`scripts/apply-defaults.sh` accepts:

- `--force` to replace an existing target `.editorconfig`
- `--help` to print usage
- an optional target directory, defaulting to `.`

`scripts/check-defaults.sh` accepts an optional config path, defaulting to `.editorconfig`. It exits with status 2 when the file is missing and status 1 when required rules are absent.

## Examples

Audit a repository before a formatting pass:

```sh
./scripts/check-defaults.sh ../rpc-gateway/.editorconfig
```

Refuse to overwrite a local configuration:

```sh
./scripts/apply-defaults.sh ../rpc-gateway
```

Exit code 3 means the target already has `.editorconfig`; rerun with `--force` after reviewing the diff.

## Project layout

```text
.editorconfig
README.md
LICENSE
scripts/check-defaults.sh
scripts/apply-defaults.sh
tests/run-tests.sh
```

## Development & Tests

Run the shell checks and behavior tests:

```sh
./tests/run-tests.sh
```

The suite exercises config auditing, installation, overwrite refusal, forced replacement, and incomplete-config rejection.

## Limitations & License

The audit checks declared keys and sections; it does not reformat source files or infer language settings from file contents. The installer copies one file and leaves project-specific overrides to the target repository. MIT licensed.
