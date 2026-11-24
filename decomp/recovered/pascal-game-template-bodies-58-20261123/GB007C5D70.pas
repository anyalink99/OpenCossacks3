unit GB007C5D70;
{$G+}
interface
uses GC007C5D70;
type TD0084A3E8 = class(TObject) constructor dep_0084A3E8; end; TD0084A3E8C = class of TD0084A3E8;
type
TV007C5D70 = class;
TW007C5D70_1 = class;
TW007C5D70_2 = class;
TW007C5D70_3 = class;
TW007C5D70_4 = class;
TW007C5D70_5 = class;
TV007C5D70 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: Boolean;
  Pad1: array[0..46] of Byte;
  FD0: TW007C5D70_1;
  procedure sub_007C5D70(A: TW007C5D70_5);
end;
TW007C5D70_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TV007C5D70;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Byte;
  F25: Byte;
  F26: Byte;
  F27: Byte;
  F28: Byte;
  Pad1: array[0..6] of Byte;
  F30: Pointer;
  F34: TV007C5D70;
  procedure dep_0084DBF4(P0: Integer);
end;
TW007C5D70_2 = class(TObject)

end;
TW007C5D70_3 = class(TObject)
  F4: Integer;
end;
TW007C5D70_4 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW007C5D70_3;
end;
TW007C5D70_5 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  Pad1: array[0..3] of Byte;
  F20: Integer;
  F24: Byte;
  Pad2: array[0..0] of Byte;
  F26: Byte;
  F27: Byte;
  Pad3: array[0..0] of Byte;
  F29: Byte;
  F2A: Byte;
end;
var dep_00849A4C: TD0084A3E8C;
var dep_008FA5DC: TW007C5D70_2;
procedure dep_0084D080(P0: TObject);
procedure dep_0084DC04(P0: TObject; P1: Integer);
procedure dep_007CA720;
implementation
var
  dep_008FA508: TW007C5D70_4 absolute GC007C5D70.dep_008FA508;
constructor TD0084A3E8.dep_0084A3E8;
begin end;
procedure TW007C5D70_1.dep_0084DBF4(P0: Integer);
begin end;
procedure dep_0084D080(P0: TObject);
begin end;
procedure dep_0084DC04(P0: TObject; P1: Integer);
begin end;
procedure dep_007CA720;
begin end;
procedure TV007C5D70.sub_007C5D70(A: TW007C5D70_5);
var T0: TW007C5D70_1; T1: TW007C5D70_1; T2: TW007C5D70_1; L0: TW007C5D70_1;
begin
  if FA0 then begin
T0 := FD0;
if Pointer(T0) = Pointer(dep_008FA5DC) then begin
FD0 := TW007C5D70_1(dep_00849A4C.dep_0084A3E8);
end else begin
dep_0084D080(T0);
end;
FD0.dep_0084DBF4(dep_008FA508.F5C.F4);
T1 := FD0;
T1.F10 := Self;
dep_0084DC04(T1, A.F20);
T2 := FD0;
T2.F14 := A.FC;
T2.F18 := A.F10;
T2.F1C := A.F14;
T2.F20 := A.F18;
T2.F24 := A.F24;
T2.F25 := A.F26;
T2.F26 := A.F27;
T2.F27 := A.F29;
T2.F28 := A.F2A;
T2.F34 := Self;
T2.F30 := @dep_007CA720;
Exit;
end;
  L0 := FD0;
  if Pointer(L0) = Pointer(dep_008FA5DC) then Exit;
  L0.Destroy;
  FD0 := TW007C5D70_1(dep_008FA5DC);
end;
end.
