unit GB005BD56C;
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
  Pad0: array[0..$48-5] of Byte;
  F48: TK;
  function dep_005BD2AC: AnsiString;
  function dep_005BD33C: AnsiString;
  procedure sub_005BD56C;
end;
var
  dep_004BF6B4: TKC;
  dep_004BF5C8: Pointer;
  dep_004BF63C: Pointer;
procedure dep_004B03B8;
implementation
constructor TK.dep_004C05E0(B: Boolean); begin end;
procedure TK.dep_004C0C9C(P: Pointer; const S: AnsiString; N: Integer); begin end;
function TK.dep_004C0EB4: Boolean; begin Result := False; end;
function TK.dep_004C0EE8: Boolean; begin Result := False; end;
function TX.dep_005BD2AC: AnsiString; begin end;
function TX.dep_005BD33C: AnsiString; begin end;
procedure dep_004B03B8; begin end;
procedure TX.sub_005BD56C;
var

  B: Boolean;
begin
  if F48 = nil then begin
    F48 := dep_004BF6B4.dep_004C05E0(True);

    B := False;
    try
      F48.dep_004C0C9C(dep_004BF5C8, dep_005BD2AC, 0);
    except
      B := True;
    end;
    try
      if not B then F48.dep_004C0C9C(dep_004BF63C, dep_005BD33C, 0);
    except
      B := True;
    end;
    if not F48.dep_004C0EB4 or not F48.dep_004C0EE8 or B then
      dep_004B03B8;
  end;
end;
end.
