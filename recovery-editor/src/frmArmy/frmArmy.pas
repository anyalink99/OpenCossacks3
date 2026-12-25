unit frmArmy;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XPlayer;

type
  TFormArmy = class(TForm)
    ListBoxArmiesList: TListBox;
    LabelArmyList: TLabel;
    ButtonArmyAdd: TButton;
    ButtonArmyRemove: TButton;
    LabelArmyName: TLabel;
    EditArmyName: TEdit;
    ButtonStackEdit: TButton;
    ListBoxInArmy: TListBox;
    ListBoxOutArmy: TListBox;
    LabelInArmy: TLabel;
    LabelOutArmy: TLabel;
    ButtonInArmy: TButton;
    ButtonOutArmy: TButton;
    LabelArmyDirection: TLabel;
    EditArmyDirection: TEdit;
    ButtonArmyDirection: TButton;
    LabelArmyRectangle: TLabel;
    EditArmyRectangleA: TEdit;
    ButtonArmyRectangleA: TButton;
    EditArmyRectangleB: TEdit;
    ButtonArmyRectangleB: TButton;
    EditArmyRectangleC: TEdit;
    ButtonArmyRectangleC: TButton;
    EditArmyRectangleD: TEdit;
    ButtonArmyRectangleD: TButton;
    ButtonExport: TButton;
    ButtonImport: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    procedure ButtonArmyAddClick(Sender: TObject);
    procedure ButtonArmyRemoveClick(Sender: TObject);
    procedure EditArmyNameChange(Sender: TObject);
    procedure ButtonStackEditClick(Sender: TObject);
    procedure ListBoxArmiesListClick(Sender: TObject);
    procedure ButtonInArmyClick(Sender: TObject);
    procedure ButtonOutArmyClick(Sender: TObject);
    procedure ButtonArmyDirectionClick(Sender: TObject);
    procedure ButtonArmyRectangleAClick(Sender: TObject);
    procedure ButtonArmyRectangleBClick(Sender: TObject);
    procedure ButtonArmyRectangleCClick(Sender: TObject);
    procedure ButtonArmyRectangleDClick(Sender: TObject);
    procedure ButtonExportClick(Sender: TObject);
    procedure ButtonImportClick(Sender: TObject);
    procedure ListBoxArmiesListDblClick(Sender: TObject);
  private
    FArmies: TXArmies;
    procedure SetArmies(Value: TXArmies);
    procedure ArmyEnable;
    procedure ArmyDisable;
    procedure ArmiesListRefresh;
    procedure GroupListsRefresh;
  public
    property Armies: TXArmies read FArmies write SetArmies;
  end;

var
  vFormArmy: TFormArmy;

function FormArmy: TFormArmy;
procedure ReleaseFormArmy;

implementation

uses
  XGroup, frmAIXVarsEditor, OSWVectorTypes, FVectorEditor, OSWGeometry;

{$R *.dfm}

function FormArmy: TFormArmy;
begin
  if not Assigned(vFormArmy) then
    vFormArmy := TFormArmy.Create(nil);
  Result := vFormArmy;
end;

procedure ReleaseFormArmy;
begin
  if Assigned(vFormArmy) then
  begin
    vFormArmy.Free;
    vFormArmy := nil;
  end;
end;

procedure TFormArmy.SetArmies(Value: TXArmies);
begin
  if Assigned(Value) then
  begin
    FArmies := Value;
    ArmyDisable;
    ArmiesListRefresh;
  end;
end;

procedure TFormArmy.ArmyEnable;
begin
  LabelArmyName.Enabled := True;
  EditArmyName.Enabled := True;
  EditArmyName.OnChange := nil;
  EditArmyName.Text := FArmies.Army[ListBoxArmiesList.ItemIndex].Name;
  EditArmyName.OnChange := EditArmyNameChange;
  LabelInArmy.Enabled := True;
  ListBoxInArmy.Enabled := True;
  LabelOutArmy.Enabled := True;
  ListBoxOutArmy.Enabled := True;
  LabelArmyDirection.Enabled := True;
  EditArmyDirection.Enabled := True;
  EditArmyDirection.Text := FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Direction[0]) + '    ' +
    FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Direction[1]) + '    ' +
      FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Direction[2]);
  ButtonArmyDirection.Enabled := True;
  LabelArmyRectangle.Enabled := True;
  EditArmyRectangleA.Text := FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[0][0]) + '    ' +
    FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[0][1]) + '    ' +
      FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[0][2]);
  ButtonArmyRectangleA.Enabled := True;
  EditArmyRectangleB.Text := FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[1][0]) + '    ' +
    FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[1][1]) + '    ' +
      FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[1][2]);
  ButtonArmyRectangleB.Enabled := True;
  EditArmyRectangleC.Text := FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[2][0]) + '    ' +
    FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[2][1]) + '    ' +
      FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[2][2]);
  ButtonArmyRectangleC.Enabled := True;
  EditArmyRectangleD.Text := FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[3][0]) + '    ' +
    FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[3][1]) + '    ' +
      FloatToStr(FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[3][2]);
  ButtonArmyRectangleD.Enabled := True;
  GroupListsRefresh;
  ButtonStackEdit.Enabled := True;
  ButtonInArmy.Enabled := True;
  ButtonOutArmy.Enabled := True;
