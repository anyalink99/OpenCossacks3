unit GB00566E78;
{$G+}
interface
uses GC00566E78;
type
TBuf = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..$24-$C-1] of Byte;
  F24: Pointer;
end;
TM = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18, F1C, F20, F24: TBuf;
  F28: Integer;
end;
TG = record
  F0: TM;
end;
TY = class(TObject)
  Pad0: array[0..$102-5] of Byte;
  F102: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$148-5] of Byte;
  F148: Boolean;
  procedure sub_00566E78(P: TY);
end;
var dep_008F6328: TM;
procedure dep_004AFCCC(A: Cardinal); stdcall;
procedure dep_004AFCC4(A: Cardinal); stdcall;
procedure dep_004AFEB4(A, B, C: Integer; P: Pointer); stdcall;
procedure dep_004AFD9C(B, C: Integer; P: Pointer); stdcall;
procedure dep_004AFCB4(A, B, C: Integer; P: Pointer); stdcall;
procedure dep_004AFB74(A, B, C: Integer); stdcall;
implementation
procedure dep_004AFCCC(A: Cardinal); stdcall; begin end;
procedure dep_004AFCC4(A: Cardinal); stdcall; begin end;
procedure dep_004AFEB4(A, B, C: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFD9C(B, C: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFCB4(A, B, C: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFB74(A, B, C: Integer); stdcall; begin end;
procedure TX.sub_00566E78(P: TY);
begin
  if not P.F102 then
  begin
    dep_004AFCCC($8074);
    dep_004AFEB4(3, $1406, 0, dep_008F6328.F18.F24);
    dep_004AFCCC($8075);
    dep_004AFD9C($1406, 0, dep_008F6328.F1C.F24);
    if F148 or ((dep_008F6328.F24 <> nil) and (dep_008F6328.F24.F8 = dep_008F6328.F18.F8)) then
    begin
      dep_004AFCCC($8076);
      dep_004AFCB4(4, $1406, 0, dep_008F6328.F24.F24);
    end;
    dep_00902E34($8078);
    dep_00902E30(2, $1406, 12, dep_008F6328.F20.F24);
    if dep_00901B84 then dep_009029A0(0, dep_008F6328.F28);
    dep_004AFB74(4, 0, dep_008F6328.F28);
    if dep_00901B84 then dep_009029A4;
    dep_00902E38($8078);
    if F148 or ((dep_008F6328.F24 <> nil) and (dep_008F6328.F24.F8 = dep_008F6328.F18.F8)) then
      dep_004AFCC4($8076);
    dep_004AFCC4($8075);
    dep_004AFCC4($8074);
  end
  else
  begin
    dep_004AFCCC($8074);
    dep_004AFEB4(3, $1406, 0, dep_008F6328.F18.F24);
    dep_00902E34($8078);
    dep_00902E30(2, $1406, 12, dep_008F6328.F20.F24);
    if dep_00901B84 then dep_009029A0(0, dep_008F6328.F28);
    dep_004AFB74(4, 0, dep_008F6328.F28);
    if dep_00901B84 then dep_009029A4;
    dep_00902E38($8078);
    dep_004AFCC4($8074);
  end;
end;
end.
