unit OSWSpriteFX;
{$I oc3.inc}

{ The sprite effect of the game (native unit OSWSpriteFX, 0x7F8CC8..0x7FE47F): the sprite effect of a scene object
  (it owns a TOSWSprite of OSWObjects and drives it from the owner's animation), the effect manager (cadencer,
  renderer, material library, end-of-time event, sorting) and the renderer object that draws all managers registered
  with it. Translated from this repository's decomp/ recovery and the disassembly of the game binary.

  Layout (32-bit offsets of the game, from the RTTI, the VMTs and the installed code):
    TOSWSpriteFXManager 0x54 (VMT 0x7F88A4, parent TOSWCadenceAbleComponent), TOSWBSpriteFX 0x3C (VMT 0x7F8A60,
    parent TOSWObjectPostEffect), TOSWSpriteFXRenderer 0xA4 (parent TOSWBaseSceneObject).

  PORT notes:
  - Virtual slots are overridden under the Sub_<VA8> names of the base slot bodies used by the other ported units.
  - The sprite fields are reached through the published properties of TOSWSprite (same fields as the game code).
  - The integer/boolean/string property getters return 0/False/'' for an unknown name like the game. }

interface

uses Classes, OSWScene, OSWPersistentClasses, OSWVectorTypes, OSWMisc, OSWCadencer, OSWTexture, OSWCollection,
  OSWSerializer, OSWObjects;

type
  TOSWSpriteFXRenderer = class;
  TOSWSpriteFXManager = class;
  TOSWBSpriteFX = class;

  TOSWSpriteFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;         { A0 }
  protected
    procedure RegisterManager(Manager: TOSWSpriteFXManager);                 { 0x7FDF98 }
    procedure UnRegisterManager(Manager: TOSWSpriteFXManager);               { 0x7FDFC0 }
    procedure UnRegisterAll;                                                 { 0x7FDFCC }
  public
    constructor Create(AOwner: TComponent); override;                        { 0x7FDFF8 }
    destructor Destroy; override;                                            { 0x7FE050 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;           { 0x7FE088 BuildList }
  end;

  { the sprite sorting mode (native TypeInfo 0x7F8818, EnumUnitName OSWSpriteFX) }
  TSpriteFXSorting = (ssBackward, ssForward);

  { the sprite effect manager (+$44 aligns the event to 8) }
  TOSWSpriteFXManager = class(TOSWCadenceAbleComponent)
  private
    FClients: TList;                             { 30 }
    FCadencer: TOSWCadencer;                     { 34 }
    FRenderer: TOSWSpriteFXRenderer;             { 38 }
    FManagerName: String;                        { 3C }
    FMaterialLibrary: TOSWMaterialLibrary;       { 40 }
    FOnEndTimeReached: TNotifyEvent;             { 48 }
    FSorting: TSpriteFXSorting;                  { 50 }
    procedure SetCadencer(Value: TOSWCadencer);                              { 0x7F8E50 }
    procedure SetRenderer(Value: TOSWSpriteFXRenderer);                      { 0x7F8D7C }
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary);                { 0x7F8E7C }
    procedure dep_007F8E50(Value: TOSWCadencer); inline;
    procedure dep_007F8D7C(Value: TOSWSpriteFXRenderer); inline;
    procedure dep_007F8E7C(Value: TOSWMaterialLibrary); inline;
  protected
    procedure DoSpriteEndTimeReached(Sender: TObject);                       { 0x7F8CC8 }
    procedure RegisterClient(Client: TOSWBSpriteFX);                         { 0x7F8DA8 }
    procedure UnRegisterClient(Client: TOSWBSpriteFX);                       { 0x7F8E08 }
    procedure UnRegisterAll;                                                 { 0x7F8E1C }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; { 0x7F8ECC }
  public
    constructor Create(AOwner: TComponent); override;                        { 0x7F8F08 }
    destructor Destroy; override;                                            { 0x7F8F78 }
    procedure Assign(Source: TPersistent); override;                         { 0x7F8FC8 (no inherited call) }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;    { 0x7F9024 DoProgress (empty) }
    function LoadFromStruct(Struct: TOSWParserStruct): Boolean;              { 0x7F9028 }
    function SaveToStruct(Struct: TOSWParserStruct): Boolean;                { 0x7F90AC }
    function Sub_007F9028(Struct: TOSWParserStruct): Boolean; inline;
    function Sub_007F90AC(Struct: TOSWParserStruct): Boolean; inline;
    procedure Sub_007F8D7C(Value: TOSWSpriteFXRenderer); inline;
    procedure Sub_007F8E50(Value: TOSWCadencer); inline;
    procedure Sub_007F8E7C(Value: TOSWMaterialLibrary); inline;
  published
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property Renderer: TOSWSpriteFXRenderer read FRenderer write SetRenderer;
    property ManagerName: String read FManagerName write FManagerName;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property OnEndTimeReached: TNotifyEvent read FOnEndTimeReached write FOnEndTimeReached;
    property Sorting: TSpriteFXSorting read FSorting write FSorting;
  end;

  { the sprite effect of a scene object (VMT 0x7F8A60, size 0x3C) }
  TOSWBSpriteFX = class(TOSWObjectPostEffect)
  private
    FManager: TOSWSpriteFXManager;               { 10 }
    FSprite: TOSWSprite;                         { 14 }
    FOnEndTimeFree: Boolean;                     { 18 }
    FOnEndTimeHide: Boolean;                     { 19 }
    FOnEndTimeDisable: Boolean;                  { 1A }
    FOnEndTimeFreeOwner: Boolean;                { 1B }
  public { t7: used by XParticleFX }
    FOnEndTimeState: AnsiString;                 { 1C }
  private
    FUnscale: Boolean;                           { 20 }
    FUnrotate: Boolean;                          { 21 }
    FUnposition: Boolean;                        { 22 }
    FUseTLF: Boolean;                            { 23 }
    FUseAnim: Boolean;                           { 24 }
    FAnimIgnoreBlend: Boolean;                   { 25 }
    FAnimNameOnly: AnsiString;                   { 28 }
    FAnimIndOnly: LongInt;                       { 2C }
    FAnimStartFrame: LongInt;                    { 30 }
    FAnimEndFrame: LongInt;                      { 34 }
    FAnimFadeTime: Single;                       { 38 }
  protected
    procedure SetManager(Value: TOSWSpriteFXManager);                        { 0x7F9B4C }
  public { t7: used by XParticleFX }
    procedure CopyParameters(Source: TPersistent);                           { 0x7F9C5C }
  protected
    function AnimationMatches: Boolean;                                      { 0x7F9D28 }
  public
    constructor Create(AOwner: TOSWCollection); override;                    { 0x7F9B74 }
    destructor Destroy; override;                                            { 0x7F9C24 }
    procedure Assign(Source: TPersistent); override;                         { 0x7F9CF0 }
    procedure WriteToFiler(Writer: TWriter); override;                       { 0x7F90E0 }
    procedure ReadFromFiler(Reader: TReader); override;                      { 0x7F9544 }
    class function FriendlyName: AnsiString; override;                       { 0x7F9F7C }
    class function FriendlyDescription: AnsiString; override;                { 0x7F9FA4 }
    class function UniqueItem: Boolean; override;                            { 0x7F9FCC }
    procedure Sub_004CC5F8(const ProgressTime: TProgressTimes); override;    { 0x7F9E24 DoProgress }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;        { 0x7F9FD0 }
    procedure Sub_004CC790(const AName: AnsiString; Value: Integer); override;        { 0x7FA4F8 }
    procedure Sub_004CC788(const AName: AnsiString; Value: Single); override;         { 0x7FA588 }
    procedure Sub_004CC794(const AName: AnsiString; const Value: AnsiString); override; { 0x7FABDC }
    procedure Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single); override;    { 0x7FACC4 }
    procedure Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single); override;       { 0x7FAE10 }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;                { 0x7FB160 }
    function Sub_004CC738(const AName: AnsiString): Integer; override;                { 0x7FB680 }
    function Sub_004CC72C(const AName: AnsiString): Single; override;                 { 0x7FB710 }
    function Sub_004CC73C(const AName: AnsiString): AnsiString; override;             { 0x7FBD24 }
    procedure Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single); override; { 0x7FBDE0 }
    procedure Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single); override;   { 0x7FBF5C }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;                 { 0x7FC26C LoadFromStruct }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;                 { 0x7FD258 SaveToStruct }
    procedure Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x7FDF14 Render }
    procedure Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x7FDF74 PostRender }
    procedure Sub_007F9B4C(Value: TOSWSpriteFXManager); inline;
    function Sub_007F9D28: Boolean; inline;
    property Sprite: TOSWSprite read FSprite;
  published
    property Manager: TOSWSpriteFXManager read FManager write SetManager;
  end;

