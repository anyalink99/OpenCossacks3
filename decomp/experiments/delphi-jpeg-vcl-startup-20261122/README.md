# Delphi JPEG Registration and Unregistration

Installed 211 unique bytes outside the historical index from [editable JPEG unit](../../recovered/pascal-fast-script-98aa/jpeg.pas). Initialization computes the format from device color depth and registers `jpeg` and `jpg` extensions with `TPicture`. Finalization unregisters `TJPEGImage`.

[Proof](proof.json) pins paired Delphi startup slots, named MAP entries, original `InitDefaults` declaration, and its detailed MAP lines. Verified `TJPEGImage` and `TPicture` classes, JPEG string resource, both extensions, full CFG, ABI, and exact relocation replay. String and class sources remain managed by their existing owners.

To reproduce, run `verify.py` under an active guarded run with the [two intervals](cases.json). Test edits in a separate clone after updating the proof and [building a mixed EXE](../../recovered/README.md), opening owned JPEG files with both extensions and checking shutdown. Source editing and in-game execution remain pending.
