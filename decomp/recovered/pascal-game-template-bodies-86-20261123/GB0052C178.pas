//0052C178 111 GB0052C178.TX.sub_0052C178 @TX.sub_0052C178
unit GB0052C178;
interface
type
T32 = packed record F0, F1, F2, F3: Byte; Pad: array[4..$1A] of Byte; F1B: Integer; Pad2: Byte; end;
T25 = packed record A: array[0..24] of Byte; end;
TX = class(TObject)
  function dep_0052988C(P1, P2: TObject; var R: T25; A, B: Integer): Boolean;
  function dep_00529208(var R: T25): Boolean;
  function sub_0052C178(P1, P2: TObject): Boolean;
end;
function dep_0051F254(P: TObject): Boolean;
procedure dep_005290BC(var R: T25);
function dep_00522100(const R: T32): Integer; stdcall;
function dep_0052260C(A: Integer; const S: AnsiString; var R: T25): Integer;
implementation
function TX.dep_0052988C(P1, P2: TObject; var R: T25; A, B: Integer): Boolean; begin Result := False; end;
function TX.dep_00529208(var R: T25): Boolean; begin Result := False; end;
function dep_0051F254(P: TObject): Boolean; begin Result := False; end;
procedure dep_005290BC(var R: T25); begin end;
function dep_00522100(const R: T32): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: T25): Integer; begin Result := 0; end;
function TX.sub_0052C178(P1, P2: TObject): Boolean;
var R1: T32; R2: T25; RA: Pointer absolute R1; RB: Pointer absolute R2;
begin
  Result := False;
  if dep_0051F254(P2) then begin
    dep_005290BC(R2);
    if dep_0052988C(P1, P2, R2, 0, 0) then begin
      R1.F1B := dep_0052260C(dep_00522100(R1), 'not', R2);
      if dep_00529208(R2) then Result := True;
    end;
  end;
end;
end.
