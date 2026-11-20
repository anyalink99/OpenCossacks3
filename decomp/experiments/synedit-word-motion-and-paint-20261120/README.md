# SynEdit word movement and paint

This scope installs editable word movement, bracket matching, paint and
character scanner bodies from the pinned SynEdit sources. The proof starts
at paired virtual dispatch slots, checks actual calls into all four MBCS
scanners, and replays every installed instruction and relocation.

The original SysUtils locale and lead-byte state remain owned by their paired
initializers. The checker uses the existing initialized-storage witnesses.
Other paint dependencies use frozen source or typed native bindings.
Source-edit and runtime behavior tests remain pending.
