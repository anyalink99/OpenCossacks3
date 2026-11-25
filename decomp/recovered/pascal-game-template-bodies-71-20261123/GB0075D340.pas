unit GB0075D340;
interface
type
TW5 = class(TObject)
  procedure dep_0075463C(O: TObject);
end;
TW4 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: AnsiString;
  function dep_00754E1C: TW5;
end;
TN = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(S: TObject);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TW1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF38(O: TObject): Integer;
end;
TW2 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(A, B: Integer): TObject;
end;
TV0075D340 = class(TObject)
  F4: TW1;
  Pad0: array[0..23] of Byte;
  F20: TW2;
  function dep_0075D298(D: TD008986C0; const S: AnsiString): TN;
  function sub_0075D340(A: TW4): Boolean;
end;
var dep_00894E68: TD008986C0C;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TW5.dep_0075463C(O: TObject); begin end;
function TW4.dep_00754E1C: TW5; begin Result := nil; end;
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(S: TObject); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function TW1.dep_0089DF38(O: TObject): Integer; begin Result := 0; end;
function TW2.dep_004C3618: Boolean; begin Result := False; end;
function TW2.dep_004C32FC(A, B: Integer): TObject; begin Result := nil; end;
function TV0075D340.dep_0075D298(D: TD008986C0; const S: AnsiString): TN; begin Result := nil; end;
function TV0075D340.sub_0075D340(A: TW4): Boolean;
var I, J: Integer; Strm: TObject; Doc: TD008986C0; Node: TN;
begin
  Result := False;
  I := F4.dep_0089DF38(A);
  if (I >= 0) and (I < F4.FC) and F20.dep_004C3618 then begin
    Strm := F20.dep_004C32FC(0, 0);
    Doc := dep_00894E68.dep_008986C0;
    Doc.dep_0089917C(Strm);
    if I < Doc.dep_0089909C then begin
      Node := Doc.dep_008990A4(I);
      if not dep_0040BE30(Node.dep_00896BAC('Name', ''), A.F14) then Node := dep_0075D298(Doc, A.F14);
    end else
      Node := dep_0075D298(Doc, A.F14);
    if Node <> nil then begin
      Node := Node.dep_008959F8('Objects');
      if Node <> nil then begin
        for J := 0 to Node.dep_008959B0 - 1 do
          A.dep_00754E1C.dep_0075463C(Node.dep_00895D5C(J));
        Result := True;
      end;
    end;
    Doc.Free;
    Strm.Free;
  end;
end;
end.
