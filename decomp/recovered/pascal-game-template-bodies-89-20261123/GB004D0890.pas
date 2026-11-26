//@TS.sub_004D0890
unit GB004D0890;
interface
type
TL = class(TObject)
  F4: Integer;
  F8: Pointer;
  FC: Integer;
  function dep_0089DF30(I: Integer): Pointer;
end;
TS = class(TObject)
  Pad: array[0..$44-5] of Byte;
  F44: TL;
  function sub_004D0890: Pointer;
end;
implementation
function TL.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
function TS.sub_004D0890: Pointer;
var I: Integer;
begin
  Result := nil;
  for I := 0 to F44.FC - 1 do begin
    Result := F44.dep_0089DF30(I);
    if Result <> nil then Exit;
  end;
end;
end.
