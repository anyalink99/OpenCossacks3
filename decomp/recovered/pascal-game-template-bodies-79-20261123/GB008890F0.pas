unit GB008890F0;
interface
type
TRec = record A, B: Integer; end;
PRec = ^TRec;
TP1 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: PRec;
end;
T38 = class(TObject)
  Pad0: array[0..183] of Byte;
  FBC: Byte;
end;
TV008890F0 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Byte;
  F38: T38;
  procedure M(P: TP1);
end;
procedure dep_0088FB78(var S: TRec; A, B: Byte);
procedure dep_0088EFE8(var S: TRec; A: Byte);
procedure dep_0088EF90(var S: TRec; A: Byte);
implementation
procedure dep_0088FB78(var S: TRec; A, B: Byte); begin end;
procedure dep_0088EFE8(var S: TRec; A: Byte); begin end;
procedure dep_0088EF90(var S: TRec; A: Byte); begin end;
procedure TV008890F0.M(P: TP1);
begin
  if F38.FBC <> F34 then
    if F38.FBC in [1, 2] then
      case F34 of
        2: dep_0088FB78(P.F64^, 6, 1);
        1: dep_0088FB78(P.F64^, 6, 7);
        5: dep_0088FB78(P.F64^, 4, 0);
      else
        dep_0088EFE8(P.F64^, 2);
      end
    else
      case F34 of
        2: begin dep_0088FB78(P.F64^, 6, 1); dep_0088EF90(P.F64^, 2); end;
        1: begin dep_0088FB78(P.F64^, 6, 7); dep_0088EF90(P.F64^, 2); end;
        5: begin dep_0088FB78(P.F64^, 4, 0); dep_0088EF90(P.F64^, 2); end;
      end;
end;
end.
