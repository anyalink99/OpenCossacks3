unit GB0051BC1C;
interface
type
TF = class(TObject)
  function dep_0051F2A8: Boolean;
  function dep_0051F32C: Boolean;
  function dep_0051F36C: Boolean;
end;
TB = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TF;
  procedure V0; virtual;
  function V1: Integer; virtual;
end;
TN = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Byte;
  F11: set of 0..7;
  Pad1: array[0..$14-$12-1] of Byte;
  F14: Integer;
  Pad2: array[0..$24-$18-1] of Byte;
  F24: Integer;
  procedure V0; virtual;
  function V1: Integer; virtual;
  function dep_0051F254: Boolean;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0051B760: TB;
  function sub_0051BC1C(P: TN): Pointer;
end;
implementation
function TF.dep_0051F2A8: Boolean; begin Result := False; end;
function TF.dep_0051F32C: Boolean; begin Result := False; end;
function TF.dep_0051F36C: Boolean; begin Result := False; end;
procedure TB.V0; begin end;
function TB.V1: Integer; begin Result := 0; end;
procedure TN.V0; begin end;
function TN.V1: Integer; begin Result := 0; end;
function TN.dep_0051F254: Boolean; begin Result := False; end;
function TX.dep_0051B760: TB; begin Result := nil; end;
function TX.sub_0051BC1C(P: TN): Pointer;
var
  Q: Integer;
  I: Integer;
begin
  Result := nil;
  Q := 0;
  if P = nil then Exit;
  try
    if P.dep_0051F254 then begin
      if 0 in P.F11 then
        Q := P.F14
      else if 2 in P.F11 then begin
        if P.F24 >= FC then Exit;
        if dep_0051B760.V1 <> P.V1 then begin
          if dep_0051B760.V1 < P.V1 then Exit;
          I := dep_0051B760.V1 - P.V1 + 1;
          if dep_0051B760.F3C.dep_0051F2A8 or dep_0051B760.F3C.dep_0051F32C or dep_0051B760.F3C.dep_0051F36C then
            Inc(I);
          Q := F4;
          Q := Q + I * 4;
          Q := PInteger(Q)^;
          Q := Q + P.F14;
        end else
          Q := F4 + P.F14;
      end else
        Exit;
      if Q = 0 then Exit;
      for I := P.FC - 1 downto 0 do
        Q := PInteger(Q)^;
    end;
    Result := Pointer(Q);
  except
    Result := nil;
  end;
end;
end.
