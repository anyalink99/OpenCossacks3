unit GB005A1A1C;
interface
type
TR = class(TObject) public
  FPad: array[0..$CB] of Byte; FD0: Integer;
end;
TE = class(TObject) public
  FPad: array[0..$23] of Byte; F28: Single;
  function dep_007EB634: Boolean;
  function dep_007EB6F0: TR;
end;
TS = class(TObject) public
  FPad: array[0..$9F] of Byte; FA4: TObject; FPad2: array[0..$57] of Byte; F100: TE;
  function sub_005A1A1C: Word;
end;
function dep_00872EE0(O: TObject): Word;
function dep_004A2B6C(A, B, C: Single): Single;
function dep_004A6A5C(S: Single): Word;
implementation
function TE.dep_007EB634: Boolean; begin Result := False; end;
function TE.dep_007EB6F0: TR; begin Result := nil; end;
function dep_00872EE0(O: TObject): Word; begin Result := 0; end;
function dep_004A2B6C(A, B, C: Single): Single; begin Result := 0; end;
function dep_004A6A5C(S: Single): Word; begin Result := 0; end;
function TS.sub_005A1A1C: Word;
begin
  if (F100 <> nil) and F100.dep_007EB634 then
    Result := dep_004A6A5C(dep_004A2B6C(dep_00872EE0(FA4), F100.dep_007EB6F0.FD0, F100.F28))
  else
    Result := dep_00872EE0(FA4);
end;
end.
