unit PilotUnit08;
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
TVector = array[0..2] of Single;
function sub_006B7F88(StartX,StartZ,EndX,EndZ:Single; Priority,Tree:Integer):Boolean; stdcall;
function dep_00705944:PData;
function dep_00406B7C(A:PData):Integer;
function dep_0050FBA0(Value,Low,High:Integer):Boolean;
procedure dep_004A2144(var V:TVector; X,Y,Z:Single);
function dep_0084D05C(A:PData; Tree:Integer; var V1,V2:TVector):Boolean;
implementation
function dep_00705944:PData;
begin Result:=nil; end;

function dep_00406B7C(A:PData):Integer;
begin Result:=0; end;

function dep_0050FBA0(Value,Low,High:Integer):Boolean;
begin Result:=False; end;

procedure dep_004A2144(var V:TVector; X,Y,Z:Single);
begin  end;

function dep_0084D05C(A:PData; Tree:Integer; var V1,V2:TVector):Boolean;
begin Result:=False; end;
function sub_006B7F88(StartX,StartZ,EndX,EndZ:Single; Priority,Tree:Integer):Boolean; stdcall;
var Root,Pool:PData; Saved:Single; V1,V2:TVector;
begin
Root:=dep_00705944(); Pool:=Root^.P[$4C div 4]^.P[$5C div 4]^.P[1];
if dep_0050FBA0(Tree,0,dep_00406B7C(Pool^.P[$68 div 4])) then begin
 Saved:=Pool^.P[$54 div 4]^.S[5]; Pool^.P[$54 div 4]^.I[5]:=Priority;
 dep_004A2144(V1,StartX,0,StartZ); dep_004A2144(V2,EndX,0,EndZ);
 Result:=dep_0084D05C(Pool^.P[$54 div 4],Tree,V1,V2);
 Pool^.P[$54 div 4]^.S[5]:=Saved;
end else Result:=False;
end;
end.
