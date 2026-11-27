unit GB00828528e;
interface
type
TL = class(TObject)
  Pad: array[4..$B] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): Pointer;
end;
TX = class(TObject)
  Pad: array[4..$18F] of Byte;
  F190: TL;
  function sub_00828528(I: Integer): Pointer;
end;
implementation
function TL.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
function TX.sub_00828528(I: Integer): Pointer;
begin
  repeat
  if (I > 0) and (I < F190.FC) then Result := F190.dep_0089DF30(I) else Result := nil;
  Self := Self;
  until True;
end;
end.
