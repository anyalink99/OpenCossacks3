unit GB004E9DCC;
interface
type
TG = record A, B: Integer; end;
PG = ^TG;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
end;
TA = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TA;
  Pad1: array[0..$28-$20-1] of Byte;
  F28: Byte;
  procedure sub_004E9DCC(P: TP; Q: Integer);
end;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_0088F35C(const G: TG; Q, R: Integer);
var dep_008F5ACC: array[0..255] of Integer;
implementation
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_0088F35C(const G: TG; Q, R: Integer); begin end;
procedure TX.sub_004E9DCC(P: TP; Q: Integer);
begin
  dep_004AFCA4(@F1C.F18);
  dep_0088F35C(P.F64^, Q, dep_008F5ACC[F28]);
end;
end.
