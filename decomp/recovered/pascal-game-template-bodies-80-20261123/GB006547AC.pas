//6547AC 165 _Unit388.sub_006547AC sub_006547AC
unit GB006547AC;
interface
type
TS = class(TObject) end;
TIt = class(TObject)
  Pad0: array[0..$A8-$4-1] of Byte;
  FA8: Integer;
  Pad1: array[0..$188-$AC-1] of Byte;
  F188: Integer;
  function dep_007C7EAC: Boolean;
  function dep_007C32EC: TS;
end;
TOb = class(TObject)
  Pad0: array[0..$A8-$4-1] of Byte;
  FA8: Integer;
  function dep_007CE3C0: Integer;
  function dep_007CE3CC(I: Integer): TIt;
end;
TR = class(TObject) end;
function dep_00705944: TR;
function dep_00706090(R: TR; N: Integer): TOb;
function dep_0078EBD8(A, B: Integer): Boolean;
function dep_008642F8(S: TS; E: Integer): Integer;
function sub_006547AC(R1, R2, R3: Integer; A, B, C, D, E, N: Integer): TIt;
implementation
function TIt.dep_007C7EAC: Boolean; begin Result := False; end;
function TIt.dep_007C32EC: TS; begin Result := nil; end;
function TOb.dep_007CE3C0: Integer; begin Result := 0; end;
function TOb.dep_007CE3CC(I: Integer): TIt; begin Result := nil; end;
function dep_00705944: TR; begin Result := nil; end;
function dep_00706090(R: TR; N: Integer): TOb; begin Result := nil; end;
function dep_0078EBD8(A, B: Integer): Boolean; begin Result := False; end;
function dep_008642F8(S: TS; E: Integer): Integer; begin Result := 0; end;
function sub_006547AC(R1, R2, R3: Integer; A, B, C, D, E, N: Integer): TIt;
var O: TOb; I, L8, LC, V: Integer; It: TIt;
begin
  O := dep_00706090(dep_00705944, N);
  Result := nil;
  if O <> nil then
  begin
    LC := O.FA8;
    for I := O.dep_007CE3C0 - 1 downto 0 do
    begin
      It := O.dep_007CE3CC(I);
      if It.dep_007C7EAC then
      begin
        L8 := It.FA8;
        if dep_0078EBD8(LC, L8) then
        begin
          V := dep_008642F8(It.dep_007C32EC, E);
          if (V <> D) or ((V = C) and ((It.F188 and B) <= A)) then
          begin
            Result := It;
            Break;
          end;
        end;
      end;
    end;
  end;
end;
end.
