unit GB0040351C;
interface
function dep_004034AC(var t: TTextRec; Mode: Word): Integer;
function _Append(var t: TTextRec): Integer;
implementation
function dep_004034AC(var t: TTextRec; Mode: Word): Integer; begin Result := 0; end;
function _Append(var t: TTextRec): Integer;
begin
  Result := dep_004034AC(t, fmInOut);
end;
end.
