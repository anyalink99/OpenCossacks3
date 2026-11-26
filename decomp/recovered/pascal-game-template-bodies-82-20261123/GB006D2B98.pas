unit GB006D2B98;
interface
type
TQ = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Pointer;
end;
TP = class(TObject)
  function dep_00568C70: Pointer;
end;
TO1 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TQ;
  FA4: TP;
end;
var
  dep_007C3160: TClass;
  dep_004C6DAC: TClass;
function dep_004CC5C8(P: Pointer): TO1;
function sub_006D2B98(P: Pointer): Pointer;
implementation
function TP.dep_00568C70: Pointer; begin Result := nil; end;
function dep_004CC5C8(P: Pointer): TO1; begin Result := nil; end;
function sub_006D2B98(P: Pointer): Pointer;
var O: TO1;
begin
  Result := nil;
  O := dep_004CC5C8(P);
  if O <> nil then
    if O is dep_007C3160 then
      Result := O.FA4.dep_00568C70
    else if O.InheritsFrom(dep_004C6DAC) then
      Result := O.FA0.F38;
end;
end.
