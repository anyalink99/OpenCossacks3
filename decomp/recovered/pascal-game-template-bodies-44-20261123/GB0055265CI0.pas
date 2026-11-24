unit GB0055265CI0;
interface
type
TW0055265C_0 = class;
TW0055265C_1 = class;
TV0055265C = class;
TW0055265C_3 = class;
TW0055265C_0 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: TW0055265C_1;
end;
TW0055265C_1 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW0055265C_3;
end;
TV0055265C = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW0055265C_0;
  procedure dep_005526A4(P0: Integer);
  procedure sub_0055265C(A: Integer);
end;
TW0055265C_3 = class(TObject)
  function dep_004F0DB4(P0: Integer): Integer;
end;
implementation
procedure TV0055265C.dep_005526A4(P0: Integer);
begin end;
function TW0055265C_3.dep_004F0DB4(P0: Integer): Integer;
begin Result := 0; end;
procedure TV0055265C.sub_0055265C(A: Integer);
begin
  if (FA0.F38) = nil then Exit;
  dep_005526A4((FA0.F38).F34.dep_004F0DB4(A));
end;
end.
