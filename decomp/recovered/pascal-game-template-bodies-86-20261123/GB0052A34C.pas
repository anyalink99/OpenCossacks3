//0052A34C 133 GB0052A34C.TX.sub_0052A34C @TX.sub_0052A34C
unit GB0052A34C;
interface
type
T32 = packed object F0, F1, F2, F3: Byte; Pad: array[4..$1A] of Byte; F1B: Integer; Pad2: Byte; procedure dep_0051B584(B: Boolean); end;
PT32 = ^T32;
T25 = packed record A: array[0..24] of Byte; end;
TX = class(TObject)
  function dep_0052988C(P1, P2: TObject; var R: T25; A, B: Integer): Boolean;
  function dep_00529208(var R: T25): Boolean;
  function sub_0052A34C(P1, P2: TObject): Boolean;
end;
procedure dep_005290BC(var R: T25);
function dep_00522100(const R: T32): Integer; stdcall;
function dep_0052260C(A: Integer; const S: AnsiString; var R: T25): Integer;
implementation
function TX.dep_0052988C(P1, P2: TObject; var R: T25; A, B: Integer): Boolean; begin Result := False; end;
function TX.dep_00529208(var R: T25): Boolean; begin Result := False; end;
procedure dep_005290BC(var R: T25); begin end;
procedure T32.dep_0051B584(B: Boolean); begin end;
function dep_00522100(const R: T32): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: T25): Integer; begin Result := 0; end;
function TX.sub_0052A34C(P1, P2: TObject): Boolean;
var R1: T32; L: packed record B: Boolean; R2: T25; end; RA: Pointer absolute R1;
begin
  L.B := False;
  if (P1 <> nil) and (P2 <> nil) then begin
    dep_005290BC(L.R2);
    if dep_0052988C(P1, P2, L.R2, 0, -1) then begin
      R1.dep_0051B584(True);
      R1.F1 := 3;
      R1.F2 := 1;
      R1.F3 := 1;
      R1.F1B := dep_0052260C(dep_00522100(R1), 'mov.u', L.R2);
      if dep_00529208(L.R2) then L.B := True;
    end;
  end;
  Result := L.B;
end;
end.
