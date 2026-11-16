# Classes global loading notifications

Three original Delphi 7 Pascal bodies implement BeginGlobalLoading, EndGlobalLoading and NotifyGlobalLoading. They use the existing per-thread native global-loading state and callback lifetime; thread-local storage, native callbacks and class metadata remain native boundaries. These functions do not establish independent ownership of that state. Source-edit and runtime checks remain pending.

Reproduce exact source, MAP, CFG, ABI, relocation and replay proof with `python tools/recovery.py run --claim CLAIM -- python decomp/experiments/terra-classes-tls-20261116/verify.py`. For a change, rebuild with `python decomp/decomp.py mixed build --project recovered` and exercise component Loaded callbacks and thread-specific loading in an owned environment. This edit and runtime path has not yet been demonstrated.

