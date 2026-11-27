unit GB0081AC98;
interface
type
TCacheCell = record
  B: array[0..47] of Byte;
end;
TCacheCellsLine = array of TCacheCell;
TC0089D1DC = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$18-$10-1] of Byte;
  F18: Boolean;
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
  procedure V48; virtual;
  procedure V4C; virtual;
  constructor dep_0089DD0C;
  function dep_0089DF30(I: Integer): TC0089D1DC;
  procedure dep_0089E030(I: Integer; P: TObject);
  procedure dep_0089E0F0(N: Integer);
end;
TQ = class(TObject)
  function dep_00425DDC: Integer;
end;
TB = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TQ;
end;
TA = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: TB;
end;
TX = class(TObject)
  F4: array of TCacheCellsLine;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24, F28, F2C, F30: Single;
  F34: TC0089D1DC;
  F38: TC0089D1DC;
  Pad1: array[0..$1C8-$3C-1] of Byte;
  F1C8: TA;
  procedure M(N: Integer; A, B: Single);
end;
implementation
procedure TC0089D1DC.V0; begin end;
procedure TC0089D1DC.V1; begin end;
procedure TC0089D1DC.V2; begin end;
procedure TC0089D1DC.V3; begin end;
procedure TC0089D1DC.V4; begin end;
procedure TC0089D1DC.V5; begin end;
procedure TC0089D1DC.V6; begin end;
procedure TC0089D1DC.V7; begin end;
procedure TC0089D1DC.V8; begin end;
procedure TC0089D1DC.V9; begin end;
procedure TC0089D1DC.V10; begin end;
procedure TC0089D1DC.V11; begin end;
procedure TC0089D1DC.V12; begin end;
procedure TC0089D1DC.V13; begin end;
procedure TC0089D1DC.V14; begin end;
procedure TC0089D1DC.V15; begin end;
procedure TC0089D1DC.V16; begin end;
procedure TC0089D1DC.V17; begin end;
procedure TC0089D1DC.V48; begin end;
procedure TC0089D1DC.V4C; begin end;
constructor TC0089D1DC.dep_0089DD0C; begin end;
function TC0089D1DC.dep_0089DF30(I: Integer): TC0089D1DC; begin Result := nil; end;
procedure TC0089D1DC.dep_0089E030(I: Integer; P: TObject); begin end;
procedure TC0089D1DC.dep_0089E0F0(N: Integer); begin end;
function TQ.dep_00425DDC: Integer; begin Result := 0; end;
procedure TX.M(N: Integer; A, B: Single);
var
  I: Integer;
begin
  F24 := A;
  F28 := B;
  F2C := 1 / A;
  F30 := 1 / B;
  F8 := N;
  F8 := N + 3;
  if Length(F4) < F8 then
  begin
    for I := 0 to Length(F4) - 1 do
      F4[I] := nil;
    SetLength(F4, F8, F8);
  end;
  if F34.FC < F1C8.FAC.F34.dep_00425DDC then
  begin
    F34.V4C;
    F34.dep_0089E0F0(F1C8.FAC.F34.dep_00425DDC);
    for I := 0 to F34.FC - 1 do
      F34.dep_0089E030(I, nil);
  end;
  repeat
  for I := F1C8.FAC.F34.dep_00425DDC - 1 downto 0 do
  begin
    if F34.dep_0089DF30(I) = nil then
    begin
      F34.dep_0089E030(I, TC0089D1DC.dep_0089DD0C);
      F34.dep_0089DF30(I).F18 := False;
    end
    else
      F34.dep_0089DF30(I).V48;
  end;
  until True;
  F38.V48;
end;
end.
