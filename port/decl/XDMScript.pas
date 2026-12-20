unit XDMScript;
{$I oc3.inc}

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
    FField0593: TPersistentObjectList; { 04 }
    TypeName: String; { 08 }
    Member1137: TDSBaseObject; { 0C }
    Member1170: String; { 10 }
    Member1232: String; { 14 }
    Member1172: String; { 18 }
    Member1234: String; { 1C }
    Member1236: String; { 20 }
    Serialize: TDSBaseObject; { 24 }
    Unserialize: TDSBaseObject; { 28 }
    Member1171: TDSBaseObject; { 2C }
    Member1233: TDSBaseObject; { 30 }
    Member1235: TDSBaseObject; { 34 }
    Member1133: Boolean; { 38 }
  end;


implementation

end.
