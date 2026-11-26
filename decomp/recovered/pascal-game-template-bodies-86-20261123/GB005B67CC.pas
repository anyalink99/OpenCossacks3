unit GB005B67CC;
interface
type
TW = class(TObject)
  procedure dep_005B4544(N: Integer);
  procedure dep_005B4774(N: Integer);
  procedure dep_005B47F4(const S: string);
  procedure dep_005B41B8(P: Pointer; B: Integer; C: Integer);
end;
TF8 = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: TF8;
  Pad0: array[0..$80-$C-1] of Byte;
  F80: Pointer;
  procedure sub_005B67CC(A, B: Integer; S: string);
end;
function dep_005B3D08: TW;
procedure dep_005B3D2C(W: TW);
implementation
procedure TW.dep_005B4544(N: Integer); begin end;
procedure TW.dep_005B4774(N: Integer); begin end;
procedure TW.dep_005B47F4(const S: string); begin end;
procedure TW.dep_005B41B8(P: Pointer; B: Integer; C: Integer); begin end;
function dep_005B3D08: TW; begin Result := nil; end;
procedure dep_005B3D2C(W: TW); begin end;
procedure TX.sub_005B67CC(A, B: Integer; S: string);
var W: TW;
begin
  W := nil;
  try
    W := dep_005B3D08;
    W.dep_005B4544($1C8);
    W.dep_005B4774(A);
    W.dep_005B47F4(S);
    W.dep_005B4774(B);
    W.dep_005B41B8(F80, 0, F8.F90);
  finally
    dep_005B3D2C(W);
  end;
end;
end.
