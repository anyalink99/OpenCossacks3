unit frmCollision;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XMap;

type
  TCollisionForm = class(TForm)
    ButtonClearWorld: TButton;
    ButtonTileCollisionTag: TButton;
    ButtonAngleCollisionTag: TButton;
    Button1: TButton;
    CheckBoxWorldView: TCheckBox;
    EditOffset: TEdit;
    LabelOffset: TLabel;
    procedure ButtonClearWorldClick(Sender: TObject);
    procedure ButtonTileCollisionTagClick(Sender: TObject);
    procedure ButtonAngleCollisionTagClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure CheckBoxWorldViewClick(Sender: TObject);
    procedure EditOffsetChange(Sender: TObject);
  private
    FMap: TXMap;
  public
    property Map: TXMap read FMap write FMap;
  end;

var
  vCollisionForm: TCollisionForm;

function CollisionForm: TCollisionForm;
procedure ReleaseCollisionForm;

implementation

uses
  frmTileCollisionTagCollection, frmAngleCollisionTagCollection, XProject;

{$R *.dfm}

procedure ReleaseCollisionForm;
begin
  if Assigned(vCollisionForm) then
  begin
    vCollisionForm.Free;
    vCollisionForm := nil;
  end;
end;

function CollisionForm: TCollisionForm;
begin
  if not Assigned(vCollisionForm) then
    vCollisionForm := TCollisionForm.Create(nil);
  Result := vCollisionForm;
end;

procedure TCollisionForm.ButtonClearWorldClick(Sender: TObject);
begin
  if Assigned(FMap) then
    FMap.World.ClearTags;
end;

procedure TCollisionForm.ButtonTileCollisionTagClick(Sender: TObject);
begin
  if Assigned(FMap) then
  begin
    TileCollisionTagCollectionForm.TileBlockLibrary := FMap.Resource.TileBlockLibrary;
    TileCollisionTagCollectionForm.TileCollisionTagCollection := FMap.Resource.TileCollisionTagCollection;
    TileCollisionTagCollectionForm.Show;
  end;
end;

procedure TCollisionForm.ButtonAngleCollisionTagClick(Sender: TObject);
begin
  if Assigned(FMap) then
  begin
    AngleCollisionTagCollectionForm.AngleCollisionTagCollection := FMap.Resource.AngleCollisionTagCollection;
    AngleCollisionTagCollectionForm.Show;
  end;
end;

procedure TCollisionForm.Button1Click(Sender: TObject);
begin
  if Assigned(FMap) then
    FMap.World.UpdateMapData(FMap);
end;

procedure TCollisionForm.CheckBoxWorldViewClick(Sender: TObject);
begin
  if Assigned(FMap) then
    FMap.RenderTree.WorldViewer.Visible := CheckBoxWorldView.Checked;
end;

procedure TCollisionForm.EditOffsetChange(Sender: TObject);
var
  Offset: Extended;
begin
  if TryStrToFloat(EditOffset.Text, Offset) then
    TXProject(FMap.Project).RenderTree.WorldViewer.Offset := Offset;
end;

initialization

finalization
  ReleaseCollisionForm;

end.
