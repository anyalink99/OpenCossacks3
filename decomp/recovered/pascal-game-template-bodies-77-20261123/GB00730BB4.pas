unit GB00730BB4;
interface
type
TN = class(TObject)
  function dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TM = class(TObject)
  procedure dep_00730A30(N: TN);
end;
TX = class(TObject)
  Pad: array[0..$1C-4-1] of Byte;
  F1C: AnsiString; F20: Integer; F24: Integer; F28: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  function dep_00730B94: TM;
  procedure sub_00730BB4(Node: TN);
end;
implementation
function TN.dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString; begin end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
procedure TM.dep_00730A30(N: TN); begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14; begin end;
procedure TX.V15; begin end;
procedure TX.V16; begin end;
procedure TX.V17; begin end;
procedure TX.V18; begin end;
procedure TX.V19; begin end;
function TX.dep_00730B94: TM; begin Result := nil; end;
procedure TX.sub_00730BB4(Node: TN);
var E: TN; L: TN; LA: Pointer absolute L; I: Integer;
begin
  if Node <> nil then
  begin
    V19;
    F1C := Node.dep_00896BAC('Name', '');
    F20 := Node.dep_00896A8C('Color.Red', 0);
    F24 := Node.dep_00896A8C('Color.Green', 0);
    F28 := Node.dep_00896A8C('Color.Blue', 0);
    L := Node.dep_008959F8('LocalParams');
    if L <> nil then
      for I := 0 to L.dep_008959B0 - 1 do
      begin
        E := L.dep_00895D5C(I);
        dep_00730B94.dep_00730A30(E);
      end;
  end;
end;
end.
