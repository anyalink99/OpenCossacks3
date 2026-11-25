unit GB007D1F6C;
interface
type
TV007D1F6C = class;
TW007D1F6C_1 = class;
TW007D1F6C_2 = class;
TW007D1F6C_3 = class;
TV007D1F6C = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW007D1F6C_1;
  Pad1: array[0..60] of Byte;
  F49: Byte;
  Pad2: array[0..161] of Byte;
  FEC: Integer;
  procedure sub_007D1F6C(A: Integer);
end;
TW007D1F6C_1 = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: TW007D1F6C_3;
  Pad1: array[0..43] of Byte;
  FD4: TW007D1F6C_2;
  procedure dep_007C804C(P0: Integer; P1: Integer; P2: Integer);
end;
TW007D1F6C_2 = class(TObject)
  procedure dep_0086F894(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer);
end;
TW007D1F6C_3 = class(TObject)
  Pad0: array[0..291] of Byte;
  F128: Boolean;
  procedure dep_00569D28;
  procedure dep_0056A49C(var P0; var P1; var P2);
  procedure dep_0056A4EC(P0: Integer; P1: Integer; P2: Integer);
end;
procedure dep_007C804C(P0: TObject; P1: Integer; P2: Integer; P3: Integer);
implementation
procedure TW007D1F6C_1.dep_007C804C(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure TW007D1F6C_2.dep_0086F894(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer);
begin end;
procedure TW007D1F6C_3.dep_00569D28;
begin end;
procedure TW007D1F6C_3.dep_0056A49C(var P0; var P1; var P2);
begin end;
procedure TW007D1F6C_3.dep_0056A4EC(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure dep_007C804C(P0: TObject; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure TV007D1F6C.sub_007D1F6C(A: Integer);
var L0: TW007D1F6C_1; S0: Boolean; S4: Integer; S8: Integer; SC: Integer; L1: TW007D1F6C_1;
begin
  if (F49 and 1) <> 0 then begin
if FEC = 0 then begin
F8.FD4.dep_0086F894(A, 0, 0, 0, 0);
end else begin
L0 := F8;
S0 := L0.FA4.F128;
L0.FA4.F128 := False;
L0.FA4.dep_00569D28;
L0.FA4.dep_0056A49C(S4, S8, SC);
L0.FD4.dep_0086F894(A, 0, 0, 0, 0);
L0.FA4.dep_0056A4EC(S4, S8, SC);
L0.FA4.F128 := S0;
end;
end else begin
if FEC = 0 then begin
F8.dep_007C804C(A, 0, 1);
end else begin
L1 := F8;
S0 := L1.FA4.F128;
L1.FA4.F128 := False;
L1.FA4.dep_00569D28;
dep_007C804C(L1, A, 0, 0);
L1.FA4.F128 := S0;
end;
end;
end;
end.
