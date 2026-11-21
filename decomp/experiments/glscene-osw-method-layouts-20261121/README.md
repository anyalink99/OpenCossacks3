# GLScene method layouts and OSW dispatch

This batch restores the behaviour and effect name paths, inertia assignment, particle color formatting, and destructor paths from original Delphi Pascal. It checks packed class ancestry, instance fields used by each supported prefix, dynamic method selectors for GetNamePath, and inherited destructor VMT slots.

From the repository root, rerun the proof with the configured recovery Python.

    python decomp/experiments/glscene-osw-method-layouts-20261121/verify.py

The normal mixed build installs the proved bodies through the manifest. Native class storage and unproved engine methods remain native. Changes to the bodies need a fresh proof or placement. Source-edit build and runtime behavior checks are pending.
