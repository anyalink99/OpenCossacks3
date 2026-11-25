//sym TV0058A234.sub_0058A234
unit GB0058A234;
interface
type
TK = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: Single;
end;
TR = class(TObject)
  function dep_00587600(I: Integer): TK;
end;
TT = class(TObject)
  function dep_00872EC8: Word;
  function dep_00872EE0: Word;
  function dep_00872EEC: Word;
end;
TL = class(TObject)
  function dep_00585A24: Integer;
  function dep_005859F0(I: Integer): TK;
end;
TQ = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Single;
end;
TOb = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  Pad1: array[0..175] of Byte;
  FC8: Integer;
  Pad2: Integer;
  FD0: Integer;
  FD4: Integer;
end;
TV0058A234 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TT;
  F38: TL;
  F3C: TQ;
  function dep_0058840C: TK;
  function dep_005882C0(I: Integer): TR;
  function dep_0058A9D4: TOb;
  function sub_0058A234: Single;
end;
function dep_004A2B6C(A, B, T: Single): Single;
implementation
function TR.dep_00587600(I: Integer): TK; begin Result := nil; end;
function TT.dep_00872EC8: Word; begin Result := 0; end;
function TT.dep_00872EE0: Word; begin Result := 0; end;
function TT.dep_00872EEC: Word; begin Result := 0; end;
function TL.dep_00585A24: Integer; begin Result := 0; end;
function TL.dep_005859F0(I: Integer): TK; begin Result := nil; end;
function TV0058A234.dep_0058840C: TK; begin Result := nil; end;
function TV0058A234.dep_005882C0(I: Integer): TR; begin Result := nil; end;
function TV0058A234.dep_0058A9D4: TOb; begin Result := nil; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function TV0058A234.sub_0058A234: Single;
var O: TOb;
begin
  if dep_0058840C <> nil then
    Result := dep_0058840C.F54
  else if F34 <> nil then
    Result := dep_004A2B6C(dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0).F54,
      dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0 + 1).F54, F34.dep_00872EEC / 60)
  else
    Result := 1;
  O := dep_0058A9D4;
  if O <> nil then
    if (O.F14 >= 0) and (O.F14 < F38.dep_00585A24) then
      Result := dep_004A2B6C(Result, F38.dep_005859F0(O.F14).F54, F3C.F28)
    else
      Result := dep_004A2B6C(Result, dep_004A2B6C(dep_005882C0(O.FC8 - 1).dep_00587600(O.FD0).F54,
        dep_005882C0(O.FC8 - 1).dep_00587600(O.FD0 + 1).F54, O.FD4 / 60), F3C.F28);
end;
end.
