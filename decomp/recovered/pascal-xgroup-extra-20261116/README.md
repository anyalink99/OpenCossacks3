# XGroup direction and collection source

The Pascal layer implements delay cancellation, area/action list clearing,
collecting index clamp, and historical or current direction selection. The
direction helpers convert a historical angle by adding the native 180 degree
Single literal before invoking the native vector helper. Both methods use
separate typed constants, matching the two native literal sites.

All class declarations are partial borrowed native views. The abstract slots
only preserve native `Clear` VMT offsets for two list classes. They are not
constructible source objects. Native player, list storage, history and vector
functions remain dependencies; those anchors receive no source credit.

Run `python decomp/experiments/xgroup-extra-20261116/verify.py`, then use the
full EXE canonical cache and image comparison in `CONTRIBUTING.md`. An edited
EXE behavior demonstration is pending. Supported edits concern these six
methods; object ownership, list VMTs and history data are not yet editable.
