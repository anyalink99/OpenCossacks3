unit GB0084FE78;
interface
type
TVec = record X, Y, Z, W: Single; end;
TPers = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TPers); virtual;
end;
TPart = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Byte;
  FA4: Pointer;
  FA8: TVec;
  FB8: TVec;
  FC8: TVec;
  FD8: TVec;
  FE8: AnsiString;
  FEC: Integer;
  FF0: AnsiString;
  FF4: Integer;
  FF8: AnsiString;
  FFC: Integer;
  F100, F104, F108: Integer;
end;
TArr = array[0..0] of TPart;
PArr = ^TArr;
TV0084FE78 = class(TObject)
  F4: AnsiString;
  F8: array[0..$70] of PArr;
  Pad0: array[0..$390-$1CC-1] of Byte;
  F390: AnsiString;
  Pad1: array[0..$3A8-$394-1] of Byte;
  F3A8: Integer;
  F3AC: Byte;
  F3B0: Integer;
  F3B4: Byte;
  F3B8, F3BC, F3C0, F3C4, F3C8: Integer;
  F3CC: array[0..$70] of Byte;
  procedure dep_00850060;
  function dep_00850420(const S: AnsiString; B: Boolean; const R: TVec): TPart;
  procedure CopyFrom(Src: TV0084FE78);
end;
procedure dep_004A229C(var D: TVec; const S: TVec);
implementation
procedure TPers.V0; begin end;
procedure TPers.V1; begin end;
procedure TPers.Assign(Source: TPers); begin end;
procedure TV0084FE78.dep_00850060; begin end;
function TV0084FE78.dep_00850420(const S: AnsiString; B: Boolean; const R: TVec): TPart; begin Result := nil; end;
procedure dep_004A229C(var D: TVec; const S: TVec); begin end;
procedure TV0084FE78.CopyFrom(Src: TV0084FE78);
var I, J: Integer; It, N: TPart;
begin
  if Src <> nil then begin
    dep_00850060;
    F4 := Src.F4;
    F390 := Src.F390;
    F3A8 := Src.F3A8;
    F3AC := Src.F3AC;
    F3B0 := Src.F3B0;
    F3B4 := Src.F3B4;
    F3B8 := Src.F3B8;
    F3BC := Src.F3BC;
    F3C0 := Src.F3C0;
    F3C4 := Src.F3C4;
    F3C8 := Src.F3C8;
    for I := 0 to $70 do
      for J := 0 to Src.F3CC[I] - 1 do begin
        It := Src.F8[I]^[J];
        N := dep_00850420(It.FF0, True, It.FC8);
        N.FA0 := It.FA0;
        if (N.FA4 <> nil) and (It.FA4 <> nil) then TPers(N.FA4).Assign(TPers(It.FA4));
        dep_004A229C(N.FA8, It.FA8);
        dep_004A229C(N.FB8, It.FB8);
        dep_004A229C(N.FC8, It.FC8);
        dep_004A229C(N.FD8, TPart(Src).FD8);
        N.FE8 := It.FE8;
        N.FEC := F3A8;
        N.FF0 := It.FF0;
        N.FF8 := It.FF8;
        N.F100 := It.F100;
        N.F104 := It.F104;
        N.F108 := It.F108;
      end;
  end;
end;
end.
