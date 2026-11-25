unit GB0058A6F0;
interface
type
TW1 = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Single;
end;
TW2 = class(TObject)
  function dep_00587600(I: Integer): TW1;
end;
TW3 = class(TObject)
  function dep_00872EC8: Word;
  function dep_00872EE0: Word;
  function dep_00872EEC: Word;
end;
TW4 = class(TObject)
  function dep_00585A24: Integer;
  function dep_005859F0(I: Integer): TW1;
end;
TW5 = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Single;
end;
TW6 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
  Pad1: array[0..$C8-$18-1] of Byte;
  FC8: Integer;
  Pad2: array[0..3] of Byte;
  FD0: Integer;
  FD4: Integer;
end;
TV0058A6F0 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TW3;
  F38: TW4;
  F3C: TW5;
  function dep_0058840C: TW1;
  function dep_005882C0(I: Integer): TW2;
  function dep_0058A9D4: TW6;
  function sub_0058A6F0: Single;
end;
function dep_004A2B6C(A, B, T: Single): Single;
implementation
function TW2.dep_00587600(I: Integer): TW1; begin Result := nil; end;
function TW3.dep_00872EC8: Word; begin Result := 0; end;
function TW3.dep_00872EE0: Word; begin Result := 0; end;
function TW3.dep_00872EEC: Word; begin Result := 0; end;
function TW4.dep_00585A24: Integer; begin Result := 0; end;
function TW4.dep_005859F0(I: Integer): TW1; begin Result := nil; end;
function TV0058A6F0.dep_0058840C: TW1; begin Result := nil; end;
function TV0058A6F0.dep_005882C0(I: Integer): TW2; begin Result := nil; end;
function TV0058A6F0.dep_0058A9D4: TW6; begin Result := nil; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function TV0058A6F0.sub_0058A6F0: Single;
var X: TW6;
begin
  if dep_0058840C <> nil then
    Result := dep_0058840C.F50
  else if F34 <> nil then
    Result := dep_004A2B6C(dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0).F50,
      dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0 + 1).F50,
      F34.dep_00872EEC / 60)
  else
    Result := 1;
  X := dep_0058A9D4;
  if X <> nil then
    if (X.F14 >= 0) and (X.F14 < F38.dep_00585A24) then
      Result := dep_004A2B6C(Result, F38.dep_005859F0(X.F14).F50, F3C.F28)
    else
      Result := dep_004A2B6C(Result,
        dep_004A2B6C(dep_005882C0(X.FC8 - 1).dep_00587600(X.FD0).F50,
          dep_005882C0(X.FC8 - 1).dep_00587600(X.FD0 + 1).F50, X.FD4 / 60),
        F3C.F28);
end;
end.
