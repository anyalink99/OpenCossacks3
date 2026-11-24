unit GB0086AF00W1;
interface
type TR16 = record D0: Integer; D1: Integer; D2: Integer; D3: Integer; end;
type
TW0086AF00_0 = class;
TV0086AF00 = class;
TW0086AF00_0 = class(TObject)
  Pad0: array[0..387] of Byte;
  F188: Byte;
  F189: Byte;
  Pad1: array[0..1] of Byte;
  F18C: Integer;
  F190: Integer;
  F194: Integer;
  F198: Integer;
  F19C: TR16;
  F1AC: TR16;
  F1BC: AnsiString;
  F1C0: AnsiString;
  Pad2: array[0..4] of Byte;
  F1C9: Byte;
  Pad3: array[0..1] of Byte;
  F1CC: TR16;
  F1DC: TR16;
  F1EC: TR16;
  F1FC: TR16;
end;
TV0086AF00 = class(TObject)
  Pad0: array[0..387] of Byte;
  F188: Byte;
  F189: Byte;
  Pad1: array[0..1] of Byte;
  F18C: Integer;
  F190: Integer;
  F194: Integer;
  F198: Integer;
  F19C: TR16;
  F1AC: TR16;
  F1BC: AnsiString;
  F1C0: AnsiString;
  Pad2: array[0..4] of Byte;
  F1C9: Byte;
  Pad3: array[0..1] of Byte;
  F1CC: TR16;
  F1DC: TR16;
  F1EC: TR16;
  F1FC: TR16;
  procedure dep_0086A228(P0: TObject);
  procedure sub_0086AF00(A: TW0086AF00_0);
end;
TC00867434 = class(TW0086AF00_0) end;
implementation
procedure TV0086AF00.dep_0086A228(P0: TObject);
begin end;
procedure TV0086AF00.sub_0086AF00(A: TW0086AF00_0);
begin
  if not (A is TC00867434) then Exit;
  dep_0086A228(A);
with TW0086AF00_0(A) do begin
  Self.F1C0 := F1C0;
  Self.F188 := F188;
  Self.F189 := F189;
  Self.F18C := F18C;
  Self.F190 := F190;
  Self.F194 := F194;
  Self.F198 := F198;
  Self.F19C := F19C;
  Self.F1AC := F1AC;
  Self.F1BC := F1BC;
  Self.F1C9 := F1C9;
  Self.F1CC := F1CC;
  Self.F1DC := F1DC;
  Self.F1EC := F1EC;
  Self.F1FC := F1FC;
end;
end;
end.
