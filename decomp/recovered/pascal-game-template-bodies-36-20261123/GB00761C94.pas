unit GB00761C94;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TV00761C94 = class;
TW00761C94_1 = class;
TV00761C94 = class(TObject)
  procedure dep_00425D38;
  function dep_00761BE0: Integer;
  procedure sub_00761C94(A: Integer);
end;
TW00761C94_1 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
procedure dep_0089917C(P0: TObject; P1: Integer);
function dep_0089909C(P0: TObject): Integer;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
procedure dep_00761510(P0: Integer; P1: Integer);
implementation
constructor TD008986C0.dep_008986C0;
begin end;
procedure TV00761C94.dep_00425D38;
begin end;
function TV00761C94.dep_00761BE0: Integer;
begin Result := 0; end;
procedure dep_0089917C(P0: TObject; P1: Integer);
begin end;
function dep_0089909C(P0: TObject): Integer;
begin Result := 0; end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure dep_00761510(P0: Integer; P1: Integer);
begin end;
procedure TV00761C94.sub_00761C94(A: Integer);
var L0: TD008986C0; L1: Integer; I2: Integer;
begin
  L0 := dep_00894E68.dep_008986C0;
  dep_0089917C(L0, A);
  dep_00425D38;
  L1 := dep_0089909C(L0);
  for I2 := 0 to (L1 - 1) do begin
dep_00761510(dep_00761BE0, dep_008990A4(L0, I2));
end;
  L0.Free;
end;
end.
