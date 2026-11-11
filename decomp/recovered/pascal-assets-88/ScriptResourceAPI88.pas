unit ScriptResourceAPI88;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses Classes,SysUtils,C3MaterialNative,MaterialDefinitions88,ScriptResourceNames88;
type
 TXPFXType=(pfxNone,pfxPerlin,pfxFire,pfxTracer,pfxThor,pfxFountain,pfxTrail,pfxAtmosphere,pfxSprite,pfxAnimatedSprite);
 TParticleVector3=record X,Y,Z:Single;end;
 TParticleVector4=record X,Y,Z,W:Single;end;
 TVectorParameterView=class(TObject)
  Reserved004:array[0..23]of Byte;Value:TParticleVector4;
 end;
 TFireManagerView=class(TObject)
  Reserved004:array[0..51]of Byte;FireDirection,InitialDirection:TVectorParameterView;
  Reserved040:array[0..39]of Byte;InnerColor,OuterColor:TMaterialColor;
  procedure Isotropic(Source:Pointer;MinSpeed,MaxSpeed,LifeBoost:Single;Count:Integer);
  procedure Ring(Source:Pointer;MinSpeed,MaxSpeed,LifeBoost:Single;const RingX,RingY:TParticleVector3;Count:Integer);
 end;
 TPerlinManagerView=class(TObject)
  Reserved004:array[0..47]of Byte;BlendingMode:Byte;Reserved035:array[0..202]of Byte;
  SpritesPerTexture,ColorMode:Byte;Reserved102:array[0..1]of Byte;
  procedure NativeSlot00;virtual;abstract;
  procedure NativeSlot04;virtual;abstract;
  procedure NativeSlot08;virtual;abstract;
  procedure NativeSlot0C;virtual;abstract;
  procedure NativeSlot10;virtual;abstract;
  procedure NativeSlot14;virtual;abstract;
  procedure NativeSlot18;virtual;abstract;
  procedure NativeSlot1C;virtual;abstract;
  procedure NativeSlot20;virtual;abstract;
  procedure NativeSlot24;virtual;abstract;
  procedure NativeSlot28;virtual;abstract;
  procedure NativeSlot2C;virtual;abstract;
  procedure NativeSlot30;virtual;abstract;
  procedure NativeSlot34;virtual;abstract;
  procedure NativeSlot38;virtual;abstract;
  procedure NativeSlot3C;virtual;abstract;
  procedure NativeSlot40;virtual;abstract;
  procedure NativeSlot44;virtual;abstract;
  procedure NativeSlot48;virtual;abstract;
  procedure NativeSlot4C;virtual;abstract;
  procedure NativeSlot50;virtual;abstract;
  procedure NativeSlot54;virtual;abstract;
  procedure SetSpritesPerTexture(Value:Byte);virtual;abstract;
  procedure SetColorMode(Value:Byte);
 end;
 TManagerEntryView=class(TCollectionItem)
 public
  Name:AnsiString;Manager:TFireManagerView;
  function Kind:TXPFXType;
  procedure SetKind(Value:TXPFXType);
  procedure SetName(const Value:AnsiString);
 end;
 TPFXLibraryView=class(TObject)
  function Find(Name:AnsiString):TManagerEntryView;
  function Add:TManagerEntryView;
 end;
 TResourceProfileView=class(TObject)
  Reserved004:array[0..131]of Byte;Particles:TPFXLibraryView;
 end;
 TResourceClientView=class(TObject)
  Reserved004:array[0..75]of Byte;Profile:TResourceProfileView;
 end;
 TResourceContextView=class(TObject)
  Reserved004:array[0..71]of Byte;Client:TResourceClientView;
 end;
 TSourceEmitterView=class(TObject)
  procedure Burst(Time:Double;Count:Integer);
  procedure Isotropic(Time:Double;MinSpeed,MaxSpeed:Single;Count:Integer);
  procedure Ring(Time:Double;MinSpeed,MaxSpeed:Single;Count:Integer);
  procedure RingXY(Time:Double;MinSpeed,MaxSpeed:Single;const RingX,RingY:TParticleVector3;Count:Integer);
 end;
 TFireSourceOwnerView=class(TObject)
  Source:Pointer;
 end;
 TFireEffectView=class(TObject)
  Owner:TFireSourceOwnerView;Reserved008:array[0..7]of Byte;Manager:TFireManagerView;
 end;
