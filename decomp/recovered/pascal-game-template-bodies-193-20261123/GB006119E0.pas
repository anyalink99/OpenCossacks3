unit GB006119E0;
interface
type TF24 = class(TObject)
  F4: Integer;
  F8: string;
end;
TQ = class(TObject)
  Pad: array[0..$24-5] of Byte;
  F24: TF24;
  procedure dep_00517400(A: Integer);
  procedure dep_00517C98;
  function dep_00519134(N: Byte): Boolean;
  function dep_00517DB4(N: Byte): Boolean;
end;
TD00517364 = class(TQ) constructor dep_00517364; end;
TD00517364C = class of TD00517364;
TG = class(TObject)
  function dep_0070E9FC(const S: string): Pointer;
  function dep_00520430(K: Pointer): Integer;
end;
var dep_0051879C: TD00517364C;
function dep_00705944: TG;
function sub_006119E0(A: Integer): Boolean; stdcall;
implementation
procedure TQ.dep_00517400(A: Integer); begin end;
procedure TQ.dep_00517C98; begin end;
function TQ.dep_00519134(N: Byte): Boolean; begin Result := False; end;
function TQ.dep_00517DB4(N: Byte): Boolean; begin Result := False; end;
constructor TD00517364.dep_00517364; begin end;
function TG.dep_0070E9FC(const S: string): Pointer; begin Result := nil; end;
function TG.dep_00520430(K: Pointer): Integer; begin Result := 0; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_006119E0(A: Integer): Boolean; stdcall;
var T: string; O: TQ; K: Pointer;
begin
  try
    O := dep_0051879C.dep_00517364;
    O.dep_00517400(A);
    O.dep_00517C98;
    if (O.dep_00519134(4) or O.dep_00519134(5)) and O.dep_00517DB4(5) then
      T := O.F24.F8
    else
      T := '';
    K := dep_00705944.dep_0070E9FC(T);
    if K <> nil then
      Result := dep_00705944.dep_00520430(K) >= 0
    else
      Result := False;
    O.Free;
  except
    Result := False;
  end;
end;
end.
