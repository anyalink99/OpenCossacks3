unit GB006C3A80;
interface
type
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure M(C: Integer); virtual;
end;
TD00864914 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  Pad0: array[0..$20-$C-1] of Byte;
  F20: TV;
  constructor dep_00864914;
end;
TD00864914C = class of TD00864914;
TA = class(TObject)
  function dep_00863D4C(const S: AnsiString): TD00864914;
  procedure dep_00863B5C(T: TD00864914);
end;
var
  dep_008625E4: TD00864914C;
procedure sub_006C3A80(A: TA; const B: AnsiString; C: Integer); stdcall;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.M(C: Integer); begin end;
constructor TD00864914.dep_00864914; begin end;
function TA.dep_00863D4C(const S: AnsiString): TD00864914; begin Result := nil; end;
procedure TA.dep_00863B5C(T: TD00864914); begin end;
procedure sub_006C3A80(A: TA; const B: AnsiString; C: Integer); stdcall;
var T: TD00864914;
begin
  T := A.dep_00863D4C(B);
  if T = nil then begin
    T := dep_008625E4.dep_00864914;
    T.F8 := B;
    A.dep_00863B5C(T);
  end;
  T.F20.M(C);
end;
end.
