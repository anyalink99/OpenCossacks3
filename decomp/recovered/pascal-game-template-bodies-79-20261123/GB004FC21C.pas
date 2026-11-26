unit GB004FC21C;
interface
type
TR64 = array[0..63] of Byte;
TA64 = array[0..1023] of TR64;
PA64 = ^TA64;
TS8 = set of 0..7;
{$A1}
TB = class(TObject)
  Pad0: array[0..$108-$4-1] of Byte;
  F108: TS8;
end;
TA = class(TObject)
  Pad0: array[0..$64-$4-1] of Byte;
  F64: TB;
end;
T60 = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  procedure dep_004F83CC(var R: TR64; I: Integer; P2, P1: Integer; A1: Single);
end;
TX = class(TObject)
  Pad0: array[0..$60-$4-1] of Byte;
  F60: T60;
  Pad1: array[0..$A4-$64-1] of Byte;
  FA4: PA64;
  procedure dep_004FE168(A: TA);
  procedure dep_004FD314(A: TA);
  procedure dep_004FCAB0(A: TA);
  procedure dep_004FC528(A: TA);
  procedure sub_004FC21C(P1, P2: Integer; A1: Single; A2: TA);
end;
{$A8}
function dep_0040BC58(Size: Integer): Pointer;
var dep_008F5C74: Integer;
implementation
procedure T60.dep_004F83CC(var R: TR64; I: Integer; P2, P1: Integer; A1: Single); begin end;
procedure TX.dep_004FE168(A: TA); begin end;
procedure TX.dep_004FD314(A: TA); begin end;
procedure TX.dep_004FCAB0(A: TA); begin end;
procedure TX.dep_004FC528(A: TA); begin end;
function dep_0040BC58(Size: Integer): Pointer; begin end;
procedure TX.sub_004FC21C(P1, P2: Integer; A1: Single; A2: TA);
var I: Integer;
begin
  if FA4 = nil then
    FA4 := dep_0040BC58(F60.FC shl 6);
  for I := F60.FC - 1 downto 0 do
    F60.dep_004F83CC(FA4^[I], I, P2, P1, A1);
  if 1 in A2.F64.F108 then
  begin
    if 0 in A2.F64.F108 then dep_004FE168(A2) else dep_004FD314(A2);
  end
  else if 0 in A2.F64.F108 then dep_004FCAB0(A2) else dep_004FC528(A2);
  Inc(dep_008F5C74);
end;
end.
