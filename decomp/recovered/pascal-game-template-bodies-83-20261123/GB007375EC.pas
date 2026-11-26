unit GB007375EC;
interface
type
TN = class(TObject)
  function dep_00895430(const S: AnsiString): TN;
  procedure dep_00895878;
  procedure dep_00898270(V: TObject; B: Boolean);
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_00899DBC(A, B, C, D: Integer): TN;
  procedure dep_0089940C(const S: AnsiString);
end;
TD008986C0C = class of TD008986C0;
TV = class(TObject)
  procedure dep_00711C38(N: TN);
  procedure dep_00866078(N: TN);
end;
TW = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TV;
end;
TP = class(TObject)
  F4: AnsiString;
  F8: TV;
  Pad0: array[0..$1C-$C-1] of Byte;
  F1C: TW;
  F20: TObject;
  function dep_00737498: AnsiString;
  procedure sub_007375EC(B, C: Boolean);
end;
var dep_00894E68: TD008986C0C;
function dep_004C322C(const S: AnsiString): Boolean;
implementation
function dep_004C322C(const S: AnsiString): Boolean; begin Result := False; end;
function TN.dep_00895430(const S: AnsiString): TN; begin Result := nil; end;
procedure TN.dep_00895878; begin end;
procedure TN.dep_00898270(V: TObject; B: Boolean); begin end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_00899DBC(A, B, C, D: Integer): TN; begin Result := nil; end;
procedure TD008986C0.dep_0089940C(const S: AnsiString); begin end;
procedure TV.dep_00711C38(N: TN); begin end;
procedure TV.dep_00866078(N: TN); begin end;
function TP.dep_00737498: AnsiString; begin end;
procedure TP.sub_007375EC(B, C: Boolean);
var X: TD008986C0; N: TN;
begin
  if dep_004C322C(dep_00737498 + F4 + '\') then begin
    X := dep_00894E68.dep_008986C0;
    try
      N := X.dep_00899DBC(0, 0, 0, 0);
      if B then begin
        F8.dep_00711C38(N.dep_00895430('Engine'));
        X.dep_0089940C(dep_00737498 + F4 + '\' + 'profile.cfg');
        N.dep_00895878;
      end;
      if C then begin
        F1C.F18.dep_00866078(N.dep_00895430('Variables'));
        N.dep_00895430('UserStruct').dep_00898270(F20, True);
        X.dep_0089940C(dep_00737498 + F4 + '\' + 'profile.dat');
      end;
    finally
      X.Free;
    end;
  end;
end;
end.
