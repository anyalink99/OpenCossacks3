unit GB0067B66C;
interface
type
TX = class(TObject) public
  F4, F8, FC: Integer;
end;
TD00434D58 = class(TX) constructor dep_00434D58; end;
TD00434D58C = class of TD00434D58;
TK = class(TObject)
  class function dep_004E659C(A: Integer; L: TX; Z: Integer): Boolean;
end;
TKC = class of TK;
TG = class(TObject)
  function dep_00770A50(B: Integer; C: Integer): Boolean;
end;
TM = class(TObject) public
  FPad: array[0..$47] of Byte; F4C: TObject;
end;
var dep_004305D0: TD00434D58C; dep_004E62A8: TKC;
function dep_00705944: TM;
function dep_00710248(O: TObject): TG;
function sub_0067B66C(A, B: Integer): Boolean; stdcall;
implementation
constructor TD00434D58.dep_00434D58; begin end;
class function TK.dep_004E659C(A: Integer; L: TX; Z: Integer): Boolean; begin Result := False; end;
function TG.dep_00770A50(B: Integer; C: Integer): Boolean; begin Result := False; end;
function dep_00705944: TM; begin Result := nil; end;
function dep_00710248(O: TObject): TG; begin Result := nil; end;
function sub_0067B66C(A, B: Integer): Boolean; stdcall;
var L: TX;
begin
  Result := False;
  L := nil;
  try
    L := dep_004305D0.dep_00434D58;
    if dep_004E62A8.dep_004E659C(A, L, 0) then
      Result := dep_00710248(dep_00705944.F4C).dep_00770A50(B, L.FC);
  finally
    L.Free;
  end;
end;
end.