end;

procedure TFormArmy.ArmyDisable;
begin
  LabelArmyName.Enabled := False;
  EditArmyName.Enabled := False;
  EditArmyName.OnChange := nil;
  EditArmyName.Text := '';
  EditArmyName.OnChange := EditArmyNameChange;
  LabelInArmy.Enabled := False;
  ListBoxInArmy.Enabled := False;
  LabelOutArmy.Enabled := False;
  ListBoxOutArmy.Enabled := False;
  LabelArmyDirection.Enabled := False;
  EditArmyDirection.Enabled := False;
  EditArmyDirection.Text := '';
  ButtonArmyDirection.Enabled := False;
  LabelArmyRectangle.Enabled := False;
  EditArmyRectangleA.Text := '';
  ButtonArmyRectangleA.Enabled := False;
  EditArmyRectangleB.Text := '';
  ButtonArmyRectangleB.Enabled := False;
  EditArmyRectangleC.Text := '';
  ButtonArmyRectangleC.Enabled := False;
  EditArmyRectangleD.Text := '';
  ButtonArmyRectangleD.Enabled := False;
  ListBoxInArmy.Clear;
  ListBoxOutArmy.Clear;
  ButtonStackEdit.Enabled := False;
  ButtonInArmy.Enabled := False;
  ButtonOutArmy.Enabled := False;
end;

procedure TFormArmy.ArmiesListRefresh;
var
  I: Integer;
begin
  if Assigned(FArmies) then
  begin
    ListBoxArmiesList.Clear;
    for I := 0 to FArmies.Count - 1 do
      ListBoxArmiesList.Items.Add(FArmies.Army[I].Name);
  end;
end;

procedure TFormArmy.GroupListsRefresh;
var
  I: Integer;
begin
  ListBoxInArmy.Clear;
  for I := 0 to FArmies.Army[ListBoxArmiesList.ItemIndex].Groups.Count - 1 do
    ListBoxInArmy.Items.Add(TXGroup(FArmies.Army[ListBoxArmiesList.ItemIndex].Groups[I]).Name);
  ListBoxOutArmy.Clear;
  for I := 0 to FArmies.Player.Groups.Count - 1 do
    if ListBoxInArmy.Items.IndexOf(FArmies.Player.Groups[I].Name) < 0 then
      ListBoxOutArmy.Items.Add(FArmies.Player.Groups[I].Name);
end;

procedure TFormArmy.ButtonArmyAddClick(Sender: TObject);
var
  S: string;
begin
  if Assigned(FArmies) then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FArmies.Add;
      FArmies.Army[FArmies.Count - 1].Name := S;
      ArmiesListRefresh;
    end;
  end;
end;

procedure TFormArmy.ButtonArmyRemoveClick(Sender: TObject);
begin
  if Assigned(FArmies) then
  begin
    FArmies.Delete(ListBoxArmiesList.ItemIndex);
    ArmiesListRefresh;
    ArmyDisable;
  end;
end;

procedure TFormArmy.EditArmyNameChange(Sender: TObject);
begin
  if Assigned(FArmies) then
  begin
    FArmies.Army[ListBoxArmiesList.ItemIndex].Name := EditArmyName.Text;
    ListBoxArmiesList.Items[ListBoxArmiesList.ItemIndex] := EditArmyName.Text;
  end;
end;

procedure TFormArmy.ButtonStackEditClick(Sender: TObject);
begin
  if Assigned(FArmies) then
  begin
    AIXVarsEditor.Variables := FArmies.Army[ListBoxArmiesList.ItemIndex].StateMachines;
    AIXVarsEditor.Show;
  end;
end;

procedure TFormArmy.ListBoxArmiesListClick(Sender: TObject);
begin
  if Assigned(FArmies) and (ListBoxArmiesList.ItemIndex >= 0) and
    (ListBoxArmiesList.ItemIndex < ListBoxArmiesList.Count) then
    ArmyEnable;
end;

procedure TFormArmy.ButtonInArmyClick(Sender: TObject);
var
  I: Integer;
  GroupName: string;
