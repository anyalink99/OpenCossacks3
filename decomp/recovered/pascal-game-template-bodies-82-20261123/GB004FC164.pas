unit GB004FC164;
interface
type
TR = class;
TQ = class(TObject)
  Pad0: array[0..$108-5] of Byte;
  F108: set of 0..7;
end;
TR = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TQ;
end;
TX = class(TObject)
  procedure dep_005022EC(P: Integer; R: TR; A: Integer);
  procedure dep_00501420(P: Integer; R: TR; A: Integer);
  procedure dep_004FFC78(P: Integer; R: TR);
  procedure dep_004FF680(P: Integer; R: TR);
  procedure sub_004FC164(P: Integer; R: TR);
end;
implementation
procedure TX.dep_005022EC(P: Integer; R: TR; A: Integer); begin end;
procedure TX.dep_00501420(P: Integer; R: TR; A: Integer); begin end;
procedure TX.dep_004FFC78(P: Integer; R: TR); begin end;
procedure TX.dep_004FF680(P: Integer; R: TR); begin end;
procedure TX.sub_004FC164(P: Integer; R: TR);
begin
  if 1 in R.F64.F108 then begin
    if 0 in R.F64.F108 then dep_005022EC(P, R, 0)
    else begin
      dep_00501420(P, R, 0);
      Exit;
    end;
  end else if 0 in R.F64.F108 then dep_004FFC78(P, R)
  else dep_004FF680(P, R);
end;
end.
