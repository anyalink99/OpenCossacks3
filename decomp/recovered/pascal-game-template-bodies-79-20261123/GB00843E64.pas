unit GB00843E64;
interface
type
TNode = class(TObject) end;
TIt = class(TObject)
  procedure v0; virtual; abstract;
  procedure V04(N: TNode); virtual; abstract;
end;
TV00843E64 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Boolean;
  function dep_008394E8(N: TNode): Boolean;
  function dep_008442B0: Integer;
  function dep_00844258(I: Integer): TIt;
  function M(Node: TNode): Boolean;
end;
function dep_00895430(N: TNode; const S: AnsiString): TNode;
function dep_0040C758(V: Integer): AnsiString;
procedure dep_00896E90(N: TNode; const S: AnsiString; B: Boolean);
implementation
function TV00843E64.dep_008394E8(N: TNode): Boolean; begin Result := False; end;
function TV00843E64.dep_008442B0: Integer; begin Result := 0; end;
function TV00843E64.dep_00844258(I: Integer): TIt; begin Result := nil; end;
function dep_00895430(N: TNode; const S: AnsiString): TNode; begin Result := nil; end;
function dep_0040C758(V: Integer): AnsiString; begin end;
procedure dep_00896E90(N: TNode; const S: AnsiString; B: Boolean); begin end;
function TV00843E64.M(Node: TNode): Boolean;
var N: TNode; I: Integer;
begin
  Result := False;
  if dep_008394E8(Node) then
  begin
    N := dep_00895430(Node, 'Mesh');
    for I := 0 to dep_008442B0 - 1 do
      dep_00844258(I).V04(dep_00895430(N, dep_0040C758(I)));
    dep_00896E90(Node, 'Custom', F10);
    Result := True;
  end;
end;
end.
