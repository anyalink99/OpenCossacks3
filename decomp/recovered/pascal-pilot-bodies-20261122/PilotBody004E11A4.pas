unit PilotBody004E11A4;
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

function sub_004E11A4(A:PData; Unused,Selector:Integer):Integer;
function dep_004E0D48(A:PData; Value:Integer):Integer;
function dep_004E0D68(A:PData; Value:Integer):Integer;
function dep_004E0D18(A:PData; Value:Integer):Integer;
implementation
function dep_004E0D48(A:PData; Value:Integer):Integer;
begin Result:=0; end;

function dep_004E0D68(A:PData; Value:Integer):Integer;
begin Result:=0; end;

function dep_004E0D18(A:PData; Value:Integer):Integer;
begin Result:=0; end;
function sub_004E11A4(A:PData; Unused,Selector:Integer):Integer;

begin
Result:=dep_004E0D48(A,$EE); Result:=dep_004E0D68(A,$E);
Result:=dep_004E0D18(A,$41); Result:=dep_004E0D18(A,$64); Result:=dep_004E0D18(A,$6F);
Result:=dep_004E0D18(A,$62); Result:=dep_004E0D18(A,$65);
Result:=dep_004E0D68(A,$64); Result:=dep_004E0D68(A,0); Result:=dep_004E0D68(A,0);
Selector:=A^.I[$3C div 4]; case Selector of 3:Result:=dep_004E0D18(A,1); 5:Result:=dep_004E0D18(A,2);
else Result:=dep_004E0D18(A,0); end;
end;
end.
