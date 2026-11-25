unit GB006CB138;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TW0 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_00896E90(const P0: AnsiString; P1: Boolean);
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
  procedure dep_0089713C(const P0: AnsiString; P1: Single);
  procedure dep_00896F1C(const P0: AnsiString; const V: TVec4; N: Integer);
end;
{$A1}
TV = class(TObject)
  Pad4: array[$4..$7] of Byte;
  F8: AnsiString;
  FC: Boolean;
  PadD: array[$D..$F] of Byte;
  F10: AnsiString;
  F14: AnsiString;
  F18: AnsiString;
  F1C: AnsiString;
  F20: Boolean;
  F21: Boolean;
  F22: Boolean;
  F23: Boolean;
  F24: Boolean;
  F25: Boolean;
  F26: Boolean;
  F27: Boolean;
  F28: Boolean;
  F29: Boolean;
  Pad2A: array[$2A..$2B] of Byte;
  F2C: Single;
  F30: Single;
  F34: Single;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: Single;
  F4C: Boolean;
  Pad4D: array[$4D..$4F] of Byte;
  F50: AnsiString;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  F60: Boolean;
  F61: Boolean;
  F62: Boolean;
  F63: Boolean;
  F64: Boolean;
  F65: Boolean;
  Pad66: array[$66..$67] of Byte;
  F68: TVec4;
  function sub_006CB138(A: TW0): Boolean;
end;
{$A8}
implementation
procedure TW0.dep_008971C4(const P0: AnsiString; const P1: AnsiString); begin end;
procedure TW0.dep_00896E90(const P0: AnsiString; P1: Boolean); begin end;
procedure TW0.dep_008970B0(const P0: AnsiString; P1: Integer); begin end;
procedure TW0.dep_0089713C(const P0: AnsiString; P1: Single); begin end;
procedure TW0.dep_00896F1C(const P0: AnsiString; const V: TVec4; N: Integer); begin end;
function TV.sub_006CB138(A: TW0): Boolean;
begin
  if A <> nil then begin
    A.dep_008971C4('ClassName', ClassName);
    A.dep_008971C4('Name', F8);
    A.dep_008971C4('OnInStartReachedState', F10);
    A.dep_008971C4('OnInEndReachedState', F14);
    A.dep_008971C4('OnOutStartReachedState', F18);
    A.dep_008971C4('OnOutEndReachedState', F1C);
    A.dep_00896E90('OnInEndReachedDisable', F20);
    A.dep_00896E90('OnInEndReachedFreeEffect', F21);
    A.dep_00896E90('OnInEndReachedFreeOwner', F22);
    A.dep_00896E90('OnOutEndReachedDisable', F23);
    A.dep_00896E90('OnOutEndReachedFreeEffect', F24);
    A.dep_00896E90('OnOutEndReachedFreeOwner', F25);
    A.dep_00896E90('OnInEndReachedInvisible', F26);
    A.dep_00896E90('OnOutEndReachedInvisible', F27);
    A.dep_00896E90('InEnabled', F28);
    A.dep_00896E90('OutEnabled', F29);
    A.dep_0089713C('InStartTime', F2C);
    A.dep_0089713C('InEndTime', F30);
    A.dep_0089713C('InStartAlpha', F34);
    A.dep_0089713C('InEndAlpha', F38);
    A.dep_0089713C('OutStartTime', F3C);
    A.dep_0089713C('OutEndTime', F40);
    A.dep_0089713C('OutStartAlpha', F44);
    A.dep_0089713C('OutEndAlpha', F48);
    A.dep_00896E90('IgnoreFrameBlend', F4C);
    A.dep_008971C4('AnimNameOnly', F50);
    A.dep_008970B0('AnimIndOnly', F54);
    A.dep_008970B0('AnimStartFrame', F58);
    A.dep_008970B0('AnimEndFrame', F5C);
    A.dep_00896E90('UseZWrite', F60);
    A.dep_00896E90('UseBlend', F61);
    A.dep_00896E90('UseAlpha', F62);
    A.dep_00896E90('UseColor', F63);
    A.dep_00896E90('UseCull', F64);
    A.dep_00896E90('UseOwnerAlpha', F65);
    A.dep_00896F1C('Color', F68, 4);
    A.dep_00896E90('Deferred', FC);
    Result := True;
  end else Result := False;
end;
end.
