unit GB005DCB74;
interface
type
TL = class(TObject)
  constructor dep_008986C0;
  function dep_0089917C(P: Pointer): Boolean;
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): Pointer;
end;
TLC = class of TL;
TQ = class(TObject)
  procedure dep_005DCA04(P: Pointer);
end;
TX = class(TObject)
  procedure dep_00425D38;
  function dep_005DCBE0: TQ;
  procedure sub_005DCB74(P: Pointer);
end;
var dep_00894E68: TLC;
implementation
constructor TL.dep_008986C0; begin end;
function TL.dep_0089917C(P: Pointer): Boolean; begin Result := False; end;
function TL.dep_0089909C: Integer; begin Result := 0; end;
function TL.dep_008990A4(I: Integer): Pointer; begin Result := nil; end;
procedure TQ.dep_005DCA04(P: Pointer); begin end;
procedure TX.dep_00425D38; begin end;
function TX.dep_005DCBE0: TQ; begin Result := nil; end;
procedure TX.sub_005DCB74(P: Pointer);
var I: Integer; L: TL;
begin
  L := dep_00894E68.dep_008986C0;
  dep_00425D38;
  if L.dep_0089917C(P) then
    for I := 0 to L.dep_0089909C - 1 do
      dep_005DCBE0.dep_005DCA04(L.dep_008990A4(I));
  L.Free;
end;
end.
