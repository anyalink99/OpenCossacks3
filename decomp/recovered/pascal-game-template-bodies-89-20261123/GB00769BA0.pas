//@TS.sub_00769BA0
unit GB00769BA0;
interface
type
TL = class(TObject)
  function dep_0089DF38(P: Pointer): Integer;
  procedure dep_0089DD90(P: Pointer);
end;
TS = class(TObject)
  procedure sub_00769BA0;
end;
var dep_009051B4: TL;
implementation
function TL.dep_0089DF38(P: Pointer): Integer; begin Result := 0; end;
procedure TL.dep_0089DD90(P: Pointer); begin end;
procedure TS.sub_00769BA0;
begin
  if dep_009051B4.dep_0089DF38(Pointer(Self)) < 0 then dep_009051B4.dep_0089DD90(Pointer(Self));
end;
end.
