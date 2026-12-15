unit frmScriptFieldsList;

interface

uses Classes, Controls, dsBase, ExtCtrls, Forms, StdCtrls;

type
  TOnSelTextEvent = procedure(s, hint: AnsiString) of object; // @size $08

  TFrmScriptFields = class(TForm) // @size $310
  published
    lbAllFields: TListBox; // @offset $2F8
    PanelEditField: TPanel; // @offset $2FC
    EditFieldsText: TEdit; // @offset $300
    procedure EditFieldsTextChange(Sender: TObject); // @addr $89FA6C
    procedure EditFieldsTextKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $89FA74
    procedure lbAllFieldsDblClick(Sender: TObject); // @addr $89FC14
    procedure FormDeactivate(Sender: TObject); // @addr $89FCA0
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $8A03F8
    procedure FormResize(Sender: TObject); // @addr $8A03FC
  public
    FScriptUnits: TDSBaseObjectList; // @offset $304
    FOnFieldSelected: TOnSelTextEvent; // @offset $308
    constructor Create(AOwner: TComponent); override; // @addr $8A0354 @slot $2C
    destructor Destroy; override; // @addr $8A03C8
    procedure RefreshScriptFields; // @addr $89FCA8
    procedure DoOnSetText(Name, Signature: AnsiString); // @addr $8A0244
    procedure HideList; // @addr $8A02B4
    procedure ShowList(Filter: AnsiString); // @addr $8A02BC
    function GetHintByName(Name: AnsiString): AnsiString; // @addr $8A041C
  end;

function FrmScriptFields: TFrmScriptFields; // @addr $89FA2C
procedure ReleaseFrmScriptFields; // @addr $89FA50

implementation

uses dsUnit, Math, SysUtils, {$IFDEF LINUX}LCLType{$ELSE}Windows{$ENDIF}, XDMScript;

{$R *.dfm}

var
  FieldsForm: TFrmScriptFields; // @addr $905448

{ @routine $89FA2C FrmScriptFields }
function FrmScriptFields: TFrmScriptFields;
begin
  if FieldsForm = nil then
    FieldsForm := TFrmScriptFields.Create(nil);
  Result := FieldsForm;
end;
{ @end $89FA2C }

{ @routine $89FA50 ReleaseFrmScriptFields }
procedure ReleaseFrmScriptFields;
begin
  if Assigned(FieldsForm) then
  begin
    FieldsForm.Free;
    FieldsForm := nil;
  end;
end;
{ @end $89FA50 }

{ @routine $89FA6C TFrmScriptFields_EditFieldsTextChange }
procedure TFrmScriptFields.EditFieldsTextChange(Sender: TObject);
begin
  RefreshScriptFields;
end;
{ @end $89FA6C }

{ @routine $89FA74 TFrmScriptFields_EditFieldsTextKeyDown }
procedure TFrmScriptFields.EditFieldsTextKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  Field: TDSBaseObject;
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
    if lbAllFields.ItemIndex >= 0 then
    begin
      Field := TDSBaseObject(lbAllFields.Items.Objects[lbAllFields.ItemIndex]);
      if Assigned(Field) then DoOnSetText(Field.Name, Field.ToString);
    end;
    HideList;
  end
  else if Key = VK_ESCAPE then
  begin
    Key := 0;
    HideList;
  end
  else if Key = VK_UP then
  begin
    if lbAllFields.ItemIndex > 0 then
      lbAllFields.ItemIndex := lbAllFields.ItemIndex - 1
    else
      lbAllFields.ItemIndex := Max(lbAllFields.Items.Count - 1, lbAllFields.ItemIndex);
    Key := 0;
  end
  else if Key = VK_DOWN then
  begin
    if lbAllFields.ItemIndex < lbAllFields.Items.Count - 1 then
      lbAllFields.ItemIndex := lbAllFields.ItemIndex + 1
    else
      lbAllFields.ItemIndex := Min(lbAllFields.Items.Count - 1, 0);
    Key := 0;
  end;
end;
{ @end $89FA74 }

