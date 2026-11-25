unit GB0055DAF4;
{$G+}
interface
uses GC0055DAF4;
type
TSt = class(TObject)
  procedure dep_0088F0E0(A: Byte; B: Boolean);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088FB34(A: Byte; S: Single);
end;
TR = record
  Pad0: array[0..$64-1] of Byte;
  F64: TSt;
end;
TB = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Pointer;
end;
TW8 = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: Byte;
end;
{$A1}
TV0055DAF4 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TW8;
  Pad1: array[0..$7C-$C-1] of Byte;
  F7C: TB;
  F80: TB;
  F84: TB;
  Pad2: array[0..$110-$88-1] of Byte;
  F110: Boolean;
  F111: Boolean;
  F112: Boolean;
  F113: Boolean;
  F114: Boolean;
  F115: Byte;
  Pad3: array[0..$118-$116-1] of Byte;
  F118: Single;
  F11C: Byte;
  F11D: Byte;
  Pad4: array[0..$120-$11E-1] of Byte;
  F120: array[0..3] of Single;
  procedure dep_0055D034(const R: TR);
  procedure sub_0055DAF4(const R: TR; N: Integer);
end;
{$A8}
procedure dep_004AFCCC(C: Cardinal); stdcall;
procedure dep_004AFCC4(C: Cardinal); stdcall;
procedure dep_004AFEB4(S: Integer; T: Cardinal; St: Integer; P: Pointer); stdcall;
procedure dep_004AFD9C(T: Cardinal; St: Integer; P: Pointer); stdcall;
procedure dep_004AFB74(M: Cardinal; F, C: Integer); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
implementation
procedure TSt.dep_0088F0E0(A: Byte; B: Boolean); begin end;
procedure TSt.dep_0088FB78(A, B: Byte); begin end;
procedure TSt.dep_0088FB34(A: Byte; S: Single); begin end;
procedure TV0055DAF4.dep_0055D034(const R: TR); begin end;
procedure dep_004AFCCC(C: Cardinal); stdcall; begin end;
procedure dep_004AFCC4(C: Cardinal); stdcall; begin end;
procedure dep_004AFEB4(S: Integer; T: Cardinal; St: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFD9C(T: Cardinal; St: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFB74(M: Cardinal; F, C: Integer); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure TV0055DAF4.sub_0055DAF4(const R: TR; N: Integer);
begin
  dep_004AFCCC($8074);
  dep_004AFEB4(3, $1406, 0, F7C.F24);
  if F8.F70 = 2 then
  begin
    dep_004AFCCC($8075);
    dep_004AFD9C($1406, 0, F84.F24);
  end;
  dep_00902E34($8078);
  dep_00902E30(2, $1406, $C, F80.F24);
  if dep_00901B84 then
    dep_009029A0(0, N * 4);
  dep_004AFB74(7, 0, N * 4);
  if dep_00901B84 then
    dep_009029A4;
  dep_00902E38($8078);
  if F8.F70 = 2 then
    dep_004AFCC4($8075);
  dep_004AFCC4($8074);
  R.F64.dep_0088F0E0(2, F114);
  R.F64.dep_0088FB78(F11C, F11D);
  R.F64.dep_0088F0E0(0, F113);
  R.F64.dep_0088FB34(F115, F118);
  R.F64.dep_0088F0E0($14, F112);
  R.F64.dep_0088F0E0(4, F111);
  R.F64.dep_0088F0E0(8, F110);
  dep_004AFCA4(@F120);
  if F8.F70 = 2 then
    dep_0055D034(R);
end;
end.
