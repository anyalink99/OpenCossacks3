unit CadencerProperties;

interface

uses GLCadencer, GLMisc;

type
  { Non-owning views on existing engine objects. Only the published Cadencer
    field is accessed. These prefixes are not allocation sizes. }
  PXCameraTrackListView = ^TXCameraTrackListView;
  TXCameraTrackListView = packed record
    InstancePrefix: array[0..67] of Byte;
    Cadencer: TGLCadencer;
  end;

  PXAIRegionManagerView = ^TXAIRegionManagerView;
  TXAIRegionManagerView = packed record
    InstancePrefix: array[0..55] of Byte;
    Cadencer: TGLCadencer;
  end;

  POSWAnimatedSpriteFXManagerView = ^TOSWAnimatedSpriteFXManagerView;
  TOSWAnimatedSpriteFXManagerView = packed record
    InstancePrefix: array[0..51] of Byte;
    Cadencer: TGLCadencer;
  end;

  POSWSpriteFXManagerView = ^TOSWSpriteFXManagerView;
  TOSWSpriteFXManagerView = packed record
    InstancePrefix: array[0..51] of Byte;
    Cadencer: TGLCadencer;
  end;

  POSWAtmosphereFXManagerView = ^TOSWAtmosphereFXManagerView;
  TOSWAtmosphereFXManagerView = packed record
    InstancePrefix: array[0..51] of Byte;
    Cadencer: TGLCadencer;
  end;

  POSWTrailFXManagerView = ^TOSWTrailFXManagerView;
  TOSWTrailFXManagerView = packed record
    InstancePrefix: array[0..51] of Byte;
    Cadencer: TGLCadencer;
  end;

  PXTriggerManagerView = ^TXTriggerManagerView;
  TXTriggerManagerView = packed record
    InstancePrefix: array[0..51] of Byte;
    Cadencer: TGLCadencer;
  end;

  POSWFountainFXManagerView = ^TOSWFountainFXManagerView;
  TOSWFountainFXManagerView = packed record
    InstancePrefix: array[0..51] of Byte;
    Cadencer: TGLCadencer;
  end;

  POSWThorFXManagerView = ^TOSWThorFXManagerView;
  TOSWThorFXManagerView = packed record
    InstancePrefix: array[0..55] of Byte;
    Cadencer: TGLCadencer;
  end;

procedure SetXCameraTrackListCadencer(Self: PXCameraTrackListView; const Value: TGLCadencer);
procedure SetXAIRegionManagerCadencer(Self: PXAIRegionManagerView; const Value: TGLCadencer);
procedure SetOSWAnimatedSpriteFXManagerCadencer(Self: POSWAnimatedSpriteFXManagerView; const Value: TGLCadencer);
procedure SetOSWSpriteFXManagerCadencer(Self: POSWSpriteFXManagerView; const Value: TGLCadencer);
procedure SetOSWAtmosphereFXManagerCadencer(Self: POSWAtmosphereFXManagerView; const Value: TGLCadencer);
procedure SetOSWTrailFXManagerCadencer(Self: POSWTrailFXManagerView; const Value: TGLCadencer);
procedure SetXTriggerManagerCadencer(Self: PXTriggerManagerView; const Value: TGLCadencer);
procedure SetOSWFountainFXManagerCadencer(Self: POSWFountainFXManagerView; const Value: TGLCadencer);
procedure SetOSWThorFXManagerCadencer(Self: POSWThorFXManagerView; const Value: TGLCadencer);

implementation

procedure SetXCameraTrackListCadencer(Self: PXCameraTrackListView; const Value: TGLCadencer);
begin
  if Self^.Cadencer <> Value then
  begin
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.UnSubscribe(TGLCadenceAbleComponent(Self));
    Self^.Cadencer := Value;
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.Subscribe(TGLCadenceAbleComponent(Self));
  end;
end;

procedure SetXAIRegionManagerCadencer(Self: PXAIRegionManagerView; const Value: TGLCadencer);
begin
  if Self^.Cadencer <> Value then
  begin
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.UnSubscribe(TGLCadenceAbleComponent(Self));
    Self^.Cadencer := Value;
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.Subscribe(TGLCadenceAbleComponent(Self));
  end;
end;

procedure SetOSWAnimatedSpriteFXManagerCadencer(Self: POSWAnimatedSpriteFXManagerView; const Value: TGLCadencer);
begin
  if Self^.Cadencer <> Value then
  begin
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.UnSubscribe(TGLCadenceAbleComponent(Self));
    Self^.Cadencer := Value;
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.Subscribe(TGLCadenceAbleComponent(Self));
  end;
end;

procedure SetOSWSpriteFXManagerCadencer(Self: POSWSpriteFXManagerView; const Value: TGLCadencer);
begin
  if Self^.Cadencer <> Value then
  begin
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.UnSubscribe(TGLCadenceAbleComponent(Self));
    Self^.Cadencer := Value;
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.Subscribe(TGLCadenceAbleComponent(Self));
  end;
end;

procedure SetOSWAtmosphereFXManagerCadencer(Self: POSWAtmosphereFXManagerView; const Value: TGLCadencer);
begin
  if Self^.Cadencer <> Value then
  begin
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.UnSubscribe(TGLCadenceAbleComponent(Self));
    Self^.Cadencer := Value;
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.Subscribe(TGLCadenceAbleComponent(Self));
  end;
end;

procedure SetOSWTrailFXManagerCadencer(Self: POSWTrailFXManagerView; const Value: TGLCadencer);
begin
  if Self^.Cadencer <> Value then
  begin
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.UnSubscribe(TGLCadenceAbleComponent(Self));
    Self^.Cadencer := Value;
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.Subscribe(TGLCadenceAbleComponent(Self));
  end;
end;

procedure SetXTriggerManagerCadencer(Self: PXTriggerManagerView; const Value: TGLCadencer);
begin
  if Self^.Cadencer <> Value then
  begin
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.UnSubscribe(TGLCadenceAbleComponent(Self));
    Self^.Cadencer := Value;
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.Subscribe(TGLCadenceAbleComponent(Self));
  end;
end;

procedure SetOSWFountainFXManagerCadencer(Self: POSWFountainFXManagerView; const Value: TGLCadencer);
begin
  if Self^.Cadencer <> Value then
  begin
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.UnSubscribe(TGLCadenceAbleComponent(Self));
    Self^.Cadencer := Value;
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.Subscribe(TGLCadenceAbleComponent(Self));
  end;
end;

procedure SetOSWThorFXManagerCadencer(Self: POSWThorFXManagerView; const Value: TGLCadencer);
begin
  if Self^.Cadencer <> Value then
  begin
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.UnSubscribe(TGLCadenceAbleComponent(Self));
    Self^.Cadencer := Value;
    if Assigned(Self^.Cadencer) then
      Self^.Cadencer.Subscribe(TGLCadenceAbleComponent(Self));
  end;
end;

end.
