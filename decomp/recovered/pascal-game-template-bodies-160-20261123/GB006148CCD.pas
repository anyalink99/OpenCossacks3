unit GB006148CCD;
interface
type
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TL;
  function sub_006148CC(I: Integer): Pointer;
end;
implementation
function TL.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
function TX.sub_006148CC(I: Integer): Pointer;
begin
  repeat
    if (I >= 0) and (I < F10.FC) then Result := F10.dep_0089DF30(I) else Result := nil;
    Self := Self;
  until True;
end;
end.
