# OSW binary reader string entry points

The recovery manifest installs the ANSI and wide string readers from the original Delphi PersistentClasses unit. The proof binds the ReadString virtual slot, the stream wrapper layout, the string helper call targets, and the separate UTF-8 conversion data. The two installed bodies preserve the original control flow and relocation widths.

    python decomp/experiments/glscene-osw-filer-string-20261121/verify.py

The reader keeps the native stream, conversion helper and raising path at their current addresses. A source-edit build and runtime behavior verification are pending.
