unit GB0075D23C;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TV0075D23C = class;
TW0075D23C_1 = class;
TV0075D23C = class(TObject)
  function dep_0075D0E4: Integer;
  procedure sub_0075D23C(A: Integer);
end;
TW0075D23C_1 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
procedure dep_0089917C(P0: TObject; P1: Integer);
function dep_0089909C(P0: TObject): Integer;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
procedure dep_0075C388(P0: Integer; P1: Integer);
implementation
constructor TD008986C0.dep_008986C0;
begin end;
function TV0075D23C.dep_0075D0E4: Integer;
begin Result := 0; end;
procedure dep_0089917C(P0: TObject; P1: Integer);
begin end;
function dep_0089909C(P0: TObject): Integer;
begin Result := 0; end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure dep_0075C388(P0: Integer; P1: Integer);
begin end;
procedure TV0075D23C.sub_0075D23C(A: Integer);
var L0: TD008986C0; L1: Integer; I2: Integer;
begin
  if A = 0 then Exit;
  L0 := dep_00894E68.dep_008986C0;
  dep_0089917C(L0, A);
  L1 := dep_0089909C(L0);
  for I2 := 0 to (L1 - 1) do begin
dep_0075C388(dep_0075D0E4, dep_008990A4(L0, I2));
end;
  L0.Free;
end;
end.
