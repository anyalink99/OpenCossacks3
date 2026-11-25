//keep ["TC007664A0"]
unit GB00767004;
interface
type
TWA = class(TObject)
  procedure V0; virtual; procedure V1; virtual;
  procedure V2(Source: TObject); virtual;
end;
TW40 = class(TObject)
  procedure dep_00863EB8(Src: TW40);
end;
TC007664A0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Byte;
  Pad1: array[0..2] of Byte;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  Pad2: array[0..$F] of Byte;
  F34: TWA;
  F38: TWA;
  F3C: TWA;
  F40: TW40;
  F44: Byte;
  Pad3: array[0..2] of Byte;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: AnsiString;
  F58: AnsiString;
  F5C: AnsiString;
  F60: AnsiString;
  F64: Integer;
  F68: Integer;
  F6C: Byte;
  F6D: Byte;
  F6E: Byte;
  F6F: Byte;
  F70: Byte;
  F71: Byte;
  F72: Byte;
  procedure dep_00767EA4(A, B, C, D: Single);
  function dep_00766D6C: AnsiString;
  procedure dep_00766D80(const S: AnsiString);
  procedure sub_00767004(Source: TObject);
end;
implementation
procedure TWA.V0; begin end; procedure TWA.V1; begin end;
procedure TWA.V2(Source: TObject); begin end;
procedure TW40.dep_00863EB8(Src: TW40); begin end;
procedure TC007664A0.dep_00767EA4(A, B, C, D: Single); begin end;
function TC007664A0.dep_00766D6C: AnsiString; begin end;
procedure TC007664A0.dep_00766D80(const S: AnsiString); begin end;
procedure TC007664A0.sub_00767004(Source: TObject);
begin
  if Source is TC007664A0 then begin
    dep_00767EA4(0, 0, -1, -1);
    with TC007664A0(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F1C := F1C;
      Self.F20 := F20;
      Self.F34.V2(F34);
      Self.F38.V2(F38);
      Self.F3C.V2(F3C);
      Self.F40.dep_00863EB8(F40);
      Self.F44 := F44;
      Self.F48 := F48;
      Self.F4C := F4C;
      Self.dep_00766D80(dep_00766D6C);
      Self.F58 := F58;
      Self.F5C := F5C;
      Self.F60 := F60;
      Self.F50 := F50;
      Self.F54 := F54;
      Self.F6D := F6D;
      Self.F64 := F64;
      Self.F68 := F68;
      Self.F6C := F6C;
      Self.F6E := F6E;
      Self.F6F := F6F;
      Self.F70 := F70;
      Self.F71 := F71;
      Self.F72 := F72;
    end;
    dep_00767EA4(F14, F18, F1C, F20);
  end;
end;
end.
