unit GB0061A99C;
interface
type
TVector = array[0..3] of Single;
TMatrix = array[0..3] of TVector;
TQ = class(TObject)
  procedure dep_00890CD0(const V: TVector);
end;
TOw = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TQ;
  function dep_004CC268: TMatrix;
end;
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  function dep_004CC5C8: TOw;
  destructor Destroy; override;
end;
implementation
procedure TQ.dep_00890CD0(const V: TVector); begin end;
function TOw.dep_004CC268: TMatrix; begin end;
destructor TP.Destroy; begin end;
function TX.dep_004CC5C8: TOw; begin Result := nil; end;
destructor TX.Destroy;
begin
  if F64 and (dep_004CC5C8 <> nil) then
    dep_004CC5C8.F44.dep_00890CD0(dep_004CC5C8.dep_004CC268[3]);
  inherited Destroy;
end;
end.
