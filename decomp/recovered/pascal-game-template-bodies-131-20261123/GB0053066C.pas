unit GB0053066C;
interface
type
TSet = set of 0..31;
TPoint = record X, Y: Integer; end;
TF3C = class(TObject)
  function dep_005202EC: Integer;
  function dep_005202F8: Integer;
end;
TL4 = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TF3C;
  function dep_00520F94: Integer;
end;
TFC = class(TObject)
  function dep_00529188(O: TObject): Boolean;
end;
TF20 = class(TObject)
  function dep_0052A4E8(Q: TObject; L4: TL4; O: TObject): Boolean;
end;
TF28 = class(TObject)
  function dep_0051F254: Boolean;
end;
TL = class(TObject)
  F4: TL4;
  F8: Integer;
  FC: TFC;
  function dep_0052F40C: Integer;
  function dep_0052F418(I: Integer): TObject;
end;
TR8 = class(TObject)
  F4: Integer;
  F8: Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TF20;
  F24: Integer;
  F28: TF28;
  procedure V0(const Msg: AnsiString; A: Pointer = nil; B: Integer = 0); virtual;
  function dep_0052F560: TObject;
  function dep_0052F588: TR8;
  function dep_00530C48(const Name: AnsiString; Flags: TSet; O: TObject; I: Integer; const P: TPoint): TObject;
  function dep_00530D0C(P: TObject; B: LongBool): Boolean;
  function sub_0053066C: Boolean;
end;
function dep_00407E5C(X, Y: Integer): TPoint;
function dep_0089E560(P: Pointer): TL;
implementation
const
  SUnk = 'Internal error: Line: %d, Column: %d: Unknown error category';
function TF3C.dep_005202EC: Integer; begin Result := 0; end;
function TF3C.dep_005202F8: Integer; begin Result := 0; end;
function TL4.dep_00520F94: Integer; begin Result := 0; end;
function TFC.dep_00529188(O: TObject): Boolean; begin Result := False; end;
function TF20.dep_0052A4E8(Q: TObject; L4: TL4; O: TObject): Boolean; begin Result := False; end;
function TF28.dep_0051F254: Boolean; begin Result := False; end;
function TL.dep_0052F40C: Integer; begin Result := 0; end;
function TL.dep_0052F418(I: Integer): TObject; begin Result := nil; end;
procedure TX.V0(const Msg: AnsiString; A: Pointer; B: Integer); begin end;
function TX.dep_0052F560: TObject; begin Result := nil; end;
function TX.dep_0052F588: TR8; begin Result := nil; end;
function TX.dep_00530C48(const Name: AnsiString; Flags: TSet; O: TObject; I: Integer; const P: TPoint): TObject; begin Result := nil; end;
function TX.dep_00530D0C(P: TObject; B: LongBool): Boolean; begin Result := False; end;
function dep_00407E5C(X, Y: Integer): TPoint; begin end;
function dep_0089E560(P: Pointer): TL; begin Result := nil; end;
function TX.sub_0053066C: Boolean;
label Done;
var L: TL; I: Integer;
begin
  Result := False;
  if dep_0052F560 = nil then Exit;
  Result := True;
  L := dep_0089E560(dep_0052F588.F8);
  if L = nil then
  begin
    Result := False;
    V0('Internal error: Line: %d, Column: %d: Invalid function call');
  end
  else if L.dep_0052F40C <> 0 then
  begin
    Result := False;
    V0('Syntax error: Line: %d, Column: %d: Not enough arguments');
  end
  else
  begin
    I := I; I := I; I := I; I := I; 
    for I := L.F4.dep_00520F94 - 1 downto 0 do
      if not L.FC.dep_00529188(L.dep_0052F418(I)) then
      begin
        Result := False;
        V0(SUnk);
        Break;
      end;
    F20 := TF20(L.FC);
    F28 := nil;
    I := 0;
    if L.F4.F3C <> nil then
    begin
      if (L.F4.F3C.dep_005202EC <> 0) or (L.F4.F3C.dep_005202F8 <> 0) then
        dep_00530C48('', [7, 9, 14], L.F4.F3C, 0, dep_00407E5C(-1, -1))
      else
        dep_00530D0C(L.F4.F3C, False);
      if not F28.dep_0051F254 then
      begin
        Result := False;
        V0(SUnk);
        goto Done;
      end;
      I := Integer(F28);
    end;
    if not F20.dep_0052A4E8(dep_0052F560, L.F4, TObject(I)) then
    begin
      Result := False;
      V0(SUnk);
    end;
  end;
Done:
  L.Free;
end;
end.
