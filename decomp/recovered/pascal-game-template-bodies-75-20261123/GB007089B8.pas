unit GB007089B8;
interface
type
TStrs = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  function V14(const S: AnsiString): Integer; virtual;
end;
TQ = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[0..3] of Byte;
  F10: AnsiString;
  F14: AnsiString;
  F18: AnsiString;
  F1C: AnsiString;
  F20: AnsiString;
  Pad2: array[0..19] of Byte;
  F38: Boolean;
end;
TB8 = class(TObject)
  function dep_0070EDF8: TQ;
end;
TN = class;
TIt = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
end;
TN = class(TObject)
  function dep_00897A90(const Name, Def: AnsiString; X: Boolean): AnsiString;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..139] of Byte;
  F90: AnsiString;
  Pad1: array[0..3] of Byte;
  F98: TStrs;
  F9C: TStrs;
  FA0: TStrs;
  FA4: TStrs;
  Pad2: array[0..15] of Byte;
  FB8: TB8;
  FBC: AnsiString;
  FC0: AnsiString;
  FC4: AnsiString;
  FC8: AnsiString;
  FCC: AnsiString;
  FD0: AnsiString;
  Pad3: array[0..35] of Byte;
  FF8: Boolean;
  FF9: Boolean;
  procedure dep_00709638;
  procedure dep_00709710(B: Boolean);
  procedure dep_0070DAF8;
  procedure dep_00709000(B, C, X, Y: Boolean);
  procedure dep_0070EA28(O: TObject);
  procedure sub_007089B8(R: TN; B: Boolean);
end;
function dep_0089A764(const S: AnsiString): AnsiString;
implementation
procedure TStrs.V0; begin end;
procedure TStrs.V1; begin end;
procedure TStrs.V2; begin end;
procedure TStrs.V3; begin end;
procedure TStrs.V4; begin end;
procedure TStrs.V5; begin end;
procedure TStrs.V6; begin end;
procedure TStrs.V7; begin end;
procedure TStrs.V8; begin end;
procedure TStrs.V9; begin end;
procedure TStrs.V10; begin end;
procedure TStrs.V11; begin end;
procedure TStrs.V12; begin end;
procedure TStrs.V13; begin end;
function TStrs.V14(const S: AnsiString): Integer; begin Result := 0; end;
function TB8.dep_0070EDF8: TQ; begin Result := nil; end;
function TN.dep_00897A90(const Name, Def: AnsiString; X: Boolean): AnsiString; begin Result := ''; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TN.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
procedure TX.dep_00709638; begin end;
procedure TX.dep_00709710(B: Boolean); begin end;
procedure TX.dep_0070DAF8; begin end;
procedure TX.dep_00709000(B, C, X, Y: Boolean); begin end;
procedure TX.dep_0070EA28(O: TObject); begin end;
function dep_0089A764(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure TX.sub_007089B8(R: TN; B: Boolean);
var I: Integer; Q: TQ; P: TN; L: TN;
begin
  if R <> nil then begin
    dep_00709638;
    F90 := R.dep_00897A90('code', F90, True);
    L := R.dep_008959F8('files');
    if L <> nil then
      for I := 0 to L.dep_008959B0 - 1 do begin
        F98.V14(TIt(L.dep_00895D5C(I)).F10);
        F90 := F90 + #13#10 + '//#include<' + TIt(L.dep_00895D5C(I)).F10 + '>' + #13#10 + dep_0089A764(TIt(L.dep_00895D5C(I)).F10);
      end;
    L := R.dep_008959F8('protected');
    if L <> nil then
      for I := 0 to L.dep_008959B0 - 1 do
        FA0.V14(TIt(L.dep_00895D5C(I)).F10);
    L := R.dep_008959F8('private');
    if L <> nil then
      for I := 0 to L.dep_008959B0 - 1 do
        F9C.V14(TIt(L.dep_00895D5C(I)).F10);
    L := R.dep_008959F8('serialized');
    if L <> nil then
      for I := 0 to L.dep_008959B0 - 1 do
        FA4.V14(TIt(L.dep_00895D5C(I)).F10);
    L := R.dep_008959F8('serialproc');
    if L <> nil then begin
      if FB8 = nil then dep_0070DAF8;
      for I := 0 to L.dep_008959B0 - 1 do begin
        P := L.dep_00895D5C(I);
        Q := FB8.dep_0070EDF8;
        Q.F8 := P.dep_00896BAC('type', '');
        Q.F10 := P.dep_00896BAC('serproc', '');
        Q.F14 := P.dep_00896BAC('unsproc', '');
        Q.F18 := P.dep_00896BAC('sizproc', '');
        Q.F1C := P.dep_00896BAC('postproc', '');
        Q.F20 := P.dep_00896BAC('seekproc', '');
        Q.F38 := P.dep_008967B4('over', False);
      end;
    end;
    FBC := R.dep_00896BAC('serialbeforeproc', '');
    FC0 := R.dep_00896BAC('serialafterproc', '');
    FC4 := R.dep_00896BAC('serialfinalproc', '');
    FC8 := R.dep_00896BAC('unserialbeforeproc', '');
    FCC := R.dep_00896BAC('unserialafterproc', '');
    FD0 := R.dep_00896BAC('unserialfinalproc', '');
    FF8 := R.dep_008967B4('optdebugenabled', FF8);
    FF9 := R.dep_008967B4('optrangechecking', FF9);
    dep_00709000(B, True, FF8, FF9);
    dep_0070EA28(Self);
  end else
    dep_00709710(B);
end;
end.
