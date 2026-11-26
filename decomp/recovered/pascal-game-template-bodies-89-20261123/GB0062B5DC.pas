//@TS.sub_0062B5DC
unit GB0062B5DC;
interface
type
TR = class(TObject)
  F4: Integer;
  F8: Pointer;
end;
TS = class(TObject)
  function dep_0062B714(P: Pointer): Integer;
  function dep_0062B5B8: TR;
  function sub_0062B5DC(P: Pointer): TR;
end;
implementation
function TS.dep_0062B714(P: Pointer): Integer; begin Result := 0; end;
function TS.dep_0062B5B8: TR; begin Result := nil; end;
function TS.sub_0062B5DC(P: Pointer): TR;
begin
  if (P <> nil) and (dep_0062B714(P) = -1) then begin
    Result := dep_0062B5B8;
    Result.F8 := P;
  end else
    Result := nil;
end;
end.
