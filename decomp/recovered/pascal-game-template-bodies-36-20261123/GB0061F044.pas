unit GB0061F044;
interface
type
TW0061F044_0 = class;
TV0061F044 = class;
TW0061F044_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0061F044 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: Integer;
  Pad1: array[0..3] of Byte;
  F54: Integer;
  procedure sub_0061F044(A: TW0061F044_0; B: Integer);
end;
function dep_00705944: Integer;
function dep_00706090(P0: Integer; P1: Integer): Integer;
function dep_0040BE30(const P0: AnsiString; P1: TObject): Boolean;
implementation
function TW0061F044_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function dep_00705944: Integer;
begin Result := 0; end;
function dep_00706090(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
function dep_0040BE30(const P0: AnsiString; P1: TObject): Boolean;
begin Result := False; end;
procedure TV0061F044.sub_0061F044(A: TW0061F044_0; B: Integer);
begin
  if A.dep_0040BE30('TargetObj') then begin
F4C := dep_00706090(dep_00705944, B);
end else begin
if not dep_0040BE30('ReachedObj', A) then Exit;
F54 := dep_00706090(dep_00705944, B);
end;
end;
end.
