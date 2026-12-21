unit frmAIXArgsEditor;
{$I oc3.inc}

{ The AIX arguments viewer of the script tools (native unit frmAIXArgsEditor, code 0x8C0D48..0x8C1347; class
  TAIXArgsEditor, VMT 0x8C0B30). Published components in native field-table order (+2F8..+304), then the edited
  argument block (+308). Form layout: frmAIXArgsEditor.lfm (from the game's form resource). Bodies from the game
  disassembly. }

interface

uses
  Classes, SysUtils, Controls, Forms, StdCtrls, ExtCtrls, Grids, Dialogs,
  XStateMachine;

type
  TAIXArgsEditor = class(TForm)
    StringGrid: TStringGrid;                     { 2F8 }
    PanelControls: TPanel;                       { 2FC }
    ButtonRefresh: TButton;                      { 300 }
    ButtonWatcher: TButton;                      { 304 }
    procedure ButtonRefreshClick(Sender: TObject);
    procedure StringGridDblClick(Sender: TObject);
  public
    FArgs: TXStateMachineArgs;                   { 308 }
    procedure Sub_008C0D88(AArgs: TXStateMachineArgs);   { show the arguments of AArgs }
    procedure Sub_008C0DCC;                              { fill the grid }
  end;

{ the editor instance, created on first use (0x8C0D48) }
function Sub_008C0D48: TAIXArgsEditor;
{ frees the editor instance (0x8C0D6C) }
procedure Sub_008C0D6C;

implementation

uses
  dsBase, OSWSerializer, XDMScript, frmMemoEditor, D7FloatStr;

{$R *.lfm}

var
  G009059A0: TAIXArgsEditor;

{ 0x8C0D48 }
function Sub_008C0D48: TAIXArgsEditor;
begin
  if G009059A0 = nil then
    G009059A0 := TAIXArgsEditor.Create(nil);
  Result := G009059A0;
end;

{ 0x8C0D6C }
procedure Sub_008C0D6C;
begin
  if G009059A0 <> nil then
  begin
    G009059A0.Free;
    G009059A0 := nil;
  end;
end;

{ 0x8C0D88 }
procedure TAIXArgsEditor.Sub_008C0D88(AArgs: TXStateMachineArgs);
begin
  Caption := 'AIX Arguments Editor';
  FArgs := AArgs;
  Sub_008C0DCC;
end;

{ 0x8C0DCC. Val keeps its previous text for type kinds 0 and above 7, as in the original. }
procedure TAIXArgsEditor.Sub_008C0DCC;
var
  I, N: Integer;
  Info: TXArgInfo;
  T: TDSTypeBase;
  Data: Pointer;
  Key, TypeN, SizeS, Val: AnsiString;
begin
  if FArgs <> nil then
    StringGrid.RowCount := FArgs.Sub_00866CF0 + 1
  else
    StringGrid.RowCount := 1;
  StringGrid.Cells[0, 0] := '';
  StringGrid.Cells[1, 0] := 'key';
  StringGrid.Cells[2, 0] := 'type (size)';
  StringGrid.Cells[3, 0] := 'value (address)';
  if FArgs = nil then
    Exit;
  Val := '';
  N := FArgs.Sub_00866CF0;
  for I := 0 to N - 1 do
  begin
    Info := FArgs.Sub_00866D3C(I);
    T := TDSTypeBase(FArgs.Sub_00866E6C(I));
    if T <> nil then
    begin
      Key := Info.FKey;
      TypeN := T.FName;
      SizeS := IntToStr(T.Sub_0051FBD0);
      Data := FArgs.Sub_00866B98(I);
      if Data <> nil then
        case T.FKind of
          1: Val := IntToStr(Integer(PtrInt(Data)));
          2: if T.Sub_0051FBD0 = 1 then
               Val := IntToStr(PByte(Data)^)
             else if T.Sub_0051FBD0 = 2 then
               Val := IntToStr(PSmallInt(Data)^)
             else
               Val := IntToStr(PInteger(Data)^);
          3: Val := D7FloatToStr(PSingle(Data)^);
          4: Val := PAnsiString(Data)^;
          5: Val := BoolToStr(PBoolean(Data)^, False);
          6, 7: Val := T.Sub_0051FB9C + ' (' + IntToStr(Integer(PtrInt(Data))) + ')';
        end
      else
        Val := '<null>';
    end
    else
    begin
      Key := Info.FKey;
      TypeN := '<undeclared>';
      SizeS := IntToStr(Info.FSize);
      Data := FArgs.Sub_00866B98(I);
      if Data <> nil then
        Val := IntToStr(PInteger(Data)^)
      else
        Val := '<null>';
    end;
    StringGrid.Cells[0, I + 1] := IntToStr(I);
    StringGrid.Cells[1, I + 1] := Key;
    StringGrid.Cells[2, I + 1] := TypeN + ' (' + SizeS + ')';
    StringGrid.Cells[3, I + 1] := Val;
  end;
end;

{ 0x8C11E4 }
procedure TAIXArgsEditor.ButtonRefreshClick(Sender: TObject);
begin
  Sub_008C0DCC;
end;

{ 0x8C11EC }
procedure TAIXArgsEditor.StringGridDblClick(Sender: TObject);
var
  Row: Integer;
  T: TDSTypeBase;
  Data: Pointer;
  P: TOSWParserEx;
  S: TStringStream;
  N: TOSWParserStruct;
begin
  Row := StringGrid.Row - 1;
  if (FArgs <> nil) and (Row >= 0) and (Row < FArgs.Sub_00866CF0) then
  begin
    T := TDSTypeBase(FArgs.Sub_00866E6C(Row));
    Data := FArgs.Sub_00866B98(Row);
    if (T <> nil) and (Data <> nil) then
    begin
      P := TOSWParserEx.Create;
      N := P.Sub_00899DBC(nil, '', '', '');
      XDMScript.Sub_00705944.Sub_0070A2BC(N, '', T, Data, True, False);
      S := TStringStream.Create('');
      P.Sub_00899ADC(S);
      frmMemoEditor.Sub_0089ED84.Sub_0089EDDC(S.DataString);
      frmMemoEditor.Sub_0089ED84.OnApply := nil;
      frmMemoEditor.Sub_0089ED84.Show;
      P.Free;
      S.Free;
    end
    else
      ShowMessage('<undeclared>');
  end
  else
    ShowMessage('<undeclared>');
end;

initialization
  { 0x8C1340: unit init counter only }

finalization
  { 0x8C1308 }
  Sub_008C0D6C;

end.
