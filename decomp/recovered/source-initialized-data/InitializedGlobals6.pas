unit InitializedGlobals6;

{ Initialized globals of the game DATA section, batch 6, described by their Pascal types.
  Each G<VA> is a writable typed constant (J+) at native VA <VA>. Its type is fixed by the
  accepted code that reads it or by the relocation table (see selection.json). The pointers name
  resourcestrings of linked Delphi 7 units and of the Indy layer source; each is bound to its owned native TResStringRec by the
  text of its string resource (content binding). Names keep the VA until the declaring unit is known. }

interface

uses
  Consts, IdResourceStrings;

{$J+}
const
  G008FBC8C: Pointer = @Consts.SMsgDlgConfirm;
  G008FBD50: Pointer = @IdResourceStrings.RSStatusConnected;
  G008FBF00: Pointer = @IdResourceStrings.RSStatusResolving;
  G008FC168: Pointer = @IdResourceStrings.RSStatusText;
  G008FC2D4: Pointer = @IdResourceStrings.RSStatusDisconnected;
  G008FC4A0: Pointer = @IdResourceStrings.RSStatusConnecting;
  G008FCA58: Pointer = @IdResourceStrings.RSStatusDisconnecting;

implementation

end.
