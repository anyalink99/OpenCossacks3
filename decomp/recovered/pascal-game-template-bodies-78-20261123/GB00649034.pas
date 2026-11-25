unit GB00649034;
interface
type
TVec3 = record X, Y, Z: Single; end;
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TES = set of TE;
TC = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  F38: Single;
  Pad1: array[0..12] of Byte;
  F49: TES;
  Pad1b: array[0..1] of Byte;
  F4C: AnsiString;
  F50: AnsiString;
  Pad2: array[0..43] of Byte;
  F80: TVec3;
  Pad3: array[0..155] of Byte;
  F128: Integer;
  function dep_007D2570(B: Byte): Single;
  function dep_007D2678(B: Byte): Boolean;
  procedure dep_007D2788(B: Byte);
end;
TOb = class(TObject)
  Pad0: array[0..199] of Byte;
  FCC: TC;
end;
TW = class(TObject)
  function dep_00706090(Id: Integer): TOb;
end;
var dep_008FCB40: ^Single;
function dep_00705944: TW;
function dep_004A67B8(V: Single): Single;
function dep_004A6A6C(V: Single): Integer;
function sub_00649034(Id: Integer; X, Y, Z: Single; const S1, S2, S3: AnsiString; Angle: Single; N: Integer; MinD: Single; Flag: Boolean): Boolean; stdcall;
implementation
function TC.dep_007D2570(B: Byte): Single; begin Result := 0; end;
function TC.dep_007D2678(B: Byte): Boolean; begin Result := False; end;
procedure TC.dep_007D2788(B: Byte); begin end;
function TW.dep_00706090(Id: Integer): TOb; begin Result := nil; end;
function dep_00705944: TW; begin Result := nil; end;
function dep_004A67B8(V: Single): Single; begin Result := 0; end;
function dep_004A6A6C(V: Single): Integer; begin Result := 0; end;
function sub_00649034(Id: Integer; X, Y, Z: Single; const S1, S2, S3: AnsiString; Angle: Single; N: Integer; MinD: Single; Flag: Boolean): Boolean; stdcall;
var D: Single; V: TVec3; O: TOb; C: TC; K: Integer; C2: TC; C3: TC;
begin
  Result := False;
  O := dep_00705944.dep_00706090(Id);
  if O = nil then Exit;
  V.X := X; V.Y := Y; V.Z := Z;
  C := O.FCC;
  C.F80 := V;
  D := dep_004A67B8(C.dep_007D2570(3)) * dep_008FCB40^;
  Result := D >= MinD;
  if Result then begin
    if O.FCC.dep_007D2678(3) then
      O.FCC.F4C := S1
    else
      O.FCC.F4C := S2;
    O.FCC.F50 := S3;
    if Flag then begin
      C2 := O.FCC; C2.F49 := C2.F49 + [e0];
    end else begin
      C2 := O.FCC; C2.F49 := C2.F49 - [e0];
    end;
    if N <= 0 then N := 1000;
    if Angle <= 0 then Angle := 45;
    K := dep_004A6A6C((Angle / 2 + D) / Angle) - 1;
    if K <= 0 then K := 1;
    K := K; K := K;
    C3 := O.FCC;
    C3.F38 := C3.F34 * D / (N * K);
    C3.F128 := K;
    C3.dep_007D2788(3);
  end;
end;
end.
