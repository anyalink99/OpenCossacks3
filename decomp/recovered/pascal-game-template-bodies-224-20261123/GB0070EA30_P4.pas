//sym TXScriptCaller.CallFunc
unit GB0070EA30_P4;
{ XDMScript: calls a script function's native stdcall routine with as many of
  the given arguments as the function declares (at most 7), pushed right to left
  by asm statements (Pascal cannot push a variable argument list), and a nil
  first argument. }
interface
type
  TDSFunc = class(TObject)
  public
    F4: array[$4..$13] of Byte;
    FProc: Pointer;
    function dep_00520F94: Integer;   { parameter count }
  end;
  TXScriptCaller = class(TObject)
  public
    procedure CallFunc(Func: TDSFunc; Data: Pointer; A1, A2, A3, A4, A5, A6: Integer);
  end;
implementation
function TDSFunc.dep_00520F94: Integer; begin Result := 0; end;
procedure TXScriptCaller.CallFunc(Func: TDSFunc; Data: Pointer; A1, A2, A3, A4, A5, A6: Integer);
var
  Proc: Pointer;
begin
  if (Func <> nil) and (Func.FProc <> nil) and (Func.dep_00520F94 < 8) then
  begin
    Proc := Func.FProc;
    if Func.dep_00520F94 > 6 then asm PUSH A6 end;
    if Func.dep_00520F94 > 5 then asm PUSH A5 end;
    if Func.dep_00520F94 > 4 then asm PUSH A4 end;
    if Func.dep_00520F94 > 3 then asm PUSH A3 end;
    if Func.dep_00520F94 > 2 then asm PUSH A2 end;
    if Func.dep_00520F94 > 1 then asm PUSH A1 end;
    if Func.dep_00520F94 > 0 then asm PUSH Data end;
    asm
        PUSH    0
        CALL    Proc
    end;
  end;
end;
end.
