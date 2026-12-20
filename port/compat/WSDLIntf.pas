unit WSDLIntf;
{$I oc3.inc}

{ Compat/port of the Delphi 7 unit WSDLIntf as linked into the game (native 0x0053DF88..0x0053E6FC): the
  WideString helpers and TWideStrings used by XGuiComboBox, XWideTable, OSWSpaceText and XDScriptMisc. FPC has
  no such unit. Bodies follow the recovered routines; Sub_<VA> names are kept as aliases for address-named
  callers. }

interface

uses Windows, SysUtils, Classes;

type
  TWString = record
    WString: WideString;
    Reference: TObject;
  end;
  PWString = ^TWString;

  TWideStrings = class
  private
    FWideStringList: TList;
    function Get(Index: Integer): WideString;                      { 0x0053E4AC }
    procedure Put(Index: Integer; const S: WideString);             { 0x0053E594 }
    function GetObject(Index: Integer): TObject;                    { 0x0053E600 }
    procedure PutObject(Index: Integer; AObject: TObject);          { 0x0053E668 }
    function GetCount: Integer;                                     { 0x0053E550 }
  public
    constructor Create;                                             { 0x0053E414 }
    destructor Destroy; override;                                   { 0x0053E450 }
    function Add(const S: WideString): Integer;                     { 0x0053E4F0 }
    function AddObject(const S: WideString; AObject: TObject): Integer; { 0x0053E5C8 }
    function IndexOf(const S: WideString): Integer;                 { 0x0053E4FC }
    function IndexOfObject(AObject: TObject): Integer;              { 0x0053E624 }
    procedure Clear;                                                { 0x0053E558 }
    procedure Delete(Index: Integer);                               { 0x0053E694 }
    { Native-address aliases. }
    function Sub_0053E4AC(Index: Integer): WideString;
    procedure Sub_0053E594(Index: Integer; const S: WideString);
    procedure Sub_0053E4E8(Index: Integer; const S: WideString);
    function Sub_0053E600(Index: Integer): TObject;
    procedure Sub_0053E668(Index: Integer; AObject: TObject);
    function Sub_0053E550: Integer;
    function Sub_0053E4F0(const S: WideString): Integer;
    function Sub_0053E5C8(const S: WideString; AObject: TObject): Integer;
    function Sub_0053E624(AObject: TObject): Integer;
    procedure Sub_0053E694(Index: Integer);
    property Count: Integer read GetCount;
    property Objects[Index: Integer]: TObject read GetObject write PutObject;
    property Strings[Index: Integer]: WideString read Get write Put; default;
  end;

{ WideString -> AnsiString in code page CP (65001: UTF-8). }
procedure WideStringToCodePage(const W: WideString; CP: Cardinal; var S: AnsiString);   { 0x0053DF88 }
function WidePos(const SubStr, S: WideString): Integer;                                 { 0x0053E000 }
function WidePosEx(const SubStr, S: WideString; Offset: Cardinal = 1): Integer;         { 0x0053E038 }
function WideCopyStr(const W: WideString; Start, Count: Integer): WideString;            { 0x0053E0A4 }
function IsWideDelimiter(C: Word): Boolean;                                              { 0x0053E120 }
function WideStringReplaceEx(const S, OldPattern, NewPattern: WideString; Flags: TReplaceFlags;
  WholeWord: Boolean): WideString;                                                       { 0x0053E138 }
function FindWideSubstring(Needle, Text: PWideChar): PWideChar;                          { 0x0053E360 }
function CopyWideLimited(Source, Dest: PWideChar; MaxCount: Cardinal): PWideChar;        { 0x0053E3B8 }
function WideLastCharPtr(const S: WideString): PWideChar;                                { 0x0053E3E4 }
function WideLastChar(const S: WideString): Word;                                        { 0x0053E404 }