const
  { 0x8FA61C }
  cSpriteFXSortingNames: array[TSpriteFXSorting] of AnsiString = ('ssBackward', 'ssForward');

function GetOrCreateSpriteFX(Effects: TOSWObjectEffects; const Name: AnsiString = ''): TOSWBSpriteFX; overload;
function GetOrCreateSpriteFX(Obj: TOSWBaseSceneObject; const Name: AnsiString = ''): TOSWBSpriteFX; overload;
function GetSpriteFX(Obj: TOSWBaseSceneObject; const Name: AnsiString = ''): TOSWBSpriteFX;

function Sub_007FE304(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBSpriteFX;
function Sub_007FE390(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBSpriteFX;
function Sub_007FE3A8(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBSpriteFX;

implementation

uses SysUtils, OSWOpenGL, OSWGeometry, XParticleFX, XGameObject, XProject, XSpacePartition, XLODProxyActor;

{ ---------------------------------------------------------------------------------------------------------- }
{ unit routines                                                                                             }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x7FE304 }
function GetOrCreateSpriteFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBSpriteFX;
var
  I: Integer;
begin
  if Name = '' then
  begin
    I := Effects.IndexOfClass(TOSWBSpriteFX);
    if I >= 0 then
      Result := TOSWBSpriteFX(Effects.Items[I])
    else
      Result := TOSWBSpriteFX.Create(Effects);
  end
  else
  begin
    I := Effects.IndexOfNameAndClass(Name, TOSWBSpriteFX);
    if I >= 0 then
      Result := Effects.Items[I] as TOSWBSpriteFX
    else
    begin
      Result := TOSWBSpriteFX.Create(Effects);
      Result.Name := Name;
    end;
  end;
end;

{ 0x7FE390 }
function GetOrCreateSpriteFX(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBSpriteFX;
begin
  Result := GetOrCreateSpriteFX(Obj.Effects, Name);
end;

{ 0x7FE3A8 }
function GetSpriteFX(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBSpriteFX;
var
  I: Integer;
begin
  if Name = '' then
  begin
    I := Obj.Effects.IndexOfClass(TOSWBSpriteFX);
    if I >= 0 then
      Result := TOSWBSpriteFX(Obj.Effects.Items[I])
    else
      Result := nil;
  end
  else
  begin
    I := Obj.Effects.IndexOfNameAndClass(Name, TOSWBSpriteFX);
    if I >= 0 then
      Result := Obj.Effects.Items[I] as TOSWBSpriteFX
    else
      Result := nil;
  end;
end;

function Sub_007FE304(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBSpriteFX;
begin
  Result := GetOrCreateSpriteFX(Effects, Name);
end;

function Sub_007FE390(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBSpriteFX;
begin
  Result := GetOrCreateSpriteFX(Obj, Name);
end;

function Sub_007FE3A8(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBSpriteFX;
begin
  Result := GetSpriteFX(Obj, Name);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWSpriteFXManager                                                                                       }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x7F8CC8: the end-of-time event of a client's sprite (Sender is the sprite, its TagObject the effect) }
procedure TOSWSpriteFXManager.DoSpriteEndTimeReached(Sender: TObject);
var
  S: TOSWSprite;
  FX: TOSWBSpriteFX;
begin
  S := TOSWSprite(Sender);
  if (S.TagObject = nil) or not (S.TagObject is TOSWBSpriteFX) then Exit;
  if Assigned(FOnEndTimeReached) then
    FOnEndTimeReached(Sender);
  FX := TOSWBSpriteFX(S.TagObject);
  if FX.FOnEndTimeHide then
    S.Visible := False;
  if TOSWBSpriteFX(S.TagObject).FOnEndTimeDisable then
    S.Enabled := False;
  if TOSWBSpriteFX(S.TagObject).FOnEndTimeFree then
    TOSWBSpriteFX(S.TagObject).Free
  else if TOSWBSpriteFX(S.TagObject).FOnEndTimeFreeOwner and (GProject <> nil) then
    GProject.GetSpacePartition.QueueFree(TOSWBSpriteFX(S.TagObject).Sub_004CC5C8);
end;

{ 0x7F8D7C }
procedure TOSWSpriteFXManager.SetRenderer(Value: TOSWSpriteFXRenderer);
begin
  if FRenderer <> Value then
  begin
    if Assigned(FRenderer) then
      FRenderer.UnRegisterManager(Self);
    FRenderer := Value;
    if Assigned(FRenderer) then
      FRenderer.RegisterManager(Self);
  end;
end;

{ 0x7F8DA8 }
procedure TOSWSpriteFXManager.RegisterClient(Client: TOSWBSpriteFX);
begin
  if Client = nil then Exit;
  if FClients.IndexOf(Client) >= 0 then Exit;
  FClients.Add(Client);
  Client.FManager := Self;
  Client.FSprite.Material.MaterialLibrary := FMaterialLibrary;
  Client.FSprite.Material.LibMaterialName := Client.FSprite.Material.LibMaterialName;
  Client.FSprite.OnEndTimeReached := DoSpriteEndTimeReached;
end;

{ 0x7F8E08 }
procedure TOSWSpriteFXManager.UnRegisterClient(Client: TOSWBSpriteFX);
begin
  if Client = nil then Exit;
  Client.FManager := nil;
  FClients.Remove(Client);
end;

{ 0x7F8E1C }
procedure TOSWSpriteFXManager.UnRegisterAll;
var
  I: Integer;
begin
  for I := 0 to FClients.Count - 1 do
    TOSWBSpriteFX(FClients[I]).FManager := nil;
  FClients.Clear;
end;

{ 0x7F8E50 }
procedure TOSWSpriteFXManager.SetCadencer(Value: TOSWCadencer);
begin
  if FCadencer <> Value then
  begin
    if Assigned(FCadencer) then
      FCadencer.Sub_0050ABEC(Self);                     { UnSubscribe }
    FCadencer := Value;
    if Assigned(FCadencer) then
      FCadencer.Sub_0050ABAC(Self);                     { Subscribe }
  end;
end;

{ 0x7F8E7C }
procedure TOSWSpriteFXManager.SetMaterialLibrary(Value: TOSWMaterialLibrary);
var
  I: Integer;
  C: TOSWBSpriteFX;
begin
  FMaterialLibrary := Value;
  for I := 0 to FClients.Count - 1 do
  begin
    C := TOSWBSpriteFX(FClients[I]);
    C.FSprite.Material.MaterialLibrary := FMaterialLibrary;
    C.FSprite.Material.LibMaterialName := C.FSprite.Material.LibMaterialName;
  end;
end;

procedure TOSWSpriteFXManager.dep_007F8E50(Value: TOSWCadencer); begin SetCadencer(Value); end;
procedure TOSWSpriteFXManager.dep_007F8D7C(Value: TOSWSpriteFXRenderer); begin SetRenderer(Value); end;
procedure TOSWSpriteFXManager.dep_007F8E7C(Value: TOSWMaterialLibrary); begin SetMaterialLibrary(Value); end;
procedure TOSWSpriteFXManager.Sub_007F8D7C(Value: TOSWSpriteFXRenderer); begin SetRenderer(Value); end;
procedure TOSWSpriteFXManager.Sub_007F8E50(Value: TOSWCadencer); begin SetCadencer(Value); end;
procedure TOSWSpriteFXManager.Sub_007F8E7C(Value: TOSWMaterialLibrary); begin SetMaterialLibrary(Value); end;

{ 0x7F8ECC }
procedure TOSWSpriteFXManager.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation = opRemove then
  begin
    if AComponent = FCadencer then
      SetCadencer(nil)
    else if AComponent = FRenderer then
      SetRenderer(nil);
  end;
  inherited Notification(AComponent, Operation);
end;

{ 0x7F8F08 }
constructor TOSWSpriteFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FClients := TList.Create;
  Sub_0089072C(Self);                                   { RegisterManager }
  FCadencer := nil;
  FRenderer := nil;
  FManagerName := '';
  FMaterialLibrary := nil;
  FOnEndTimeReached := nil;
  FSorting := ssBackward;
end;

{ 0x7F8F78 }
destructor TOSWSpriteFXManager.Destroy;
begin
  SetCadencer(nil);
  SetRenderer(nil);
  UnRegisterAll;
  Sub_00890768(Self);                                   { DeRegisterManager }
  FClients.Free;
  inherited Destroy;
end;

{ 0x7F8FC8 }
procedure TOSWSpriteFXManager.Assign(Source: TPersistent);
var
  S: TOSWSpriteFXManager;
begin
  if not (Source is TOSWSpriteFXManager) then Exit;
  S := TOSWSpriteFXManager(Source);
  SetCadencer(S.FCadencer);
  SetRenderer(S.FRenderer);
  FManagerName := S.FManagerName;
  SetMaterialLibrary(S.FMaterialLibrary);
  FOnEndTimeReached := S.FOnEndTimeReached;
  FSorting := S.FSorting;
end;

{ 0x7F9024 }
procedure TOSWSpriteFXManager.Sub_00890850(const ProgressTime: TProgressTimes);
begin
end;

{ 0x7F9028 }
function TOSWSpriteFXManager.LoadFromStruct(Struct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Struct <> nil then
  begin
    FSorting := TSpriteFXSorting(Byte(Sub_00895358(cSpriteFXSortingNames, Struct.Sub_00896BAC('Sorting', ''),
      Ord(FSorting))));
    Result := True;
  end;
end;

{ 0x7F90AC }
function TOSWSpriteFXManager.SaveToStruct(Struct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Struct <> nil then
  begin
    Struct.Sub_008971C4('Sorting', cSpriteFXSortingNames[FSorting]);
    Result := True;
  end;
end;

function TOSWSpriteFXManager.Sub_007F9028(Struct: TOSWParserStruct): Boolean; begin Result := LoadFromStruct(Struct); end;
function TOSWSpriteFXManager.Sub_007F90AC(Struct: TOSWParserStruct): Boolean; begin Result := SaveToStruct(Struct); end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWBSpriteFX                                                                                             }
{ ---------------------------------------------------------------------------------------------------------- }

{ The particle library item named LibManagerName becomes the manager when it is a sprite manager (0x7F9544,
  0x7FC26C). }
procedure AttachToLibManager(FX: TOSWBSpriteFX; const LibManagerName: AnsiString);
var
  Item: TXPFXItem;
begin
  if (LibManagerName <> '') and (FX.Sub_004CC5C8 <> nil) and (G008F4D4C <> nil) then
  begin
    Item := G008F4D4C.Sub_0076046C(LibManagerName);
    if (Item <> nil) and (Item.Manager <> nil) and (Item.Manager <> FX.FManager) and
      (Item.GetPFXType = pfxSprite) then
      FX.SetManager(TOSWSpriteFXManager(Item.Manager));
  end;
end;

{ 0x7F90E0 }
procedure TOSWBSpriteFX.WriteToFiler(Writer: TWriter);
var
  S: TOSWSprite;
  V: TAffineVector;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  if FManager <> nil then
    Writer.WriteString(FManager.FManagerName)
  else
    Writer.WriteString('');
  S := FSprite;
  Writer.WriteSingle(S.Width);
  Writer.WriteSingle(S.Height);
  Writer.WriteSingle(S.Rotation);
  Writer.WriteSingle(S.AlphaChannel);
  Writer.WriteBoolean(S.NoZWrite);
  Writer.WriteBoolean(S.NoZTest);
  Writer.WriteBoolean(S.MirrorU);
  Writer.WriteBoolean(S.MirrorV);
  S.StartColor.Sub_004E9AF0(Writer);
  S.LifeColor.Sub_004E9AF0(Writer);
  S.EndColor.Sub_004E9AF0(Writer);
  Writer.WriteBoolean(S.UseLifeColor);
  Writer.WriteString(S.Material.LibMaterialName);
  Writer.WriteSingle(S.StartTime);
  Writer.WriteSingle(S.StartPower);
  Writer.WriteSingle(S.LifeTime);
  Writer.WriteSingle(S.EndTime);
  Writer.WriteSingle(S.EndPower);
  Writer.WriteSingle(S.BirthTime);
  Writer.WriteSingle(S.CurrTime);
  Writer.WriteString(FOnEndTimeState);
  Writer.WriteBoolean(FOnEndTimeFree);
  Writer.WriteBoolean(FOnEndTimeHide);
  Writer.WriteBoolean(FOnEndTimeDisable);
  Writer.WriteBoolean(FOnEndTimeFreeOwner);
  Writer.WriteBoolean(FUnscale);
  Writer.WriteBoolean(FUnrotate);
  Writer.WriteBoolean(FUnposition);
  Writer.WriteBoolean(FUseTLF);
  Writer.WriteBoolean(FUseAnim);
  Writer.WriteBoolean(FAnimIgnoreBlend);
  Writer.WriteString(FAnimNameOnly);
  Writer.WriteInteger(FAnimIndOnly);
  Writer.WriteInteger(FAnimStartFrame);
  Writer.WriteInteger(FAnimEndFrame);
  Writer.WriteSingle(FAnimFadeTime);
  Writer.WriteBoolean(S.TimeLoop);
  Writer.WriteBoolean(S.TimeLoopBackward);
  Writer.WriteBoolean(S.TimeBounceBackward);
  S.Position.Sub_00890980(Writer);
  S.Scale.Sub_00890980(Writer);
  S.Direction.Sub_00890980(Writer);
  S.Up.Sub_00890980(Writer);
  Writer.WriteBoolean(S.Visible);
  Writer.WriteSingle(S.Turn);
  Writer.WriteBoolean(S.LerpScale);
  Writer.WriteBoolean(S.LerpRotation);
  Writer.WriteSingle(S.StartScale);
  Writer.WriteSingle(S.StartRotation);
  Writer.WriteSingle(S.EndScale);
  Writer.WriteSingle(S.EndRotation);
  Writer.WriteSingle(S.SleepTime);
  V := S.StartOffset;
  Writer.Write(V, 12);
  V := S.EndOffset;
  Writer.Write(V, 12);
  Writer.WriteBoolean(S.UseOffset);
  Writer.WriteBoolean(S.OffsetAfterRotation);
  V := S.TexScale;
  Writer.Write(V, 12);
  V := S.TexScroll;
  Writer.Write(V, 12);
  V := S.TexOffset;
  Writer.Write(V, 12);
  Writer.WriteSingle(S.TurnTime);
  Writer.WriteSingle(S.TurnDelta);
  Writer.WriteSingle(S.ScrollTime);
  Writer.WriteSingle(S.ScrollDelta);
  Writer.WriteSingle(S.AlphaStartFactor);
  Writer.WriteSingle(S.AlphaEndFactor);
  Writer.WriteSingle(S.AlphaTime);
  Writer.WriteSingle(S.AlphaDelta);
  Writer.WriteSingle(S.AlphaPower);
  Writer.WriteBoolean(S.AlphaReset);
  Writer.WriteBoolean(S.AlphaDisabled);
  Writer.WriteBoolean(S.AlphaInvisible);
  Writer.WriteBoolean(S.Enabled);
end;

{ 0x7F9544: the birth time keeps its distance to the current time, which is reset to the scene cadencer time }
procedure TOSWBSpriteFX.ReadFromFiler(Reader: TReader);
var
  S: TOSWSprite;
  Str: AnsiString;
  D: Double;
  V: TAffineVector;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  Str := Reader.ReadString;
  AttachToLibManager(Self, Str);
  S := FSprite;
  S.Width := Reader.ReadSingle;
  S.Height := Reader.ReadSingle;
  S.Rotation := Reader.ReadSingle;
  S.AlphaChannel := Reader.ReadSingle;
  S.NoZWrite := Reader.ReadBoolean;
  S.NoZTest := Reader.ReadBoolean;
  S.MirrorU := Reader.ReadBoolean;
  S.MirrorV := Reader.ReadBoolean;
  S.StartColor.Sub_004E9B14(Reader);
  S.LifeColor.Sub_004E9B14(Reader);
  S.EndColor.Sub_004E9B14(Reader);
  S.UseLifeColor := Reader.ReadBoolean;
  S.Material.LibMaterialName := Reader.ReadString;
  S.StartTime := Reader.ReadSingle;
  S.StartPower := Reader.ReadSingle;
  S.LifeTime := Reader.ReadSingle;
  S.EndTime := Reader.ReadSingle;
  S.EndPower := Reader.ReadSingle;
  S.BirthTime := Reader.ReadSingle;
  S.CurrTime := Reader.ReadSingle;
  if Sub_004CC5C8 <> nil then
  begin
    D := S.CurrTime - S.BirthTime;
    S.CurrTime := TOSWCadencer(Sub_004CC5C8.Scene.Cadencer).CurrentTime;
    S.BirthTime := S.CurrTime - D;
  end;
  FOnEndTimeState := Reader.ReadString;
  FOnEndTimeFree := Reader.ReadBoolean;
  FOnEndTimeHide := Reader.ReadBoolean;
  FOnEndTimeDisable := Reader.ReadBoolean;
  FOnEndTimeFreeOwner := Reader.ReadBoolean;
  FUnscale := Reader.ReadBoolean;
  FUnrotate := Reader.ReadBoolean;
  FUnposition := Reader.ReadBoolean;
  FUseTLF := Reader.ReadBoolean;
  FUseAnim := Reader.ReadBoolean;
  FAnimIgnoreBlend := Reader.ReadBoolean;
  FAnimNameOnly := Reader.ReadString;
  FAnimIndOnly := Reader.ReadInteger;
  FAnimStartFrame := Reader.ReadInteger;
  FAnimEndFrame := Reader.ReadInteger;
  FAnimFadeTime := Reader.ReadSingle;
  S.TimeLoop := Reader.ReadBoolean;
  S.TimeLoopBackward := Reader.ReadBoolean;
  S.TimeBounceBackward := Reader.ReadBoolean;
  S.Position.Sub_008909D0(Reader);
  S.Scale.Sub_008909D0(Reader);
  S.Direction.Sub_008909D0(Reader);
  S.Up.Sub_008909D0(Reader);
  S.Visible := Reader.ReadBoolean;
  S.Turn := Reader.ReadSingle;
  S.LerpScale := Reader.ReadBoolean;
  S.LerpRotation := Reader.ReadBoolean;
  S.StartScale := Reader.ReadSingle;
  S.StartRotation := Reader.ReadSingle;
  S.EndScale := Reader.ReadSingle;
  S.EndRotation := Reader.ReadSingle;
  S.SleepTime := Reader.ReadSingle;
  Reader.Read(V, SizeOf(V));
  S.StartOffset := V;
  Reader.Read(V, SizeOf(V));
  S.EndOffset := V;
  S.UseOffset := Reader.ReadBoolean;
  S.OffsetAfterRotation := Reader.ReadBoolean;
  Reader.Read(V, SizeOf(V));
  S.TexScale := V;
  Reader.Read(V, SizeOf(V));
  S.TexScroll := V;
  Reader.Read(V, SizeOf(V));
  S.TexOffset := V;
  S.TurnTime := Reader.ReadSingle;
  S.TurnDelta := Reader.ReadSingle;
  S.ScrollTime := Reader.ReadSingle;
  S.ScrollDelta := Reader.ReadSingle;
  S.AlphaStartFactor := Reader.ReadSingle;
  S.AlphaEndFactor := Reader.ReadSingle;
  S.AlphaTime := Reader.ReadSingle;
  S.AlphaDelta := Reader.ReadSingle;
  S.AlphaPower := Reader.ReadSingle;
  S.AlphaReset := Reader.ReadBoolean;
  S.AlphaDisabled := Reader.ReadBoolean;
  S.AlphaInvisible := Reader.ReadBoolean;
  S.Enabled := Reader.ReadBoolean;
end;

{ 0x7F9B4C }
procedure TOSWBSpriteFX.SetManager(Value: TOSWSpriteFXManager);
begin
  if FManager = Value then Exit;
  if FManager <> nil then
    FManager.UnRegisterClient(Self);
  if Value = nil then Exit;
  Value.RegisterClient(Self);
end;

procedure TOSWBSpriteFX.Sub_007F9B4C(Value: TOSWSpriteFXManager); begin SetManager(Value); end;

{ 0x7F9B74 }
constructor TOSWBSpriteFX.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FManager := nil;
  FSprite := TOSWSprite.Create(nil);
  FSprite.TagObject := Self;
  FOnEndTimeFree := False;
  FOnEndTimeHide := False;
  FOnEndTimeDisable := False;
  FOnEndTimeFreeOwner := False;
  FOnEndTimeState := '';
  FUnscale := False;
  FUnrotate := False;
  FUnposition := False;
  FUseTLF := False;
  FUseAnim := False;
  FAnimIgnoreBlend := True;
  FAnimNameOnly := '';
  FAnimIndOnly := -1;
  FAnimStartFrame := -1;
  FAnimEndFrame := -1;
  FAnimFadeTime := 0.5;
end;

{ 0x7F9C24 }
destructor TOSWBSpriteFX.Destroy;
begin
  SetManager(nil);
  FSprite.Free;
  inherited Destroy;
end;

{ 0x7F9C5C }
procedure TOSWBSpriteFX.CopyParameters(Source: TPersistent);
var
  S: TOSWBSpriteFX;
begin
  if not (Source is TOSWBSpriteFX) then Exit;
  S := TOSWBSpriteFX(Source);
  FSprite.Sub_00875A64(S.FSprite);
  FOnEndTimeFree := S.FOnEndTimeFree;
  FOnEndTimeHide := S.FOnEndTimeHide;
  FOnEndTimeDisable := S.FOnEndTimeDisable;
  FOnEndTimeFreeOwner := S.FOnEndTimeFreeOwner;
  FOnEndTimeState := S.FOnEndTimeState;
  FUnscale := S.FUnscale;
  FUnrotate := S.FUnrotate;
  FUnposition := S.FUnposition;
  FUseTLF := S.FUseTLF;
  FUseAnim := S.FUseAnim;
  FAnimIgnoreBlend := S.FAnimIgnoreBlend;
  FAnimNameOnly := S.FAnimNameOnly;
  FAnimIndOnly := S.FAnimIndOnly;
  FAnimStartFrame := S.FAnimStartFrame;
  FAnimEndFrame := S.FAnimEndFrame;
  FAnimFadeTime := S.FAnimFadeTime;
end;

{ 0x7F9CF0 }
procedure TOSWBSpriteFX.Assign(Source: TPersistent);
begin
  if Source is TOSWBSpriteFX then
  begin
    SetManager(TOSWBSpriteFX(Source).FManager);
    CopyParameters(Source);
  end;
  inherited Assign(Source);
end;

{ 0x7F9D28: the owner game object plays the selected animation (and frame range) }
function TOSWBSpriteFX.AnimationMatches: Boolean;
var
  X: TXGameObject;
begin
  if Sub_004CC5C8 is TXGameObject then
  begin
    X := TXGameObject(Sub_004CC5C8);
    Result := (X.Sub_007C770C > X.Sub_007C76EC) and (not FAnimIgnoreBlend or (X.Actor.FField0959 = -1)) and
      ((FAnimNameOnly = '') or SameText(X.Actor.Sub_0056A5A0, FAnimNameOnly)) and
      ((FAnimIndOnly = -1) or (FAnimIndOnly = X.Actor.Member0060)) and
      ((FAnimStartFrame = -1) or (X.Actor.FCurrentFrame >= FAnimStartFrame)) and
      ((FAnimEndFrame = -1) or (X.Actor.FCurrentFrame <= FAnimEndFrame));
  end
  else
    Result := False;
end;

function TOSWBSpriteFX.Sub_007F9D28: Boolean; begin Result := AnimationMatches; end;

{ 0x7F9E24 }
procedure TOSWBSpriteFX.Sub_004CC5F8(const ProgressTime: TProgressTimes);
var
  S: TOSWSprite;
begin
  inherited Sub_004CC5F8(ProgressTime);
  if FUseAnim then
  begin
    if AnimationMatches then
    begin
      if not FSprite.Visible then
      begin
        FSprite.Visible := True;
        if Sub_004CC5C8 <> nil then
        begin
          FSprite.CurrTime := TOSWCadencer(Sub_004CC5C8.Scene.Cadencer).CurrentTime;
          FSprite.BirthTime := TOSWCadencer(Sub_004CC5C8.Scene.Cadencer).CurrentTime;
        end;
        if FAnimFadeTime > 0 then
        begin
          S := FSprite;
          S.AlphaStartFactor := 0;
          S.AlphaEndFactor := 1;
          S.AlphaTime := FAnimFadeTime;
          S.AlphaDelta := 0;
          S.AlphaReset := True;
          S.AlphaInvisible := False;
        end;
      end;
    end
    else if FSprite.Visible then
    begin
      if FAnimFadeTime > 0 then
      begin
        S := FSprite;
        if (S.AlphaTime = 0) or not S.AlphaInvisible or (S.AlphaEndFactor <> 0) then
        begin
          S.AlphaStartFactor := 1;
          S.AlphaEndFactor := 0;
          S.AlphaTime := FAnimFadeTime;
          S.AlphaDelta := 0;
          S.AlphaReset := True;
          S.AlphaInvisible := True;
        end;
      end
      else
        FSprite.Visible := False;
    end;
  end;
  FSprite.Sub_00890850(ProgressTime);
end;

{ 0x7F9F7C }
class function TOSWBSpriteFX.FriendlyName: AnsiString;
begin
  Result := 'SpriteFX';
end;

{ 0x7F9FA4 }
class function TOSWBSpriteFX.FriendlyDescription: AnsiString;
begin
  Result := 'Sprite FX';
end;

{ 0x7F9FCC }
class function TOSWBSpriteFX.UniqueItem: Boolean;
begin
  Result := False;
end;

{ 0x7F9FD0 }
procedure TOSWBSpriteFX.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  if SameText(AName, 'NoZWrite') then FSprite.NoZWrite := Value
  else if SameText(AName, 'NoZTest') then FSprite.NoZTest := Value
  else if SameText(AName, 'MirrorU') then FSprite.MirrorU := Value
  else if SameText(AName, 'MirrorV') then FSprite.MirrorV := Value
  else if SameText(AName, 'UseLifeColor') then FSprite.UseLifeColor := Value
  else if SameText(AName, 'OnEndTimeFree') then FOnEndTimeFree := Value
  else if SameText(AName, 'OnEndTimeHide') then FOnEndTimeHide := Value
  else if SameText(AName, 'OnEndTimeDisable') then FOnEndTimeDisable := Value
  else if SameText(AName, 'OnEndTimeFreeOwner') then FOnEndTimeFreeOwner := Value
  else if SameText(AName, 'TimeLoop') then FSprite.TimeLoop := Value
  else if SameText(AName, 'TimeLoopBackward') then FSprite.TimeLoopBackward := Value
  else if SameText(AName, 'TimeBounceBackward') then FSprite.TimeBounceBackward := Value
  else if SameText(AName, 'Visible') then FSprite.Visible := Value
  else if SameText(AName, 'LerpScale') then FSprite.LerpScale := Value
  else if SameText(AName, 'LerpRotation') then FSprite.LerpRotation := Value
  else if SameText(AName, 'LerpPosition') then FSprite.UseOffset := Value
  else if SameText(AName, 'LerpAround') then FSprite.OffsetAfterRotation := Value
  else if SameText(AName, 'AlphaReset') then FSprite.AlphaReset := Value
  else if SameText(AName, 'AlphaDisabled') then FSprite.AlphaDisabled := Value
  else if SameText(AName, 'AlphaInvisible') then FSprite.AlphaInvisible := Value
  else if SameText(AName, 'Enabled') then FSprite.Enabled := Value
  else if SameText(AName, 'Unscale') then FUnscale := Value
  else if SameText(AName, 'Unrotate') then FUnrotate := Value
  else if SameText(AName, 'Unposition') then FUnposition := Value
  else if SameText(AName, 'UseTLF') then FUseTLF := Value
  else if SameText(AName, 'UseAnim') then FUseAnim := Value
  else if SameText(AName, 'AnimIgnoreBlend') then FAnimIgnoreBlend := Value;
end;

{ 0x7FA4F8 }
procedure TOSWBSpriteFX.Sub_004CC790(const AName: AnsiString; Value: Integer);
begin
  if SameText(AName, 'AnimIndOnly') then FAnimIndOnly := Value
  else if SameText(AName, 'AnimStartFrame') then FAnimStartFrame := Value
  else if SameText(AName, 'AnimEndFrame') then FAnimEndFrame := Value;
end;

{ 0x7FA588 }
procedure TOSWBSpriteFX.Sub_004CC788(const AName: AnsiString; Value: Single);
begin
  if SameText(AName, 'SquareSize') then FSprite.Sub_00876CB0(Value)
  else if SameText(AName, 'Width') then FSprite.Width := Value
  else if SameText(AName, 'Height') then FSprite.Height := Value
  else if SameText(AName, 'Rotation') then FSprite.Rotation := Value
  else if SameText(AName, 'AlphaChannel') then FSprite.AlphaChannel := Value
  else if SameText(AName, 'StartTime') then FSprite.StartTime := Value
  else if SameText(AName, 'StartPower') then FSprite.StartPower := Value
  else if SameText(AName, 'LifeTime') then FSprite.LifeTime := Value
  else if SameText(AName, 'EndTime') then FSprite.EndTime := Value
  else if SameText(AName, 'EndPower') then FSprite.EndPower := Value
  else if SameText(AName, 'BirthTime') then FSprite.BirthTime := Value
  else if SameText(AName, 'CurrTime') then FSprite.CurrTime := Value
  else if SameText(AName, 'Turn') then FSprite.Turn := Value
  else if SameText(AName, 'StartScale') then FSprite.StartScale := Value
  else if SameText(AName, 'StartRotation') then FSprite.StartRotation := Value
  else if SameText(AName, 'EndScale') then FSprite.EndScale := Value
  else if SameText(AName, 'EndRotation') then FSprite.EndRotation := Value
  else if SameText(AName, 'SleepTime') then FSprite.SleepTime := Value
  else if SameText(AName, 'TurnTime') then FSprite.TurnTime := Value
  else if SameText(AName, 'TurnDelta') then FSprite.TurnDelta := Value
  else if SameText(AName, 'ScrollTime') then FSprite.ScrollTime := Value
  else if SameText(AName, 'ScrollDelta') then FSprite.ScrollDelta := Value
  else if SameText(AName, 'AlphaStartFactor') then FSprite.AlphaStartFactor := Value
  else if SameText(AName, 'AlphaEndFactor') then FSprite.AlphaEndFactor := Value
  else if SameText(AName, 'AlphaTime') then FSprite.AlphaTime := Value
  else if SameText(AName, 'AlphaDelta') then FSprite.AlphaDelta := Value
  else if SameText(AName, 'AlphaPower') then FSprite.AlphaPower := Value
  else if SameText(AName, 'CurrTimeScale') then
  begin
    FSprite.StartScale := Value;
    FSprite.EndScale := Value;
  end
  else if SameText(AName, 'CurrTimeRotation') then
  begin
    FSprite.StartRotation := Value;
    FSprite.EndRotation := Value;
  end
  else if SameText(AName, 'AnimFadeTime') then FAnimFadeTime := Value;
end;

{ 0x7FABDC }
procedure TOSWBSpriteFX.Sub_004CC794(const AName: AnsiString; const Value: AnsiString);
begin
  if SameText(AName, 'LibMaterialName') then FSprite.Material.LibMaterialName := Value
  else if SameText(AName, 'OnEndTimeState') then FOnEndTimeState := Value
  else if SameText(AName, 'AnimNameOnly') then FAnimNameOnly := Value;
end;

{ 0x7FACC4 }
procedure TOSWBSpriteFX.Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(AName, 'StartColor') then FSprite.StartColor.Sub_004E9BF0(X, Y, Z, W)
  else if SameText(AName, 'LifeColor') then FSprite.LifeColor.Sub_004E9BF0(X, Y, Z, W)
  else if SameText(AName, 'EndColor') then FSprite.EndColor.Sub_004E9BF0(X, Y, Z, W)
  else if SameText(AName, 'CurrTimeColor') then
  begin
    FSprite.StartColor.Sub_004E9BF0(X, Y, Z, W);
    FSprite.LifeColor.Sub_004E9BF0(X, Y, Z, W);
    FSprite.EndColor.Sub_004E9BF0(X, Y, Z, W);
  end;
end;

{ 0x7FAE10 }
procedure TOSWBSpriteFX.Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single);
begin
  if SameText(AName, 'Position') then FSprite.Position.Sub_00890CA4(X, Y, Z)
  else if SameText(AName, 'Scale') then FSprite.Scale.Sub_00890C10(X, Y, Z)
  else if SameText(AName, 'Direction') then FSprite.Direction.Sub_00890C10(X, Y, Z)
  else if SameText(AName, 'Up') then FSprite.Up.Sub_00890C10(X, Y, Z)
  else if SameText(AName, 'StartPosition') then FSprite.StartOffset := Sub_004A2144(X, Y, Z)
  else if SameText(AName, 'EndPosition') then FSprite.EndOffset := Sub_004A2144(X, Y, Z)
  else if SameText(AName, 'TexScale') then FSprite.TexScale := Sub_004A2144(X, Y, Z)
  else if SameText(AName, 'TexScroll') then FSprite.TexScroll := Sub_004A2144(X, Y, Z)
  else if SameText(AName, 'TexOffset') then FSprite.TexOffset := Sub_004A2144(X, Y, Z)
  else if SameText(AName, 'CurrTimePosition') then
  begin
    FSprite.StartOffset := Sub_004A2144(X, Y, Z);
    FSprite.Position.Sub_00890CA4(X, Y, Z);
    FSprite.EndOffset := Sub_004A2144(X, Y, Z);
  end;
end;

{ 0x7FB160 }
function TOSWBSpriteFX.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  if SameText(AName, 'NoZWrite') then Result := FSprite.NoZWrite
  else if SameText(AName, 'NoZTest') then Result := FSprite.NoZTest
  else if SameText(AName, 'MirrorU') then Result := FSprite.MirrorU
  else if SameText(AName, 'MirrorV') then Result := FSprite.MirrorV
  else if SameText(AName, 'UseLifeColor') then Result := FSprite.UseLifeColor
  else if SameText(AName, 'OnEndTimeFree') then Result := FOnEndTimeFree
  else if SameText(AName, 'OnEndTimeHide') then Result := FOnEndTimeHide
  else if SameText(AName, 'OnEndTimeDisable') then Result := FOnEndTimeDisable
  else if SameText(AName, 'OnEndTimeFreeOwner') then Result := FOnEndTimeFreeOwner
  else if SameText(AName, 'TimeLoop') then Result := FSprite.TimeLoop
  else if SameText(AName, 'TimeLoopBackward') then Result := FSprite.TimeLoopBackward
  else if SameText(AName, 'TimeBounceBackward') then Result := FSprite.TimeBounceBackward
  else if SameText(AName, 'Visible') then Result := FSprite.Visible
  else if SameText(AName, 'LerpScale') then Result := FSprite.LerpScale
  else if SameText(AName, 'LerpRotation') then Result := FSprite.LerpRotation
  else if SameText(AName, 'LerpPosition') then Result := FSprite.UseOffset
  else if SameText(AName, 'LerpAround') then Result := FSprite.OffsetAfterRotation
  else if SameText(AName, 'AlphaReset') then Result := FSprite.AlphaReset
  else if SameText(AName, 'AlphaDisabled') then Result := FSprite.AlphaDisabled
  else if SameText(AName, 'AlphaInvisible') then Result := FSprite.AlphaInvisible
  else if SameText(AName, 'Enabled') then Result := FSprite.Enabled
  else if SameText(AName, 'Unscale') then Result := FUnscale
  else if SameText(AName, 'Unrotate') then Result := FUnrotate
  else if SameText(AName, 'Unposition') then Result := FUnposition
  else if SameText(AName, 'UseTLF') then Result := FUseTLF
  else if SameText(AName, 'UseAnim') then Result := FUseAnim
  else if SameText(AName, 'AnimIgnoreBlend') then Result := FAnimIgnoreBlend
  else Result := False;
end;

{ 0x7FB680 }
function TOSWBSpriteFX.Sub_004CC738(const AName: AnsiString): Integer;
begin
  if SameText(AName, 'AnimIndOnly') then Result := FAnimIndOnly
  else if SameText(AName, 'AnimStartFrame') then Result := FAnimStartFrame
  else if SameText(AName, 'AnimEndFrame') then Result := FAnimEndFrame
  else Result := 0;
end;

{ 0x7FB710 }
function TOSWBSpriteFX.Sub_004CC72C(const AName: AnsiString): Single;
begin
  if SameText(AName, 'Width') then Result := FSprite.Width
  else if SameText(AName, 'Height') then Result := FSprite.Height
  else if SameText(AName, 'Rotation') then Result := FSprite.Rotation
  else if SameText(AName, 'AlphaChannel') then Result := FSprite.AlphaChannel
  else if SameText(AName, 'StartTime') then Result := FSprite.StartTime
  else if SameText(AName, 'StartPower') then Result := FSprite.StartPower
  else if SameText(AName, 'LifeTime') then Result := FSprite.LifeTime
  else if SameText(AName, 'EndTime') then Result := FSprite.EndTime
  else if SameText(AName, 'EndPower') then Result := FSprite.EndPower
  else if SameText(AName, 'BirthTime') then Result := FSprite.BirthTime
  else if SameText(AName, 'CurrTime') then Result := FSprite.CurrTime
  else if SameText(AName, 'Turn') then Result := FSprite.Turn
  else if SameText(AName, 'StartScale') then Result := FSprite.StartScale
  else if SameText(AName, 'StartRotation') then Result := FSprite.StartRotation
  else if SameText(AName, 'EndScale') then Result := FSprite.EndScale
  else if SameText(AName, 'EndRotation') then Result := FSprite.EndRotation
  else if SameText(AName, 'SleepTime') then Result := FSprite.SleepTime
  else if SameText(AName, 'TurnTime') then Result := FSprite.TurnTime
  else if SameText(AName, 'TurnDelta') then Result := FSprite.TurnDelta
  else if SameText(AName, 'ScrollTime') then Result := FSprite.ScrollTime
  else if SameText(AName, 'ScrollDelta') then Result := FSprite.ScrollDelta
  else if SameText(AName, 'AlphaStartFactor') then Result := FSprite.AlphaStartFactor
  else if SameText(AName, 'AlphaEndFactor') then Result := FSprite.AlphaEndFactor
  else if SameText(AName, 'AlphaTime') then Result := FSprite.AlphaTime
  else if SameText(AName, 'AlphaDelta') then Result := FSprite.AlphaDelta
  else if SameText(AName, 'AlphaPower') then Result := FSprite.AlphaPower
  else if SameText(AName, 'CurrTimeScale') then Result := FSprite.Sub_00876E48
  else if SameText(AName, 'CurrTimeRotation') then Result := FSprite.Sub_00876FB4
  else if SameText(AName, 'AnimFadeTime') then Result := FAnimFadeTime
  else Result := 0;
end;

{ 0x7FBD24 }
function TOSWBSpriteFX.Sub_004CC73C(const AName: AnsiString): AnsiString;
begin
  if SameText(AName, 'LibMaterialName') then Result := FSprite.Material.LibMaterialName
  else if SameText(AName, 'OnEndTimeState') then Result := FOnEndTimeState
  else if SameText(AName, 'AnimNameOnly') then Result := FAnimNameOnly
  else Result := '';
end;

{ 0x7FBDE0 }
procedure TOSWBSpriteFX.Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single);
var
  C: TVector;
begin
  if SameText(AName, 'StartColor') then
    C := FSprite.StartColor.FColor
  else if SameText(AName, 'LifeColor') then
    C := FSprite.LifeColor.FColor
  else if SameText(AName, 'EndColor') then
    C := FSprite.EndColor.FColor
  else if SameText(AName, 'CurrTimeColor') then
    C := FSprite.Sub_00876CCC
  else
  begin
    X := 0; Y := 0; Z := 0; W := 0;
    Exit;
  end;
  X := C[0]; Y := C[1]; Z := C[2]; W := C[3];
end;

{ 0x7FBF5C }
procedure TOSWBSpriteFX.Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single);
var
  V: TAffineVector;
begin
  if SameText(AName, 'Position') then V := FSprite.Position.Sub_00890D28
  else if SameText(AName, 'Scale') then V := FSprite.Scale.Sub_00890D28
  else if SameText(AName, 'Direction') then V := FSprite.Direction.Sub_00890D28
  else if SameText(AName, 'Up') then V := FSprite.Up.Sub_00890D28
  else if SameText(AName, 'StartPosition') then V := FSprite.StartOffset
  else if SameText(AName, 'EndPosition') then V := FSprite.EndOffset
  else if SameText(AName, 'TexScale') then V := FSprite.TexScale
  else if SameText(AName, 'TexScroll') then V := FSprite.TexScroll
  else if SameText(AName, 'TexOffset') then V := FSprite.TexOffset
  else if SameText(AName, 'CurrTimePosition') then V := FSprite.Sub_00877100
  else
  begin
    X := 0; Y := 0; Z := 0;
    Exit;
  end;
  X := V[0]; Y := V[1]; Z := V[2];
end;

{ 0x7FC26C }
function TOSWBSpriteFX.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
var
  S: TOSWSprite;
begin
  if Node = nil then
  begin
    Result := False;
    Exit;
  end;
  Name := Node.Sub_00896BAC('LibSourceName', Name);
  AttachToLibManager(Self, Node.Sub_00896BAC('LibManagerName', ''));
  S := FSprite;
  S.Width := Node.Sub_00896B1C('Width', S.Width);
  S.Height := Node.Sub_00896B1C('Height', S.Height);
  S.Rotation := Node.Sub_00896B1C('Rotation', S.Rotation);
  S.AlphaChannel := Node.Sub_00896B1C('AlphaChannel', S.AlphaChannel);
  S.NoZWrite := Node.Sub_008967B4('NoZWrite', S.NoZWrite);
  S.NoZTest := Node.Sub_008967B4('NoZTest', S.NoZTest);
  S.MirrorU := Node.Sub_008967B4('MirrorU', S.MirrorU);
  S.MirrorV := Node.Sub_008967B4('MirrorV', S.MirrorV);
  S.StartColor.FColor := Node.Sub_00896CD4('StartColor', S.StartColor.FColor, 4);
  S.LifeColor.FColor := Node.Sub_00896CD4('LifeColor', S.LifeColor.FColor, 4);
  S.EndColor.FColor := Node.Sub_00896CD4('EndColor', S.EndColor.FColor, 4);
  S.UseLifeColor := Node.Sub_008967B4('UseLifeColor', S.UseLifeColor);
  S.Material.LibMaterialName := Node.Sub_00896BAC('LibMaterialName', S.Material.LibMaterialName);
  S.StartTime := Node.Sub_00896B1C('StartTime', S.StartTime);
  S.StartPower := Node.Sub_00896B1C('StartPower', S.StartPower);
  S.LifeTime := Node.Sub_00896B1C('LifeTime', S.LifeTime);
  S.EndTime := Node.Sub_00896B1C('EndTime', S.EndTime);
  S.EndPower := Node.Sub_00896B1C('EndPower', S.EndPower);
  S.BirthTime := Node.Sub_00896B1C('BirthTime', S.BirthTime);
  S.CurrTime := Node.Sub_00896B1C('CurrTime', S.CurrTime);
  FOnEndTimeState := Node.Sub_00896BAC('OnEndTimeState', FOnEndTimeState);
  FOnEndTimeFree := Node.Sub_008967B4('OnEndTimeFree', FOnEndTimeFree);
  FOnEndTimeHide := Node.Sub_008967B4('OnEndTimeHide', FOnEndTimeHide);
  FOnEndTimeDisable := Node.Sub_008967B4('OnEndTimeDisable', FOnEndTimeDisable);
  FOnEndTimeFreeOwner := Node.Sub_008967B4('OnEndTimeFreeOwner', FOnEndTimeFreeOwner);
  FUnscale := Node.Sub_008967B4('Unscale', FUnscale);
  FUnrotate := Node.Sub_008967B4('Unrotate', FUnrotate);
  FUnposition := Node.Sub_008967B4('Unposition', FUnposition);
  FUseTLF := Node.Sub_008967B4('UseTLF', FUseTLF);
  FUseAnim := Node.Sub_008967B4('UseAnim', FUseAnim);
  FAnimIgnoreBlend := Node.Sub_008967B4('AnimIgnoreBlend', FAnimIgnoreBlend);
  FAnimNameOnly := Node.Sub_00896BAC('AnimNameOnly', FAnimNameOnly);
  FAnimIndOnly := Node.Sub_00896A8C('AnimIndOnly', FAnimIndOnly);
  FAnimStartFrame := Node.Sub_00896A8C('AnimStartFrame', FAnimStartFrame);
  FAnimEndFrame := Node.Sub_00896A8C('AnimEndFrame', FAnimEndFrame);
  FAnimFadeTime := Node.Sub_00896B1C('AnimFadeTime', FAnimFadeTime);
  S.TimeLoop := Node.Sub_008967B4('TimeLoop', S.TimeLoop);
  S.TimeLoopBackward := Node.Sub_008967B4('TimeLoopBackward', S.TimeLoopBackward);
  S.TimeBounceBackward := Node.Sub_008967B4('TimeBounceBackward', S.TimeBounceBackward);
  S.Position.Sub_00890D00(Node.Sub_008974F4('Position', S.Position.Sub_00890D28, 3));
  S.Scale.Sub_00890D00(Node.Sub_008974F4('Scale', S.Scale.Sub_00890D28, 3));
  S.Direction.Sub_00890D00(Node.Sub_008974F4('Direction', S.Direction.Sub_00890D28, 3));
  S.Up.Sub_00890D00(Node.Sub_008974F4('Up', S.Up.Sub_00890D28, 3));
  S.Visible := Node.Sub_008967B4('Visible', S.Visible);
  S.Turn := Node.Sub_00896B1C('Turn', S.Turn);
  S.LerpScale := Node.Sub_008967B4('LerpScale', S.LerpScale);
  S.LerpRotation := Node.Sub_008967B4('LerpRotation', S.LerpRotation);
  S.StartScale := Node.Sub_00896B1C('StartScale', S.StartScale);
  S.StartRotation := Node.Sub_00896B1C('StartRotation', S.StartRotation);
  S.EndScale := Node.Sub_00896B1C('EndScale', S.EndScale);
  S.EndRotation := Node.Sub_00896B1C('EndRotation', S.EndRotation);
  S.SleepTime := Node.Sub_00896B1C('SleepTime', S.SleepTime);
  S.StartOffset := Node.Sub_008974F4('StartPosition', S.StartOffset, 3);
  S.EndOffset := Node.Sub_008974F4('EndPosition', S.EndOffset, 3);
  S.UseOffset := Node.Sub_008967B4('LerpPosition', S.UseOffset);
  S.OffsetAfterRotation := Node.Sub_008967B4('LerpAround', S.OffsetAfterRotation);
  S.TexScale := Node.Sub_008974F4('TexScale', S.TexScale, 3);
  S.TexScroll := Node.Sub_008974F4('TexScroll', S.TexScroll, 3);
  S.TexOffset := Node.Sub_008974F4('TexOffset', S.TexOffset, 3);
  S.TurnTime := Node.Sub_00896B1C('TurnTime', S.TurnTime);
  S.TurnDelta := Node.Sub_00896B1C('TurnDelta', S.TurnDelta);
  S.ScrollTime := Node.Sub_00896B1C('ScrollTime', S.ScrollTime);
  S.ScrollDelta := Node.Sub_00896B1C('ScrollDelta', S.ScrollDelta);
  S.AlphaStartFactor := Node.Sub_00896B1C('AlphaStartFactor', S.AlphaStartFactor);
  S.AlphaEndFactor := Node.Sub_00896B1C('AlphaEndFactor', S.AlphaEndFactor);
  S.AlphaTime := Node.Sub_00896B1C('AlphaTime', S.AlphaTime);
  S.AlphaDelta := Node.Sub_00896B1C('AlphaDelta', S.AlphaDelta);
  S.AlphaPower := Node.Sub_00896B1C('AlphaPower', S.AlphaPower);
  S.AlphaReset := Node.Sub_008967B4('AlphaReset', S.AlphaReset);
  S.AlphaDisabled := Node.Sub_008967B4('AlphaDisabled', S.AlphaDisabled);
  S.AlphaInvisible := Node.Sub_008967B4('AlphaInvisible', S.AlphaInvisible);
  S.Enabled := Node.Sub_008967B4('Enabled', S.Enabled);
  Result := True;
end;

{ 0x7FD258 }
function TOSWBSpriteFX.Sub_004CC670(Node: TOSWParserStruct): Boolean;
var
  S: TOSWSprite;
begin
  if Node = nil then
  begin
    Result := False;
    Exit;
  end;
  S := FSprite;
  Node.Sub_008971C4('ClassName', ClassName);
  Node.Sub_008971C4('Name', Name);
  Node.Sub_008971C4('LibSourceName', Name);
  if FManager <> nil then
    Node.Sub_008971C4('LibManagerName', FManager.FManagerName);
  Node.Sub_0089713C('Width', S.Width);
  Node.Sub_0089713C('Height', S.Height);
  Node.Sub_0089713C('Rotation', S.Rotation);
  Node.Sub_0089713C('AlphaChannel', S.AlphaChannel);
  Node.Sub_00896E90('NoZWrite', S.NoZWrite);
  Node.Sub_00896E90('NoZTest', S.NoZTest);
  Node.Sub_00896E90('MirrorU', S.MirrorU);
  Node.Sub_00896E90('MirrorV', S.MirrorV);
  Node.Sub_008972DC('StartColor', S.StartColor.FColor, 4);
  Node.Sub_008972DC('LifeColor', S.LifeColor.FColor, 4);
  Node.Sub_008972DC('EndColor', S.EndColor.FColor, 4);
  Node.Sub_00896E90('UseLifeColor', S.UseLifeColor);
  Node.Sub_008971C4('LibMaterialName', S.Material.LibMaterialName);
  Node.Sub_0089713C('StartTime', S.StartTime);
  Node.Sub_0089713C('StartPower', S.StartPower);
  Node.Sub_0089713C('LifeTime', S.LifeTime);
  Node.Sub_0089713C('EndTime', S.EndTime);
  Node.Sub_0089713C('EndPower', S.EndPower);
  Node.Sub_0089713C('BirthTime', S.BirthTime);
  Node.Sub_0089713C('CurrTime', S.CurrTime);
  Node.Sub_008971C4('OnEndTimeState', FOnEndTimeState);
  Node.Sub_00896E90('OnEndTimeFree', FOnEndTimeFree);
  Node.Sub_00896E90('OnEndTimeHide', FOnEndTimeHide);
  Node.Sub_00896E90('OnEndTimeDisable', FOnEndTimeDisable);
  Node.Sub_00896E90('OnEndTimeFreeOwner', FOnEndTimeFreeOwner);
  Node.Sub_00896E90('Unscale', FUnscale);
  Node.Sub_00896E90('Unrotate', FUnrotate);
  Node.Sub_00896E90('Unposition', FUnposition);
  Node.Sub_00896E90('UseTLF', FUseTLF);
  Node.Sub_00896E90('UseAnim', FUseAnim);
  Node.Sub_00896E90('AnimIgnoreBlend', FAnimIgnoreBlend);
  Node.Sub_008971C4('AnimNameOnly', FAnimNameOnly);
  Node.Sub_008970B0('AnimIndOnly', FAnimIndOnly);
  Node.Sub_008970B0('AnimStartFrame', FAnimStartFrame);
  Node.Sub_008970B0('AnimEndFrame', FAnimEndFrame);
  Node.Sub_0089713C('AnimFadeTime', FAnimFadeTime);
  Node.Sub_00896E90('TimeLoop', S.TimeLoop);
  Node.Sub_00896E90('TimeLoopBackward', S.TimeLoopBackward);
  Node.Sub_00896E90('TimeBounceBackward', S.TimeBounceBackward);
  Node.Sub_00897600('Position', S.Position.Sub_00890D28, 3);
  Node.Sub_00897600('Scale', S.Scale.Sub_00890D28, 3);
  Node.Sub_00897600('Direction', S.Direction.Sub_00890D28, 3);
  Node.Sub_00897600('Up', S.Up.Sub_00890D28, 3);
  Node.Sub_00896E90('Visible', S.Visible);
  Node.Sub_0089713C('Turn', S.Turn);
  Node.Sub_00896E90('LerpScale', S.LerpScale);
  Node.Sub_00896E90('LerpRotation', S.LerpRotation);
  Node.Sub_0089713C('StartScale', S.StartScale);
  Node.Sub_0089713C('StartRotation', S.StartRotation);
  Node.Sub_0089713C('EndScale', S.EndScale);
  Node.Sub_0089713C('EndRotation', S.EndRotation);
  Node.Sub_0089713C('SleepTime', S.SleepTime);
  Node.Sub_00897600('StartPosition', S.StartOffset, 3);
  Node.Sub_00897600('EndPosition', S.EndOffset, 3);
  Node.Sub_00896E90('LerpPosition', S.UseOffset);
  Node.Sub_00896E90('LerpAround', S.OffsetAfterRotation);
  Node.Sub_00897600('TexScale', S.TexScale, 3);
  Node.Sub_00897600('TexScroll', S.TexScroll, 3);
  Node.Sub_00897600('TexOffset', S.TexOffset, 3);
  Node.Sub_0089713C('TurnTime', S.TurnTime);
  Node.Sub_0089713C('TurnDelta', S.TurnDelta);
  Node.Sub_0089713C('ScrollTime', S.ScrollTime);
  Node.Sub_0089713C('ScrollDelta', S.ScrollDelta);
  Node.Sub_0089713C('AlphaStartFactor', S.AlphaStartFactor);
  Node.Sub_0089713C('AlphaEndFactor', S.AlphaEndFactor);
  Node.Sub_0089713C('AlphaTime', S.AlphaTime);
  Node.Sub_0089713C('AlphaDelta', S.AlphaDelta);
  Node.Sub_0089713C('AlphaPower', S.AlphaPower);
  Node.Sub_00896E90('AlphaReset', S.AlphaReset);
  Node.Sub_00896E90('AlphaDisabled', S.AlphaDisabled);
  Node.Sub_00896E90('AlphaInvisible', S.AlphaInvisible);
  Node.Sub_00896E90('Enabled', S.Enabled);
  Result := True;
end;

{ 0x7FDF14 }
procedure TOSWBSpriteFX.Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if FSprite.Visible and Sub_004CC5D8 then
  begin
    FSprite.AlphaBlend := Sub_004A6E64(Sub_004CCB68, 0, 1);
    FSprite.Sub_004CBF58(rci, True, False);
    FSprite.AlphaBlend := 1;
  end;
end;

{ 0x7FDF74: renders here only when the manager has no renderer }
procedure TOSWBSpriteFX.Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if (FManager <> nil) and (FManager.FRenderer = nil) then
    Sub_004CCB4C(SceneBuffer, rci);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWSpriteFXRenderer                                                                                      }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x7FDF98 }
procedure TOSWSpriteFXRenderer.RegisterManager(Manager: TOSWSpriteFXManager);
begin
  if FManagerList.IndexOf(Manager) = -1 then
    FManagerList.Add(Manager);
end;

{ 0x7FDFC0 }
procedure TOSWSpriteFXRenderer.UnRegisterManager(Manager: TOSWSpriteFXManager);
begin
  FManagerList.Remove(Manager);
end;

{ 0x7FDFCC }
procedure TOSWSpriteFXRenderer.UnRegisterAll;
begin
  while FManagerList.Count > 0 do
    TOSWSpriteFXManager(FManagerList[FManagerList.Count - 1]).SetRenderer(nil);
end;

{ 0x7FDFF8 }
constructor TOSWSpriteFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling]; { or $09 }
  FManagerList := TPersistentObjectList.Create;
end;

{ 0x7FE050 }
destructor TOSWSpriteFXRenderer.Destroy;
begin
  UnRegisterAll;
  FManagerList.Free;
  inherited Destroy;
end;

{ one client of 0x7FE088 }
procedure RenderSpriteClient(FX: TOSWBSpriteFX; var rci: TRenderContextInfo);
var
  M: TMatrix;
begin
  glLoadMatrixf(PGLfloat(rci.modelViewMatrix));
  if FX.FUnscale or FX.FUnrotate or FX.FUnposition then
  begin
    if FX.FUnrotate or FX.FUnposition then
      M := FX.Sub_004CC5C8.Sub_004CA08C(FX.FUnscale, FX.FUnrotate, FX.FUnposition)
    else
      FX.Sub_004CC5C8.Sub_004CA1E0(M);
    glMultMatrixf(@M);
  end
  else
    glMultMatrixf(PGLfloat(FX.Sub_004CC5C8.Sub_004CA154));
  if FX.FUseTLF then
    if FX.Sub_004CC5C8 is TXGameObject then
      if TXGameObject(FX.Sub_004CC5C8).Sub_007D00F0(M) then
        glMultMatrixf(@M);
  glMultMatrixf(PGLfloat(FX.FSprite.Sub_004CC288));
  FX.Sub_004CCB4C(TOSWScene(rci.scene).CurrentBuffer, rci);
end;

{ 0x7FE088: ssBackward draws the clients last to first, ssForward first to last }
procedure TOSWSpriteFXRenderer.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  I, J: Integer;
  Manager: TOSWSpriteFXManager;
begin
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  for I := FManagerList.Count - 1 downto 0 do
  begin
    Manager := TOSWSpriteFXManager(FManagerList.List^[I]);
    case Ord(Manager.FSorting) of
      0:
        for J := Manager.FClients.Count - 1 downto 0 do
          RenderSpriteClient(TOSWBSpriteFX(Manager.FClients[J]), rci);
      1:
        for J := 0 to Manager.FClients.Count - 1 do
          RenderSpriteClient(TOSWBSpriteFX(Manager.FClients[J]), rci);
    end;
  end;
  glPopMatrix;
end;

initialization
  { 0x7FE46C }
  RegisterOSWCollectionItemClass(TOSWBSpriteFX);

finalization
  { 0x7FE41C }
  UnregisterOSWCollectionItemClass(TOSWBSpriteFX);

end.
