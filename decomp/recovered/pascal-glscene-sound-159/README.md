# GLScene Sound Samples and WaveOut

This layer installs 12 original Delphi bodies from the June 2004 GLScene archive for 562 indexed bytes. The source covers the sampling format, collection creation and sample lookup, sound file construction, collection assignment, and the sampling overload of WaveOut playback.

The sampling code uses the game class's published frequency, channel count and bit-depth fields. The sound library assignment uses the published Samples field and its native virtual dispatch. The historical sound sample has a smaller instance extent. The collection constructor passes the native item metaclass, and sample lookup borrows only the independently identified Name field. The native class allocates its own samples.

WaveOut playback retains the native WinMM imports. Its retained completion callback matches the original Pascal callback through its full control flow, WinMM import identity and five-argument stdcall cleanup. The imports, callback, base class constructors and remaining sound state are native boundaries. Sound-emitter state, scene ownership and OpenAL playback are outside this layer.

From the repository root after Delphi setup, run the verifier to compile the original Pascal, recover detailed MAP bounds, verify complete control flow and ABI bindings, and replay the installed spans.

```powershell
python decomp/experiments/fast-sound-159/verify.py
```

The normal recovery build includes the source through project.json. For a candidate edit, change a proved body and build it as described in CONTRIBUTING.md. Source-edit and runtime verification are pending. Test sample lookup, format calculation and WaveOut completion through an owned executable and asset snapshot.
