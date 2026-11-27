unit GB007B529C;
interface
type
TX = class;
TF = class(TObject)
  function dep_00732978(X: TX; N: Cardinal): Boolean;
end;
TG = class(TObject)
  Pad: array[0..$6C-5] of Byte;
  F6C: TF;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_004A96E8(N: Cardinal);
end;
TX = class(TObject)
  Pad: array[0..$17C-5] of Byte;
  F17C: TL;
  procedure sub_007B529C(N: Cardinal);
end;
var dep_008FC414: ^TG;
implementation
function TF.dep_00732978(X: TX; N: Cardinal): Boolean; begin Result := False; end;
procedure TL.dep_004A96E8(N: Cardinal); begin end;
procedure TX.sub_007B529C(N: Cardinal);
var G: TG;
begin
  G := TG(dep_008FC414);
  G := TG(PPointer(G)^);
  Self := Self;
  if G.F6C.dep_00732978(Self, N) then
    if N < F17C.F8 then F17C.dep_004A96E8(N);
end;
end.