procedure Sub_0053DF88(const W: WideString; CP: Cardinal; var S: AnsiString);
function Sub_0053E000(const SubStr, S: WideString): Integer;
function Sub_0053E038(const SubStr, S: WideString; Offset: Cardinal = 1): Integer;
function Sub_0053E0A4(const W: WideString; Start, Count: Integer): WideString;
function Sub_0053E120(C: Word): Boolean;
function Sub_0053E138(const S, OldPattern, NewPattern: WideString; Flags: TReplaceFlags;
  WholeWord: Boolean): WideString;
function Sub_0053E360(Needle, Text: PWideChar): PWideChar;
function Sub_0053E3B8(Source, Dest: PWideChar; MaxCount: Cardinal): PWideChar;
function Sub_0053E3E4(const S: WideString): PWideChar;
function Sub_0053E404(const S: WideString): Word;

implementation

procedure WideStringToCodePage(const W: WideString; CP: Cardinal; var S: AnsiString);
var
  L, N: Integer;
begin
  if CP = 65001 then
    S := UTF8Encode(W)
  else
  begin
    L := Length(W);
    N := WideCharToMultiByte(CP, 0, PWideChar(W), L, nil, 0, nil, nil);
    SetLength(S, N);
    WideCharToMultiByte(CP, 0, PWideChar(W), L, PAnsiChar(S), N, nil, nil);
  end;
end;

function FindWideSubstring(Needle, Text: PWideChar): PWideChar;
var
  P, Q: PWideChar;