begin
  for I := 0 to ListBoxOutArmy.Count - 1 do
    if ListBoxOutArmy.Selected[I] then
    begin
      GroupName := ListBoxOutArmy.Items[I];
      FArmies.Army[ListBoxArmiesList.ItemIndex].Groups.Add(FArmies.Player.Groups.GroupByName[GroupName]);
    end;
  GroupListsRefresh;
end;

procedure TFormArmy.ButtonOutArmyClick(Sender: TObject);
var
  I: Integer;
begin
  for I := ListBoxInArmy.Count - 1 downto 0 do
    if ListBoxInArmy.Selected[I] then
      FArmies.Army[ListBoxArmiesList.ItemIndex].Groups.Delete(I);
  GroupListsRefresh;
end;

procedure TFormArmy.ButtonArmyDirectionClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
begin
  X := FArmies.Army[ListBoxArmiesList.ItemIndex].Direction[0];
  Y := FArmies.Army[ListBoxArmiesList.ItemIndex].Direction[1];
  Z := FArmies.Army[ListBoxArmiesList.ItemIndex].Direction[2];
  if VectorEditorForm.Execute(X, Y, Z) then
  begin
    MakeVector(V, X, Y, Z);
    FArmies.Army[ListBoxArmiesList.ItemIndex].Direction := V;
    EditArmyDirection.Text := FloatToStr(V[0]) + '    ' + FloatToStr(V[1]) + '    ' + FloatToStr(V[2]);
  end;
end;

procedure TFormArmy.ButtonArmyRectangleAClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
  Rect: TXQuadrangle;
begin
  X := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[0][0];
  Y := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[0][1];
  Z := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[0][2];
  if VectorEditorForm.Execute(X, Y, Z) then
  begin
    MakeVector(V, X, Y, Z);
    Rect := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle;
    Rect[0] := V;
    FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle := Rect;
    EditArmyRectangleA.Text := FloatToStr(V[0]) + '    ' + FloatToStr(V[1]) + '    ' + FloatToStr(V[2]);
  end;
end;

procedure TFormArmy.ButtonArmyRectangleBClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
  Rect: TXQuadrangle;
begin
  X := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[1][0];
  Y := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[1][1];
  Z := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[1][2];
  if VectorEditorForm.Execute(X, Y, Z) then
  begin
    MakeVector(V, X, Y, Z);
    Rect := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle;
    Rect[1] := V;
    FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle := Rect;
    EditArmyRectangleB.Text := FloatToStr(V[0]) + '    ' + FloatToStr(V[1]) + '    ' + FloatToStr(V[2]);
  end;
end;

procedure TFormArmy.ButtonArmyRectangleCClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
  Rect: TXQuadrangle;
begin
  X := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[2][0];
  Y := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[2][1];
  Z := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[2][2];
  if VectorEditorForm.Execute(X, Y, Z) then
  begin
    MakeVector(V, X, Y, Z);
    Rect := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle;
    Rect[2] := V;
    FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle := Rect;
    EditArmyRectangleC.Text := FloatToStr(V[0]) + '    ' + FloatToStr(V[1]) + '    ' + FloatToStr(V[2]);
  end;
end;

procedure TFormArmy.ButtonArmyRectangleDClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
  Rect: TXQuadrangle;
begin
  X := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[3][0];
  Y := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[3][1];
  Z := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle[3][2];
  if VectorEditorForm.Execute(X, Y, Z) then
  begin
    MakeVector(V, X, Y, Z);
    Rect := FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle;
    Rect[3] := V;
    FArmies.Army[ListBoxArmiesList.ItemIndex].Rectangle := Rect;
    EditArmyRectangleD.Text := FloatToStr(V[0]) + '    ' + FloatToStr(V[1]) + '    ' + FloatToStr(V[2]);
  end;
end;

procedure TFormArmy.ListBoxArmiesListDblClick(Sender: TObject);
begin
  if Assigned(FArmies) then
  begin
    AIXVarsEditor.Variables := FArmies.Army[ListBoxArmiesList.ItemIndex].StateMachines;
    AIXVarsEditor.Show;
  end;
end;

procedure TFormArmy.ButtonExportClick(Sender: TObject);
begin
  if Assigned(FArmies) and SaveDialog.Execute then
    FArmies.SaveToBinFile(SaveDialog.FileName);
end;

procedure TFormArmy.ButtonImportClick(Sender: TObject);
begin
  if Assigned(FArmies) and OpenDialog.Execute then
  begin
    FArmies.LoadFromBinFile(OpenDialog.FileName);
    Armies := FArmies;
  end;
end;

initialization

finalization
  ReleaseFormArmy;

end.
