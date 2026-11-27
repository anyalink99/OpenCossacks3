unit GB0058AAD8;
interface
{$A-}
type
TVec4 = record X, Y, Z, W: Single; end;
TA = Integer;
TE = class(TObject)
  Pad0: array[0..$41-5] of Byte;
  FC: TA;
end;
TR = class(TObject)
  function dep_00587600(I: Integer): TE;
end;
TL = class(TObject)
  function dep_005859F0(I: Integer): TE;
  function dep_00585A24: Integer;
end;
TQ = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Single;
end;
TOb = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
  Pad1: array[0..$C8-$18-1] of Byte;
  FC8: Integer;
  Pad2: array[0..$D0-$CC-1] of Byte;
  FD0: Integer;
  FD4: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TL;
  F3C: TQ;
  function dep_0058A9D4: TOb;
  function dep_005882C0(I: Integer): TR;
  function dep_005882D8(A, B: TA; S: Single): TVec4;
  function sub_0058AAD8(const P: TVec4): TVec4;
end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4;
function dep_0058486C(C: TA): TVec4;
implementation

function TR.dep_00587600(I: Integer): TE; begin Result := nil; end;
function TL.dep_005859F0(I: Integer): TE; begin Result := nil; end;
function TL.dep_00585A24: Integer; begin Result := 0; end;
function TX.dep_0058A9D4: TOb; begin Result := nil; end;
function TX.dep_005882C0(I: Integer): TR; begin Result := nil; end;
function TX.dep_005882D8(A, B: TA; S: Single): TVec4; begin end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4; begin end;
function dep_0058486C(C: TA): TVec4; begin end;
function TX.sub_0058AAD8(const P: TVec4): TVec4;
var O: TOb;
begin
  Result := P;
  O := dep_0058A9D4;
  if O <> nil then
    if (O.F14 >= 0) and (O.F14 < F38.dep_00585A24) then
      Result := dep_004A2DB0(Result, dep_0058486C(F38.dep_005859F0(O.F14).FC), F3C.F28)
    else
      Result := dep_004A2DB0(Result, dep_005882D8(dep_005882C0(O.FC8 - 1).dep_00587600(O.FD0).FC,
        dep_005882C0(O.FC8 - 1).dep_00587600(O.FD0 + 1).FC, O.FD4 / 60), F3C.F28);
end;
end.
