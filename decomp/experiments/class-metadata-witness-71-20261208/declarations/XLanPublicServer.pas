unit XLanPublicServer;

{ Classes of the native unit XLanPublicServer declared by the twentieth class witness route (class-metadata-witness-20, META14).
  TXLanPublicServer: the PACKAGEINFO unit XLanPublicServer of its name (segment _Unit206, no other unit evidence).
  The unit name is the PACKAGEINFO unit of the class name (extension of Q-ANONJ2-1). Own fields are evidenced by
  installed game code (declarations.json); the methods stay native. }

interface

uses OSWPersistentClasses;

type
  TXLanPublicServer = class(TObject)
  private
    FClients: TPersistentObjectList;             { 04 }
    FSessions: TPersistentObjectList;            { 08 }
  end;

implementation

end.
