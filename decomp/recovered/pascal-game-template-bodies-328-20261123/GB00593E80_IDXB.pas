unit GB00593E80_IDXB;
interface
uses Classes;
type
  TNotifyEvent = procedure(Sender: TObject) of object;
  TTextureNeededEvent = procedure(Sender: TObject; var textureFileName: string) of object;
  { OSWMisc: GLScene TGLUpdateAbleObject (instance size $18) }
  TOSWUpdateAbleObject = class(TPersistent)
  private
    FOwner: TPersistent;
    FUpdating: Integer;
    FOnNotifyChange: TNotifyEvent;
  end;
  { OSWTexture: GLScene TGLTextureImage (instance size $28; Width/Height through virtual getters) }
  TOSWTextureImage = class(TOSWUpdateAbleObject)
  private
    FOwnerTexture: TPersistent;
    FOnTextureNeeded: TTextureNeededEvent;
  end;
  { OSWProcTextures: GLScene TGLProcTextureNoise (instance size $C44; published MinCut +34,
    NoiseSharpness +38, Seamless +40; the 256 gradient vectors at +44) }
  TOSWProcTextureNoise = class(TOSWTextureImage)
  private
    FNoiseMap: TObject;
    FWidth, FHeight: Integer;
    FMinCut: Byte;
    FNoiseSharpness: Single;
    FNoiseAnimate: Single;
    FSeamless: Boolean;
    FGradients: array[0..256 * 3 - 1] of Single;
  public
    function Noise(x, y: Single): Single;
  end;

function dep_004A6AA0(v: Single): Integer;  { Floor }
function dep_00593E1C(t: Single): Single;  { Smooth }
function dep_00593ED8(t, a, b: Single): Single;  { Lerp }
function dep_00593E5C(ix, iy, iz: Integer): Integer;  { Index }
implementation
function dep_004A6AA0(v: Single): Integer; begin Result := 0; end;
function dep_00593E1C(t: Single): Single; begin Result := t; end;
function dep_00593ED8(t, a, b: Single): Single; begin Result := a; end;
function dep_00593E5C(ix, iy, iz: Integer): Integer; begin Result := 0; end;

function TOSWProcTextureNoise.Noise(x, y: Single): Single;
var
  fx0, fx1, fy0, fy1, fz0, fz1, wx, wy, wz, vx0, vx1, vy0, vy1, vz0, vz1: Single;
  ix, iy, iz: Integer;

  function Lattice(ix, iy, iz: Integer; fx, fy, fz: Single): Single;
  var
    g: Integer;
  begin
    g := dep_00593E5C(ix, iy, iz) * 3;
    Result := FGradients[g] * fx + FGradients[g + 1] * fy + FGradients[g + 2] * fz;
  end;

begin
  ix := dep_004A6AA0(x);
  fx0 := x - ix;
  fx1 := fx0 - 1;
  wx := dep_00593E1C(fx0);
  iy := dep_004A6AA0(y);
  fy0 := y - iy;
  fy1 := fy0 - 1;
  wy := dep_00593E1C(fy0);
  iz := dep_004A6AA0(FNoiseAnimate);
  fz0 := FNoiseAnimate - iz;
  fz1 := fz0 - 1;
  wz := dep_00593E1C(fz0);
  vx0 := Lattice(ix, iy, iz, fx0, fy0, fz0);
  vx1 := Lattice(ix + 1, iy, iz, fx1, fy0, fz0);
  vy0 := dep_00593ED8(wx, vx0, vx1);
  vx0 := Lattice(ix, iy + 1, iz, fx0, fy1, fz0);
  vx1 := Lattice(ix + 1, iy + 1, iz, fx1, fy1, fz0);
  vy1 := dep_00593ED8(wx, vx0, vx1);
  vz0 := dep_00593ED8(wy, vy0, vy1);
  vx0 := Lattice(ix, iy, iz + 1, fx0, fy0, fz1);
  vx1 := Lattice(ix + 1, iy, iz + 1, fx1, fy0, fz1);
  vy0 := dep_00593ED8(wx, vx0, vx1);
  vx0 := Lattice(ix, iy + 1, iz + 1, fx0, fy1, fz1);
  vx1 := Lattice(ix + 1, iy + 1, iz + 1, fx1, fy1, fz1);
  vy1 := dep_00593ED8(wx, vx0, vx1);
  vz1 := dep_00593ED8(wy, vy0, vy1);
  Result := dep_00593ED8(wz, vz0, vz1);
end;
end.
