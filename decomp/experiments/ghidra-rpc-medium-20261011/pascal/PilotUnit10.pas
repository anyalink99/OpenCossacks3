unit PilotUnit10;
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

procedure sub_0081BF4C(A:PData);
procedure dep_0081B924(A:PData; Value:Integer);
procedure dep_0081B940(A:PData; Value:Integer);
procedure dep_0081B964(A:PData; Value:Single);
implementation
procedure dep_0081B924(A:PData; Value:Integer);
begin  end;

procedure dep_0081B940(A:PData; Value:Integer);
begin  end;

procedure dep_0081B964(A:PData; Value:Single);
begin  end;
procedure sub_0081BF4C(A:PData);

begin
A^.B[$A0]:=0; A^.I[$B4 div 4]:=1024; A^.I[$B8 div 4]:=1024;
A^.B[$C8]:=0; A^.B[$BC]:=0; A^.B[$BD]:=0; A^.B[$BE]:=0;
A^.B[$BF]:=0; A^.B[$C0]:=0; A^.B[$C1]:=0;
A^.P[$A4 div 4]:=nil; A^.P[$B0 div 4]:=nil;
A^.S[$CC div 4]:=10; A^.S[$D0 div 4]:=2; A^.S[$F0 div 4]:=100;
dep_0081B924(A,10); dep_0081B940(A,10); dep_0081B964(A,0);
A^.B[$18C]:=1; A^.S[$1A8 div 4]:=1; A^.P[$1AC div 4]:=nil;
A^.P[$A8 div 4]:=nil; A^.B[$AC]:=0;
end;
end.
