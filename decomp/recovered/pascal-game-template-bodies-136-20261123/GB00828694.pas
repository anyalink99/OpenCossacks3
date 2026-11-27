unit GB00828694;
interface
type
TL = class(TObject)
  Pad: array[4..$B] of Byte;
  FCount: Integer;
  FCapacity: Integer;
  function dep_0089DF30(Index: Integer): Pointer;
  procedure dep_0089E030(Index: Integer; Item: Pointer);
  procedure dep_0089E0C8(NewCapacity: Integer);
  procedure dep_0089E0F0(NewCount: Integer);
  property Items[Index: Integer]: Pointer read dep_0089DF30 write dep_0089E030; default;
end;
TOb = class(TObject)
  Pad: array[4..$173] of Byte;
  F174: Integer;
end;
TX = class(TObject)
  Pad: array[4..$18F] of Byte;
  F190: TL;
  procedure sub_00828694(O: TOb; N: Integer);
end;
implementation
function TL.dep_0089DF30(Index: Integer): Pointer; begin Result := nil; end;
procedure TL.dep_0089E030(Index: Integer; Item: Pointer); begin end;
procedure TL.dep_0089E0C8(NewCapacity: Integer); begin end;
procedure TL.dep_0089E0F0(NewCount: Integer); begin end;
procedure TX.sub_00828694(O: TOb; N: Integer);
var I: Integer;
begin
  I := O.F174;
  if (I > 0) and (I < F190.FCount) and (F190[I] = O) then
    F190[O.F174 * 1] := nil;
  O.F174 := 0;
  if N > 0 then begin
    if N >= F190.FCount then begin
      if N >= F190.FCapacity then F190.dep_0089E0C8(N + $1000);
      F190.dep_0089E0F0(N + 1);
    end;
    O.F174 := N;
    O := O;
    O := O;
    N := N;
    F190[N] := O;
  end;
end;
end.
