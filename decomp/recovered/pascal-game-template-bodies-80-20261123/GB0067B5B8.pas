unit GB0067B5B8;
interface
type
TBmp = class(TObject)
  constructor dep_00437030;
end;
TBmpC = class of TBmp;
TA = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(F: Word; I: Integer): TObject;
end;
T248 = class(TObject)
  function dep_00770A50(B: Integer; Y: TBmp): Boolean;
end;
T4C = class(TObject)
  function dep_007144C0(X: TObject; Y: TBmp): Boolean;
  function dep_00710248: T248;
end;
TM = class(TObject)
  Pad0: array[0..$4C-4-1] of Byte;
  F4C: T4C;
end;
function dep_00705944: TM;
function sub_0067B5B8(A: TA; B: Integer): Boolean; stdcall;
var dep_0043087C: TBmpC;
implementation
constructor TBmp.dep_00437030; begin end;
function TA.dep_004C3618: Boolean; begin end;
function TA.dep_004C32FC(F: Word; I: Integer): TObject; begin end;
function T248.dep_00770A50(B: Integer; Y: TBmp): Boolean; begin end;
function T4C.dep_007144C0(X: TObject; Y: TBmp): Boolean; begin end;
function T4C.dep_00710248: T248; begin end;
function dep_00705944: TM; begin end;
function sub_0067B5B8(A: TA; B: Integer): Boolean; stdcall;
var Y: TBmp; X: TObject;
begin
  Result := False;
  X := nil;
  Y := nil;
  try
    if A.dep_004C3618 then
    begin
      X := A.dep_004C32FC($40, 0);
      Y := dep_0043087C.dep_00437030;
      if dep_00705944.F4C.dep_007144C0(X, Y) then
        Result := dep_00705944.F4C.dep_00710248.dep_00770A50(B, Y);
    end;
  finally
    X.Free;
    Y.Free;
  end;
end;
end.
