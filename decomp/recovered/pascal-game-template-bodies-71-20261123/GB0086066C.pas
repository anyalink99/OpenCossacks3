//sym TV0086066C.sub_0086066C
unit GB0086066C;
interface
type
TN = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Double;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
end;
TE = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Double;
  F18: Double;
  Pad1: array[0..7] of Byte;
  F28: Double;
  F30: Byte;
  F31: Byte;
  Pad2: array[0..1] of Byte;
  F34: AnsiString;
  F38: Boolean;
  procedure dep_00860D14(const S: AnsiString);
end;
TV0086066C = class(TObject)
  function dep_00860340: TE;
  procedure sub_0086066C(N: TN);
end;
function dep_008472AC(const S: AnsiString): Byte;
function dep_008472E4(const S: AnsiString): Byte;
implementation
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TN.dep_00896B1C(const Name: AnsiString; Def: Single): Double; begin Result := 0; end;
function TN.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
procedure TE.dep_00860D14(const S: AnsiString); begin end;
function TV0086066C.dep_00860340: TE; begin Result := nil; end;
function dep_008472AC(const S: AnsiString): Byte; begin Result := 0; end;
function dep_008472E4(const S: AnsiString): Byte; begin Result := 0; end;
procedure TV0086066C.sub_0086066C(N: TN);
var I: Integer; C: TN; E: TE;
begin
  if N <> nil then
    for I := 0 to N.dep_008959B0 - 1 do begin
      C := N.dep_00895D5C(I);
      E := dep_00860340;
      E.dep_00860D14(C.dep_00896BAC('name', ''));
      E.F10 := C.dep_00896B1C('StartTime', 0);
      E.F18 := C.dep_00896B1C('EndTime', 0);
      E.F28 := C.dep_00896B1C('Period', 0);
      E.F30 := dep_008472AC(C.dep_00896BAC('EventType', ''));
      E.F31 := dep_008472E4(C.dep_00896BAC('EventMode', ''));
      E.F34 := C.dep_00896BAC('OnEventState', '');
      E.F38 := C.dep_008967B4('Enabled', False);
    end;
end;
end.
