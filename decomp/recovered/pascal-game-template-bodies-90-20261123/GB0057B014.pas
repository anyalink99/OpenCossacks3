unit GB0057B014;
interface
type
TD00410DD4 = class(TObject) constructor dep_00410DD4(const S: AnsiString); end;
TD00410DD4C = class of TD00410DD4;
TV = class(TObject)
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
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33(A, B, C, D: Integer); virtual;
end;
TS = class(TObject)
  function dep_0047A1D0: Integer;
  function dep_0047A1C4: Integer;
end;
TW = class(TObject)
  procedure dep_004D1310(A, B: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TW;
  F34: Integer;
  F38: Integer;
  Pad1: array[0..$5C-$3C-1] of Byte;
  F5C: TV;
  Pad2: array[0..$64-$60-1] of Byte;
  F64: Byte;
  F65: Boolean;
  F66: Boolean;
  Pad3: Byte;
  F68: Integer;
  Pad4: array[0..$E4-$6C-1] of Byte;
  FE4: Integer;
  procedure sub_0057B014;
end;
var
  dep_0040AF14: TD00410DD4C;
  dep_008FCD5C: ^TS;
  dep_008F7070: array[0..255] of Integer;
implementation
constructor TD00410DD4.dep_00410DD4(const S: AnsiString); begin end;
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14; begin end;
procedure TV.V15; begin end;
procedure TV.V16; begin end;
procedure TV.V17; begin end;
procedure TV.V18; begin end;
procedure TV.V19; begin end;
procedure TV.V20; begin end;
procedure TV.V21; begin end;
procedure TV.V22; begin end;
procedure TV.V23; begin end;
procedure TV.V24; begin end;
procedure TV.V25; begin end;
procedure TV.V26; begin end;
procedure TV.V27; begin end;
procedure TV.V28; begin end;
procedure TV.V29; begin end;
procedure TV.V30; begin end;
procedure TV.V31; begin end;
procedure TV.V32; begin end;
procedure TV.V33(A, B, C, D: Integer); begin end;
function TS.dep_0047A1D0: Integer; begin Result := 0; end;
function TS.dep_0047A1C4: Integer; begin Result := 0; end;
procedure TW.dep_004D1310(A, B: Integer); begin end;
function dep_0057A4BC(A, B, C, D: Integer): Word; begin Result := 0; end;
function dep_008915A8: Integer; begin Result := 0; end;
procedure dep_0057A890(R: Word; P: Integer); begin end;
procedure TX.sub_0057B014;
var R: Word;
begin
  if F65 and (F68 = 0) then begin
    R := dep_0057A4BC(F34, F38, dep_008F7070[F64], 0);
    if R = 0 then raise dep_0040AF14.dep_00410DD4('Unsupported video mode');
    if (dep_008FCD5C^.dep_0047A1D0 <> F34) or (dep_008FCD5C^.dep_0047A1C4 <> F38) or
       (dep_008915A8 <> dep_008F7070[F64]) then begin
      dep_0057A890(R, FE4);
      F66 := True;
      if F5C <> nil then F5C.V33(0, 0, F34, F38);
      F30.dep_004D1310(F34, F38);
    end;
  end;
end;
end.
