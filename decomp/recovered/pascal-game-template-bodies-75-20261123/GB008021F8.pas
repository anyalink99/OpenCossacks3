unit GB008021F8;
//META {"binds": {"GB008021F8.TP008021F8.Create": 5189316}, "symbol": "GB008021F8.TV008021F8.Create", "keep": "@TV008021F8.Create"}
//EXTRA u/GC008021F8.pas
{$G+}
interface
uses GC008021F8;
type
TS8 = set of 0..7;
TA0 = class(TObject)
  procedure dep_004EF134(B: Byte);
  procedure dep_004EF2A0(B: Byte);
  procedure dep_004EF140(S: TS8);
end;
TA8 = class(TObject)
  procedure dep_004F2D90;
end;
TP008021F8 = class(TObject)
  constructor Create;
end;
TV008021F8 = class(TP008021F8)
  Pad0: array[0..55] of Byte;
  F3C: TS8;
  Pad1: array[0..98] of Byte;
  FA0: TA0;
  Pad2: array[0..3] of Byte;
  FA8: TA8;
  Pad3: array[0..19] of Byte;
  FC0: Integer;
  FC4: Single;
  FC8: Single;
  FCC: Single;
  FD0: Boolean;
  Pad4: array[0..2] of Byte;
  FD4: Single;
  Pad5: array[0..55999] of Byte;
  FDB98: Integer;
  FDB9C: Integer;
  FDBA0: Integer;
  Pad6: array[0..47] of Byte;
  FDBD4: Integer;
  Pad7: array[0..27] of Byte;
  FDBF4: Byte;
  Pad8: array[0..2] of Byte;
  FDBF8: Single;
  FDBFC: Boolean;
  FDBFD: Boolean;
  FDBFE: Boolean;
  FDBFF: Boolean;
  FDC00: Boolean;
  FDC01: Boolean;
  Pad9: array[0..1] of Byte;
  FDC04: TVec4;
  FDC14: Boolean;
  FDC15: Boolean;
  FDC16: Boolean;
  Pad10: array[0..0] of Byte;
  FDC18: AnsiString;
  FDC1C: Integer;
  FDC20: Integer;
  FDC24: Integer;
  FDC28: Single;
  procedure dep_004F31C0(I: Integer);
  procedure dep_004F31D8(B: Byte);
  constructor Create;
end;
implementation
procedure TA0.dep_004EF134(B: Byte); begin end;
procedure TA0.dep_004EF2A0(B: Byte); begin end;
procedure TA0.dep_004EF140(S: TS8); begin end;
procedure TA8.dep_004F2D90; begin end;
constructor TP008021F8.Create; begin end;
procedure TV008021F8.dep_004F31C0(I: Integer); begin end;
procedure TV008021F8.dep_004F31D8(B: Byte); begin end;
constructor TV008021F8.Create;
begin
  inherited Create;
  FA8.dep_004F2D90;
  dep_004F31C0(0);
  dep_004F31D8(3);
  FDB98 := 1;
  FDB9C := 0;
  FDBA0 := 0;
  FC0 := $96;
  FC4 := 0.5;
  FC8 := 0.05;
  FD0 := True;
  FCC := 1.5;
  FDBD4 := 0;
  FD4 := 1;
  FDBF8 := 0.5;
  FDBFC := True;
  FDBFD := False;
  FDBFE := True;
  FDBF4 := 2;
  FA0.dep_004EF134(2);
  FA0.dep_004EF2A0(2);
  FA0.dep_004EF140([0, 1]);
  F3C := F3C + [0];
  FDBFF := True;
  FDC00 := False;
  FDC01 := False;
  FDC04 := dep_008F590C;
  FDC14 := False;
  FDC15 := False;
  FDC16 := True;
  FDC18 := '';
  FDC1C := -1;
  FDC20 := -1;
  FDC24 := -1;
  FDC28 := 1;
end;
end.
