unit GB00770AF0;
interface
type
TC004E6FDC = class(TObject) end;
TImg = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TObject;
end;
TImgHolder = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TObject;
end;
TMat = class(TObject)
  procedure dep_004EBF9C(const S: string);
  procedure dep_004EC124(B: Boolean);
end;
TMatRef = class(TObject)
  function dep_004EF158: TMat;
end;
TItem = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TMatRef;
end;
TList1 = class(TObject)
  function dep_00870B20(A, B: Integer): TItem;
end;
TF268 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TList1;
end;
TF2BC = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TMatRef;
  Pad1: array[0..395] of Byte;
  F230: TMatRef;
  F234: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..611] of Byte;
  F268: TF268;
  Pad1: array[0..79] of Byte;
  F2BC: TF2BC;
  function sub_00770AF0(A, B: Integer): Boolean;
end;
implementation
procedure TMat.dep_004EBF9C(const S: string); begin end;
procedure TMat.dep_004EC124(B: Boolean); begin end;
function TMatRef.dep_004EF158: TMat; begin Result := nil; end;
function TList1.dep_00870B20(A, B: Integer): TItem; begin Result := nil; end;
function TX.sub_00770AF0(A, B: Integer): Boolean;
var O: TItem;
begin
  Result := False;
  O := F268.F1C.dep_00870B20(A, B);
  if O = nil then Exit;
  if not (TImgHolder(O.F18.dep_004EF158).F24 is TC004E6FDC) then
    O.F18.dep_004EF158.dep_004EBF9C('TOSWRefTextureImage');
  if F2BC.F234 then
    TImg(TImgHolder(O.F18.dep_004EF158).F24).F28 := TImgHolder(F2BC.F230.dep_004EF158).F24
  else
    TImg(TImgHolder(O.F18.dep_004EF158).F24).F28 := TImgHolder(F2BC.FA0.dep_004EF158).F24;
  O.F18.dep_004EF158.dep_004EC124(False);
  Result := True;
end;
end.
