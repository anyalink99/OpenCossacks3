unit GB00695168;
interface
type
TE = class(TObject)
  procedure dep_007B50B8;
end;
TL = class(TObject)
  F4: Integer;
  F8: Boolean;
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TE;
end;
TT = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TL;
end;
TG = class(TObject)
  function dep_00706180(A: Integer): TT;
end;
function dep_00705944: TG;
procedure sub_00695168(A: Integer); stdcall;
implementation
procedure TE.dep_007B50B8; begin end;
function TL.dep_0079AF6C: Integer; begin Result := 0; end;
function TL.dep_0079AF38(I: Integer): TE; begin Result := nil; end;
function TG.dep_00706180(A: Integer): TT; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_00695168(A: Integer); stdcall;
var T: TT; I: Integer;
begin
  T := T;
  T := dep_00705944.dep_00706180(A);
  if T <> nil then
    with T.F48 do
      if F8 then
        for I := dep_0079AF6C - 1 downto 0 do
          T.F48.dep_0079AF38(I).dep_007B50B8;
end;
end.
