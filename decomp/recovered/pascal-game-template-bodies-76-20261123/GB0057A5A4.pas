unit GB0057A5A4;
interface
type
TRec = record
  Pad0: array[0..$67] of Byte;
  F68: Integer;
  F6C: Integer;
  F70: Integer;
  F74: Integer;
  F78: Integer;
  Pad1: array[0..$1F] of Byte;
end;
TEntry = packed record
  A: Word;
  B: Word;
  C: Byte;
  D: Byte;
  S: AnsiString;
end;
TArr = array[0..0] of TEntry;
PArr = ^TArr;
PEntry = ^TEntry;
var
  dep_008F701C: Integer;
  dep_00903874: PArr;
function dep_004087E4(var R: TRec; N: Integer): Integer; stdcall;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
procedure sub_0057A5A4(R: TRec);
implementation
{$R-}
function dep_004087E4(var R: TRec; N: Integer): Integer; stdcall; begin Result := 0; end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin end;
procedure sub_0057A5A4(R: TRec);
var I: Integer; P: PEntry;
begin
  for I := 1 to dep_008F701C - 1 do
  begin
    P := @dep_00903874^[I];
    if (P.C = R.F68) and (P.A = R.F6C) and (P.B = R.F70) and (P.D = R.F78) then
      Exit;
  end;
  if dep_004087E4(R, 6) <> 0 then
    Exit;
  P := @dep_00903874^[dep_008F701C];
  begin
    P.C := R.F68;
    P.A := R.F6C;
    P.B := R.F70;
    P.D := R.F78;
    P.S := dep_0040DDF8('%d x %d, %d bpp', [R.F6C, R.F70, R.F68]);
  end;
  Inc(dep_008F701C);
end;
end.