{ @routine $89FC14 TFrmScriptFields_lbAllFieldsDblClick }
procedure TFrmScriptFields.lbAllFieldsDblClick(Sender: TObject);
var
  Field: TDSBaseObject;
begin
  if lbAllFields.ItemIndex >= 0 then
  begin
    Field := TDSBaseObject(lbAllFields.Items.Objects[lbAllFields.ItemIndex]);
    if Assigned(Field) then
    begin
      DoOnSetText(Field.Name, Field.ToString);
      HideList;
    end;
  end;
end;
{ @end $89FC14 }

{ @routine $89FCA0 TFrmScriptFields_FormDeactivate }
procedure TFrmScriptFields.FormDeactivate(Sender: TObject);
begin
  HideList;
end;
{ @end $89FCA0 }

{ @routine $89FCA8 TFrmScriptFields_RefreshScriptFields }
procedure TFrmScriptFields.RefreshScriptFields;
var
  Filter: AnsiString;
  SelectedIndex, UnitIndex: Integer;
  OldFilter: AnsiString;
  SelectionLength, SelectionStart, FieldIndex, Count: Integer;
  ScriptUnit: TDSUnit;
begin
  EditFieldsText.OnChange := nil;
  Count := 0;
  for UnitIndex := 0 to FScriptUnits.Count - 1 do
  begin
    Count := Count + TDSTypeBase(FScriptUnits.Get(UnitIndex)).GetFuncCount;
    Count := Count + TDSTypeBase(FScriptUnits.Get(UnitIndex)).GetConstantCount;
    Count := Count + TDSUnit(FScriptUnits.Get(UnitIndex)).GetVariablesCount;
  end;
  OldFilter := EditFieldsText.Text;
  SelectionLength := EditFieldsText.SelLength;
  SelectionStart := EditFieldsText.SelStart;
  lbAllFields.Items.Capacity := Count;
  lbAllFields.Items.BeginUpdate;
  lbAllFields.Clear;
  SelectedIndex := -1;
  Filter := LowerCase(Trim(OldFilter));
  for UnitIndex := 0 to FScriptUnits.Count - 1 do
  begin
    ScriptUnit := TDSUnit(FScriptUnits.Get(UnitIndex));
    lbAllFields.AddItem('---- ' + ScriptUnit.Name + ' ----', nil);
    lbAllFields.AddItem('---- Function ----', nil);
    for FieldIndex := 0 to ScriptUnit.GetFuncCount - 1 do
    begin
      if Filter <> '' then
      begin
        if Pos(Filter, LowerCase(ScriptUnit.GetFuncByIndex(FieldIndex).Name)) <= 0 then Continue;
        if SelectedIndex = -1 then SelectedIndex := lbAllFields.Items.Count;
      end;
      lbAllFields.AddItem(ScriptUnit.GetFuncByIndex(FieldIndex).ToString, ScriptUnit.GetFuncByIndex(FieldIndex));
    end;
    lbAllFields.AddItem('---- Constants ----', nil);
    for FieldIndex := 0 to ScriptUnit.GetConstantCount - 1 do
    begin
      if Filter <> '' then
      begin
        if Pos(Filter, LowerCase(ScriptUnit.GetConstantByIndex(FieldIndex).Name)) <= 0 then Continue;
        if SelectedIndex = -1 then SelectedIndex := lbAllFields.Items.Count;
      end;
      lbAllFields.AddItem(ScriptUnit.GetConstantByIndex(FieldIndex).ToString, ScriptUnit.GetConstantByIndex(FieldIndex));
    end;
    lbAllFields.AddItem('---- Variables ----', nil);
    for FieldIndex := 0 to ScriptUnit.GetVariablesCount - 1 do
    begin
      if Filter <> '' then
      begin
        if Pos(Filter, LowerCase(ScriptUnit.GetVariableByIndex(FieldIndex).Name)) <= 0 then Continue;
        if SelectedIndex = -1 then SelectedIndex := lbAllFields.Items.Count;
      end;
      lbAllFields.AddItem(ScriptUnit.GetVariableByIndex(FieldIndex).ToString, ScriptUnit.GetVariableByIndex(FieldIndex));
    end;
    lbAllFields.AddItem('---- Types ----', nil);
    for FieldIndex := 0 to ScriptUnit.GetTypeCount - 1 do
    begin
      if Filter <> '' then
      begin
        if Pos(Filter, LowerCase(ScriptUnit.GetTypeByIndex(FieldIndex).Name)) <= 0 then Continue;
        if SelectedIndex = -1 then SelectedIndex := lbAllFields.Items.Count;
      end;
      lbAllFields.AddItem(ScriptUnit.GetTypeByIndex(FieldIndex).ToString, ScriptUnit.GetTypeByIndex(FieldIndex));
    end;
  end;
  lbAllFields.ItemIndex := SelectedIndex;
  EditFieldsText.Text := OldFilter;
  EditFieldsText.SelStart := SelectionStart;
  EditFieldsText.SelLength := SelectionLength;
  lbAllFields.Items.EndUpdate;
  EditFieldsText.OnChange := EditFieldsTextChange;
