unit GB005CF578;
interface
type
TK = class(TObject)
  constructor dep_004C05E0(B: Boolean);
  procedure dep_004C0C9C(P: Pointer; const S: AnsiString; N: Integer);
  function dep_004C0EB4: Boolean;
  function dep_004C0EE8: Boolean;
end;
TKC = class of TK;
TX = class(TObject)
  procedure sub_005CF578(var O: TK; A, B: PChar);
end;
var
  dep_004BF6B4: TKC;
  dep_004BF5C8: Pointer;
  dep_004BF63C: Pointer;
procedure dep_004B03B8;
procedure dep_00848410(var S: AnsiString);
procedure dep_00405498(var S: AnsiString; P: PChar);
implementation
constructor TK.dep_004C05E0(B: Boolean); begin end;
procedure TK.dep_004C0C9C(P: Pointer; const S: AnsiString; N: Integer); begin end;
function TK.dep_004C0EB4: Boolean; begin Result := False; end;
function TK.dep_004C0EE8: Boolean; begin Result := False; end;
procedure dep_004B03B8; begin end;
procedure dep_00848410(var S: AnsiString); begin end;
procedure dep_00405498(var S: AnsiString; P: PChar); begin end;
procedure TX.sub_005CF578(var O: TK; A, B: PChar);
var
  SA, SB: AnsiString;
  F: Boolean;
begin
  if O = nil then begin
    O := dep_004BF6B4.dep_004C05E0(True);
    dep_00405498(SA, A);
    dep_00405498(SB, B);
    dep_00848410(SA);
    dep_00848410(SB);
    F := False;
    try
      O.dep_004C0C9C(dep_004BF5C8, SA, 0);
    except
      F := True;
    end;
    try
      if not F then O.dep_004C0C9C(dep_004BF63C, SB, 0);
    except
      F := True;
    end;
    if not O.dep_004C0EB4 or not O.dep_004C0EE8 or F then
      dep_004B03B8;
  end;
end;
end.
