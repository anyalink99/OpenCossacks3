unit GB0083619C;
interface
type
T45 = class(TObject)
  Pad0: array[0..$45-$4-1] of Byte;
  F45: Boolean;
end;
T18 = class(TObject)
  function dep_005151E8: T45;
end;
TC = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: T18;
end;
{$A1}
TItem = class(TObject)
  F4: AnsiString;
  Pad0: array[0..$C-$8-1] of Byte;
  FC: TC;
  F10: Boolean;
  Pad1: array[0..$18-$11-1] of Byte;
  F18: Boolean;
  Pad2: array[0..$40-$19-1] of Byte;
  F40: Boolean;
  procedure dep_008364D0(A: Integer; B: Boolean; C: Single);
end;
{$A8}
TL = class(TObject)
  function dep_0089DE54(P: Integer): Integer;
  function dep_0089E128(P: Integer): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TL;
  function dep_00836280(P: Integer): TItem;
  function sub_0083619C(P: Integer): Integer;
end;
implementation
function T18.dep_005151E8: T45; begin Result := nil; end;
procedure TItem.dep_008364D0(A: Integer; B: Boolean; C: Single); begin end;
function TL.dep_0089DE54(P: Integer): Integer; begin Result := 0; end;
function TL.dep_0089E128(P: Integer): Integer; begin Result := 0; end;
function TX.dep_00836280(P: Integer): TItem; begin Result := nil; end;
function TX.sub_0083619C(P: Integer): Integer;
begin
  if dep_00836280(P).F18 and dep_00836280(P).F10 then
  begin
    dep_00836280(P).F40 := True;
    dep_00836280(P).F4 := '@DDS';
    dep_00836280(P).dep_008364D0(0, True, 5);
    if (dep_00836280(P).FC <> nil) and (dep_00836280(P).FC.F18 <> nil) and
       (dep_00836280(P).FC.F18.dep_005151E8 <> nil) then
      dep_00836280(P).FC.F18.dep_005151E8.F45 := True;
    Result := FC.dep_0089DE54(P);
  end
  else
    Result := FC.dep_0089E128(P);
end;
end.
