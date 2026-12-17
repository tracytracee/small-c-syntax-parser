# Small-C Syntax Parser

## Overview

A syntax parser for the Small-C programming language, built using Flex, Bison, and C. The parser reads source code, converts it into tokens, and checks whether those tokens follow the grammar rules of the language.

## Features

- Recognizes variable and function declarations.
- Supports `int`, `float`, and `const` types.
- Supports function parameters.
- Recognizes arithmetic, relational, logical, and bitwise expressions.
- Handles assignment and conditional (ternary) expressions.
- Supports unary minus, logical NOT, increment, and decrement.
- Recognizes `if`, `else`, `while`, `do-while`, and `for` statements.
- Supports `return`, `break`, and `continue`.
- Recognizes `readint`, `writeint`, and `writestring` statements.
- Reports syntax errors in invalid programs.

## Technologies

- C
- Flex (Fast Lexical Analyzer)
- GNU Bison
- GCC
- Linux / Ubuntu

## Project Files

| File | Description |
|---|---|
| `small-c.l` | Flex scanner rules |
| `small-c.y` | Bison grammar and syntax rules |
| `small-c-main.c` | Main parser driver |
| `makefile` | Automates scanner generation, parser generation, and compilation |
| `test.c` | Basic parser test program |
| `feature-tests.c` | Tests multiple language features |

## How It Works

1. Flex reads the source code and identifies tokens.
2. Bison receives the tokens from Flex.
3. Bison checks the tokens against the grammar rules in `small-c.y`.
4. The parser reports recognized structures or displays a syntax error.

## Build Instructions

Install the required tools:

```bash
sudo apt update
sudo apt install gcc flex bison make
```

Build the parser:

```bash
make
```

Run the parser with a source file:

```bash
./small-c test.c
```

Run the feature tests:

```bash
./small-c feature-tests.c
```

## Testing

The parser has been tested with:

- Valid programs containing functions, variables, expressions, and control-flow statements.
- Arithmetic expressions and operator precedence.
- Negative numbers and subtraction.
- Multiple functions and function parameters.
- Invalid programs with missing semicolons.
- Invalid programs with unmatched braces.

The parser accepts valid syntax and reports errors for invalid syntax. It checks syntax only; it does not execute programs or generate machine code.

## Purpose

This project demonstrates lexical analysis, grammar design, syntax parsing, operator precedence, and error detection using Flex and GNU Bison.
