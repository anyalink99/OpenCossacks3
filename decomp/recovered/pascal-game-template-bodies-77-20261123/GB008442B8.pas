unit GB008442B8;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TN = class(TObject)
  procedure dep_00895F6C(var V: AnsiString; const Name: AnsiString);
  procedure dep_00895F10(var V: Integer; const Name: AnsiString);
  procedure dep_00895DFC(var V: Boolean; const Name: AnsiString);
  procedure dep_0089667C(var V: TVec4; const Name: AnsiString; N: Integer);
  procedure dep_008971C4(const Name: AnsiString; O: TObject);
end;
T20 = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: TVec4;
end;
TSA = array[0..255] of AnsiString;
TX = class(TObject)
  Pad: array[0..$C-4-1] of Byte;
  FC: Byte;
  Pad1: array[0..$10-$D-1] of Byte;
  F10: Integer; F14: Integer; F18: Boolean; F19: Boolean;
  Pad2: array[0..$1C-$1A-1] of Byte;
  F1C: Integer; F20: T20; F24: TObject; F28: TObject;
  function dep_008394E8(Node: TN): Boolean;
  function sub_008442B8(Node: TN): Boolean;
end;
var dep_008FCD3C: ^TSA;
implementation
procedure TN.dep_00895F6C(var V: AnsiString; const Name: AnsiString); begin end;
procedure TN.dep_00895F10(var V: Integer; const Name: AnsiString); begin end;
procedure TN.dep_00895DFC(var V: Boolean; const Name: AnsiString); begin end;
procedure TN.dep_0089667C(var V: TVec4; const Name: AnsiString; N: Integer); begin end;
procedure TN.dep_008971C4(const Name: AnsiString; O: TObject); begin end;
function TX.dep_008394E8(Node: TN): Boolean; begin Result := False; end;
function TX.sub_008442B8(Node: TN): Boolean;
var S: AnsiString; V: TVec4;
begin
  Result := False;
  if dep_008394E8(Node) then
  begin
    S := dep_008FCD3C^[FC];
    Node.dep_00895F6C(S, 'SelectionOption');
    Node.dep_00895F10(F10, 'SelectionSize');
    Node.dep_00895F10(F14, 'SelectionOffsetY');
    Node.dep_00895DFC(F18, 'SelectionAutoScale');
    Node.dep_00895DFC(F19, 'SelectionTerrainCollide');
    Node.dep_00895F10(F1C, 'SelectionWidth');
    V := F20.F18;
    Node.dep_0089667C(V, 'SelectionColor', 4);
    Node.dep_008971C4('MaterialName', F24);
    Node.dep_008971C4('MaterialLibraryName', F28);
    Result := True;
  end;
end;
end.
