unit GB004EF468;
interface
type
TS8 = set of 0..7;
TG = class(TObject)
  Pad0: array[0..$8C-$4-1] of Byte;
  F8C: TS8;
  F8D: TS8;
  procedure dep_0088F148(B: Byte);
  procedure dep_0088F0F0(B: Byte);
end;
TA = record
  Pad0: array[0..$64-1] of Byte;
  F64: TG;
  Pad1: array[0..$100-$68-1] of Byte;
  F100: Boolean;
end;
TT = class(TObject)
  procedure dep_004E9D7C(var A: TA; Mode: Cardinal);
  procedure dep_004E9DCC(var A: TA; Mode: Cardinal);
end;
TV004EF468 = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TT;
  Pad1: array[0..$41-$1C-1] of Byte;
  F41: Byte;
  function dep_004EF108: TT;
  procedure sub_004EF468(var A: TA);
end;
implementation
procedure TG.dep_0088F148(B: Byte); begin end;
procedure TG.dep_0088F0F0(B: Byte); begin end;
procedure TT.dep_004E9D7C(var A: TA; Mode: Cardinal); begin end;
procedure TT.dep_004E9DCC(var A: TA; Mode: Cardinal); begin end;
function TV004EF468.dep_004EF108: TT; begin Result := nil; end;
procedure TV004EF468.sub_004EF468(var A: TA);
begin
  if 0 in A.F64.F8D then
    F18.dep_004E9D7C(A, $404)
  else
    F18.dep_004E9DCC(A, $404);
  if 4 in A.F64.F8C then
    case F41 of
      0: if not A.F100 then
         begin
           A.F64.dep_0088F148(4);
           dep_004EF108.dep_004E9D7C(A, $405);
         end;
      2: begin
           A.F64.dep_0088F148(4);
           dep_004EF108.dep_004E9D7C(A, $405);
         end;
    end
  else
    case F41 of
      0: if A.F100 then
           A.F64.dep_0088F0F0(4)
         else
           dep_004EF108.dep_004E9D7C(A, $405);
      1: A.F64.dep_0088F0F0(4);
      2: dep_004EF108.dep_004E9D7C(A, $405);
    end;
end;
end.
