unit GB007711AC;
interface
type
TE = class(TObject)
  F4: Single;
end;
TEArr = array[0..0] of TE;
PEArr = ^TEArr;
TL = class(TObject)
  F4: Integer;
  F8: PEArr;
  FC: Integer;
  procedure dep_0089E128(I: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$39C-5] of Byte;
  F39C: TL;
  procedure dep_0077110C(I: Integer);
  procedure sub_007711AC(var DT: Double);
end;
implementation
procedure TL.dep_0089E128(I: Integer); begin end;
procedure TX.dep_0077110C(I: Integer); begin end;
procedure TX.sub_007711AC(var DT: Double);
var I: Integer; E: TE;
begin
  for I := F39C.FC - 1 downto 0 do begin
    E := F39C.F8^[I];
    E.F4 := E.F4 - DT;
    if E.F4 <= 0 then begin
      dep_0077110C(I);
      F39C.dep_0089E128(I);
    end;
  end;
end;
end.
