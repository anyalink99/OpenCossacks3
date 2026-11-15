unit TerrainSlope98;
interface
uses ScriptMapNative81;
type
 TPlacementDimensions98=class
 private Pad004:array[0..$17]of Byte;
 public Width,Height:Integer;
 end;
 TSlopeOptions98=class
 private Pad004:array[0..7]of Byte;
 public Dimensions:TPlacementDimensions98;Pad010:array[0..$1B]of Byte;
 MinimumSlope,MaximumSlope:Single;
 end;
 TTerrainSlope98=class
 private Pad004:array[0..$1B]of Byte;
 public Width,Height:Integer;Pad028:array[0..$6F]of Byte;Rows:TMapVertexRows;
 function Minimum(MinRow,MaxRow,MinCol,MaxCol:Integer):Single;
 function RejectSlope(Row,Col:Integer;Options:TSlopeOptions98):Boolean;
 end;
function MinNative(A,B:Integer):Integer;
function MaxNative(A,B:Integer):Integer;
function BetweenNative(Value,Lo,Hi:Single):Boolean;
implementation
function MinNative(A,B:Integer):Integer;begin Result:=0;end;
function MaxNative(A,B:Integer):Integer;begin Result:=0;end;
function BetweenNative(Value,Lo,Hi:Single):Boolean;begin Result:=False;end;
function TTerrainSlope98.Minimum(MinRow,MaxRow,MinCol,MaxCol:Integer):Single;
var R0,R1,C0,C1,R,C:Integer;
begin
 Result:=3.4e38;
 R0:=MaxNative(MinRow,0);R1:=MinNative(MaxRow,Width-1);
 C0:=MaxNative(MinCol,0);C1:=MinNative(MaxCol,Height-1);
 for R:=R0 to R1 do for C:=C0 to C1 do if Rows[R][C]<Result then Result:=Rows[R][C];
end;
function TTerrainSlope98.RejectSlope(Row,Col:Integer;Options:TSlopeOptions98):Boolean;
var HalfWidth,HalfHeight:Integer;
begin
 HalfWidth:=Options.Dimensions.Width div 2;HalfHeight:=Options.Dimensions.Height div 2;
 if not BetweenNative(Row,HalfWidth,Width-HalfWidth-1)or
    not BetweenNative(Col,HalfHeight,Height-HalfHeight-1)then begin Result:=True;Exit;end;
 if(Rows[Row][Col]-Rows[Row-HalfWidth][Col]>Options.MaximumSlope)or
 (Rows[Row][Col]-Rows[Row-HalfWidth][Col]<Options.MinimumSlope)then begin Result:=True;Exit;end;
 if(Rows[Row][Col]-Rows[HalfWidth+Row][Col]>Options.MaximumSlope)or
 (Rows[Row][Col]-Rows[HalfWidth+Row][Col]<Options.MinimumSlope)then begin Result:=True;Exit;end;
 if(Rows[Row][Col]-Rows[Row][Col-HalfHeight]>Options.MaximumSlope)or
 (Rows[Row][Col]-Rows[Row][Col-HalfHeight]<Options.MinimumSlope)then begin Result:=True;Exit;end;
 if(Rows[Row][Col]-Rows[Row][HalfHeight+Col]>Options.MaximumSlope)or
 (Rows[Row][Col]-Rows[Row][Col+HalfHeight]<Options.MinimumSlope)then begin Result:=True;Exit;end;
 Result:=False;
end;
end.
