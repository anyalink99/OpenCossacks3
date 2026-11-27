unit GB007359F0;
interface
type
TObj = class(TObject)
end;
TP = class(TObject)
  function dep_005B3E84(var Buf; N: Integer): Boolean;
  function dep_005B40BC: Byte;
  function dep_005B415C: Integer;
end;
TA = class(TObject)
  Pad0: array[4..$17] of Byte;
  F18: TObj;
end;
TB = class(TObject)
  Pad0: array[4..$23] of Byte;
  F24: TObj;
end;
TC = class(TObject)
  function dep_007C32EC: TObj;
end;
TQ = class(TObject)
  Pad0: array[4..$2BF] of Byte;
  F2C0: TObj;
end;
T5C = class(TObject)
  Pad0: array[4..$57] of Byte;
  F58: TObj;
end;
T70 = class(TObject)
  Pad0: array[4..$5B] of Byte;
  F5C: T5C;
  function dep_00710248: TQ;
end;
TX = class(TObject)
  Pad0: array[4..$6F] of Byte;
  F70: T70;
  Pad1: array[$74..$127] of Byte;
  F128: TP;
  Pad2: array[$12C..$13B] of Byte;
  F13C: Integer;
  procedure dep_00734250(P: TP; var A: TA; var B: TB);
  procedure dep_007341E4(P: TP; var C: TC);
  procedure dep_00734220(P: TP; var B: TB);
  function sub_007359F0(P: TP): Boolean;
end;
function dep_00863B54(O: TObj): Integer;
procedure dep_00863934(O: TObj; I: Integer);
implementation
function TP.dep_005B3E84(var Buf; N: Integer): Boolean; begin Result := False; end;
function TP.dep_005B40BC: Byte; begin Result := 0; end;
function TP.dep_005B415C: Integer; begin Result := 0; end;
function TC.dep_007C32EC: TObj; begin Result := nil; end;
function T70.dep_00710248: TQ; begin Result := nil; end;
procedure TX.dep_00734250(P: TP; var A: TA; var B: TB); begin end;
procedure TX.dep_007341E4(P: TP; var C: TC); begin end;
procedure TX.dep_00734220(P: TP; var B: TB); begin end;
function dep_00863B54(O: TObj): Integer; begin Result := 0; end;
procedure dep_00863934(O: TObj; I: Integer); begin end;
function TX.sub_007359F0(P: TP): Boolean;
var Saved: TP; A: TA; B: TB; C: TC; Kind, B2: Byte; Obj: TObj; Idx: Integer;
begin
  Result := False;
  P.dep_005B3E84(Kind, 1);
  if Kind = 1 then
  begin
    dep_00734250(P, A, B);
    if A <> nil then Obj := A.F18;
  end
  else if Kind = 2 then
  begin
    dep_007341E4(P, C);
    if C <> nil then Obj := C.dep_007C32EC;
  end
  else if Kind = 3 then
  begin
    dep_00734220(P, B);
    if B <> nil then Obj := B.F24;
  end
  else if Kind = 4 then Obj := F70.dep_00710248.F2C0
  else if Kind = 5 then Obj := F70.F5C.F58
  else Obj := nil;
  if Obj = nil then Exit;
  if F13C > 0 then
  begin
    Idx := P.dep_005B40BC;
    if Idx = $FF then Idx := -1;
  end
  else
    Idx := P.dep_005B415C;
  if Idx < 0 then Exit;
  if Idx > dep_00863B54(Obj) - 1 then Exit;
  if not P.dep_005B3E84(B2, 1) then Exit;
  if B2 <> 0 then Exit;
  Saved := F128;
  F128 := P;
  dep_00863934(Obj, Idx);
  F128 := Saved;
  if not P.dep_005B3E84(B2, 1) then Exit;
  if B2 <> 1 then Exit;
  Result := True;
end;
end.
