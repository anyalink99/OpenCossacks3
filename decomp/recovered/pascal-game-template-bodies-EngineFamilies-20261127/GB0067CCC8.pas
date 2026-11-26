unit GB0067CCC8;
interface
type
TZ = class(TObject)
  procedure dep_0053F200(const S: AnsiString; B: Byte; V: Single; var D: AnsiString);
end;
TQ = class(TObject)
  function dep_005A4E78: TZ;
end;
TF = class(TObject)
  procedure dep_0053CBAC(const S: AnsiString; N: Integer; Z: Integer; var D: AnsiString);
end;
TR = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TF;
end;
TK = class(TObject)
  function dep_005A4734(K: Integer): TR;
end;
TH = class(TObject)
  Pad0: array[0..$26C-5] of Byte;
  F26C: TK;
end;
TJ = class(TObject)
  Pad0: array[0..$100-5] of Byte;
  F100: TObject;
end;
TI = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TJ;
end;
TW = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TI;
end;
function dep_00705944: TW;
function dep_00710248(I: TI): TH;
function dep_005A566C(J: TObject; K: Integer): TQ;
function sub_0067CCC8(A2: Integer; const A3: AnsiString; A4: Integer): AnsiString; stdcall;
implementation
procedure TZ.dep_0053F200(const S: AnsiString; B: Byte; V: Single; var D: AnsiString); begin end;
function TQ.dep_005A4E78: TZ; begin Result := nil; end;
procedure TF.dep_0053CBAC(const S: AnsiString; N: Integer; Z: Integer; var D: AnsiString); begin end;
function TK.dep_005A4734(K: Integer): TR; begin Result := nil; end;
function dep_00705944: TW; begin Result := nil; end;
function dep_00710248(I: TI): TH; begin Result := nil; end;
function dep_005A566C(J: TObject; K: Integer): TQ; begin Result := nil; end;
function sub_0067CCC8(A2: Integer; const A3: AnsiString; A4: Integer): AnsiString; stdcall;
var R: TR;
begin

  Result := A3;
  if (A3 <> '') and (A4 >= 1) then begin
    R := dep_00710248(dep_00705944.F4C).F26C.dep_005A4734(A2);
    if R <> nil then
      R.FC.dep_0053CBAC(A3, A4, 1, Result)
    else begin
      R := TR(dep_005A566C(dep_00705944.F4C.F50.F100, A2));
      if R <> nil then
        TQ(R).dep_005A4E78.dep_0053F200(A3, 13, A4, Result);
    end;
  end;
end;
end.
