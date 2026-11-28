1. Introduction

   SMUP stands for Stack MarkUP. A minimal, stack-based inline markup language
   designed for a single purpose: transcribing the ALGOL 68 report.

   Why stack-based? Because the functions for manipulating lists in Lisp like
   'push'('pop') inserts(deletes) elements precedely.

2. Syntax

2.1. Block syntax

   - Title: ^[0-9A-Z]+\.([0-9A-Z]+\.)*? .*\n$
   - Paragraph: ^[ ]{3}.*?\n\n$ (a paragraph ends with 2 newlines)
   - Pre-text: ^[ ]{6}.*?\n\n$ (a pre-text ends with 2 newlines)

2.2. Inline markup syntax

   SMUP's inline markup syntax is quite easy:

      <<prop1, prop2, ...: text>>

   - '<<' starts a new stack frame.
   - 'prop' means a property like 'b' for bold, 'i' for italic, etc.
   - ',' pushes the 'prop' before the comma.
   - ':' stops pushing.
   - 'text' is any plain text.
   - '>>' pops all the properties.

   As you can see, it is easy to generate the html structures from the SMUP
   language. And of course, you can't embed a SMUP inline expression in the
   'text' part, it is illegally. That's not an issue. That's why it is
   designed -- I don't like processing with the nested structures.

3. Markups

3.1. Markup for reference

   <<ref/label:text>> and <<see:label>>.

3.2. Markup for include files

   <<include:/path/to/file>>
