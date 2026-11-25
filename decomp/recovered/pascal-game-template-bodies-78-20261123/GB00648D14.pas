unit GB00648D14;
interface
type
TVec3 = record X, Y, Z: Single; end;
PSingle = ^Single;
TFl = (fa, fb, fc, fd, fe, ff, fg, fh);
TFls = set of TFl;
{$A1}
TCC = class(TObject)
  Pad0: array[0..$34-$4-1] of Byte;
  F34: Integer;
  F38: Single;
  Pad1: array[0..$49-$3C-1] of Byte;
  F49: TFls;
  Pad2: array[0..$4C-$4A-1] of Byte;
  F4C: AnsiString;
  F50: AnsiString;
  Pad3: array[0..$80-$54-1] of Byte;
  F80: TVec3;
  Pad4: array[0..$128-$8C-1] of Byte;
  F128: Integer;
  function dep_007D2570(I: Byte): Single;
  function dep_007D2678(I: Byte): Boolean;
  procedure dep_007D2788(I: Byte);
end;
TG = class(TObject)
  Pad0: array[0..$CC-$4-1] of Byte;
  FCC: TCC;
end;
TM = class(TObject)
  function dep_00705D48: Boolean;
  function dep_00705D38: TG;
end;
{$A8}
var
  dep_008FCB40: PSingle;
function dep_00705944: TM;
function dep_004A67B8(A: Single): Single;
function dep_004A6A6C(A: Single): Integer;
function sub_00648D14(V: TVec3; const S1, S2, S3: AnsiString; Spd: Single; Dur: Integer; MaxD: Single; Flag: Boolean): Boolean; stdcall;
implementation
function TCC.dep_007D2570(I: Byte): Single; begin Result := 0; end;
function TCC.dep_007D2678(I: Byte): Boolean; begin Result := False; end;
procedure TCC.dep_007D2788(I: Byte); begin end;
function TM.dep_00705D48: Boolean; begin Result := False; end;
function TM.dep_00705D38: TG; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function dep_004A67B8(A: Single): Single; begin Result := 0; end;
function dep_004A6A6C(A: Single): Integer; begin Result := 0; end;
function sub_00648D14(V: TVec3; const S1, S2, S3: AnsiString; Spd: Single; Dur: Integer; MaxD: Single; Flag: Boolean): Boolean; stdcall;
var
  D: Single;
  W: TVec3;
  G: TG;
  K: Integer;
begin
  Result := Result; Result := Result; Result := Result;
  Result := False;
  if not dep_00705944.dep_00705D48 then Exit;
  G := dep_00705944.dep_00705D38;
  W := V;
  with G.FCC do
  begin
    F80 := W;
    D := dep_004A67B8(dep_007D2570(3)) * dep_008FCB40^;
  end;
  Result := D >= MaxD;
  if not Result then Exit;
  if G.FCC.dep_007D2678(3) then
    G.FCC.F4C := S1
  else
    G.FCC.F4C := S2;
  G.FCC.F50 := S3;
  if Flag then
    with G.FCC do F49 := F49 + [fa]
  else
    with G.FCC do F49 := F49 - [fa];
  if Dur <= 0 then Dur := 1000;
  if Spd <= 0 then Spd := 45;
  K := dep_004A6A6C((Spd / 2 + D) / Spd);
  Dec(K);
  if K <= 0 then K := 1;
  with G.FCC do
  begin
    F38 := F34 * D / (Dur * K);
    F128 := K;
    dep_007D2788(3);
  end;
end;
end.
