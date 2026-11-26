unit GB00580B7C;
interface
type
TRec = record A, B: Integer; end;
PRec = ^TRec;
TP1 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: PRec;
end;
TV00580B7C = class(TObject)
  Pad0: array[0..259] of Byte;
  F108: Single;
  F10C: array[0..3] of Integer;
  F11C: Byte;
  F11D: Byte;
  F11E: Byte;
  F11F: Byte;
  F120: Byte;
  F121: Byte;
  F122: Byte;
  F123: Byte;
  F124: Byte;
  F125: Byte;
  F126: Byte;
  procedure M(P: TP1);
end;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_0088FBC0(var S: TRec; A: Single);
procedure dep_0088F0E0(var S: TRec; A, B: Byte);
procedure dep_0088FB78(var S: TRec; A, B: Byte);
procedure dep_0088FAF8(var S: TRec; A: Byte);
procedure dep_0088FB14(var S: TRec; A: Byte);
implementation
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_0088FBC0(var S: TRec; A: Single); begin end;
procedure dep_0088F0E0(var S: TRec; A, B: Byte); begin end;
procedure dep_0088FB78(var S: TRec; A, B: Byte); begin end;
procedure dep_0088FAF8(var S: TRec; A: Byte); begin end;
procedure dep_0088FB14(var S: TRec; A: Byte); begin end;
procedure TV00580B7C.M(P: TP1);
begin
  dep_004AFCA4(@F10C);
  dep_0088FBC0(P.F64^, F108);
  dep_0088F0E0(P.F64^, 9, F122);
  dep_0088F0E0(P.F64^, 2, F126);
  dep_0088FB78(P.F64^, F11D, F11E);
  dep_0088FAF8(P.F64^, F125);
  dep_0088FB14(P.F64^, F11C);
  dep_0088F0E0(P.F64^, 4, F124);
  dep_0088F0E0(P.F64^, 3, F123);
  dep_0088F0E0(P.F64^, 7, F121);
  dep_0088F0E0(P.F64^, 5, F120);
  dep_0088F0E0(P.F64^, 8, F11F);
end;
end.
