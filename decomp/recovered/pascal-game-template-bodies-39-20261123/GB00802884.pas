unit GB00802884;
interface
type
TV00802884 = class;
TW00802884_1 = class;
TV00802884 = class(TObject)
  Pad0: array[0..56299] of Byte;
  FDBF0: Integer;
  Pad1: array[0..3] of Byte;
  FDBF8: Single;
  FDBFC: Boolean;
  Pad2: array[0..2] of Byte;
  FDC00: Boolean;
  Pad3: array[0..19] of Byte;
  FDC15: Boolean;
  procedure dep_004CBB04(P0: TObject);
  function dep_00802774: Boolean;
  procedure dep_008028EC(P0: Integer; P1: Single; P2: Single; P3: Single);
  procedure sub_00802884(A: TW00802884_1);
end;
TW00802884_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Single;
  FC: Single;
end;
implementation
procedure TV00802884.dep_004CBB04(P0: TObject);
begin end;
function TV00802884.dep_00802774: Boolean;
begin Result := False; end;
procedure TV00802884.dep_008028EC(P0: Integer; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV00802884.sub_00802884(A: TW00802884_1);
begin
  dep_004CBB04(A);
  if FDBF0 = 0 then Exit;
  if FDC15 then begin
if dep_00802774 then begin
FDBFC := True;
FDC00 := False;
end else begin
FDC00 := True;
end;
end;
  if not FDBFC then Exit;
  dep_008028EC(FDBF0, FDBF8, A.FC, A.F8);
end;
end.
