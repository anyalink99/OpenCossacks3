unit GB00617E14;
interface
type
TL = class(TObject)
  Pad: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): Pointer;
end;
TX = class(TObject)
  F4: TL;
  function sub_00617E14(I: Integer): Pointer;
end;
implementation
function TL.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
function TX.sub_00617E14(I: Integer): Pointer;
begin
  repeat
  Self := Self;
  if (I >= 0) and (I < F4.FC) then Result := F4.dep_0089DF30(I) else Result := nil;
  until True;
end;
end.
