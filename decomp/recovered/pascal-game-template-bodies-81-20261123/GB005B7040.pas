unit GB005B7040;
//SYM TQ.sub_005B7040
//SIZE 135
interface
type
TW = class(TObject)
  procedure dep_005B4544(V: Integer);
  procedure dep_005B4774(V: Integer);
  procedure dep_005B41B8(A: Integer; B: Integer; C: Integer);
end;
TF = class(TObject) Pad0: array[0..$90-5] of Byte; F90: Integer; end;
TQ = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TF;
  Pad1: array[0..$80-$C-1] of Byte;
  F80: Integer;
  procedure sub_005B7040(const A: array of Integer);
end;
function dep_005B3D08: TW;
procedure dep_005B3D2C(W: TW);
implementation
procedure TW.dep_005B4544(V: Integer); begin end;
procedure TW.dep_005B4774(V: Integer); begin end;
procedure TW.dep_005B41B8(A: Integer; B: Integer; C: Integer); begin end;
function dep_005B3D08: TW; begin Result := nil; end;
procedure dep_005B3D2C(W: TW); begin end;
procedure TQ.sub_005B7040(const A: array of Integer);
var W: TW; I: Integer;
begin
  W := nil;
  try
    W := dep_005B3D08;
    W.dep_005B4544($1DE);
    for I := 0 to High(A) do
      W.dep_005B4774(A[I]);
    W.dep_005B41B8(F80, 0, F8.F90);
  finally
    dep_005B3D2C(W);
  end;
end;
end.
