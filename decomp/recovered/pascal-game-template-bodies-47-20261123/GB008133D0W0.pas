unit GB008133D0W0;
interface
type
TV008133D0 = class;
TW008133D0_1 = class;
TV008133D0 = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  Pad1: array[0..7] of Byte;
  FC8: Byte;
  Pad2: array[0..127] of Byte;
  F149: Byte;
  Pad3: array[0..5] of Byte;
  F150: Byte;
  Pad4: array[0..10] of Byte;
  F15C: Byte;
  Pad5: array[0..2] of Byte;
  F160: Integer;
  F164: Integer;
  Pad6: array[0..0] of Byte;
  F169: Byte;
  procedure dep_004CAB18(P0: TObject);
  procedure sub_008133D0(A: TW008133D0_1);
end;
TW008133D0_1 = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  Pad1: array[0..7] of Byte;
  FC8: Byte;
  Pad2: array[0..127] of Byte;
  F149: Byte;
  Pad3: array[0..5] of Byte;
  F150: Byte;
  Pad4: array[0..10] of Byte;
  F15C: Byte;
  Pad5: array[0..2] of Byte;
  F160: Integer;
  F164: Integer;
  Pad6: array[0..0] of Byte;
  F169: Byte;
end;
TC00812660 = class(TW008133D0_1) end;
implementation
procedure TV008133D0.dep_004CAB18(P0: TObject);
begin end;
procedure TV008133D0.sub_008133D0(A: TW008133D0_1);
begin
  dep_004CAB18(A);
  if not (A is TC00812660) then Exit;
with TW008133D0_1(A) do begin
  Self.FAC := FAC;
  Self.FB0 := FB0;
  Self.FB4 := FB4;
  Self.FC8 := FC8;
  Self.FB8 := FB8;
  Self.FBC := FBC;
  Self.F149 := F149;
  Self.F150 := F150;
  Self.F15C := F15C;
  Self.F160 := F160;
  Self.F164 := F164;
  Self.F169 := F169;
end;
end;
end.
