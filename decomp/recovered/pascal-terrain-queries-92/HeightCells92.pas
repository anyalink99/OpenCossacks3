unit HeightCells92;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils;
type
 THeightCells92=class(TObject)
  Width,Height:Integer;Gap00C:array[0..$4B]of Byte;Texture:Pointer;
  procedure RefreshTexture;
  function TextureHandle:Pointer;
  function CenteredBounds(X,Y:Integer):Boolean;
  function Value(X,Y:Integer):Single;
  procedure SetValue(X,Y:Integer;Value:Single);
  function SampleVertex(X,Y:Integer):Single;
  procedure RefreshPattern(X,Y:Integer);
  function AllowHeight(X,Y:Integer;Value:Single):Boolean;
  procedure RaiseTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
  procedure LowerTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
  procedure AddHeight(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
  procedure SmoothTerrain(X,Y:Integer;Round:Boolean;Radius:Byte);
 end;
function DegreesToRadians92(Value:Extended):Extended;
function HeightTangent92(Value:Extended):Extended;
function WeightedDistance92(X,Y:Integer;ScaleX,ScaleY:Single):Single;
implementation
procedure THeightCells92.RefreshTexture;begin raise Exception.Create('Native texture update');end;
function THeightCells92.CenteredBounds(X,Y:Integer):Boolean;begin raise Exception.Create('Native centered bounds');end;
function THeightCells92.Value(X,Y:Integer):Single;begin raise Exception.Create('Native vertex value');end;
procedure THeightCells92.SetValue(X,Y:Integer;Value:Single);begin raise Exception.Create('Native vertex write');end;
function THeightCells92.SampleVertex(X,Y:Integer):Single;begin raise Exception.Create('Native constrained vertex sample');end;
procedure THeightCells92.RefreshPattern(X,Y:Integer);begin raise Exception.Create('Native adjacent pattern update');end;
function THeightCells92.AllowHeight(X,Y:Integer;Value:Single):Boolean;begin raise Exception.Create('Native height filter');end;
function DegreesToRadians92(Value:Extended):Extended;begin raise Exception.Create('Native degrees to radians');end;
function HeightTangent92(Value:Extended):Extended;begin raise Exception.Create('Native tangent');end;
function WeightedDistance92(X,Y:Integer;ScaleX,ScaleY:Single):Single;begin raise Exception.Create('Native weighted squared distance');end;
function THeightCells92.TextureHandle:Pointer;
begin RefreshTexture;Result:=Texture;end;
procedure THeightCells92.RaiseTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
begin AddHeight(X,Y,Round,Radius,Delta);end;
procedure THeightCells92.LowerTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
begin AddHeight(X,Y,Round,Radius,-Delta);end;
procedure THeightCells92.AddHeight(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
var A,B,Attenuation:Single;I,J,NX,NY:Integer;Ratio,H:Single;
begin
 if Radius=0 then begin
  H:=Value(Width div 2+X,Height div 2+Y)+Delta;
  if AllowHeight(X,Y,H)then SetValue(Width div 2+X,Height div 2+Y,H);
 end else begin
  A:=HeightTangent92(DegreesToRadians92(25));B:=A;
  Ratio:=Delta/WeightedDistance92(Radius,Radius,A,B);
  for I:=X-Radius to X+Radius do
   for J:=Y-Radius to Y+Radius do
    if CenteredBounds(I,J)then begin
     NX:=Width div 2+I;NY:=Height div 2+J;
     Attenuation:=WeightedDistance92(I-X,J-Y,A,B)*Ratio;
     H:=Value(NX,NY)+Delta-Attenuation;
     if Round or(Sqr(Radius)+0.001>=Sqr(X-I)+Sqr(Y-J))then
      if AllowHeight(I,J,H)then SetValue(NX,NY,H);
    end;
 end;
 Inc(Radius);
 for I:=X-Radius to X+Radius do
  for J:=Y-Radius to Y+Radius do
   RefreshPattern(Width div 2+I,-J+Height div 2);
end;
procedure THeightCells92.SmoothTerrain(X,Y:Integer;Round:Boolean;Radius:Byte);
var I,J:Integer;
 procedure SmoothAt(X,Y:Integer);
 var NX,NY:Integer;A,B,Left,Right,Up,Down,Center:Single;
 begin
  NX:=Width div 2+X;NY:=Height div 2+Y;
  Left:=SampleVertex(NX-1,NY);Right:=SampleVertex(NX+1,NY);
  Up:=SampleVertex(NX,NY-1);Down:=SampleVertex(NX,NY+1);Center:=SampleVertex(NX,NY);
  A:=(Left+Right)/2;B:=(Up+Down)/2;
  SetValue(NX,NY,((A+B)/2-Center)/2+Value(NX,NY));
 end;
begin
 for I:=X-Radius to X+Radius do
  for J:=Y-Radius to Y+Radius do
   if CenteredBounds(I,J)then
    if not Round then SmoothAt(I,J)
    else if Sqr(Radius)+0.001>=Sqr(X-I)+Sqr(Y-J) then SmoothAt(I,J);
 Inc(Radius);
 for I:=X-Radius to X+Radius do
  for J:=Y-Radius to Y+Radius do
   RefreshPattern(Width div 2+I,-J+Height div 2);
end;
end.
