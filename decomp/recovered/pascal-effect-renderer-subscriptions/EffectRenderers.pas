unit EffectRenderers;

interface

uses Classes, PersistentClasses;

type
  { Borrowed prefixes. Renderers own their manager lists. }
  POSWAnimatedSpriteFXRendererView = ^TOSWAnimatedSpriteFXRendererView;
  TOSWAnimatedSpriteFXRendererView = packed record
    InstancePrefix: array[0..159] of Byte;
    Managers: TPersistentObjectList;
  end;
  POSWAnimatedSpriteFXManagerView = ^TOSWAnimatedSpriteFXManagerView;
  TOSWAnimatedSpriteFXManagerView = packed record
    InstancePrefix: array[0..55] of Byte;
    Renderer: POSWAnimatedSpriteFXRendererView;
  end;

  POSWSpriteFXRendererView = ^TOSWSpriteFXRendererView;
  TOSWSpriteFXRendererView = packed record
    InstancePrefix: array[0..159] of Byte;
    Managers: TPersistentObjectList;
  end;
  POSWSpriteFXManagerView = ^TOSWSpriteFXManagerView;
  TOSWSpriteFXManagerView = packed record
    InstancePrefix: array[0..55] of Byte;
    Renderer: POSWSpriteFXRendererView;
  end;

  POSWAtmosphereFXRendererView = ^TOSWAtmosphereFXRendererView;
  TOSWAtmosphereFXRendererView = packed record
    InstancePrefix: array[0..159] of Byte;
    Managers: TPersistentObjectList;
  end;
  POSWAtmosphereFXManagerView = ^TOSWAtmosphereFXManagerView;
  TOSWAtmosphereFXManagerView = packed record
    InstancePrefix: array[0..55] of Byte;
    Renderer: POSWAtmosphereFXRendererView;
  end;

  POSWTrailFXRendererView = ^TOSWTrailFXRendererView;
  TOSWTrailFXRendererView = packed record
    InstancePrefix: array[0..159] of Byte;
    Managers: TPersistentObjectList;
  end;
  POSWTrailFXManagerView = ^TOSWTrailFXManagerView;
  TOSWTrailFXManagerView = packed record
    InstancePrefix: array[0..55] of Byte;
    Renderer: POSWTrailFXRendererView;
  end;

  POSWFountainFXRendererView = ^TOSWFountainFXRendererView;
  TOSWFountainFXRendererView = packed record
    InstancePrefix: array[0..159] of Byte;
    Managers: TPersistentObjectList;
  end;
  POSWFountainFXManagerView = ^TOSWFountainFXManagerView;
  TOSWFountainFXManagerView = packed record
    InstancePrefix: array[0..55] of Byte;
    Renderer: POSWFountainFXRendererView;
  end;

  POSWThorFXRendererView = ^TOSWThorFXRendererView;
  TOSWThorFXRendererView = packed record
    InstancePrefix: array[0..159] of Byte;
    Managers: TPersistentObjectList;
  end;
  POSWThorFXManagerView = ^TOSWThorFXManagerView;
  TOSWThorFXManagerView = packed record
    InstancePrefix: array[0..67] of Byte;
    Renderer: POSWThorFXRendererView;
  end;

  POSWFireFXRendererView = ^TOSWFireFXRendererView;
  TOSWFireFXRendererView = packed record
    InstancePrefix: array[0..159] of Byte;
    Managers: TPersistentObjectList;
  end;
  POSWFireFXManagerView = ^TOSWFireFXManagerView;
  TOSWFireFXManagerView = packed record
    InstancePrefix: array[0..123] of Byte;
    Renderer: POSWFireFXRendererView;
  end;

  POSWParticleFXRendererView = ^TOSWParticleFXRendererView;
  TOSWParticleFXRendererView = packed record
    InstancePrefix: array[0..159] of Byte;
    Managers: TList;
  end;
  POSWParticleFXManagerView = ^TOSWParticleFXManagerView;
  TOSWParticleFXManagerView = packed record
    InstancePrefix: array[0..55] of Byte;
    Renderer: POSWParticleFXRendererView;
  end;

