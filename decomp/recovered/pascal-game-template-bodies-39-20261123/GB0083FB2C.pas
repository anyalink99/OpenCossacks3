unit GB0083FB2C;
interface
type
TV0083FB2C = class;
TW0083FB2C_1 = class;
TW0083FB2C_2 = class;
TW0083FB2C_3 = class;
TV0083FB2C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW0083FB2C_2;
  Pad1: array[0..35] of Byte;
  F38: AnsiString;
  F3C: Integer;
  function sub_0083FB2C: Integer;
end;
TW0083FB2C_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0083FB2C_3;
end;
TW0083FB2C_2 = class(TObject)
  function dep_00863AA0(P0: Integer): TW0083FB2C_1;
  function dep_00863C3C(const P0: AnsiString): Integer;
end;
TW0083FB2C_3 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TW0083FB2C_2.dep_00863AA0(P0: Integer): TW0083FB2C_1;
begin Result := nil; end;
function TW0083FB2C_2.dep_00863C3C(const P0: AnsiString): Integer;
begin Result := 0; end;
function TW0083FB2C_3.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV0083FB2C.sub_0083FB2C: Integer;
begin
  if (Pointer(F10.dep_00863AA0(F3C)) = nil) or (not F10.dep_00863AA0(F3C).F8.dep_0040BE30(F38)) then begin
F3C := F10.dep_00863C3C(F38);
end;
  Result := F3C;
end;
end.
