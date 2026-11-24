unit GB00629DF8I0;
interface
type
TW00629DF8_0 = class;
TV00629DF8 = class;
TW00629DF8_2 = class;
TW00629DF8_3 = class;
TW00629DF8_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV00629DF8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00629DF8_0;
  function dep_00629E8C(P0: Integer): TW00629DF8_2;
  function sub_00629DF8(A: AnsiString; B: Integer): Integer;
end;
TW00629DF8_2 = class(TObject)
  F4: TW00629DF8_3;
end;
TW00629DF8_3 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Integer;
end;
function dep_0040BE30(const P0: AnsiString; P1: Integer): Boolean;
implementation
function TV00629DF8.dep_00629E8C(P0: Integer): TW00629DF8_2;
begin Result := nil; end;
function dep_0040BE30(const P0: AnsiString; P1: Integer): Boolean;
begin Result := False; end;
function TV00629DF8.sub_00629DF8(A: AnsiString; B: Integer): Integer;
var I1: Integer; L2: TW00629DF8_2;
begin
  Result := -1;
  for I1 := 0 to ((FC.FC) - 1) do begin
L2 := dep_00629E8C(I1);
if (L2.F4 <> nil) and (dep_0040BE30(A, L2.F4.FA8)) then begin
Result := I1;
Break;
end;
end;
end;
end.
