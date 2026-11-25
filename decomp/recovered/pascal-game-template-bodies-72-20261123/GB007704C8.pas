//keep ["TC005A2184"]
unit GB007704C8;
interface
type
TS8 = set of 0..7;
TC005A2184 = class(TObject)
  class function dep_005A23AC: TS8;
  class function dep_005A22A4(A: Word): Boolean;
end;
TIt = class(TObject)
  F4: Byte;
  Pad0: array[0..$C-5-1] of Byte;
  FC: TS8;
  Pad1: array[0..$18-$D-1] of Byte;
  F18: Byte;
  Pad2: array[0..$20-$19-1] of Byte;
  F20: Boolean;
  F21: Boolean;
  F22: TS8;
end;
TArr = array[0..1000] of TIt;
TLst = class(TObject)
  F4: Integer;
  F8: ^TArr;
  FC: Integer;
end;
TW1 = class(TObject)
  Pad0: array[0..$170-5] of Byte;
  F170: TS8;
end;
TV007704C8 = class(TObject)
  Pad0: array[0..$280-5] of Byte;
  F280: TLst;
  Pad1: array[0..3] of Byte;
  F288: Single;
  Pad2: array[0..$294-$28C-1] of Byte;
  F294: Single;
  procedure dep_0076D678(It: TIt);
  procedure sub_007704C8;
end;
function dep_00867F24: TW1;
implementation
class function TC005A2184.dep_005A23AC: TS8; begin Result := []; end;
class function TC005A2184.dep_005A22A4(A: Word): Boolean; begin Result := False; end;
procedure TV007704C8.dep_0076D678(It: TIt); begin end;
function dep_00867F24: TW1; begin Result := nil; end;
procedure TV007704C8.sub_007704C8;
var S: TS8; I: Integer; It: TIt;
begin
  S := TC005A2184.dep_005A23AC;
  for I := F280.FC - 1 downto 0 do begin
    It := F280.F8^[I];
    if not (TC005A2184.dep_005A22A4(It.F4) and (S * It.FC = It.FC) and (S * It.F22 = [])) then
      if It.F20 and (It.F18 = 2) then begin
        It.F20 := False;
        dep_0076D678(It);
      end else
        It.F20 := False;
  end;
  if (dep_00867F24 = nil) or not (1 in dep_00867F24.F170) then begin
    for I := F280.FC - 1 downto 0 do begin
      It := F280.F8^[I];
      if TC005A2184.dep_005A22A4(It.F4) and (S * It.FC = It.FC) and (S * It.F22 = []) then
        if not It.F20 and (It.F18 <> 2) then begin
          if It.F18 = 3 then F294 := F288 * 10;
          It.F20 := True;
          dep_0076D678(It);
        end else
          It.F20 := True;
    end;
  end else
    for I := F280.FC - 1 downto 0 do begin
      It := F280.F8^[I];
      if It.F21 and TC005A2184.dep_005A22A4(It.F4) and (S * It.FC = It.FC) and (S * It.F22 = []) then
        if not It.F20 and (It.F18 <> 2) then begin
          if It.F18 = 3 then F294 := F288 * 10;
          It.F20 := True;
          dep_0076D678(It);
        end else
          It.F20 := True;
    end;
end;
end.
