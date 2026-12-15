unit frmAIXArgsEditor;

interface

uses Classes, ExtCtrls, Forms, Grids, StdCtrls, XStateMachine;

type
  TAIXArgsEditor = class(TForm) // @size $30C
  published
    StringGrid: TStringGrid; // @offset $2F8
    PanelControls: TPanel; // @offset $2FC
    ButtonRefresh: TButton; // @offset $300
    ButtonWatcher: TButton; // @offset $304
    procedure ButtonRefreshClick(Sender: TObject); // @addr $8C11E4
    procedure StringGridDblClick(Sender: TObject); // @addr $8C11EC
  public
    FSource: TXStateMachineArgs; // @offset $308
    procedure RefreshData; // @addr $8C0DCC
    procedure SetArguments(Source: TXStateMachineArgs); // @addr $8C0D88
  end;

var
  FAIXArgsEditor: TAIXArgsEditor; // @addr $9059A0

function AIXArgsEditor: TAIXArgsEditor; // @addr $8C0D48
procedure ReleaseAIXArgsEditor; // @addr $8C0D6C

implementation

uses SysUtils, dsBase, Dialogs, XDMScript, frmMemoEditor, OSWSerializer;

{$IFNDEF FPC}
type
  PtrInt = Integer;
{$ENDIF}

{$R *.dfm}

{ @routine $8C0D48 AIXArgsEditor }
function AIXArgsEditor: TAIXArgsEditor;
begin
  if not Assigned(FAIXArgsEditor) then
    FAIXArgsEditor := TAIXArgsEditor.Create(nil);
  Result := FAIXArgsEditor;
end;
{ @end $8C0D48 }

{ @routine $8C0D6C ReleaseAIXArgsEditor }
procedure ReleaseAIXArgsEditor;
begin
  if Assigned(FAIXArgsEditor) then
  begin
    FAIXArgsEditor.Free;
    FAIXArgsEditor := nil;
  end;
end;
{ @end $8C0D6C }

{ @routine $8C0D88 TAIXArgsEditor_SetArguments }
procedure TAIXArgsEditor.SetArguments(Source: TXStateMachineArgs);
begin
  Caption := 'AIX Arguments Editor';
  FSource := Source;
  RefreshData;
end;
{ @end $8C0D88 }

{ @routine $8C0DCC TAIXArgsEditor_RefreshData }
procedure TAIXArgsEditor.RefreshData;
var
  I: Integer;
  Value: Pointer;
  Info: TXArgInfo;
  Declared: TDSTypeBase;
  KeyText, TypeText, SizeText, ValueText: AnsiString;
begin
  if Assigned(FSource) then StringGrid.RowCount := FSource.GetInfoCount + 1
  else StringGrid.RowCount := 1;
  StringGrid.Cells[0, 0] := '';
  StringGrid.Cells[1, 0] := 'key';
  StringGrid.Cells[2, 0] := 'type (size)';
  StringGrid.Cells[3, 0] := 'value (address)';
  if Assigned(FSource) then
    for I := 0 to FSource.GetInfoCount - 1 do
    begin
      Info := FSource.GetInfoByInd(I);
      Declared := FSource.GetInfoDataTypeByInd(I);
      if Assigned(Declared) then
      begin
        KeyText := Info.Key;
        TypeText := Declared.Name;
        SizeText := IntToStr(Declared.GetSize);
        Value := FSource.GetDataByInd(I);
        if Assigned(Value) then
          case Declared.TypeKind of
            dstcPointer: ValueText := IntToStr(PtrInt(Value));
            dstcInteger: if Declared.GetSize = 1 then ValueText := IntToStr(PByte(Value)^)
               else if Declared.GetSize = 2 then ValueText := IntToStr(PSmallInt(Value)^)
               else ValueText := IntToStr(PInteger(Value)^);
            dstcFloat: ValueText := FloatToStr(PSingle(Value)^);
            dstcString: ValueText := PAnsiString(Value)^;
            dstcBoolean: ValueText := BoolToStr(PBoolean(Value)^);
            dstcArray: ValueText := Declared.ToString + ' (' + IntToStr(PtrInt(Value)) + ')';
            dstcClass: ValueText := Declared.ToString + ' (' + IntToStr(PtrInt(Value)) + ')';
          end
        else ValueText := '<null>';
      end
      else
      begin
        KeyText := Info.Key;
        TypeText := '<undeclared>';
        SizeText := IntToStr(Info.Size);
        Value := FSource.GetDataByInd(I);
        if Assigned(Value) then ValueText := IntToStr(PInteger(Value)^)
        else ValueText := '<null>';
      end;
      StringGrid.Cells[0, I + 1] := IntToStr(I);
      StringGrid.Cells[1, I + 1] := KeyText;
      StringGrid.Cells[2, I + 1] := TypeText + ' (' + SizeText + ')';
      StringGrid.Cells[3, I + 1] := ValueText;
    end;
end;
{ @end $8C0DCC }

{ @routine $8C11E4 TAIXArgsEditor_ButtonRefreshClick }
procedure TAIXArgsEditor.ButtonRefreshClick(Sender: TObject);
begin
  RefreshData;
end;
{ @end $8C11E4 }

{ @routine $8C11EC TAIXArgsEditor_StringGridDblClick }
procedure TAIXArgsEditor.StringGridDblClick(Sender: TObject);
var
  Index: Integer;
  ValueType: TDSTypeBase;
  Value: Pointer;
  Parser: TOSWParserEx;
  Stream: TStringStream;
begin
  Index := StringGrid.Row - 1;
  if (FSource <> nil) and (Index >= 0) and (Index < FSource.GetInfoCount) then
  begin
    ValueType := FSource.GetInfoDataTypeByInd(Index);
    Value := FSource.GetDataByInd(Index);
    if (ValueType <> nil) and (Value <> nil) then
    begin
      Parser := TOSWParserEx.Create;
      DMScript.VariableSaveToParser(Parser.AddSection(nil, '', '', ''), '', ValueType, PtrInt(Value), True, False);
      Stream := TStringStream.Create('');
      Parser.SaveToStream(Stream);
      MemoEditor.SetText(Stream.DataString);
      MemoEditor.FOnApply := nil;
      MemoEditor.Show;
      Parser.Free;
      Stream.Free;
    end
    else
      ShowMessage('<undeclared>');
  end
  else
    ShowMessage('<undeclared>');
end;
{ @end $8C11EC }

// @unit-initialization $8C1340
// @unit-finalization $8C1308
initialization
finalization
  ReleaseAIXArgsEditor;
end.
