unit GB00595730P3;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TV00595730 = class;
TW00595730_1 = class;
TV00595730 = class(TObject)
  procedure dep_00425D38;
  function dep_00595684: Integer;
  procedure sub_00595730(A: Integer);
end;
TW00595730_1 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
procedure dep_0089917C(P0: TObject; P1: Integer);
function dep_0089909C(P0: TObject): Integer;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
procedure dep_00595078(P0: Integer; P1: Integer);
implementation
constructor TD008986C0.dep_008986C0;
begin end;
procedure TV00595730.dep_00425D38;
begin end;
function TV00595730.dep_00595684: Integer;
begin Result := 0; end;
procedure dep_0089917C(P0: TObject; P1: Integer);
begin end;
function dep_0089909C(P0: TObject): Integer;
begin Result := 0; end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure dep_00595078(P0: Integer; P1: Integer);
begin end;
procedure TV00595730.sub_00595730(A: Integer);
var L1: Integer; I2: Integer; L0: TD008986C0;
begin
  dep_00425D38;
  L0 := dep_00894E68.dep_008986C0;
  dep_0089917C(L0, A);
  L1 := dep_0089909C(L0);
  for I2 := 0 to (L1 - 1) do begin
dep_00595078(dep_00595684, dep_008990A4(L0, I2));
end;
  L0.Free;
end;
end.
