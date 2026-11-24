unit GB0083FBA4;
interface
type
TV0083FBA4 = class;
TW0083FBA4_1 = class;
TW0083FBA4_2 = class;
TW0083FBA4_3 = class;
TV0083FBA4 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW0083FBA4_2;
  Pad1: array[0..19] of Byte;
  F28: AnsiString;
  F2C: Integer;
  function sub_0083FBA4: Integer;
end;
TW0083FBA4_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0083FBA4_3;
end;
TW0083FBA4_2 = class(TObject)
  function dep_00863AA0(P0: Integer): TW0083FBA4_1;
  function dep_00863C3C(const P0: AnsiString): Integer;
end;
TW0083FBA4_3 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TW0083FBA4_2.dep_00863AA0(P0: Integer): TW0083FBA4_1;
begin Result := nil; end;
function TW0083FBA4_2.dep_00863C3C(const P0: AnsiString): Integer;
begin Result := 0; end;
function TW0083FBA4_3.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV0083FBA4.sub_0083FBA4: Integer;
begin
  if (Pointer(F10.dep_00863AA0(F2C)) = nil) or (not F10.dep_00863AA0(F2C).F8.dep_0040BE30(F28)) then begin
F2C := F10.dep_00863C3C(F28);
end;
  Result := F2C;
end;
end.
