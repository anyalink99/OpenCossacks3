unit XDMScript;

{ Classes of the native unit XDMScript (RTTI unit name) declared by the class witness routes. }

interface

uses OSWPersistentClasses, dsBase;

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TXSerialProcList = class(TPersistentObjectList);

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): IDR method prefix. }
  TXSerialProcInfo = class(TObject)
  private
    FPendingPostUnserialize: TPersistentObjectList; { 04 }
    TypeName: String; { 08 }
    ResolvedType: TDSBaseObject; { 0C }
    SerializeName: String; { 10 }
    UnserializeName: String; { 14 }
    SerializeSizeName: String; { 18 }
    UnserializePostName: String; { 1C }
    UnserializeSeekName: String; { 20 }
    Serialize: TDSBaseObject; { 24 }
    Unserialize: TDSBaseObject; { 28 }
    SerializeSize: TDSBaseObject; { 2C }
    UnserializePost: TDSBaseObject; { 30 }
    UnserializeSeek: TDSBaseObject; { 34 }
    ReplacesDefault: Boolean; { 38 }
  end;


implementation

end.
