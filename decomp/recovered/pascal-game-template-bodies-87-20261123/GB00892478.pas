unit GB00892478;
interface
type
TS = set of 0..7;
TX = class(TObject)
  function dep_0089428C(A: TObject; B: Integer; C: TS): TObject;
  function M(B: Integer; C: TS): TObject;
end;
TXA = array[0..0] of TX;
PXA = ^TXA;
TL = class(TObject)
  F4: Integer;
  F8: PXA;
  FC: Integer;
end;
var
  dep_008FB2F4: TX;
  dep_008FB2F8: TL;
implementation
function TX.dep_0089428C(A: TObject; B: Integer; C: TS): TObject; begin Result := nil; end;
function TX.M(B: Integer; C: TS): TObject;
var I: Integer;
begin
  if dep_008FB2F4 <> nil then begin
    Result := dep_008FB2F4.dep_0089428C(Self, B, C);
    if (Result = nil) and (dep_008FB2F8.FC > 1) then
      for I := dep_008FB2F8.FC - 2 downto 0 do begin
        Result := dep_008FB2F8.F8^[I].dep_0089428C(Self, B, C);
        if Result <> nil then Break;
      end;
  end else Result := nil;
end;
end.
