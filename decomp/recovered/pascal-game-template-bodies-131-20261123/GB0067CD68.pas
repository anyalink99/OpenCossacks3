unit GB0067CD68;
{$G+}
//sym=sub_0067CD68
//extra=gc67CD68.pas
interface
uses GC0067CD68;
type
TFC = class(TObject)
  function dep_0053CBAC(const S: AnsiString; N: Integer; K: Integer): AnsiString;
end;
TO1 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TFC;
end;
TR = class(TObject)
  function dep_0053F3DC(const S: WideString; C: Word; V: Single): WideString;
end;
TO2 = class(TObject)
  function dep_005A4E78: TR;
end;
T26C = class(TObject)
  function dep_005A4734(A: Integer): TO1;
end;
T100 = class(TObject)
  function dep_005A566C(A: Integer): TO2;
end;
T50 = class(TObject)
  Pad0: array[0..$100-5] of Byte;
  F100: T100;
end;
T248 = class(TObject)
  Pad0: array[0..$26C-5] of Byte;
  F26C: T26C;
end;
T4C = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: T50;
  function dep_00710248: T248;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: T4C;
end;
function dep_00705944: TG;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
procedure sub_0067CD68(A, Idx, N: Integer); stdcall;
implementation
function TFC.dep_0053CBAC(const S: AnsiString; N: Integer; K: Integer): AnsiString; begin Result := ''; end;
function TR.dep_0053F3DC(const S: WideString; C: Word; V: Single): WideString; begin end;
function TO2.dep_005A4E78: TR; begin Result := nil; end;
function T26C.dep_005A4734(A: Integer): TO1; begin Result := nil; end;
function T100.dep_005A566C(A: Integer): TO2; begin Result := nil; end;
function T4C.dep_00710248: T248; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
procedure sub_0067CD68(A, Idx, N: Integer); stdcall;
var O1: TO1; O2: TO2;
begin
  O1 := O1; Idx := Idx; Idx := Idx;
  Idx := dep_004A6E54(Idx, 0, 255);
  if N >= 1 then
  begin
    O1 := dep_00705944.F4C.dep_00710248.F26C.dep_005A4734(A);
    if O1 <> nil then
      dep_009044D0[Idx] := O1.FC.dep_0053CBAC(dep_009044D0[Idx], N, 1)
    else
    begin
      O2 := dep_00705944.F4C.F50.F100.dep_005A566C(A);
      if O2 <> nil then
          dep_009044D0[Idx] := O2.dep_005A4E78.dep_0053F3DC(dep_009044D0[Idx], 13, N);
    end;
  end;
end;
end.
