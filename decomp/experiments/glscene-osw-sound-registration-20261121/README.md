# GLScene and OSW sound registrations

The Delphi probe recompiles the sound registration wrapper, the sound format list getter and insertion method, and the sound library search and destructor. The native roots are the WAV and MP3 registrations at unit startup and the independently named sound source getter and sound library constructor. The record check covers its entire 16-byte layout and both managed string slots.

    python decomp/experiments/glscene-osw-sound-registration-20261121/verify.py

The recovery manifest installs the verified source bodies. The native class storage, registries, audio loaders, and remaining calls keep their present addresses. Source-edit and runtime validation are pending.
