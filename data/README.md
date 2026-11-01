# Telemetry data files

Each `data/*.json` file describes a product's telemetry channels and available opt-out methods. The [JSON Schema](../schema/toptout.schema.json) is the authoritative reference for the format, supported targets, and field semantics. See [Contributing](../.github/CONTRIBUTING.md) for development setup and the complete build workflow.

## Getting started

1. Find an existing definition with a similar control and use it as a starting point.
2. Add or update the telemetry channels and opt-out methods, linking to upstream documentation that supports their behavior and version applicability.
3. Use editor validation and the schema's field descriptions to check the JSON.
4. Format and validate the changes using the commands below.

These real definitions illustrate common pattern:

| Definition | Demonstrates |
| --- | --- |
| [`accessmap.json`](accessmap.json) | Simple environment variable |
| [`aerospike.json`](aerospike.json) | Command and INI configuration |
| [`chef-workstation.json`](chef-workstation.json) | Multiple channels, environment variables, and TOML |
| [`firefox.json`](firefox.json) | Windows registry and multiple target types |
| [`brave.json`](brave.json) | Manual instructions (`noop`) |

## IDE support

Open the repository root in [Visual Studio Code](https://code.visualstudio.com/). The checked-in `.vscode/settings.json` associates `data/*.json` with the local schema, providing JSON validation, autocomplete, and property descriptions on hover.

The workspace also includes [snippets](../.vscode/toptout.code-snippets). In a JSON file, type a prefix and select the suggestion (or use Ctrl+Space):

- `topt-def` — start a product definition.
- `topt-telem-chan` — add a telemetry channel.
- `topt-telem-tgt-*` — add a target such as `env`, `exec`, `registry`, or a configuration file.

Snippets provide starting points, not guarantees of validity. Check the resulting values against the schema and upstream evidence.

<p align="center">
  <img src="https://raw.githubusercontent.com/beatcracker/toptout/master/media/vscode.png">
</p>

## Formatting and validation

Run from the repository root:

```sh
mise run fmt
mise run check
```

`fmt` formats maintained files; `check` runs formatting, linting, and build tests. For targeted checks, use:

```sh
pwsh -NoProfile -File ./build.ps1 fmt-data-order
pwsh -NoProfile -File ./build.ps1 test-data
```

JSON object properties follow their declaration order in the schema. The formatter reorders properties but preserves array order.