end;
{ @end $89FCA8 }

{ @routine $8A0244 TFrmScriptFields_DoOnSetText }
procedure TFrmScriptFields.DoOnSetText(Name, Signature: AnsiString);
begin
  if Assigned(FOnFieldSelected) then FOnFieldSelected(Name, Signature);
end;
{ @end $8A0244 }

{ @routine $8A02B4 TFrmScriptFields_HideList }
procedure TFrmScriptFields.HideList;
begin
  Visible := False;
end;
{ @end $8A02B4 }

{ @routine $8A02BC TFrmScriptFields_ShowList }
procedure TFrmScriptFields.ShowList(Filter: AnsiString);
begin
  Visible := True;
  BringToFront;
  SetFocus;
  EditFieldsText.OnChange := nil;
  EditFieldsText.Text := Filter;
  EditFieldsText.SetFocus;
  EditFieldsText.SelectAll;
  RefreshScriptFields;
end;
{ @end $8A02BC }

{ @routine $8A0354 TFrmScriptFields_Create }
constructor TFrmScriptFields.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FOnFieldSelected := nil;
  FScriptUnits := TDSBaseObjectList.Create(nil, True);
  FScriptUnits.Add(DMScript);
end;
{ @end $8A0354 }

{ @routine $8A03C8 TFrmScriptFields_Destroy }
destructor TFrmScriptFields.Destroy;
begin
  FScriptUnits.Free;
  inherited Destroy;
end;
{ @end $8A03C8 }

{ @routine $8A03F8 TFrmScriptFields_FormClose }
procedure TFrmScriptFields.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caHide;
end;
{ @end $8A03F8 }

{ @routine $8A03FC TFrmScriptFields_FormResize }
procedure TFrmScriptFields.FormResize(Sender: TObject);
begin
  EditFieldsText.Width := PanelEditField.ClientWidth;
end;
{ @end $8A03FC }

{ @routine $8A041C TFrmScriptFields_GetHintByName }
function TFrmScriptFields.GetHintByName(Name: AnsiString): AnsiString;
var
  UnitIndex, FieldIndex, FunctionCount: Integer;
  ScriptUnit: TDSUnit;
begin
  FunctionCount := 0;
  for UnitIndex := 0 to FScriptUnits.Count - 1 do
    FunctionCount := FunctionCount + TDSTypeBase(FScriptUnits.Get(UnitIndex)).GetFuncCount;
  Result := '';
  Name := Trim(Name);
  if Name <> '' then
    for UnitIndex := 0 to FScriptUnits.Count - 1 do
    begin
      ScriptUnit := TDSUnit(FScriptUnits.Get(UnitIndex));
      for FieldIndex := 0 to ScriptUnit.GetFuncCount - 1 do
        if SameText(Name, ScriptUnit.GetFuncByIndex(FieldIndex).Name) then
        begin
          Result := ScriptUnit.GetFuncByIndex(FieldIndex).ToString;
          Exit;
        end;
    end;
end;
{ @end $8A041C }

// @unit-initialization $8A0584
// @unit-finalization $8A054C
initialization
finalization
  ReleaseFrmScriptFields;

end.