begin
  Result := nil;
  if (Text <> nil) and (Text^ <> #0) and (Needle <> nil) and (Needle^ <> #0) then
    while Text^ <> #0 do
    begin
      if Text^ = Needle^ then
      begin
        P := Text;
        Q := Needle;
        while Text^ = Q^ do
        begin
          Inc(Text);
          Inc(Q);
          if Q^ = #0 then
          begin
            Result := P;
            Exit;
          end;
          if Text^ = #0 then Exit;
        end;
        Text := P;
      end;
      Inc(Text);
    end;
end;

function WidePos(const SubStr, S: WideString): Integer;
var
  P: PWideChar;
begin
  P := FindWideSubstring(PWideChar(SubStr), PWideChar(S));
  if P = nil then
    Result := 0
  else
    Result := Integer((PtrUInt(P) - PtrUInt(PWideChar(S))) div 2) + 1;
end;

function WidePosEx(const SubStr, S: WideString; Offset: Cardinal): Integer;
var
  P: PWideChar;
begin
  if Offset >= Cardinal(Length(S)) then
    Result := 0
  else
  begin
    P := FindWideSubstring(PWideChar(SubStr), PWideChar(S) + Offset - 1);
    if P = nil then
      Result := 0
    else
      Result := Integer((PtrUInt(P) - PtrUInt(PWideChar(S))) div 2) + 1;
  end;
end;

function CopyWideLimited(Source, Dest: PWideChar; MaxCount: Cardinal): PWideChar;
var
  I: Cardinal;
begin
  Result := Dest;
  I := 0;
  while (I < MaxCount) and (Source^ <> #0) do
  begin
    Dest^ := Source^;
    Inc(Source);
    Inc(Dest);
    Inc(I);
  end;
  Dest^ := #0;
end;

function WideCopyStr(const W: WideString; Start, Count: Integer): WideString;
var
  N: Integer;
begin
  if Start <= Length(W) then
  begin
    N := Length(W) - Start + 1;
    if Count < N then N := Count;
    SetLength(Result, N);
    CopyWideLimited(PWideChar(W) + Start - 1, PWideChar(Result), Length(Result));
  end
  else
    Result := '';
end;

function IsWideDelimiter(C: Word): Boolean;
begin
  if not ((C = 0) or (C = 9) or (C = $20)) then Result := False else Result := True;
end;

function WideLastCharPtr(const S: WideString): PWideChar;
begin
  if S = '' then Result := nil else Result := @S[Length(S)];
end;

function WideLastChar(const S: WideString): Word;
var
  P: PWord;
begin
  P := PWord(WideLastCharPtr(S));
  if P = nil then Result := 0 else Result := P^;
end;

function WideStringReplaceEx(const S, OldPattern, NewPattern: WideString; Flags: TReplaceFlags;
  WholeWord: Boolean): WideString;
var
  SearchStr, Patt, NewStr: WideString;
  C1, C2: WideChar;
  Offset: Integer;
begin
  if rfIgnoreCase in Flags then
  begin
    SearchStr := WideUpperCase(S);
    Patt := WideUpperCase(OldPattern);
  end
  else
  begin
    SearchStr := S;
    Patt := OldPattern;
  end;
  NewStr := S;
  Result := '';
  while SearchStr <> '' do
  begin
    Offset := Pos(Patt, SearchStr);
    if Offset = 0 then
    begin
      Result := Result + NewStr;
      Break;
    end;
    if WholeWord then
    begin
      if Offset = 1 then
        C1 := WideChar(WideLastChar(Result))
      else
        C1 := NewStr[Offset - 1];
      if Length(OldPattern) + Offset <= Length(NewStr) then
        C2 := NewStr[Length(OldPattern) + Offset]
      else
        C2 := #0;
      if not IsWideDelimiter(Word(C1)) or not IsWideDelimiter(Word(C2)) then
      begin
        Result := Result + Copy(NewStr, 1, Length(OldPattern) + Offset - 1);
        NewStr := Copy(NewStr, Length(OldPattern) + Offset, MaxInt);
        SearchStr := Copy(SearchStr, Length(Patt) + Offset, MaxInt);
        Continue;
      end;
    end;
    Result := Result + Copy(NewStr, 1, Offset - 1) + NewPattern;
    NewStr := Copy(NewStr, Length(OldPattern) + Offset, MaxInt);
    if not (rfReplaceAll in Flags) then
    begin
      Result := Result + NewStr;
      Break;
    end;
    SearchStr := Copy(SearchStr, Length(Patt) + Offset, MaxInt);
  end;
end;

{ TWideStrings }

constructor TWideStrings.Create;
begin
  FWideStringList := TList.Create;
end;

destructor TWideStrings.Destroy;
var
  Index: Integer;
  PWStr: PWString;
begin
  for Index := 0 to FWideStringList.Count - 1 do
  begin
    PWStr := FWideStringList.Items[Index];
    if PWStr <> nil then
      Dispose(PWStr);
  end;
  FWideStringList.Free;
  inherited Destroy;
end;

function TWideStrings.Get(Index: Integer): WideString;
var
  PWStr: PWString;
begin
  Result := '';
  if (Index >= 0) and (Index < FWideStringList.Count) then
  begin
    PWStr := FWideStringList.Items[Index];
    if PWStr <> nil then
      Result := PWStr^.WString;
  end;
end;

procedure TWideStrings.Put(Index: Integer; const S: WideString);
var
  PWStr: PWString;
begin
  if (Index >= 0) and (Index < FWideStringList.Count) then
  begin
    PWStr := FWideStringList.Items[Index];
    if PWStr <> nil then
      PWStr^.WString := S;
  end
  else
    Add(S);
end;

function TWideStrings.GetCount: Integer;
begin
  Result := FWideStringList.Count;
end;

function TWideStrings.Add(const S: WideString): Integer;
begin
  Result := AddObject(S, nil);
end;

function TWideStrings.AddObject(const S: WideString; AObject: TObject): Integer;
var
  PWStr: PWString;
begin
  New(PWStr);
  PWStr^.WString := S;
  PWStr^.Reference := AObject;
  Result := FWideStringList.Add(PWStr);
end;

function TWideStrings.IndexOf(const S: WideString): Integer;
var
  Index: Integer;
  PWStr: PWString;
begin
  Result := -1;
  for Index := 0 to FWideStringList.Count - 1 do
  begin
    PWStr := FWideStringList.Items[Index];
    if PWStr <> nil then
      if S = PWStr^.WString then
      begin
        Result := Index;
        Break;
      end;
  end;
end;

function TWideStrings.IndexOfObject(AObject: TObject): Integer;
var
  I: Integer;
  PWStr: PWString;
begin
  Result := -1;
  for I := 0 to FWideStringList.Count - 1 do
  begin
    PWStr := FWideStringList.Items[I];
    if PWStr <> nil then
      if PWStr^.Reference = AObject then
      begin
        Result := I;
        Exit;
      end;
  end;
end;

procedure TWideStrings.Clear;
var
  Index: Integer;
  PWStr: PWString;
begin
  for Index := 0 to FWideStringList.Count - 1 do
  begin
    PWStr := FWideStringList.Items[Index];
    if PWStr <> nil then
      Dispose(PWStr);
  end;
  FWideStringList.Clear;
end;

function TWideStrings.GetObject(Index: Integer): TObject;
var
  PWStr: PWString;
begin
  Result := nil;
  if (Index >= 0) and (Index < FWideStringList.Count) then
  begin
    PWStr := FWideStringList.Items[Index];
    if PWStr <> nil then
      Result := PWStr^.Reference;
  end;
end;

procedure TWideStrings.PutObject(Index: Integer; AObject: TObject);
var
  PWStr: PWString;
begin
  if (Index >= 0) and (Index < FWideStringList.Count) then
  begin
    PWStr := FWideStringList.Items[Index];
    if PWStr <> nil then
      PWStr^.Reference := AObject;
  end
  else
    AddObject('', AObject);
end;

procedure TWideStrings.Delete(Index: Integer);
var
  PWStr: PWString;
begin
  if (Index >= 0) and (Index < FWideStringList.Count) then
  begin
    PWStr := FWideStringList.Items[Index];
    if PWStr <> nil then
      Dispose(PWStr);
    FWideStringList.Delete(Index);
  end;
end;

function TWideStrings.Sub_0053E4AC(Index: Integer): WideString; begin Result := Get(Index); end;
procedure TWideStrings.Sub_0053E594(Index: Integer; const S: WideString); begin Put(Index, S); end;
procedure TWideStrings.Sub_0053E4E8(Index: Integer; const S: WideString); begin Put(Index, S); end;
function TWideStrings.Sub_0053E600(Index: Integer): TObject; begin Result := GetObject(Index); end;
procedure TWideStrings.Sub_0053E668(Index: Integer; AObject: TObject); begin PutObject(Index, AObject); end;
function TWideStrings.Sub_0053E550: Integer; begin Result := GetCount; end;
function TWideStrings.Sub_0053E4F0(const S: WideString): Integer; begin Result := Add(S); end;
function TWideStrings.Sub_0053E5C8(const S: WideString; AObject: TObject): Integer;
begin Result := AddObject(S, AObject); end;
function TWideStrings.Sub_0053E624(AObject: TObject): Integer; begin Result := IndexOfObject(AObject); end;
procedure TWideStrings.Sub_0053E694(Index: Integer); begin Delete(Index); end;

procedure Sub_0053DF88(const W: WideString; CP: Cardinal; var S: AnsiString); begin WideStringToCodePage(W, CP, S); end;
function Sub_0053E000(const SubStr, S: WideString): Integer; begin Result := WidePos(SubStr, S); end;
function Sub_0053E038(const SubStr, S: WideString; Offset: Cardinal): Integer;
begin Result := WidePosEx(SubStr, S, Offset); end;
function Sub_0053E0A4(const W: WideString; Start, Count: Integer): WideString;
begin Result := WideCopyStr(W, Start, Count); end;
function Sub_0053E120(C: Word): Boolean; begin Result := IsWideDelimiter(C); end;
function Sub_0053E138(const S, OldPattern, NewPattern: WideString; Flags: TReplaceFlags;
  WholeWord: Boolean): WideString;
begin Result := WideStringReplaceEx(S, OldPattern, NewPattern, Flags, WholeWord); end;
function Sub_0053E360(Needle, Text: PWideChar): PWideChar; begin Result := FindWideSubstring(Needle, Text); end;
function Sub_0053E3B8(Source, Dest: PWideChar; MaxCount: Cardinal): PWideChar;
begin Result := CopyWideLimited(Source, Dest, MaxCount); end;
function Sub_0053E3E4(const S: WideString): PWideChar; begin Result := WideLastCharPtr(S); end;
function Sub_0053E404(const S: WideString): Word; begin Result := WideLastChar(S); end;

end.
