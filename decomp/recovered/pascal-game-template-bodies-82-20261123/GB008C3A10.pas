unit GB008C3A10;
interface
type
TL = class(TObject)
  function dep_0089DF38(P: TObject): Integer;
  function dep_0089DD90(P: TObject): Integer;
end;
var
  dep_009059BC: TObject;
function dep_008C3A98: TL;
procedure sub_008C3A10(P: TObject);
implementation
function TL.dep_0089DF38(P: TObject): Integer; begin Result := 0; end;
function TL.dep_0089DD90(P: TObject): Integer; begin Result := 0; end;
function dep_008C3A98: TL; begin Result := nil; end;
procedure sub_008C3A10(P: TObject);
begin
  if dep_009059BC <> P then begin
    if (dep_009059BC <> nil) and (dep_008C3A98.dep_0089DF38(dep_009059BC) = -1) then
      dep_008C3A98.dep_0089DD90(dep_009059BC);
    dep_009059BC := P;
  end;
end;
end.
