unit XMaterialLibraryInterface;
{$I oc3.inc}

{ Classes of the native unit XMaterialLibraryInterface (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWVectorLists, OSWPersistentClasses, OSWTexture;

type
  { Thirty-sixth route: the material library interface (descriptive names of its unpublished fields). }
  TXMaterialLibraryInterface = class(TComponent)
  private
    FTextureNames: TStringList;                  { 30 }
    FTextureFlags: TByteList;                    { 34 }
    FMaterialLibrary: TOSWMaterialLibrary;       { 38 }
    FFileNameMaterialLibrary: String;            { 3C }
    FLinkToMaterialLibraryInterface: TXMaterialLibraryInterface; { 40 }
    FLinkedInterfaces: TPersistentObjectList;    { 44 }
    function dep_008711C4: String;
    procedure dep_0087119C(Value: String);
    function dep_008712BC: Boolean;
    procedure dep_008711D8(Value: TXMaterialLibraryInterface);
    function dep_008712A8: Integer;
  published
    property FileNameMaterialLibrary: String read dep_008711C4 write dep_0087119C;
    property Linked: Boolean read dep_008712BC;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary;
    property LinkToMaterialLibraryInterface: TXMaterialLibraryInterface read FLinkToMaterialLibraryInterface write dep_008711D8;
    property CountMaterials: Integer read dep_008712A8;
  end;

  TXMaterialLibraryInterfaceCollection = class(TCollection);

implementation

function TXMaterialLibraryInterface.dep_008711C4: String; begin end;
procedure TXMaterialLibraryInterface.dep_0087119C(Value: String); begin end;
function TXMaterialLibraryInterface.dep_008712BC: Boolean; begin end;
procedure TXMaterialLibraryInterface.dep_008711D8(Value: TXMaterialLibraryInterface); begin end;
function TXMaterialLibraryInterface.dep_008712A8: Integer; begin end;

end.
