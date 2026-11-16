# LAN game session proof

Three DWS callbacks are compiled from `LanGameSession.pas` with the pinned Delphi
compiler. The fresh verifier checks complete Pascal bodies, MAP extents, CFG,
native ABI targets, interval ownership, and exact link replay. The native
record manager, root, and game info are borrowed objects. Behavior with an
edited source or a live network session has not been tested.
