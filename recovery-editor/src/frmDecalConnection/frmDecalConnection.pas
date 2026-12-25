unit frmDecalConnection;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, OSWVectorLists, XDecalSet,
  XProject;

type
  TDecalConnectionForm = class(TForm)
    GroupBoxPositions: TGroupBox;
    LabelX: TLabel;
    LabelZ: TLabel;
    ListBoxPositions: TListBox;
    ButtonLoadPositions: TButton;
    EditX: TEdit;
    EditZ: TEdit;
    ButtonSavePositions: TButton;
    ButtonEdit: TButton;
    ButtonAdd: TButton;
    GroupBoxDecals: TGroupBox;
    ListBoxDecals: TListBox;
    ButtonLoadDecals: TButton;
    ButtonPutDecals: TButton;
    ButtonClearDecals: TButton;
    ButtonDeletePosition: TButton;
    CheckBoxSameRoad: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ButtonLoadPositionsClick(Sender: TObject);
    procedure ButtonSavePositionsClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ListBoxPositionsClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonLoadDecalsClick(Sender: TObject);
    procedure ListBoxDecalsClick(Sender: TObject);
    procedure ButtonPutDecalsClick(Sender: TObject);
    procedure ButtonClearDecalsClick(Sender: TObject);
    procedure ButtonDeletePositionClick(Sender: TObject);
    procedure CheckBoxSameRoadClick(Sender: TObject);
  private
    FProject: TObject;
    FDecalSet: TXDecalSet;
    FSameRoad: Boolean;
    FRandKey: Int64;
    FPositions: TAffineVectorList;
    procedure SetProject(Value: TObject);
    procedure LoadPositions(AFileName: string);
    procedure SavePositions(AFileName: string);
    procedure RefreshListBoxPositions;
    procedure RefreshListBoxDecals;
  published
    property Project: TObject read FProject write SetProject;
    property DecalSet: TXDecalSet read FDecalSet write FDecalSet;
    property SameRoad: Boolean read FSameRoad write FSameRoad;
    property RandKey: Int64 read FRandKey write FRandKey;
  end;

function DecalConnectionForm: TDecalConnectionForm;

implementation

uses
  OSWVectorTypes, OSWGeometry, OSWSerializer;

{$R *.dfm}

var
  vDecalConnectionForm: TDecalConnectionForm;

function DecalConnectionForm: TDecalConnectionForm;
begin
  if vDecalConnectionForm = nil then
    vDecalConnectionForm := TDecalConnectionForm.Create(nil);
  Result := vDecalConnectionForm;
end;

procedure TDecalConnectionForm.FormCreate(Sender: TObject);
begin
  FPositions := TAffineVectorList.Create;
  FDecalSet := nil;
  CheckBoxSameRoad.Checked := False;
end;

procedure TDecalConnectionForm.FormDestroy(Sender: TObject);
begin
  FPositions.Destroy;
end;

procedure TDecalConnectionForm.SetProject(Value: TObject);
begin
  if Value <> FProject then
  begin
    FProject := Value;
    LoadPositions(TXProject(FProject).GlobalMapGen.DecalPositionsFileName);
    RefreshListBoxPositions;
    RefreshListBoxDecals;
  end;
end;

procedure TDecalConnectionForm.LoadPositions(AFileName: string);
var
  Parser: TOSWParserEx;
  Section, Item: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  if Parser.LoadFromFile(AFileName) then
  begin
    Section := Parser.Section[0];
    Section := Section.Child['Positions'];
    if Section <> nil then
    begin
      FPositions.Clear;
      for I := 0 to Section.Count - 1 do
      begin
        Item := Section.ChildByIndex[I];
        FPositions.Add(Item.ReadAsAffineVector('Pos', NullVector));
      end;
    end;
  end;
  Parser.Free;
  RefreshListBoxPositions;
end;

procedure TDecalConnectionForm.SavePositions(AFileName: string);
var
  Section, Item: TOSWParserStruct;
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Section := Parser.AddSection(nil, '', '', '');
  Section := Section.AddChild('Positions');
  for I := 0 to FPositions.Count - 1 do
  begin
    Item := Section.AddChild('*');
    Item.WriteAsAffineVector('Pos', FPositions.Get(I));
  end;
  Parser.SaveToFile(AFileName);
  Parser.Free;
  RefreshListBoxPositions;
