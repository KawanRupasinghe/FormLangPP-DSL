<<<<<<< HEAD
# FormLangPP-DSL
Domain-Specific Language using Flex &amp; Bison for automated HTML form generation.
=======
# FormLangPP – HTML Form Generator using Lex and Yacc

**FormLangPP** is a domain-specific language (DSL) for defining structured HTML forms. This compiler project uses **Lex** (Flex) and **Yacc** (Bison) to parse form specifications and generate complete, styled HTML output with basic client-side validation.

> 👤 **Name**: P W K W Rupasinghe  
> 🆔 **IT Number**: IT23283312

# Demo Video Link

https://youtu.be/ahkRoUjaPgY?si=W3SiBQtBo8Pk-F7w

---

## Project Structure

├── lexer.l # Lex file: token definitions
├── parser.y # Yacc file: grammar rules
├── types.h # Structs for attributes and expressions
├── header.h # Shared declarations for parser and lexer
├── formstyles.css # CSS styles for generated HTML
├── test.form # Sample form input (FormLangPP syntax)
├── output.html # Generated HTML output
├── Makefile # Build script
├── README.md # This file

├── Docs
│ ├── grammar.pdf # BNF/EBNF grammar description
│ ├── Sample Inputs for example.form # FormLangPP input examples
│ └── Demo Video Link.pdf # Contains demo video link

└── Additional Sample Forms

## Dependencies

- **Flex** – lexical analyzer generator
- **Bison** – parser generator
- **GCC** – C compiler
- **Make**

### Installation

# Ubuntu / Debian

sudo apt install flex bison gcc
make

# macOS (with Homebrew)

brew install flex bison gcc
make
⚙️ How to Compile and Run

1. Build the Compiler
   Make

2. Generate HTML from a FormLangPP File
   ./formgen < test.form

This will generate an output.html file.

3. View the Form
   Open the generated HTML in your browser:

open output.html # macOS
xdg-open output.html # Linux
>>>>>>> 579a7f2 (Initial commit: FormLangPP DSL for HTML form generation)
