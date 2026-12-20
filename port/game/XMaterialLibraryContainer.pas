unit XMaterialLibraryContainer;
{$I oc3.inc}

{ A material library with the list of its texture file names (native unit XMaterialLibraryContainer, code
  0x54333C..0x543AE7). Layout from port\decl\XMaterialLibraryContainer.pas; routines written from the disassembly of
  decomp/game-g/cossacks.exe.
  PORT: TODO 0x543408 (index by name), 0x543488 (add texture material), 0x54353C (add or replace), 0x543620 (load
  the library text) and 0x543A24 (load the file) are not ported yet. }

interface

uses
  Classes, SysUtils, OSWMisc, OSWTexture;

type
  TXMaterialLibraryContainer = class(TObject)
  public
    FMaterialLibrary: TOSWMaterialLibrary;       { 04 }
    FTextureFileNames: TStringList;              { 08 }
    constructor Create;                                              { 0x54333C }
    destructor Destroy; override;                                    { 0x543394 }
    procedure Sub_005433D0(Source: TXMaterialLibraryContainer);      { Assign }
    procedure Sub_005433F0;                                          { Clear }
  end;

implementation

{ 0x54333C: the library is created with the (still nil) field as owner }
constructor TXMaterialLibraryContainer.Create;
begin
  inherited Create;
  FMaterialLibrary := TOSWMaterialLibrary.Create(TComponent(FMaterialLibrary));
  FTextureFileNames := TStringList.Create;
end;

{ 0x543394 }
destructor TXMaterialLibraryContainer.Destroy;
begin
  FTextureFileNames.Free;
  FMaterialLibrary.Free;
  inherited Destroy;
end;

{ 0x5433D0 }
procedure TXMaterialLibraryContainer.Sub_005433D0(Source: TXMaterialLibraryContainer);
begin
  if Source <> nil then
  begin
    FMaterialLibrary.Assign(Source.FMaterialLibrary);
    FTextureFileNames.Assign(FTextureFileNames);   { as in the game: 0x5433E5 passes its own list }
  end;
end;

{ 0x5433F0 }
procedure TXMaterialLibraryContainer.Sub_005433F0;
begin
  FTextureFileNames.Clear;
  FMaterialLibrary.FMaterials.Clear;
end;

end.
