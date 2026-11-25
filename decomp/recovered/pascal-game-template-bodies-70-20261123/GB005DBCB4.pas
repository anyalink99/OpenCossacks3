unit GB005DBCB4;
interface
type
TR = record A: array[0..3] of Integer; end;
TW1 = class(TObject)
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
  procedure V30(const P: TR); virtual;
end;
TW2 = class(TObject)
  Pad0: array[0..387] of Byte;
  F188: TW1;
end;
TW4 = class(TObject)
  procedure dep_00596D24(const P: TR);
end;
TW3 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW4;
end;
TV005DBCB4 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW1;
  Pad1: array[0..75] of Byte;
  FAC: TW1;
  Pad2: array[0..7] of Byte;
  FB8: TW3;
  Pad3: array[0..11] of Byte;
  FC8: TW1;
  FCC: TW1;
  Pad4: array[0..0] of Byte;
  FD1: Boolean;
  FD2: Boolean;
  Pad5: array[0..28] of Byte;
  FF0: TW1;
  Pad6: array[0..35] of Byte;
  F118: TW1;
  F11C: TW2;
  F120: TW1;
  F124: TW1;
  F128: TW1;
  F12C: TW1;
  Pad7: array[0..7] of Byte;
  F138: TW1;
  F13C: TW1;
  procedure dep_004CBB04(const P: TR);
  procedure sub_005DBCB4(const P: TR);
end;
procedure dep_004CFEF4(A: TW1);
procedure dep_004CFEF8(A: TW1);
procedure dep_005BB6A8(A: TW1);
function dep_005BB6D4(A: TW1): Single;
implementation
procedure dep_004CFEF4(A: TW1);
begin end;
procedure dep_004CFEF8(A: TW1);
begin end;
procedure dep_005BB6A8(A: TW1);
begin end;
function dep_005BB6D4(A: TW1): Single;
begin Result := 0; end;
procedure TW1.V0;
begin end;
procedure TW1.V1;
begin end;
procedure TW1.V2;
begin end;
procedure TW1.V3;
begin end;
procedure TW1.V4;
begin end;
procedure TW1.V5;
begin end;
procedure TW1.V6;
begin end;
procedure TW1.V7;
begin end;
procedure TW1.V8;
begin end;
procedure TW1.V9;
begin end;
procedure TW1.V10;
begin end;
procedure TW1.V11;
begin end;
procedure TW1.V30(const P: TR);
begin end;
procedure TW4.dep_00596D24(const P: TR);
begin end;
procedure TV005DBCB4.dep_004CBB04(const P: TR);
begin end;
procedure TV005DBCB4.sub_005DBCB4(const P: TR);
begin
  dep_004CFEF4(F5C);
  dep_005BB6A8(F12C);
  if FD1 then
    if FD2 then begin
      FAC.V30(P);
      FC8.V30(P);
      FCC.V30(P);
      F13C.V30(P);
      FF0.V30(P);
      F138.V30(P);
      F124.V30(P);
      F128.V30(P);
      F12C.V30(P);
      F118.V30(P);
      F11C.F188.V30(P);
      F120.V30(P);
    end else begin
      dep_004CBB04(P);
      FB8.FC8.dep_00596D24(P);
    end;
  dep_005BB6D4(F12C);
  dep_004CFEF8(F5C);
end;
end.
