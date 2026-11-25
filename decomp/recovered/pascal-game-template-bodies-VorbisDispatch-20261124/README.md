# Ogg and Vorbis codec loaders

Five Delphi functions load the Ogg, Vorbis, VCEdit, VorbisEnc and VorbisFile Windows libraries and resolve 100 exported entry points by their published names. Each function owns a stored module handle and frees its previous handle before loading the requested file. A successful library load sets the Boolean result even if an individual export is absent. Callers borrow the resolved function pointers while the corresponding module stays loaded.

The Pascal declarations and export lookups can be edited in VorbisDispatch.pas. The module handles, export slots, Windows imports and callers remain native boundaries. Fresh compilation, full control-flow checks and relocation replay establish the baseline for all five functions. The project editing workflow is in CONTRIBUTING.md. Edited gameplay and codec loading in a running game remain pending.
