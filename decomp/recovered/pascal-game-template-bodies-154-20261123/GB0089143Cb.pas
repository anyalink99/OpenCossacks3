unit GB0089143Cb;
interface
uses GC0089143Cb;
type
TOO = (o0, o1, o2, o3, o4, o5, o6, o7, o8, o9, o10, o11, o12, o13, o14, o15, o16, o17, o18, o19, o20);
TOS = set of TOO;
TC0043E260 = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TOS;
  Pad1: array[0..$70-$60-1] of Byte;
  F70: AnsiString;
  Pad2: array[0..3] of Byte;
  F78: AnsiString;
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  function V15: Boolean; virtual;
  constructor dep_0043ED70(AOwner: TObject);
  function dep_0043F5B8: AnsiString;
end;
function sub_0089143C(var FileName: AnsiString; const Filter: AnsiString): Boolean;
implementation
procedure TC0043E260.V00; begin end;
procedure TC0043E260.V01; begin end;
procedure TC0043E260.V02; begin end;
procedure TC0043E260.V03; begin end;
procedure TC0043E260.V04; begin end;
procedure TC0043E260.V05; begin end;
procedure TC0043E260.V06; begin end;
procedure TC0043E260.V07; begin end;
procedure TC0043E260.V08; begin end;
procedure TC0043E260.V09; begin end;
procedure TC0043E260.V10; begin end;
procedure TC0043E260.V11; begin end;
procedure TC0043E260.V12; begin end;
procedure TC0043E260.V13; begin end;
procedure TC0043E260.V14; begin end;
function TC0043E260.V15: Boolean; begin Result := False; end;
constructor TC0043E260.dep_0043ED70(AOwner: TObject); begin end;
function TC0043E260.dep_0043F5B8: AnsiString; begin end;
function sub_0089143C(var FileName: AnsiString; const Filter: AnsiString): Boolean;
var
  D: TC0043E260;
begin
  D := TC0043E260.dep_0043ED70(dep_00900034);
  try
    D.F5C := [o2, o3, o12];
    if Filter <> '' then D.F70 := Filter;
    D.F78 := FileName;
    Result := D.V15;
    if Result then
    begin
      FileName := D.dep_0043F5B8;
    end;
  finally
    D.Free;
  end;
end;
end.
