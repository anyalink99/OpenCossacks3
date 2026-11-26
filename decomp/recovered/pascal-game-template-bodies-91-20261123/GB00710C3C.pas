unit GB00710C3C;
{$G+}
interface
uses GC00710C3C;
type
TW50 = class(TObject)
  Pad0: array[0..$143] of Byte;
  F148: Integer;
end;
TW54 = class(TObject)
  procedure dep_0057D290(P: Integer);
  procedure dep_0057C5C8(P: Integer);
  procedure dep_0057C5A8(P: Integer);
  procedure dep_0057C668(P: Integer);
  procedure dep_0057D2F4;
end;
TW70 = class(TObject)
  procedure dep_0050ACA8(B: Boolean);
end;
TWG = class(TObject)
  procedure dep_00707DDC(P: Integer; B: Boolean);
end;
TV00710C3C = class(TObject)
  Pad0: array[0..$4B] of Byte;
  F50: TW50;
  F54: TW54;
  Pad1: array[0..$17] of Byte;
  F70: TW70;
  Pad2: array[0..3] of Byte;
  F78: AnsiString;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual;
  constructor V11(B: TObject); virtual;
  procedure dep_00711178(const S: AnsiString);
  procedure dep_00717ABC(B: Boolean);
  procedure dep_00717AE8(B: Boolean);
  constructor Create(AOwner: TObject; S: AnsiString; P3, P4, P5: Integer);
end;
function dep_00705944: TWG;
function dep_006079C0: Cardinal;
implementation
procedure TW54.dep_0057D290(P: Integer); begin end;
procedure TW54.dep_0057C5C8(P: Integer); begin end;
procedure TW54.dep_0057C5A8(P: Integer); begin end;
procedure TW54.dep_0057C668(P: Integer); begin end;
procedure TW54.dep_0057D2F4; begin end;
procedure TW70.dep_0050ACA8(B: Boolean); begin end;
procedure TWG.dep_00707DDC(P: Integer; B: Boolean); begin end;
procedure TV00710C3C.V0; begin end; procedure TV00710C3C.V1; begin end; procedure TV00710C3C.V2; begin end;
procedure TV00710C3C.V3; begin end; procedure TV00710C3C.V4; begin end; procedure TV00710C3C.V5; begin end;
procedure TV00710C3C.V6; begin end; procedure TV00710C3C.V7; begin end; procedure TV00710C3C.V8; begin end;
procedure TV00710C3C.V9; begin end; procedure TV00710C3C.V10; begin end;
constructor TV00710C3C.V11(B: TObject); begin end;
procedure TV00710C3C.dep_00711178(const S: AnsiString); begin end;
procedure TV00710C3C.dep_00717ABC(B: Boolean); begin end;
procedure TV00710C3C.dep_00717AE8(B: Boolean); begin end;
function dep_00705944: TWG; begin Result := nil; end;
function dep_006079C0: Cardinal; begin Result := 0; end;
constructor TV00710C3C.Create(AOwner: TObject; S: AnsiString; P3, P4, P5: Integer);
begin
  P3 := P3;
  P3 := P3;
  P3 := P3;
  P3 := P3;
  P3 := P3;
  P3 := P3;
  P3 := P3;
  P3 := P3;
  P3 := P3;
  P3 := P3;
  P3 := P3;
  P3 := P3;
  P3 := P3;
  P3 := P3;
  P3 := P3;
  P3 := P3;
  V11(AOwner);
  F70.dep_0050ACA8(False);
  F54.dep_0057D290(P3);
  F54.dep_0057C5C8(P4);
  F54.dep_0057C5A8(P5);
  F54.dep_0057C668(P3);
  dep_00711178(S);
  F78 := S;
  dep_00705944.dep_00707DDC(F50.F148, True);
  F70.dep_0050ACA8(True);
  F54.dep_0057D2F4;
  if (dep_006079C0 < 4) or (dep_008F27F4 < 6) then begin
    dep_00717ABC(False);
    dep_00717AE8(False);
  end else begin
    dep_00717ABC(True);
    dep_00717AE8(True);
  end;
end;
end.
