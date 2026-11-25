unit GB0086B824;
interface
uses GC0086B824;
type
TSA8 = array[0..7] of AnsiString;
TNd = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_008968D4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
end;
TV = class(TObject)
  Pad0: array[0..$183] of Byte;
  F188: Byte;
  F189: Byte;
  Pad1: array[0..1] of Byte;
  F18C: Integer;
  F190: Integer;
  Pad2: array[0..7] of Byte;
  F19C: TVec4;
  F1AC: TVec4;
  F1BC: AnsiString;
  F1C0: AnsiString;
  Pad3: array[0..4] of Byte;
  F1C9: Boolean;
  Pad4: array[0..1] of Byte;
  F1CC: TVec4;
  F1DC: TVec4;
  F1EC: TVec4;
  F1FC: TVec4;
  procedure dep_0086A2B4(Node: TNd; Reset: Boolean);
  procedure sub_0086B824(Node: TNd; Reset: Boolean);
end;
var
  dep_008FACD4: TSA8;
  dep_008FACF4: TSA8;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; Def: Integer): Integer;
implementation
function TNd.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TNd.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TNd.dep_008968D4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4; begin end;
function TNd.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
procedure TV.dep_0086A2B4(Node: TNd; Reset: Boolean); begin end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; Def: Integer): Integer; begin Result := 0; end;
procedure TV.sub_0086B824(Node: TNd; Reset: Boolean);
begin
  if Node <> nil then
  begin
    if Reset then
    begin
      F188 := 0;
      F189 := 0;
      F18C := 0;
      F190 := 0;
      F1C0 := '';
      F19C := dep_008F590C;
      F1AC := dep_008F58CC;
    end;
    dep_0086A2B4(Node, Reset);
    F189 := dep_00895358(dep_008FACD4, Node.dep_00896BAC('TextHAlign', ''), F189);
    F188 := dep_00895358(dep_008FACF4, Node.dep_00896BAC('TextVAlign', ''), F188);
    F18C := Node.dep_00896A8C('TextOffsetX', F18C);
    F190 := Node.dep_00896A8C('TextOffsetY', F190);
    F1C0 := Node.dep_00896BAC('Caption', F1C0);
    F19C := Node.dep_008968D4('TextColor', F19C, 4);
    F1AC := Node.dep_008968D4('TextBlinkColor', F1AC, 4);
    F1BC := Node.dep_00896BAC('FontName', F1BC);
    F1C9 := Node.dep_008967B4('Formatted', F1C9);
    F1CC := Node.dep_008968D4('FormatColAtt', F1CC, 4);
    F1DC := Node.dep_008968D4('FormatColInf', F1DC, 4);
    F1EC := Node.dep_008968D4('FormatColExt', F1EC, 4);
    F1FC := Node.dep_008968D4('FormatColWar', F1FC, 4);
  end;
end;
end.
