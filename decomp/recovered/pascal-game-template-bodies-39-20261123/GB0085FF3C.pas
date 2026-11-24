unit GB0085FF3C;
interface
type
TV0085FF3C = class;
TW0085FF3C_1 = class;
TW0085FF3C_2 = class;
TW0085FF3C_3 = class;
TV0085FF3C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Boolean;
  Pad1: array[0..6] of Byte;
  F18: TW0085FF3C_1;
  procedure sub_0085FF3C;
end;
TW0085FF3C_1 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0086032C(P0: Integer): TW0085FF3C_2;
end;
TW0085FF3C_2 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW0085FF3C_3;
  F38: Boolean;
end;
TW0085FF3C_3 = class(TObject)
  function dep_004056C0: Integer;
end;
procedure dep_00860F28(P0: TObject);
implementation
function TW0085FF3C_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW0085FF3C_1.dep_0086032C(P0: Integer): TW0085FF3C_2;
begin Result := nil; end;
function TW0085FF3C_3.dep_004056C0: Integer;
begin Result := 0; end;
procedure dep_00860F28(P0: TObject);
begin end;
procedure TV0085FF3C.sub_0085FF3C;
var L0: Integer; I1: Integer;
begin
  if not F10 then Exit;
  L0 := F18.dep_00425DDC;
  for I1 := (L0 - 1) downto 0 do begin
if (F18.dep_0086032C(I1).F38) and (F18.dep_0086032C(I1).F34.dep_004056C0 > 0) then begin
dep_00860F28(F18.dep_0086032C(I1));
end;
end;
end;
end.
