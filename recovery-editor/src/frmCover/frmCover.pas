unit frmCover;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XCover, XProject;

type
  TFormCover = class(TForm)
    ButtonOpenCoverLibrary: TButton;
    ButtonOpenMeshLibrary: TButton;
    ButtonOpenMaterialLibrary: TButton;
    ButtonOpenCoverManager: TButton;
    ButtonEditMaterialLibrary: TButton;
    OpenDialog: TOpenDialog;
    EditTile: TEdit;
    LabelTile: TLabel;
    MemoTileInfo: TMemo;
    ButtonGetTileInfo: TButton;
    ButtonGetFullInfo: TButton;
    procedure ButtonEditMaterialLibraryClick(Sender: TObject);
    procedure ButtonOpenCoverManagerClick(Sender: TObject);
    procedure ButtonOpenMaterialLibraryClick(Sender: TObject);
    procedure ButtonOpenMeshLibraryClick(Sender: TObject);
    procedure ButtonOpenCoverLibraryClick(Sender: TObject);
    procedure ButtonGetTileInfoClick(Sender: TObject);
    procedure ButtonGetFullInfoClick(Sender: TObject);
  private
    FProject: TXProject;
    function GetCoverManager: TXCoverManager;
  public
    property Project: TXProject read FProject write FProject;
    property CoverManager: TXCoverManager read GetCoverManager;
  end;

var
  vFormCover: TFormCover;

function FormCover: TFormCover;
procedure ReleaseFormCover;

implementation

uses
  frmOSWMaterialLibrary, OSWSerializer;

{$R *.dfm}

function FormCover: TFormCover;
begin
  if not Assigned(vFormCover) then
    vFormCover := TFormCover.Create(nil);
  Result := vFormCover;
end;

procedure ReleaseFormCover;
begin
  if Assigned(vFormCover) then
  begin
    vFormCover.Free;
    vFormCover := nil;
  end;
end;

procedure TFormCover.ButtonEditMaterialLibraryClick(Sender: TObject);
begin
  if CoverManager <> nil then
  begin
    FormOSWMaterialLibrary.ClassMaterialLibrary := CoverManager.Materials;
    FormOSWMaterialLibrary.ShowModal;
  end;
end;

procedure TFormCover.ButtonOpenCoverManagerClick(Sender: TObject);
begin
  if (CoverManager <> nil) and OpenDialog.Execute then
    CoverManager.LoadFromTextFile(OpenDialog.FileName);
end;

procedure TFormCover.ButtonOpenMaterialLibraryClick(Sender: TObject);
var
  Parser: TOSWParserEx;
begin
  if (CoverManager <> nil) and OpenDialog.Execute then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(OpenDialog.FileName);
    if Assigned(Parser.Section[0]) then
    begin
      CoverManager.MatLibFile := Parser.Section[0].ReadAsString('MatLibFile', '');
      CoverManager.Materials.LoadFromTextFile(CoverManager.MatLibFile);
    end;
    Parser.Destroy;
  end;
end;

procedure TFormCover.ButtonOpenMeshLibraryClick(Sender: TObject);
var
  Parser: TOSWParserEx;
begin
  if (CoverManager <> nil) and OpenDialog.Execute then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(OpenDialog.FileName);
    if Assigned(Parser.Section[0]) then
      CoverManager.Meshes.FromParserStruct(Parser.Section[0]);
    Parser.Destroy;
  end;
end;

procedure TFormCover.ButtonOpenCoverLibraryClick(Sender: TObject);
var
  Parser: TOSWParserEx;
begin
  if (CoverManager <> nil) and OpenDialog.Execute then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(OpenDialog.FileName);
    if Assigned(Parser.Section[0]) then
      CoverManager.Covers.FromParserStruct(Parser.Section[0]);
    Parser.Destroy;
  end;
end;

procedure TFormCover.ButtonGetTileInfoClick(Sender: TObject);
var
  TileName: string;
  Index: Integer;
  CoverObjLibrary: TXCoverObjLibrary;
  CoverObj: TXCoverObj;
  I, J, K: Integer;
  CoverMesh: TXCoverMesh;
  LODData: TXLODData;
