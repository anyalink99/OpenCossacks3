unit XWideStrUtils;

interface

uses Classes, SysUtils;

type
  TWString = record // @size $08
    Text: WideString; // @offset $00
    Tag: TObject; // @offset $04
  end;
  PWString = ^TWString;

  TWideStrings = class(TObject) // @size $08
  public
    FList: TList; // @offset $04
    constructor Create; // @addr $53E414
    destructor Destroy; override; // @addr $53E450
    function GetString(Index: Integer): WideString; // @addr $53E4AC
    procedure PutString(Index: Integer; const Value: WideString); // @addr $53E4E8
    function IndexOfIgnoreCase(const Value: WideString): Integer; // @unbound
    function IndexOf(const Value: WideString): Integer; // @addr $53E4FC
    function Count: Integer; // @addr $53E550
    procedure Clear; // @addr $53E558
    procedure Insert(Index: Integer; const Value: WideString); // @addr $53E594
    function AddObject(const Value: WideString; Tag: TObject): Integer; // @addr $53E5C8
    function IndexOfObject(Tag: TObject): Integer; // @addr $53E624
    function GetTag(Index: Integer): TObject; // @addr $53E600
    procedure PutTag(Index: Integer; Tag: TObject); // @addr $53E668
    procedure Delete(Index: Integer); // @addr $53E694
    function Add(const Value: WideString): Integer; // @addr $53E4F0
  end;

function DefSystemCodePage: Cardinal; // @addr $53DF84
function WStringToString(const Text: WideString; CodePage: Cardinal): AnsiString; // @addr $53DF88

function WStringReplace(const Text, Search, Replacement: WideString; Flags: TReplaceFlags; WholeWords: Boolean): WideString; // @addr $53E138

function WPos(const SubText, Text: WideString): Integer; // @addr $53E000

function WCopy(const Text: WideString; Index, Count: Integer): WideString; // @addr $53E0A4

function WStrPos(Needle, Text: PWideChar): PWideChar; // @addr $53E360 @ida "unsigned short *__usercall $name@<eax>(unsigned short *Needle@<eax>, unsigned short *Text@<edx>);"
function WStrLCopy(Source, Dest: PWideChar; Count: Cardinal): PWideChar; // @addr $53E3B8 @ida "unsigned short *__usercall $name@<eax>(unsigned short *Source@<eax>, unsigned short *Dest@<edx>, unsigned int Count@<ecx>);"
function WPosEx(const SubText, Text: WideString; Start: Cardinal): Integer; // @addr $53E038
function IsWordSeparator(Ch: WideChar): Boolean; // @addr $53E120
function WideLastPChar(const Text: WideString): PWideChar; // @addr $53E3E4 @ida "unsigned short *__usercall $name@<eax>(unsigned short *Text@<eax>);"
function WideLastChar(const Text: WideString): WideChar; // @addr $53E404
implementation

uses {$IFNDEF LINUX}Windows, {$ENDIF}Math;

{ @routine $53DF84 DefSystemCodePage }
function DefSystemCodePage: Cardinal;
begin
  {$IFNDEF LINUX}
  Result := 0;
  {$ENDIF}
end;
{ @end $53DF84 }

{ @routine $53DF88 WStringToString }
function WStringToString(const Text: WideString; CodePage: Cardinal): AnsiString;
{$IFNDEF LINUX}
var
  Chars, Bytes: Integer;
{$ENDIF}
begin
  {$IFNDEF LINUX}
  if CodePage = CP_UTF8 then
    Result := UTF8Encode(Text)
  else
  begin
    Chars := Length(Text);
    Bytes := WideCharToMultiByte(CodePage, 0, PWideChar(Text), Chars, nil, 0, nil, nil);
    SetLength(Result, Bytes);
    WideCharToMultiByte(CodePage, 0, PWideChar(Text), Chars, PChar(Result), Bytes, nil, nil);
  end;
  {$ENDIF}
end;
{ @end $53DF88 }

{ @routine $53E000 WPos }
function WPos(const SubText, Text: WideString): Integer;
var
  Found: PWideChar;
begin
  Found := WStrPos(PWideChar(SubText), PWideChar(Text));
  if Found = nil then Result := 0 else Result := Found - PWideChar(Text) + 1;
end;
{ @end $53E000 }

{ @routine $53E038 WPosEx }
function WPosEx(const SubText, Text: WideString; Start: Cardinal): Integer;
var
  Found: PWideChar;
begin
  if Start >= Length(Text) then
  begin
    Result := 0;
    Exit;
  end;
  Found := WStrPos(PWideChar(SubText), PWideChar(Text) + Start - 1);
  if Found = nil then Result := 0 else Result := Found - PWideChar(Text) + 1;
