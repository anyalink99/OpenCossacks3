unit GB004D0F88;
interface
type
TS = set of 0..7;
TW1 = class(TObject)
  procedure dep_004BFFF8(S: TS);
  procedure dep_004BFD70(A: Integer);
  procedure dep_004BFE48(A: Integer);
  procedure dep_004BFEB4(A: Integer);
  procedure dep_004BFDDC(A: Integer);
  procedure dep_004BFF20(A: Integer);
  procedure dep_004BFF8C(A: Integer);
  procedure dep_004C0070(B: Boolean);
  procedure dep_004BFB54(B: Boolean);
  procedure dep_004BFBC0(B: Boolean);
  procedure dep_004BFC2C(B: Boolean);
  procedure dep_004BFC98(B: Boolean);
  procedure dep_004BFD04(B: Boolean);
end;
{$A1}
TV004D0F88 = class(TObject)
  Pad0: array[0..$120-5] of Byte;
  F120: Boolean;
  F121: Byte;
  F122: Byte;
  F123: TS;
  Pad1: array[0..$130-$124-1] of Byte;
  F130: Integer;
  F134: Boolean;
  F135: Boolean;
  F136: Boolean;
  F137: Boolean;
  F138: Boolean;
  procedure dep_004D0F68;
  procedure sub_004D0F88(R: TW1);
end;
{$A8}
var dep_008F4DFC: array[Byte] of Integer; dep_008F4E14: array[Byte] of Integer;
implementation
procedure TW1.dep_004BFFF8(S: TS); begin end;
procedure TW1.dep_004BFD70(A: Integer); begin end;
procedure TW1.dep_004BFE48(A: Integer); begin end;
procedure TW1.dep_004BFEB4(A: Integer); begin end;
procedure TW1.dep_004BFDDC(A: Integer); begin end;
procedure TW1.dep_004BFF20(A: Integer); begin end;
procedure TW1.dep_004BFF8C(A: Integer); begin end;
procedure TW1.dep_004C0070(B: Boolean); begin end;
procedure TW1.dep_004BFB54(B: Boolean); begin end;
procedure TW1.dep_004BFBC0(B: Boolean); begin end;
procedure TW1.dep_004BFC2C(B: Boolean); begin end;
procedure TW1.dep_004BFC98(B: Boolean); begin end;
procedure TW1.dep_004BFD04(B: Boolean); begin end;
procedure TV004D0F88.dep_004D0F68; begin end;
procedure TV004D0F88.sub_004D0F88(R: TW1);
var S: TS; C, D, A: Integer;
begin
  S := [];
  if 0 in F123 then S := S + [0];
  if 4 in F123 then S := S + [1];
  if 6 in F123 then A := 0 else A := dep_008F4DFC[F122];
  if 1 in F123 then C := 8 else C := 0;
  if 5 in F123 then D := 8 else D := 0;
  R.dep_004BFFF8(S);
  R.dep_004BFD70(A);
  R.dep_004BFE48(dep_008F4E14[F121]);
  R.dep_004BFEB4(C);
  R.dep_004BFDDC(D);
  R.dep_004BFF20(F130);
  R.dep_004BFF8C(0);
  R.dep_004C0070(F120);
  R.dep_004BFB54(F134);
  R.dep_004BFBC0(F135);
  R.dep_004BFC2C(F136);
  R.dep_004BFC98(F137);
  R.dep_004BFD04(F138);
  dep_004D0F68;
end;
end.
