unit GB0080EAF8;
interface
type
TRec = record
  A: array[0..3] of Integer;
end;
TP = class(TObject)
  Pad0: array[0..$D4-5] of Byte;
  FD4: Integer;
  FD8: Integer;
  function dep_0080E208(X, Y: Integer): Boolean;
  function dep_0080E26C(X, Y: Integer; var B: Byte; var R: TRec): Boolean;
  procedure Outer;
end;
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean;
implementation
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean; begin Result := False; end;
function TP.dep_0080E208(X, Y: Integer): Boolean; begin Result := False; end;
function TP.dep_0080E26C(X, Y: Integer; var B: Byte; var R: TRec): Boolean; begin Result := False; end;
procedure TP.Outer;
  function sub_0080EAF8(X, Y: Integer): Boolean;
  var DX, DY: Integer; B: Byte; R: TRec; I, J: Integer;
  begin
    Result := True;
    if dep_0050FBA0(X, 0, FD4 * 2 - 1) then
      if dep_0050FBA0(Y, 0, FD8 * 2 - 1) then
        if dep_0080E208(X, Y) then
        begin
          Result := False;
          if Odd(X) then DX := -1 else DX := 1;
          if Odd(Y) then DY := -1 else DY := 1;
          for I := 0 to 1 do
            for J := 0 to 1 do
              if (I = 1) or (J = 1) then
                if dep_0080E26C(X + I * DX, Y + J * DY, B, R) then
                begin
                  Result := True;
                  Exit;
                end;
          for I := 0 to 3 do
            for J := 0 to 3 do
              if (I = 3) or (J = 3) then
                if dep_0080E26C(X + I * DX, Y + J * DY, B, R) then
                begin
                  Result := True;
                  Exit;
                end;
        end;
  end;
begin
  sub_0080EAF8(0, 0);
end;
end.
