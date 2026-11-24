# Names resolved from the Steam wrapper DLL

The game's Steam loader passes 485 named exports to Windows `GetProcAddress` and stores the returned callbacks. [steamwrap.def](steamwrap.def) declares the public names and ordinals from the separately shipped `steamwrap.dll`. Its SHA-256 is `4c6357a404a1ed68fa3bde8f216ef3808c1a65af2c1557c52d26917edb8bd258`. The initial verifier checks each declaration against the provider's PE export directory. The DLL remains an external dependency for the corresponding Steam operations.

The verifier decodes native instructions from the first indexed chunk of the loader at `006ED1F0`. Each entry loads a relocated name address, calls the resolver at `006ED1E0`, and stores the result in its own relocated writable slot. The resolver dispatches to the PE import for `kernel32.GetProcAddress`. The original loader implementation and callback slots remain native. The 485 source-described PAnsiChar objects own 16,063 bytes, including terminators. Alignment and the callback slots are outside the credited intervals.

The two assembly chunks retain the preceding script-declaration producers. Their generated replacements split the opaque reads at each new field and assemble the declared characters. One name crosses a 64 KiB chunk boundary. The verifier regenerates both chunks and checks that their assemblies restore the complete baseline chunks after all export name bytes are inverted in a private opaque file. Changing one emitted character in each chunk must change that chunk's output.

Run from the repository root, with the Python environment for recovery:

```powershell
$exp = 'decomp/experiments/steamwrap-export-storage-20261124'
python "$exp/verify.py"
python "$exp/verify.py" --dll 'C:/Program Files (x86)/Steam/steamapps/common/Cossacks 3/steamwrap.dll'
```

The first command checks the certified declarations and preserved provider attestation. The second rechecks the installed provider. The normal mixed build assembles the two installed producers without reading the provider DLL. The experiment demonstrates a changed character at the chunk level. A full EXE containing a deliberate export-name edit and its effect in a running game remain pending.