procedure RegisterOSWAnimatedSpriteFXManager(Self: POSWAnimatedSpriteFXRendererView; Manager: TObject);
procedure UnregisterOSWAnimatedSpriteFXManager(Self: POSWAnimatedSpriteFXRendererView; Manager: TObject);
procedure SetOSWAnimatedSpriteFXManagerRenderer(Self: POSWAnimatedSpriteFXManagerView; const Value: POSWAnimatedSpriteFXRendererView);
procedure RegisterOSWSpriteFXManager(Self: POSWSpriteFXRendererView; Manager: TObject);
procedure UnregisterOSWSpriteFXManager(Self: POSWSpriteFXRendererView; Manager: TObject);
procedure SetOSWSpriteFXManagerRenderer(Self: POSWSpriteFXManagerView; const Value: POSWSpriteFXRendererView);
procedure RegisterOSWAtmosphereFXManager(Self: POSWAtmosphereFXRendererView; Manager: TObject);
procedure UnregisterOSWAtmosphereFXManager(Self: POSWAtmosphereFXRendererView; Manager: TObject);
procedure SetOSWAtmosphereFXManagerRenderer(Self: POSWAtmosphereFXManagerView; const Value: POSWAtmosphereFXRendererView);
procedure RegisterOSWTrailFXManager(Self: POSWTrailFXRendererView; Manager: TObject);
procedure UnregisterOSWTrailFXManager(Self: POSWTrailFXRendererView; Manager: TObject);
procedure SetOSWTrailFXManagerRenderer(Self: POSWTrailFXManagerView; const Value: POSWTrailFXRendererView);
procedure RegisterOSWFountainFXManager(Self: POSWFountainFXRendererView; Manager: TObject);
procedure UnregisterOSWFountainFXManager(Self: POSWFountainFXRendererView; Manager: TObject);
procedure SetOSWFountainFXManagerRenderer(Self: POSWFountainFXManagerView; const Value: POSWFountainFXRendererView);
procedure RegisterOSWThorFXManager(Self: POSWThorFXRendererView; Manager: TObject);
procedure UnregisterOSWThorFXManager(Self: POSWThorFXRendererView; Manager: TObject);
procedure SetOSWThorFXManagerRenderer(Self: POSWThorFXManagerView; const Value: POSWThorFXRendererView);
procedure RegisterOSWFireFXManager(Self: POSWFireFXRendererView; Manager: TObject);
procedure UnregisterOSWFireFXManager(Self: POSWFireFXRendererView; Manager: TObject);
procedure SetOSWFireFXManagerRenderer(Self: POSWFireFXManagerView; const Value: POSWFireFXRendererView);
procedure RegisterOSWParticleFXManager(Self: POSWParticleFXRendererView; Manager: TObject);
procedure UnregisterOSWParticleFXManager(Self: POSWParticleFXRendererView; Manager: TObject);
procedure SetOSWParticleFXManagerRenderer(Self: POSWParticleFXManagerView; const Value: POSWParticleFXRendererView);

implementation

procedure RegisterOSWAnimatedSpriteFXManager(Self: POSWAnimatedSpriteFXRendererView; Manager: TObject);
begin
  if Self^.Managers.IndexOf(Manager) = -1 then
    Self^.Managers.Add(Manager);
end;

procedure UnregisterOSWAnimatedSpriteFXManager(Self: POSWAnimatedSpriteFXRendererView; Manager: TObject);
begin
  Self^.Managers.Remove(Manager);
end;

procedure SetOSWAnimatedSpriteFXManagerRenderer(Self: POSWAnimatedSpriteFXManagerView; const Value: POSWAnimatedSpriteFXRendererView);
begin
  if Self^.Renderer <> Value then
  begin
    if Assigned(Self^.Renderer) then
      UnregisterOSWAnimatedSpriteFXManager(Self^.Renderer, TObject(Self));
    Self^.Renderer := Value;
    if Assigned(Self^.Renderer) then
      RegisterOSWAnimatedSpriteFXManager(Self^.Renderer, TObject(Self));
  end;
end;

procedure RegisterOSWSpriteFXManager(Self: POSWSpriteFXRendererView; Manager: TObject);
begin
  if Self^.Managers.IndexOf(Manager) = -1 then
    Self^.Managers.Add(Manager);
end;

procedure UnregisterOSWSpriteFXManager(Self: POSWSpriteFXRendererView; Manager: TObject);
begin
  Self^.Managers.Remove(Manager);
end;

procedure SetOSWSpriteFXManagerRenderer(Self: POSWSpriteFXManagerView; const Value: POSWSpriteFXRendererView);
begin
  if Self^.Renderer <> Value then
  begin
    if Assigned(Self^.Renderer) then
      UnregisterOSWSpriteFXManager(Self^.Renderer, TObject(Self));
    Self^.Renderer := Value;
    if Assigned(Self^.Renderer) then
      RegisterOSWSpriteFXManager(Self^.Renderer, TObject(Self));
  end;
end;

procedure RegisterOSWAtmosphereFXManager(Self: POSWAtmosphereFXRendererView; Manager: TObject);
begin
  if Self^.Managers.IndexOf(Manager) = -1 then
    Self^.Managers.Add(Manager);
end;

procedure UnregisterOSWAtmosphereFXManager(Self: POSWAtmosphereFXRendererView; Manager: TObject);
begin
  Self^.Managers.Remove(Manager);
end;

