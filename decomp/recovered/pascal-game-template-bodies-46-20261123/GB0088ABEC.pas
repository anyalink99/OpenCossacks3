unit GB0088ABEC;
interface
type
TW0088ABEC_0 = class;
TV0088ABEC = class;
TW0088ABEC_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0088ABEC = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Byte;
  F31: Byte;
  F32: Byte;
  Pad1: array[0..20] of Byte;
  F48: Byte;
  procedure sub_0088ABEC(A: TW0088ABEC_0; B: AnsiString);
end;
function dep_00888A9C(const P0: AnsiString; P1: Byte): Integer;
function dep_00888AEC(const P0: AnsiString; P1: Byte): Integer;
function dep_00888B3C(const P0: AnsiString; P1: Byte): Integer;
function dep_00888B8C(const P0: AnsiString; P1: Byte): Integer;
implementation
function TW0088ABEC_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function dep_00888A9C(const P0: AnsiString; P1: Byte): Integer;
begin Result := 0; end;
function dep_00888AEC(const P0: AnsiString; P1: Byte): Integer;
begin Result := 0; end;
function dep_00888B3C(const P0: AnsiString; P1: Byte): Integer;
begin Result := 0; end;
function dep_00888B8C(const P0: AnsiString; P1: Byte): Integer;
begin Result := 0; end;
procedure TV0088ABEC.sub_0088ABEC(A: TW0088ABEC_0; B: AnsiString);
begin
  if A.dep_0040BE30('VelocityMode') then begin
F30 := dep_00888A9C(B, F30);
end else begin
if A.dep_0040BE30('DispersionMode') then begin
F32 := dep_00888AEC(B, F32);
end else begin
if A.dep_0040BE30('ProgressMode') then begin
F48 := dep_00888B3C(B, F48);
end else begin
if not A.dep_0040BE30('PositionMode') then Exit;
F31 := dep_00888B8C(B, F31);
end;
end;
end;
end;
end.
