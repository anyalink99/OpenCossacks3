unit GB0062B128;
interface
type
TC007C3160 = class(TObject) end;
TC0080973C = class(TObject) end;
TW7C = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Boolean;
  Pad1: array[0..$174-$A1-1] of Byte;
  F174: Integer;
  function dep_007C7E58: AnsiString;
  function dep_007C7D48: AnsiString;
  function dep_007CFD08: TW7C;
end;
TW80 = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: AnsiString;
end;
TItem = class(TObject)
  F4: Single;
  F8: TObject;
end;
TNode = class(TObject)
  procedure dep_008971C4(const Name, Value: AnsiString);
  procedure dep_00896E90(const Name: AnsiString; B: Boolean);
  procedure dep_008970B0(const Name: AnsiString; I: Integer);
  procedure dep_0089713C(const Name: AnsiString; V: Single);
  function dep_00895430(const Name: AnsiString): TNode;
end;
TL0062B128 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: Boolean;
  function dep_0062B77C: Integer;
  function dep_0062B754(I: Integer): TItem;
  function sub_0062B128(Node: TNode): Boolean;
end;
implementation
function TW7C.dep_007C7E58: AnsiString; begin Result := ''; end;
function TW7C.dep_007C7D48: AnsiString; begin Result := ''; end;
function TW7C.dep_007CFD08: TW7C; begin Result := nil; end;
procedure TNode.dep_008971C4(const Name, Value: AnsiString); begin end;
procedure TNode.dep_00896E90(const Name: AnsiString; B: Boolean); begin end;
procedure TNode.dep_008970B0(const Name: AnsiString; I: Integer); begin end;
procedure TNode.dep_0089713C(const Name: AnsiString; V: Single); begin end;
function TNode.dep_00895430(const Name: AnsiString): TNode; begin Result := nil; end;
function TL0062B128.dep_0062B77C: Integer; begin Result := 0; end;
function TL0062B128.dep_0062B754(I: Integer): TItem; begin Result := nil; end;
function TL0062B128.sub_0062B128(Node: TNode): Boolean;
var
  L, N: TNode;
  I: Integer;
  It: TItem;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.dep_008971C4('ClassName', ClassName);
    Node.dep_008971C4('Name', F8);
    Node.dep_00896E90('CleanOnDestroy', F10);
    if dep_0062B77C > 0 then
    begin
      L := Node.dep_00895430('DestroyList');
      for I := 0 to dep_0062B77C - 1 do
        if dep_0062B754(I).F8 <> nil then
          if (dep_0062B754(I).F8 is TC007C3160) or (dep_0062B754(I).F8 is TC0080973C) then
          begin
            N := L.dep_00895430('*');
            It := dep_0062B754(I);
            It := It;
            if It.F8 is TC007C3160 then
            begin
              N.dep_008971C4('ClassName', It.F8.ClassName);
              N.dep_00896E90('Parent', TW7C(It.F8).FA0);
              N.dep_008970B0('ObjectUID', TW7C(It.F8).F174);
              N.dep_008971C4('ObjectPlayer', TW7C(It.F8).dep_007C7E58);
              N.dep_008971C4('ObjectCustom', TW7C(It.F8).dep_007C7D48);
              N.dep_008970B0('RootUID', TW7C(It.F8).dep_007CFD08.F174);
              N.dep_008971C4('RootPlayer', TW7C(It.F8).dep_007CFD08.dep_007C7E58);
              N.dep_008971C4('RootCustom', TW7C(It.F8).dep_007CFD08.dep_007C7D48);
            end
            else if It.F8 is TC0080973C then
            begin
              N.dep_008971C4('ClassName', It.F8.ClassName);
              N.dep_008971C4('Name', TW80(It.F8).FA8);
            end;
            N.dep_0089713C('Delay', It.F4);
          end;
    end;
    Result := True;
  end;
end;
end.