procedure SetOSWAtmosphereFXManagerRenderer(Self: POSWAtmosphereFXManagerView; const Value: POSWAtmosphereFXRendererView);
begin
  if Self^.Renderer <> Value then
  begin
    if Assigned(Self^.Renderer) then
      UnregisterOSWAtmosphereFXManager(Self^.Renderer, TObject(Self));
    Self^.Renderer := Value;
    if Assigned(Self^.Renderer) then
      RegisterOSWAtmosphereFXManager(Self^.Renderer, TObject(Self));
  end;
end;

procedure RegisterOSWTrailFXManager(Self: POSWTrailFXRendererView; Manager: TObject);
begin
  if Self^.Managers.IndexOf(Manager) = -1 then
    Self^.Managers.Add(Manager);
end;

procedure UnregisterOSWTrailFXManager(Self: POSWTrailFXRendererView; Manager: TObject);
begin
  Self^.Managers.Remove(Manager);
end;

procedure SetOSWTrailFXManagerRenderer(Self: POSWTrailFXManagerView; const Value: POSWTrailFXRendererView);
begin
  if Self^.Renderer <> Value then
  begin
    if Assigned(Self^.Renderer) then
      UnregisterOSWTrailFXManager(Self^.Renderer, TObject(Self));
    Self^.Renderer := Value;
    if Assigned(Self^.Renderer) then
      RegisterOSWTrailFXManager(Self^.Renderer, TObject(Self));
  end;
end;

procedure RegisterOSWFountainFXManager(Self: POSWFountainFXRendererView; Manager: TObject);
begin
  if Self^.Managers.IndexOf(Manager) = -1 then
    Self^.Managers.Add(Manager);
end;

procedure UnregisterOSWFountainFXManager(Self: POSWFountainFXRendererView; Manager: TObject);
begin
  Self^.Managers.Remove(Manager);
end;

procedure SetOSWFountainFXManagerRenderer(Self: POSWFountainFXManagerView; const Value: POSWFountainFXRendererView);
begin
  if Self^.Renderer <> Value then
  begin
    if Assigned(Self^.Renderer) then
      UnregisterOSWFountainFXManager(Self^.Renderer, TObject(Self));
    Self^.Renderer := Value;
    if Assigned(Self^.Renderer) then
      RegisterOSWFountainFXManager(Self^.Renderer, TObject(Self));
  end;
end;

procedure RegisterOSWThorFXManager(Self: POSWThorFXRendererView; Manager: TObject);
begin
  if Self^.Managers.IndexOf(Manager) = -1 then
    Self^.Managers.Add(Manager);
end;

procedure UnregisterOSWThorFXManager(Self: POSWThorFXRendererView; Manager: TObject);
begin
  Self^.Managers.Remove(Manager);
end;

procedure SetOSWThorFXManagerRenderer(Self: POSWThorFXManagerView; const Value: POSWThorFXRendererView);
begin
  if Self^.Renderer <> Value then
  begin
    if Assigned(Self^.Renderer) then
      UnregisterOSWThorFXManager(Self^.Renderer, TObject(Self));
    Self^.Renderer := Value;
    if Assigned(Self^.Renderer) then
      RegisterOSWThorFXManager(Self^.Renderer, TObject(Self));
  end;
end;

procedure RegisterOSWFireFXManager(Self: POSWFireFXRendererView; Manager: TObject);
begin
  if Self^.Managers.IndexOf(Manager) = -1 then
    Self^.Managers.Add(Manager);
end;

procedure UnregisterOSWFireFXManager(Self: POSWFireFXRendererView; Manager: TObject);
begin
  Self^.Managers.Remove(Manager);
end;

procedure SetOSWFireFXManagerRenderer(Self: POSWFireFXManagerView; const Value: POSWFireFXRendererView);
begin
  if Self^.Renderer <> Value then
  begin
    if Assigned(Self^.Renderer) then
      UnregisterOSWFireFXManager(Self^.Renderer, TObject(Self));
    Self^.Renderer := Value;
    if Assigned(Self^.Renderer) then
      RegisterOSWFireFXManager(Self^.Renderer, TObject(Self));
  end;
end;

procedure RegisterOSWParticleFXManager(Self: POSWParticleFXRendererView; Manager: TObject);
begin
  Self^.Managers.Add(Manager);
end;

procedure UnregisterOSWParticleFXManager(Self: POSWParticleFXRendererView; Manager: TObject);
begin
  Self^.Managers.Remove(Manager);
end;

procedure SetOSWParticleFXManagerRenderer(Self: POSWParticleFXManagerView; const Value: POSWParticleFXRendererView);
begin
  if Self^.Renderer <> Value then
  begin
    if Assigned(Self^.Renderer) then
      UnregisterOSWParticleFXManager(Self^.Renderer, TObject(Self));
    Self^.Renderer := Value;
    if Assigned(Self^.Renderer) then
      RegisterOSWParticleFXManager(Self^.Renderer, TObject(Self));
  end;
end;

end.
