unit PilotUnit06;
{$W+}
interface
type
 PData = ^TData;
 TData = packed record case Integer of
  0: (I: array[0..4095] of Integer);
  1: (U: array[0..4095] of Cardinal);
  2: (B: array[0..16383] of Byte);
  3: (W: array[0..8191] of Word);
  4: (P: array[0..4095] of PData);
  5: (Q: array[0..2047] of Int64);
  6: (S: array[0..4095] of Single);
  7: (D: array[0..2047] of Double);
 end;
 TPoint = packed record X,Y: SmallInt; Cost: Integer; end; PPoint=^TPoint;
 PInt64Value=^Int64;

function sub_007080FC(Collection:PData; First,Second:Pointer):Boolean;
function dep_008959B0(A:PData):Integer;
function dep_00895D5C(A:PData; I:Integer):PData;
function dep_0040BE30(A,B:Pointer):Boolean;
implementation
function dep_008959B0(A:PData):Integer;
begin Result:=0; end;

function dep_00895D5C(A:PData; I:Integer):PData;
begin Result:=nil; end;

function dep_0040BE30(A,B:Pointer):Boolean;
begin Result:=False; end;
function sub_007080FC(Collection:PData; First,Second:Pointer):Boolean;
var I:Integer;
begin
Result:=False;
if Collection<>nil then
 for I:=0 to dep_008959B0(Collection)-1 do
  if dep_0040BE30(First,dep_00895D5C(Collection,I)^.P[5]) and
     dep_0040BE30(Second,dep_00895D5C(Collection,I)^.P[4]) then begin Result:=True; Break; end;
end;
end.
