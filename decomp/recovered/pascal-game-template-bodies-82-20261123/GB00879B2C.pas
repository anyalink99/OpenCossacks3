unit GB00879B2C;
interface
type
TF = function(P: Pointer): Boolean;
TN = class(TObject)
end;
PN = ^RN;
RN = record F0: Pointer; F4: PN; end;
TX = class(TObject)
  F4: PN;
  F8: Integer;
  FC: PN;
  procedure dep_00879AA8;
  function sub_00879B2C(F: TF): Integer;
end;
implementation
procedure TX.dep_00879AA8; begin end;
function TX.sub_00879B2C(F: TF): Integer;
var Save, N: PN;
begin
  Result := 0;
  Save := FC;
  N := F4;
  while N <> nil do begin
    if F(N.F0) then begin
      FC := N;
      dep_00879AA8;
      N := FC;
      Inc(Result);
    end else
      N := N.F4;
  end;
  FC := Save;
end;
end.
