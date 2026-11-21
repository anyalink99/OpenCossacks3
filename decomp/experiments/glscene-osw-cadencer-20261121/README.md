# GLScene and OSW cadence dispatch

This batch installs the original Delphi cadencer entry points for subscription, notification, component attachment, and cleanup. The proof checks the published Cadencer, Scene and TimeMultiplier fields, the class VMT and inherited notification slots, and the native callback targets. The TList remains allocated and owned by the same cadencer.

    python decomp/experiments/glscene-osw-cadencer-20261121/verify.py

The mixed manifest installs the verified code. Native scheduler routines and the subscriber removal path retain their existing implementations. Source-edit and runtime checks are pending.
