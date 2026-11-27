unit GB0052260C;
interface
type
TR = class(TObject)
  Pad0: array[0..$D-5] of Byte;
  FD: Char;
  Pad1: array[0..0] of Byte;
  FF: Char;
  Pad2: array[0..2] of Byte;
  F13: Char;
  Pad3: array[0..0] of Byte;
  F15: Char;
end;
function dep_005225D4: Pointer;
function dep_005221D4(L: Pointer): Integer;
function dep_005221DC(L: Pointer; I: Integer): TR;
function sub_0052260C(A, B: Integer; const C, D: AnsiString): TR;
implementation
function dep_005225D4: Pointer; begin Result := nil; end;
function dep_005221D4(L: Pointer): Integer; begin Result := 0; end;
function dep_005221DC(L: Pointer; I: Integer): TR; begin Result := nil; end;
function sub_0052260C(A, B: Integer; const C, D: AnsiString): TR;
var CA: Pointer absolute C; DA: Pointer absolute D; L: Pointer; LA: Pointer absolute L; I: Integer; Ch: Char;
begin
  Result := nil;
  L := dep_005225D4;
  if L <> nil then begin
    for I := 0 to dep_005221D4(L) - 1 do begin
      Result := dep_005221DC(L, I);
      Ch := Result.FD;
      if (Ch = C[1]) and ((Ch = #0) or (Result.FF = C[2])) then
      begin
        Ch := Result.F13;
        if (Ch = D[1]) and ((Ch = #0) or (Result.F15 = D[2])) then
          Exit;
      end;
    end;
    Result := nil;
  end;
end;
end.
