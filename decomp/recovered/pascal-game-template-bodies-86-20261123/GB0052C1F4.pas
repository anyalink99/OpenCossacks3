//0052C1F4 154 GB0052C1F4.TX.sub_0052C1F4 @TX.sub_0052C1F4
unit GB0052C1F4;
interface
type
T32 = packed record F0, F1, F2, F3: Byte; Pad: array[4..$1A] of Byte; F1B: Integer; Pad2: Byte; end;
T25 = packed record F0, F1: Byte; A: array[2..24] of Byte; end;
TX = class(TObject)
  function dep_0052988C(P1, P2: TObject; var R: T25; A, B: Integer): Boolean;
  function dep_00529754(P1, P3: TObject; var R: T32; D: Integer; C: Byte): Boolean;
  function dep_00529208(var R: T25): Boolean;
  function sub_0052C1F4(P1, P2, P3: TObject): Boolean;
end;
function dep_0051F254(P: TObject): Boolean;
function dep_0051F270(P: TObject): Boolean;
procedure dep_005290BC(var R: T25);
function dep_00522100(const R: T32): Integer; stdcall;
function dep_0052260C(A: Integer; const S: AnsiString; var R: T25): Integer;
implementation
function TX.dep_0052988C(P1, P2: TObject; var R: T25; A, B: Integer): Boolean; begin Result := False; end;
function TX.dep_00529754(P1, P3: TObject; var R: T32; D: Integer; C: Byte): Boolean; begin Result := False; end;
function TX.dep_00529208(var R: T25): Boolean; begin Result := False; end;
function dep_0051F254(P: TObject): Boolean; begin Result := False; end;
function dep_0051F270(P: TObject): Boolean; begin Result := False; end;
procedure dep_005290BC(var R: T25); begin end;
function dep_00522100(const R: T32): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: T25): Integer; begin Result := 0; end;
function TX.sub_0052C1F4(P1, P2, P3: TObject): Boolean;
var R1: T32; L: packed record B: Boolean; R2: T25; end; RA: Pointer absolute R1;
begin
  Self := Self; Self := Self; P1 := P1;
  L.B := False;
  if dep_0051F254(P2) and dep_0051F270(P3) then begin
    dep_005290BC(L.R2);
    if dep_0052988C(P1, P2, L.R2, 0, 0) then
      if dep_00529754(P1, P3, R1, 1, L.R2.F1) then begin
        R1.F1B := dep_0052260C(dep_00522100(R1), 'or', L.R2);
        if dep_00529208(L.R2) then L.B := True;
      end;
  end;
  Result := L.B;
end;
end.
