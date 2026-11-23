unit GB005A4E78;
interface
type TD00541234 = class(TObject) constructor dep_00541234(P0: Integer); end; TD00541234C = class of TD00541234;
type
TV005A4E78 = class;
TW005A4E78_1 = class;
TW005A4E78_2 = class;
TW005A4E78_3 = class;
TV005A4E78 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: Integer;
  F14: Byte;
  Pad2: array[0..2] of Byte;
  F18: Single;
  F1C: Single;
  F20: Byte;
  Pad3: array[0..2] of Byte;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Single;
  F34: Single;
  F38: Single;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  Pad4: array[0..7] of Byte;
  F54: TW005A4E78_1;
  F58: Boolean;
  function sub_005A4E78: Integer;
end;
TW005A4E78_1 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: TW005A4E78_2;
  Pad1: array[0..67] of Byte;
  FF0: Integer;
  FF4: Integer;
  FF8: Integer;
  FFC: Integer;
  procedure dep_00540288(P0: Single);
  procedure dep_005402B4(P0: Single);
  procedure dep_005402FC(P0: Byte);
  procedure dep_00540314(P0: Integer);
  procedure dep_0054032C(P0: Integer);
  procedure dep_0054040C(P0: Single);
  procedure dep_00540464(P0: Single);
  procedure dep_00540438(P0: Single);
  procedure dep_005403F0(P0: Integer);
end;
TW005A4E78_2 = class(TObject)
  procedure dep_00431B7C(P0: Byte);
  procedure dep_00431B18(P0: Byte);
  procedure dep_00431A74(P0: Integer);
end;
TW005A4E78_3 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  F1C: Integer;
end;
var dep_0053EA70: TD00541234C;
function dep_005A5784(P0: TObject): TW005A4E78_3;
implementation
constructor TD00541234.dep_00541234(P0: Integer);
begin end;
procedure TW005A4E78_1.dep_00540288(P0: Single);
begin end;
procedure TW005A4E78_1.dep_005402B4(P0: Single);
begin end;
procedure TW005A4E78_1.dep_005402FC(P0: Byte);
begin end;
procedure TW005A4E78_1.dep_00540314(P0: Integer);
begin end;
procedure TW005A4E78_1.dep_0054032C(P0: Integer);
begin end;
procedure TW005A4E78_1.dep_0054040C(P0: Single);
begin end;
procedure TW005A4E78_1.dep_00540464(P0: Single);
begin end;
procedure TW005A4E78_1.dep_00540438(P0: Single);
begin end;
procedure TW005A4E78_1.dep_005403F0(P0: Integer);
begin end;
procedure TW005A4E78_2.dep_00431B7C(P0: Byte);
begin end;
procedure TW005A4E78_2.dep_00431B18(P0: Byte);
begin end;
procedure TW005A4E78_2.dep_00431A74(P0: Integer);
begin end;
function dep_005A5784(P0: TObject): TW005A4E78_3;
begin Result := nil; end;
function TV005A4E78.sub_005A4E78: Integer;
var SelfP: TV005A4E78;
begin
  SelfP := Self;
  if SelfP.F54 = nil then begin
SelfP.F54 := TW005A4E78_1(dep_0053EA70.dep_00541234(0));
SelfP.F58 := True;
end;
  if SelfP.F58 then begin
SelfP.F58 := False;
SelfP.F54.dep_00540288(SelfP.F18);
SelfP.F54.FA8.dep_00431B7C(SelfP.FC);
SelfP.F54.FA8.dep_00431B18(SelfP.F14);
SelfP.F54.FA8.dep_00431A74(SelfP.F10);
SelfP.F54.dep_005402B4(SelfP.F1C);
SelfP.F54.dep_005402FC(SelfP.F20);
if SelfP.F24 < 0 then begin
SelfP.F54.dep_00540314(dep_005A5784(SelfP).F18);
end else begin
SelfP.F54.dep_00540314(SelfP.F24);
end;
if SelfP.F28 < 0 then begin
SelfP.F54.dep_0054032C(dep_005A5784(SelfP).F1C);
end else begin
SelfP.F54.dep_0054032C(SelfP.F28);
end;
SelfP.F54.dep_0054040C(SelfP.F30);
SelfP.F54.dep_00540464(SelfP.F38);
SelfP.F54.FF4 := SelfP.F40;
SelfP.F54.FF0 := SelfP.F3C;
SelfP.F54.dep_00540438(SelfP.F34);
SelfP.F54.dep_005403F0(SelfP.F2C);
SelfP.F54.FFC := SelfP.F44;
SelfP.F54.FF8 := SelfP.F48;
end;
  Result := Integer(SelfP.F54);
end;
end.
