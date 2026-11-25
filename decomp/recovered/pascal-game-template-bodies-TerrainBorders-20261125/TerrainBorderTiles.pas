unit TerrainBorderTiles;
{$G+}
interface
uses GCTerrainBorderState;

type
  TUV = array[0..1] of Single;
  TChangeKinds = set of 0..7;
  THeightOptions = set of 0..7;
  TDataChange = procedure(Sender: TObject; X, Y: Integer; Kind: Byte) of object;
  THeightSample = procedure(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV) of object;
  TTextureLoad = procedure(Sender: TObject; Target: Cardinal) of object;

  { Borrowed object layouts. TC class identifiers name the corresponding VMT self slots. }

  TC0059B670 = class
    Width, Height: Integer;
    Reserved0C: array[$0c..$1f] of Byte;
    OnChange: TDataChange;
    constructor Create;
    function HeightAt(X, Y: Integer): Single;
    function ColorAt(X, Y: Integer): TVector4;
  end;

  TCoordinates = class
    procedure SetComponent(Index: Integer; Value: Single);
  end;
  TScale = class
    Reserved04: array[$04..$17] of Byte;
    Origin: Single;
  end;
  TTexture = class
    Reserved04: array[$04..$67] of Byte;
    OnLoad: TTextureLoad;
    function NeedsMipmap: Boolean;
    function InternalFormat: Integer;
    procedure SetTextureFormat(Value: Byte);
    procedure SetMinFilter(Value: Byte);
    procedure SetMagFilter(Value: Byte);
    procedure SetCompression(Value: Byte);
    procedure SetDisabled(Value: Boolean);
    procedure SetTextureMode(Value: Byte);
    procedure Slot00; virtual; abstract;
    procedure Slot04; virtual; abstract;
    procedure Slot08; virtual; abstract;
    procedure Slot0C; virtual; abstract;
    procedure Slot10; virtual; abstract;
    function PixelFormat: Cardinal; virtual; abstract;
  end;
  TMaterialColor = class
    procedure AssignVector(const V: TVector4);
  end;
  TMaterialFace = class
    Reserved04: array[$04..$1b] of Byte;
    Value: TMaterialColor;
  end;
  TMaterial = class
    Reserved04: array[$04..$17] of Byte;
    Front: TMaterialFace;
    Reserved1C: array[$1c..$47] of Byte;
    FaceCulling, PolygonMode: Byte;
    function Back: TMaterialFace;
    function Texture: TTexture;
    procedure SetBlendingMode(Value: Byte);
  end;
  TC00541B78 = class
    Reserved04: array[$04..$3b] of Byte;
    Flags: THeightOptions;
    Reserved3D: array[$3d..$47] of Byte;
    Direction, Up, Scale: TCoordinates;
    Reserved54: array[$54..$9f] of Byte;
    Material: TMaterial;
    ReservedA4: array[$a4..$b7] of Byte;
    XRange, YRange: TScale;
    procedure SetOptions(Value: THeightOptions);
    procedure SetOnGetHeight(Event: THeightSample);
  end;
  TC004BF7C0 = class
    Reserved04: array[$04..$0f] of Byte;
    TextureHandle: Cardinal;
    constructor Create;
    procedure EnsureHandle;
    procedure CopyTexture(Target, PixelFormat, Width, Height, Handle, Level: Cardinal);
  end;
  TBorder = class
    Reserved04: array[$04..$a7] of Byte;
    Tiles: array[0..7] of TC0059B670;
    Fields: array[0..7] of TC00541B78;
    Dirty: array[0..7] of TChangeKinds;
    Current: Boolean;
    Framebuffers: array[0..7] of TC004BF7C0;
    Reserved114: Cardinal;
    Span: Single;
    Reserved11C: array[$11c..$123] of Byte;
    Slots: array[0..11] of Pointer;
    procedure Slot00; virtual; abstract;
    procedure Slot04; virtual; abstract;
    procedure Slot08; virtual; abstract;
    procedure Slot0C; virtual; abstract;
    procedure Slot10; virtual; abstract;
    procedure Slot14; virtual; abstract;
    procedure Slot18; virtual; abstract;
    procedure Slot1C; virtual; abstract;
    procedure Slot20; virtual; abstract;
    procedure Slot24; virtual; abstract;
    procedure Slot28; virtual; abstract;
    procedure Slot2C; virtual; abstract;
    procedure Slot30; virtual; abstract;
    procedure Slot34; virtual; abstract;
    procedure Slot38; virtual; abstract;
    procedure Slot3C; virtual; abstract;
    procedure Slot40; virtual; abstract;
    procedure Slot44; virtual; abstract;
    procedure Slot48; virtual; abstract;
    procedure Slot4C; virtual; abstract;
    procedure Slot50; virtual; abstract;
    procedure Slot54; virtual; abstract;
    procedure Slot58; virtual; abstract;
    procedure Slot5C; virtual; abstract;
    procedure Slot60; virtual; abstract;
    procedure Slot64; virtual; abstract;
    procedure Slot68; virtual; abstract;
    function AddChild(Kind: TClass): TC00541B78; virtual; abstract;
    function UseTileColors: Boolean;
    procedure SetDimensions(A, B: Single);
    procedure Sample0(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
    procedure Sample1(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
    procedure Sample2(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
    procedure Sample3(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
    procedure Sample4(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
    procedure Sample5(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
    procedure Sample6(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
    procedure Sample7(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
    procedure Changed0(Sender: TObject; X, Y: Integer; Kind: Byte);
    procedure Changed1(Sender: TObject; X, Y: Integer; Kind: Byte);
    procedure Changed2(Sender: TObject; X, Y: Integer; Kind: Byte);
    procedure Changed3(Sender: TObject; X, Y: Integer; Kind: Byte);
    procedure Changed4(Sender: TObject; X, Y: Integer; Kind: Byte);
    procedure Changed5(Sender: TObject; X, Y: Integer; Kind: Byte);
    procedure Changed6(Sender: TObject; X, Y: Integer; Kind: Byte);
    procedure Changed7(Sender: TObject; X, Y: Integer; Kind: Byte);
    procedure LoadTexture0(Sender: TObject; Target: Cardinal);
    procedure LoadTexture1(Sender: TObject; Target: Cardinal);
    procedure LoadTexture2(Sender: TObject; Target: Cardinal);
    procedure LoadTexture3(Sender: TObject; Target: Cardinal);
    procedure LoadTexture4(Sender: TObject; Target: Cardinal);
    procedure LoadTexture5(Sender: TObject; Target: Cardinal);
    procedure LoadTexture6(Sender: TObject; Target: Cardinal);
    procedure LoadTexture7(Sender: TObject; Target: Cardinal);
    procedure CreateFramebuffers;
    procedure Initialize;
  end;

procedure PrepareMaterial(Mat: TMaterial);

implementation

constructor TC0059B670.Create; begin inherited Create end;
function TC0059B670.HeightAt(X, Y: Integer): Single; begin Result := 0 end;
function TC0059B670.ColorAt(X, Y: Integer): TVector4; begin  end;
function TTexture.InternalFormat: Integer; begin Result := 0 end;
function TTexture.NeedsMipmap: Boolean; begin Result := False end;
procedure TMaterialColor.AssignVector(const V: TVector4); begin  end;
function TMaterial.Texture: TTexture; begin Result := nil end;
function TMaterial.Back: TMaterialFace; begin Result := nil end;
procedure TC00541B78.SetOptions(Value: THeightOptions); begin  end;
procedure TC00541B78.SetOnGetHeight(Event: THeightSample); begin  end;
constructor TC004BF7C0.Create; begin inherited Create end;
procedure TC004BF7C0.EnsureHandle; begin  end;
procedure TC004BF7C0.CopyTexture(Target, PixelFormat, Width, Height, Handle, Level: Cardinal); begin  end;
function TBorder.UseTileColors: Boolean; begin Result := False end;
procedure TBorder.SetDimensions(A, B: Single); begin  end;
procedure TCoordinates.SetComponent(Index: Integer; Value: Single); begin  end;
function SampleIndex(Value: Single): Integer; begin Result := 0 end;
procedure glTexImage2D(Target: Cardinal; Level, Format, Width, Height, Border: Integer; Color, Kind: Cardinal; Pixels: Pointer); stdcall; begin  end;
procedure TTexture.SetTextureFormat(Value: Byte); begin  end;
procedure TTexture.SetMinFilter(Value: Byte); begin  end;
procedure TTexture.SetMagFilter(Value: Byte); begin  end;
procedure TTexture.SetCompression(Value: Byte); begin  end;
procedure TTexture.SetDisabled(Value: Boolean); begin  end;
procedure TTexture.SetTextureMode(Value: Byte); begin  end;
procedure TMaterial.SetBlendingMode(Value: Byte); begin  end;

procedure PrepareMaterial(Mat: TMaterial);
begin
  Mat.FaceCulling := 0;
  Mat.PolygonMode := 0;
  Mat.Texture.SetTextureFormat(1);
  Mat.Texture.SetMinFilter(5);
  Mat.Texture.SetMagFilter(1);
  Mat.Texture.SetCompression(1);
  Mat.Texture.SetDisabled(False);
  Mat.Texture.SetTextureMode(1);
  Mat.SetBlendingMode(0);
  Mat.Front.Value.AssignVector(MaterialColor);
  Mat.Back.Value.AssignVector(MaterialColor);
end;

procedure TBorder.Sample0(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
var
  K, J: Integer;
begin
  J := SampleIndex((1 - (X - Fields[0].XRange.Origin) / Tiles[0].Height) * Tiles[0].Height);
  K := SampleIndex((Y - Fields[0].YRange.Origin) * Tiles[0].Width / Tiles[0].Width);
  Z := Tiles[0].HeightAt(K, J);
  UV[0] := 1 - K / Tiles[0].Width;
  UV[1] := J / Tiles[0].Height;
  if not UseTileColors then Color := DefaultWhite
  else Color := Tiles[0].ColorAt(K, J);
end;

procedure TBorder.Sample1(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
var
  K, J: Integer;
begin
  J := SampleIndex((1 - (X - Fields[1].XRange.Origin) / Tiles[1].Height) * Tiles[1].Height);
  K := SampleIndex((Y - Fields[1].YRange.Origin) * Tiles[1].Width / Tiles[1].Width);
  Z := Tiles[1].HeightAt(K, J);
  UV[0] := 1 - K / Tiles[1].Width;
  UV[1] := J / Tiles[1].Height;
  if not UseTileColors then Color := DefaultWhite
  else Color := Tiles[1].ColorAt(K, J);
end;

procedure TBorder.Sample2(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
var
  K, J: Integer;
begin
  J := SampleIndex((1 - (X - Fields[2].XRange.Origin) / Tiles[2].Height) * Tiles[2].Height);
  K := SampleIndex((Y - Fields[2].YRange.Origin) * Tiles[2].Width / Tiles[2].Width);
  Z := Tiles[2].HeightAt(K, J);
  UV[0] := 1 - K / Tiles[2].Width;
  UV[1] := J / Tiles[2].Height;
  if not UseTileColors then Color := DefaultWhite
  else Color := Tiles[2].ColorAt(K, J);
end;

procedure TBorder.Sample3(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
var
  K, J: Integer;
begin
  J := SampleIndex((1 - (X + Span / 2) / Tiles[3].Height) * Tiles[3].Height);
  K := SampleIndex((Y - Fields[3].YRange.Origin) * Tiles[3].Width / Tiles[3].Width);
  Z := Tiles[3].HeightAt(K, J);
  UV[0] := 1 - K / Tiles[3].Width;
  UV[1] := J / Tiles[3].Height;
  if not UseTileColors then Color := DefaultWhite
  else Color := Tiles[3].ColorAt(K, J);
end;

procedure TBorder.Sample4(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
var
  K, J: Integer;
begin
  J := SampleIndex((1 - (X - Fields[4].XRange.Origin) / Tiles[4].Height) * Tiles[4].Height);
  K := SampleIndex((Y - Fields[4].YRange.Origin) * Tiles[4].Width / Tiles[4].Width);
  Z := Tiles[4].HeightAt(K, J);
  UV[0] := 1 - K / Tiles[4].Width;
  UV[1] := J / Tiles[4].Height;
  if not UseTileColors then Color := DefaultWhite
  else Color := Tiles[4].ColorAt(K, J);
end;

procedure TBorder.Sample5(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
var
  K, J: Integer;
begin
  J := SampleIndex((1 - (X - Fields[5].XRange.Origin) / Tiles[5].Height) * Tiles[5].Height);
  K := SampleIndex((Y - Fields[5].YRange.Origin) * Tiles[5].Width / Tiles[5].Width);
  Z := Tiles[5].HeightAt(K, J);
  UV[0] := 1 - K / Tiles[5].Width;
  UV[1] := J / Tiles[5].Height;
  if not UseTileColors then Color := DefaultWhite
  else Color := Tiles[5].ColorAt(K, J);
end;

procedure TBorder.Sample6(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
var
  K, J: Integer;
begin
  J := SampleIndex((1 - (X - Fields[6].XRange.Origin) / Tiles[6].Height) * Tiles[6].Height);
  K := SampleIndex((Y + Span / 2) * Tiles[6].Width / Tiles[6].Width);
  Z := Tiles[6].HeightAt(K, J);
  UV[0] := 1 - K / Tiles[6].Width;
  UV[1] := J / Tiles[6].Height;
  if not UseTileColors then Color := DefaultWhite
  else Color := Tiles[6].ColorAt(K, J);
end;

procedure TBorder.Sample7(X, Y: Single; var Z: Single; var Color: TVector4; var UV: TUV);
var
  K, J: Integer;
begin
  J := SampleIndex((1 - (X - Fields[7].XRange.Origin) / Tiles[7].Height) * Tiles[7].Height);
  K := SampleIndex((Y - Fields[7].YRange.Origin) * Tiles[7].Width / Tiles[7].Width);
  Z := Tiles[7].HeightAt(K, J);
  UV[0] := 1 - K / Tiles[7].Width;
  UV[1] := J / Tiles[7].Height;
  if not UseTileColors then Color := DefaultWhite
  else Color := Tiles[7].ColorAt(K, J);
end;

procedure TBorder.Changed0(Sender: TObject; X, Y: Integer; Kind: Byte);
begin
  if not (Kind in Dirty[0]) then Include(Dirty[0], Kind);
  if Kind = 0 then Current := False;
end;

procedure TBorder.Changed1(Sender: TObject; X, Y: Integer; Kind: Byte);
begin
  if not (Kind in Dirty[1]) then Include(Dirty[1], Kind);
  if Kind = 0 then Current := False;
end;

procedure TBorder.Changed2(Sender: TObject; X, Y: Integer; Kind: Byte);
begin
  if not (Kind in Dirty[2]) then Include(Dirty[2], Kind);
  if Kind = 0 then Current := False;
end;

procedure TBorder.Changed3(Sender: TObject; X, Y: Integer; Kind: Byte);
begin
  if not (Kind in Dirty[3]) then Include(Dirty[3], Kind);
  if Kind = 0 then Current := False;
end;

procedure TBorder.Changed4(Sender: TObject; X, Y: Integer; Kind: Byte);
begin
  if not (Kind in Dirty[4]) then Include(Dirty[4], Kind);
  if Kind = 0 then Current := False;
end;

procedure TBorder.Changed5(Sender: TObject; X, Y: Integer; Kind: Byte);
begin
  if not (Kind in Dirty[5]) then Include(Dirty[5], Kind);
  if Kind = 0 then Current := False;
end;

procedure TBorder.Changed6(Sender: TObject; X, Y: Integer; Kind: Byte);
begin
  if not (Kind in Dirty[6]) then Include(Dirty[6], Kind);
  if Kind = 0 then Current := False;
end;

procedure TBorder.Changed7(Sender: TObject; X, Y: Integer; Kind: Byte);
begin
  if not (Kind in Dirty[7]) then Include(Dirty[7], Kind);
  if Kind = 0 then Current := False;
end;

procedure TBorder.LoadTexture0(Sender: TObject; Target: Cardinal);
begin
  { Native texture upload boundary. }
end;

procedure TBorder.LoadTexture1(Sender: TObject; Target: Cardinal);
begin
  { Native texture upload boundary. }
end;

procedure TBorder.LoadTexture2(Sender: TObject; Target: Cardinal);
begin
  { Native texture upload boundary. }
end;

procedure TBorder.LoadTexture3(Sender: TObject; Target: Cardinal);
begin
  { Native texture upload boundary. }
end;

procedure TBorder.LoadTexture4(Sender: TObject; Target: Cardinal);
begin
  { Native texture upload boundary. }
end;

procedure TBorder.LoadTexture5(Sender: TObject; Target: Cardinal);
begin
  { Native texture upload boundary. }
end;

procedure TBorder.LoadTexture6(Sender: TObject; Target: Cardinal);
begin
  { Native texture upload boundary. }
end;

procedure TBorder.LoadTexture7(Sender: TObject; Target: Cardinal);
begin
  { Native texture upload boundary. }
end;

procedure TBorder.CreateFramebuffers;
begin
  Framebuffers[0] := TC004BF7C0.Create;
  Framebuffers[1] := TC004BF7C0.Create;
  Framebuffers[2] := TC004BF7C0.Create;
  Framebuffers[3] := TC004BF7C0.Create;
  Framebuffers[4] := TC004BF7C0.Create;
  Framebuffers[5] := TC004BF7C0.Create;
  Framebuffers[6] := TC004BF7C0.Create;
  Framebuffers[7] := TC004BF7C0.Create;
end;

procedure TBorder.Initialize;
begin
  Tiles[0] := TC0059B670.Create;
  Tiles[1] := TC0059B670.Create;
  Tiles[2] := TC0059B670.Create;
  Tiles[3] := TC0059B670.Create;
  Tiles[4] := TC0059B670.Create;
  Tiles[5] := TC0059B670.Create;
  Tiles[6] := TC0059B670.Create;
  Tiles[7] := TC0059B670.Create;
  Tiles[0].OnChange := Changed0;
  Tiles[1].OnChange := Changed1;
  Tiles[2].OnChange := Changed2;
  Tiles[3].OnChange := Changed3;
  Tiles[4].OnChange := Changed4;
  Tiles[5].OnChange := Changed5;
  Tiles[6].OnChange := Changed6;
  Tiles[7].OnChange := Changed7;
  Fields[0] := AddChild(TC00541B78);
  Fields[0].Direction.SetComponent(0, 0);
  Fields[0].Direction.SetComponent(1, 1);
  Fields[0].Direction.SetComponent(2, 0);
  Fields[0].Up.SetComponent(0, 0);
  Fields[0].Up.SetComponent(1, 0);
  Fields[0].Up.SetComponent(2, 1);
  Fields[0].Scale.SetComponent(0, 1);
  Fields[0].Scale.SetComponent(1, 1);
  Fields[0].Scale.SetComponent(2, 1);
  Fields[0].SetOnGetHeight(Sample0);
  PrepareMaterial(Fields[0].Material);
  Fields[0].Material.Texture.OnLoad := LoadTexture0;
  Fields[0].Flags := [0];
  Fields[0].SetOptions([0]);
  Fields[1] := AddChild(TC00541B78);
  Fields[1].Direction.SetComponent(0, 0);
  Fields[1].Direction.SetComponent(1, 1);
  Fields[1].Direction.SetComponent(2, 0);
  Fields[1].Up.SetComponent(0, 0);
  Fields[1].Up.SetComponent(1, 0);
  Fields[1].Up.SetComponent(2, 1);
  Fields[1].Scale.SetComponent(0, 1);
  Fields[1].Scale.SetComponent(1, 1);
  Fields[1].Scale.SetComponent(2, 1);
  Fields[1].SetOnGetHeight(Sample1);
  PrepareMaterial(Fields[1].Material);
  Fields[1].Material.Texture.OnLoad := LoadTexture1;
  Fields[1].Flags := [0];
  Fields[1].SetOptions([0]);
  Fields[2] := AddChild(TC00541B78);
  Fields[2].Direction.SetComponent(0, 0);
  Fields[2].Direction.SetComponent(1, 1);
  Fields[2].Direction.SetComponent(2, 0);
  Fields[2].Up.SetComponent(0, 0);
  Fields[2].Up.SetComponent(1, 0);
  Fields[2].Up.SetComponent(2, 1);
  Fields[2].Scale.SetComponent(0, 1);
  Fields[2].Scale.SetComponent(1, 1);
  Fields[2].Scale.SetComponent(2, 1);
  Fields[2].SetOnGetHeight(Sample2);
  PrepareMaterial(Fields[2].Material);
  Fields[2].Material.Texture.OnLoad := LoadTexture2;
  Fields[2].Flags := [0];
  Fields[2].SetOptions([0]);
  Fields[3] := AddChild(TC00541B78);
  Fields[3].Direction.SetComponent(0, 0);
  Fields[3].Direction.SetComponent(1, 1);
  Fields[3].Direction.SetComponent(2, 0);
  Fields[3].Up.SetComponent(0, 0);
  Fields[3].Up.SetComponent(1, 0);
  Fields[3].Up.SetComponent(2, 1);
  Fields[3].Scale.SetComponent(0, 1);
  Fields[3].Scale.SetComponent(1, 1);
  Fields[3].Scale.SetComponent(2, 1);
  Fields[3].SetOnGetHeight(Sample3);
  PrepareMaterial(Fields[3].Material);
  Fields[3].Material.Texture.OnLoad := LoadTexture3;
  Fields[3].Flags := [0];
  Fields[3].SetOptions([0]);
  Fields[4] := AddChild(TC00541B78);
  Fields[4].Direction.SetComponent(0, 0);
  Fields[4].Direction.SetComponent(1, 1);
  Fields[4].Direction.SetComponent(2, 0);
  Fields[4].Up.SetComponent(0, 0);
  Fields[4].Up.SetComponent(1, 0);
  Fields[4].Up.SetComponent(2, 1);
  Fields[4].Scale.SetComponent(0, 1);
  Fields[4].Scale.SetComponent(1, 1);
  Fields[4].Scale.SetComponent(2, 1);
  Fields[4].SetOnGetHeight(Sample4);
  PrepareMaterial(Fields[4].Material);
  Fields[4].Material.Texture.OnLoad := LoadTexture4;
  Fields[4].Flags := [0];
  Fields[4].SetOptions([0]);
  Fields[5] := AddChild(TC00541B78);
  Fields[5].Direction.SetComponent(0, 0);
  Fields[5].Direction.SetComponent(1, 1);
  Fields[5].Direction.SetComponent(2, 0);
  Fields[5].Up.SetComponent(0, 0);
  Fields[5].Up.SetComponent(1, 0);
  Fields[5].Up.SetComponent(2, 1);
  Fields[5].Scale.SetComponent(0, 1);
  Fields[5].Scale.SetComponent(1, 1);
  Fields[5].Scale.SetComponent(2, 1);
  Fields[5].SetOnGetHeight(Sample5);
  PrepareMaterial(Fields[5].Material);
  Fields[5].Material.Texture.OnLoad := LoadTexture5;
  Fields[5].Flags := [0];
  Fields[5].SetOptions([0]);
  Fields[6] := AddChild(TC00541B78);
  Fields[6].Direction.SetComponent(0, 0);
  Fields[6].Direction.SetComponent(1, 1);
  Fields[6].Direction.SetComponent(2, 0);
  Fields[6].Up.SetComponent(0, 0);
  Fields[6].Up.SetComponent(1, 0);
  Fields[6].Up.SetComponent(2, 1);
  Fields[6].Scale.SetComponent(0, 1);
  Fields[6].Scale.SetComponent(1, 1);
  Fields[6].Scale.SetComponent(2, 1);
  Fields[6].SetOnGetHeight(Sample6);
  PrepareMaterial(Fields[6].Material);
  Fields[6].Material.Texture.OnLoad := LoadTexture6;
  Fields[6].Flags := [0];
  Fields[6].SetOptions([0]);
  Fields[7] := AddChild(TC00541B78);
  Fields[7].Direction.SetComponent(0, 0);
  Fields[7].Direction.SetComponent(1, 1);
  Fields[7].Direction.SetComponent(2, 0);
  Fields[7].Up.SetComponent(0, 0);
  Fields[7].Up.SetComponent(1, 0);
  Fields[7].Up.SetComponent(2, 1);
  Fields[7].Scale.SetComponent(0, 1);
  Fields[7].Scale.SetComponent(1, 1);
  Fields[7].Scale.SetComponent(2, 1);
  Fields[7].SetOnGetHeight(Sample7);
  PrepareMaterial(Fields[7].Material);
  Fields[7].Material.Texture.OnLoad := LoadTexture7;
  Fields[7].Flags := [0];
  Fields[7].SetOptions([0]);
  Dirty[0] := [0, 1];
  Dirty[1] := [0, 1];
  Dirty[2] := [0, 1];
  Dirty[3] := [0, 1];
  Dirty[4] := [0, 1];
  Dirty[5] := [0, 1];
  Dirty[6] := [0, 1];
  Dirty[7] := [0, 1];
  Current := False;
  CreateFramebuffers;
  Slots[0] := nil;
  Slots[1] := nil;
  Slots[2] := nil;
  Slots[3] := nil;
  Slots[4] := nil;
  Slots[5] := nil;
  Slots[6] := nil;
  Slots[7] := nil;
  Slots[8] := nil;
  Slots[9] := nil;
  Slots[10] := nil;
  Slots[11] := nil;
  SetDimensions(128, 16);
end;

end.
