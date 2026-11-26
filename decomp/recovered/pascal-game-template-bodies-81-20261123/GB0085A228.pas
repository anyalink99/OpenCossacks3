unit GB0085A228;
interface
type
TS8 = set of 0..7;
TG = record
  Pad0: array[0..$108] of Byte;
  F109: TS8;
  Pad1: array[0..1] of Byte;
  F10C: Integer;
end;
PG = ^TG;
TA = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
end;
T4 = class(TObject)
  procedure dep_004C0F6C;
end;
T18 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$18-9] of Byte;
  F18: T18;
  Pad1: array[0..0] of Byte;
  F1D: Boolean;
  Pad2: array[0..$28-$1E-1] of Byte;
  F28: Boolean;
  F29: Boolean;
  Pad3: array[0..$31-$2A-1] of Byte;
  F31: Boolean;
  procedure sub_0085A228(A: TA);
end;
procedure dep_0088FA74(var G: TG; B: Byte);
implementation
procedure T4.dep_004C0F6C; begin end;
procedure dep_0088FA74(var G: TG; B: Byte); begin end;
procedure TX.sub_0085A228(A: TA);
begin
  if F1D then
    F4.dep_004C0F6C;
  if F28 then
    dep_0088FA74(A.F64^, 0);
  if F29 then
    dep_0088FA74(A.F64^, 1);
  if F18.F8 > 0 then begin
    dep_0088FA74(A.F64^, 2);
    A.F64^.F109 := [];
  end;
  dep_0088FA74(A.F64^, 3);
  A.F64^.F10C := -1;
  F31 := False;
end;
end.
