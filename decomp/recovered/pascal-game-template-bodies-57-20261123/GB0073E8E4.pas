unit GB0073E8E4;
interface
type TMP0073E8E4_1D8 = procedure(P0: TObject; P1: Byte) of object;
type
TV0073E8E4 = class;
TW0073E8E4_1 = class;
TW0073E8E4_2 = class;
TV0073E8E4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..342] of Byte;
  F164: TW0073E8E4_2;
  Pad2: array[0..111] of Byte;
  F1D8: TMP0073E8E4_1D8;
  function dep_0073EA34: TW0073E8E4_1;
  procedure dep_0073E750;
  procedure sub_0073E8E4;
end;
TW0073E8E4_1 = class(TObject)
  Pad0: array[0..171] of Byte;
  FB0: Single;
  FB4: Single;
  Pad1: array[0..15] of Byte;
  FC8: Single;
  FCC: Single;
end;
TW0073E8E4_2 = class(TObject)
  procedure dep_0075E264(P0: Byte; P1: Single; P2: Single; P3: Single; P4: Single);
end;
implementation
function TV0073E8E4.dep_0073EA34: TW0073E8E4_1;
begin Result := nil; end;
procedure TV0073E8E4.dep_0073E750;
begin end;
procedure TW0073E8E4_2.dep_0075E264(P0: Byte; P1: Single; P2: Single; P3: Single; P4: Single);
begin end;
procedure TV0073E8E4.sub_0073E8E4;
begin
  if FC = 8 then Exit;
  F164.dep_0075E264(1, dep_0073EA34.FB0, dep_0073EA34.FB4, dep_0073EA34.FC8, dep_0073EA34.FCC);
  if Assigned(F1D8) then begin
F1D8(Self, 2);
end;
  dep_0073E750;
end;
end.
