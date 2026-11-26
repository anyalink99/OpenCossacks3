//@TS.sub_0057703C
unit GB0057703C;
interface
type
TS = class(TObject)
  F4: Pointer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Pointer;
  function dep_00424D50(I: Integer): Pointer;
  function sub_0057703C(X: Integer): Pointer;
end;
function dep_00576C90(X, Lo, Hi: Integer): Boolean;
implementation
function TS.dep_00424D50(I: Integer): Pointer; begin Result := nil; end;
function dep_00576C90(X, Lo, Hi: Integer): Boolean; begin Result := False; end;
function TS.sub_0057703C(X: Integer): Pointer;
var R: Pointer;
begin
  X := X;
  R := F14;
  if dep_00576C90(X, 0, F8 - 1) then R := dep_00424D50(X);
  Result := R;
end;
end.
