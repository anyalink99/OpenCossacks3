//790EF0 176 XPlayer.sub_00790EF0 TX.sub_00790EF0
unit GB00790EF0;
interface
type
T1C = class(TObject)
  procedure dep_0083DED8;
end;
TC8 = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: T1C;
  function dep_00846754(P: T1C): Boolean;
  function dep_00846764(P: T1C): Boolean;
end;
TIt = class(TObject)
  Pad0: array[0..$C8-$4-1] of Byte;
  FC8: TC8;
end;
TL = class(TObject)
  function dep_0078EDEC: Integer;
  function dep_0078E3E8(I: Integer): TIt;
end;
T30 = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TL;
end;
TX = class(TObject)
  Pad0: array[0..$30-$4-1] of Byte;
  F30: T30;
  procedure sub_00790EF0;
end;
implementation
procedure T1C.dep_0083DED8; begin end;
function TC8.dep_00846754(P: T1C): Boolean; begin Result := False; end;
function TC8.dep_00846764(P: T1C): Boolean; begin Result := False; end;
function TL.dep_0078EDEC: Integer; begin Result := 0; end;
function TL.dep_0078E3E8(I: Integer): TIt; begin Result := nil; end;
function T30.dep_0089DF30(I: Integer): TL; begin Result := nil; end;
procedure TX.sub_00790EF0;
var L: TL; I, J: Integer; It: TIt; G: TC8;
begin
  for I := 0 to F30.FC - 1 do
  begin
    L := F30.dep_0089DF30(I);
    for J := 0 to L.dep_0078EDEC - 1 do
    begin
      It := L.dep_0078E3E8(J);
      G := It.FC8;
      if (G <> nil) and G.dep_00846754(G.F1C) and not It.FC8.dep_00846764(It.FC8.F1C) then
        It.FC8.F1C.dep_0083DED8;
    end;
  end;
end;
end.
