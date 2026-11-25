//sym TV00551358.sub_00551358
unit GB00551358;
interface
type
TV00551358 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  procedure sub_00551358(const Value: AnsiString);
end;
function dep_00414A6C(const Sub, S: AnsiString; Offset: Integer): Integer;
function dep_0040C978(const S: AnsiString): Integer;
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer;
implementation
function dep_00414A6C(const Sub, S: AnsiString; Offset: Integer): Integer; begin Result := 0; end;
function dep_0040C978(const S: AnsiString): Integer; begin Result := 0; end;
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer; begin Result := 0; end;
procedure TV00551358.sub_00551358(const Value: AnsiString);
var S: AnsiString; P, Q: Integer;
begin
  try
    P := 1;
    if Value[P] = '"' then P := 2;
    Q := dep_00414A6C(',', Value, P);
    if Value[Q - 1] = '"' then FC := Copy(Value, P, Q - P - 1)
    else FC := Copy(Value, P, Q - P);
    P := Q + 1;
    Q := dep_00414A6C(',', Value, P);
    F10 := dep_0040C978(Copy(Value, P, Q - P));
    P := Q + 1;
    Q := dep_00414A6C(',', Value, P);
    if Q = 0 then Q := Length(Value);
    F14 := dep_0040C978(Copy(Value, P, Q - P));
    P := Q + 1;
    if P <= Length(Value) then begin
      S := Copy(Value, P, Length(Value));
      F18 := dep_0040C9B4(S, -1);
    end
    else F18 := -1;
  finally
  end;
end;
end.
