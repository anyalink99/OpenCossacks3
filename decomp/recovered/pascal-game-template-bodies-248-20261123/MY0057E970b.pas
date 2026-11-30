unit MY0057E970b;
interface
type
TC00894E68 = class(TObject)
  constructor dep_008986C0;
  function dep_0089917C(P: Pointer): Boolean;
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): Pointer;
end;
TY = class(TObject)
  procedure dep_0057E478(P: Pointer);
end;
TX = class(TObject)
  procedure dep_00425D38;
  function dep_0057E5E8: TY;
  procedure sub_0057E970(P: Pointer);
end;
implementation
constructor TC00894E68.dep_008986C0; begin end;
function TC00894E68.dep_0089917C(P: Pointer): Boolean; begin Result := False; end;
function TC00894E68.dep_0089909C: Integer; begin Result := 0; end;
function TC00894E68.dep_008990A4(I: Integer): Pointer; begin Result := nil; end;
procedure TY.dep_0057E478(P: Pointer); begin end;
procedure TX.dep_00425D38; begin end;
function TX.dep_0057E5E8: TY; begin Result := nil; end;
procedure TX.sub_0057E970(P: Pointer);
var L: TC00894E68; I: Integer;
begin
  dep_00425D38;
  if P = nil then Exit;
  L := TC00894E68.dep_008986C0;
  if L.dep_0089917C(P) then
    for I := 0 to L.dep_0089909C - 1 do
      dep_0057E5E8.dep_0057E478(L.dep_008990A4(I));
  L.Free;
end;
end.
