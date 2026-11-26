unit GB00629C44;
interface
type
TI = class(TObject)
  F4: Pointer;
end;
TX = class(TObject)
  function dep_00629DB8(P: Pointer): Integer;
  function dep_00629C20: TI;
  function sub_00629C44(P: Pointer): TI;
end;
implementation
function TX.dep_00629DB8(P: Pointer): Integer; begin Result := 0; end;
function TX.dep_00629C20: TI; begin Result := nil; end;
function TX.sub_00629C44(P: Pointer): TI;
begin
  if (P <> nil) and (dep_00629DB8(P) = -1) then begin
    Result := dep_00629C20;
    Result.F4 := P;
  end else Result := nil;
end;
end.
