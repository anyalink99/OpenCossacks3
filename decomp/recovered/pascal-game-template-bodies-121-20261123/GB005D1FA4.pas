unit GB005D1FA4;
interface
type
TCol = record R, G, B, A: Single; end;
TRnd = class(TObject)
  Pad0: array[0..$87] of Byte;
  F8C: set of 0..31;
  function dep_0088FD34(O: TObject): Boolean;
  procedure dep_0088EFE8(B: Byte);
  procedure dep_0088F0E0(B: Byte; V: Boolean);
  procedure dep_0088F1B8(P: Pointer; var Q; S: TObject);
  procedure dep_0088F244(P: Pointer; var Q);
end;
TQ = record
  Pad0: array[0..$3B] of Byte;
  F3C: Integer;
  F40: Integer;
  Pad1: array[0..$1F] of Byte;
  F64: TRnd;
end;
TV005D1FA4 = class(TObject)
  F4: Pointer;
  F8: Pointer;
  Pad0: array[0..3] of Byte;
  F10: Pointer;
  Pad1: array[0..3] of Byte;
  F18: Pointer;
  F1C: Pointer;
  F20: Pointer;
  Pad2: array[0..$F] of Byte;
  F34: Pointer;
  F38: Pointer;
  F3C: Pointer;
  Pad3: array[0..$B] of Byte;
  F4C: Integer;
  F50: Integer;
  Pad4: array[0..0] of Byte;
  F55: Boolean;
  Pad5: array[0..5] of Byte;
  F5C: Integer;
  F60: Integer;
  F64: TObject;
  function dep_005D3124: Boolean;
  procedure dep_005D29B0(A, B: Integer);
  procedure dep_005D2F8C(var Q: TQ);
  procedure sub_005D1FA4(var Q: TQ);
end;
procedure dep_004AFD74(Mode: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall;
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall;
procedure dep_004AFBBC(P: Cardinal; V: Pointer); stdcall;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall;
procedure dep_004AFCA4(V: Pointer); stdcall;
implementation
procedure dep_004AFD74(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall; begin end;
procedure dep_004AFBBC(P: Cardinal; V: Pointer); stdcall; begin end;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall; begin end;
procedure dep_004AFCA4(V: Pointer); stdcall; begin end;
function TRnd.dep_0088FD34(O: TObject): Boolean; begin Result := False; end;
procedure TRnd.dep_0088EFE8(B: Byte); begin end;
procedure TRnd.dep_0088F0E0(B: Byte; V: Boolean); begin end;
procedure TRnd.dep_0088F1B8(P: Pointer; var Q; S: TObject); begin end;
procedure TRnd.dep_0088F244(P: Pointer; var Q); begin end;
function TV005D1FA4.dep_005D3124: Boolean; begin Result := False; end;
procedure TV005D1FA4.dep_005D29B0(A, B: Integer); begin end;
procedure TV005D1FA4.dep_005D2F8C(var Q: TQ); begin end;
procedure TV005D1FA4.sub_005D1FA4(var Q: TQ);
var B9, BA, BB2: Boolean; M: TCol; I: Integer; BB: Boolean;
  procedure dep_005D1EFC(A, B, C: Pointer);
  begin
    if (@Q = nil) and (Self = nil) and B9 then Exit;
  end;
begin
  if not dep_005D3124 then Exit;
  dep_005D29B0(Q.F3C div 4, Q.F40 div 4);
  if F55 then dep_005D2F8C(Q);
  dep_004AFD74($1700);
  dep_004AFDCC;
  dep_004AFD4C;
  dep_004AFDEC(2 / F4C, 2 / F50, 1);
  dep_004AFD74($1701);
  dep_004AFDCC;
  dep_004AFD4C;
  dep_004AFC5C(0, 0, F4C, F50);
  BB := 8 in Q.F64.F8C;
  BB := BB;
  BA := 2 in Q.F64.F8C;
  BB2 := 5 in Q.F64.F8C;
  B9 := Q.F64.dep_0088FD34(F64);
  dep_004AFBBC($B00, @M);
  Q.F64.dep_0088EFE8(8);
  Q.F64.dep_0088EFE8(2);
  Q.F64.dep_0088EFE8(5);
  dep_004AFC9C(1, 1, 1, 1);
  dep_005D1EFC(F8, F10, F3C);
  dep_005D1EFC(nil, F10, F38);
  Q.F64.dep_0088F1B8(F4, Q, Self);
  for I := 0 to F60 - 1 do
  begin
    dep_005D1EFC(nil, F20, F34);
    dep_005D1EFC(nil, F18, F3C);
  end;
  for I := 0 to F5C - 1 do
  begin
    dep_005D1EFC(nil, F1C, F34);
    dep_005D1EFC(nil, F18, F38);
  end;
  Q.F64.dep_0088F244(F4, Q);
  dep_004AFCA4(@M);
  Q.F64.dep_0088F0E0(5, BB2);
  Q.F64.dep_0088F0E0(2, BA);
  Q.F64.dep_0088F0E0(8, BB);
  dep_004AFC5C(0, 0, Q.F3C, Q.F40);
  dep_004AFD74($1701);
  dep_004AFDBC;
  dep_004AFD74($1700);
  dep_004AFDBC;
end;
end.
