unit GB0085A8CC;
//META {"binds": {"GB0085A8CC.TP0085A8CC.Create": 5158272}, "keep_classes": ["TC00857C10", "TC00857E00", "TC00858264"], "symbol": "GB0085A8CC.TV0085A8CC.Create", "keep": "@TV0085A8CC.Create"}
//EXTRA u/GC0085A8CC.pas
{$G+}
interface
uses GC0085A8CC;
type
TC00857C10 = class(TObject)
  F4: TVec4;
  Pad0: array[0..$51] of Byte;
  F66: Boolean;
  Pad1: array[0..8] of Byte;
  F70: Integer;
  Pad2: array[0..3] of Byte;
  F78: Integer;
end;
TC00857E00 = class(TObject)
  constructor dep_00859958;
end;
TC00858264 = class(TObject)
  constructor dep_0085A798;
end;
TP0085A8CC = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV0085A8CC = class(TP0085A8CC)
  Pad0: array[0..$43] of Byte;
  F48: TC00857E00;
  F4C: TC00857E00;
  F50: TC00857E00;
  F54: TC00857E00;
  F58: TC00857E00;
  F5C: TC00857E00;
  F60: TC00858264;
  F64: TC00857E00;
  F68: TC00857E00;
  F6C: TC00857E00;
  F70: TC00857E00;
  F74: TC00857E00;
  F78: TC00857E00;
  F7C: TC00858264;
  F80: Boolean;
  F81: Boolean;
  Pad1: array[0..1] of Byte;
  F84: Integer;
  F88: AnsiString;
  F8C: Boolean;
  Pad2: array[0..$E] of Byte;
  F9C: Integer;
  Pad3: array[0..$1F] of Byte;
  FC0: TC00857C10;
  procedure dep_0085AB08(B: Boolean);
  constructor Create(AOwner: TObject);
end;
implementation
constructor TC00857E00.dep_00859958; begin end;
constructor TC00858264.dep_0085A798; begin end;
constructor TP0085A8CC.Create(AOwner: TObject); begin end;
procedure TV0085A8CC.dep_0085AB08(B: Boolean); begin end;
constructor TV0085A8CC.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FC0 := TC00857C10.Create;
  FC0.F70 := 0;
  FC0.F66 := True;
  FC0.F78 := $400;
  FC0.F4 := dep_008F590C;
  F48 := TC00857E00.dep_00859958;
  F4C := TC00857E00.dep_00859958;
  F50 := TC00857E00.dep_00859958;
  F54 := TC00857E00.dep_00859958;
  F58 := TC00857E00.dep_00859958;
  F5C := TC00857E00.dep_00859958;
  F60 := TC00858264.dep_0085A798;
  F64 := TC00857E00.dep_00859958;
  F68 := TC00857E00.dep_00859958;
  F6C := TC00857E00.dep_00859958;
  F70 := TC00857E00.dep_00859958;
  F74 := TC00857E00.dep_00859958;
  F78 := TC00857E00.dep_00859958;
  F7C := TC00858264.dep_0085A798;
  dep_0085AB08(False);
  F81 := True;
  F84 := 0;
  F88 := '';
  F8C := False;
  F9C := 0;
end;
end.
