unit OSWInstancePool;

interface

uses
  OSWPersistentClasses, OSWScene;

type
  TInstancePoolMode = (ipmNone, ipmPrepare);
  TInstancePool = procedure(Sender: TObject) of object;

  TOSWInstancePoolItem = class(TObject)
  public
    Instances: TPersistentObjectList;
    Key: TOSWLibMaterial;
    OnInstancePool: TInstancePool;
  end;

  TOSWInstancePoolCollection = class(TObject)
  public
    Items: TPersistentObjectList;
    Mode: TInstancePoolMode;
  end;

implementation

end.
