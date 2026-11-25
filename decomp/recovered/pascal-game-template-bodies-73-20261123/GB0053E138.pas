unit GB0053E138;
interface
type
TRF = set of (rfReplaceAll, rfIgnoreCase);
function dep_0040BF64(const S: WideString): WideString;
function dep_0053E404(const S: WideString): WideChar;
function dep_0053E120(C: WideChar): Boolean;
procedure dep_00405BA8(var Dest: WideString; const Src: WideString);
procedure dep_00405D90(var Dest: WideString; const Src: WideString);
function sub_0053E138(const S, OldPattern, NewPattern: WideString; Flags: TRF; WholeWord: Boolean): WideString;
implementation
function dep_0040BF64(const S: WideString): WideString; begin Result := ''; end;
function dep_0053E404(const S: WideString): WideChar; begin Result := #0; end;
function dep_0053E120(C: WideChar): Boolean; begin Result := False; end;
procedure dep_00405BA8(var Dest: WideString; const Src: WideString); begin end;
procedure dep_00405D90(var Dest: WideString; const Src: WideString); begin end;
function sub_0053E138(const S, OldPattern, NewPattern: WideString; Flags: TRF; WholeWord: Boolean): WideString;
var SearchStr, Patt, NewStr: WideString; C1, C2: WideChar; Offset: Integer;
begin
  if rfIgnoreCase in Flags then begin
    SearchStr := dep_0040BF64(S);
    Patt := dep_0040BF64(OldPattern);
  end else begin
    dep_00405BA8(SearchStr, S);
    dep_00405BA8(Patt, OldPattern);
  end;
  dep_00405BA8(NewStr, S);
  Result := '';
  while SearchStr <> '' do begin
    Offset := Pos(Patt, SearchStr);
    if Offset = 0 then begin
      dep_00405D90(Result, NewStr);
      Break;
    end;
    if WholeWord then begin
      if Offset = 1 then C1 := dep_0053E404(Result)
      else C1 := NewStr[Offset - 1];
      if Length(OldPattern) + Offset <= Length(NewStr) then C2 := NewStr[Length(OldPattern) + Offset]
      else C2 := #0;
      if not dep_0053E120(C1) or not dep_0053E120(C2) then begin
        dep_00405D90(Result, Copy(NewStr, 1, Length(OldPattern) + Offset - 1));
        NewStr := Copy(NewStr, Length(OldPattern) + Offset, MaxInt);
        SearchStr := Copy(SearchStr, Length(Patt) + Offset, MaxInt);
        Continue;
      end;
    end;
    Result := Result + Copy(NewStr, 1, Offset - 1) + NewPattern;
    NewStr := Copy(NewStr, Length(OldPattern) + Offset, MaxInt);
    if not (rfReplaceAll in Flags) then begin
      dep_00405D90(Result, NewStr);
      Break;
    end;
    SearchStr := Copy(SearchStr, Length(Patt) + Offset, MaxInt);
  end;
end;
end.
