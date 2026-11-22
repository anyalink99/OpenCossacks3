unit PilotBody004A2888;interface
type PV=^TV;TV=packed record X,Y,Z,W:Single;end;

procedure sub_004A2888(A,B,Dest:PV;S,T:Single);
implementation

procedure sub_004A2888(A,B,Dest:PV;S,T:Single);
begin Dest^.X:=S*A^.X+T*B^.X;Dest^.Y:=S*A^.Y+T*B^.Y;Dest^.Z:=S*A^.Z+T*B^.Z;Dest^.W:=S*A^.W+T*B^.W; end;
end.