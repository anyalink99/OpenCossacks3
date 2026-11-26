unit GB00619990;
//M TX.sub_00619990
interface
type
TN = class(TObject)
  function dep_00896BAC(const N, D: AnsiString): AnsiString;
  function dep_008959F8(const N: AnsiString): TN;
end;
TA = class(TObject)
  procedure dep_00614628(N: TN);
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: TA;
  F10: TA;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  function sub_00619990(N: TN): Boolean;
end;
implementation
function TN.dep_00896BAC(const N, D: AnsiString): AnsiString; begin end;
function TN.dep_008959F8(const N: AnsiString): TN; begin Result := nil; end;
procedure TA.dep_00614628(N: TN); begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3(const S: AnsiString); begin end;
function TX.sub_00619990(N: TN): Boolean;
var RA: Boolean absolute Result;
begin
  Result := False;
  if N <> nil then begin
    V3(N.dep_00896BAC('Name', F8));
    FC.dep_00614628(N.dep_008959F8('Axis1'));
    F10.dep_00614628(N.dep_008959F8('Axis2'));
    Result := True;
  end;
end;
end.
