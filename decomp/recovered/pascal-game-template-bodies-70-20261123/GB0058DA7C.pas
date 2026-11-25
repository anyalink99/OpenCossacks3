unit GB0058DA7C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TW1 = class(TObject)
  procedure dep_0058C294(A: TW1);
end;
TW2 = class(TObject)
  procedure dep_0058B3D4;
end;
TW3 = class(TObject)
  function dep_00890D28: TVec3;
  procedure dep_00890D00(const V: TVec3);
end;
TC0058BDF0 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Byte;
  Pad1: array[0..6] of Byte;
  FB0: Byte;
  FB1: Byte;
  Pad2: array[0..1] of Byte;
  FB4: TW1;
  FB8: TW1;
  FBC: Integer;
  FC0: Integer;
  FC4: TW2;
  FC8: AnsiString;
  FCC: AnsiString;
  FD0: TW3;
  FD4: Integer;
  FD8: Integer;
  FDC: Byte;
  Pad3: array[0..2] of Byte;
  FE0: Integer;
  FE4: Integer;
  FE8: Integer;
end;
TV0058DA7C = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Byte;
  Pad1: array[0..6] of Byte;
  FB0: Byte;
  FB1: Byte;
  Pad2: array[0..1] of Byte;
  FB4: TW1;
  FB8: TW1;
  FBC: Integer;
  FC0: Integer;
  FC4: TW2;
  FC8: AnsiString;
  FCC: AnsiString;
  FD0: TW3;
  FD4: Integer;
  FD8: Integer;
  FDC: Byte;
  Pad3: array[0..2] of Byte;
  FE0: Integer;
  FE4: Integer;
  FE8: Integer;
  procedure dep_0058DE3C(A: Integer);
  procedure dep_0058DE50(A: Integer);
  procedure dep_004CED44(A: Byte);
  procedure sub_0058DA7C(Source: TObject);
end;
implementation
procedure TW1.dep_0058C294(A: TW1);
begin end;
procedure TW2.dep_0058B3D4;
begin end;
function TW3.dep_00890D28: TVec3;
begin end;
procedure TW3.dep_00890D00(const V: TVec3);
begin end;
procedure TV0058DA7C.dep_0058DE3C(A: Integer);
begin end;
procedure TV0058DA7C.dep_0058DE50(A: Integer);
begin end;
procedure TV0058DA7C.dep_004CED44(A: Byte);
begin end;
procedure TV0058DA7C.sub_0058DA7C(Source: TObject);
begin
  if Source is TC0058BDF0 then begin
    FB0 := TC0058BDF0(Source).FB0;
    FB1 := TC0058BDF0(Source).FB1;
    dep_0058DE3C(TC0058BDF0(Source).FBC);
    dep_0058DE50(TC0058BDF0(Source).FC0);
    FB4.dep_0058C294(TC0058BDF0(Source).FB4);
    FB8.dep_0058C294(TC0058BDF0(Source).FB8);
    FC4.dep_0058B3D4;
    FC8 := TC0058BDF0(Source).FC8;
    FCC := TC0058BDF0(Source).FCC;
    FD0.dep_00890D00(TC0058BDF0(Source).FD0.dep_00890D28);
    FD4 := TC0058BDF0(Source).FD4;
    FD8 := TC0058BDF0(Source).FD8;
    FDC := TC0058BDF0(Source).FDC;
    FE0 := TC0058BDF0(Source).FE0;
    FE4 := TC0058BDF0(Source).FE4;
    FE8 := TC0058BDF0(Source).FE8;
    dep_004CED44(TC0058BDF0(Source).FA8);
  end;
end;
end.
