unit GB0084631C;
interface
type
TRec = record A, B: Integer; end;
PRec = ^TRec;
TE = class(TObject)
  procedure V0(const R: TRec); virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  function V5: AnsiString; virtual;
end;
TN = class(TObject)
  function dep_00895F6C(var V: AnsiString; const Name: AnsiString): Boolean;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(Src: TObject);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TV = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TE;
  FC: TE;
  F10: TE;
  F14: TE;
  F18: TE;
  F1C: TE;
  F20: TE;
  F24: TE;
  F28: TE;
  F2C: TE;
  F30: TE;
  F34: TE;
  F38: TE;
  F3C: TE;
  F40: TE;
  F44: TE;
  F48: TE;
  F4C: TE;
  F50: TE;
  F54: TE;
  F58: TE;
  F5C: TE;
  procedure sub_0084631C(Src: TObject);
end;
var dep_00894E68: TD008986C0C;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TE.V0(const R: TRec); begin end;
procedure TE.V1; begin end;
procedure TE.V2; begin end;
procedure TE.V3; begin end;
procedure TE.V4; begin end;
function TE.V5: AnsiString; begin end;
function TN.dep_00895F6C(var V: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(Src: TObject); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TV.sub_0084631C(Src: TObject);
var
  Node: TN;
  Doc: TD008986C0;
  I: Integer;
  Name: AnsiString;
begin Self := Self;
  if Src <> nil then begin
    Doc := dep_00894E68.dep_008986C0;
    Doc.dep_0089917C(Src);
    for I := 0 to Doc.dep_0089909C - 1 do begin
      Node := Doc.dep_008990A4(I);
      if Node.dep_00895F6C(Name, 'ClassName') then begin
        if dep_0040BE30(Name, F8.V5) then F8.V0(PRec(Node)^)
        else if dep_0040BE30(Name, FC.V5) then FC.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F10.V5) then F10.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F14.V5) then F14.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F18.V5) then F18.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F1C.V5) then F1C.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F20.V5) then F20.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F24.V5) then F24.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F28.V5) then F28.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F2C.V5) then F2C.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F30.V5) then F30.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F34.V5) then F34.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F38.V5) then F38.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F3C.V5) then F3C.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F40.V5) then F40.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F44.V5) then F44.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F48.V5) then F48.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F4C.V5) then F4C.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F50.V5) then F50.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F54.V5) then F54.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F58.V5) then F58.V0(PRec(Node)^)
        else if dep_0040BE30(Name, F5C.V5) then F5C.V0(PRec(Node)^);
      end;
    end;
    Doc.Destroy;
  end;
end;
end.
