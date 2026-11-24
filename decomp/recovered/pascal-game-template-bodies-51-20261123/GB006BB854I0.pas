unit GB006BB854I0;
interface
type
TW006BB854_0 = class;
TW006BB854_1 = class;
TW006BB854_2 = class;
TW006BB854_0 = class(TObject)

end;
TW006BB854_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TW006BB854_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV006BB854 = class(TObject) function sub_006BB854(A: Integer; B: Integer; S0: TW006BB854_0; S1: Integer): Integer; end;
function dep_004CC3E4(P0: TObject): TW006BB854_1;
function dep_004CC8BC(P0: TObject; P1: Integer): TW006BB854_2;
procedure dep_004C4AB0(P0: TObject; P1: Integer);
implementation
function dep_004CC3E4(P0: TObject): TW006BB854_1;
begin Result := nil; end;
function dep_004CC8BC(P0: TObject; P1: Integer): TW006BB854_2;
begin Result := nil; end;
procedure dep_004C4AB0(P0: TObject; P1: Integer);
begin end;
function TV006BB854.sub_006BB854(A: Integer; B: Integer; S0: TW006BB854_0; S1: Integer): Integer;
var I1: Integer; L2: TW006BB854_2;
begin
  if S0 = nil then Exit;
  for I1 := ((dep_004CC3E4(S0).FC) - 1) downto 0 do begin
L2 := dep_004CC8BC(dep_004CC3E4(S0), I1);
if (L2 <> nil) and (L2.FC = S1) then begin
dep_004C4AB0(dep_004CC3E4(S0), I1);
L2.Free;
Break;
end;
end;
end;
end.
