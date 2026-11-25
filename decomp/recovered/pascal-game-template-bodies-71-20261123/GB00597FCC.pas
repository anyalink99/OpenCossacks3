unit GB00597FCC;
//META {"keep_classes": ["TC004AF4A4"]}
interface
type
TSA = array[0..0] of Single;
PSA = ^TSA;
TC004AF4A4 = class(TObject)
  constructor dep_004AF938(X, Y, Z: PSA; A: Integer; N: Integer);
end;
TK = class(TObject)
  Pad0: array[0..$17] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TI = class(TObject)
  Pad0: array[0..$B] of Byte;
  F10: TK;
  F14: TK;
end;
TV00597FCC = class(TObject)
  Pad0: array[0..$F] of Byte;
  F14: TC004AF4A4;
  F18: TC004AF4A4;
  function dep_00597FBC: Integer;
  function dep_005994B8(I: Integer): TI;
  procedure sub_00597FCC;
end;
implementation
{$R-}
constructor TC004AF4A4.dep_004AF938(X, Y, Z: PSA; A: Integer; N: Integer); begin end;
function TV00597FCC.dep_00597FBC: Integer; begin Result := 0; end;
function TV00597FCC.dep_005994B8(I: Integer): TI; begin Result := nil; end;
procedure TV00597FCC.sub_00597FCC;
var X, Y, Z: PSA; I: Integer;
begin
  if dep_00597FBC > 1 then begin
    F14.Free;
    F18.Free;
    GetMem(X, dep_00597FBC * 4);
    GetMem(Y, dep_00597FBC * 4);
    GetMem(Z, dep_00597FBC * 4);
    for I := 0 to dep_00597FBC - 1 do begin
      X[I] := dep_005994B8(I).F10.F1C;
      Y[I] := dep_005994B8(I).F10.F20;
      Z[I] := dep_005994B8(I).F10.F24;
    end;
    F14 := TC004AF4A4.dep_004AF938(X, Y, Z, 0, dep_00597FBC);
    for I := 0 to dep_00597FBC - 1 do begin
      X[I] := dep_005994B8(I).F14.F1C;
      Y[I] := dep_005994B8(I).F14.F20;
      Z[I] := dep_005994B8(I).F14.F24;
    end;
    F18 := TC004AF4A4.dep_004AF938(X, Y, Z, 0, dep_00597FBC);
    FreeMem(X);
    FreeMem(Y);
    FreeMem(Z);
  end;
end;
end.
