unit GB00546DBC;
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
TI = class(TObject)
  procedure dep_005466C0(N: TN);
end;
TX2 = class(TObject)
  Pad: array[0..$28-4-1] of Byte;
  F28: Boolean; F29: Byte;
  procedure dep_00546B10;
  procedure dep_005469B4(V: Single);
  function dep_00546B28: TI;
  procedure dep_00546C34;
  procedure sub_00546DBC(Node: TN);
end;
var dep_008F6184: Integer;
function dep_00895358(P: Pointer; N: Integer; const S: AnsiString; X: Integer): Byte;
implementation
function TN.dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString; begin end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TN.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TN.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TN.dep_00896CD4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4; begin end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
procedure TI.dep_005466C0(N: TN); begin end;
procedure TX2.dep_00546B10; begin end;
procedure TX2.dep_005469B4(V: Single); begin end;
function TX2.dep_00546B28: TI; begin Result := nil; end;
procedure TX2.dep_00546C34; begin end;
function dep_00895358(P: Pointer; N: Integer; const S: AnsiString; X: Integer): Byte; begin Result := 0; end;
procedure TX2.sub_00546DBC(Node: TN);
var L: TN; I: Integer;
begin
  dep_00546B10;
  if Node <> nil then
  begin
    F28 := Node.dep_008967B4('Enabled', False);
    F29 := dep_00895358(@dep_008F6184, 2, Node.dep_00896BAC('ChildPooled', ''), 0);
    dep_005469B4(Node.dep_00896B1C('ChildPoolMax', 0));
    L := Node.dep_008959F8('List');
    if L <> nil then
      for I := 0 to L.dep_008959B0 - 1 do
        dep_00546B28.dep_005466C0(L.dep_00895D5C(I));
  end;
  dep_00546C34;
end;
end.
