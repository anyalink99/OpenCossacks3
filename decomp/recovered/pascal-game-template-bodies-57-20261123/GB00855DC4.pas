unit GB00855DC4;
interface
type
TV00855DC4 = class;
TW00855DC4_1 = class;
TW00855DC4_2 = class;
TV00855DC4 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: TW00855DC4_2;
  F4C: TW00855DC4_1;
  Pad1: array[0..263] of Byte;
  F158: Integer;
  F15C: Integer;
  function dep_00855FD8: Integer;
  function dep_00855FE0: Boolean;
  procedure sub_00855DC4;
end;
TW00855DC4_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004C06C0;
end;
TW00855DC4_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  procedure dep_004C0710;
  procedure dep_004C18C0(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
end;
procedure dep_004AFB0C(P0: Integer; P1: Integer); stdcall;
procedure dep_004AFC4C(P0: Integer; P1: Integer; P2: Integer); stdcall;
procedure dep_004AFC34(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer; P6: Integer; P7: Integer; P8: Integer); stdcall;
implementation
function TV00855DC4.dep_00855FD8: Integer;
begin Result := 0; end;
function TV00855DC4.dep_00855FE0: Boolean;
begin Result := False; end;
procedure TW00855DC4_1.dep_004C06C0;
begin end;
procedure TW00855DC4_2.dep_004C0710;
begin end;
procedure TW00855DC4_2.dep_004C18C0(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
begin end;
procedure dep_004AFB0C(P0: Integer; P1: Integer); stdcall;
begin end;
procedure dep_004AFC4C(P0: Integer; P1: Integer; P2: Integer); stdcall;
begin end;
procedure dep_004AFC34(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer; P6: Integer; P7: Integer; P8: Integer); stdcall;
begin end;
procedure TV00855DC4.sub_00855DC4;
begin
  if F4C = nil then Exit;
  if F4C.F8 <> 0 then Exit;
  F4C.dep_004C06C0;
  dep_004AFB0C(dep_00855FD8, F4C.F8);
  dep_004AFC4C(dep_00855FD8, 10242, 33071);
  dep_004AFC4C(dep_00855FD8, 10243, 33071);
  dep_004AFC4C(dep_00855FD8, 10241, 9729);
  dep_004AFC4C(dep_00855FD8, 10240, 9729);
  dep_004AFC34(dep_00855FD8, 0, 32856, F158, F15C, 0, 6408, 5121, 0);
  if not dep_00855FE0 then Exit;
  F48.dep_004C0710;
  F48.dep_004C18C0(dep_00855FD8, F4C.F8, F158, F15C, F48.F10, 0);
end;
end.
