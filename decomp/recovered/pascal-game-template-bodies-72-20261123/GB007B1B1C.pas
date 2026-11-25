unit GB007B1B1C;
//sym=TC007AF5E8.Assign
//binds={"GB007B1B1C.TP007B1B1C.Assign": 4347544}
//keep_classes=["TC007AF5E8"]
interface
type
TP007B1B1C = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TObject); virtual;
end;
TC007AF5E8 = class(TP007B1B1C)
  Pd0: array[0..7] of Byte;
  FC: AnsiString;
  Pd1: array[0..7] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  Pd2: array[0..3] of Byte;
  F28: Integer;
  F2C: Integer;
  F30: Byte;
  Pd3: array[0..2] of Byte;
  F34: Integer;
  F38: TP007B1B1C;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  Pd4: array[0..63] of Byte;
  F88: Integer;
  F8C: Integer;
  F90: Integer;
  F94: Integer;
  Pd5: array[0..0] of Byte;
  F99: Byte;
  Pd6: array[0..1] of Byte;
  F9C: Integer;
  Pd7: array[0..25] of Byte;
  FBA: Byte;
  FBB: Byte;
  FBC: Byte;
  FBD: Byte;
  Pd8: array[0..1] of Byte;
  FC0: Integer;
  FC4: Integer;
  Pd9: array[0..0] of Byte;
  FC9: Byte;
  Pd10: array[0..1] of Byte;
  FCC: TP007B1B1C;
  Pd11: array[0..155] of Byte;
  F16C: Byte;
  Pd12: array[0..2] of Byte;
  F170: Integer;
  F174: Integer;
  F178: Integer;
  Pd13: array[0..23] of Byte;
  F194: Byte;
  Pd14: array[0..14] of Byte;
  F1A4: Integer;
  F1A8: Integer;
  F1AC: Byte;
  procedure dep_007B1F20;
  function dep_007B1F4C: Integer;
  function dep_007B1D58(I: Integer): TObject;
  procedure dep_007B1D74(O: TObject);
  procedure dep_007B15D8(V: Integer);
  procedure dep_007BE014(V: Byte);
  procedure Assign(Source: TObject); override;
end;
implementation
procedure TP007B1B1C.V0; begin end;
procedure TP007B1B1C.V1; begin end;
procedure TP007B1B1C.Assign(Source: TObject); begin end;
procedure TC007AF5E8.dep_007B1F20; begin end;
function TC007AF5E8.dep_007B1F4C: Integer; begin Result := 0; end;
function TC007AF5E8.dep_007B1D58(I: Integer): TObject; begin Result := nil; end;
procedure TC007AF5E8.dep_007B1D74(O: TObject); begin end;
procedure TC007AF5E8.dep_007B15D8(V: Integer); begin end;
procedure TC007AF5E8.dep_007BE014(V: Byte); begin end;
procedure TC007AF5E8.Assign(Source: TObject);
var I: Integer;
begin
  inherited Assign(Source);
  if Source is TC007AF5E8 then
  begin
    with TC007AF5E8(Source) do
    begin
      Self.FC := FC;
      Self.dep_007B1F20;
      for I := 0 to dep_007B1F4C - 1 do
        Self.dep_007B1D74(TC007AF5E8(Source).dep_007B1D58(I));
    end;
    with TC007AF5E8(Source) do
    begin
      Self.dep_007B15D8(F18);
      Self.F1C := F1C;
      Self.F20 := F20;
      Self.F28 := F28;
      Self.F2C := F2C;
      Self.F30 := F30;
      Self.F34 := F34;
      Self.F38.Assign(F38);
      Self.F3C := F3C;
      Self.F88 := F88;
      Self.F8C := F8C;
      Self.F40 := F40;
      Self.F44 := F44;
      Self.F9C := F9C;
      Self.F90 := F90;
      Self.F94 := F94;
      Self.F99 := F99;
      Self.FBB := FBB;
      Self.FBC := FBC;
      Self.FBA := FBA;
      Self.FBD := FBD;
      Self.FC0 := FC0;
      Self.FC4 := FC4;
      Self.dep_007BE014(FC9);
      Self.FCC.Assign(FCC);
      Self.F16C := F16C;
      Self.F170 := F170;
      Self.F174 := F174;
      Self.F178 := F178;
      Self.F194 := F194;
      Self.F1A4 := F1A4;
      Self.F1A8 := F1A8;
      Self.F1AC := F1AC;
    end;
  end;
end;
end.
