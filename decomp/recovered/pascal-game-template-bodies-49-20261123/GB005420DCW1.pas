unit GB005420DCW1;
interface
type
TW005420DC_0 = class;
TV005420DC = class;
TW005420DC_0 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad1: array[0..7] of Byte;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  FC4: Integer;
  FC8: Byte;
  Pad2: array[0..6] of Byte;
  FD0: Byte;
end;
TV005420DC = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad1: array[0..23] of Byte;
  FC8: Byte;
  Pad2: array[0..6] of Byte;
  FD0: Byte;
  procedure dep_005428DC(P0: Integer);
  procedure dep_005428E8(P0: Integer);
  procedure dep_005428F4(P0: Integer);
  procedure dep_00542900(P0: Integer);
  procedure dep_004CD084(P0: TObject);
  procedure sub_005420DC(A: TW005420DC_0);
end;
TC00541B78 = class(TW005420DC_0) end;
implementation
procedure TV005420DC.dep_005428DC(P0: Integer);
begin end;
procedure TV005420DC.dep_005428E8(P0: Integer);
begin end;
procedure TV005420DC.dep_005428F4(P0: Integer);
begin end;
procedure TV005420DC.dep_00542900(P0: Integer);
begin end;
procedure TV005420DC.dep_004CD084(P0: TObject);
begin end;
procedure TV005420DC.sub_005420DC(A: TW005420DC_0);
begin
  if (A is TC00541B78) then begin
with TW005420DC_0(A) do begin
dep_005428DC(FB8);
dep_005428E8(FBC);
dep_005428F4(FC0);
dep_00542900(FC4);
Self.FA8 := FA8;
Self.FAC := FAC;
Self.FC8 := FC8;
Self.FD0 := FD0;
end;
end else begin
dep_004CD084(A);
end;
end;
end.
