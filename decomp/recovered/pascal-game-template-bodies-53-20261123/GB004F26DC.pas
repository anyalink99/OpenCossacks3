unit GB004F26DC;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TV004F26DC = class;
TW004F26DC_1 = class;
TV004F26DC = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: AnsiString;
  procedure dep_00425D38;
  function dep_004F2750: Integer;
  procedure sub_004F26DC(const A: AnsiString);
end;
TW004F26DC_1 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
function dep_008990CC(P0: TObject; const P1: AnsiString): Boolean;
function dep_0089909C(P0: TObject): Integer;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
procedure dep_004F258C(P0: Integer; P1: Integer);
implementation
constructor TD008986C0.dep_008986C0;
begin end;
procedure TV004F26DC.dep_00425D38;
begin end;
function TV004F26DC.dep_004F2750: Integer;
begin Result := 0; end;
function dep_008990CC(P0: TObject; const P1: AnsiString): Boolean;
begin Result := False; end;
function dep_0089909C(P0: TObject): Integer;
begin Result := 0; end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure dep_004F258C(P0: Integer; P1: Integer);
begin end;
procedure TV004F26DC.sub_004F26DC(const A: AnsiString);
var L0: TD008986C0; L1: Integer; I2: Integer;
begin
  dep_00425D38;
  L0 := dep_00894E68.dep_008986C0;
  if dep_008990CC(L0, A) then begin
L1 := dep_0089909C(L0);
for I2 := 0 to (L1 - 1) do begin
dep_004F258C(dep_004F2750, dep_008990A4(L0, I2));
end;
end;
  L0.Free;
  F1C := A;
end;
end.
