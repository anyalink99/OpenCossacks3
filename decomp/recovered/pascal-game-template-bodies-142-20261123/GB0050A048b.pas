unit GB0050A048b;
interface
type
TS = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08(P: Integer; var R: Integer; B: Boolean); virtual;
end;
TC004F51A8 = class(TS)
  constructor dep_004F5534(O: TObject);
end;
TX = class(TObject)
  Pad: array[4..$CF] of Byte;
  FD0: TS;
  function sub_0050A048(P: Integer): Integer;
end;
implementation
procedure TS.V00; begin end; procedure TS.V04; begin end;
procedure TS.V08(P: Integer; var R: Integer; B: Boolean); begin end;
constructor TC004F51A8.dep_004F5534(O: TObject); begin end;
function TX.sub_0050A048(P: Integer): Integer;
var O: TS; R: Integer;
begin
  R := 0;
  if FD0 <> nil then
  begin
    O := FD0;
    O.V08(P, R, True);
  end
  else
  begin
    O := TC004F51A8.dep_004F5534(Self);
    try
      O.V08(P, R, True);
    finally
      O.Free;
    end;
  end;
  Result := R;
end;
end.
