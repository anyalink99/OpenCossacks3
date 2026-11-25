unit GB005A5154;
interface
type
TFS = set of (fsBold, fsItalic, fsUnderline, fsStrikeOut);
TR = class(TObject)
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Extended;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
end;
T2C = class(TObject)
  procedure dep_0053ECD8(I: Integer);
  procedure dep_0053ECF4(I: Integer);
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: AnsiString;
  F14: TFS;
  Pad2: array[0..2] of Byte;
  F18: Single;
  F1C: Single;
  F20: Byte;
  Pad3: array[0..2] of Byte;
  F24: Integer;
  F28: Integer;
  F2C: T2C;
  F30: Single;
  F34: Single;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: Single;
  F4C: AnsiString;
  procedure dep_005A5788(const S: AnsiString);
  procedure sub_005A5154(R: TR);
end;
{$A8}
implementation
function TR.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TR.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TR.dep_00896B1C(const Name: AnsiString; Def: Single): Extended; begin Result := 0; end;
function TR.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
procedure T2C.dep_0053ECD8(I: Integer); begin end;
procedure T2C.dep_0053ECF4(I: Integer); begin end;
procedure TX.dep_005A5788(const S: AnsiString); begin end;
procedure TX.sub_005A5154(R: TR);
begin
  if R <> nil then begin
    FC := R.dep_00896A8C('FontCharset', 1);
    F10 := R.dep_00896BAC('FontName', 'Arial');
    dep_005A5788(R.dep_00896BAC('FontFile', ''));
    F38 := R.dep_00896B1C('FontHeight', 1);
    F40 := R.dep_00896B1C('VSpace', 0);
    F3C := R.dep_00896B1C('HSpace', 0);
    F44 := R.dep_00896B1C('XOffset', 0);
    F48 := R.dep_00896B1C('YOffset', 0);
    F14 := [];
    if R.dep_008967B4('FontStyle.Bold', False) then F14 := F14 + [fsBold];
    if R.dep_008967B4('FontStyle.Italic', False) then F14 := F14 + [fsItalic];
    if R.dep_008967B4('FontStyle.Underline', False) then F14 := F14 + [fsUnderline];
    if R.dep_008967B4('FontStyle.StrikeOut', False) then F14 := F14 + [fsStrikeOut];
    F18 := R.dep_00896B1C('Extrusion', 0);
    F1C := R.dep_00896B1C('AllowedDeviation', 5);
    F20 := R.dep_00896A8C('CharacterRange', 3);
    F24 := R.dep_00896A8C('CharacterRangeFirst', 0);
    F28 := R.dep_00896A8C('CharacterRangeLast', 255);
    F2C.dep_0053ECD8(R.dep_00896A8C('AdjustH', 0));
    F2C.dep_0053ECF4(R.dep_00896A8C('AdjustV', 0));
    F30 := R.dep_00896B1C('AspectRatio', 0);
    F34 := R.dep_00896B1C('Oblique', 0);
    F4C := R.dep_00896BAC('ID', '');
  end;
end;
end.
