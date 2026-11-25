unit GB0057DC6C;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TN = class(TObject)
  function dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_00896CD4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TX = class(TObject)
  F4: Integer; F8: AnsiString; FC: Integer; F10: Integer; F14: Integer; F18: Integer; F1C: Integer; F20: Integer;
  F24: TVec4;
  procedure dep_0057DBCC;
  procedure sub_0057DC6C(Node: TN; B: Boolean);
end;
implementation
function TN.dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString; begin end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TN.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TN.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TN.dep_00896CD4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4; begin end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
procedure TX.dep_0057DBCC; begin end;
procedure TX.sub_0057DC6C(Node: TN; B: Boolean);
begin
  if Node <> nil then
  begin
    if B then dep_0057DBCC;
    F8 := Node.dep_00896BAC('TextureName', F8);
    F20 := 0;
    FC := Node.dep_00896A8C('XOffset', FC);
    F10 := Node.dep_00896A8C('YOffset', F10);
    F18 := Node.dep_00896A8C('TextXOffset', F18);
    F14 := Node.dep_00896A8C('TextYOffset', F14);
    F1C := Node.dep_00896A8C('CursorIndex', F1C);
    F24 := Node.dep_00896CD4('TextColor', F24, 4);
  end;
end;
end.
