unit GB008CA118;
interface
type
TW008CA118_0 = class;
TW008CA118_1 = class;
TV008CA118 = class;
TW008CA118_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  function V7: AnsiString; virtual;
end;
TW008CA118_1 = class(TObject)
  Pad0: array[0..575] of Byte;
  F244: TW008CA118_0;
end;
TV008CA118 = class(TObject)
  Pad0: array[0..835] of Byte;
  F348: TW008CA118_1;
  procedure sub_008CA118(A: Integer; B: Integer);
end;
function dep_00705944: Integer;
procedure dep_0070AD00(P0: Integer; const P1: AnsiString);
procedure dep_00412538(P0: Integer); stdcall;
implementation
procedure TW008CA118_0.V0;
begin end;
procedure TW008CA118_0.V1;
begin end;
procedure TW008CA118_0.V2;
begin end;
procedure TW008CA118_0.V3;
begin end;
procedure TW008CA118_0.V4;
begin end;
procedure TW008CA118_0.V5;
begin end;
procedure TW008CA118_0.V6;
begin end;
function TW008CA118_0.V7: AnsiString;
begin Result := ''; end;
function dep_00705944: Integer;
begin Result := 0; end;
procedure dep_0070AD00(P0: Integer; const P1: AnsiString);
begin end;
procedure dep_00412538(P0: Integer); stdcall;
begin end;
procedure TV008CA118.sub_008CA118(A: Integer; B: Integer);
begin
  dep_0070AD00(dep_00705944, F348.F244.V7);
  dep_00412538(500);
end;
end.
