unit GB00754088v0;
interface
type
TQ = class(TObject)
  F4: TQ;
  Pad0: array[0..11] of Byte;
  F14: TQ;
  Pad1: array[0..3] of Byte;
  F1C: TQ;
  F20: TQ;
  Pad2: array[0..7] of Byte;
  F2C: TQ;
  Pad3: array[0..7] of Byte;
  F38: TQ;
  Pad4: array[0..19] of Byte;
  F50: TQ;
  Pad5: array[0..7] of Byte;
  F5C: TQ;
  Pad6: array[0..7] of Byte;
  F68: TQ;
  Pad7: array[0..43] of Byte;
  F98: TQ;
  Pad8: array[0..3] of Byte;
  FA0: TQ;
  Pad9: array[0..7] of Byte;
  FAC: TQ;
  Pad10: array[0..11] of Byte;
  FBC: TQ;
  FC0: TQ;
  Pad11: array[0..139] of Byte;
  F150: TQ;
  procedure dep_004C0464;
  procedure dep_004C04C8;
  procedure dep_008710C8;
  procedure dep_00544A54;
  procedure dep_00871848;
  function dep_00753880: TQ;
  function dep_0075386C: TQ;
  function dep_0059E024: Boolean;
  procedure dep_00584398;
  procedure dep_004F0E78;
  procedure dep_005682EC;
  procedure sub_00754088(B: Boolean);
end;
function dep_004BFA1C: TQ;
implementation
function dep_004BFA1C: TQ; begin Result := nil; end;
procedure TQ.dep_004C0464; begin end;
procedure TQ.dep_004C04C8; begin end;
procedure TQ.dep_008710C8; begin end;
procedure TQ.dep_00544A54; begin end;
procedure TQ.dep_00871848; begin end;
function TQ.dep_00753880: TQ; begin end;
function TQ.dep_0075386C: TQ; begin end;
function TQ.dep_0059E024: Boolean; begin Result := False; end;
procedure TQ.dep_00584398; begin end;
procedure TQ.dep_004F0E78; begin end;
procedure TQ.dep_005682EC; begin end;
procedure TQ.sub_00754088(B: Boolean);
var T, L: TQ;
begin
  try
    L := nil;
    if B and (dep_00753880 <> nil) and (dep_00753880.F50 <> nil) then begin
      if dep_004BFA1C = nil then L := dep_00753880.F50.F20;
      if L <> nil then L.dep_004C0464;
    end;
    F68.F1C.dep_008710C8;
    F20.dep_00544A54;
    F5C.F1C.dep_008710C8;
    F98.dep_00871848;
    if dep_0075386C.dep_0059E024 then dep_0075386C.FBC.dep_00584398;
    dep_0075386C.FC0.dep_00584398;
    F14.F5C.F2C.F4.dep_004F0E78;
    dep_0075386C.FAC.FA0.F38.dep_004F0E78;
    FA0.dep_005682EC;
    F150.F38.dep_004F0E78;
    if B and (L <> nil) then L.dep_004C04C8;
  except
  end;
end;
end.
