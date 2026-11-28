unit GB005B3634p0;
interface
type
TL = class(TObject) Pad: array[4..$B] of Byte; FC: Integer;
  function dep_0089DF30(I: Cardinal; P: Integer): TObject; end;
TX = class(TObject)
  F4: TL;
  F8: TL;
  function sub_005B3634(I: Cardinal; P: Integer): TObject;
end;
implementation
function TL.dep_0089DF30(I: Cardinal; P: Integer): TObject; begin Result := nil; end;
function TX.sub_005B3634(I: Cardinal; P: Integer): TObject;

begin
  if I < F8.FC then Result := F8.dep_0089DF30(I, P) else Result := nil;
end;
end.
