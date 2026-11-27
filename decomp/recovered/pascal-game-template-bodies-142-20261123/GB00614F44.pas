unit GB00614F44;
interface
type
TI = class(TObject)
  procedure dep_007C4DB0(P: TObject);
end;
TL = class(TObject)
  F4: Integer;
  F8: Pointer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Boolean;
  F10: TL;
  function dep_004CC5C8: TObject;
  procedure sub_00614F44(P: TObject);
end;
implementation
procedure TI.dep_007C4DB0(P: TObject); begin end;
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function TX.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TX.sub_00614F44(P: TObject);
  procedure dep_00614EE4(O: TObject);
  begin
    if O = P then ;
  end;
var I: Integer;
begin
  if FC then
    dep_00614EE4(dep_004CC5C8)
  else
    for I := F10.FC - 1 downto 0 do
      F10.dep_0089DF30(I).dep_007C4DB0(P);
end;
end.
