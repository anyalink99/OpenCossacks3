library Carrier;

uses
  XSedimentInterface;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXParticleItem;
    1: Result := TXParticleCollection;
    2: Result := TXParticleCube;
    3: Result := TXParticleCubeManager;
    4: Result := @TXParticleItem.SaveToStruct;
    5: Result := @TXParticleCollection.DeleteParticleItem;
    6: Result := @TXParticleCollection.SaveToFile;
    7: Result := @TXParticleCollection.SaveToStream;
    8: Result := @TXParticleCube.SaveToStruct;
    9: Result := @TXParticleCubeManager.DeleteParticleCube;
    10: Result := @TXParticleCubeManager.SaveToFile;
    11: Result := @TXParticleCubeManager.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
