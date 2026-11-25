unit GB0067A448;
interface
type
TN = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: AnsiString;
  procedure dep_008970B0(const Name: AnsiString; V: Integer);
end;
TX = class(TObject)
  procedure dep_00895878;
  function dep_00895430(const S: AnsiString): TN;
end;
TM = class(TObject)
  Pad0: array[0..$74-$4-1] of Byte;
  F74: TX;
  function dep_007061C8(A: Integer): TObject;
end;
TC005F4650 = class(TObject)
  Pad0: array[0..$268-$4-1] of Byte;
  F268: TObject;
end;
TC005F4458 = class(TObject)
  function dep_005F5AE4: Integer;
  function dep_005F5968(I: Integer): AnsiString;
  function dep_005F5AA0(I: Integer): Integer;
end;
function dep_00705944: TM;
procedure sub_0067A448(A: Integer); stdcall;
implementation
procedure TN.dep_008970B0(const Name: AnsiString; V: Integer); begin end;
procedure TX.dep_00895878; begin end;
function TX.dep_00895430(const S: AnsiString): TN; begin Result := nil; end;
function TM.dep_007061C8(A: Integer): TObject; begin Result := nil; end;
function TC005F4458.dep_005F5AE4: Integer; begin Result := 0; end;
function TC005F4458.dep_005F5968(I: Integer): AnsiString; begin end;
function TC005F4458.dep_005F5AA0(I: Integer): Integer; begin Result := 0; end;
function dep_00705944: TM; begin Result := nil; end;
procedure sub_0067A448(A: Integer); stdcall;
var T: TObject;
  I: Integer;
  N: TN;
begin
  T := dep_00705944.dep_007061C8(A);
  if (T <> nil) and (T is TC005F4650) then
    T := TC005F4650(T).F268;
  if (T <> nil) and (T is TC005F4458) and (dep_00705944.F74 <> nil) then
  begin
    dep_00705944.F74.dep_00895878;
    for I := 0 to TC005F4458(T).dep_005F5AE4 - 1 do
    begin
      N := dep_00705944.F74.dep_00895430('*');
      N.F10 := TC005F4458(T).dep_005F5968(I);
      N.dep_008970B0('tag', TC005F4458(T).dep_005F5AA0(I));
    end;
  end;
end;
end.
