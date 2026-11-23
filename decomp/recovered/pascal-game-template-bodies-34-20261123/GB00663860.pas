unit GB00663860;
interface
type
TW00663860_0 = class;
TW00663860_1 = class;
TW00663860_2 = class;
TW00663860_0 = class(TObject)

end;
TW00663860_1 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Integer;
  FAC: TW00663860_2;
end;
TW00663860_2 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Boolean;
  function dep_007B03C0: Integer;
end;
TV00663860 = class(TObject) function sub_00663860(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single; S4: Integer): Integer; end;
TC007C3160 = class(TW00663860_1) end;
function dep_00705944: Integer;
function dep_007060D8(P0: Integer; P1: Integer): Integer;
procedure dep_007BDF6C(P0: TObject; P1: Single; P2: Single; P3: Single; P4: Single);
function dep_007BDF54(P0: TObject): Integer;
function dep_007BDF28(P0: TObject; P1: Integer): TW00663860_1;
function dep_007B049C(P0: TObject): Integer;
function dep_0078EBD8(P0: Integer; P1: Integer): Boolean;
implementation
function TW00663860_2.dep_007B03C0: Integer;
begin Result := 0; end;
function dep_00705944: Integer;
begin Result := 0; end;
function dep_007060D8(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
procedure dep_007BDF6C(P0: TObject; P1: Single; P2: Single; P3: Single; P4: Single);
begin end;
function dep_007BDF54(P0: TObject): Integer;
begin Result := 0; end;
function dep_007BDF28(P0: TObject; P1: Integer): TW00663860_1;
begin Result := nil; end;
function dep_007B049C(P0: TObject): Integer;
begin Result := 0; end;
function dep_0078EBD8(P0: Integer; P1: Integer): Boolean;
begin Result := False; end;
function TV00663860.sub_00663860(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single; S4: Integer): Integer;
var L0: TW00663860_0; L1: Integer; I2: Integer;
begin
  Result := 0;
  L0 := TW00663860_0(dep_007060D8(dep_00705944, S4));
  if L0 = nil then Exit;
  dep_007BDF6C(L0, S3, S2, S1, S0);
  L1 := dep_007BDF54(L0);
  for I2 := 0 to (L1 - 1) do begin
if ((dep_007BDF28(L0, I2) is TC007C3160)) and (dep_007BDF28(L0, I2).FAC <> nil) and (dep_007BDF28(L0, I2).FAC.F30) then begin
if dep_0078EBD8(dep_007B049C(L0), dep_007BDF28(L0, I2).FA8) then begin
Result := dep_007BDF28(L0, I2).FAC.dep_007B03C0;
Break;
end;
end;
end;
end;
end.
