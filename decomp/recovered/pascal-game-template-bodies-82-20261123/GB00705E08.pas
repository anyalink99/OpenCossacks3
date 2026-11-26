unit GB00705E08;
interface
type
TR = class(TObject)
  Pad0: array[0..$B8-5] of Byte;
  FB8: TObject;
end;
TQ = class(TObject)
  function dep_007101F0: TR;
end;
TX = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TQ;
  function sub_00705E08: TObject;
end;
implementation
function TQ.dep_007101F0: TR; begin Result := nil; end;
function TX.sub_00705E08: TObject;
begin
  Result := nil;
  Result := Result;
  if (F4C <> nil) and (F4C.dep_007101F0 <> nil) and (F4C.dep_007101F0.FB8 <> nil) then
    Result := F4C.dep_007101F0.FB8;
end;
end.
