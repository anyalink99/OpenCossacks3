unit GB005780A8;
interface
type
TIA = array of Integer;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TIA;
  procedure dep_0057805C(K, V: Integer);
  procedure sub_005780A8(K, V: Integer);
end;
function dep_00406B74(A: TIA): Integer;
implementation
procedure TX.dep_0057805C(K, V: Integer); begin end;
function dep_00406B74(A: TIA): Integer; begin Result := 0; end;
procedure TX.sub_005780A8(K, V: Integer);
var I: Integer;
begin
  I := 0;
  while I < Length(F58) do begin
    if F58[I] = K then begin
      F58[I + 1] := V;
      Exit;
    end;
    Inc(I, 2);
  end;
  dep_0057805C(K, V);
end;
end.
