library Carrier;

uses
  XParticleFX, OSWAnimatedSprite, OSWAtmosphere, OSWFireFX, OSWFountainFX, OSWParticleFX, OSWSpriteFX, OSWThorFX, OSWTrail, XTracerFX;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXPFXItem;
    1: Result := TXPFXCollection;
    2: Result := TXPFXLibSource;
    3: Result := TXPFXSourceLibrary;
    4: Result := @TXPFXCollection.GetItemsByManager;
    5: Result := @TXPFXCollection.SaveToFile;
    6: Result := @TXPFXCollection.SaveToStream;
    7: Result := @TXPFXLibSource.SaveToStruct;
    8: Result := @TXPFXLibSource.LoadFromStruct;
    9: Result := @TXPFXLibSource.GetEffect;
    10: Result := @TXPFXLibSource.IsPerlin;
    11: Result := @TXPFXLibSource.IsFire;
    12: Result := @TXPFXLibSource.IsTracer;
    13: Result := @TXPFXLibSource.IsThor;
    14: Result := @TXPFXLibSource.IsFountain;
    15: Result := @TXPFXLibSource.IsTrail;
    16: Result := @TXPFXLibSource.IsAtmosphere;
    17: Result := @TXPFXLibSource.IsSprite;
    18: Result := @TXPFXLibSource.IsAnimatedSprite;
    19: Result := @TXPFXLibSource.AssignData;
    20: Result := @TXPFXLibSource.GetEffectData;
    21: Result := @TXPFXLibSource.GetEffectClass;
    22: Result := @TXPFXSourceLibrary.SaveToFile;
    23: Result := @TXPFXSourceLibrary.SaveToStream;
    24: Result := TOSWBAnimatedSpriteFX;
    25: Result := TOSWBAtmosphereFX;
    26: Result := TOSWBFireFX;
    27: Result := TOSWBFountainFX;
    28: Result := TOSWBSpriteFX;
    29: Result := TOSWBThorFX;
    30: Result := TOSWBTrailFX;
    31: Result := TOSWSourcePFXEffect;
    32: Result := TXTracerFX;
  end;
end;

exports
  Keep;

begin
end.
