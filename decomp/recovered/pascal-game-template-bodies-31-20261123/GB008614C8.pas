unit GB008614C8;
interface
type
TW008614C8_0 = class;
TW008614C8_2 = class;
TV008614C8 = class;
TW008614C8_0 = class(TObject)

end;
TW008614C8_2 = class(TObject)
  function dep_00895430(const P0: AnsiString): TW008614C8_0;
end;
TV008614C8 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  function dep_0086122C: Integer;
  function dep_00860FB4(P0: Integer): Integer;
  procedure sub_008614C8(A: TW008614C8_2);
end;
function dep_00895430(P0: TObject; const P1: AnsiString): Integer;
procedure dep_008601F0(P0: Integer; P1: Integer);
procedure dep_00896E90(P0: TObject; const P1: AnsiString; P2: Byte);
implementation
function TW008614C8_2.dep_00895430(const P0: AnsiString): TW008614C8_0;
begin Result := nil; end;
function TV008614C8.dep_0086122C: Integer;
begin Result := 0; end;
function TV008614C8.dep_00860FB4(P0: Integer): Integer;
begin Result := 0; end;
function dep_00895430(P0: TObject; const P1: AnsiString): Integer;
begin Result := 0; end;
procedure dep_008601F0(P0: Integer; P1: Integer);
begin end;
procedure dep_00896E90(P0: TObject; const P1: AnsiString; P2: Byte);
begin end;
procedure TV008614C8.sub_008614C8(A: TW008614C8_2);
var S0: TW008614C8_0; L0: Integer; I1: Integer; L2: Integer;
begin
  S0 := A.dep_00895430('TriggerManager');
  L0 := dep_0086122C;
  for I1 := 0 to (L0 - 1) do begin
L2 := dep_00895430(S0, '*');
dep_008601F0(dep_00860FB4(I1), L2);
end;
  dep_00896E90(S0, 'Enabled', F3C);
end;
end.