end;

procedure TDecalConnectionForm.RefreshListBoxPositions;
var
  I: Integer;
  S: string;
begin
  ListBoxPositions.Clear;
  for I := 0 to FPositions.Count - 1 do
  begin
    S := '(' + FloatToStr(FPositions.Get(I)[0]) + ' ; ' + FloatToStr(FPositions.Get(I)[2]) + ')';
    ListBoxPositions.AddItem(S, nil);
  end;
end;

procedure TDecalConnectionForm.RefreshListBoxDecals;
var
  I: Integer;
  DecalSets: TXDecalSetList;
begin
  ListBoxDecals.Clear;
  DecalSets := TXProject(FProject).DecalSetManager.DecalSetList;
  for I := 0 to DecalSets.Count - 1 do
    ListBoxDecals.AddItem(DecalSets.DecalSet[I].Name, nil);
end;

procedure TDecalConnectionForm.ButtonLoadPositionsClick(Sender: TObject);
begin
  LoadPositions(TXProject(FProject).GlobalMapGen.DecalPositionsFileName);
end;

procedure TDecalConnectionForm.ButtonSavePositionsClick(Sender: TObject);
begin
  SavePositions(TXProject(FProject).GlobalMapGen.DecalPositionsFileName);
end;

procedure TDecalConnectionForm.ButtonEditClick(Sender: TObject);
var
  Index: Integer;
begin
  Index := ListBoxPositions.ItemIndex;
  if Index <> -1 then
  begin
    FPositions.Put(Index, AffineVectorMake(StrToFloat(EditX.Text), 0, StrToFloat(EditZ.Text)));
    RefreshListBoxPositions;
  end;
end;

procedure TDecalConnectionForm.ListBoxPositionsClick(Sender: TObject);
var
  Index: Integer;
begin
  Index := ListBoxPositions.ItemIndex;
  if Index <> -1 then
  begin
    EditX.Text := FloatToStr(FPositions.Get(Index)[0]);
    EditZ.Text := FloatToStr(FPositions.Get(Index)[2]);
  end;
end;

procedure TDecalConnectionForm.ButtonAddClick(Sender: TObject);
var
  Position: TAffineVector;
begin
  if (EditX.Text <> '') and (EditZ.Text <> '') then
  begin
    Position := AffineVectorMake(StrToFloat(EditX.Text), 0, StrToFloat(EditZ.Text));
    FPositions.Add(Position);
    RefreshListBoxPositions;
  end;
end;

procedure TDecalConnectionForm.ButtonLoadDecalsClick(Sender: TObject);
begin
  TXProject(FProject).DecalSetManager.DecalSetList.LoadFromFile(TXProject(FProject).Resource.DecalSetListFileName);
  RefreshListBoxDecals;
end;

procedure TDecalConnectionForm.ListBoxDecalsClick(Sender: TObject);
var
  Index: Integer;
begin
  Index := ListBoxDecals.ItemIndex;
  if Index <> -1 then
    FDecalSet := TXProject(FProject).DecalSetManager.DecalSetList.DecalSet[Index];
end;

procedure TDecalConnectionForm.ButtonPutDecalsClick(Sender: TObject);
begin
  if FDecalSet <> nil then
  begin
    if FSameRoad then
      TXProject(FProject).GlobalMapGen.RandKey := FRandKey;
    FRandKey := TXProject(FProject).GlobalMapGen.RandKey;
    with TXProject(FProject) do
    begin
      DecalSetManager.BuildConnections(FDecalSet.Name, FPositions, nil, nil, False, False);
      RenderTree.HorizonRender.UpdateHorizonTexture;
    end;
  end;
end;

procedure TDecalConnectionForm.ButtonClearDecalsClick(Sender: TObject);
begin
  TXProject(FProject).DecalManager.Clear;
end;

procedure TDecalConnectionForm.ButtonDeletePositionClick(Sender: TObject);
var
  Index: Integer;
begin
  Index := ListBoxPositions.ItemIndex;
  if Index <> -1 then
  begin
    FPositions.Delete(Index);
    RefreshListBoxPositions;
  end;
end;

procedure TDecalConnectionForm.CheckBoxSameRoadClick(Sender: TObject);
begin
  FSameRoad := CheckBoxSameRoad.Checked;
end;

end.
