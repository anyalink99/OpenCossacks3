unit GB007F825C;
{$G+}
interface
uses GC007F825C;
type
TV007F825C = class;
TW007F825C_1 = class;
TW007F825C_2 = class;
TW007F825C_3 = class;
TW007F825C_4 = class;
TW007F825C_5 = class;
TW007F825C_6 = class;
TW007F825C_7 = class;
TW007F825C_8 = class;
TW007F825C_9 = class;
TW007F825C_10 = class;
TV007F825C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW007F825C_2;
  Pad1: array[0..55] of Byte;
  F4C: TW007F825C_10;
  procedure dep_007F83C8(P0: TObject);
  procedure sub_007F825C(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
end;
TW007F825C_1 = class(TObject)

end;
TW007F825C_2 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: Integer;
end;
TW007F825C_3 = class(TObject)
  Pad0: array[0..395] of Byte;
  F190: TW007F825C_4;
end;
TW007F825C_4 = class(TObject)
  function dep_0085AF74(P0: Integer): Integer;
end;
TW007F825C_5 = class(TObject)
  Pad0: array[0..191] of Byte;
  FC4: TW007F825C_3;
end;
TW007F825C_6 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW007F825C_5;
end;
TW007F825C_7 = class(TObject)

end;
TW007F825C_8 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Boolean;
end;
TW007F825C_9 = class(TObject)

end;
TW007F825C_10 = class(TObject)
  function dep_00859148(P0: Integer): Integer;
end;
function dep_007101EC(P0: TObject): TW007F825C_6;
function dep_00859E08(P0: TObject; P1: Integer): Integer;
function dep_00859E50(P0: TObject; P1: Integer): TW007F825C_8;
procedure dep_004A21E8(var P0; P1: Single; P2: Single; P3: Single; P4: Single);
procedure dep_00858DD4(P0: TObject; var P1);
implementation
var
  dep_008FA508: TW007F825C_7 absolute GC007F825C.dep_008FA508;
procedure TV007F825C.dep_007F83C8(P0: TObject);
begin end;
function TW007F825C_4.dep_0085AF74(P0: Integer): Integer;
begin Result := 0; end;
function TW007F825C_10.dep_00859148(P0: Integer): Integer;
begin Result := 0; end;
function dep_007101EC(P0: TObject): TW007F825C_6;
begin Result := nil; end;
function dep_00859E08(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
function dep_00859E50(P0: TObject; P1: Integer): TW007F825C_8;
begin Result := nil; end;
procedure dep_004A21E8(var P0; P1: Single; P2: Single; P3: Single; P4: Single);
begin end;
procedure dep_00858DD4(P0: TObject; var P1);
begin end;
procedure TV007F825C.sub_007F825C(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
var L0: TW007F825C_1; L1: Integer; T0: TW007F825C_8; L2: TW007F825C_9; L10: array[0..15] of Byte;
begin
  if F10 = nil then Exit;
  L0 := TW007F825C_1(dep_007101EC(dep_008FA508).F34.FC4.F190.dep_0085AF74(F10.F6C));
  if L0 = nil then Exit;
  L1 := dep_00859E08(L0, A);
  T0 := dep_00859E50(L0, L1);
  if T0 = nil then Exit;
  if T0.F50 then Exit;
  dep_007F83C8(L0);
  L2 := TW007F825C_9(F4C.dep_00859148(L1));
  if L2 = nil then Exit;
  dep_004A21E8(L10, S0, S1, S2, S3);
  dep_00858DD4(L2, L10);
end;
end.
