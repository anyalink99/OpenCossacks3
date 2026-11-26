unit GB00543488;
interface
type
TE = class(TObject)
  procedure dep_004EC114(B: Boolean);
  procedure dep_004EC124(B: Boolean);
end;
T18 = class(TObject)
  function dep_004EF158: TE;
end;
{$A1}
TR = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: T18;
end;
T34 = class(TObject)
  function dep_004F0D48(const S: AnsiString): TR;
end;
T4 = class(TObject)
  Pad0: array[0..$34-$4-1] of Byte;
  F34: T34;
  function dep_004F1EF4(const A, B: AnsiString; X: Integer): TR;
end;
T8 = class(TObject)
  procedure v0(const S: AnsiString); virtual;
  procedure v1(const S: AnsiString); virtual;
  procedure v2(const S: AnsiString); virtual;
  procedure v3(const S: AnsiString); virtual;
  procedure v4(const S: AnsiString); virtual;
  procedure v5(const S: AnsiString); virtual;
  procedure v6(const S: AnsiString); virtual;
  procedure v7(const S: AnsiString); virtual;
  procedure v8(const S: AnsiString); virtual;
  procedure v9(const S: AnsiString); virtual;
  procedure v10(const S: AnsiString); virtual;
  procedure v11(const S: AnsiString); virtual;
  procedure v12(const S: AnsiString); virtual;
  procedure v13(const S: AnsiString); virtual;
  procedure v14(const S: AnsiString); virtual;
end;
TX = class(TObject)
  F4: T4;
  F8: T8;
  function sub_00543488(A, B: AnsiString): TR;
end;
{$A8}
function dep_004C3618(const S: AnsiString): Boolean;
implementation
procedure TE.dep_004EC114(B: Boolean); begin end;
procedure TE.dep_004EC124(B: Boolean); begin end;
function T18.dep_004EF158: TE; begin end;
function T34.dep_004F0D48(const S: AnsiString): TR; begin end;
function T4.dep_004F1EF4(const A, B: AnsiString; X: Integer): TR; begin end;
procedure T8.v0(const S: AnsiString); begin end;
procedure T8.v1(const S: AnsiString); begin end;
procedure T8.v2(const S: AnsiString); begin end;
procedure T8.v3(const S: AnsiString); begin end;
procedure T8.v4(const S: AnsiString); begin end;
procedure T8.v5(const S: AnsiString); begin end;
procedure T8.v6(const S: AnsiString); begin end;
procedure T8.v7(const S: AnsiString); begin end;
procedure T8.v8(const S: AnsiString); begin end;
procedure T8.v9(const S: AnsiString); begin end;
procedure T8.v10(const S: AnsiString); begin end;
procedure T8.v11(const S: AnsiString); begin end;
procedure T8.v12(const S: AnsiString); begin end;
procedure T8.v13(const S: AnsiString); begin end;
procedure T8.v14(const S: AnsiString); begin end;
function dep_004C3618(const S: AnsiString): Boolean; begin end;
function TX.sub_00543488(A, B: AnsiString): TR;
var E: TE;
begin
  Result := F4.F34.dep_004F0D48(A);
  if Result = nil then
  begin
    if dep_004C3618(B) then
    begin
      Result := F4.dep_004F1EF4(A, B, 0);
      E := Result.F18.dep_004EF158;
      E.dep_004EC114(True);
      E.dep_004EC124(False);
    end;
    F8.v14(B);
  end;
end;
end.
