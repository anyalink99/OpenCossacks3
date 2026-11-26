unit GB004F8DEC;
//M TX.sub_004F8DEC
interface
type
TVec3 = record X, Y, Z: Single; end;
TVA = array[0..0] of TVec3;
PVA = ^TVA;
TV = class(TObject)
  Pad0: array[0..$24-$4-1] of Byte;
  F24: PVA;
  procedure dep_004A95B4(N: Integer);
end;
TC = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TC;
  Pad1: array[0..$5C-$10-1] of Byte;
  F5C: Boolean;
  function dep_004F93F0: TV;
  function dep_004F93D8: TV;
  procedure sub_004F8DEC;
end;
implementation
procedure TV.dep_004A95B4(N: Integer); begin end;
function TX.dep_004F93F0: TV; begin Result := nil; end;
function TX.dep_004F93D8: TV; begin Result := nil; end;
procedure TX.sub_004F8DEC;
var N, I: Integer;
begin
  F5C := True;
  N := FC.F8;
  dep_004F93F0.dep_004A95B4(N);
  dep_004F93D8.dep_004A95B4(N);
  for I := N - 1 downto 0 do begin
    dep_004F93F0.F24^[I].X := 1;
    dep_004F93F0.F24^[I].Y := 0;
    dep_004F93F0.F24^[I].Z := 0;
    dep_004F93D8.F24^[I].X := 0;
    dep_004F93D8.F24^[I].Y := 0;
    dep_004F93D8.F24^[I].Z := 1;
  end;
end;
end.
