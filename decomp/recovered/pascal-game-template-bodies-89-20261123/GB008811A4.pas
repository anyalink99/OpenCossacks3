unit GB008811A4;
interface
type
TI = class(TObject)
  procedure dep_0087E460(P: Pointer);
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TL;
  procedure sub_008811A4;
end;
implementation
procedure TI.dep_0087E460(P: Pointer); begin end;
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TX.sub_008811A4;
begin
  while FA0.FC > 0 do
    FA0.dep_0089DF30(FA0.FC - 1).dep_0087E460(nil);
end;
end.
