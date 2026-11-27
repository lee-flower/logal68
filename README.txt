logal68
=======

   logal68 is a hand-typed, line-by-line transcription of
   the Draft Report on ALGOL 68 (MR 93).

   This is not an OCR pass, nor a retypeset edition.

   The goal is to produce a clean, HTML-readable version.

   For the original scanned version:
   [https://algol68-lang.org/docs/algol68-draft-report.pdf]

   The source file is in the directory 'chapters/'

SMUP
----

   SMUP stands for "Stack MarkUP" language. A markup language created
   for transcribing MR 93. The source code of the parser and the introduction
   of its syntax is in the directory 'smup/'. The parser is easy to fail for any
   unexpected cases, so be careful.

LICENSE
=======

   The source of the document ('.smup') is licensed under the CC0 1.0, and the
   source of the SMUP parser ('.lisp') is licensed under the MIT.
