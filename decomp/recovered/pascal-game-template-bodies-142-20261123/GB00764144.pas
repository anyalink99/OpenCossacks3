unit GB00764144;
interface
{$G+}
uses GC00764144;
type
TGLStates = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  FStates: set of 0..31;
  Pad1: array[0..$114-$90-1] of Byte;
  F114: Boolean;
  Pad2: array[0..$131-$115-1] of Byte;
  F131: Byte;
  F132: Byte;
  F133: Byte;
  Pad3: array[0..$150-$134-1] of Byte;
  F150: Cardinal;
  F154: Cardinal;
  procedure dep_0088FAF8(B: Boolean);
  procedure dep_0088EFE8(S: Byte);
  procedure dep_0088EF90(S: Byte);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088FC8C(A, B: Cardinal);
  procedure dep_0088F0E0(S: Byte; B: Boolean);
end;
TRCI = record
  Pad0: array[0..$64-1] of Byte;
  GLStates: TGLStates;
  Pad1: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TArr = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: Pointer;
end;
TVec4 = array[0..3] of Single;
TL00764144 = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad1: array[0..$B0-$65-1] of Byte;
  FB0: Boolean;
  Pad2: array[0..$C8-$B1-1] of Byte;
  FC8: TArr;
  FCC: Integer;
  FD0: TArr;
  FD4: TArr;
  FD8: TArr;
  FDC: TArr;
  procedure dep_00763080;
  procedure sub_00764144(var rci: TRCI);
end;
procedure dep_004AFBBC(P: Cardinal; V: Pointer); stdcall;
procedure dep_004AFCA4(V: Pointer); stdcall;
procedure dep_004AFCCC(A: Cardinal); stdcall;
procedure dep_004AFCC4(A: Cardinal); stdcall;
procedure dep_004AFEB4(S: Integer; T: Cardinal; St: Integer; P: Pointer); stdcall;
procedure dep_004AFCB4(S: Integer; T: Cardinal; St: Integer; P: Pointer); stdcall;
procedure dep_004AFE2C(S: Integer; T: Cardinal; St: Integer; P: Pointer); stdcall;
procedure dep_004AFB84(M: Cardinal; C: Integer; T: Cardinal; P: Pointer); stdcall;
implementation
procedure dep_004AFBBC(P: Cardinal; V: Pointer); stdcall; begin end;
procedure dep_004AFCA4(V: Pointer); stdcall; begin end;
procedure dep_004AFCCC(A: Cardinal); stdcall; begin end;
procedure dep_004AFCC4(A: Cardinal); stdcall; begin end;
procedure dep_004AFEB4(S: Integer; T: Cardinal; St: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFCB4(S: Integer; T: Cardinal; St: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFE2C(S: Integer; T: Cardinal; St: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFB84(M: Cardinal; C: Integer; T: Cardinal; P: Pointer); stdcall; begin end;
procedure TGLStates.dep_0088FAF8(B: Boolean); begin end;
procedure TGLStates.dep_0088EFE8(S: Byte); begin end;
procedure TGLStates.dep_0088EF90(S: Byte); begin end;
procedure TGLStates.dep_0088FB78(A, B: Byte); begin end;
procedure TGLStates.dep_0088FC8C(A, B: Cardinal); begin end;
procedure TGLStates.dep_0088F0E0(S: Byte; B: Boolean); begin end;
procedure TL00764144.dep_00763080; begin end;
procedure TL00764144.sub_00764144(var rci: TRCI);
var
  BF: record S, D: Cardinal; end;
  CM: record F, B: Byte; end;
  Sa, Sb, Sc, Sd, Se, Sf: Boolean;
  Color: TVec4;
  DW: Boolean;
begin
  if F64 and not rci.F102 and (FC8.F4 <> 0) then
  begin
    dep_00763080;
    dep_004AFBBC($B00, @Color);
    with rci.GLStates do
    begin
      DW := F114;
      DW := DW;
      Sa := 5 in FStates;
      Sb := 20 in rci.GLStates.FStates;
      Sc := 8 in rci.GLStates.FStates;
      Sd := 2 in rci.GLStates.FStates;
      Se := 0 in rci.GLStates.FStates;
      CM.F := F131;
      CM.B := F133;
      Sf := 3 in rci.GLStates.FStates;
      BF.S := F150;
      BF.D := F154;
      dep_0088FAF8(False);
    end;
    rci.GLStates.dep_0088EFE8(5);
    if FB0 then
      rci.GLStates.dep_0088EF90($14)
    else
      rci.GLStates.dep_0088EFE8($14);
    rci.GLStates.dep_0088EFE8(8);
    rci.GLStates.dep_0088EF90(2);
    rci.GLStates.dep_0088EF90(0);
    rci.GLStates.dep_0088FB78(6, 7);
    rci.GLStates.dep_0088FC8C($408, $1602);
    rci.GLStates.dep_0088EF90(3);
    dep_004AFCCC($8074);
    dep_004AFEB4(3, $1406, 0, FD0.F24);
    dep_004AFCCC($8076);
    dep_004AFCB4(4, $1406, 0, FD8.F24);
    if FB0 then
    begin
      dep_004AFCCC($8078);
      dep_004AFE2C(2, $1406, 0, FD4.F24);
    end
    else
      dep_004AFCC4($8078);
    dep_004AFCC4($8075);
    if dep_00901B84 then
      dep_009029A0(0, FD0.F8);
    with FDC do
      dep_004AFB84(4, F8, $1405, F24);
    if dep_00901B84 then
      dep_009029A4;
    if FB0 then
      dep_004AFCC4($8078);
    dep_004AFCC4($8076);
    dep_004AFCC4($8074);
    rci.GLStates.dep_0088F0E0(3, Sf);
    rci.GLStates.dep_0088FC8C(BF.S, BF.D);
    rci.GLStates.dep_0088FB78(CM.F, CM.B);
    rci.GLStates.dep_0088F0E0(0, Se);
    rci.GLStates.dep_0088F0E0(2, Sd);
    rci.GLStates.dep_0088F0E0(8, Sc);
    rci.GLStates.dep_0088F0E0($14, Sb);
    rci.GLStates.dep_0088F0E0(5, Sa);
    rci.GLStates.dep_0088FAF8(DW);
    dep_004AFCA4(@Color);
  end;
end;
end.
