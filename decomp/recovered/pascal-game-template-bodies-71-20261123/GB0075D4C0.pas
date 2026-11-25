//sym TV0075D4C0.sub_0075D4C0
unit GB0075D4C0;
interface
type
TN = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(M: TObject);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TQ = class(TObject)
  procedure dep_007547CC(O: TObject);
end;
TP = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: AnsiString;
  function dep_00754E40: TQ;
end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF38(P: TP): Integer;
end;
TM = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(A, B: Integer): TObject;
end;
TV0075D4C0 = class(TObject)
  F4: TL;
  Pad0: array[0..23] of Byte;
  F20: TM;
  function dep_0075D298(R: TD008986C0; const S: AnsiString): TN;
  function sub_0075D4C0(P: TP): Boolean;
end;
var dep_00894E68: TD008986C0C;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(M: TObject); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TQ.dep_007547CC(O: TObject); begin end;
function TP.dep_00754E40: TQ; begin Result := nil; end;
function TL.dep_0089DF38(P: TP): Integer; begin Result := 0; end;
function TM.dep_004C3618: Boolean; begin Result := False; end;
function TM.dep_004C32FC(A, B: Integer): TObject; begin Result := nil; end;
function TV0075D4C0.dep_0075D298(R: TD008986C0; const S: AnsiString): TN; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TV0075D4C0.sub_0075D4C0(P: TP): Boolean;
var J: Integer; M: TObject; I: Integer; R: TD008986C0; N: TN;
begin
  Result := False;
  I := F4.dep_0089DF38(P);
  if (I >= 0) and (I < F4.FC) and F20.dep_004C3618 then begin
    M := F20.dep_004C32FC(0, 0);
    R := dep_00894E68.dep_008986C0;
    R.dep_0089917C(M);
    if I < R.dep_0089909C then begin
      N := R.dep_008990A4(I);
      if not dep_0040BE30(N.dep_00896BAC('Name', ''), P.F14) then
        N := dep_0075D298(R, P.F14);
    end else
      N := dep_0075D298(R, P.F14);
    if N <> nil then begin
      N := N.dep_008959F8('Decals');
      if N <> nil then begin
        for J := 0 to N.dep_008959B0 - 1 do
          P.dep_00754E40.dep_007547CC(N.dep_00895D5C(J));
        Result := True;
      end;
    end;
    R.Free;
    M.Free;
  end;
end;
end.
