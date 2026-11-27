//binds {"GB0078FB00.TP0078FB00.Create": 4383680}
unit GB0078FB00;
interface
type
TP0078FB00 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TD00797998 = class(TObject) constructor dep_00797998; end; TD00797998C = class of TD00797998;
TD007999CC = class(TObject) constructor dep_007999CC; end; TD007999CCC = class of TD007999CC;
TD0079B2B8 = class(TObject) constructor dep_0079B2B8; end; TD0079B2B8C = class of TD0079B2B8;
TD0079F8AC = class(TObject) constructor dep_0079F8AC; end; TD0079F8ACC = class of TD0079F8AC;
TD007A0E70 = class(TObject) constructor dep_007A0E70; end; TD007A0E70C = class of TD007A0E70;
TD007A1054 = class(TObject) constructor dep_007A1054; end; TD007A1054C = class of TD007A1054;
TD0089DD0C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end; TD0089DD0CC = class of TD0089DD0C;
TD007A4DAC = class(TObject) constructor dep_007A4DAC(O: TObject); end; TD007A4DACC = class of TD007A4DAC;
TV0078FB00 = class(TP0078FB00)
  Pad0: array[0..$30-5] of Byte;
  F30: TD0089DD0C;
  F34: Pointer;
  F38: Boolean;
  F39: Boolean;
  F3C: Integer;
  F40: Boolean;
  F44: TD007A4DAC;
  F48: TD007999CC;
  F4C: TD0079B2B8;
  F50: TD0079B2B8;
  F54: TD0079B2B8;
  F58: TD0079B2B8;
  F5C: TD0079B2B8;
  F60: TD0079B2B8;
  F64: TD0079B2B8;
  F68: TD0079B2B8;
  F6C: TD0079F8AC;
  F70: TD0079B2B8;
  F74: TD00797998;
  F78: TD007A0E70;
  F7C: TD007A1054;
  F80: Single;
  F84: Single;
  F88: TD0089DD0C;
  Pad1: array[0..$A8-$8C-1] of Byte;
  FA8: Pointer;
  FAC: Boolean;
  constructor Create(AOwner: TObject);
end;
var dep_00791698: TD007999CCC; dep_00791918: TD0079B2B8C; dep_00791994: TD0079B2B8C; dep_00791A10: TD0079B2B8C; dep_00791A88: TD0079B2B8C; dep_00791B00: TD0079B2B8C; dep_00791B80: TD0079B2B8C; dep_00791C00: TD0079B2B8C; dep_00791C80: TD0079B2B8C; dep_00791D70: TD0079F8ACC; dep_00791CFC: TD0079B2B8C; dep_007917B8: TD00797998C; dep_0079182C: TD007A0E70C; dep_007918A4: TD007A1054C;
dep_0089D1DC: TD0089DD0CC; dep_007A2688: TD007A4DACC;
implementation
constructor TP0078FB00.Create(AOwner: TObject); begin end;
constructor TD00797998.dep_00797998; begin end;
constructor TD007999CC.dep_007999CC; begin end;
constructor TD0079B2B8.dep_0079B2B8; begin end;
constructor TD0079F8AC.dep_0079F8AC; begin end;
constructor TD007A0E70.dep_007A0E70; begin end;
constructor TD007A1054.dep_007A1054; begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TD007A4DAC.dep_007A4DAC(O: TObject); begin end;
constructor TV0078FB00.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F48 := dep_00791698.dep_007999CC;
  F4C := dep_00791918.dep_0079B2B8;
  F50 := dep_00791994.dep_0079B2B8;
  F54 := dep_00791A10.dep_0079B2B8;
  F58 := dep_00791A88.dep_0079B2B8;
  F5C := dep_00791B00.dep_0079B2B8;
  F60 := dep_00791B80.dep_0079B2B8;
  F64 := dep_00791C00.dep_0079B2B8;
  F68 := dep_00791C80.dep_0079B2B8;
  F6C := dep_00791D70.dep_0079F8AC;
  F70 := dep_00791CFC.dep_0079B2B8;
  F74 := dep_007917B8.dep_00797998;
  F78 := dep_0079182C.dep_007A0E70;
  F7C := dep_007918A4.dep_007A1054;
  F30 := dep_0089D1DC.dep_0089DD0C;
  F34 := nil;
  F38 := True;
  F39 := True;
  F3C := 60000;
  F40 := True;
  F44 := dep_007A2688.dep_007A4DAC(Self);
  F80 := 8;
  F84 := 0.2;
  F88 := dep_0089D1DC.dep_0089DD0C;
  F88.F18 := False;
  FA8 := nil;
  FAC := False;
end;
end.
