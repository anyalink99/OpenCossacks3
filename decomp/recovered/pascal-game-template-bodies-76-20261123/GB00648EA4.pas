unit GB00648EA4;
{$G+}
interface
uses GC00648EA4;
type
TVec3 = record X, Y, Z: Single; end;
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TS = set of TE;
TX = class(TObject)
  Pad0: array[0..$2F] of Byte;
  F34: Integer;
  F38: Single;
  Pad1: array[0..$C] of Byte;
  F49: TS;
  Pad2: array[0..1] of Byte;
  F4C: AnsiString;
  F50: AnsiString;
  Pad3: array[0..$37] of Byte;
  F8C: TVec3;
  Pad4: array[0..$8F] of Byte;
  F128: Integer;
  function dep_007D2570(B: Byte): Single;
  function dep_007D2678(B: Byte): Boolean;
  procedure dep_007D2788(B: Byte);
end;
TM = class(TObject)
  Pad0: array[0..$C7] of Byte;
  FCC: TX;
end;
TG = class(TObject)
  function dep_00705D48: Boolean;
  function dep_00705D38: TM;
end;
function dep_00705944: TG;
function dep_004A67B8(S: Single): Single;
function dep_004A6A6C(S: Single): Integer;
function sub_00648EA4(P: TVec3; const S1, S2, S3: AnsiString; F: Single; N: Integer; Lim: Single; B: Boolean): Boolean; stdcall;
implementation
function TX.dep_007D2570(B: Byte): Single; begin Result := 0; end;
function TX.dep_007D2678(B: Byte): Boolean; begin Result := False; end;
procedure TX.dep_007D2788(B: Byte); begin end;
function TG.dep_00705D48: Boolean; begin Result := False; end;
function TG.dep_00705D38: TM; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A67B8(S: Single): Single; begin Result := 0; end;
function dep_004A6A6C(S: Single): Integer; begin Result := 0; end;
function sub_00648EA4(P: TVec3; const S1, S2, S3: AnsiString; F: Single; N: Integer; Lim: Single; B: Boolean): Boolean; stdcall;
var D: Single; V: TVec3; M: TM; I: Integer;
begin
  Result := False;
  if dep_00705944.dep_00705D48 then begin
    M := dep_00705944.dep_00705D38;
    V := P;
    with M.FCC do begin
      F8C := V;
      D := dep_004A67B8(dep_007D2570(2)) * dep_008F4BE4;
    end;
    Result := D >= Lim;
    if Result then begin
      if M.FCC.dep_007D2678(2) then
        M.FCC.F4C := S1
      else
        M.FCC.F4C := S2;
      M.FCC.F50 := S3;
      if B then
        with M.FCC do F49 := F49 + [e0]
      else
        with M.FCC do F49 := F49 - [e0];
      if N <= 0 then
        N := 1000;
      if F <= 0 then
        F := 45;
      I := dep_004A6A6C((F / 2 + D) / F) - 1;
      if I <= 0 then
        I := 1;
      M.FCC.F38 := M.FCC.F34 * D / (N * I);
      M.FCC.F128 := I;
      M.FCC.dep_007D2788(2);
    end;
  end;
end;
end.
