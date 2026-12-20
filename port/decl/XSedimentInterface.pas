unit XSedimentInterface;
{$I oc3.inc}

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses OSWPersistentClasses, XAir, XMaterialLibraryInterface;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): IDR method prefix. }
  TXParticleCubeManager = class(TObject)
  private
    FAir: TXAir; { 04 }
    FVisible: Boolean; { 08 }
    FFileName: String; { 0C }
    FReserved10: Cardinal; { 10 }
    FCubes: TPersistentObjectList; { 14 }
    FMaterialLibraryInterface: TXMaterialLibraryInterface; { 18 }
    FMaterialLibraryFileName: String; { 1C }
  end;


implementation

end.
