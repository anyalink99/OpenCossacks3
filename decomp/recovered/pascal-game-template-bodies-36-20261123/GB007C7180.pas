unit GB007C7180;
interface
type TD00846244 = class(TObject) constructor dep_00846244(P0: Integer); end; TD00846244C = class of TD00846244;
type
TV007C7180 = class;
TW007C7180_1 = class;
TV007C7180 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007C7180_1;
  procedure dep_007C65A4(P0: Integer);
  procedure sub_007C7180(A: Integer);
end;
TW007C7180_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  Pad1: array[0..7] of Byte;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  Pad2: array[0..11] of Byte;
  F4C: Integer;
  Pad3: array[0..3] of Byte;
  F54: Integer;
  Pad4: array[0..3] of Byte;
  F5C: Integer;
  procedure dep_00845E38(P0: Integer);
end;
var dep_00838EE8: TD00846244C;
implementation
constructor TD00846244.dep_00846244(P0: Integer);
begin end;
procedure TV007C7180.dep_007C65A4(P0: Integer);
begin end;
procedure TW007C7180_1.dep_00845E38(P0: Integer);
begin end;
procedure TV007C7180.sub_007C7180(A: Integer);
begin
  if A <> 0 then begin
if FC8 = nil then begin
FC8 := TW007C7180_1(dep_00838EE8.dep_00846244(A));
end else begin
FC8.dep_00845E38(A);
end;
dep_007C65A4(FC8.F8);
dep_007C65A4(FC8.FC);
dep_007C65A4(FC8.F10);
dep_007C65A4(FC8.F14);
dep_007C65A4(0);
dep_007C65A4(0);
dep_007C65A4(FC8.F28);
dep_007C65A4(FC8.F2C);
dep_007C65A4(FC8.F30);
dep_007C65A4(FC8.F18);
dep_007C65A4(FC8.F34);
dep_007C65A4(FC8.F38);
dep_007C65A4(FC8.F3C);
dep_007C65A4(0);
dep_007C65A4(0);
dep_007C65A4(0);
dep_007C65A4(FC8.F4C);
dep_007C65A4(0);
dep_007C65A4(FC8.F54);
dep_007C65A4(0);
dep_007C65A4(FC8.F5C);
dep_007C65A4(FC8.F1C);
Exit;
end;
  FC8.Free;
  FC8 := nil;
end;
end.
