unit GB0075FEE0;
interface
type
TN = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
end;
TF = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: AnsiString;
  Pad1: array[0..$48-$40-1] of Byte;
  F48: AnsiString;
  Pad2: array[0..$58-$4C-1] of Byte;
  F58: AnsiString;
  Pad3: array[0..$80-$5C-1] of Byte;
  F80: AnsiString;
  Pad4: array[0..$F0-$84-1] of Byte;
  FF0: AnsiString;
  function dep_0050C7BC(X: TN): Boolean;
  function dep_00886108(X: TN): Boolean;
  function dep_00883280(X: TN): Boolean;
  function dep_0087E598(X: TN): Boolean;
  function dep_00879E6C(X: TN): Boolean;
  function dep_008033D4(X: TN): Boolean;
  function dep_007FFEBC(X: TN): Boolean;
  function dep_007F9028(X: TN): Boolean;
  function dep_007F00DC(X: TN): Boolean;
end;
TV = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: TF;
  procedure dep_0075F490(T: Byte);
  procedure dep_00760338(const S: AnsiString);
  function dep_0075F3C0: Byte;
  function sub_0075FEE0(X: TN): Boolean;
end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte;
var dep_008FA52C: array[0..9] of AnsiString;
implementation
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TF.dep_0050C7BC(X: TN): Boolean; begin Result := False; end;
function TF.dep_00886108(X: TN): Boolean; begin Result := False; end;
function TF.dep_00883280(X: TN): Boolean; begin Result := False; end;
function TF.dep_0087E598(X: TN): Boolean; begin Result := False; end;
function TF.dep_00879E6C(X: TN): Boolean; begin Result := False; end;
function TF.dep_008033D4(X: TN): Boolean; begin Result := False; end;
function TF.dep_007FFEBC(X: TN): Boolean; begin Result := False; end;
function TF.dep_007F9028(X: TN): Boolean; begin Result := False; end;
function TF.dep_007F00DC(X: TN): Boolean; begin Result := False; end;
procedure TV.dep_0075F490(T: Byte); begin end;
procedure TV.dep_00760338(const S: AnsiString); begin end;
function TV.dep_0075F3C0: Byte; begin Result := 0; end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte; begin Result := 0; end;
function TV.sub_0075FEE0(X: TN): Boolean;
var
  T: Byte;
begin T := T;
  Result := False;
  if X <> nil then begin
    T := dep_00895358(dep_008FA52C, X.dep_00896BAC('PFXType', ''), 0);
    if T <> 0 then begin
      dep_0075F490(T);
      dep_00760338(X.dep_00896BAC('Name', FC));
      if dep_0075F3C0 = 1 then begin
        Result := F10.dep_0050C7BC(X);
        F10.F58 := FC;
      end else if dep_0075F3C0 = 2 then begin
        Result := F10.dep_00886108(X);
        F10.F80 := FC;
      end else if dep_0075F3C0 = 3 then begin
        Result := F10.dep_00883280(X);
        F10.FF0 := FC;
      end else if dep_0075F3C0 = 4 then begin
        Result := F10.dep_0087E598(X);
        F10.F48 := FC;
      end else if dep_0075F3C0 = 5 then begin
        Result := F10.dep_00879E6C(X);
        F10.F3C := FC;
      end else if dep_0075F3C0 = 6 then begin
        Result := F10.dep_008033D4(X);
        F10.F3C := FC;
      end else if dep_0075F3C0 = 7 then begin
        Result := F10.dep_007FFEBC(X);
        F10.F3C := FC;
      end else if dep_0075F3C0 = 8 then begin
        Result := F10.dep_007F9028(X);
        F10.F3C := FC;
      end else if dep_0075F3C0 = 9 then begin
        Result := F10.dep_007F00DC(X);
        F10.F3C := FC;
      end;
    end;
  end;
end;

end.
