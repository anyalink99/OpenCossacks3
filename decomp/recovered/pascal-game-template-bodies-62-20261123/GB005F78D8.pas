unit GB005F78D8;
interface
type
TW005F78D8_0 = class;
TV005F78D8 = class;
TW005F78D8_0 = class(TObject)
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
end;
TV005F78D8 = class(TObject)
  Pad0: array[0..423] of Byte;
  F1AC: Integer;
  F1B0: Integer;
  procedure dep_0086A4CC(P0: TObject);
  function dep_005F73B4: AnsiString;
  function dep_005F7408: AnsiString;
  function dep_005F745C: AnsiString;
  function dep_005F737C: AnsiString;
  function dep_005F73D0: AnsiString;
  function dep_005F7424: AnsiString;
  function dep_005F7398: AnsiString;
  function dep_005F73EC: AnsiString;
  function dep_005F7440: AnsiString;
  procedure sub_005F78D8(A: TW005F78D8_0);
end;
implementation
procedure TW005F78D8_0.dep_008970B0(const P0: AnsiString; P1: Integer);
begin end;
procedure TW005F78D8_0.dep_008971C4(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TV005F78D8.dep_0086A4CC(P0: TObject);
begin end;
function TV005F78D8.dep_005F73B4: AnsiString;
begin Result := ''; end;
function TV005F78D8.dep_005F7408: AnsiString;
begin Result := ''; end;
function TV005F78D8.dep_005F745C: AnsiString;
begin Result := ''; end;
function TV005F78D8.dep_005F737C: AnsiString;
begin Result := ''; end;
function TV005F78D8.dep_005F73D0: AnsiString;
begin Result := ''; end;
function TV005F78D8.dep_005F7424: AnsiString;
begin Result := ''; end;
function TV005F78D8.dep_005F7398: AnsiString;
begin Result := ''; end;
function TV005F78D8.dep_005F73EC: AnsiString;
begin Result := ''; end;
function TV005F78D8.dep_005F7440: AnsiString;
begin Result := ''; end;
procedure TV005F78D8.sub_005F78D8(A: TW005F78D8_0);
begin
  if A = nil then Exit;
  dep_0086A4CC(A);
  A.dep_008970B0('SideOffset', F1AC);
  A.dep_008970B0('CornerOffset', F1B0);
  A.dep_008971C4('MatSideLeft', dep_005F73B4);
  A.dep_008971C4('MatSideRight', dep_005F7408);
  A.dep_008971C4('MatSideTop', dep_005F745C);
  A.dep_008971C4('MatSideBottom', dep_005F737C);
  A.dep_008971C4('MatCornerLT', dep_005F73D0);
  A.dep_008971C4('MatCornerRT', dep_005F7424);
  A.dep_008971C4('MatCornerLB', dep_005F7398);
  A.dep_008971C4('MatCornerRB', dep_005F73EC);
  A.dep_008971C4('MatTile', dep_005F7440);
end;
end.
