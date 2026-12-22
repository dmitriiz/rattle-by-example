# 01 · Hello, world!

This program prints one line to standard output.

## Source

[View src/main.rt](src/main.rt)

```rust
fn main() {
    std::println!("Hello, world!");
}
```

## How it works

- `fn` defines a function. Execution starts in `main`. The empty parentheses
  mean it takes no arguments.
- The braces enclose the body of the function.
- `std::println!` calls a macro from the standard library. The `!` marks
  a macro call. It prints the text between the quotes followed by a newline.
- The semicolon ends the statement.

## Run it

From the [repository root](../../), with Docker running, execute

```sh
./run.sh 01-hello-world
```

## Expected output

```text
Hello, world!
```

## Try it

Add a second `std::println!` call inside `main` with a greeting of your own.
Run the example again. Each greeting should appear on a separate line.
