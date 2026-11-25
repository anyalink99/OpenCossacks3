unit GB0075D640;
interface
type
TW5 = class(TObject)
  procedure dep_00754BB0(N: TObject);
end;
TW1 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: AnsiString;
  function dep_00754E64: TW5;
end;
TW2 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF38(P: TW1): Integer;
end;
TW4 = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008959F8(const Name: AnsiString): TW4;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(S: TObject);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TW4;
end; TD008986C0C = class of TD008986C0;
TV0075D640 = class(TObject)
  F4: TW2;
  Pad0: array[0..$20-9] of Byte;
  F20: AnsiString;
  function dep_0075D298(D: TD008986C0; const Name: AnsiString): TW4;
  function sub_0075D640(A: TW1): Boolean;
end;
var dep_00894E68: TD008986C0C;
function dep_004C3618(const S: AnsiString): Boolean;
function dep_004C32FC(const S: AnsiString; A, B: Integer): TObject;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
procedure TW5.dep_00754BB0(N: TObject); begin end;
function TW1.dep_00754E64: TW5; begin Result := nil; end;
function TW2.dep_0089DF38(P: TW1): Integer; begin Result := 0; end;
function TW4.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TW4.dep_008959F8(const Name: AnsiString): TW4; begin Result := nil; end;
function TW4.dep_008959B0: Integer; begin Result := 0; end;
function TW4.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(S: TObject); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TW4; begin Result := nil; end;
function TV0075D640.dep_0075D298(D: TD008986C0; const Name: AnsiString): TW4; begin Result := nil; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function dep_004C32FC(const S: AnsiString; A, B: Integer): TObject; begin Result := nil; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TV0075D640.sub_0075D640(A: TW1): Boolean;
var K: Integer; St: TObject; I: Integer; D: TD008986C0; N: TW4;
begin
  Result := False;
  I := F4.dep_0089DF38(A);
  if (I >= 0) and (I < F4.FC) and dep_004C3618(F20) then begin
    St := dep_004C32FC(F20, 0, 0);
    D := dep_00894E68.dep_008986C0;
    D.dep_0089917C(St);
    if I < D.dep_0089909C then begin
      N := D.dep_008990A4(I);
      if not dep_0040BE30(N.dep_00896BAC('Name', ''), A.F14) then
        N := dep_0075D298(D, A.F14);
    end else
      N := dep_0075D298(D, A.F14);
    if N <> nil then begin
      N := N.dep_008959F8('Waters');
      if N <> nil then begin
        for K := 0 to N.dep_008959B0 - 1 do
          A.dep_00754E64.dep_00754BB0(N.dep_00895D5C(K));
        Result := True;
      end;
    end;
    D.Free;
    St.Free;
  end;
end;
end.
