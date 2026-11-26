unit GB005E36E4;
//M TX.sub_005E36E4
interface
type
TN = class(TObject)
  function dep_00899DBC(A, B, C, D: Integer): TN;
  function dep_00895430(const S: AnsiString): TN;
  procedure dep_00897E44(const N, V: AnsiString; X: Integer);
end;
TD = class(TN)
  constructor dep_008986C0;
  procedure dep_0089940C(P: TObject);
end;
TDC = class of TD;
T54 = class(TObject)
  procedure dep_005E28AC(N: TN);
end;
TX = class(TObject)
  Pad0: array[0..$54-$4-1] of Byte;
  F54: T54;
  F58: AnsiString;
  F5C: AnsiString;
  F60: AnsiString;
  procedure dep_005E2AE0(const S: AnsiString; A, B: Integer);
  procedure sub_005E36E4(P: TObject);
end;
var dep_00894E68: TDC;
implementation
function TN.dep_00899DBC(A, B, C, D: Integer): TN; begin Result := nil; end;
function TN.dep_00895430(const S: AnsiString): TN; begin Result := nil; end;
procedure TN.dep_00897E44(const N, V: AnsiString; X: Integer); begin end;
constructor TD.dep_008986C0; begin end;
procedure TD.dep_0089940C(P: TObject); begin end;
procedure T54.dep_005E28AC(N: TN); begin end;
procedure TX.dep_005E2AE0(const S: AnsiString; A, B: Integer); begin end;
procedure TX.sub_005E36E4(P: TObject);
var D: TD; R, N: TN;
begin
  if P = nil then Exit;
  if F60 <> '' then dep_005E2AE0(F60, 0, 0);
  D := dep_00894E68.dep_008986C0;
  R := D.dep_00899DBC(0, 0, 0, 0);
  N := R.dep_00895430('statemachine');
  N.dep_00897E44('CustomOnInitial', F58, 0);
  N.dep_00897E44('CustomOnAfterLoad', F5C, 0);
  N.dep_00897E44('CustomOnBeforeSave', F60, 0);
  F54.dep_005E28AC(R);
  D.dep_0089940C(P);
  D.Destroy;
end;
end.
