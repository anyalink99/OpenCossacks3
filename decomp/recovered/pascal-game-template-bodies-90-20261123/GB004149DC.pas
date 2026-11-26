unit GB004149DC;
interface
function sub_004149DC(P: PByte): Pointer;
implementation
function sub_004149DC(P: PByte): Pointer;
begin
  if P^ = $E8 then begin
    Inc(P);
    Result := Pointer(Integer(P) + 4 + PInteger(P)^);
  end else Result := nil;
end;
end.
