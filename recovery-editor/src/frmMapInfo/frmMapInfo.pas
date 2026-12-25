unit frmMapInfo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XProject;

type
  TFormMapInfo = class(TForm)
    Memo: TMemo;
    ButtonRefresh: TButton;
    procedure ButtonRefreshClick(Sender: TObject);
  private
    FProject: TXProject;
    procedure GetBaseInfo;
  public
    procedure SetProject(AProject: TXProject);
  end;

function FormMapInfo(AProject: TXProject): TFormMapInfo;

implementation

uses
  debug, OSWScene, OSWTexture, XTile, XPlayer, XGameObject;

{$R *.dfm}

var
  vFormMapInfo: TFormMapInfo;

function FormMapInfo(AProject: TXProject): TFormMapInfo;
begin
  if vFormMapInfo = nil then
    vFormMapInfo := TFormMapInfo.Create(nil);
  vFormMapInfo.SetProject(AProject);
  Result := vFormMapInfo;
end;

procedure TFormMapInfo.SetProject(AProject: TXProject);
begin
  FProject := AProject;
  GetBaseInfo;
end;

procedure TFormMapInfo.GetBaseInfo;
var
  Names, FileNames: TStringList;
  Counts: array of Integer;

  procedure CollectMaterials(Obj: TXGameObject);
  var
    I: Integer;
  begin
    if Obj.LibMaterial <> nil then
    begin
      I := Names.IndexOf(Obj.MaterialName);
      if I = -1 then
      begin
        Names.Add(Obj.MaterialName);
        FileNames.Add(Obj.LibMaterial.Material.Texture.Image.KeyName);
      end;
    end;
    for I := 1 to Obj.Count - 1 do
      CollectMaterials(TXGameObject(Obj.Get(I)));
  end;

  procedure CountMaterials(Obj: TXGameObject);
  var
    I: Integer;
  begin
    if Obj.LibMaterial <> nil then
    begin
      I := Names.IndexOf(Obj.MaterialName);
      Inc(Counts[I]);
    end;
    for I := 1 to Obj.Count - 1 do
      CountMaterials(TXGameObject(Obj.Get(I)));
  end;

var
  I, J, X, Y: Integer;
  ActorCount, RequestedCount, AllocatedCount, DecalCount, DecalMaterialCount, ObjectCount, TileMaterialCount: Integer;
  Player: TXPlayer;
