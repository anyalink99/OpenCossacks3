unit GB00677AE0;
{$G+}
interface
uses GC00677AE0;
type
TW6 = class(TObject)
  function dep_005A4E78: Pointer;
end;
TW7 = class(TObject)
  function dep_005A566C(P: Pointer): TW6;
end;
TW8 = class(TObject)
  Pad0: array[0..$100-5] of Byte;
  F100: TW7;
end;
TW5 = class(TObject)
  function dep_0053CBAC(const S: AnsiString; N: Integer; X: Integer): AnsiString;
end;
TW4 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TW5;
end;
TW3 = class(TObject)
  function dep_005A4734(P: Pointer): TW4;
end;
TW9 = class(TObject)
  Pad0: array[0..$26C-5] of Byte;
  F26C: TW3;
end;
TW2 = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TW8;
  function dep_00710248: TW9;
end;
TW1 = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TW2;
end;
function dep_00705944: TW1;
function dep_0053CBAC(A: TW5; const S: AnsiString; N: Integer; X: Integer): AnsiString;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
function dep_0053F3DC(P: Pointer; const W: WideString; C: Word; X: Single): WideString;
procedure sub_00677AE0(P: Pointer; Idx, N: Integer); stdcall;
implementation
function TW6.dep_005A4E78: Pointer; begin Result := nil; end;
function TW7.dep_005A566C(P: Pointer): TW6; begin Result := nil; end;
function TW5.dep_0053CBAC(const S: AnsiString; N: Integer; X: Integer): AnsiString; begin Result := ''; end;
function TW3.dep_005A4734(P: Pointer): TW4; begin Result := nil; end;
function TW2.dep_00710248: TW9; begin Result := nil; end;
function dep_0053CBAC(A: TW5; const S: AnsiString; N: Integer; X: Integer): AnsiString; begin Result := ''; end;
function dep_00705944: TW1; begin Result := nil; end;
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
function dep_0053F3DC(P: Pointer; const W: WideString; C: Word; X: Single): WideString; begin Result := ''; end;
procedure sub_00677AE0(P: Pointer; Idx, N: Integer); stdcall;
var O: TW4;
begin
  Idx := dep_004A6E54(Idx, 0, 255);
  if N >= 1 then
  begin
    O := dep_00705944.F4C.dep_00710248.F26C.dep_005A4734(P);
    if O <> nil then
      dep_009044D0[Idx] := dep_0053CBAC(O.FC, dep_009044D0[Idx], N, 0)
    else
    begin
      O := TW4(dep_00705944.F4C.F50.F100.dep_005A566C(P));
      if O <> nil then
        dep_009044D0[Idx] := dep_0053F3DC(TW6(O).dep_005A4E78, dep_009044D0[Idx], 13, N);
    end;
  end;
end;
end.