function ResourceContext:TResourceContextView;
function SourceEmitter(Handle:Integer):TSourceEmitterView;
function FireEffect(Handle:Integer):TFireEffectView;
function ParticleVector3(X,Y,Z:Single):TParticleVector3;
procedure EffectSourcePFXBurst(Effect:Integer;Time:Single;Count:Integer);stdcall;
procedure EffectSourcePFXIsotropicExplosion(Effect:Integer;Time,MinSpeed,MaxSpeed:Single;Count:Integer);stdcall;
procedure EffectSourcePFXRingExplosion(Effect:Integer;Time,MinSpeed,MaxSpeed:Single;Count:Integer);stdcall;
procedure EffectSourcePFXRingExplosionXY(Effect:Integer;Time,MinSpeed,MaxSpeed,Xx,Xy,Xz,Yx,Yy,Yz:Single;Count:Integer);stdcall;
procedure EffectFireFXIsotropicExplosion(Effect:Integer;MinSpeed,MaxSpeed,LifeBoost:Single;Count:Integer);stdcall;
procedure EffectFireFXRingExplosion(Effect:Integer;MinSpeed,MaxSpeed,LifeBoost,Xx,Xy,Xz,Yx,Yy,Yz:Single;Count:Integer);stdcall;
function GetOrCreatePFXManager(const Name:AnsiString):Integer;stdcall;
function GetPFXManagerType(const Name:AnsiString):AnsiString;stdcall;
procedure SetPFXManagerType(const Name,Value:AnsiString);stdcall;
function GetPFXPerlinBlendingMode(const Name:AnsiString):AnsiString;stdcall;
procedure SetPFXPerlinBlendingMode(const Name,Value:AnsiString);stdcall;
function GetPFXPerlinColorMode(const Name:AnsiString):AnsiString;stdcall;
procedure SetPFXPerlinColorMode(const Name,Value:AnsiString);stdcall;
function GetPFXPerlinSpritesPerTexture(const Name:AnsiString):AnsiString;stdcall;
procedure SetPFXPerlinSpritesPerTexture(const Name,Value:AnsiString);stdcall;
implementation
function ResourceContext:TResourceContextView;begin raise Exception.Create('Retained native resource context');end;
function SourceEmitter(Handle:Integer):TSourceEmitterView;begin raise Exception.Create('Retained native source-effect handle check');end;
function FireEffect(Handle:Integer):TFireEffectView;begin raise Exception.Create('Retained native fire-effect handle check');end;
function ParticleVector3(X,Y,Z:Single):TParticleVector3;begin raise Exception.Create('Retained native three-component record result');end;
function TPFXLibraryView.Find(Name:AnsiString):TManagerEntryView;begin raise Exception.Create('Retained native particle manager lookup');end;
function TManagerEntryView.Kind:TXPFXType;begin raise Exception.Create('Retained native particle manager kind');end;
procedure TFireManagerView.Isotropic(Source:Pointer;MinSpeed,MaxSpeed,LifeBoost:Single;Count:Integer);begin raise Exception.Create('Retained native fire particle emission');end;
procedure TFireManagerView.Ring(Source:Pointer;MinSpeed,MaxSpeed,LifeBoost:Single;const RingX,RingY:TParticleVector3;Count:Integer);begin raise Exception.Create('Retained native fire ring emission');end;
procedure TSourceEmitterView.Burst(Time:Double;Count:Integer);begin raise Exception.Create('Retained native source particle burst');end;
procedure TSourceEmitterView.Isotropic(Time:Double;MinSpeed,MaxSpeed:Single;Count:Integer);begin raise Exception.Create('Retained native source particle explosion');end;
procedure TSourceEmitterView.Ring(Time:Double;MinSpeed,MaxSpeed:Single;Count:Integer);begin raise Exception.Create('Retained native source particle ring');end;
procedure TSourceEmitterView.RingXY(Time:Double;MinSpeed,MaxSpeed:Single;const RingX,RingY:TParticleVector3;Count:Integer);begin raise Exception.Create('Retained native source oriented particle ring');end;
procedure EffectSourcePFXBurst(Effect:Integer;Time:Single;Count:Integer);
var Emitter:TSourceEmitterView;
begin Emitter:=SourceEmitter(Effect);if Emitter<>nil then Emitter.Burst(Time,Count);end;
procedure EffectSourcePFXIsotropicExplosion(Effect:Integer;Time,MinSpeed,MaxSpeed:Single;Count:Integer);
var Emitter:TSourceEmitterView;
begin Emitter:=SourceEmitter(Effect);if Emitter<>nil then Emitter.Isotropic(Time,MinSpeed,MaxSpeed,Count);end;
procedure EffectSourcePFXRingExplosion(Effect:Integer;Time,MinSpeed,MaxSpeed:Single;Count:Integer);
var Emitter:TSourceEmitterView;
begin Emitter:=SourceEmitter(Effect);if Emitter<>nil then Emitter.Ring(Time,MinSpeed,MaxSpeed,Count);end;
procedure EffectSourcePFXRingExplosionXY(Effect:Integer;Time,MinSpeed,MaxSpeed,Xx,Xy,Xz,Yx,Yy,Yz:Single;Count:Integer);
var Emitter:TSourceEmitterView;
begin
 Emitter:=SourceEmitter(Effect);if Emitter<>nil then
  Emitter.RingXY(Time,MinSpeed,MaxSpeed,ParticleVector3(Xx,Xy,Xz),ParticleVector3(Yx,Yy,Yz),Count);
