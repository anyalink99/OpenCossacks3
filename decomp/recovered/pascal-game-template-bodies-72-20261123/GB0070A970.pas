unit GB0070A970;
interface
type
TE = class;
TD = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Byte;
  function dep_0051F980: Integer;
  function dep_0051F958(I: Integer): TE;
end;
TE = class(TObject)
  F4: AnsiString;
  Pad0: array[0..$14-9] of Byte;
  F14: Integer;
  F18: TD;
end;
TW = class(TObject)
  procedure dep_00865458(const N, V: AnsiString);
end;
PSingle = ^Single;
PBoolean = ^Boolean;
PAnsiString = ^AnsiString;
TV0070A970 = class(TObject)
  function dep_0051FCC8(C: TE): TE;
  function dep_0051944C: Integer;
  function dep_00519424(I: Integer): TE;
  procedure sub_0070A970(W: TW; C: TE; const Filter: AnsiString);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0040C758(V: Integer): AnsiString;
function dep_0040EA70(V: Extended): AnsiString;
function dep_0040CBFC(B, UseBoolStrs: Boolean): AnsiString;
implementation
function TD.dep_0051F980: Integer; begin Result := 0; end;
function TD.dep_0051F958(I: Integer): TE; begin Result := nil; end;
procedure TW.dep_00865458(const N, V: AnsiString); begin end;
function TV0070A970.dep_0051FCC8(C: TE): TE; begin Result := nil; end;
function TV0070A970.dep_0051944C: Integer; begin Result := 0; end;
function TV0070A970.dep_00519424(I: Integer): TE; begin Result := nil; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_0040C758(V: Integer): AnsiString; begin Result := ''; end;
function dep_0040EA70(V: Extended): AnsiString; begin Result := ''; end;
function dep_0040CBFC(B, UseBoolStrs: Boolean): AnsiString; begin Result := ''; end;
procedure TV0070A970.sub_0070A970(W: TW; C: TE; const Filter: AnsiString);
var Base, I, N: Integer; D: TD;
begin
  if W <> nil then
  begin
    D := nil;
    Base := 0;
    if C <> nil then
    begin
      C := dep_0051FCC8(C);
      if C <> nil then
      begin
        D := C.F18;
        Base := C.F14;
      end;
    end;
    if D <> nil then
      N := D.dep_0051F980
    else
      N := dep_0051944C;
    for I := 0 to N - 1 do
    begin
      if D <> nil then
        C := D.dep_0051F958(I)
      else
        C := dep_00519424(I);
      if (Filter = '') or dep_0040BE30(C.F4, Filter) then
        case C.F18.F2C of
          1, 2: W.dep_00865458(C.F4, dep_0040C758(PInteger(C.F14 + Base)^));
          3: W.dep_00865458(C.F4, dep_0040EA70(PSingle(C.F14 + Base)^));
          4: W.dep_00865458(C.F4, PAnsiString(C.F14 + Base)^);
          5: W.dep_00865458(C.F4, dep_0040CBFC(PBoolean(C.F14 + Base)^, False));
        end;
    end;
  end;
end;
end.
