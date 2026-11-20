# SynEdit Pascal token dispatch

The pinned lexer recognizes numeric, string, delimiter, whitespace and other
Pascal tokens. The proof ties each handler to its stored Delphi method pointer
and the class constructor's original table initializer. The original initializer remains retained. Editor behavior
and source-edit tests remain pending.
