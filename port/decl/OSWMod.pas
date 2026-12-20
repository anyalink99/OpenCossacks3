unit OSWMod;
{$I oc3.inc}

{ Classes of native unit OSWMod declared by class-metadata-witness-201-20261214 (Niotid). }

interface

uses OSWPersistentClasses, Classes;

type

  TOSWModLib = class;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): detached TypeInfo unit. }
  TOSWModLibrary = class(TObject)
  private
    FLastIndex: Integer; { 04 }
    FLastPath: String; { 08 }
    FLastMod: TOSWModLib; { 0C }
    FDisabled: Boolean; { 10 }
    FModified: Boolean; { 11 }
    FFileCount: Integer; { 14 }
    FIniFile: String; { 18 }
    FRootDir: String; { 1C }
    FField0207: String; { 20 }
    FItems: TPersistentObjectList; { 24 }
  end;


  { Wave 2 (class-metadata-witness-202-20261214, Niotid): IDR segment TypeInfo unit. }
  TOSWModLib = class(TObject)
  private
    FDirectory: String; { 04 }
    FFileID: array[0..1] of Integer; { 08 }
    FData: TObject; { 10 }
    FDisabled: Boolean; { 14 }
    FFiles: TStrings; { 18 }
    FLibrary: TOSWModLibrary; { 1C }
  end;



implementation

end.
