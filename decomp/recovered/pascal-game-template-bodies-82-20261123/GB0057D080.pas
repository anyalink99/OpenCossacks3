unit GB0057D080;
interface
type
TQ = class(TObject)
  Pad0: array[0..$140-5] of Byte;
  F140: Pointer;
end;
TP = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TQ;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TP;
  F34: TObject;
  F38: TP;
  F3C: Byte;
  function sub_0057D080: Pointer;
end;
function dep_0057A2B4(O: TObject): Pointer;
implementation
function dep_0057A2B4(O: TObject): Pointer; begin Result := nil; end;
function TX.sub_0057D080: Pointer;
begin
  if F3C = 1 then begin
    Result := dep_0057A2B4(F34);
    Exit;
  end else if F3C = 2 then
    Result := F30.F30.F140
  else if F3C = 3 then
    Result := F38.F30.F140
  else
    Result := nil;
end;
end.
