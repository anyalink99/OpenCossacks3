unit XMaterialLibraryInterface;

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

  { Seventieth route (META19): the item of a material library interface collection. }
  TXMaterialLibraryInterfaceItem = class(TCollectionItem)
  private
    FMaterialLibraryInterfaceName: String;       { 0C }
    FMaterialLibraryInterfaceFileName: String;   { 10 }
    FMaterialLibraryInterface: TXMaterialLibraryInterface; { 14 }
    FMaterialLibraryInterfaceLoaded: Boolean;    { 18 }
    FUnknown19: Byte;                            { 19: no access in any build; type not evidenced; owner decision 2026-12-07 }
    FUnknown1A: Word;                            { 1A: no access in any build; type not evidenced; owner decision 2026-12-07 }
    procedure dep_00871338(Value: String);
    procedure dep_00871310(Value: TXMaterialLibraryInterface);
    function dep_00871334: Boolean;
    procedure dep_0087131C(Value: Boolean);
  published
    property MaterialLibraryInterfaceName: String read FMaterialLibraryInterfaceName write FMaterialLibraryInterfaceName;
    property MaterialLibraryInterfaceFileName: String read FMaterialLibraryInterfaceFileName write dep_00871338;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface write dep_00871310;
    property MaterialLibraryInterfaceLoaded: Boolean read dep_00871334 write dep_0087131C;
  end;

implementation

procedure TXMaterialLibraryInterfaceItem.dep_00871338(Value: String); begin end;
procedure TXMaterialLibraryInterfaceItem.dep_00871310(Value: TXMaterialLibraryInterface); begin end;
function TXMaterialLibraryInterfaceItem.dep_00871334: Boolean; begin end;
procedure TXMaterialLibraryInterfaceItem.dep_0087131C(Value: Boolean); begin end;

function TXMaterialLibraryInterface.dep_008711C4: String; begin end;
procedure TXMaterialLibraryInterface.dep_0087119C(Value: String); begin end;
function TXMaterialLibraryInterface.dep_008712BC: Boolean; begin end;
procedure TXMaterialLibraryInterface.dep_008711D8(Value: TXMaterialLibraryInterface); begin end;
function TXMaterialLibraryInterface.dep_008712A8: Integer; begin end;

end.
