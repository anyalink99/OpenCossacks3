unit GB0078DC58I0;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW0078DC58_0 = class;
TV0078DC58 = class;
TW0078DC58_2 = class;
TW0078DC58_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TV0078DC58 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0078DC58_0;
  function sub_0078DC58(A: AnsiString): Integer;
end;
TW0078DC58_2 = class(TObject)

end;
function dep_007C7D48(P0: TObject): AnsiString;
function dep_0040BE30(const P0: AnsiString; const P1: AnsiString): Boolean;
implementation
function dep_007C7D48(P0: TObject): AnsiString;
begin Result := ''; end;
function dep_0040BE30(const P0: AnsiString; const P1: AnsiString): Boolean;
begin Result := False; end;
function TV0078DC58.sub_0078DC58(A: AnsiString): Integer;
var I1: Integer;
begin
  Result := 0;
  for I1 := 0 to ((F14.FC) - 1) do begin
if dep_0040BE30(dep_007C7D48(TW0078DC58_2(PA4(F14.F8)^[I1])), A) then begin
Result := Integer(TW0078DC58_2(PA4(F14.F8)^[I1]));
Break;
end;
end;
end;
end.