end;
{ @end $53E038 }

{ @routine $53E0A4 WCopy }
function WCopy(const Text: WideString; Index, Count: Integer): WideString;
var
  Buffer: PWideChar;
begin
  if Index <= Length(Text) then
  begin
    SetLength(Result, Min(Length(Text) - Index + 1, Count));
    Buffer := WStrLCopy(PWideChar(Text) + Index - 1, PWideChar(Result), Length(Result));
  end
  else Result := EmptyWideStr;
end;
{ @end $53E0A4 }

{ @routine $53E120 IsWordSeparator }
function IsWordSeparator(Ch: WideChar): Boolean;
begin
  Result := (Ch = #0) or (Ch = #9) or (Ch = #32);
end;
{ @end $53E120 }

{ @routine $53E138 WStringReplace }
function WStringReplace(const Text, Search, Replacement: WideString; Flags: TReplaceFlags; WholeWords: Boolean): WideString;
var
  SearchText, PatternText, Remaining: WideString;
  Index: Integer;
  Before, After: WideChar;
begin
  if rfIgnoreCase in Flags then
  begin
    SearchText := WideUpperCase(Text);
    PatternText := WideUpperCase(Search);
  end
  else
  begin
    SearchText := Text;
    PatternText := Search;
  end;
  Remaining := Text;
  Result := '';
  while SearchText <> '' do
  begin
    Index := Pos(PatternText, SearchText);
    if Index = 0 then
    begin
      Result := Result + Remaining;
      Break;
    end;
    if WholeWords then
    begin
      if Index = 1 then Before := WideLastChar(Result)
      else Before := Remaining[Index - 1];
      if Index + Length(Search) <= Length(Remaining) then After := Remaining[Index + Length(Search)]
      else After := #0;
      if not IsWordSeparator(Before) or not IsWordSeparator(After) then
      begin
        Result := Result + Copy(Remaining, 1, Index + Length(Search) - 1);
        Remaining := Copy(Remaining, Index + Length(Search), High(Integer));
        SearchText := Copy(SearchText, Index + Length(PatternText), High(Integer));
        Continue;
      end;
    end;
    Result := Result + Copy(Remaining, 1, Index - 1) + Replacement;
    Remaining := Copy(Remaining, Index + Length(Search), High(Integer));
    if not (rfReplaceAll in Flags) then
    begin
      Result := Result + Remaining;
      Break;
    end;
    SearchText := Copy(SearchText, Index + Length(PatternText), High(Integer));
  end;
end;
{ @end $53E138 }

{ @routine $53E360 WStrPos }
function WStrPos(Needle, Text: PWideChar): PWideChar;
var
  Start, P: PWideChar;
begin
  Result := nil;
  if (Text <> nil) and (Text^ <> #0) and (Needle <> nil) and (Needle^ <> #0) then
  begin
    while Text^ <> #0 do
    begin
      if Text^ = Needle^ then
      begin
        Start := Text;
        P := Needle;
        while Text^ = P^ do
        begin
          Inc(Text);
          Inc(P);
          if P^ = #0 then
          begin
            Result := Start;
            Exit;
          end;
          if Text^ = #0 then Exit;
        end;
        Text := Start;
      end;
      Inc(Text);
    end;
  end;
end;
{ @end $53E360 }

{ @routine $53E3B8 WStrLCopy }
function WStrLCopy(Source, Dest: PWideChar; Count: Cardinal): PWideChar;
var
  I: Cardinal;
begin
  Result := Dest;
  I := 0;
  while (I < Count) and (Source^ <> #0) do
  begin
    Dest^ := Source^;
    Inc(Source);
    Inc(Dest);
    Inc(I);
  end;
  Dest^ := #0;
end;
{ @end $53E3B8 }

{ @routine $53E3E4 WideLastPChar }
function WideLastPChar(const Text: WideString): PWideChar;
begin
  if Text = '' then Result := nil else Result := @Text[Length(Text)];
end;
{ @end $53E3E4 }

{ @routine $53E404 WideLastChar }
function WideLastChar(const Text: WideString): WideChar;
var
  P: PWideChar;
begin
  P := WideLastPChar(Text);
  if P = nil then Result := #0 else Result := P^;
end;
{ @end $53E404 }

{ @routine $53E414 TWideStrings_Create }
constructor TWideStrings.Create;
begin
  FList := TList.Create;
end;
{ @end $53E414 }

{ @routine $53E450 TWideStrings_Destroy }
destructor TWideStrings.Destroy;
var
  I: Integer;
  Item: PWString;
begin
  for I := 0 to FList.Count - 1 do
  begin
    Item := FList[I];
    if Item <> nil then Dispose(Item);
  end;
  FList.Free;
  inherited;
end;
{ @end $53E450 }

{ @routine $53E4AC TWideStrings_GetString }
function TWideStrings.GetString(Index: Integer): WideString;
var
  Item: PWString;
begin
  Result := '';
  if (Index >= 0) and (Index < FList.Count) then
  begin
    Item := FList[Index];
    if Item <> nil then Result := Item^.Text;
  end;
end;
{ @end $53E4AC }

{ @routine $53E4E8 TWideStrings_PutString }
procedure TWideStrings.PutString(Index: Integer; const Value: WideString);
begin
  Insert(Index, Value);
end;
{ @end $53E4E8 }

{ @routine $53E4F0 TWideStrings_Add }
function TWideStrings.Add(const Value: WideString): Integer;
begin
  AddObject(Value, nil);
  { Both shipped builds discard the list index and leave Result unassigned. }
end;
{ @end $53E4F0 }

function TWideStrings.IndexOfIgnoreCase(const Value: WideString): Integer;
var
  Item: PWString;
  I: Integer;
begin
  Result := -1;
  for I := 0 to FList.Count - 1 do
  begin
    Item := FList[I];
    if Item <> nil then
      if SameText(Value, Item^.Text) then
      begin
        Result := I;
        Break;
      end;
  end;
end;

{ @routine $53E4FC TWideStrings_IndexOf }
function TWideStrings.IndexOf(const Value: WideString): Integer;
var
  Item: PWString;
  I: Integer;
begin
  Result := -1;
  for I := 0 to FList.Count - 1 do
  begin
    Item := FList[I];
    if Item <> nil then
      if Value = Item^.Text then
      begin
        Result := I;
        Break;
      end;
  end;
end;
{ @end $53E4FC }

{ @routine $53E550 TWideStrings_Count }
function TWideStrings.Count: Integer;
begin
  Result := FList.Count;
end;
{ @end $53E550 }

{ @routine $53E558 TWideStrings_Clear }
procedure TWideStrings.Clear;
var
  I: Integer;
  Item: PWString;
begin
  for I := 0 to FList.Count - 1 do
  begin
    Item := FList[I];
    if Item <> nil then Dispose(Item);
  end;
  FList.Clear;
end;
{ @end $53E558 }

{ @routine $53E594 TWideStrings_Insert }
procedure TWideStrings.Insert(Index: Integer; const Value: WideString);
var
  Item: PWString;
begin
  if (Index >= 0) and (Index < FList.Count) then
  begin
    Item := FList[Index];
    if Item <> nil then Item^.Text := Value;
  end
  else Add(Value);
end;
{ @end $53E594 }

{ @routine $53E5C8 TWideStrings_AddObject }
function TWideStrings.AddObject(const Value: WideString; Tag: TObject): Integer;
var
  Item: PWString;
begin
  New(Item);
  Item^.Text := Value;
  Item^.Tag := Tag;
  Result := FList.Add(Item);
end;
{ @end $53E5C8 }

{ @routine $53E600 TWideStrings_GetTag }
function TWideStrings.GetTag(Index: Integer): TObject;
var
  Item: PWString;
begin
  Result := nil;
  if (Index >= 0) and (Index < FList.Count) then
  begin
    Item := FList[Index];
    if Item <> nil then Result := Item^.Tag;
  end;
end;
{ @end $53E600 }

{ @routine $53E624 TWideStrings_IndexOfObject }
function TWideStrings.IndexOfObject(Tag: TObject): Integer;
var
  Item: PWString;
  I: Integer;
begin
  Result := -1;
  for I := 0 to FList.Count - 1 do
  begin
    Item := FList[I];
    if Item <> nil then
      if Tag = Item^.Tag then
      begin
        Result := I;
        Break;
      end;
  end;
end;
{ @end $53E624 }

{ @routine $53E668 TWideStrings_PutTag }
procedure TWideStrings.PutTag(Index: Integer; Tag: TObject);
var
  Item: PWString;
begin
  if (Index >= 0) and (Index < FList.Count) then
  begin
    Item := FList[Index];
    if Item <> nil then Item^.Tag := Tag;
  end
  else AddObject('', Tag);
end;
{ @end $53E668 }

{ @routine $53E694 TWideStrings_Delete }
procedure TWideStrings.Delete(Index: Integer);
var
  Item: PWString;
begin
  if (Index >= 0) and (Index < FList.Count) then
  begin
    Item := FList[Index];
    if Item <> nil then Dispose(Item);
    FList.Delete(Index);
  end;
end;
{ @end $53E694 }

// @unit-initialization $53E6FC
// @unit-finalization $53E6CC
initialization
end.
