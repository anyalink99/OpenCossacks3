 procedure AppendPoint(X,Y:Single);
 begin N:=High(Points)+1;SetLength(Points,N+1);Points[N].X:=X;Points[N].Y:=Y;TTrackViews(Points)[N].Marker:=-1;Points[N].Enabled:=True;end;
 function HasExit(X,Y,AX,AY:Integer):Boolean;
 var DX,DY,L,R,T,B,I,J:Integer;
 begin DX:=Abs(X-AX);DY:=Abs(Y-AY);Result:=False;if(DX<=1)and(DY<=1)and(DX+DY>0)then begin
 if AX>0then L:=-1 else L:=0;if AX<Width-1 then R:=1 else R:=0;
 if AY>0then T:=-1 else T:=0;if AY<Height-1 then B:=1 else B:=0;
 for I:=L to R do for J:=T to B do if((I<>0)or(J<>0))and(Abs(AX+I-X)<=1)and(Abs(AY+J-Y)<=1)then
 if not QueryCell(Context,AX+I,AY+J)then begin Result:=True;Exit;end;end;end;
 function CachedPoint(var X,Y,LabelValue:Integer):Integer;
 var MinX,MaxX,MinY,MaxY,I,J:Integer;
 begin if LabelValue<0then begin Result:=Cells[X,Y].PathIndex;LabelValue:=Cells[X,Y].ZoneIndex;end
 else if Cells[X,Y].ZoneIndex=LabelValue then Result:=Cells[X,Y].PathIndex else Result:=-1;
 if Result<0then begin MinX:=MaxIntValue(X-1,0);MaxX:=MinInt(X+1,Width-1);MinY:=MaxIntValue(Y-1,0);MaxY:=MinInt(Y+1,Height-1);
 for I:=MinX to MaxX do for J:=MinY to MaxY do if((I<>X)or(J<>Y))and(Cells[I,J].PathIndex>=0)and((LabelValue<0)or(Cells[I,J].ZoneIndex=LabelValue))then
 begin Result:=Cells[I,J].PathIndex;LabelValue:=Cells[I,J].ZoneIndex;X:=I;Y:=J;Exit;end;end;end;
 function WalkSegment(Direction,LabelValue:Integer):Integer;
 var MinX,MaxX,MinY,MaxY,I,J,DX,DY:Integer;
 begin Result:=0;SetLength(Points,0);AppendPoint(StartV.X,StartV.Z);
 if LabelValue>=0then begin EndDistance:=Cells[EndX,EndY].PathIndex;StartDistance:=Cells[StartX,StartY].PathIndex;CX:=StartX;CY:=StartY;DX:=0;DY:=0;
 while(Abs(CX-EndX)>0)or(Abs(CY-EndY)>0)do begin NX:=-1;NY:=-1;
 if StartDistance+Direction>=0then begin
 if Within(CX+DX,0,Width-1)and Within(CY+DY,0,Height-1)and(Cells[CX+DX,CY+DY].ZoneIndex=LabelValue)and(Cells[CX+DX,CY+DY].PathIndex=StartDistance+Direction)then begin NX:=CX+DX;NY:=CY+DY;end;
 if NX<0then begin MinX:=MaxIntValue(CX-1,0);MaxX:=MinInt(CX+1,Width-1);MinY:=MaxIntValue(CY-1,0);MaxY:=MinInt(CY+1,Height-1);
 for I:=MinX to MaxX do for J:=MinY to MaxY do if(Cells[I,J].ZoneIndex=LabelValue)and(Cells[I,J].PathIndex=StartDistance+Direction)then begin NX:=I;NY:=J;end;end;end;
 if NX<0then begin MinX:=MaxIntValue(CX-1,0);MaxX:=MinInt(CX+1,Width-1);MinY:=MaxIntValue(CY-1,0);MaxY:=MinInt(CY+1,Height-1);
 for I:=MinX to MaxX do for J:=MinY to MaxY do if((I<>CX)or(J<>CY))and(Cells[I,J].ZoneIndex=LabelValue)and(((StartDistance+Direction<=0)and(Cells[I,J].PathIndex>=Cells[StartX,StartY].PathIndex))or((Direction>0)and(StartDistance+Direction>0)and(Cells[I,J].PathIndex=0)))then begin NX:=I;NY:=J;end;end;
 if(NX>=0)and(NY>=0)then begin
 if(NX-CX<>DX)or(NY-CY<>DY)then begin TempV:=TContourParent(Parent).CellToWorld(CY,CX);AppendPoint(TempV.X,TempV.Z);DX:=NX-CX;DY:=NY-CY;end;
 CX:=NX;CY:=NY;StartDistance:=Cells[NX,NY].PathIndex;
 if(CX=StartX)and(CY=StartY)then begin Result:=0;SetLength(Points,1);Break;end;Inc(Result);end else begin Result:=0;SetLength(Points,1);Break;end;end;
 if Result>0then begin if((EndX-CX<>DX)or(EndY-CY<>DY))and((EndX-CX<>0)or(EndY-CY<>0))then begin TempV:=TContourParent(Parent).CellToWorld(CY,CX);AppendPoint(TempV.X,TempV.Z);end;
 TempV:=TContourParent(Parent).CellToWorld(EndY,EndX);AppendPoint(TempV.X,TempV.Z);end;end;
 AppendPoint(EndV.X,EndV.Z);end;
 function Trace(X,Y,LabelValue:Integer;var AX,AY:Integer):Boolean;
 var Best,Distance,CX,CY,PrevX,PrevY,NX,NY,MinX,MaxX,MinY,MaxY,I,J,StepCount:Integer;Found:Boolean;
 begin if Within(X,0,Width-1)and Within(Y,0,Height-1)then begin
 CX:=X;CY:=Y;PrevX:=-1;PrevY:=-1;AX:=-1;AY:=-1;Distance:=0;Result:=True;
 while Cells[CX,CY].PathIndex<0do begin Cells[CX,CY].PathIndex:=Distance;Cells[CX,CY].ZoneIndex:=LabelValue;Inc(Distance);Found:=False;NX:=-1;NY:=-1;Best:=0;
 MinX:=MaxIntValue(CX-1,0);MaxX:=MinInt(CX+1,Width-1);MinY:=MaxIntValue(CY-1,0);MaxY:=MinInt(CY+1,Height-1);
 for I:=MinX to MaxX do for J:=MinY to MaxY do if((I<>CX)or(J<>CY))and(Abs(I-PrevX)+Abs(J-PrevY)>1)then
 if QueryCell(Context,I,J)and(Abs(I-CX)+Abs(J-CY)>Best)and HasExit(CX,CY,I,J)then begin NX:=I;NY:=J;Best:=Abs(I-CX)+Abs(J-CY);Found:=True;end;
 if not Found or(Cells[NX,NY].PathIndex>0)or((Cells[NX,NY].ZoneIndex>=0)and(Cells[NX,NY].ZoneIndex<>LabelValue))then begin
 if not Within(X,1,Width-2)or not Within(Y,1,Height-2)then if not Within(NX,1,Width-2)or not Within(NY,1,Height-2)then Exit;
 Result:=False;AX:=CX;AY:=CY;StepCount:=Cells[AX,AY].PathIndex;Cells[AX,AY].ZoneIndex:=-1;Cells[AX,AY].PathIndex:=-1;CX:=AX;CY:=AY;
 for Distance:=StepCount-1 downto 0do begin MinX:=MaxIntValue(CX-1,0);MaxX:=MinInt(CX+1,Width-1);MinY:=MaxIntValue(CY-1,0);MaxY:=MinInt(CY+1,Height-1);
 for I:=MinX to MaxX do for J:=MinY to MaxY do if Cells[I,J].PathIndex=Distance then begin CX:=I;CY:=J;Cells[CX,CY].ZoneIndex:=-1;Cells[CX,CY].PathIndex:=-1;end;end;
 Exit;end;
 PrevX:=CX;PrevY:=CY;CX:=NX;CY:=NY;end;
 end else begin Result:=False;AX:=CX;AY:=CY;end;end;
