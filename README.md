# Compiler and Lexical Analyzer for Java

Compiler construction coursework project. I built a lexical analyzer and parser
for a restricted subset of Java using **Flex** (lexer generator) and **Bison**
(parser generator), the classic Lex/Yacc-style toolchain.

## What's in here

- `Flex_Code.l` - the lexer. Defines all the tokens it recognizes (keywords,
  operators, identifiers, numbers, etc.) as regular expressions.
- `Bison_Code.y` - the parser. Defines the grammar rules for what counts as a
  valid program in this Java subset, built on top of the tokens from the lexer.
- `Context Free Grammar and Code.pdf` - my notes on the context-free grammar I
  designed before writing the Bison rules.

## What it can actually parse

This isn't a full Java compiler - it's a subset built for the assignment. Looking
at the grammar, it supports:

- `package` and `import` statements
- Class declarations, with `extends`/`implements`, and access modifiers
  (`public`/`private`/`protected`)
- Interface declarations
- A `public static void main(String[] args)` method signature
- Field declarations with simple types (`int`, `char`, `float`, `String`) and
  array declarations for `int[]`, `float[]`, and `String[]`
- Basic statements: assignment, `if`/`else`, `while`, `for`
- Arithmetic (`+ - * / %`) and relational (`== <= >= < > !=`) expressions
- `try`/`catch`/`finally` with three specific exception types
  (`ArithmeticException`, `ArrayIndexOutOfBoundsException`,
  `NullPointerException`)

If a program matches the grammar, the parser prints `Valid JAVA Snippet!` and
exits successfully. If it doesn't match, Bison reports a parse error.

One grammar quirk worth knowing if you're testing this: simple-type fields have
to be declared and assigned separately (`int x; x = 5;`), since the grammar
doesn't have a rule for a simple-type declaration with an initializer on the same
line (`int x = 5;` will fail). Array/object declarations do support the
initializer form (`Integer x = new Integer[5];`), since those have their own
grammar rule.

## How it works

1. **Flex** reads the input character by character and groups it into tokens
   (e.g. seeing `class` returns a `CLASS` token, seeing `123` returns a `NUMBER`
   token with the value attached).
2. **Bison** takes that stream of tokens and checks whether it matches the
   grammar rules I defined - basically checking "does this sequence of tokens
   form a valid class, method, statement, etc."

## Building it

You need `flex` and `bison` installed (both come standard on most Linux setups,
or via Homebrew on Mac: `brew install flex bison`).

```bash
bison -d Bison_Code.y -o Java.tab.c
flex Flex_Code.l
gcc Java.tab.c lex.yy.c -o java_parser
./java_parser
```

(If `gcc` complains about a missing `fl` library, it's safe to drop `-lfl` -
this lexer defines its own `yywrap()`, so it doesn't need the Flex runtime
library.)

Then type (or pipe in) a Java-like snippet and press Ctrl+D (or Ctrl+Z on
Windows) to signal end of input.

## Notes

- This was built as an exercise in how lexers and parsers actually work
  underneath a real compiler, not as a usable Java parser - a lot of valid Java
  syntax (lambdas, generics, annotations, most of the standard library types,
  etc.) isn't covered.
- Error messages from Bison are generic (`Error: syntax error`) rather than
  pointing to a specific line/column, since I didn't add custom error recovery.
- Bison reports a bunch of shift/reduce and reduce/reduce conflicts when you
  build the grammar. That's expected for a grammar this size written by hand
  without carefully disambiguating every rule (the classic dangling-`else`
  ambiguity is one example) - Bison resolves them with its default rules, and
  the parser still works correctly on the snippets I tested, but a cleaner
  grammar would get rid of those warnings.
