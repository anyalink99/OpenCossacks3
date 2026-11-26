unit GB005A4F9C;
//sym TC005A4A08.slot2
//keep ["TC005A4A08"]
interface
type
TP = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TObject); virtual;
end;
TC005A4A08 = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Byte;
  F10: AnsiString;
  F14: Byte;
  F18, F1C: Integer;
  F20: Byte;
  F24, F28: Integer;
  F2C: TP;
  F30, F34, F38, F3C, F40, F44, F48: Integer;
  F4C, F50: AnsiString;
  procedure dep_00425698(Source: TObject);
  procedure slot2(Source: TObject);
end;
implementation
procedure TP.V0; begin end;
procedure TP.V1; begin end;
procedure TP.Assign(Source: TObject); begin end;
procedure TC005A4A08.dep_00425698(Source: TObject); begin end;
procedure TC005A4A08.slot2(Source: TObject);
begin
  if Source is TC005A4A08 then
    with TC005A4A08(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F1C := F1C;
      Self.F20 := F20;
      Self.F24 := F24;
      Self.F28 := F28;
      Self.F2C.Assign(F2C);
      Self.F30 := F30;
      Self.F34 := F34;
      Self.F38 := F38;
      Self.F40 := F40;
      Self.F3C := F3C;
      Self.F44 := F44;
      Self.F48 := F48;
      Self.F4C := F4C;
      Self.F50 := F50;
    end;
  dep_00425698(Source);
end;
end.
