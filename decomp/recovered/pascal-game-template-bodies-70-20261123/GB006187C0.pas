unit GB006187C0;
interface
type
TW0 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_00896E90(const P0: AnsiString; P1: Boolean);
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
  procedure dep_0089713C(const P0: AnsiString; P1: Single);
  function dep_00895430(const P0: AnsiString): TW0;
end;
TW2 = class(TObject)
  procedure dep_00617D30(N: TW0);
end;
TV006187C0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[0..3] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Single;
  F1C: Boolean;
  Pad2: array[0..2] of Byte;
  F20: TW2;
  Pad3: array[0..3] of Byte;
  F28: Double;
  function dep_00617FCC: AnsiString;
  function sub_006187C0(A: TW0): Boolean;
end;
implementation
procedure TW0.dep_008971C4(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TW0.dep_00896E90(const P0: AnsiString; P1: Boolean);
begin end;
procedure TW0.dep_008970B0(const P0: AnsiString; P1: Integer);
begin end;
procedure TW0.dep_0089713C(const P0: AnsiString; P1: Single);
begin end;
function TW0.dep_00895430(const P0: AnsiString): TW0;
begin Result := nil; end;
procedure TW2.dep_00617D30(N: TW0);
begin end;
function TV006187C0.dep_00617FCC: AnsiString;
begin Result := ''; end;
function TV006187C0.sub_006187C0(A: TW0): Boolean;
begin
  Result := False;
  if A <> nil then begin
    A.dep_008971C4('ClassName', ClassName);
    A.dep_008971C4('Name', F8);
    A.dep_008970B0('StateIndex', F10);
    A.dep_008971C4('StateName', dep_00617FCC);
    A.dep_008970B0('Interval', F14);
    A.dep_0089713C('DeltaTime', F18);
    A.dep_00896E90('Enabled', F1C);
    A.dep_0089713C('ProgressLastTime', F28);
    F20.dep_00617D30(A.dep_00895430('Conditions'));
    Result := True;
  end;
end;
end.
