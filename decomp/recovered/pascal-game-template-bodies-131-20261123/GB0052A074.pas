unit GB0052A074;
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
  Pad10: Byte;
  F11: Byte;
  procedure V0; virtual; abstract;
  function V4: Integer; virtual; abstract;
end;
TX = class(TObject)
  function dep_00529208(var R: TCmd): Boolean;
  function sub_0052A074(P2, P3: TObj): Boolean;
end;
procedure dep_005290BC(var R: TCmd);
function dep_00522100(var X: TSub): Integer; stdcall;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer;
implementation
{$W+}
procedure TBase.dep_0051B584(B: Byte); begin end;
procedure dep_005290BC(var R: TCmd); begin end;
function dep_00522100(var X: TSub): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer; begin Result := 0; end;
function TX.dep_00529208(var R: TCmd): Boolean; begin Result := False; end;
function TX.sub_0052A074(P2, P3: TObj): Boolean;
var R: TCmd;
  IA: Integer absolute R;
  I: Integer;
begin
  Result := False;
  if P2 = nil then Exit;
  if P3 = nil then Exit;
  if P3.F11 and 1 <> 0 then Exit;
  if (P3.F11 and 4 <> 0) and (P3.V4 >= P2.V4) then Exit;
  dep_005290BC(R);
  R.Head.dep_0051B584(1);
  R.Head.B1 := 3;
  R.Head.B2 := 1;
  R.Head.B3 := 1;
  R.Sub19.dep_0051B584(3);
  R.Sub19.B1 := 3;
  R.Sub19.P14 := P3;
  R.Sub19.B18 := 4;
  R.I34 := dep_0052260C(dep_00522100(R.Sub19), 'i.add', R);
  if not dep_00529208(R) then Exit;
  if P3.FC > 0 then begin
    R.Sub19.dep_0051B584(2);
    R.Sub19.B1 := 3;
    R.Sub19.B4 := 1;
    R.Sub19.B5 := 1;
    R.I34 := dep_0052260C(dep_00522100(R.Sub19), 'mov.u', R);
    for I := P3.FC downto 1 do
      if not dep_00529208(R) then Exit;
  end;
  Result := True;
end;
end.
