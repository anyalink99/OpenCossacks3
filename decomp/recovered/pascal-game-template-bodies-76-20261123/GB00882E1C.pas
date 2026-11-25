unit GB00882E1C;
interface
type
TR12 = record A, B, C: Integer; end;
TVec4 = record X, Y, Z, W: Single; end;
TIt = class(TObject)
  procedure dep_0088448C(Src: TObject);
end;
TP00882E1C = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TObject); virtual;
end;
{$A1}
TC008816B0 = class(TP00882E1C)
  Pad0: array[0..59] of Byte;
  F40: Integer;
  Pad1: array[0..15] of Byte;
  F54: Integer;
  F58: Byte;
  Pad2: array[0..6] of Byte;
  F60: Integer;
  F64: Integer;
  Pad3: array[0..3] of Byte;
  F6C: Integer;
  F70: Integer;
  F74: Integer;
  F78: Integer;
  F7C: Integer;
  F80: Integer;
  F84: Integer;
  F88: Integer;
  F8C: TR12;
  F98: Single;
  F9C: Byte;
  F9D: Byte;
  F9E: Byte;
  F9F: Byte;
  FA0: Byte;
  FA1: Byte;
  Pad4: array[0..1] of Byte;
  FA4: Integer;
  FA8: Integer;
  FAC: TVec4;
  FBC: TVec4;
  FCC: Integer;
  FD0: Integer;
  FD4: Integer;
  FD8: Integer;
  FDC: Integer;
  FE0: Integer;
  FE4: Integer;
  FE8: Integer;
  FEC: Integer;
  FF0: AnsiString;
  procedure dep_00883128(V: Integer);
  procedure dep_00883154(V: Integer);
  procedure dep_00883EA0;
  procedure dep_00883EBC;
  function dep_00883194: Integer;
  function dep_00883180(I: Integer): TObject;
  function dep_00883ED4(I: Integer): TIt;
  function dep_008831C0: Integer;
  procedure dep_008831C8(V: Integer);
  function dep_0088319C: AnsiString;
  procedure dep_008831B4(const S: AnsiString);
  procedure dep_00883060(const R: TR12);
  procedure dep_008830C8(V: Single);
  procedure Assign(Source: TObject); override;
end;
{$A8}
implementation
procedure TIt.dep_0088448C(Src: TObject); begin end;
procedure TP00882E1C.V0; begin end;
procedure TP00882E1C.V1; begin end;
procedure TP00882E1C.Assign(Source: TObject); begin end;
procedure TC008816B0.dep_00883128(V: Integer); begin end;
procedure TC008816B0.dep_00883154(V: Integer); begin end;
procedure TC008816B0.dep_00883EA0; begin end;
procedure TC008816B0.dep_00883EBC; begin end;
function TC008816B0.dep_00883194: Integer; begin Result := 0; end;
function TC008816B0.dep_00883180(I: Integer): TObject; begin Result := nil; end;
function TC008816B0.dep_00883ED4(I: Integer): TIt; begin Result := nil; end;
function TC008816B0.dep_008831C0: Integer; begin Result := 0; end;
procedure TC008816B0.dep_008831C8(V: Integer); begin end;
function TC008816B0.dep_0088319C: AnsiString; begin end;
procedure TC008816B0.dep_008831B4(const S: AnsiString); begin end;
procedure TC008816B0.dep_00883060(const R: TR12); begin end;
procedure TC008816B0.dep_008830C8(V: Single); begin end;
procedure TC008816B0.Assign(Source: TObject);
var I: Integer;
begin
  if Source is TC008816B0 then
  begin
    with TC008816B0(Source) do
    begin
      Self.dep_00883128(F40);
      Self.dep_00883154(F54);
      Self.F60 := F60;
      Self.F64 := F64;
      Self.dep_00883EA0;
      Self.dep_00883EBC;
      for I := 0 to dep_00883194 - 1 do
        Self.dep_00883ED4(-1).dep_0088448C(TC008816B0(Source).dep_00883180(I));
    end;
    with TC008816B0(Source) do
    begin
      Self.F58 := F58;
      Self.dep_008831C8(dep_008831C0);
      Self.dep_008831B4(dep_0088319C);
      Self.F6C := F6C;
      Self.F74 := F74;
      Self.F78 := F78;
      Self.F7C := F7C;
      Self.F80 := F80;
      Self.F84 := F84;
      Self.F88 := F88;
      Self.F9C := F9C;
      Self.dep_00883060(F8C);
      Self.dep_008830C8(F98);
      Self.F9D := F9D;
      Self.F9E := F9E;
      Self.F9F := F9F;
      Self.FA0 := FA0;
      Self.FA1 := FA1;
      Self.F70 := F70;
      Self.FA8 := FA8;
      Self.FA4 := FA4;
      Self.FBC := FBC;
      Self.FAC := FAC;
      Self.FD4 := FD4;
      Self.FCC := FCC;
      Self.FD0 := FD0;
      Self.FD8 := FD8;
      Self.FDC := FDC;
      Self.FE0 := FE0;
      Self.FE8 := FE8;
      Self.FEC := FEC;
      Self.FF0 := FF0;
    end;
  end;
end;
end.
