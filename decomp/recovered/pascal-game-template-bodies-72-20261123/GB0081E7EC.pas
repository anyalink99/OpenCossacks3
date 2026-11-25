unit GB0081E7EC;
{$G+}
//sym=TS.sub_0081E7EC
//extra=gc81E7EC.pas
interface
uses GC0081E7EC;
type
TT = class(TObject)
  procedure dep_0088F8A8(A, B: Integer; C: Integer);
end;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TT;
end;
TA4 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
end;
TE0 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
end;
TM = array[0..15] of Single;
TS = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA4;
  Pad1: array[0..$BD-$A8-1] of Byte;
  FBD: Boolean;
  Pad2: array[0..$E0-$BE-1] of Byte;
  FE0: TE0;
  Pad3: array[0..$F4-$E4-1] of Byte;
  FF4: TM;
  F134: TM;
  function dep_0081B8DC: Boolean;
  procedure sub_0081E7EC(P: TP);
end;
procedure dep_004AFB8C(C: Cardinal); stdcall;
procedure dep_004AFE54(A, B: Cardinal; P: Pointer); stdcall;
procedure dep_004AFE5C(A, B, C: Cardinal); stdcall;
procedure dep_004AFD74(C: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall;
procedure dep_004AFD7C(P: Pointer); stdcall;
procedure dep_004AFC3C(A, B: Cardinal; V: Single); stdcall;
implementation
procedure TT.dep_0088F8A8(A, B: Integer; C: Integer); begin end;
function TS.dep_0081B8DC: Boolean; begin Result := False; end;
procedure dep_004AFB8C(C: Cardinal); stdcall; begin end;
procedure dep_004AFE54(A, B: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFE5C(A, B, C: Cardinal); stdcall; begin end;
procedure dep_004AFD74(C: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFD7C(P: Pointer); stdcall; begin end;
procedure dep_004AFC3C(A, B: Cardinal; V: Single); stdcall; begin end;
procedure TS.sub_0081E7EC(P: TP);
begin
  dep_00902170($84C3);
  dep_004AFB8C($DE1);
  P.F64.dep_0088F8A8(3, $DE1, FA4.F8);
  dep_004AFE54($2000, $2502, @dep_008F4AA4);
  dep_004AFE54($2001, $2502, @dep_008F4AB4);
  dep_004AFE54($2002, $2502, @dep_008F4AC4);
  dep_004AFE54($2003, $2502, @dep_008F4AD4);
  dep_004AFE5C($2000, $2500, $2400);
  dep_004AFE5C($2001, $2500, $2400);
  dep_004AFE5C($2002, $2500, $2400);
  dep_004AFE5C($2003, $2500, $2400);
  dep_004AFB8C($C60);
  dep_004AFB8C($C61);
  dep_004AFB8C($C62);
  dep_004AFB8C($C63);
  dep_004AFD74($1702);
  dep_004AFDCC;
  dep_004AFD4C;
  dep_004AFE74(0.5, 0.5, 0.5);
  dep_004AFDEC(0.5, 0.5, 0.5);
  dep_004AFD7C(@FF4);
  dep_004AFD7C(@F134);
  dep_004AFD74($1700);
  if dep_0081B8DC and FBD then
    dep_004AFC3C($DE1, $80BF, (FE0.F18 + FE0.F1C + FE0.F20) / 3)
  else if not dep_0081B8DC and FBD then
    dep_004AFC3C($DE1, $80BF, 0);
  dep_00902170($84C0);
end;
end.
