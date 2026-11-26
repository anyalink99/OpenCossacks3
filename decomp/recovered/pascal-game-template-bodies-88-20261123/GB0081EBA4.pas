unit GB0081EBA4;
interface
type
TGLProc = procedure(A: Cardinal); stdcall;
PGLProc = ^TGLProc;
TS = class;
TRec = record A, B: Integer; end;
PRec = ^TRec;
TS = class(TObject)
  F4: Integer;
  Pad: array[0..$84-8-1] of Byte;
  F84: Integer;
  procedure dep_0085AB08(B: Byte);
  procedure dep_0085AB7C(B: Byte);
end;
TQ = record
  Pad: array[0..$64-1] of Byte;
  F64: PRec;
end;
PQ = ^TQ;
TX = class(TObject)
  Pad: array[0..$190-4-1] of Byte;
  F190: TS;
  procedure sub_0081EBA4(P: PQ; B: Boolean; S1: Boolean; S2: Integer; S3, S4: Byte);
end;
procedure dep_0088F1B8(const G: TRec; S: TS; const Q: TQ; N: Integer);
var dep_008FC87C: ^Pointer;
procedure dep_004AFB8C(A: Cardinal); stdcall;
implementation
procedure TS.dep_0085AB08(B: Byte); begin end;
procedure TS.dep_0085AB7C(B: Byte); begin end;
procedure dep_0088F1B8(const G: TRec; S: TS; const Q: TQ; N: Integer); begin end;
procedure dep_004AFB8C(A: Cardinal); stdcall; begin end;
procedure TX.sub_0081EBA4(P: PQ; B: Boolean; S1: Boolean; S2: Integer; S3, S4: Byte);
begin
  if B then
  begin
    F190.F84 := S2;
    F190.dep_0085AB08(S3);
    F190.dep_0085AB7C(S4);
    dep_0088F1B8(P.F64^, F190, P^, F190.F4);
  end;
  if S1 then
  begin
    TGLProc(Integer(dep_008FC87C^) + 0)($84C3);
    dep_004AFB8C($DE1);
    TGLProc(Integer(dep_008FC87C^) + 0)($84C0);
  end;
end;
end.
