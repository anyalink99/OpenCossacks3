unit GB0076147CW0;
interface
type
TW0076147C_0 = class;
TV0076147C = class;
TW0076147C_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: AnsiString;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
end;
TV0076147C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..3] of Byte;
  F14: AnsiString;
  procedure dep_007610FC(P0: Integer);
  procedure dep_0076110C(P0: Integer);
  procedure dep_00761110(P0: Integer);
  procedure dep_00761114(P0: Integer);
  procedure dep_00761124(P0: Integer);
  procedure dep_00761134(P0: Integer);
  procedure dep_00761144(P0: Integer);
  procedure dep_00761154(P0: Integer);
  procedure dep_00761164(P0: Integer);
  procedure dep_007611EC(P0: Integer);
  procedure sub_0076147C(A: TW0076147C_0);
end;
TC0075F000 = class(TW0076147C_0) end;
implementation
procedure TV0076147C.dep_007610FC(P0: Integer);
begin end;
procedure TV0076147C.dep_0076110C(P0: Integer);
begin end;
procedure TV0076147C.dep_00761110(P0: Integer);
begin end;
procedure TV0076147C.dep_00761114(P0: Integer);
begin end;
procedure TV0076147C.dep_00761124(P0: Integer);
begin end;
procedure TV0076147C.dep_00761134(P0: Integer);
begin end;
procedure TV0076147C.dep_00761144(P0: Integer);
begin end;
procedure TV0076147C.dep_00761154(P0: Integer);
begin end;
procedure TV0076147C.dep_00761164(P0: Integer);
begin end;
procedure TV0076147C.dep_007611EC(P0: Integer);
begin end;
procedure TV0076147C.sub_0076147C(A: TW0076147C_0);
begin
  if not (A is TC0075F000) then Exit;
with TW0076147C_0(A) do begin
  dep_007610FC(F18);
  dep_0076110C(F1C);
  dep_00761110(F20);
  dep_00761114(F24);
  dep_00761124(F28);
  dep_00761134(F2C);
  dep_00761144(F30);
  dep_00761154(F34);
  dep_00761164(F38);
  Self.F14 := F14;
  Self.FC := FC;
  dep_007611EC(F10);
end;
end;
end.
