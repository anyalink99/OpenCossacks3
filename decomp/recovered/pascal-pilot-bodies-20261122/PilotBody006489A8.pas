unit PilotBody006489A8;
interface
type
 TVector=array[0..2] of Cardinal;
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
  8: (Pad4:Cardinal; Vec4:TVector);
 end;
 TPoint = packed record X,Y: SmallInt; Cost: Integer; end; PPoint=^TPoint;
 PInt64Value=^Int64;
PVector=^TVector; TGridPoint=array[0..1] of Integer;
procedure sub_006489A8(EndX,EndY,EndZ:Single); stdcall;
function dep_00705944:PData;
function dep_00705D48(A:PData):Boolean;
function dep_00705D38(A:PData):PData;
function dep_0078E2D4(A:PData):Integer;
procedure dep_0084DBF4(A:PData; Value:Integer);
function dep_007D1E20(A:PData):Integer;
function dep_007D5A2C(A:PData; Index:Integer):PData;
procedure dep_00890D28(A:PData; var V:TVector);
procedure dep_007D9374(A:PData; var V:TVector; var Point:TGridPoint);
procedure dep_004A2188(var V:TVector; X,Y,Z:Single);
function dep_0085DDF0(A:PData):Boolean;
procedure dep_0085F618(A:PData);
implementation
function dep_00705944:PData;
begin Result:=nil; end;

function dep_00705D48(A:PData):Boolean;
begin Result:=False; end;

function dep_00705D38(A:PData):PData;
begin Result:=nil; end;

function dep_0078E2D4(A:PData):Integer;
begin Result:=0; end;

procedure dep_0084DBF4(A:PData; Value:Integer);
begin  end;

function dep_007D1E20(A:PData):Integer;
begin Result:=0; end;

function dep_007D5A2C(A:PData; Index:Integer):PData;
begin Result:=nil; end;

procedure dep_00890D28(A:PData; var V:TVector);
begin  end;

procedure dep_007D9374(A:PData; var V:TVector; var Point:TGridPoint);
begin  end;

procedure dep_004A2188(var V:TVector; X,Y,Z:Single);
begin  end;

function dep_0085DDF0(A:PData):Boolean;
begin Result:=False; end;

procedure dep_0085F618(A:PData);
begin  end;
procedure sub_006489A8(EndX,EndY,EndZ:Single); stdcall;
var Value,Count:Integer; Obj,Node:PData; V:TVector; Point:TGridPoint;
begin
if dep_00705D48(dep_00705944()) then begin
 Value:=dep_0078E2D4(dep_00705D38(dep_00705944())^.P[$A8 div 4]);
 dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]^.I[1]:=Value;
 dep_0084DBF4(dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]^.P[2],
  dep_0078E2D4(dep_00705D38(dep_00705944())^.P[$A8 div 4]));
 Obj:=dep_00705D38(dep_00705944());
 dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]^.P[2]^.P[4]:=Obj;
 Count:=dep_007D1E20(dep_00705D38(dep_00705944())^.P[$CC div 4]);
 if Count>0 then begin
  Node:=dep_007D5A2C(dep_00705D38(dep_00705944())^.P[$CC div 4],Count-1);
  V:=Node^.Vec4;
 end else dep_00890D28(dep_00705D38(dep_00705944())^.P[$44 div 4],V);
 V[1]:=0;
 dep_007D9374(dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[1],V,Point);
 Node:=dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]; Node^.I[4]:=Point[0]; Node^.I[5]:=Point[1];
 dep_004A2188(V,EndX,0,EndZ);
 dep_007D9374(dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[1],V,Point);
 Node:=dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]; Node^.I[6]:=Point[0]; Node^.I[7]:=Point[1];
 if dep_0085DDF0(dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]) then
  dep_0085F618(dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]);
end;
end;
end.
