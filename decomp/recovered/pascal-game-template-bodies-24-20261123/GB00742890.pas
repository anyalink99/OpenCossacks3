unit GB00742890;
interface
type
TV00742890 = class;
TW00742890_1 = class;
TV00742890 = class(TObject)
  Pad0: array[0..207] of Byte;
  FD4: Byte;
  Pad1: array[0..34] of Byte;
  FF8: Integer;
  Pad2: array[0..7] of Byte;
  F104: Byte;
  function dep_007415A0(P0: Byte): Boolean;
  function dep_00742070: Integer;
  procedure dep_0074155C(P0: Byte);
  function dep_00740724: TW00742890_1;
  procedure sub_00742890(A: Boolean);
end;
TW00742890_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14(P0: Integer); virtual;
end;
procedure dep_00795CCC(P0: Integer; P1: Integer);
implementation
function TV00742890.dep_007415A0(P0: Byte): Boolean;
begin Result := False; end;
function TV00742890.dep_00742070: Integer;
begin Result := 0; end;
procedure TV00742890.dep_0074155C(P0: Byte);
begin end;
function TV00742890.dep_00740724: TW00742890_1;
begin Result := nil; end;
procedure TW00742890_1.V0;
begin end;
procedure TW00742890_1.V1;
begin end;
procedure TW00742890_1.V2;
begin end;
procedure TW00742890_1.V3;
begin end;
procedure TW00742890_1.V4;
begin end;
procedure TW00742890_1.V5;
begin end;
procedure TW00742890_1.V6;
begin end;
procedure TW00742890_1.V7;
begin end;
procedure TW00742890_1.V8;
begin end;
procedure TW00742890_1.V9;
begin end;
procedure TW00742890_1.V10;
begin end;
procedure TW00742890_1.V11;
begin end;
procedure TW00742890_1.V12;
begin end;
procedure TW00742890_1.V13;
begin end;
procedure TW00742890_1.V14(P0: Integer);
begin end;
procedure dep_00795CCC(P0: Integer; P1: Integer);
begin end;
procedure TV00742890.sub_00742890(A: Boolean);
begin
  if dep_007415A0(2) then begin
FD4 := 0;
dep_00795CCC(dep_00742070, 0);
dep_0074155C(2);
F104 := 0;
if A then begin
FF8 := 0;
end;
end;
  if not dep_007415A0(1) then Exit;
  FD4 := 0;
  dep_00740724.V14(0);
  dep_0074155C(1);
  F104 := 0;
  if not A then Exit;
  FF8 := 0;
end;
end.
