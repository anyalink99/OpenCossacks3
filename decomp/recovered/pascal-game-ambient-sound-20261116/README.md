# Game ambient sound script callbacks

`AmbientSoundCallbacks.pas` supplies 23 editable getters and setters for a
live ambient sound thread. `AmbientProbe.dpr` keeps their Pascal symbols for
the pinned Delphi compile. `TAmbientThreadView` is a borrowed prefix over a
native-owned instance: do not construct, free or copy it as an owning record.
Priority and delay share one four-byte slot, represented by a Pascal variant
record. Setter methods retain the native sound engine boundary; local
exception bodies only provide compile-time call identities and are not
installed. Native sound-thread allocation and teardown are still required.

Run the experiment verifier for exact source proof, then build the mixed full
EXE per CONTRIBUTING.md. An intentional change needs an isolated sound script
fixture or owned runtime exercise before changed behavior can be claimed.
That edit/behavior path is pending. Replacing the remaining original-image
dependencies requires source ownership and lifetime proof for the retained
sound-thread methods and manager.