end;
procedure EffectFireFXIsotropicExplosion(Effect:Integer;MinSpeed,MaxSpeed,LifeBoost:Single;Count:Integer);
var EffectView:TFireEffectView;
begin
 EffectView:=FireEffect(Effect);
 if(EffectView<>nil)and(EffectView.Manager<>nil)and(EffectView.Owner<>nil)and(EffectView.Owner.Source<>nil)then
  EffectView.Manager.Isotropic(EffectView.Owner.Source,MinSpeed,MaxSpeed,LifeBoost,Count);
end;
procedure EffectFireFXRingExplosion(Effect:Integer;MinSpeed,MaxSpeed,LifeBoost,Xx,Xy,Xz,Yx,Yy,Yz:Single;Count:Integer);
var EffectView:TFireEffectView;
begin
 EffectView:=FireEffect(Effect);
 if(EffectView<>nil)and(EffectView.Manager<>nil)and(EffectView.Owner<>nil)and(EffectView.Owner.Source<>nil)then
  EffectView.Manager.Ring(EffectView.Owner.Source,MinSpeed,MaxSpeed,LifeBoost,ParticleVector3(Xx,Xy,Xz),ParticleVector3(Yx,Yy,Yz),Count);
end;
procedure TPerlinManagerView.SetColorMode(Value:Byte);begin raise Exception.Create('Retained native Perlin color setter');end;
procedure TManagerEntryView.SetKind(Value:TXPFXType);begin raise Exception.Create('Retained native manager replacement');end;
procedure TManagerEntryView.SetName(const Value:AnsiString);begin raise Exception.Create('Retained native manager name setter');end;
function TPFXLibraryView.Add:TManagerEntryView;begin raise Exception.Create('Retained native manager creation');end;
function GetOrCreatePFXManager(const Name:AnsiString):Integer;
var Entry:TManagerEntryView;
begin
 Entry:=ResourceContext.Client.Profile.Particles.Find(Name);
 if Entry=nil then begin Entry:=ResourceContext.Client.Profile.Particles.Add;Entry.SetName(Name);end;
 Result:=Entry.Index;
end;
function GetPFXManagerType(const Name:AnsiString):AnsiString;
var Entry:TManagerEntryView;
begin Entry:=ResourceContext.Client.Profile.Particles.Find(Name);
 if Entry<>nil then Result:=ManagerTypeNames[Ord(Entry.Kind)]else Result:='';end;
procedure SetPFXManagerType(const Name,Value:AnsiString);
var Entry:TManagerEntryView;
begin Entry:=ResourceContext.Client.Profile.Particles.Find(Name);
 if Entry<>nil then Entry.SetKind(TXPFXType(FindEnum(ManagerTypeNames,Value,0)));end;
function GetPFXPerlinBlendingMode(const Name:AnsiString):AnsiString;
var Entry:TManagerEntryView;
begin Entry:=ResourceContext.Client.Profile.Particles.Find(Name);
 if(Entry<>nil)and(Entry.Kind=pfxPerlin)then Result:=ParticleBlendNames[TPerlinManagerView(Entry.Manager).BlendingMode]else Result:='';end;
procedure SetPFXPerlinBlendingMode(const Name,Value:AnsiString);
var Entry:TManagerEntryView;
begin Entry:=ResourceContext.Client.Profile.Particles.Find(Name);
 if(Entry<>nil)and(Entry.Kind=pfxPerlin)then TPerlinManagerView(Entry.Manager).BlendingMode:=FindEnum(ParticleBlendNames,Value,TPerlinManagerView(Entry.Manager).BlendingMode);end;
function GetPFXPerlinColorMode(const Name:AnsiString):AnsiString;
var Entry:TManagerEntryView;
begin Entry:=ResourceContext.Client.Profile.Particles.Find(Name);
 if(Entry<>nil)and(Entry.Kind=pfxPerlin)then Result:=ParticleColorNames[TPerlinManagerView(Entry.Manager).ColorMode]else Result:='';end;
procedure SetPFXPerlinColorMode(const Name,Value:AnsiString);
var Entry:TManagerEntryView;
begin Entry:=ResourceContext.Client.Profile.Particles.Find(Name);
 if(Entry<>nil)and(Entry.Kind=pfxPerlin)then TPerlinManagerView(Entry.Manager).SetColorMode(FindEnum(ParticleColorNames,Value,TPerlinManagerView(Entry.Manager).ColorMode));end;
function GetPFXPerlinSpritesPerTexture(const Name:AnsiString):AnsiString;
var Entry:TManagerEntryView;
begin Entry:=ResourceContext.Client.Profile.Particles.Find(Name);
 if(Entry<>nil)and(Entry.Kind=pfxPerlin)then Result:=ParticleSpriteNames[TPerlinManagerView(Entry.Manager).SpritesPerTexture]else Result:='';end;
procedure SetPFXPerlinSpritesPerTexture(const Name,Value:AnsiString);
var Entry:TManagerEntryView;
begin Entry:=ResourceContext.Client.Profile.Particles.Find(Name);
 if(Entry<>nil)and(Entry.Kind=pfxPerlin)then TPerlinManagerView(Entry.Manager).SetSpritesPerTexture(FindEnum(ParticleSpriteNames,Value,TPerlinManagerView(Entry.Manager).SpritesPerTexture));end;

end.
