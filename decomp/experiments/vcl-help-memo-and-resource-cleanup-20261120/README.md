# VCL help, memo and resource cleanup

The source layer restores WinHelp topic formatting, memo text normalization,
bitmap resource cleanup, and short typed control helpers. The verifier
checks the paired AnsiString and PChar argument ABIs, the initialized
bitmap array, and the complete Pascal replay of the installed methods.

WinHelp, the line-break and resource helpers, and the underlying VCL state
retain their checked native implementations. Source-edit and runtime
behavior tests remain pending.
