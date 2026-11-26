unit GB008CB514;
interface
type TQ = class(TObject)
  function dep_0051B760: Pointer;
end;
TX = class(TObject)
  Pad: array[0..$39C-5] of Byte;
  F39C: Pointer;
  Pad2: array[0..$3B0-$3A0-1] of Byte;
  F3B0: TQ;
  Pad3: array[0..3] of Byte;
  F3B8: Boolean;
  procedure dep_00478FCC;
  function sub_008CB514: Boolean;
end;
implementation
function TQ.dep_0051B760: Pointer; begin Result := nil; end;
procedure TX.dep_00478FCC; begin end;
function TX.sub_008CB514: Boolean;
var O: TQ;
begin
  try
    O := F3B0;
    Result := (O = nil) or (O.dep_0051B760 = nil);
  except
    Result := True;
    F39C := nil;
    F3B0 := nil;
    F3B8 := False;
    dep_00478FCC;
  end;
end;
end.
