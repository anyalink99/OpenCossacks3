unit GB00762F84W1;
interface
type TR16 = record D0: Integer; D1: Integer; D2: Integer; D3: Integer; end;
type
TW00762F84_0 = class;
TV00762F84 = class;
TW00762F84_2 = class;
TW00762F84_3 = class;
TW00762F84_0 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Integer;
  FAC: Integer;
  FB0: Byte;
  Pad1: array[0..2] of Byte;
  FB4: TR16;
  Pad2: array[0..3] of Byte;
  FC8: Integer;
  FCC: Integer;
  Pad3: array[0..63] of Byte;
  F110: Byte;
  F111: Byte;
  Pad4: array[0..1] of Byte;
  F114: Integer;
  F118: Byte;
  Pad5: array[0..2] of Byte;
  F11C: Integer;
end;
TV00762F84 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Integer;
  FAC: Integer;
  FB0: Byte;
  Pad1: array[0..2] of Byte;
  FB4: TR16;
  FC4: Byte;
  Pad2: array[0..2] of Byte;
  FC8: TW00762F84_2;
  FCC: TW00762F84_3;
  Pad3: array[0..63] of Byte;
  F110: Byte;
  F111: Byte;
  Pad4: array[0..1] of Byte;
  F114: Integer;
  F118: Byte;
  Pad5: array[0..2] of Byte;
  F11C: Integer;
  procedure sub_00762F84(A: TW00762F84_0);
end;
TW00762F84_2 = class(TObject)
  procedure dep_00762210(P0: Integer);
end;
TW00762F84_3 = class(TObject)
  procedure dep_00762D88(P0: Integer);
end;
TC00761EAC = class(TW00762F84_0) end;
implementation
procedure TW00762F84_2.dep_00762210(P0: Integer);
begin end;
procedure TW00762F84_3.dep_00762D88(P0: Integer);
begin end;
procedure TV00762F84.sub_00762F84(A: TW00762F84_0);
begin
  if not (A is TC00761EAC) then Exit;
with TW00762F84_0(A) do begin
  Self.FC8.dep_00762210(FC8);
  Self.FCC.dep_00762D88(FCC);
  Self.FAC := FAC;
  Self.FA8 := FA8;
  Self.FB4 := FB4;
  Self.FB0 := FB0;
  Self.F110 := F110;
  Self.F111 := F111;
  Self.F114 := F114;
  Self.F118 := F118;
  Self.F11C := F11C;
end;
  FC4 := 0;
end;
end.
