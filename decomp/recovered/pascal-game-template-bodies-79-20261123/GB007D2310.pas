unit GB007D2310;
interface
type
TVec3 = record X, Y, Z: Single; end;
TE = class(TObject)
  F4: TVec3;
end;
TL = class(TObject)
  function dep_0089DF30(I: Integer): TE;
end;
TV = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  F10: TVec3;
  F1C: Boolean;
  Pad1: array[0..2] of Byte;
  F20: TVec3;
  Pad2: array[0..$44-$2C-1] of Byte;
  F44: Cardinal;
  function dep_007D1E20: Integer;
  procedure sub_007D2310(V: TVec3);
end;
implementation
function TL.dep_0089DF30(I: Integer): TE; begin Result := nil; end;
function TV.dep_007D1E20: Integer; begin Result := 0; end;
procedure TV.sub_007D2310(V: TVec3);
begin
  F20 := V;
  if F1C then F10 := V
  else if F44 < dep_007D1E20 then FC.dep_0089DF30(F44).F4 := V
  else if dep_007D1E20 > 0 then FC.dep_0089DF30(dep_007D1E20 - 1).F4 := V;
end;
end.
