unit GB0057E218;
interface
type
TX = class(TObject)
  Pad: array[0..$270-5] of Byte;
  F270: Integer;
  F274: Integer;
  F278: Integer;
  F27C: Integer;
  F280: Integer;
  F284: Boolean;
  procedure sub_0057E218(Value: Boolean);
end;
implementation
procedure TX.sub_0057E218(Value: Boolean);
begin
  if F284 <> Value then begin
    F284 := Value;
    if not F284 then begin
      F27C := F274;
      F280 := 0;
    end else begin
      F27C := F270;
      F280 := 0;
    end;
  end;
end;
end.
