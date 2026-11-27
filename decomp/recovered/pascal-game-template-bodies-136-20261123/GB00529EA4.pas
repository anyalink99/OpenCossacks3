unit GB00529EA4;
interface
{$A-}
type
TBase = object B0, B1, B2, B3: Byte;
  procedure dep_0051B584(B: Byte); end;
TSub = object(TBase) B4, B5: Byte; Pad6: array[6..$13] of Byte; P14: Pointer; B18: Byte; Pad19: array[$19..$1A] of Byte; end;
THead = object(TBase)
  Pad4: array[4..$13] of Byte; P14: Pointer; B18: Byte;
end;
TCmd = packed record
  Head: THead; Sub19: TSub; I34: Integer; B38: Byte;
end;
TObj = class(TObject)
  Pad: array[4..$B] of Byte;
  FC: Integer;
  function dep_0051F500: Boolean;
end;
TX = class(TObject)
  function dep_00529208(var R: TCmd): Boolean;
  function dep_00529754(P2, P3: TObj; var X: TSub; A, B: Integer): Boolean;
  function sub_00529EA4(P2, P3: TObj): Boolean;
end;
procedure dep_005290BC(var R: TCmd);
function dep_00522100: Integer;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd; var X: TSub): Integer;
implementation

procedure TBase.dep_0051B584(B: Byte); begin end;
function TObj.dep_0051F500: Boolean; begin Result := False; end;
procedure dep_005290BC(var R: TCmd); begin end;
function dep_00522100: Integer; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd; var X: TSub): Integer; begin Result := 0; end;
function TX.dep_00529208(var R: TCmd): Boolean; begin Result := False; end;
function TX.dep_00529754(P2, P3: TObj; var X: TSub; A, B: Integer): Boolean; begin Result := False; end;
function TX.sub_00529EA4(P2, P3: TObj): Boolean;
var R: TCmd;
  IA: Integer absolute R;
begin
  Result := False;
  if P3.dep_0051F500 then begin
    dep_005290BC(R);
    if dep_00529754(P2, P3, R.Sub19, 1, 3) then begin
      R.Head.dep_0051B584(1);
      R.Head.B1 := 3;
      R.Head.B2 := 1;
      R.Head.B3 := 1;
      R.I34 := dep_0052260C(dep_00522100, 'mov.u', R, R.Sub19);
      if dep_00529208(R) then
        Result := True;
    end;
  end;
end;
end.
