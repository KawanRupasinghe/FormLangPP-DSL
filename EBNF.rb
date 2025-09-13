FormLang++: EBNF Grammar Specification

SE2062 - Programming Paradigms

IT23283312 – P W K W Rupasinghe


Form Structure
program ::= "form" IDENTIFIER "{" meta_section? section+ validation_section? "}"


Metadata Section
meta_section ::= "meta" meta_entry+
meta_entry   ::= IDENTIFIER "=" STRING ";"

Sections and Fields
section      ::= "section" IDENTIFIER "{" field+ "}"
field        ::= "field" IDENTIFIER ":" field_type attribute_list? ";"

Field Types
field_type ::= TEXT
             | TEXTAREA
             | NUMBER_T
             | EMAIL
             | DATE
             | CHECKBOX
             | DROPDOWN
             | RADIO
             | PASSWORD
             | FILE_T


Field Attributes
attribute_list ::= attribute+
attribute ::= "required"
            | "default" "=" value
            | "options" "=" "[" value_list "]"
            | IDENTIFIER "=" value

Values
value ::= STRING | NUMBER | BOOLEAN | "[" value_list "]"
value_list ::= value ("," value)*

Validation
validation_section ::= "validate" "{" validation_rule+ "}"
validation_rule ::= "if" expression "{" "error" STRING ";" "}"

expression ::= IDENTIFIER comparator value
comparator ::= "<" | ">" | "<=" | ">=" | "==" | "!="



