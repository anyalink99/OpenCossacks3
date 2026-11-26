unit GB00840220;
//keep ["TC00837CB8"]
interface
type
TR = record X, Y, Z: Single; end;
TC00837CB8 = class(TObject)
  F4, F8: Integer;
  FC: TR;
  F18: TR;
  procedure dep_00839454(P: TObject);
  procedure sub_00840220(P: TObject);
end;
implementation
procedure TC00837CB8.dep_00839454(P: TObject); begin end;
procedure TC00837CB8.sub_00840220(P: TObject);
begin
  dep_00839454(P);
  if (P <> nil) and (P is TC00837CB8) then
    with TC00837CB8(P) do begin
      Self.FC := FC;
      Self.F18 := F18;
    end;
end;
end.
