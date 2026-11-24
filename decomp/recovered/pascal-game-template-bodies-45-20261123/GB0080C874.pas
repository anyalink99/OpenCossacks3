unit GB0080C874;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TV0080C874 = class;
TW0080C874_1 = class;
TW0080C874_2 = class;
TW0080C874_3 = class;
TV0080C874 = class(TObject)
  F4: TW0080C874_3;
  function dep_0080CA14: Integer;
  function sub_0080C874(A: AnsiString; B: Integer): Integer;
end;
TW0080C874_1 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: TW0080C874_2;
end;
TW0080C874_2 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW0080C874_3 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
implementation
function TV0080C874.dep_0080CA14: Integer;
begin Result := 0; end;
function TW0080C874_2.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV0080C874.sub_0080C874(A: AnsiString; B: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_0080CA14;
  for I1 := 0 to (L0 - 1) do begin
if TW0080C874_1(PA4(F4.F8)^[I1]).FA8.dep_0040BE30(A) then begin
Result := PA4(F4.F8)^[I1];
Break;
end;
end;
end;
end.
