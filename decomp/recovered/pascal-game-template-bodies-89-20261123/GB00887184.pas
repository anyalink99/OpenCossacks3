unit GB00887184;
interface
type
TI = class(TObject)
  procedure dep_0088550C(P: Pointer);
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TL;
  procedure sub_00887184;
end;
implementation
procedure TI.dep_0088550C(P: Pointer); begin end;
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TX.sub_00887184;
begin
  while FA0.FC > 0 do
    FA0.dep_0089DF30(FA0.FC - 1).dep_0088550C(nil);
end;
end.
