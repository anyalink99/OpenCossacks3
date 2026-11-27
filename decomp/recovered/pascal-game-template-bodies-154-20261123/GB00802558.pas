unit GB00802558;
interface
type
TG = object
  Pad: array[0..$8C-1] of Byte;
  F8C: set of 0..7;
  Pad1: array[0..$114-$8D-1] of Byte;
  F114: Boolean;
  Pad2: array[0..$150-$115-1] of Byte;
  F150: Integer;
  F154: Integer;
  procedure dep_0088FAF8(B: Boolean);
  procedure dep_0088EFE8(B: Byte);
  procedure dep_0088EF90(B: Byte);
  procedure dep_0088F0F0(B: Byte);
  procedure dep_0088F0E0(B: Byte; C: Boolean);
  procedure dep_0088FC8C(A, B: Integer);
end;
PG = ^TG;
TP = class(TObject)
  Pad: array[0..$64-5] of Byte;
  F64: PG;
end;
TA0 = class(TObject)
  procedure dep_004EF810(P: TP);
  function dep_004EFAFC(P: TP): Boolean;
end;
TA8 = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  F1C: Integer;
  function dep_004F2C20: Pointer;
  function dep_004F2C0C: Pointer;
  function dep_004F2C28: Pointer;
end;
TX = class(TObject)
  Pad: array[0..$A0-5] of Byte;
  FA0: TA0;
  Pad1: array[0..3] of Byte;
  FA8: TA8;
  Pad2: array[0..$DBFD-$AC-1] of Byte;
  FDBFD: Boolean;
  FDBFE: Boolean;
end;
TGL1 = procedure(A: Cardinal); stdcall;
TGL2 = procedure(A, B: Integer); stdcall;
TGL4 = procedure(A, B, C: Integer; D: Pointer); stdcall;
TGL0 = procedure; stdcall;
var
  dep_008FC7F8: ^Integer;
  dep_008FBC68: ^Integer;
  dep_008FBBEC: ^Boolean;
  dep_008FC854: ^Integer;
  dep_008FC240: ^Integer;
  dep_008FC864: ^Integer;
procedure dep_004AFBBC(A: Cardinal; P: Pointer); stdcall;
procedure dep_004AFCCC(A: Cardinal); stdcall;
procedure dep_004AFCC4(A: Cardinal); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFEB4(A, B, C: Integer; D: Pointer); stdcall;
procedure dep_004AFCB4(A, B, C: Integer; D: Pointer); stdcall;
procedure dep_004AFB74(A, B, C: Integer); stdcall;
procedure dep_004AFE44(A, B, C: Integer); stdcall;
procedure sub_00802558(X: TX; P: TP);
implementation
procedure TG.dep_0088FAF8(B: Boolean); begin end;
procedure TG.dep_0088EFE8(B: Byte); begin end;
procedure TG.dep_0088EF90(B: Byte); begin end;
procedure TG.dep_0088F0F0(B: Byte); begin end;
procedure TG.dep_0088F0E0(B: Byte; C: Boolean); begin end;
procedure TG.dep_0088FC8C(A, B: Integer); begin end;
procedure TA0.dep_004EF810(P: TP); begin end;
function TA0.dep_004EFAFC(P: TP): Boolean; begin Result := False; end;
function TA8.dep_004F2C20: Pointer; begin Result := nil; end;
function TA8.dep_004F2C0C: Pointer; begin Result := nil; end;
function TA8.dep_004F2C28: Pointer; begin Result := nil; end;
procedure dep_004AFBBC(A: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFCCC(A: Cardinal); stdcall; begin end;
procedure dep_004AFCC4(A: Cardinal); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFEB4(A, B, C: Integer; D: Pointer); stdcall; begin end;
procedure dep_004AFCB4(A, B, C: Integer; D: Pointer); stdcall; begin end;
procedure dep_004AFB74(A, B, C: Integer); stdcall; begin end;
procedure dep_004AFE44(A, B, C: Integer); stdcall; begin end;
procedure sub_00802558(X: TX; P: TP);
var B0: ByteBool; B1: Boolean; BB: Boolean; L154: Integer; L4: Integer; Arr: array[0..3] of Integer;
begin
  
  if X.FA8.F1C > 3 then begin
    if not X.FDBFD then
      with P.F64^ do begin
        B0 := F114;
        dep_0088FAF8(False);
      end;
    if not X.FDBFE then
      with P.F64^ do begin
        B1 := 5 in F8C;
        if B1 then dep_0088EFE8(5);
      end;
    X.FA0.dep_004EF810(P);
    repeat
      BB := BB; BB := BB; BB := BB; L154 := L154;
      with P.F64^ do begin
        BB := 3 in F8C;
        L4 := F150;
        L154 := F154;
      end;
      dep_004AFBBC($B00, @Arr);
      P.F64^.dep_0088F0F0(3);
      P.F64^.dep_0088FC8C($408, $1602);
      dep_004AFCCC($8074);
      dep_004AFEB4(3, $1406, $30, X.FA8.dep_004F2C20);
      dep_004AFCCC($8076);
      dep_004AFCB4(4, $1406, $30, X.FA8.dep_004F2C0C);
      TGL1(dep_008FC7F8^ + 0)($8078);
      TGL4(dep_008FBC68^ + 0)(2, $1406, $30, X.FA8.dep_004F2C28);
      if dep_008FBBEC^ then TGL2(dep_008FC854^ + 0)(0, X.FA8.F1C);
      dep_004AFB74(5, 0, X.FA8.F1C);
      if dep_008FBBEC^ then TGL0(dep_008FC240^ + 0);
      TGL1(dep_008FC864^ + 0)($8078);
      dep_004AFCC4($8076);
      dep_004AFCC4($8074);
      dep_004AFCA4(@Arr);
      P.F64^.dep_0088FC8C(L4, L154);
      P.F64^.dep_0088F0E0(3, BB);
    until not X.FA0.dep_004EFAFC(P);
    dep_004AFE44($2300, $2200, $2100);
    if not X.FDBFE then if B1 then P.F64^.dep_0088EF90(5);
    if not X.FDBFD then P.F64^.dep_0088FAF8(B0);
  end;
end;
end.
