unit GB005A62F0;
{$G+}
interface
uses GC005A62F0;
type
TIconRec = record
  fIcon: LongBool;
  xHotspot: Integer;
  yHotspot: Integer;
  hbmMask: Cardinal;
  hbmColor: Cardinal;
end;
PBytes = ^TBytes;
TBytes = array[0..32767] of Byte;
TCanv = class(TObject)
  procedure dep_00432BE8(X, Y: Integer; Color: Cardinal);
end;
TD00437030 = class(TObject)
  constructor dep_00437030;
  procedure v00; virtual;
  procedure v04; virtual;
  procedure v08; virtual;
  procedure v0C; virtual;
  procedure v10; virtual;
  procedure v14; virtual;
  procedure v18; virtual;
  procedure v1C; virtual;
  function v20: Integer; virtual;
  procedure v24; virtual;
  procedure v28; virtual;
  function v2C: Integer; virtual;
  procedure v30; virtual;
  procedure v34(H: Integer); virtual;
  procedure v38; virtual;
  procedure v3C; virtual;
  procedure v40(W: Integer); virtual;
  procedure v44; virtual;
  procedure v48; virtual;
  procedure v4C; virtual;
  procedure v50; virtual;
  procedure v54; virtual;
  procedure v58; virtual;
  procedure v5C; virtual;
  procedure v60; virtual;
  function v64: Cardinal; virtual;
  procedure dep_004386F4(F: Byte);
  function dep_00437770(Row: Integer): PBytes;
  function dep_00437600: TCanv;
end;
TC0043087C = class(TD00437030) end;
TD004E6624 = class(TObject)
  class procedure dep_004E6624(const S: AnsiString; B: TD00437030; X: Integer);
end;
TC004E62A8 = class(TD004E6624) end;
TV24 = class(TObject)
  procedure v00; virtual;
  procedure v04; virtual;
  procedure v08; virtual;
  procedure v0C; virtual;
  procedure v10; virtual;
  procedure v14; virtual;
  procedure v18; virtual;
  procedure v1C; virtual;
  procedure v20; virtual;
  procedure v24(const S: AnsiString); virtual;
end;
TR18 = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TV24;
  procedure dep_004EC124(B: Boolean);
end;
TO18 = class(TObject)
  function dep_004EF158: TR18;
end;
TO1C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TO18;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  F14: AnsiString;
  F18: AnsiString;
  F1C: TO1C;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Cardinal;
  procedure sub_005A62F0;
