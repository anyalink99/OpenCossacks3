//@TS.sub_0087DBA0
unit GB0087DBA0;
interface
type
TI = class(TObject)
  procedure dep_00879C28(P: Pointer);
end;
TL = class(TObject)
  F4: Integer;
  F8: Pointer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TS = class(TObject)
  Pad: array[0..$A0-5] of Byte;
  FA0: TL;
  procedure sub_0087DBA0;
end;
implementation
procedure TI.dep_00879C28(P: Pointer); begin end;
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TS.sub_0087DBA0;
begin
  while FA0.FC > 0 do
    FA0.dep_0089DF30(FA0.FC - 1).dep_00879C28(nil);
end;
end.
