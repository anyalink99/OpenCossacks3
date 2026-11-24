unit GB0083FEF8;
interface
type
TW0083FEF8_0 = class;
TV0083FEF8 = class;
TW0083FEF8_2 = class;
TW0083FEF8_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(var P0; P1: Integer); virtual;
  function dep_00846A44: AnsiString;
end;
TV0083FEF8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: TW0083FEF8_2;
  F14: AnsiString;
  F18: AnsiString;
  F1C: AnsiString;
  F20: Byte;
  F21: array[0..2] of Byte;
  F24: Integer;
  F28: AnsiString;
  Pad1: array[0..3] of Byte;
  F30: AnsiString;
  Pad2: array[0..3] of Byte;
  F38: AnsiString;
  procedure dep_008394B8(P0: TObject);
  procedure dep_0083FB88(const P0: AnsiString);
  procedure sub_0083FEF8(A: TW0083FEF8_0);
end;
TW0083FEF8_2 = class(TObject)
  procedure dep_00863780(P0: TObject);
end;
implementation
procedure TW0083FEF8_0.V0;
begin end;
procedure TW0083FEF8_0.V1;
begin end;
procedure TW0083FEF8_0.V2;
begin end;
procedure TW0083FEF8_0.V3(var P0; P1: Integer);
begin end;
function TW0083FEF8_0.dep_00846A44: AnsiString;
begin Result := ''; end;
procedure TV0083FEF8.dep_008394B8(P0: TObject);
begin end;
procedure TV0083FEF8.dep_0083FB88(const P0: AnsiString);
begin end;
procedure TW0083FEF8_2.dep_00863780(P0: TObject);
begin end;
procedure TV0083FEF8.sub_0083FEF8(A: TW0083FEF8_0);
begin
  if A = nil then Exit;
  dep_008394B8(A);
  A.V3(FC, 1);
  F10.dep_00863780(A);
  F14 := A.dep_00846A44;
  F18 := A.dep_00846A44;
  F1C := A.dep_00846A44;
  F28 := A.dep_00846A44;
  F30 := A.dep_00846A44;
  F38 := A.dep_00846A44;
  dep_0083FB88(A.dep_00846A44);
  A.V3(F20, 1);
  A.V3(F21, 1);
  A.V3(F24, 4);
end;
end.
