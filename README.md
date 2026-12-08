# Bottlebrush

Bottlebrush is a small programming language I'm building in Go to find out how languages actually work. It has a lexer, a parser, and a tree-walking interpreter.

## A taste

```
i := 1
for i <= 20 start
  if i % 15 == 0 start
    say("FizzBuzz")
  elif i % 3 == 0 start
    say("Fizz")
  elif i % 5 == 0 start
    say("Buzz")
  else
    say(i)
  end
  i = i + 1
end
```

There are more in [`examples/`](examples): hello world, variables, loops, lists, functions.

## Getting started

You'll need Go 1.19 or newer and git.

### Quick install

```sh
curl -fsSL https://raw.githubusercontent.com/NickDeChip/bottlebrush/main/install.sh | sh
```

This builds Bottlebrush from source and puts `bottlebrush` in `~/.local/bin` (set `BOTTLEBRUSH_INSTALL_DIR` to change that). If that folder isn't on your `PATH`, the script tells you what to add.

### Build it yourself

```sh
git clone https://github.com/NickDeChip/bottlebrush.git
cd bottlebrush
go build -o bottlebrush ./cmd/bottlebrush
```

Then either run a file:

```sh
./bottlebrush examples/hello-world.botb
./bottlebrush examples/fizzbuzz.botb
```

or start the REPL by running it with no arguments:

```sh
./bottlebrush
```

Lines in the REPL can be continued by ending them with `\`.

To run the tests:

```sh
go test ./...
```

## The language

### Variables and constants

`:=` declares a variable, `::` declares a constant, and `=` reassigns a variable.

```
name := "Bottlebrush"
pi :: 3.14159

name = "Bottlebrush 2"   // fine
pi = 3                   // error: pi is a constant
```

Declaring the same name twice, or assigning to something you never declared, is an error.

### Types

Integers, floats, strings, booleans and lists.

```
42
69.69
"hello"
true
[1, 2, 3]
```

### Operators

`+ - * / %`, comparisons (`== != < > <= >=`), `!`, and the words `and` / `or`.

### Blocks

Blocks open with `start` and close with `end`. There are no curly braces.

### Conditionals

```
if x > 10 start
  say("big")
elif x > 5 start
  say("medium")
else
  say("small")
end
```

### Loops

`for` takes a condition. `break` and `continue` work as you'd expect.

```
i := 0
for i < 10 start
  i = i + 1
  if i == 5 start
    continue
  end
  say(i)
end
```

### Functions

```
add := fn(a, b) start
  return a + b
end

say(add(2, 3))
```

### Lists

```
things := ["a", "b", "c"]
say(things[1])
things[0] = "z"
```

### Built-ins

| Name | What it does |
| ---- | ------------ |
| `say(...)` | Prints its arguments, then a newline |
| `len(s)` | Length of a string |

## How it's put together

```
cmd/bottlebrush   the entry point (REPL or run a file)
pkg/lexer         source text -> tokens
pkg/parser        tokens -> AST
pkg/ast           the syntax tree nodes
pkg/evaluator     tree-walking interpreter (files and the REPL)
pkg/object        runtime values
pkg/repl          the interactive prompt
```

## Status

Early days. Things I know are missing or rough:

- Not many built-ins
- Error messages could be friendlier
- No module or import system
