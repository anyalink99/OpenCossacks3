unit GB005B6A34;
interface
type
  TQ = class(TObject)
    procedure dep_005B4544(V: Integer);
    procedure dep_005B47F4(const S: string);
    procedure dep_005B4774(P: TObject);
    procedure dep_005B41B8(A, B, C: Integer);
    procedure dep_005B3D2C;
  end;
  TOb = class(TObject)
    FPad: array[0..34] of Integer;
    F90: Integer;
  end;
  TX = class(TObject)
    F4: Integer;
    F8: TOb;
    FPad: array[0..28] of Integer;
    F80: Integer;
    procedure M(S: string; P: TObject);
  end;
function dep_005B3D08: TQ;
implementation
procedure TQ.dep_005B4544(V: Integer); begin end;
procedure TQ.dep_005B47F4(const S: string); begin end;
procedure TQ.dep_005B4774(P: TObject); begin end;
procedure TQ.dep_005B41B8(A, B, C: Integer); begin end;
procedure TQ.dep_005B3D2C; begin end;
function dep_005B3D08: TQ; begin Result := nil; end;
procedure TX.M(S: string; P: TObject);
var
  Q: TQ;
begin
  Q := nil;
  try
    Q := dep_005B3D08;
    Q.dep_005B4544(461);
    Q.dep_005B47F4(S);
    Q.dep_005B4774(P);
    Q.dep_005B41B8(F80, 0, F8.F90);
  finally
    Q.dep_005B3D2C;
  end;
end;
end.