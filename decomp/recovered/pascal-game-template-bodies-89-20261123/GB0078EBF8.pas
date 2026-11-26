unit GB0078EBF8;
interface
type
TL = class(TObject)
  function dep_0089DF38(P: Pointer): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TL;
  F14: TL;
  function sub_0078EBF8(P: Pointer): Boolean;
end;
implementation
function TL.dep_0089DF38(P: Pointer): Integer; begin Result := 0; end;
function TX.sub_0078EBF8(P: Pointer): Boolean;
begin
  if (F14.dep_0089DF38(P) = -1) and (F10.dep_0089DF38(P) = -1) then Result := True
  else Result := False;
end;
end.
