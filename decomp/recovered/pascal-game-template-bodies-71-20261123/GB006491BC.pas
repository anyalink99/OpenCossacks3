unit GB006491BC;
{$G+}
interface
uses GC006491BC;
type
TVec3 = record X, Y, Z: Single; end;
TE8 = (e0, e1, e2, e3, e4, e5, e6, e7);
TS8 = set of TE8;
TW = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  F38: Single;
  Pad1: array[0..12] of Byte;
  F49: TS8;
  Pad2: array[0..1] of Byte;
  F4C: AnsiString;
  F50: AnsiString;
  Pad3: array[0..55] of Byte;
  F8C: TVec3;
  Pad4: array[0..143] of Byte;
  F128: Integer;
  function dep_007D2570(B: Byte): Single;
  function dep_007D2678(B: Byte): Boolean;
  procedure dep_007D2788(B: Byte);
end;
TOO = class(TObject)
  Pad0: array[0..199] of Byte;
  FCC: TW;
end;
TG = class(TObject)
  function dep_00706090(const S: AnsiString): TOO;
end;
function dep_00705944: TG;
function dep_004A67B8(S: Single): Single;
function dep_004A6A6C(S: Single): Integer;
function sub_006491BC(const Name: AnsiString; X, Y, Z: Single; const S1, S2, S3: AnsiString;
  Speed: Single; N: Integer; Lim: Single; B: Boolean): Boolean; stdcall;
implementation
function TW.dep_007D2570(B: Byte): Single; begin Result := 0; end;
function TW.dep_007D2678(B: Byte): Boolean; begin Result := False; end;
procedure TW.dep_007D2788(B: Byte); begin end;
function TG.dep_00706090(const S: AnsiString): TOO; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A67B8(S: Single): Single; begin Result := 0; end;
function dep_004A6A6C(S: Single): Integer; begin Result := 0; end;
function sub_006491BC(const Name: AnsiString; X, Y, Z: Single; const S1, S2, S3: AnsiString;
  Speed: Single; N: Integer; Lim: Single; B: Boolean): Boolean; stdcall;
var K: Integer; D: Single; V: TVec3; O: TOO; W: TW;
begin
  Result := False;
  O := dep_00705944.dep_00706090(Name);
  if O <> nil then begin
    V.X := X;
    V.Y := Y;
    V.Z := Z;
    W := O.FCC;
    W.F8C := V;
    D := dep_004A67B8(W.dep_007D2570(2)) * dep_008F4BE4;
    Result := D >= Lim;
    if Result then begin
      if O.FCC.dep_007D2678(2) then O.FCC.F4C := S1 else O.FCC.F4C := S2;
      O.FCC.F50 := S3;
      if B then O.FCC.F49 := O.FCC.F49 + [e0] else O.FCC.F49 := O.FCC.F49 - [e0];
      if N <= 0 then N := 1000;
      if not (Speed > 0) then Speed := 45;
      K := dep_004A6A6C((Speed / 2 + D) / Speed) - 1;
      if K <= 0 then K := 1;
      O.FCC.F38 := O.FCC.F34 * D / (N * K);
      O.FCC.F128 := K;
      O.FCC.dep_007D2788(2);
    end;
  end;
end;
end.
