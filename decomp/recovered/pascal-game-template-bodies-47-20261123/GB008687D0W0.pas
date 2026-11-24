unit GB008687D0W0;
interface
type
TW008687D0_0 = class;
TV008687D0 = class;
TW008687D0_0 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: Integer;
  FA4: Integer;
  FA8: Integer;
  FAC: Integer;
  FB0: Integer;
  FB4: Byte;
  FB5: Byte;
  Pad1: array[0..1] of Byte;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  Pad2: array[0..0] of Byte;
  FC5: Byte;
  Pad3: array[0..21] of Byte;
  FDC: Integer;
  Pad4: array[0..27] of Byte;
  FFC: AnsiString;
  F100: Byte;
  F101: Byte;
end;
TV008687D0 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: Integer;
  FA4: Integer;
  FA8: Integer;
  FAC: Integer;
  FB0: Integer;
  FB4: Byte;
  FB5: Byte;
  Pad1: array[0..1] of Byte;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  Pad2: array[0..0] of Byte;
  FC5: Byte;
  Pad3: array[0..21] of Byte;
  FDC: Integer;
  Pad4: array[0..27] of Byte;
  FFC: AnsiString;
  F100: Byte;
  F101: Byte;
  procedure dep_004CAB18(P0: TObject);
  procedure sub_008687D0(A: TW008687D0_0);
end;
TC008670D4 = class(TW008687D0_0) end;
implementation
procedure TV008687D0.dep_004CAB18(P0: TObject);
begin end;
procedure TV008687D0.sub_008687D0(A: TW008687D0_0);
begin
  if (A is TC008670D4) then begin
with TW008687D0_0(A) do begin
Self.FA0 := FA0;
Self.FA4 := FA4;
Self.FB0 := FB0;
Self.FB5 := FB5;
Self.FB4 := FB4;
Self.FB8 := FB8;
Self.FBC := FBC;
Self.FA8 := FA8;
Self.FAC := FAC;
Self.FC0 := FC0;
Self.FC5 := FC5;
Self.FDC := FDC;
Self.FFC := FFC;
Self.F100 := F100;
Self.F101 := F101;
end;
end else begin
dep_004CAB18(A);
end;
end;
end.
