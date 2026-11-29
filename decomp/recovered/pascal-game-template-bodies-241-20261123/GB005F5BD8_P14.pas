unit GB005F5BD8_P14;
{ XGuiComboBox.TXGuiListBox: WideString sibling of the accepted 005F5B08 (AnsiString). For an index
  inside the list it stores the text and the object: through the WideString list methods when the
  box is in Unicode mode, otherwise through TStrings.Insert (the WideString argument converted to a
  temporary AnsiString) and Objects[]; afterwards the scroll bar is shown when the items no longer fit. }
interface
uses Classes;
type
  { the box's WideString item list (WideString plus object per entry, items in a TList) }
  TXWideStrings = class(TObject)
  private
    FList: TList;
  public
    procedure dep_0053E594(Index: Integer; const S: WideString);      { Put, appends past the end }
    procedure dep_0053E668(Index: Integer; AObject: TObject);         { PutObject }
  end;
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(Sender: TObject); virtual;
  end;
  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure NotifyChange(Sender: TObject); virtual;
  end;
  { first virtual method introduced by TOSWBaseSceneObject (VMT slot 38h) }
  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  public
    procedure SetVisible(Value: Boolean); virtual;
  end;
  TXGuiListBox = class(TObject)
  private
    FInherited: array[4..$26F] of Byte;   { TOSWBaseGuiControl fields }
    FItems: TStrings;                      { a TStringList, or TXWideStrings in Unicode mode }
    FVisibleItems: Integer;
    F278, F27C: Integer;
    F280: Integer;
    F284, F288, F28C, F290: Integer;
    F294: Integer;
    F298, F29C, F2A0, F2A4: Integer;
    FScrollBar: TOSWBaseSceneObject;      { TXGuiVScroll }
    F2AC, F2B0: Integer;
    FUnicode: Boolean;
  public
    function dep_005F5AE4: Integer;        { item count }
    procedure InsertItemW(const S: WideString; AObject: TObject; Index: Integer);
  end;
implementation
procedure TXWideStrings.dep_0053E594(Index: Integer; const S: WideString); begin end;
procedure TXWideStrings.dep_0053E668(Index: Integer; AObject: TObject); begin end;
procedure TOSWCadenceAbleComponent.DoProgress(Sender: TObject); begin end;
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); begin end;
procedure TOSWBaseSceneObject.SetVisible(Value: Boolean); begin end;
function TXGuiListBox.dep_005F5AE4: Integer; begin Result := 0; end;
procedure TXGuiListBox.InsertItemW(const S: WideString; AObject: TObject; Index: Integer);
begin
  if (Index <= dep_005F5AE4) and (Index >= 0) then
  begin
    if FUnicode then
    begin
      TXWideStrings(FItems).dep_0053E594(Index, S);
      TXWideStrings(FItems).dep_0053E668(Index, AObject);
    end
    else
    begin
      FItems.Insert(Index, S);
      FItems.Objects[Index] := AObject;
    end;
    FScrollBar.SetVisible(dep_005F5AE4 > FVisibleItems);
  end;
end;
end.
