unit OSWMod;

{ Classes of native unit OSWMod declared by class-metadata-witness-201-20261214 (Niotid). }

interface

uses OSWPersistentClasses;

type

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): detached TypeInfo unit. }
  TOSWModLibrary = class(TObject)
  private
    FLastIndex: Integer; { 04 }
    FLastPath: String; { 08 }
    FLastMod: TObject; { 0C }
    FDisabled: Boolean; { 10 }
    FModified: Boolean; { 11 }
    FFileCount: Integer; { 14 }
    FIniFile: String; { 18 }
    FRootDir: String; { 1C }
    FField0207: String; { 20 }
    FItems: TPersistentObjectList; { 24 }
  end;

implementation

end.
