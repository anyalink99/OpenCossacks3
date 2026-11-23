unit GB005DF73C;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TV005DF73C = class;
TW005DF73C_1 = class;
TV005DF73C = class(TObject)
  function dep_005DF5AC: Integer;
  procedure sub_005DF73C(A: Integer);
end;
TW005DF73C_1 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
procedure dep_0089917C(P0: TObject; P1: Integer);
function dep_0089909C(P0: TObject): Integer;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
procedure dep_005DF3FC(P0: Integer; P1: Integer);
implementation
constructor TD008986C0.dep_008986C0;
begin end;
function TV005DF73C.dep_005DF5AC: Integer;
begin Result := 0; end;
procedure dep_0089917C(P0: TObject; P1: Integer);
begin end;
function dep_0089909C(P0: TObject): Integer;
begin Result := 0; end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure dep_005DF3FC(P0: Integer; P1: Integer);
begin end;
procedure TV005DF73C.sub_005DF73C(A: Integer);
var L0: TD008986C0; L1: Integer; I2: Integer;
begin
  if A = 0 then Exit;
  L0 := dep_00894E68.dep_008986C0;
  dep_0089917C(L0, A);
  L1 := dep_0089909C(L0);
  for I2 := 0 to (L1 - 1) do begin
dep_005DF3FC(dep_005DF5AC, dep_008990A4(L0, I2));
end;
  L0.Free;
end;
end.
