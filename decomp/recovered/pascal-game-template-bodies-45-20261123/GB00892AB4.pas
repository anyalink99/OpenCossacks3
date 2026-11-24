unit GB00892AB4;
interface
type
TW00892AB4_0 = class;
TW00892AB4_1 = class;
TW00892AB4_2 = class;
TW00892AB4_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(P0: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
end;
TW00892AB4_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00892AB4_0;
end;
TW00892AB4_2 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
function sub_00892AB4(A: TW00892AB4_1; B: TW00892AB4_2): Integer;
implementation
procedure TW00892AB4_0.V0;
begin end;
procedure TW00892AB4_0.V1;
begin end;
procedure TW00892AB4_0.V2;
begin end;
function TW00892AB4_0.V3(P0: Integer): AnsiString;
begin Result := ''; end;
procedure TW00892AB4_0.V4;
begin end;
function TW00892AB4_0.V5: Integer;
begin Result := 0; end;
function TW00892AB4_2.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function sub_00892AB4(A: TW00892AB4_1; B: TW00892AB4_2): Integer;
var L0: Integer; I1: Integer;
begin
  Result := -1;
  L0 := A.F18.V5;
  for I1 := 0 to (L0 - 1) do begin
if B.dep_0040BE30(A.F18.V3(I1)) then begin
Result := I1;
Break;
end;
end;
end;
end.