end;
function dep_004088AC(H: Cardinal): LongBool; stdcall;
function dep_00408C24(P: PChar): Cardinal; stdcall;
function dep_00408864(var II: TIconRec): Cardinal; stdcall;
function dep_004C3618(const S: AnsiString): Boolean;
function dep_0040D1F8(const S: AnsiString): AnsiString;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_00408FA8(R, G, B: Byte): Cardinal;
implementation
procedure TCanv.dep_00432BE8(X, Y: Integer; Color: Cardinal); begin end;
constructor TD00437030.dep_00437030; begin end;
procedure TD00437030.v00; begin end;
procedure TD00437030.v04; begin end;
procedure TD00437030.v08; begin end;
procedure TD00437030.v0C; begin end;
procedure TD00437030.v10; begin end;
procedure TD00437030.v14; begin end;
procedure TD00437030.v18; begin end;
procedure TD00437030.v1C; begin end;
function TD00437030.v20: Integer; begin Result := 0; end;
procedure TD00437030.v24; begin end;
procedure TD00437030.v28; begin end;
function TD00437030.v2C: Integer; begin Result := 0; end;
procedure TD00437030.v30; begin end;
procedure TD00437030.v34(H: Integer); begin end;
procedure TD00437030.v38; begin end;
procedure TD00437030.v3C; begin end;
procedure TD00437030.v40(W: Integer); begin end;
procedure TD00437030.v44; begin end;
procedure TD00437030.v48; begin end;
procedure TD00437030.v4C; begin end;
procedure TD00437030.v50; begin end;
procedure TD00437030.v54; begin end;
procedure TD00437030.v58; begin end;
procedure TD00437030.v5C; begin end;
procedure TD00437030.v60; begin end;
function TD00437030.v64: Cardinal; begin Result := 0; end;
procedure TD00437030.dep_004386F4(F: Byte); begin end;
function TD00437030.dep_00437770(Row: Integer): PBytes; begin Result := nil; end;
function TD00437030.dep_00437600: TCanv; begin Result := nil; end;
class procedure TD004E6624.dep_004E6624(const S: AnsiString; B: TD00437030; X: Integer); begin end;
procedure TV24.v00; begin end;
procedure TV24.v04; begin end;
procedure TV24.v08; begin end;
procedure TV24.v0C; begin end;
procedure TV24.v10; begin end;
procedure TV24.v14; begin end;
procedure TV24.v18; begin end;
procedure TV24.v1C; begin end;
procedure TV24.v20; begin end;
procedure TV24.v24(const S: AnsiString); begin end;
procedure TR18.dep_004EC124(B: Boolean); begin end;
function TO18.dep_004EF158: TR18; begin Result := nil; end;
function dep_004088AC(H: Cardinal): LongBool; stdcall; begin Result := False; end;
function dep_00408C24(P: PChar): Cardinal; stdcall; begin Result := 0; end;
function dep_00408864(var II: TIconRec): Cardinal; stdcall; begin Result := 0; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function dep_0040D1F8(const S: AnsiString): AnsiString; begin Result := ''; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_00408FA8(R, G, B: Byte): Cardinal; begin Result := 0; end;
procedure TX.sub_005A62F0;
var
  B1, B2, B3: TD00437030;
  I: Integer;
  R, G, B: Byte;
  P: PBytes;
  J: Integer;
  A: Byte;
  II: TIconRec;
begin
  if F30 <> 0 then
  begin
    dep_004088AC(F30);
    F30 := 0;
  end;
  if dep_004C3618(F14) and (FC > 0) then
  begin
    if dep_0040BE30(dep_0040D1F8(F14), '.cur') then
      F30 := dep_00408C24(PChar(F14))
    else
    begin
      try
        B1 := TC0043087C.dep_00437030;
        B2 := TC0043087C.dep_00437030;
        B3 := TC0043087C.dep_00437030;
        TC004E62A8.dep_004E6624(F14, B1, 0);
        B1.dep_004386F4(7);
        B2.v40(B1.v2C);
        B2.v34(B1.v20);
        B2.dep_004386F4(6);
        B3.v40(B1.v2C);
        B3.v34(B1.v20);
        B3.dep_004386F4(6);
        for I := 0 to B1.v20 - 1 do
        begin
          P := B1.dep_00437770(I);
          for J := 0 to B1.v2C - 1 do
          begin
            B := P^[J * 4];
            G := P^[J * 4 + 1];
            R := P^[J * 4 + 2];
            A := not P^[J * 4 + 3];
            B2.dep_00437600.dep_00432BE8(J, I, dep_00408FA8(A, A, A));
            B3.dep_00437600.dep_00432BE8(J, I, dep_00408FA8(R, G, B));
          end;
        end;
        II.fIcon := False;
        II.xHotspot := F28;
        II.yHotspot := F2C;
        II.hbmMask := B2.v64;
        II.hbmColor := B3.v64;
        F30 := dep_00408864(II);
      finally
        B1.Free;
        B2.Free;
        B3.Free;
      end;
    end;
    dep_00900038.dep_0047A864(FC, F30);
  end;
  if dep_004C3618(F18) then
  begin
    F1C.F18.dep_004EF158.dep_004EC124(False);
    F1C.F18.dep_004EF158.F24.v24(F18);
  end;
end;
end.
