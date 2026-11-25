unit GB007A8C3C;
interface
type
TS = set of 0..15;
TVec3 = record X, Y, Z: Single; end;
TV007A8C3C = class(TObject)
  Pad0: array[0..531] of Byte;
  F218: Single;
  Pad1: array[0..3] of Byte;
  F220: Single;
  F224: Single;
  Pad2: array[0..11] of Byte;
  F234: Single;
  Pad3: array[0..55] of Byte;
  F270: TVec3;
  F27C: TVec3;
  F288: Single;
  F28C: Single;
  F290: Single;
  Pad4: array[0..7] of Byte;
  F29C: TS;
  procedure sub_007A8C3C(B: Boolean);
end;
implementation
procedure TV007A8C3C.sub_007A8C3C(B: Boolean);
begin
  if B then begin
    if 2 in F29C then begin
      if not (1 in F29C) then Exit;
      F29C := F29C - [1];
    end else begin
      F288 := 0;
      F27C := F270;
    end;
    if 1E-6 > F234 then begin
      F288 := F218;
      F29C := F29C + [2];
    end else
      F29C := F29C + [0, 2];
    F28C := F220;
    F290 := F224;
  end else if (2 in F29C) and not (1 in F29C) then begin
    F29C := F29C - [0];
    F29C := F29C + [1];
    F28C := 0;
    F290 := 0;
  end;
end;
end.
