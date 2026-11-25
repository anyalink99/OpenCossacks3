unit GB005894FC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TCol = class(TObject)
  function dep_0058486C: TVec4;
end;
TItem = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  Pad1: array[0..$2C-$14-1] of Byte;
  F2C: TCol;
end;
TRow = class(TObject)
  function dep_00587600(J: Integer): TItem;
end;
TSrc = class(TObject)
  function dep_00872EC8: Word;
  function dep_00872EE0: Word;
  function dep_00872EEC: Word;
end;
TL38 = class(TObject)
  function dep_00585A24: Integer;
  function dep_005859F0(I: Integer): TItem;
end;
TW3C = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Single;
end;
TOb = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
  Pad1: array[0..$C8-$18-1] of Byte;
  FC8: Integer;
  Pad2: array[0..3] of Byte;
  FD0: Integer;
  FD4: Integer;
end;
TV005894FC = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TSrc;
  F38: TL38;
  F3C: TW3C;
  function dep_0058840C: TItem;
  function dep_005882C0(I: Integer): TRow;
  function dep_005882D8(A, B: TCol; T: Single): TVec4;
  function dep_0058A9D4: TOb;
  function sub_005894FC: TVec4;
end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4;
implementation
function TCol.dep_0058486C: TVec4; begin end;
function TRow.dep_00587600(J: Integer): TItem; begin Result := nil; end;
function TSrc.dep_00872EC8: Word; begin Result := 0; end;
function TSrc.dep_00872EE0: Word; begin Result := 0; end;
function TSrc.dep_00872EEC: Word; begin Result := 0; end;
function TL38.dep_00585A24: Integer; begin Result := 0; end;
function TL38.dep_005859F0(I: Integer): TItem; begin Result := nil; end;
function TV005894FC.dep_0058840C: TItem; begin Result := nil; end;
function TV005894FC.dep_005882C0(I: Integer): TRow; begin Result := nil; end;
function TV005894FC.dep_005882D8(A, B: TCol; T: Single): TVec4; begin end;
function TV005894FC.dep_0058A9D4: TOb; begin Result := nil; end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4; begin end;
function TV005894FC.sub_005894FC: TVec4;
var O: TOb;
begin
  if dep_0058840C <> nil then
    Result := dep_0058840C.F2C.dep_0058486C
  else if F34 <> nil then
    Result := dep_005882D8(dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0).F2C,
      dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0 + 1).F2C, F34.dep_00872EEC / 60)
  else
    Result := dep_004A21E8(128 / 255, 128 / 255, 128 / 255, 1);
  O := dep_0058A9D4;
  if O <> nil then
    if (O.F14 >= 0) and (O.F14 < F38.dep_00585A24) then
      Result := dep_004A2DB0(Result, F38.dep_005859F0(O.F14).F2C.dep_0058486C, F3C.F28)
    else
      Result := dep_004A2DB0(Result, dep_005882D8(dep_005882C0(O.FC8 - 1).dep_00587600(O.FD0).F2C,
        dep_005882C0(O.FC8 - 1).dep_00587600(O.FD0 + 1).F2C, O.FD4 / 60), F3C.F28);
end;
end.
