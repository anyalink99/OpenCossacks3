unit GB005471B0;
interface
type
TE = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Single;
end;
TEArr = array[0..0] of TE;
PEArr = ^TEArr;
TL = class(TObject)
  F4: Integer;
  F8: PEArr;
  FC: Integer;
end;
TR = class(TObject)
  F4: TL;
  Pad0: array[0..$1C-8-1] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TM = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TQ = class(TObject)
  F4: TM;
end;
TB = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TQ;
end;
TBArr = array[0..0] of TB;
PBArr = ^TBArr;
TBL = class(TObject)
  F4: Integer;
  F8: PBArr;
end;
TX = class(TObject)
  F4: TR;
  F8: TBL;
  function sub_005471B0(P: TObject; V: Single): Integer;
end;
implementation
procedure TM.dep_0089DD90(O: TObject); begin end;
function TX.sub_005471B0(P: TObject; V: Single): Integer;
var I: Integer; L: PEArr; R: TR;
begin
  R := F4;
  if (V >= R.F1C) and (V < R.F24) then begin
    L := R.F4.F8;
    for I := R.F4.FC - 1 downto 0 do
      if V >= L^[I].F28 then begin
        Result := I;
        Break;
      end;
    F8.F8^[Result].F10.F4.dep_0089DD90(P);
  end else
    Result := -1;
end;
end.
