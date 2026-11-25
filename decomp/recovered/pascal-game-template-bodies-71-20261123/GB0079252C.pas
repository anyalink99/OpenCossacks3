//binds {"GB0079252C.TP0079252C.Create": 5019380}
//keep ["TC00599C2C"]
unit GB0079252C;
interface
type
TS = set of 0..7;
TQ3 = array[0..3] of Single;
TC00599C2C = class(TObject)
end;
TC00599C2CC = class of TC00599C2C;
TWX = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual;
  procedure V14(B: Boolean); virtual;
end;
TD0079ABF4 = class(TObject)
  constructor dep_0079ABF4;
end;
TD0079ABF4C = class of TD0079ABF4;
TD008772B4 = class(TObject)
  Pad0: array[0..$37] of Byte;
  F3C: TS;
  constructor dep_008772B4(AOwner: TObject);
end;
TD008772B4C = class of TD008772B4;
TW44 = class(TObject)
  procedure dep_00890D34(A: Integer; B: Single);
end;
TW48 = class(TObject)
  procedure dep_00890CD0(const V: TQ3);
end;
TP0079252C = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV0079252C = class(TP0079252C)
  Pad0: array[0..$37] of Byte;
  F3C: TS;
  Pad1: array[0..6] of Byte;
  F44: TW44;
  F48: TW48;
  Pad2: array[0..$53] of Byte;
  FA0: TD0079ABF4;
  FA4: Boolean;
  Pad3: array[0..$A] of Byte;
  FB0: Integer;
  Pad4: array[0..3] of Byte;
  FB8: TD008772B4;
  Pad5: array[0..3] of Byte;
  FC0: Double;
  Pad6: array[0..3] of Byte;
  FCC: TWX;
  FD0: Single;
  FD4: Single;
  FD8: TWX;
  FDC: Single;
  FE0: Single;
  FE4: Single;
  FE8: Single;
  FEC: Single;
  FF0: Single;
  Pad7: array[0..1] of Byte;
  FF6: Boolean;
  Pad8: array[0..$15] of Byte;
  F10D: Boolean;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual;
  procedure V24; virtual; procedure V25; virtual; procedure V26; virtual;
  function V27(C: TC00599C2CC): TWX; virtual;
  procedure dep_00795E68(B: Boolean);
  constructor Create(AOwner: TObject);
end;
var dep_00791248: TD0079ABF4C; dep_008745AC: TD008772B4C;
function dep_004A2224(X, Y, Z: Single): TQ3;
implementation
procedure TWX.V0; begin end; procedure TWX.V1; begin end; procedure TWX.V2; begin end; procedure TWX.V3; begin end;
procedure TWX.V4; begin end; procedure TWX.V5; begin end; procedure TWX.V6; begin end; procedure TWX.V7; begin end;
procedure TWX.V8; begin end; procedure TWX.V9; begin end; procedure TWX.V10; begin end; procedure TWX.V11; begin end;
procedure TWX.V12; begin end; procedure TWX.V13; begin end;
procedure TWX.V14(B: Boolean); begin end;
constructor TD0079ABF4.dep_0079ABF4; begin end;
constructor TD008772B4.dep_008772B4(AOwner: TObject); begin end;
procedure TW44.dep_00890D34(A: Integer; B: Single); begin end;
procedure TW48.dep_00890CD0(const V: TQ3); begin end;
constructor TP0079252C.Create(AOwner: TObject); begin end;
procedure TV0079252C.V0; begin end; procedure TV0079252C.V1; begin end; procedure TV0079252C.V2; begin end;
procedure TV0079252C.V3; begin end; procedure TV0079252C.V4; begin end; procedure TV0079252C.V5; begin end;
procedure TV0079252C.V6; begin end; procedure TV0079252C.V7; begin end; procedure TV0079252C.V8; begin end;
procedure TV0079252C.V9; begin end; procedure TV0079252C.V10; begin end; procedure TV0079252C.V11; begin end;
procedure TV0079252C.V12; begin end; procedure TV0079252C.V13; begin end; procedure TV0079252C.V14; begin end;
procedure TV0079252C.V15; begin end; procedure TV0079252C.V16; begin end; procedure TV0079252C.V17; begin end;
procedure TV0079252C.V18; begin end; procedure TV0079252C.V19; begin end; procedure TV0079252C.V20; begin end;
procedure TV0079252C.V21; begin end; procedure TV0079252C.V22; begin end; procedure TV0079252C.V23; begin end;
procedure TV0079252C.V24; begin end; procedure TV0079252C.V25; begin end; procedure TV0079252C.V26; begin end;
function TV0079252C.V27(C: TC00599C2CC): TWX; begin Result := nil; end;
procedure TV0079252C.dep_00795E68(B: Boolean); begin end;
function dep_004A2224(X, Y, Z: Single): TQ3; begin end;
constructor TV0079252C.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FA0 := dep_00791248.dep_0079ABF4;
  FB0 := 0;
  FA4 := False;
  FB8 := dep_008745AC.dep_008772B4(Self);
  FB8.F3C := [0, 2, 3];
  FCC := V27(TC00599C2C);
  FCC.V14(True);
  FD0 := 1;
  FD4 := 0.05;
  FD8 := V27(TC00599C2C);
  FD8.V14(True);
  FDC := 1;
  FE0 := 0.05;
  FC0 := 0;
  F48.dep_00890CD0(dep_004A2224(0, 0, 1));
  F44.dep_00890D34(1, 0);
  F3C := [0, 2, 3];
  dep_00795E68(True);
  FE4 := 1;
  FE8 := 1;
  FEC := 0;
  FF0 := 0;
  FF6 := False;
  F10D := False;
end;
end.
