unit FloatProperties91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils;
type TFloatFrustumView91=class(TObject)Gap004:array[0..295]of Byte;Offset:Single;end;
TFloatFlag91=(ff0,ff1,ff2,ff3,ff4,ff5,ff6,ff7);TFloatFlags91=set of TFloatFlag91;
TFPTOSWFogEnvironmentFogStart91=class(TObject)
Gap4:array[0..27]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWFogEnvironmentFogEnd91=class(TObject)
Gap4:array[0..31]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWBaseSoundSourceVolume91=class(TObject)
Gap4:array[0..23]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWBaseSoundSourceMinDistance91=class(TObject)
Gap4:array[0..27]of Byte;
Stored:Single;
Gap24:array[0..27]of Byte;
Flags:TFloatFlags91;
procedure SetValue(Value:Single);
end;
TFPTOSWBaseSoundSourceMaxDistance91=class(TObject)
Gap4:array[0..31]of Byte;
Stored:Single;
Gap28:array[0..23]of Byte;
Flags:TFloatFlags91;
procedure SetValue(Value:Single);
end;
TFPTOSWBaseSoundSourceInsideConeAngle91=class(TObject)
Gap4:array[0..35]of Byte;
Stored:Single;
Gap2C:array[0..19]of Byte;
Flags:TFloatFlags91;
procedure SetValue(Value:Single);
end;
TFPTOSWBaseSoundSourceOutsideConeAngle91=class(TObject)
Gap4:array[0..39]of Byte;
Stored:Single;
Gap30:array[0..15]of Byte;
Flags:TFloatFlags91;
procedure SetValue(Value:Single);
end;
TFPTOSWBaseSoundSourceConeOutsideVolume91=class(TObject)
Gap4:array[0..43]of Byte;
Stored:Single;
Gap34:array[0..11]of Byte;
Flags:TFloatFlags91;
procedure SetValue(Value:Single);
end;
TFPTOSWBaseSoundSourceVolumeRadius91=class(TObject)
Gap4:array[0..59]of Byte;
Flags:TFloatFlags91;
Gap41:array[0..10]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWBaseSoundSourceMaxVolumeRadius91=class(TObject)
Gap4:array[0..59]of Byte;
Flags:TFloatFlags91;
Gap41:array[0..14]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWSamplingScaleMin91=class(TObject)
Gap4:array[0..19]of Byte;
Minimum:Single;
Maximum:Single;
procedure Slot0;virtual;abstract;
procedure Slot4;virtual;abstract;
procedure Slot8;virtual;abstract;
procedure SlotC;virtual;abstract;
procedure Notify(Sender:TObject);virtual;abstract;
procedure SetValue(Value:Single);
end;
TFPTOSWSamplingScaleMax91=class(TObject)
Gap4:array[0..19]of Byte;
Minimum:Single;
Maximum:Single;
procedure Slot0;virtual;abstract;
procedure Slot4;virtual;abstract;
procedure Slot8;virtual;abstract;
procedure SlotC;virtual;abstract;
procedure Notify(Sender:TObject);virtual;abstract;
procedure SetValue(Value:Single);
end;
TFPTOSWSamplingScaleOrigin91=class(TObject)
Gap4:array[0..27]of Byte;
Stored:Single;
procedure Slot0;virtual;abstract;
procedure Slot4;virtual;abstract;
procedure Slot8;virtual;abstract;
procedure SlotC;virtual;abstract;
procedure Notify(Sender:TObject);virtual;abstract;
procedure SetValue(Value:Single);
end;
TFPTOSWSamplingScaleStep91=class(TObject)
Gap4:array[0..31]of Byte;
Stored:Single;
procedure Slot0;virtual;abstract;
procedure Slot4;virtual;abstract;
procedure Slot8;virtual;abstract;
procedure SlotC;virtual;abstract;
procedure Notify(Sender:TObject);virtual;abstract;
procedure SetValue(Value:Single);
end;
TFPTOSWLensFlareStreakAngle91=class(TObject)
Gap4:array[0..183]of Byte;
Stored:Single;
procedure Slot0;virtual;abstract;
procedure Slot4;virtual;abstract;
procedure Slot8;virtual;abstract;
procedure SlotC;virtual;abstract;
procedure Slot10;virtual;abstract;
procedure Slot14;virtual;abstract;
procedure Slot18;virtual;abstract;
procedure Slot1C;virtual;abstract;
procedure Slot20;virtual;abstract;
procedure Slot24;virtual;abstract;
procedure Slot28;virtual;abstract;
procedure Slot2C;virtual;abstract;
procedure Slot30;virtual;abstract;
procedure Slot34;virtual;abstract;
procedure Slot38;virtual;abstract;
procedure Slot3C;virtual;abstract;
procedure Slot40;virtual;abstract;
procedure Slot44;virtual;abstract;
procedure Slot48;virtual;abstract;
procedure Slot4C;virtual;abstract;
procedure Slot50;virtual;abstract;
procedure Slot54;virtual;abstract;
procedure Slot58;virtual;abstract;
procedure Slot5C;virtual;abstract;
procedure Slot60;virtual;abstract;
procedure Slot64;virtual;abstract;
procedure Slot68;virtual;abstract;
procedure Slot6C;virtual;abstract;
procedure Slot70;virtual;abstract;
procedure Slot74;virtual;abstract;
procedure Slot78;virtual;abstract;
procedure Slot7C;virtual;abstract;
procedure Slot80;virtual;abstract;
procedure Slot84;virtual;abstract;
procedure Slot88;virtual;abstract;
procedure Slot8C;virtual;abstract;
procedure Slot90;virtual;abstract;
procedure Slot94;virtual;abstract;
procedure Slot98;virtual;abstract;
procedure Slot9C;virtual;abstract;
procedure Notify;virtual;abstract;
procedure SetValue(Value:Single);
end;
TFPTXStarsRadius91=class(TObject)
Gap4:array[0..23]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTXCloudHDispersion91=class(TObject)
Gap4:array[0..167]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTXCloudBillboardFactor91=class(TObject)
Gap4:array[0..171]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTXCloudAlphaLerpDistance91=class(TObject)
Gap4:array[0..175]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTXCloudSpeedFactor91=class(TObject)
Gap4:array[0..179]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWPathNodeSpeed91=class(TObject)
Gap4:array[0..55]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWMovementPathStartTime91=class(TObject)
Gap4:array[0..19]of Byte;
Stored:Double;
procedure SetValue(Value:Double);
end;
TFPTXPhysicalFallBehaviourProgressDeltaTime91=class(TObject)
Gap4:array[0..47]of Byte;
NativeStateBits:Cardinal;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTXWorldViewerOffset91=class(TObject)
Gap4:array[0..167]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTXWorldViewerTopOffset91=class(TObject)
Gap4:array[0..191]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTXGroupStateTargetAngle91=class(TObject)
Gap4:array[0..207]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTXGroupMinX91=class(TObject)
Gap4:array[0..131]of Byte;
Stored:Single;
Gap8C:array[0..207]of Byte;
Dirty:Boolean;
procedure SetValue(Value:Single);
end;
TFPTXGroupMinY91=class(TObject)
Gap4:array[0..135]of Byte;
Stored:Single;
Gap90:array[0..203]of Byte;
Dirty:Boolean;
procedure SetValue(Value:Single);
end;
TFPTXGroupOffsetX91=class(TObject)
Gap4:array[0..139]of Byte;
Stored:Single;
Gap94:array[0..199]of Byte;
Dirty:Boolean;
procedure SetValue(Value:Single);
end;
TFPTXGroupOffsetY91=class(TObject)
Gap4:array[0..143]of Byte;
Stored:Single;
Gap98:array[0..195]of Byte;
Dirty:Boolean;
procedure SetValue(Value:Single);
end;
TFPTXGroupAngle91=class(TObject)
Gap4:array[0..151]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWAnimatedSpriteRotation91=class(TObject)
Gap4:array[0..175]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWAtmosphereAtmosphereRadius91=class(TObject)
Gap4:array[0..179]of Byte;
PlanetRadius:Single;
AtmosphereRadius:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWAtmospherePlanetRadius91=class(TObject)
Gap4:array[0..179]of Byte;
PlanetRadius:Single;
AtmosphereRadius:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWTrailTimeLimit91=class(TObject)
Gap4:array[0..191]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWTrailMinDistance91=class(TObject)
Gap4:array[0..195]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWTrailAlpha91=class(TObject)
Gap4:array[0..199]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWTrailUVScale91=class(TObject)
Gap4:array[0..207]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWTrailMarkWidth91=class(TObject)
Gap4:array[0..56307]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTXShadowMapFrustumZOffset91=class(TObject)
Gap004:array[0..367]of Byte;Link:TFloatFrustumView91;
procedure SetValue(Value:Single);
end;
TFPTOSWSpriteWidth91=class(TObject)
Gap4:array[0..163]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWSpriteHeight91=class(TObject)
Gap4:array[0..167]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWSpriteRotation91=class(TObject)
Gap4:array[0..171]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWSpriteAlphaChannel91=class(TObject)
Gap4:array[0..179]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWLineBaseLineWidth91=class(TObject)
Gap4:array[0..171]of Byte;
Stored:Single;
procedure Slot0;virtual;abstract;
procedure Slot4;virtual;abstract;
procedure Slot8;virtual;abstract;
procedure SlotC;virtual;abstract;
procedure Slot10;virtual;abstract;
procedure Slot14;virtual;abstract;
procedure Slot18;virtual;abstract;
procedure Slot1C;virtual;abstract;
procedure Slot20;virtual;abstract;
procedure Slot24;virtual;abstract;
procedure Slot28;virtual;abstract;
procedure Slot2C;virtual;abstract;
procedure Slot30;virtual;abstract;
procedure Slot34;virtual;abstract;
procedure Slot38;virtual;abstract;
procedure Slot3C;virtual;abstract;
procedure Slot40;virtual;abstract;
procedure Slot44;virtual;abstract;
procedure Slot48;virtual;abstract;
procedure Slot4C;virtual;abstract;
procedure Slot50;virtual;abstract;
procedure Slot54;virtual;abstract;
procedure Slot58;virtual;abstract;
procedure Slot5C;virtual;abstract;
procedure Slot60;virtual;abstract;
procedure Slot64;virtual;abstract;
procedure Slot68;virtual;abstract;
procedure Slot6C;virtual;abstract;
procedure Slot70;virtual;abstract;
procedure Slot74;virtual;abstract;
procedure Slot78;virtual;abstract;
procedure Slot7C;virtual;abstract;
procedure Slot80;virtual;abstract;
procedure Slot84;virtual;abstract;
procedure Slot88;virtual;abstract;
procedure Slot8C;virtual;abstract;
procedure Slot90;virtual;abstract;
procedure Slot94;virtual;abstract;
procedure Slot98;virtual;abstract;
procedure Slot9C;virtual;abstract;
procedure Notify;virtual;abstract;
procedure SetValue(Value:Single);
end;
TFPTOSWSphereRadius91=class(TObject)
Gap4:array[0..171]of Byte;
Stored:Single;
procedure Slot0;virtual;abstract;
procedure Slot4;virtual;abstract;
procedure Slot8;virtual;abstract;
procedure SlotC;virtual;abstract;
procedure Slot10;virtual;abstract;
procedure Slot14;virtual;abstract;
procedure Slot18;virtual;abstract;
procedure Slot1C;virtual;abstract;
procedure Slot20;virtual;abstract;
procedure Slot24;virtual;abstract;
procedure Slot28;virtual;abstract;
procedure Slot2C;virtual;abstract;
procedure Slot30;virtual;abstract;
procedure Slot34;virtual;abstract;
procedure Slot38;virtual;abstract;
procedure Slot3C;virtual;abstract;
procedure Slot40;virtual;abstract;
procedure Slot44;virtual;abstract;
procedure Slot48;virtual;abstract;
procedure Slot4C;virtual;abstract;
procedure Slot50;virtual;abstract;
procedure Slot54;virtual;abstract;
procedure Slot58;virtual;abstract;
procedure Slot5C;virtual;abstract;
procedure Slot60;virtual;abstract;
procedure Slot64;virtual;abstract;
procedure Slot68;virtual;abstract;
procedure Slot6C;virtual;abstract;
procedure Slot70;virtual;abstract;
procedure Slot74;virtual;abstract;
procedure Slot78;virtual;abstract;
procedure Slot7C;virtual;abstract;
procedure Slot80;virtual;abstract;
procedure Slot84;virtual;abstract;
procedure Slot88;virtual;abstract;
procedure Slot8C;virtual;abstract;
procedure Slot90;virtual;abstract;
procedure Slot94;virtual;abstract;
procedure Slot98;virtual;abstract;
procedure Slot9C;virtual;abstract;
procedure Notify;virtual;abstract;
procedure SetValue(Value:Single);
end;
TFPTOSWSourcePFXEffectParticleInterval91=class(TObject)
Gap4:array[0..39]of Byte;
Stored:Single;
Gap30:array[0..7]of Byte;
Elapsed:Double;
procedure SetValue(Value:Single);
end;
TFPTPFXLifeColorLifeTime91=class(TObject)
Gap4:array[0..15]of Byte;
Stored:Single;
Inverse:Single;
procedure SetValue(Value:Single);
end;
TFPTPFXLifeColorSizeScale91=class(TObject)
Gap4:array[0..27]of Byte;
Stored:Single;
Changed:Boolean;
procedure SetValue(Value:Single);
end;
TFPTPFXLifeColorRotateAngle91=class(TObject)
Gap4:array[0..32]of Byte;
Changed:Boolean;
Gap26:array[0..1]of Byte;
Stored:Single;
procedure SetValue(Value:Single);
end;
TFPTOSWBaseSpritePFXManagerRotation91=class(TObject)
Gap4:array[0..231]of Byte;
Stored:Single;
procedure Slot0;virtual;abstract;
procedure Slot4;virtual;abstract;
procedure Slot8;virtual;abstract;
procedure SlotC;virtual;abstract;
procedure Slot10;virtual;abstract;
procedure Slot14;virtual;abstract;
procedure Slot18;virtual;abstract;
procedure Slot1C;virtual;abstract;
procedure Slot20;virtual;abstract;
procedure Slot24;virtual;abstract;
procedure Slot28;virtual;abstract;
procedure Slot2C;virtual;abstract;
procedure Slot30;virtual;abstract;
procedure Notify(Sender:TObject);virtual;abstract;
procedure SetValue(Value:Single);
end;
function FloatBound291(A,B:Single):Single;
function FloatBound391(Value,Low,High:Single):Single;
implementation
const AtmosphereRatio91=1.01;
function FloatBound291(A,B:Single):Single;begin raise Exception.Create('Retained native two-Single bound');end;
function FloatBound391(Value,Low,High:Single):Single;begin raise Exception.Create('Retained native three-Single bound');end;
procedure TFPTOSWFogEnvironmentFogStart91.SetValue(Value:Single);
begin if Value<>Stored then begin Stored:=Value;end;end;
procedure TFPTOSWFogEnvironmentFogEnd91.SetValue(Value:Single);
begin if Value<>Stored then begin Stored:=Value;end;end;
procedure TFPTOSWBaseSoundSourceVolume91.SetValue(Value:Single);
begin if Value<>Stored then Stored:=FloatBound391(Value,0,1);end;
procedure TFPTOSWBaseSoundSourceMinDistance91.SetValue(Value:Single);
begin if Value<>Stored then begin Stored:=FloatBound291(Value,0);Include(Flags,ff2);end;end;
procedure TFPTOSWBaseSoundSourceMaxDistance91.SetValue(Value:Single);
begin if Value<>Stored then begin Stored:=FloatBound291(Value,0);Include(Flags,ff2);end;end;
procedure TFPTOSWBaseSoundSourceInsideConeAngle91.SetValue(Value:Single);
begin if Value<>Stored then begin Stored:=FloatBound391(Value,0,360);Include(Flags,ff2);end;end;
procedure TFPTOSWBaseSoundSourceOutsideConeAngle91.SetValue(Value:Single);
begin if Value<>Stored then begin Stored:=FloatBound391(Value,0,360);Include(Flags,ff2);end;end;
procedure TFPTOSWBaseSoundSourceConeOutsideVolume91.SetValue(Value:Single);
begin if Value<>Stored then begin Stored:=FloatBound391(Value,0,1);Include(Flags,ff2);end;end;
procedure TFPTOSWBaseSoundSourceVolumeRadius91.SetValue(Value:Single);
begin if Value<0 then Value:=0;if Stored<>Value then begin Stored:=Value;Include(Flags,ff2);end;end;
procedure TFPTOSWBaseSoundSourceMaxVolumeRadius91.SetValue(Value:Single);
begin if Value<0 then Value:=0;if Stored<>Value then begin Stored:=Value;Include(Flags,ff2);end;end;
procedure TFPTOSWSamplingScaleMin91.SetValue(Value:Single);
begin Minimum:=Value;if Maximum<Minimum then Maximum:=Minimum;Notify(Self);end;
procedure TFPTOSWSamplingScaleMax91.SetValue(Value:Single);
begin Maximum:=Value;if Minimum>Maximum then Minimum:=Maximum;Notify(Self);end;
procedure TFPTOSWSamplingScaleOrigin91.SetValue(Value:Single);
begin Stored:=Value;Notify(Self);end;
procedure TFPTOSWSamplingScaleStep91.SetValue(Value:Single);
begin if Value>0 then Stored:=Value else Stored:=1;Notify(Self);end;
procedure TFPTOSWLensFlareStreakAngle91.SetValue(Value:Single);
begin Stored:=Value;Notify;end;
procedure TFPTXStarsRadius91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTXCloudHDispersion91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTXCloudBillboardFactor91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTXCloudAlphaLerpDistance91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTXCloudSpeedFactor91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTOSWPathNodeSpeed91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTOSWMovementPathStartTime91.SetValue(Value:Double);
begin Stored:=Value;end;
procedure TFPTXPhysicalFallBehaviourProgressDeltaTime91.SetValue(Value:Single);
begin Stored:=Value;NativeStateBits:=0;end;
procedure TFPTXWorldViewerOffset91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTXWorldViewerTopOffset91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTXGroupStateTargetAngle91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTXGroupMinX91.SetValue(Value:Single);
begin if Stored<>Value then Dirty:=True;Stored:=Value;end;
procedure TFPTXGroupMinY91.SetValue(Value:Single);
begin if Stored<>Value then Dirty:=True;Stored:=Value;end;
procedure TFPTXGroupOffsetX91.SetValue(Value:Single);
begin if Stored<>Value then Dirty:=True;Stored:=Value;end;
procedure TFPTXGroupOffsetY91.SetValue(Value:Single);
begin if Stored<>Value then Dirty:=True;Stored:=Value;end;
procedure TFPTXGroupAngle91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTOSWAnimatedSpriteRotation91.SetValue(Value:Single);
begin if Value<>Stored then begin Stored:=Value;end;end;
procedure TFPTOSWAtmosphereAtmosphereRadius91.SetValue(Value:Single);
begin AtmosphereRadius:=Value;if Value<=PlanetRadius then PlanetRadius:=AtmosphereRadius/AtmosphereRatio91;end;
procedure TFPTOSWAtmospherePlanetRadius91.SetValue(Value:Single);
begin PlanetRadius:=Value;if Value>=AtmosphereRadius then AtmosphereRadius:=PlanetRadius*AtmosphereRatio91;end;
procedure TFPTOSWTrailTimeLimit91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTOSWTrailMinDistance91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTOSWTrailAlpha91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTOSWTrailUVScale91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTOSWTrailMarkWidth91.SetValue(Value:Single);
begin Stored:=Value;end;
procedure TFPTXShadowMapFrustumZOffset91.SetValue(Value:Single);
begin Link.Offset:=Value;end;
procedure TFPTOSWSpriteWidth91.SetValue(Value:Single);
begin if Stored<>Value then begin Stored:=Value;end;end;
procedure TFPTOSWSpriteHeight91.SetValue(Value:Single);
begin if Stored<>Value then begin Stored:=Value;end;end;
procedure TFPTOSWSpriteRotation91.SetValue(Value:Single);
begin if Stored<>Value then begin Stored:=Value;end;end;
procedure TFPTOSWSpriteAlphaChannel91.SetValue(Value:Single);
begin if Value<>Stored then begin if Value<0 then Stored:=0 else if Value>1 then Stored:=1 else Stored:=Value;end;end;
procedure TFPTOSWLineBaseLineWidth91.SetValue(Value:Single);
begin if Stored<>Value then begin Stored:=Value;Notify;end;end;
procedure TFPTOSWSphereRadius91.SetValue(Value:Single);
begin if Value<>Stored then begin Stored:=Value;Notify;end;end;
procedure TFPTOSWSourcePFXEffectParticleInterval91.SetValue(Value:Single);
begin if Stored<>Value then begin Stored:=Value;if Stored<0 then Stored:=0;if Elapsed>Stored then Elapsed:=Stored;end;end;
procedure TFPTPFXLifeColorLifeTime91.SetValue(Value:Single);
begin if Stored<>Value then begin Stored:=Value;if Stored<=0 then Stored:=0.000001;Inverse:=1/Stored;end;end;
procedure TFPTPFXLifeColorSizeScale91.SetValue(Value:Single);
begin if Stored<>Value then begin Stored:=Value;Changed:=Stored<>1;end;end;
procedure TFPTPFXLifeColorRotateAngle91.SetValue(Value:Single);
begin if Stored<>Value then begin Stored:=Value;Changed:=Stored<>0;end;end;
procedure TFPTOSWBaseSpritePFXManagerRotation91.SetValue(Value:Single);
begin if Stored<>Value then begin Stored:=Value;Notify(Self);end;end;
end.
