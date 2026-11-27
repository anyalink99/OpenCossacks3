unit GB007AB48C;
interface
type
TNode = class(TObject)
  function dep_00895430(const S: AnsiString): TNode;
  procedure dep_00896E90(const S: AnsiString; B: Boolean);
  procedure dep_0089713C(const S: AnsiString; V: Single);
end;
TP = class(TObject)
  F4: Pointer;
  FCount: Integer;
  Pad0: array[0..$110-$C-1] of Byte;
  F110: Boolean;
  Pad1: array[0..2] of Byte;
  F114: Single;
  function dep_00424D50(I: Integer): Pointer;
  procedure sub_007AB48C(X: TNode);
end;
implementation
function TNode.dep_00895430(const S: AnsiString): TNode; begin Result := nil; end;
procedure TNode.dep_00896E90(const S: AnsiString; B: Boolean); begin end;
procedure TNode.dep_0089713C(const S: AnsiString; V: Single); begin end;
function TP.dep_00424D50(I: Integer): Pointer; begin Result := nil; end;
procedure TP.sub_007AB48C(X: TNode);
var C: TNode; N: TNode; I: Integer; T: TObject;
  procedure dep_007AB060(P: TObject);
  begin
    if (C = nil) and (X = nil) and (N = nil) then dep_007AB060(P);
  end;
begin
  if X <> nil then
  begin
    N := X.dep_00895430('Cameras');
    for I := 0 to FCount - 1 do
    begin
      C := N.dep_00895430('*');
      T := TObject(dep_00424D50(I));
      dep_007AB060(T);
    end;
    X.dep_00896E90('SmoothingChange', F110);
    X.dep_0089713C('SmoothingTime', F114);
  end;
end;
end.
