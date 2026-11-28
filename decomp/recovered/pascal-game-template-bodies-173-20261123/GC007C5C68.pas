unit GC007C5C68;
interface
type
TFD8 = class(TObject)
  Pad: array[4..$B] of Byte;
  FC: TObject;
end;
TMgr = class(TObject)
  procedure dep_0080C7D0(O: TFD8);
  function dep_0080C728(A: Integer; const S: string): TFD8;
end;
TG = class(TObject)
  function dep_00710220: TMgr;
  function dep_00710238: Integer;
end;
var dep_008FA508: TG;
implementation
procedure TMgr.dep_0080C7D0(O: TFD8); begin end;
function TMgr.dep_0080C728(A: Integer; const S: string): TFD8; begin Result := nil; end;
function TG.dep_00710220: TMgr; begin Result := nil; end;
function TG.dep_00710238: Integer; begin Result := 0; end;
end.
