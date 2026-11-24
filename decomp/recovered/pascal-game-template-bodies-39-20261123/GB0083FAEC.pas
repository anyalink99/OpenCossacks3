unit GB0083FAEC;
interface
type
TV0083FAEC = class;
TW0083FAEC_1 = class;
TW0083FAEC_2 = class;
TW0083FAEC_3 = class;
TV0083FAEC = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW0083FAEC_2;
  Pad1: array[0..27] of Byte;
  F30: AnsiString;
  F34: Integer;
  function sub_0083FAEC: Integer;
end;
TW0083FAEC_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0083FAEC_3;
end;
TW0083FAEC_2 = class(TObject)
  function dep_00863AA0(P0: Integer): TW0083FAEC_1;
  function dep_00863C3C(const P0: AnsiString): Integer;
end;
TW0083FAEC_3 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TW0083FAEC_2.dep_00863AA0(P0: Integer): TW0083FAEC_1;
begin Result := nil; end;
function TW0083FAEC_2.dep_00863C3C(const P0: AnsiString): Integer;
begin Result := 0; end;
function TW0083FAEC_3.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV0083FAEC.sub_0083FAEC: Integer;
begin
  if (Pointer(F10.dep_00863AA0(F34)) = nil) or (not F10.dep_00863AA0(F34).F8.dep_0040BE30(F30)) then begin
F34 := F10.dep_00863C3C(F30);
end;
  Result := F34;
end;
end.
