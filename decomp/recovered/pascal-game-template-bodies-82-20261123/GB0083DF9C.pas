unit GB0083DF9C;
interface
type
TN = class(TObject)
  procedure dep_00895F6C(var V: AnsiString; const Name: AnsiString);
  procedure dep_00895DFC(var V: Boolean; const Name: AnsiString);
  procedure dep_00896E90(const Name: AnsiString; B: Boolean);
  function dep_00895430(const Name: AnsiString): TN;
  procedure dep_00895774(O: TObject);
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: AnsiString;
  F10: Boolean;
  Pad1: array[0..$14-$11-1] of Byte;
  F14: AnsiString;
  Pad2: array[0..$1C-$18-1] of Byte;
  F1C: Boolean;
  function dep_008394E8(N: TN): Boolean;
  function dep_0083E2E0: Integer;
  function dep_0083E290(I: Integer): TObject;
  function sub_0083DF9C(N: TN): Boolean;
end;
{$A8}
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TN.dep_00895F6C(var V: AnsiString; const Name: AnsiString); begin end;
procedure TN.dep_00895DFC(var V: Boolean; const Name: AnsiString); begin end;
procedure TN.dep_00896E90(const Name: AnsiString; B: Boolean); begin end;
function TN.dep_00895430(const Name: AnsiString): TN; begin Result := nil; end;
procedure TN.dep_00895774(O: TObject); begin end;
function TX.dep_008394E8(N: TN): Boolean; begin Result := False; end;
function TX.dep_0083E2E0: Integer; begin Result := 0; end;
function TX.dep_0083E290(I: Integer): TObject; begin Result := nil; end;
function dep_0040C758(V: Integer): AnsiString; begin end;
function TX.sub_0083DF9C(N: TN): Boolean;
var
  L: TN;
  I: Integer;
begin N := N; N := N; N := N; N := N;
  Result := False;
  if dep_008394E8(N) then
  begin
    N.dep_00895F6C(FC, 'LODActorName');
    N.dep_00895DFC(F10, 'RandomMeshName');
    N.dep_00895F6C(F14, 'DefaultMeshName');
    N.dep_00896E90('UseParentTLFToPosition', F1C);
    L := N.dep_00895430('UseableMeshes');
    for I := 0 to dep_0083E2E0 - 1 do
      L.dep_00895430(dep_0040C758(I)).dep_00895774(dep_0083E290(I));
    Result := True;
  end;
end;
end.
