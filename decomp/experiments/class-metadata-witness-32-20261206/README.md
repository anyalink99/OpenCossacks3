# Class metadata from compiled class witnesses, thirty-second route (the sound manager)

Versioned follow-up of [class-metadata-witness-31-20261206](../class-metadata-witness-31-20261206/README.md): the same
witness compile, gates, rules, bindings, emitter and replay; chunk prefix `class_metadata_witness_32c/`, measurement
variables `CW32_*`. Skeleton: `.local/wave13/META14/tools/mkw32.py`; declarations: `mkdecl32a.py`; `mk32.sh` rebuilds
the directory; helpers `.local/wave13/META19/tools/m19lib28.py`, `.local/wave13/META13/tools/m13lib.py`.

Every gate, rule and test of the thirty-first route is kept unchanged. The route adds one declared class:

* **OSWSound.TOSWSoundManager** (declared unit OSWSound, unit evidence: IDR method prefix; InstanceSize $84), complete
  layout. The accepted OSWSound revision (pascal-game-template-bodies-OSWSound-20261205, owner decision Q-ANONM-1)
  names +$24, +$4C, +$78 and +$7C by offset, which natural() refuses; here every field is evidenced by installed code:
  the constructor 0x51547C, the update 0x516748 and the category routine 0x5165A8 (own methods), OSWSound unit routines
  that take the manager in eax (setters 0x515CB4 .. 0x515E0C, listener routine 0x515E98, playback routine 0x516054,
  category accessors 0x515788 / 0x515828, category record store 0x515E40), and for +$78 / +$7C the source update of the
  descendant TOSWSMFMOD (0x56DEC4; TOSWSMOpenAL 0x571690 reads them alike), owner decision V4. Names: the accepted
  revision's GLScene names; descriptive names (identifiers not evidenced) for FPlayingSources (+$24: the playback
  routine moves an emitter from FSources to it), FUpdateCountdown (+$4C), FGroups (+$50, the inline record array of
  Q-ANONM-1), FPositionScale (+$78) and FVerticalScale (+$7C) (the FMOD / OpenAL managers scale the emitter offset
  with them), FGroupInfo (+$80, `array of TOSWSoundGroupInfo`, the native `.9`). New types in the declared unit:
  TOSWSoundPlayingMode(s) (no native TypeInfo), TOSWSoundEnvironment (native TypeInfo 0x514464), the record
  TOSWSoundGroupInfo (members of the accepted revision; the emitter member typed TObject, B2).

## Selection

12 bytes (3 fields / 2 ranges), measured on C:/Temp/w14-META14-inv/inv-w31 (guarded inventory v7 of main cf8e8bbd0,
5,616,869): TOSWSoundManager InstanceSize 0x5145F4 and its InitTable entry 0 (cell of `.9`, V3 properties; offset
$80) 0x51468E..0x514696 (the INTEG13 / ANONM follow-up).

## Not taken

TOSWSMFMOD (no unit evidence) and TOSWSMOpenAL (four flag bytes and a dword read only by one-line overrides, roles not
evidenced); TXTerrainSetLibrary, TOSWWin32Context and the GLScene-dependent classes as listed by the thirty-first route.
Full EXE checkpoint, source-edit and runtime stages are pending.
