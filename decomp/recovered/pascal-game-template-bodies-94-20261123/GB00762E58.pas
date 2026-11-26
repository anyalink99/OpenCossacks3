unit GB00762E58;
interface
type
TSet = set of (e0, e1, e2, e3, e4, e5, e6, e7);
TR16 = record A, B, C, D: Integer; end;
PR16 = ^TR16;
TD00762150 = class(TObject)
  constructor dep_00762150;
end;
TD00762150C = class of TD00762150;
TP = class(TObject)
  constructor Create;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
end;
TX = class(TP)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TSet;
  Pad1: array[0..$A8-$3D-1] of Byte;
  FA8: Single;
  Pad2: array[0..3] of Byte;
  FB0: Byte;
  Pad3: array[0..2] of Byte;
  FB4: TR16;
  FC4: Byte;
  Pad4: array[0..2] of Byte;
  FC8: TD00762150;
  FCC: TObject;
  Pad5: array[0..$110-$D0-1] of Byte;
  F110, F111: Byte;
  Pad6: array[0..1] of Byte;
  F114: Single;
  F118: Byte;
  Pad7: array[0..2] of Byte;
  F11C: Single;
  procedure V14(P: Pointer); virtual;
  constructor Create;
end;
var
  dep_00761D9C: TD00762150C;
  dep_00761E50: TClass;
  dep_008FC9DC: PR16;
implementation
constructor TD00762150.dep_00762150; begin end;
constructor TP.Create; begin end;
procedure TP.V0; begin end;
procedure TP.V1; begin end;
procedure TP.V2; begin end;
procedure TP.V3; begin end;
procedure TP.V4; begin end;
procedure TP.V5; begin end;
procedure TP.V6; begin end;
procedure TP.V7; begin end;
procedure TP.V8; begin end;
procedure TP.V9; begin end;
procedure TP.V10; begin end;
procedure TP.V11; begin end;
procedure TP.V12; begin end;
procedure TP.V13; begin end;
procedure TX.V14(P: Pointer); begin end;
constructor TX.Create;
begin
  inherited Create;
  F3C := [e0, e3];
  FC8 := dep_00761D9C.dep_00762150;
  FCC := dep_00761E50.Create;
  FA8 := 1;
  FB4 := dep_008FC9DC^;
  FB0 := 0;
  FC4 := 0;
  F110 := 0;
  F111 := 0;
  F114 := 0.75;
  F118 := 0;
  F11C := 1;
  V14(nil);
end;
end.
