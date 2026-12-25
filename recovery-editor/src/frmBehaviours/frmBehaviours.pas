unit frmBehaviours;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, OSWScene;

type
  TFormBehaviours = class(TForm)
    ListBoxBehaviours: TListBox;
    ComboBoxBehaviours: TComboBox;
    ButtonEdit: TButton;
    ButtonDelete: TButton;
    ButtonCreate: TButton;
    procedure ListBoxBehavioursClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ButtonDeleteClick(Sender: TObject);
    procedure ButtonCreateClick(Sender: TObject);
  private
    FBehaviours: TOSWBehaviours;
    procedure SetBehaviours(const Value: TOSWBehaviours);
    function GetSelectedBehaviour: TOSWBehaviour;
    procedure SetSelectedBehaviour(const Value: TOSWBehaviour);
    procedure DoEditApply(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property Behaviours: TOSWBehaviours read FBehaviours write SetBehaviours;
    property SelectedBehaviour: TOSWBehaviour read GetSelectedBehaviour write SetSelectedBehaviour;
  end;

function FormBehaviours: TFormBehaviours;
procedure ReleaseFormBehaviours;

implementation

uses
  OSWCollection, OSWSerializer, OSWBehaviours, XBehaviours, frmMemoEditor;

{$R *.dfm}

var
  gFormBehaviours: TFormBehaviours;

function FormBehaviours: TFormBehaviours;
begin
  if gFormBehaviours = nil then
    gFormBehaviours := TFormBehaviours.Create(nil);
  Result := gFormBehaviours;
end;

procedure ReleaseFormBehaviours;
begin
  if gFormBehaviours <> nil then
  begin
    gFormBehaviours.Free;
    gFormBehaviours := nil;
  end;
end;

constructor TFormBehaviours.Create(AOwner: TComponent);
begin
  inherited;
end;

destructor TFormBehaviours.Destroy;
begin
  if Self = gFormBehaviours then
    gFormBehaviours := nil;
  inherited;
end;

procedure TFormBehaviours.SetBehaviours(const Value: TOSWBehaviours);
var
  I: Integer;
begin
  FBehaviours := Value;
  if FBehaviours <> nil then
  begin
    ListBoxBehaviours.Clear;
    ListBoxBehaviours.Enabled := True;
    for I := 0 to FBehaviours.Count - 1 do
      ListBoxBehaviours.Items.Add(FBehaviours.GetBehaviour(I).ClassName + '(' + FBehaviours.GetBehaviour(I).Name + ')');
    ComboBoxBehaviours.Clear;
    ComboBoxBehaviours.Enabled := True;
    ComboBoxBehaviours.Items.Add(TOSWBInertia.ClassName);
    ComboBoxBehaviours.Items.Add(TXRayCastBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXRotationBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXTiltBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXProgressChildrenBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXPhysicalFallBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXTurnObjectBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXTLFAnimationBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXThrowBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXTLFAnimationChildrenBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXRollBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXThrowUpBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXProgressStateMachineBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXMiniMapPrimitiveBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXConditionMachineBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXMoveRotateWaveBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXDecalTransformBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXDecalChildrenBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXDelayDestroyBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXDelayDestroyListBehaviour.ClassName);
    ComboBoxBehaviours.ItemIndex := 0;
    ButtonEdit.Enabled := False;
    ButtonDelete.Enabled := False;
    ButtonCreate.Enabled := True;
  end
  else
  begin
    ListBoxBehaviours.Clear;
    ListBoxBehaviours.Enabled := False;
    ComboBoxBehaviours.Clear;
    ComboBoxBehaviours.Enabled := False;
    ButtonEdit.Enabled := False;
    ButtonDelete.Enabled := False;
    ButtonCreate.Enabled := False;
  end;
end;

function TFormBehaviours.GetSelectedBehaviour: TOSWBehaviour;
begin
  if (FBehaviours <> nil) and (ListBoxBehaviours.ItemIndex >= 0) and
    (ListBoxBehaviours.ItemIndex < FBehaviours.Count) then
    Result := FBehaviours.GetBehaviour(ListBoxBehaviours.ItemIndex)
  else
    Result := nil;
end;

procedure TFormBehaviours.SetSelectedBehaviour(const Value: TOSWBehaviour);
var
  I: Integer;
  Found: TOSWBehaviour;
begin
  if (FBehaviours <> nil) and (Value <> nil) then
  begin
    Found := nil;
    for I := 0 to FBehaviours.Count - 1 do
      if Value = FBehaviours.GetBehaviour(I) then
      begin
        Found := FBehaviours.GetBehaviour(I);
        ListBoxBehaviours.ItemIndex := I;
        ButtonEdit.Enabled := True;
        ButtonDelete.Enabled := True;
        Break;
      end;
    if Found = nil then
      SetBehaviours(FBehaviours);
  end
  else
    SetBehaviours(FBehaviours);
end;

procedure TFormBehaviours.DoEditApply(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
  Behaviour: TOSWBehaviour;
begin
  if SelectedBehaviour <> nil then
  begin
    Stream := TStringStream.Create('');
    Stream.WriteString(MemoEditor.Text);
    Parser := TOSWParserEx.Create;
    Stream.Seek(0, soBeginning);
    Parser.LoadFromStream(Stream);
    if Parser.Count > 0 then
    begin
      Section := Parser.GetSection(0);
      SelectedBehaviour.LoadFromStruct(Section);
      Behaviour := SelectedBehaviour;
      SetBehaviours(FBehaviours);
      SelectedBehaviour := Behaviour;
    end;
    Parser.Free;
    Stream.Free;
  end;
  MemoEditor.Text := '';
  MemoEditor.OnApply := nil;
  MemoEditor.OnEnter := nil;
  MemoEditor.OnExit := nil;
  MemoEditor.Hide;
end;

procedure TFormBehaviours.ListBoxBehavioursClick(Sender: TObject);
begin
  if SelectedBehaviour <> nil then
  begin
    ButtonEdit.Enabled := True;
    ButtonDelete.Enabled := True;
  end
  else
  begin
    ButtonEdit.Enabled := False;
    ButtonDelete.Enabled := False;
  end;
end;

procedure TFormBehaviours.ButtonEditClick(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  if SelectedBehaviour <> nil then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    Section := Parser.AddSection(nil, '', '', '');
    SelectedBehaviour.SaveToStruct(Section);
    Parser.SaveToStream(Stream);
    MemoEditor.Text := Stream.DataString;
    MemoEditor.OnApply := DoEditApply;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end;
end;

procedure TFormBehaviours.ButtonDeleteClick(Sender: TObject);
begin
  if SelectedBehaviour <> nil then
  begin
    SelectedBehaviour.Destroy;
    SetBehaviours(FBehaviours);
  end;
end;

procedure TFormBehaviours.ButtonCreateClick(Sender: TObject);
var
  ItemClass: TOSWCollectionItemClass;
  Name, ItemClassName: string;
begin
  if (FBehaviours <> nil) and (ComboBoxBehaviours.ItemIndex >= 0) and
    (ComboBoxBehaviours.ItemIndex < ComboBoxBehaviours.Items.Count) then
  begin
    ItemClassName := ComboBoxBehaviours.Items[ComboBoxBehaviours.ItemIndex];
    Name := ItemClassName + IntToStr(FBehaviours.Count);
    if InputQuery('Create behaviour', 'uniq name of behaviour', Name) then
    begin
      ItemClass := FindOSWCollectionItemClass(ItemClassName);
      if (ItemClass <> nil) and ItemClass.InheritsFrom(TOSWBaseBehaviour) then
      begin
        FBehaviours.AddNew(ItemClass).Name := Name;
        SetBehaviours(FBehaviours);
      end;
    end;
  end;
end;

initialization

finalization
  ReleaseFormBehaviours;

end.