begin
  Memo.Lines.Clear;
  if FProject <> nil then
  begin
    SetLength(Counts, FProject.Terrain.HeightField.MaterialLibrary.Materials.Count);
    for I := 0 to FProject.Terrain.HeightField.MaterialLibrary.Materials.Count - 1 do
      Counts[I] := 0;
    ActorCount := 0;
    RequestedCount := 0;
    AllocatedCount := 0;
    DecalMaterialCount := 0;
    TileMaterialCount := 0;
    for I := 0 to FProject.Resource.LODActorLibrary.Count - 1 do
      if FProject.Resource.LODActorLibrary.GetLibItems(I).LODActorLoaded then
        Inc(ActorCount);
    for I := 0 to FProject.Resource.MaterialLibraryInterfaceCollection.Count - 1 do
      for J := 0 to FProject.Resource.MaterialLibraryInterfaceCollection.GetItems(I).MaterialLibraryInterface.MaterialLibrary.Materials.Count - 1 do
      begin
        if FProject.Resource.MaterialLibraryInterfaceCollection.GetItems(I).MaterialLibraryInterface.MaterialLibrary.Materials.GetItems(J).Requested then
          Inc(RequestedCount);
        if FProject.Resource.MaterialLibraryInterfaceCollection.GetItems(I).MaterialLibraryInterface.MaterialLibrary.Materials.GetItems(J).Material.Texture.IsHandleAllocated then
          Inc(AllocatedCount);
      end;
    ObjectCount := FProject.SpacePartition.Count;
    DecalCount := FProject.Resource.DecalManager.DecalCount;
    for I := 0 to FProject.Resource.DecalCollection.MaterialLibraryInterface.MaterialLibrary.Materials.Count - 1 do
      if FProject.Resource.DecalCollection.MaterialLibraryInterface.MaterialLibrary.Materials.GetItems(I).Material.Texture.IsHandleAllocated then
        Inc(DecalMaterialCount);
    for X := 0 to FProject.Terrain.Width - 1 do
      for Y := 0 to FProject.Terrain.Height - 1 do
        if FProject.Terrain.HeightField.GetTileBlock(X, Y) <> nil then
          Inc(Counts[FProject.Terrain.HeightField.GetTileBlock(X, Y).LibMatIndex]);
    Memo.Lines.Add('LODActor loaded: ' + IntToStr(ActorCount));
    Memo.Lines.Add('Material requested: ' + IntToStr(RequestedCount));
    Memo.Lines.Add('Material allocated: ' + IntToStr(AllocatedCount));
    Memo.Lines.Add('Decal: ' + IntToStr(DecalCount));
    Memo.Lines.Add('Decal material: ' + IntToStr(DecalMaterialCount));
    Memo.Lines.Add('Total object: ' + IntToStr(ObjectCount));
    for I := 0 to FProject.Terrain.HeightField.MaterialLibrary.Materials.Count - 1 do
      if Counts[I] > 0 then
        Inc(TileMaterialCount);
    Memo.Lines.Add('Tile material: ' + IntToStr(TileMaterialCount));
    Memo.Lines.Add('');
    Memo.Lines.Add('Tiles by materials');
    for I := 0 to FProject.Terrain.HeightField.MaterialLibrary.Materials.Count - 1 do
      if Counts[I] > 0 then
        Memo.Lines.Add(FProject.Terrain.HeightField.MaterialLibrary.Materials.GetItems(I).Name + ': ' +
          IntToStr(Counts[I]) + ': ' +
          FProject.Terrain.HeightField.MaterialLibrary.Materials.GetItems(I).Material.Texture.Image.KeyName);
    Memo.Lines.Add('');
    Memo.Lines.Add('Decals by materials');
    SetLength(Counts, FProject.Resource.DecalCollection.MaterialLibraryInterface.MaterialLibrary.Materials.Count);
    for I := 0 to FProject.Resource.DecalCollection.MaterialLibraryInterface.MaterialLibrary.Materials.Count - 1 do
      Counts[I] := 0;
    for I := 0 to FProject.Resource.DecalManager.DecalCount - 1 do
      if FProject.Resource.DecalManager.GetDecal(I).Material.LibMaterial <> nil then
        Inc(Counts[FProject.Resource.DecalManager.GetDecal(I).Material.LibMaterial.Index])
      else
        ELog('Decal ' + FProject.Resource.DecalManager.GetDecal(I).Name + ': warning invalid material');
    for I := 0 to FProject.Resource.DecalCollection.MaterialLibraryInterface.MaterialLibrary.Materials.Count - 1 do
      if Counts[I] > 0 then
        Memo.Lines.Add(FProject.Resource.DecalCollection.MaterialLibraryInterface.MaterialLibrary.Materials.GetItems(I).Name + ': ' +
          IntToStr(Counts[I]) + ': ' +
          FProject.Resource.DecalCollection.MaterialLibraryInterface.MaterialLibrary.Materials.GetItems(I).Material.Texture.Image.KeyName);
    FileNames := TStringList.Create;
    Names := TStringList.Create;
    Memo.Lines.Add('');
    Memo.Lines.Add('Objects by players\materials');
    for I := 0 to FProject.Players.Count - 1 do
    begin
      FileNames.Clear;
      Names.Clear;
      Player := FProject.Players.GetPlayer(I);
      Memo.Lines.Add('');
      Memo.Lines.Add('Player: ' + Player.Name);
      for J := 0 to Player.CountOfGameObject - 1 do
        CollectMaterials(Player.GetGameObject(J));
      SetLength(Counts, Names.Count);
      for J := 0 to Names.Count - 1 do
        Counts[J] := 0;
      for J := 0 to Player.CountOfGameObject - 1 do
        CountMaterials(Player.GetGameObject(J));
      for J := 0 to Names.Count - 1 do
        Memo.Lines.Add(Names[J] + ': ' + IntToStr(Counts[J]) + ': ' + FileNames[J]);
    end;
    FileNames.Free;
    Names.Free;
    Counts := nil;
  end;
end;

procedure TFormMapInfo.ButtonRefreshClick(Sender: TObject);
begin
  GetBaseInfo;
end;

end.
