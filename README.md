# tree-sitter-commonlisp

Tree-sitter grammar for Common Lisp source files. It parses the structure of
forms and reader syntax, and includes highlight queries for editors.

## Features

- Lists, dotted pairs, vectors, symbols, package-qualified names, and keywords
- Integers, ratios, floating point numbers, and radix literals
- Strings, escapes, character literals, and escaped symbols
- Quote, function quote, quasiquote, unquote, and unquote-splicing
- Line comments and nested `#| ... |#` block comments
- Reader conditionals, pathname literals, arrays, structures, complex
  numbers, bit vectors, and other common dispatch macros
- Highlight captures in `queries/highlights.scm`

The grammar describes reader-level syntax; it does not resolve packages,
macroexpand forms, or validate Common Lisp semantics. Reader dispatch syntax
that varies by implementation is parsed conservatively as a dispatch form.

## Install the CLI

Node.js 18 or newer is required. Install the pinned Tree-sitter CLI:

```sh
npm ci
```

To regenerate the checked-in parser after changing `grammar.js`:

```sh
npm run generate
```

## Test and parse

Run the corpus tests, including the feature-dense stress program:

```sh
npm test
```

Parse a source file and print its syntax tree:

```sh
npm run parse -- path/to/file.lisp
```

The tests are in `test/corpus/`. `stress.txt` exercises the program-sized
example, including macros, conditions, structures, loops, reader macros,
radix and complex numbers, character literals, escaped symbols, and nested
comments. Its original runnable version is in the parent project's
`examples/stress.lisp` when using this grammar from the development workspace.

## Editor integration

The grammar scope is `source.lisp`; recognized extensions are `.lisp`, `.lsp`,
`.cl`, and `.asd`. Zed can use this repository as a grammar source. Other
Tree-sitter clients can load the generated parser from `src/` and use
`queries/highlights.scm`.

## License and author

MIT. Copyright (c) 2026 Daniil Kanelsky <daniil.kanelsky@gmail.com>.
