unit GB0085A160;
interface
type
TS8 = set of 0..7;
{$A1}
TG = record
  Pad0: array[0..$109-1] of Byte;
  F109: TS8;
end;
PG = ^TG;
TP = record
  Pad0: array[0..$64-1] of Byte;
  F64: PG;
end;
T4 = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_004C0F5C;
end;
T18 = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_004AA618(I: Integer): Integer;
end;
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$18-$8-1] of Byte;
  F18: T18;
  F1C: Boolean;
  F1D: Boolean;
  Pad1: array[0..$28-$1E-1] of Byte;
  F28: Boolean;
  F29: Boolean;
  Pad2: array[0..$31-$2A-1] of Byte;
  F31: Boolean;
  procedure dep_00859CA0;
  procedure dep_00859AB0;
  procedure dep_00859EB4(const P1: TP; P2: Integer);
  procedure sub_0085A160(const P1: TP; P2: Integer);
end;
{$A8}
procedure dep_0088FA48(const G: TG; B: Byte);
procedure dep_0088FAA0(const G: TG; I: Integer);
function dep_004A6D10(A, B: Integer): Integer;
implementation
procedure T4.dep_004C0F5C; begin end;
function T18.dep_004AA618(I: Integer): Integer; begin end;
procedure TX.dep_00859CA0; begin end;
procedure TX.dep_00859AB0; begin end;
procedure TX.dep_00859EB4(const P1: TP; P2: Integer); begin end;
procedure dep_0088FA48(const G: TG; B: Byte); begin end;
procedure dep_0088FAA0(const G: TG; I: Integer); begin end;
function dep_004A6D10(A, B: Integer): Integer; begin end;
procedure TX.sub_0085A160(const P1: TP; P2: Integer);
var I: Integer;
begin
  if F1C or (F4.F8 = 0) then
  begin
    dep_00859CA0;
    dep_00859AB0;
  end;
  if F1D then
  begin
    F4.dep_004C0F5C;
    dep_00859EB4(P1, P2);
    if F28 then dep_0088FA48(P1.F64^, 0);
    if F29 then dep_0088FA48(P1.F64^, 1);
    if F18.F8 > 0 then
    begin
      dep_0088FA48(P1.F64^, 2);
      P1.F64^.F109 := [];
      for I := 0 to dep_004A6D10(F18.F8, 8) - 1 do
        dep_0088FAA0(P1.F64^, F18.dep_004AA618(I));
    end;
    F31 := True;
  end;
end;
end.
