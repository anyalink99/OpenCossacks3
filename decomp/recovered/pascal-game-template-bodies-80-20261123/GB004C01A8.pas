unit GB004C01A8;
interface
type
TRS = record A, B: Integer; end;
TD00410DD4 = class(TObject) constructor dep_00410DD4(const S: AnsiString); end;
TD00410DD4C = class of TD00410DD4;
TL = class(TObject)
  function dep_00424DAC(P: Pointer): Integer;
  procedure dep_00424BA4(P: Pointer);
end;
TM = class(TObject)
  procedure dep_004C1DF0(P: Pointer);
end;
TX = class(TObject)
  F4: Integer;
  Pad0: array[0..$28-9] of Byte;
  F28: TM;
  Pad1: array[0..$3C-$2C-1] of Byte;
  F3C: TL;
  F40: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(A, B, C, D: Integer); virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  function V10: Boolean; virtual;
  procedure sub_004C01A8(A, B, C, D: Integer);
end;
var
  dep_004BFA0C: TRS;
  dep_004BF8C4: TD00410DD4C;
function dep_00407AE0(R: Pointer): AnsiString;
implementation
constructor TD00410DD4.dep_00410DD4(const S: AnsiString); begin end;
function TL.dep_00424DAC(P: Pointer): Integer; begin Result := 0; end;
procedure TL.dep_00424BA4(P: Pointer); begin end;
procedure TM.dep_004C1DF0(P: Pointer); begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V3; begin end;
procedure TX.V4(A, B, C, D: Integer); begin end;
function TX.V10: Boolean; begin Result := False; end;
function dep_00407AE0(R: Pointer): AnsiString; begin end;
procedure TX.sub_004C01A8(A, B, C, D: Integer);
begin
  if V10 then
    raise dep_004BF8C4.dep_00410DD4(dep_00407AE0(@dep_004BFA0C));
  F40 := False;
  V4(A, B, C, D);
  if F3C.dep_00424DAC(Self) < 0 then
    F3C.dep_00424BA4(Self);
  F28.dep_004C1DF0(Self);
end;
end.
