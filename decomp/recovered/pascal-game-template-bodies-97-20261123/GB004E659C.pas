unit GB004E659C;
interface
type TGr = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  constructor Create; virtual;
end;
TGrC = class of TGr;
TQ = class(TObject)
  procedure dep_00434E90(O: TGr);
end;
TX = class(TObject)
  function dep_004E6494(B: Integer): TGrC;
  function dep_004E6624(B: Integer; O: TGr; D: Integer): Boolean;
  function sub_004E659C(B: Integer; C: TQ; D: Integer): Boolean;
end;
implementation
constructor TGr.Create; begin end;
procedure TQ.dep_00434E90(O: TGr); begin end;
function TX.dep_004E6494(B: Integer): TGrC; begin Result := nil; end;
function TX.dep_004E6624(B: Integer; O: TGr; D: Integer): Boolean; begin Result := False; end;
function TX.sub_004E659C(B: Integer; C: TQ; D: Integer): Boolean;
var K: TGrC; O: TGr;
begin
  B := B;
  Self := Self;
  Self := Self;
  Result := False;
  if C <> nil then begin
    K := dep_004E6494(B);
    if K <> nil then begin
      O := K.Create;
      try
        if dep_004E6624(B, O, D) then begin
          C.dep_00434E90(O);
          Result := True;
        end;
      finally
        O.Free;
      end;
    end;
  end;
end;
end.
