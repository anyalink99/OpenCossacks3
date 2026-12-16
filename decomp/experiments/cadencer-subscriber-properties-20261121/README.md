# Component Subscriptions to Cadencer

Nine installed procedures update the published Cadencer property on effect, camera, trigger, and AI region managers. When changing the object, they unsubscribe from the previous source, assign the reference, and subscribe to the new time source. Passing the same value leaves the subscriber list unchanged. Passing nil unsubscribes.

View records describe borrowed prefixes of existing objects. Instance allocation, copying, and freeing remain owned by the game. The procedures call the original subscription manager through real GLCadencer methods. Owner RTTI confirms the field and static setter, and the previously proven FireFX setter independently confirms both call targets. Full boundaries, CFG, and replay are verified by a fresh Delphi build.

The editable API lives in decomp/recovered/pascal-cadencer-subscriber-properties/CadencerProperties.pas. Running `python decomp/experiments/cadencer-subscriber-properties-20261121/verify.py` recompiles these sources and compares them against the pinned EXE. An intentional edit to the call order must change the comparison result. Full build of this state and behavioral edit testing await a separate checkpoint.
