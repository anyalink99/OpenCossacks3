unit GB005A86D8;
interface
type TMP005A86D8_288 = procedure(P0: TObject) of object;
type
TV005A86D8 = class;
TV005A86D8 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad1: array[0..443] of Byte;
  F26C: Integer;
  F270: Integer;
  F274: Single;
  F278: Integer;
  Pad2: array[0..11] of Byte;
  F288: TMP005A86D8_288;
  F290: Boolean;
  procedure dep_00867DA4(P0: Byte);
  procedure sub_005A86D8(A: Integer);
end;
implementation
procedure TV005A86D8.dep_00867DA4(P0: Byte);
begin end;
procedure TV005A86D8.sub_005A86D8(A: Integer);
begin
  if F290 then begin
if A = F270 then begin
F274 := (F274 - F278);
if F274 < 0.0 then begin
F274 := 0.0;
end;
end else begin
if A = F26C then begin
F274 := (F278 + F274);
if FA8 < F274 then begin
F274 := FA8;
end;
end;
end;
end else begin
if A = F270 then begin
F274 := (F274 - F278);
if F274 < 0.0 then begin
F274 := 0.0;
end;
end else begin
if A = F26C then begin
F274 := (F278 + F274);
if FAC < F274 then begin
F274 := FAC;
end;
end;
end;
end;
  if Assigned(F288) then begin
F288(Self);
end;
  dep_00867DA4(11);
end;
end.
