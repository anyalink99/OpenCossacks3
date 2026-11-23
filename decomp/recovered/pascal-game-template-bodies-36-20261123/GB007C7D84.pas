unit GB007C7D84;
interface
type
TV007C7D84 = class;
TW007C7D84_1 = class;
TW007C7D84_2 = class;
TV007C7D84 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007C7D84_1;
  procedure sub_007C7D84(const A: AnsiString);
end;
TW007C7D84_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW007C7D84_2;
end;
TW007C7D84_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
end;
function dep_00846764(P0: TObject; P1: TObject): Boolean;
implementation
function dep_00846764(P0: TObject; P1: TObject): Boolean;
begin Result := False; end;
procedure TV007C7D84.sub_007C7D84(const A: AnsiString);
var L0: TW007C7D84_1;
begin
  L0 := FC8;
  if dep_00846764(L0, L0.F8) then Exit;
  FC8.F8.FC := A;
end;
end.
