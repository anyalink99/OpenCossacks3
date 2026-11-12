unit TerrainEvents96;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SectorGeometry94,TerrainTriangles96;
type
 { Reserved virtual entries specify spacing only: their signatures are unknown.
   Never instantiate, override or call them. Only Changed at VMT+$A0 is modeled. }
 TNativeSceneView96=class(TObject)
 protected
  procedure Reserved000;virtual;abstract;
  procedure Reserved004;virtual;abstract;
  procedure Reserved008;virtual;abstract;
  procedure Reserved00C;virtual;abstract;
  procedure Reserved010;virtual;abstract;
  procedure Reserved014;virtual;abstract;
  procedure Reserved018;virtual;abstract;
  procedure Reserved01C;virtual;abstract;
  procedure Reserved020;virtual;abstract;
  procedure Reserved024;virtual;abstract;
  procedure Reserved028;virtual;abstract;
  procedure Reserved02C;virtual;abstract;
  procedure Reserved030;virtual;abstract;
  procedure Reserved034;virtual;abstract;
  procedure Reserved038;virtual;abstract;
  procedure Reserved03C;virtual;abstract;
  procedure Reserved040;virtual;abstract;
  procedure Reserved044;virtual;abstract;
  procedure Reserved048;virtual;abstract;
  procedure Reserved04C;virtual;abstract;
  procedure Reserved050;virtual;abstract;
  procedure Reserved054;virtual;abstract;
  procedure Reserved058;virtual;abstract;
  procedure Reserved05C;virtual;abstract;
  procedure Reserved060;virtual;abstract;
  procedure Reserved064;virtual;abstract;
  procedure Reserved068;virtual;abstract;
  procedure Reserved06C;virtual;abstract;
  procedure Reserved070;virtual;abstract;
  procedure Reserved074;virtual;abstract;
  procedure Reserved078;virtual;abstract;
  procedure Reserved07C;virtual;abstract;
  procedure Reserved080;virtual;abstract;
  procedure Reserved084;virtual;abstract;
  procedure Reserved088;virtual;abstract;
  procedure Reserved08C;virtual;abstract;
  procedure Reserved090;virtual;abstract;
  procedure Reserved094;virtual;abstract;
  procedure Reserved098;virtual;abstract;
  procedure Reserved09C;virtual;abstract;
 public
  procedure Changed;virtual;abstract;
 end;
 THeightFieldEvents96=class(TNativeSceneView96)
  Gap004:array[0..$AB]of Byte;OnFace:TFaceQuery;OnHeight:THeightQuery96;
  Gap0C0:array[0..7]of Byte;HasFace:Boolean;
  procedure SetFaceQuery(Value:TFaceQuery);
  procedure SetHeightQuery(Value:THeightQuery96);
 end;
implementation
procedure THeightFieldEvents96.SetFaceQuery(Value:TFaceQuery);
begin HasFace:=False;OnFace:=Value;if Assigned(OnFace)then HasFace:=True;end;
procedure THeightFieldEvents96.SetHeightQuery(Value:THeightQuery96);
begin OnHeight:=Value;Changed;end;
end.
