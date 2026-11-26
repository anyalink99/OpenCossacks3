unit GB0055CD60;
interface
type
TR = class(TObject)
  procedure dep_0088F0E0(A: Byte; B: Byte);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088FB34(A: Byte; B: Single);
end;
TP = record
  Pad: array[0..$64-1] of Byte;
  F64: TR;
end;
TQ = class(TObject)
  Pad: array[0..$70-5] of Byte;
  F70: Byte;
end;
TX = class(TObject)
  F4: Integer;
  F8: TQ;
  Pad: array[0..$110-$C-1] of Byte;
  F110, F111, F112, F113, F114, F115: Byte;
  Pad2: array[0..1] of Byte;
  F118: Single;
  F11C, F11D: Byte;
  Pad3: array[0..1] of Byte;
  F120: Integer;
  procedure dep_0055D034(const P: TP);
  procedure sub_0055CD60(const P: TP);
end;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
implementation
procedure TR.dep_0088F0E0(A: Byte; B: Byte); begin end;
procedure TR.dep_0088FB78(A, B: Byte); begin end;
procedure TR.dep_0088FB34(A: Byte; B: Single); begin end;
procedure TX.dep_0055D034(const P: TP); begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure TX.sub_0055CD60(const P: TP);
begin
  dep_004AFCD4;
  P.F64.dep_0088F0E0(2, F114);
  P.F64.dep_0088FB78(F11C, F11D);
  P.F64.dep_0088F0E0(0, F113);
  P.F64.dep_0088FB34(F115, F118);
  P.F64.dep_0088F0E0($14, F112);
  P.F64.dep_0088F0E0(4, F111);
  P.F64.dep_0088F0E0(8, F110);
  dep_004AFCA4(@F120);
  if F8.F70 = 2 then dep_0055D034(P);
end;
end.
