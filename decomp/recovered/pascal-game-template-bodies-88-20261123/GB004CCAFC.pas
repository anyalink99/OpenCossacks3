unit GB004CCAFC;
interface
type
TY = class(TObject)
  procedure dep_00896E90(const S: AnsiString; B: Boolean);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Boolean;
  function dep_004CC670(P: TY): TObject;
  function sub_004CCAFC(P: TY): TObject;
end;
implementation
procedure TY.dep_00896E90(const S: AnsiString; B: Boolean); begin end;
function TX.dep_004CC670(P: TY): TObject; begin Result := nil; end;
function TX.sub_004CCAFC(P: TY): TObject;
begin
  Result := dep_004CC670(P);
  Result := Result;
  Result := Result;
  P := P;
  if P <> nil then
    P.dep_00896E90('Deferred', FC);
end;
end.
