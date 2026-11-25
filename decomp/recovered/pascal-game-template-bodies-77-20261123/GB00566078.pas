unit GB00566078;
interface
type
TD004A9B84 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
  constructor dep_004A9B84;
  procedure dep_004A95B4(N: Integer);
end;
TD004A9B84C = class of TD004A9B84;
TD004AA0E0 = class(TD004A9B84)
  constructor dep_004AA0E0;
end;
TD004AA0E0C = class of TD004AA0E0;
TH = class(TObject)
  function dep_004FB530: Integer;
end;
TG = class(TObject)
  F4: Integer;
  F8: TH;
  Pad0: array[0..$18-$C-1] of Byte;
  F18: TD004A9B84;
  F1C: TD004A9B84;
  F20: TD004A9B84;
  F24: TD004A9B84;
  F28: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$148-5] of Byte;
  F148: Boolean;
  Pad1: array[0..$15C-$149-1] of Byte;
  F15C: Integer;
  F160: Integer;
  F164: Single;
  Pad2: array[0..$190-$168-1] of Byte;
  F190: Single;
  procedure dep_005658F4(A: Integer; S: Single);
  procedure dep_005655E8(P: Pointer);
  function dep_00565814: TG;
  procedure sub_00566078(U, N: Integer);
end;
var dep_004A89AC: TD004A9B84C; dep_004A8AAC: TD004AA0E0C; dep_008F6328: TG;
function dep_00562394: Pointer;
implementation
constructor TD004A9B84.dep_004A9B84; begin end;
procedure TD004A9B84.dep_004A95B4(N: Integer); begin end;
constructor TD004AA0E0.dep_004AA0E0; begin end;
function TH.dep_004FB530: Integer; begin Result := 0; end;
procedure TX.dep_005658F4(A: Integer; S: Single); begin end;
procedure TX.dep_005655E8(P: Pointer); begin end;
function TX.dep_00565814: TG; begin Result := nil; end;
function dep_00562394: Pointer; begin Result := nil; end;
procedure TX.sub_00566078(U, N: Integer);
var M: Integer;
begin
  F164 := F190;
  dep_005658F4(F15C, F190);
  dep_005655E8(dep_00562394);
  dep_008F6328 := dep_00565814;
  dep_008F6328.F28 := 0;
  if dep_008F6328.F18 = nil then dep_008F6328.F18 := dep_004A89AC.dep_004A9B84;
  if dep_008F6328.F1C = nil then dep_008F6328.F1C := dep_004A89AC.dep_004A9B84;
  if dep_008F6328.F20 = nil then dep_008F6328.F20 := dep_004A89AC.dep_004A9B84;
  if F148 and (dep_008F6328.F24 = nil) then dep_008F6328.F24 := dep_004A8AAC.dep_004AA0E0;
  M := dep_008F6328.F8.dep_004FB530 * 3 * N;
  if M > dep_008F6328.F18.F8 then dep_008F6328.F18.dep_004A95B4(M);
  if M > dep_008F6328.F1C.F8 then dep_008F6328.F1C.dep_004A95B4(M);
  if M > dep_008F6328.F20.F8 then dep_008F6328.F20.dep_004A95B4(M);
  if F148 then dep_008F6328.F24.dep_004A95B4(M)
  else if dep_008F6328.F24 <> nil then dep_008F6328.F24.dep_004A95B4(0);
end;
end.
