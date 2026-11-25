unit GB0058DB94;
{$G+}
interface
uses GC0058DB94;
type
TVec3 = record X, Y, Z: Single; end;
TM = class(TObject)
  procedure dep_004E9A58(const C: TVec4);
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  F0C: TM;
  F10: TM;
  Pad1: array[0..$1C-$14-1] of Byte;
  F1C: Single;
  F20: Single;
  procedure dep_0058CBB8(A: Single);
  procedure dep_0058CBF8(A: Single);
  procedure dep_0058CC38(N: Integer);
  procedure dep_0058CC4C(N: Integer);
end;
TQ = class(TObject)
  procedure dep_0058B3D4;
end;
TLst = class(TObject)
  procedure dep_00425D38;
end;
TA2 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TLst;
end;
TA1 = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TA2;
end;
TK = class(TObject)
  procedure dep_00890D00(const V: TVec3);
end;
TV0058DB94 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA1;
  Pad1: array[0..$B0-$A4-1] of Byte;
  FB0: Boolean;
  FB1: Boolean;
  Pad2: array[0..$B4-$B2-1] of Byte;
  FB4: TL;
  FB8: TL;
  Pad3: array[0..$C4-$BC-1] of Byte;
  FC4: TQ;
  FC8: AnsiString;
  FCC: AnsiString;
  FD0: TK;
  FD4: Single;
  FD8: Single;
  FDC: Boolean;
  Pad4: array[0..$E0-$DD-1] of Byte;
  FE0: Single;
  FE4: Single;
  FE8: Single;
  procedure dep_004CED44(B: Boolean);
  procedure sub_0058DB94;
end;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
procedure TM.dep_004E9A58(const C: TVec4); begin end;
procedure TL.dep_0058CBB8(A: Single); begin end;
procedure TL.dep_0058CBF8(A: Single); begin end;
procedure TL.dep_0058CC38(N: Integer); begin end;
procedure TL.dep_0058CC4C(N: Integer); begin end;
procedure TQ.dep_0058B3D4; begin end;
procedure TLst.dep_00425D38; begin end;
procedure TK.dep_00890D00(const V: TVec3); begin end;
procedure TV0058DB94.dep_004CED44(B: Boolean); begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TV0058DB94.sub_0058DB94;
begin
  FB0 := True;
  FB1 := True;
  FB4.dep_0058CBB8(0);
  FB4.F0C.dep_004E9A58(dep_008F590C);
  FB4.dep_0058CBF8(90);
  FB4.F10.dep_004E9A58(dep_008F598C);
  FB4.dep_0058CC38(16);
  FB4.dep_0058CC4C(4);
  FB4.F1C := 256;
  FB4.F20 := 90;
  FB8.dep_0058CBB8(-35);
  FB8.F0C.dep_004E9A58(dep_008F598C);
  FB8.dep_0058CBF8(0);
  FB8.F10.dep_004E9A58(dep_008F590C);
  FB8.dep_0058CC38(16);
  FB8.dep_0058CC4C(4);
  FB8.F1C := 270;
  FB8.F20 := 256;
  FC4.dep_0058B3D4;
  FC8 := '';
  FCC := '';
  FA0.F38.F34.dep_00425D38;
  FD0.dep_00890D00(dep_004A2144(1, 0.8, 1));
  FE0 := 0;
  FE4 := 0;
  FE8 := 0;
  dep_004CED44(True);
  FD4 := 0;
  FD8 := 0;
  FDC := False;
end;
end.
