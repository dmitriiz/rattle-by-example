# Rattle by Example

Learn [Rattle](https://github.com/anthropics/rattle) one small program at a time.
Each numbered folder in [examples](examples/) contains a runnable program and
a short walkthrough. The examples use the default Rattle dialect.

## Run your first program

Start Docker with support for `linux/amd64` containers. From the repository root, run

```sh
./run.sh 01-hello-world
```

You should see `Hello, world!` on its own line.

The [runner](run.sh) uses the `dmitriiz/rattle` image. Docker pulls it if it
is missing locally. The runner mounts the examples read-only, compiles the
standard library and your program inside the container, then runs the binary.
Docker removes the container when the program exits.

The compiler prints a note about skipped proofs because the runner uses
`rattle build --unproved`. A successful run shows what the program does for
that run. It gives no formal guarantees about the code.

## Examples

| Example | What you'll learn | Source |
| --- | --- | --- |
| [01 · Hello, world!](examples/01-hello-world/) | Where execution starts and how to print a line | [main.rt](examples/01-hello-world/src/main.rt) |

## Editing in Zed

Open the repository root in Zed. The [project settings](.zed/settings.json)
use Rust syntax highlighting for `.rt` files. Rattle-specific syntax may look
different. The Rust language server and format-on-save are disabled for Rust
mode in this workspace.

## Further reading

- [A guide to Rattle](https://github.com/anthropics/rattle/blob/main/rattle/docs/GUIDE.md) introduces the language and its contracts.
- [Rattle reference](https://github.com/anthropics/rattle/blob/main/rattle/docs/REFERENCE.md) covers the language rules in detail.
- [AnTT primer](https://github.com/anthropics/rattle/blob/main/antt/docs/primer.md) introduces the language used to write contracts and proofs.

## License

[MIT](LICENSE)
