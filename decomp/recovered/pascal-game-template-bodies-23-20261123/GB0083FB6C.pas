unit GB0083FB6C;
interface
type
TV0083FB6C = class;
TW0083FB6C_1 = class;
TV0083FB6C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW0083FB6C_1;
  Pad1: array[0..43] of Byte;
  F40: Integer;
  F44: Integer;
  function sub_0083FB6C: Integer;
end;
TW0083FB6C_1 = class(TObject)
  function dep_00863C3C(P0: Integer): Integer;
end;
implementation
function TW0083FB6C_1.dep_00863C3C(P0: Integer): Integer;
begin Result := 0; end;
function TV0083FB6C.sub_0083FB6C: Integer;
begin
  if F44 = -2 then begin
F44 := F10.dep_00863C3C(F40);
end;
  Result := F44;
end;
end.