begin
  if CoverManager <> nil then
  begin
    MemoTileInfo.Lines.Clear;
    MemoTileInfo.Lines.Add('Current view statistic');
    MemoTileInfo.Lines.Add('RenderMeshCount : ' + IntToStr(CoverManager.Meshes.RenderMeshCount));
    MemoTileInfo.Lines.Add('RenderTrisCount : ' + IntToStr(CoverManager.Meshes.RenderTrisCount));
    TileName := EditTile.Text;
    Index := FProject.RenderTree.Terrain.HeightField.MaterialLibrary.Materials.IndexMaterialByName[TileName];
    if (Index >= 0) and (Index < FProject.RenderTree.Terrain.HeightField.MaterialLibrary.Materials.Count) then
    begin
      if Index < CoverManager.Covers.Count then
        CoverObjLibrary := CoverManager.Covers.Get(Index)
      else
        CoverObjLibrary := nil;
      if Assigned(CoverObjLibrary) then
      begin
        MemoTileInfo.Lines.Add('');
        MemoTileInfo.Lines.Add('LibMaterialName=' + TileName);
        MemoTileInfo.Lines.Add('LibMaterialIndex=' + IntToStr(Index) +
          ' (Index of Tiles structure in the cover parser data)');
        MemoTileInfo.Lines.Add('coverobjlibrary.Count = ' + IntToStr(CoverObjLibrary.Count));
        if CoverObjLibrary.Count = 0 then
          MemoTileInfo.Lines.Add('Error : Empty coverobjlibrary data');
        for I := 0 to CoverObjLibrary.Count - 1 do
        begin
          CoverObj := CoverObjLibrary.Get(I);
          MemoTileInfo.Lines.Add('CoverObj Index : ' + IntToStr(I));
          MemoTileInfo.Lines.Add('coverobj.MaxFreq = ' + FloatToStr(CoverObj.MaxFreq));
          MemoTileInfo.Lines.Add('coverobj.MinFreq = ' + FloatToStr(CoverObj.MinFreq));
          MemoTileInfo.Lines.Add('coverobj.LerpPower = ' + FloatToStr(CoverObj.LerpPower));
          MemoTileInfo.Lines.Add('coverobj.Depth = ' + FloatToStr(CoverObj.Depth));
          MemoTileInfo.Lines.Add('coverobj.Rand = ' + FloatToStr(CoverObj.Rand));
          MemoTileInfo.Lines.Add('coverobj.Season = ' + IntToStr(CoverObj.Season));
          MemoTileInfo.Lines.Add('coverobj.MeshIndices.Count = ' + IntToStr(CoverObj.MeshIndices.Count));
          if CoverObj.MeshIndices.Count = 0 then
            MemoTileInfo.Lines.Add('Error : Empty MeshIndices data');
          for J := 0 to CoverObj.MeshIndices.Count - 1 do
          begin
            Index := CoverObj.MeshIndices[J];
            MemoTileInfo.Lines.Add('coverobj.MeshIndices[]=' + IntToStr(Index));
            if (Index >= 0) and (Index < CoverManager.Meshes.Count) then
            begin
              CoverMesh := CoverManager.Meshes.Get(Index);
              MemoTileInfo.Lines.Add('covermesh.DMax=' + FloatToStr(CoverMesh.DMax));
              MemoTileInfo.Lines.Add('covermesh.FadeScale=' + BoolToStr(CoverMesh.FadeScale, True));
              MemoTileInfo.Lines.Add('covermesh.FadeDMin=' + FloatToStr(CoverMesh.FadeDMin));
              MemoTileInfo.Lines.Add('covermesh.FadePower=' + FloatToStr(CoverMesh.FadePower));
              MemoTileInfo.Lines.Add('covermesh.FadeMaxScaleX=' + FloatToStr(CoverMesh.FadeMaxScaleX));
              MemoTileInfo.Lines.Add('covermesh.FadeMinScaleX=' + FloatToStr(CoverMesh.FadeMinScaleX));
              MemoTileInfo.Lines.Add('covermesh.FadeMaxScaleY=' + FloatToStr(CoverMesh.FadeMaxScaleY));
              MemoTileInfo.Lines.Add('covermesh.FadeMinScaleY=' + FloatToStr(CoverMesh.FadeMinScaleY));
              MemoTileInfo.Lines.Add('covermesh.FadeMaxScaleZ=' + FloatToStr(CoverMesh.FadeMaxScaleZ));
              MemoTileInfo.Lines.Add('covermesh.FadeMinScaleZ=' + FloatToStr(CoverMesh.FadeMinScaleZ));
              MemoTileInfo.Lines.Add('covermesh.LODDataList.Count = ' + IntToStr(CoverMesh.LODList.Count));
              if CoverMesh.LODList.Count = 0 then
                MemoTileInfo.Lines.Add('Error : Empty LODDataList data');
              for K := 0 to CoverMesh.LODList.Count - 1 do
              begin
                LODData := CoverMesh.LODList.Get(K);
                MemoTileInfo.Lines.Add('covermesh.LODData[].FileName = ' + LODData.FFile);
              end;
            end
            else
              MemoTileInfo.Lines.Add('Error : Invalid mesh index');
          end;
          MemoTileInfo.Lines.Add('coverobj.MaterialIndices.Count = ' + IntToStr(CoverObj.MaterialIndices.Count));
          if CoverObj.MaterialIndices.Count = 0 then
            MemoTileInfo.Lines.Add('Error : Empty MaterialIndices data');
          for J := 0 to CoverObj.MaterialIndices.Count - 1 do
          begin
            Index := CoverObj.MaterialIndices[J];
            MemoTileInfo.Lines.Add('coverobj.MaterialIndices[]=' + IntToStr(Index));
          end;
        end;
      end
      else
        MemoTileInfo.Lines.Add(
          'Error in CoverLibrary (Does not exists index of Tiles structure in the cover parser data) : LibMaterialName=' +
          TileName + ' LibMaterialIndex=' + IntToStr(Index));
    end
    else
      MemoTileInfo.Lines.Add('Error in MaterialLibrary (Does not exists) : LibMaterialName=' + TileName);
  end;
end;

procedure TFormCover.ButtonGetFullInfoClick(Sender: TObject);
begin
  if CoverManager <> nil then
    ButtonGetTileInfoClick(Sender);
end;

function TFormCover.GetCoverManager: TXCoverManager;
begin
  if Assigned(FProject) then
    Result := FProject.Map.CoverManager
  else
    Result := nil;
end;

initialization

finalization
  ReleaseFormCover;

end.
