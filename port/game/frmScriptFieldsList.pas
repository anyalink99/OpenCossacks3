unit frmScriptFieldsList;
{$I oc3.inc}

{ The script field list form (native class TFrmScriptFields, RTTI unit frmScriptFieldsList, instance size $310),
  ported to the LCL. Published fields and methods as in the native field/method tables. The game streams the form
  from its DFM resource; here the same components and property values (read from that resource) are created in
  code, because the LCL cannot stream the Delphi DFM. }

interface

uses Classes, SysUtils, Controls, StdCtrls, ExtCtrls, Forms, Graphics, OSWPersistentClasses, dsBase;

type
  TFieldSelectedEvent = procedure(S1, S2: AnsiString) of object;

  TFrmScriptFields = class(TForm)
    lbAllFields: TListBox;                    { 2F8 }
    PanelEditField: TPanel;                   { 2FC }
    EditFieldsText: TEdit;                    { 300 }
    procedure EditFieldsTextChange(Sender: TObject);
    procedure EditFieldsTextKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure lbAllFieldsDblClick(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
  public
    FField304: TDSBaseObjectList;             { 304: the script units listed }
    FField308: TFieldSelectedEvent;           { 308: called with (name, description) of the chosen field }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    { fills the list from the script units, filtered by the edit text (0x89FCA8) }
    procedure Sub_0089FCA8;
    { calls FField308 (0x8A0244) }
    procedure Sub_008A0244(const S1, S2: AnsiString);
    { hides the form (0x8A02B4) }
    procedure Sub_008A02B4;
    { shows the form with filter text S (0x8A02BC) }
    procedure Sub_008A02BC(const S: AnsiString);
    { description of the function named S, '' if none (0x8A041C) }
    function Sub_008A041C(const S: AnsiString): AnsiString;
  end;

{ the form instance, created on first use (0x89FA2C) }
function Sub_0089FA2C: TFrmScriptFields;
{ frees the form instance (0x89FA50) }
procedure Sub_0089FA50;

implementation

uses Math, dsUnit, XDMScript;

var
  G00905448: TFrmScriptFields;

{ 0x89FA2C }
function Sub_0089FA2C: TFrmScriptFields;
begin
  if G00905448 = nil then
    G00905448 := TFrmScriptFields.Create(nil);
  Result := G00905448;
end;

{ 0x89FA50 }
procedure Sub_0089FA50;
begin
  if G00905448 <> nil then
  begin
    G00905448.Free;
    G00905448 := nil;
  end;
end;

{ TFrmScriptFields }

{ 0x8A0354 }
constructor TFrmScriptFields.Create(AOwner: TComponent);
begin
  { PORT: inherited Create streams the DFM in the game; the DFM values are applied here }
  inherited CreateNew(AOwner);
  Name := 'FrmScriptFields';
  SetBounds(300, 184, 478, 201);
  BorderIcons := [];
  BorderStyle := bsSizeToolWin;
  Caption := 'FrmScriptFields';
  Color := clBtnFace;
  Constraints.MinHeight := 150;
  Constraints.MinWidth := 300;
  Font.Color := clWindowText;
  Font.Height := -11;
  Font.Name := 'MS Sans Serif';
  Font.Style := [];
  FormStyle := fsStayOnTop;
  OnClose := FormClose;
  OnDeactivate := FormDeactivate;
  OnResize := FormResize;

  lbAllFields := TListBox.Create(Self);
  lbAllFields.Name := 'lbAllFields';
  lbAllFields.Parent := Self;
  lbAllFields.SetBounds(0, 21, 462, 142);
  lbAllFields.Align := alClient;
  lbAllFields.Color := clSilver;
  lbAllFields.ItemHeight := 13;
  lbAllFields.TabOrder := 0;
  lbAllFields.OnDblClick := lbAllFieldsDblClick;

  PanelEditField := TPanel.Create(Self);
  PanelEditField.Name := 'PanelEditField';
  PanelEditField.Parent := Self;
  PanelEditField.SetBounds(0, 0, 462, 21);
  PanelEditField.Align := alTop;
  PanelEditField.BevelOuter := bvNone;
  PanelEditField.Caption := '';
  PanelEditField.TabOrder := 1;

  EditFieldsText := TEdit.Create(Self);
  EditFieldsText.Name := 'EditFieldsText';
  EditFieldsText.Parent := PanelEditField;
  EditFieldsText.SetBounds(0, 0, 420, 21);
  EditFieldsText.Color := clSilver;
  EditFieldsText.TabOrder := 0;
  EditFieldsText.Text := 'EditFieldsText';
  EditFieldsText.OnChange := EditFieldsTextChange;
  EditFieldsText.OnKeyDown := EditFieldsTextKeyDown;

  FField308 := nil;
  FField304 := TDSBaseObjectList.Create(nil, True);
  FField304.Sub_0089DD90(XDMScript.Sub_00705944);
end;

{ 0x8A03C8 }
destructor TFrmScriptFields.Destroy;
begin
  FField304.Free;
  inherited Destroy;
end;

{ 0x89FA6C }
procedure TFrmScriptFields.EditFieldsTextChange(Sender: TObject);
begin
  Sub_0089FCA8;
end;

{ 0x89FA74 }
procedure TFrmScriptFields.EditFieldsTextKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  Item: TDSBaseObject;
  Description: AnsiString;
begin
  if Key = 13 then
  begin
    Key := 0;
    if lbAllFields.ItemIndex >= 0 then
    begin
      Item := TDSBaseObject(lbAllFields.Items.Objects[lbAllFields.ItemIndex]);
      if Item <> nil then
      begin
        Description := Item.Sub_0051FB9C;
        Sub_008A0244(Item.Name, Description);
      end;
    end;
    Sub_008A02B4;
  end
  else if Key = 27 then
  begin
    Key := 0;
    Sub_008A02B4;
  end
  else if Key = 38 then
  begin
    if lbAllFields.ItemIndex > 0 then
      lbAllFields.ItemIndex := lbAllFields.ItemIndex - 1
    else
      lbAllFields.ItemIndex := Max(lbAllFields.Items.Count - 1, lbAllFields.ItemIndex);
    Key := 0;
  end
  else if Key = 40 then
  begin
    if lbAllFields.ItemIndex < lbAllFields.Items.Count - 1 then
      lbAllFields.ItemIndex := lbAllFields.ItemIndex + 1
    else
      lbAllFields.ItemIndex := Min(lbAllFields.Items.Count - 1, 0);
    Key := 0;
  end;
end;

{ 0x89FC14 }
procedure TFrmScriptFields.lbAllFieldsDblClick(Sender: TObject);
var
  Item: TDSBaseObject;
  Description: AnsiString;
begin
  if lbAllFields.ItemIndex < 0 then
    Exit;
  Item := TDSBaseObject(lbAllFields.Items.Objects[lbAllFields.ItemIndex]);
  if Item = nil then
    Exit;
  Description := Item.Sub_0051FB9C;
  Sub_008A0244(Item.Name, Description);
  Sub_008A02B4;
end;

{ 0x89FCA0 }
procedure TFrmScriptFields.FormDeactivate(Sender: TObject);
begin
  Sub_008A02B4;
end;

{ 0x89FCA8 }
procedure TFrmScriptFields.Sub_0089FCA8;
var
  Filter, Text: AnsiString;
  Idx, I, J, Total, SelStartSaved, SelLengthSaved: Integer;
  U: TDSUnit;
begin
  EditFieldsText.OnChange := nil;
  Total := 0;
  for I := 0 to FField304.Count - 1 do
  begin
    Total := Total + TDSUnit(FField304.Sub_0089DF30(I)).Sub_005200B4;
    Total := Total + TDSUnit(FField304.Sub_0089DF30(I)).Sub_005200F0;
    Total := Total + TDSUnit(FField304.Sub_0089DF30(I)).Sub_0051944C;
  end;
  Text := EditFieldsText.Text;
  SelLengthSaved := EditFieldsText.SelLength;
  SelStartSaved := EditFieldsText.SelStart;
  lbAllFields.Items.Capacity := Total;
  lbAllFields.Items.BeginUpdate;
  lbAllFields.Clear;
  Idx := -1;
  Filter := LowerCase(Trim(Text));
  for I := 0 to FField304.Count - 1 do
  begin
    U := TDSUnit(FField304.Sub_0089DF30(I));
    lbAllFields.AddItem('---- ' + U.Name + ' ----', nil);
    lbAllFields.AddItem('---- Function ----', nil);
    for J := 0 to U.Sub_005200B4 - 1 do
    begin
      if Filter <> '' then
      begin
        if Pos(Filter, LowerCase(U.Sub_0052008C(J).Name)) <= 0 then
          Continue;
        if Idx = -1 then
          Idx := lbAllFields.Items.Count;
      end;
      lbAllFields.AddItem(U.Sub_0052008C(J).Sub_0051FB9C, U.Sub_0052008C(J));
    end;
    lbAllFields.AddItem('---- Constants ----', nil);
    for J := 0 to U.Sub_005200F0 - 1 do
    begin
      if Filter <> '' then
      begin
        if Pos(Filter, LowerCase(U.Sub_005200C8(J).Name)) <= 0 then
          Continue;
        if Idx = -1 then
          Idx := lbAllFields.Items.Count;
      end;
      lbAllFields.AddItem(U.Sub_005200C8(J).Sub_0051FB9C, U.Sub_005200C8(J));
    end;
    lbAllFields.AddItem('---- Variables ----', nil);
    for J := 0 to U.Sub_0051944C - 1 do
    begin
      if Filter <> '' then
      begin
        if Pos(Filter, LowerCase(U.Sub_00519424(J).Name)) <= 0 then
          Continue;
        if Idx = -1 then
          Idx := lbAllFields.Items.Count;
      end;
      lbAllFields.AddItem(U.Sub_00519424(J).Sub_0051FB9C, U.Sub_00519424(J));
    end;
    lbAllFields.AddItem('---- Types ----', nil);
    for J := 0 to U.Sub_0052012C - 1 do
    begin
      if Filter <> '' then
      begin
        if Pos(Filter, LowerCase(U.Sub_00520104(J).Name)) <= 0 then
          Continue;
        if Idx = -1 then
          Idx := lbAllFields.Items.Count;
      end;
      lbAllFields.AddItem(U.Sub_00520104(J).Sub_0051FB9C, U.Sub_00520104(J));
    end;
  end;
  lbAllFields.ItemIndex := Idx;
  EditFieldsText.Text := Text;
  EditFieldsText.SelStart := SelStartSaved;
  EditFieldsText.SelLength := SelLengthSaved;
  lbAllFields.Items.EndUpdate;
  EditFieldsText.OnChange := EditFieldsTextChange;
end;

{ 0x8A0244 }
procedure TFrmScriptFields.Sub_008A0244(const S1, S2: AnsiString);
begin
  if Assigned(FField308) then
    FField308(S1, S2);
end;

{ 0x8A02B4 }
procedure TFrmScriptFields.Sub_008A02B4;
begin
  Visible := False;
end;

{ 0x8A02BC }
procedure TFrmScriptFields.Sub_008A02BC(const S: AnsiString);
begin
  Visible := True;
  BringToFront;
  SetFocus;
  EditFieldsText.OnChange := nil;
  EditFieldsText.Text := S;
  EditFieldsText.SetFocus;
  EditFieldsText.SelectAll;
  Sub_0089FCA8;
end;

{ 0x8A03F8 }
procedure TFrmScriptFields.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caHide;
end;

{ 0x8A03FC }
procedure TFrmScriptFields.FormResize(Sender: TObject);
begin
  EditFieldsText.Width := PanelEditField.ClientWidth;
end;

{ 0x8A041C. The first loop only evaluates the function counts (no effect), as in the game. }
function TFrmScriptFields.Sub_008A041C(const S: AnsiString): AnsiString;
var
  I, J: Integer;
  Key: AnsiString;
  U: TDSUnit;
begin
  for I := 0 to FField304.Count - 1 do
    TDSUnit(FField304.Sub_0089DF30(I)).Sub_005200B4;
  Result := '';
  Key := Trim(S);
  if Key <> '' then
    for I := 0 to FField304.Count - 1 do
    begin
      U := TDSUnit(FField304.Sub_0089DF30(I));
      for J := 0 to U.Sub_005200B4 - 1 do
        if SameText(Key, U.Sub_0052008C(J).Name) then
        begin
          Result := U.Sub_0052008C(J).Sub_0051FB9C;
          Exit;
        end;
    end;
end;

finalization
  Sub_0089FA50;   { 0x8A054C }

end.
