# XSound Library and Sound Name

[Pascal](../../recovered/pascal-xsound-library/XSoundLibrary.pas) installs three TXSoundVolume methods totaling 66 bytes. [Proof](proof.json) confirms RTTI, native class sizes via VMT, AnsiString field offset, MAP, full CFG, address bindings, and exact replay.

The methods borrow the source and pass the library pointer to the native setter, which preserves original ownership rules. The name is copied under Delphi AnsiString rules. Source lookup binds to previously proven GetSoundSource. Source-level library getter/setter and RTL assignment remain bound to mixed-EXE slots.

To test an edit, change the target method, run the [full EXE build](../../recovered/README.md), and in an isolated game test reading and switching the library and returning the sound name. Trial edit and game runtime are not yet verified. The next related method is setting the sound name via the source setter.
