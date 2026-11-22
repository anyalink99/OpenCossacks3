unit CoronaTangent;

interface

uses Classes, GLImposter;

type
  { Borrowed view of the lookup array owned by a live native collection. }
  TCoronaLookupView = class(TOwnedCollection)
  private
    FCoronaTangentLookup: array of TCoronaTangentLookup;
  public
    procedure PrepareCoronaTangentLookup;
  end;

implementation

uses VectorGeometry;

procedure TCoronaLookupView.PrepareCoronaTangentLookup;
var
   i, j : Integer;
   boundary : Single;
   corona : TGLStaticImposterBuilderCorona;
begin
   SetLength(FCoronaTangentLookup, Count);
   // place them in the array and sort by ascending elevation
   for i:=0 to Count-1 do
      FCoronaTangentLookup[i].corona:=TGLStaticImposterBuilderCoronas(Self).Items[i];
   for i:=0 to Count-2 do for j:=i+1 to Count-1 do
      if FCoronaTangentLookup[j].corona.Elevation<FCoronaTangentLookup[i].corona.Elevation then begin
         corona:=FCoronaTangentLookup[j].corona;
         FCoronaTangentLookup[j].corona:=FCoronaTangentLookup[i].corona;
         FCoronaTangentLookup[i].corona:=corona;
      end;
   // adjust min max then intermediate boundaries
   FCoronaTangentLookup[0].minTan:=-1e30;
   FCoronaTangentLookup[Count-1].maxTan:=1e30;
   for i:=0 to Count-2 do begin
      boundary:=Tan((0.5*cPIdiv180)*( FCoronaTangentLookup[i].corona.Elevation
                                     +FCoronaTangentLookup[i+1].corona.Elevation));
      FCoronaTangentLookup[i].maxTan:=boundary;
      FCoronaTangentLookup[i+1].minTan:=boundary;
   end;
end;

end.
