unit GB006D5968;
interface
type
TQ = class(TObject)
  procedure dep_004C9DF0(A: Integer);
end;
TC007C3160 = class(TQ)
  function dep_007CFD08: TObject;
end;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV = class(TP)
  Pad0: array[0..$10-4-1] of Byte;
  F10: Boolean;
  function dep_004CC5C8: TQ;
  constructor Create(AOwner: TObject);
end;
procedure dep_007CFDE0(O: TObject; var L: Integer);
implementation
function TC007C3160.dep_007CFD08: TObject; begin Result := nil; end;
procedure TQ.dep_004C9DF0(A: Integer); begin end;
constructor TP.Create(AOwner: TObject); begin end;
function TV.dep_004CC5C8: TQ; begin Result := nil; end;
procedure dep_007CFDE0(O: TObject; var L: Integer); begin end;
constructor TV.Create(AOwner: TObject);
var L: Integer;
begin
  F10 := True;
  if dep_004CC5C8 <> nil then
  begin
    dep_004CC5C8.dep_004C9DF0(0);
    if dep_004CC5C8 is TC007C3160 then
    begin
      L := 0;
      dep_007CFDE0(TC007C3160(dep_004CC5C8).dep_007CFD08, L);
    end;
  end;
  inherited Create(AOwner);
end;
end.
