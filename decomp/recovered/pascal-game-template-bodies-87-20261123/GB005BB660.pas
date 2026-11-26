unit GB005BB660;
interface
type
PSA = ^TSA;
TSA = array[0..0] of Single;
TXPerfView = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad1: array[0..$A8-$65-1] of Byte;
  FA8: Integer;
  Pad2: array[0..$210-$AC-1] of Byte;
  F210: Boolean;
  Pad3: array[0..$218-$211-1] of Byte;
  F218: PSA;
  F21C: Integer;
  procedure dep_00869674(var D: Double);
  procedure sub_005BB660(var D: Double);
end;
implementation
procedure TXPerfView.dep_00869674(var D: Double); begin end;
procedure TXPerfView.sub_005BB660(var D: Double);
begin
  if F64 then begin
    if not F210 then begin
      F218^[F21C] := D;
      Inc(F21C);
      if F21C >= FA8 then F21C := 0;
    end;
    dep_00869674(D);
  end;
end;
end.