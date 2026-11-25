unit GB0057B5EC;
interface
type
TEv = procedure(Sender: TObject) of object;
TW1 = class(TObject)
  Pad0: array[0..203] of Byte;
  GD0: Single;
  GD4: Single;
  GD8: Single;
  GDC: Single;
  GE0: Single;
  GE4: Single;
  Pad1: array[0..55] of Byte;
  G120: Single;
  G124: Single;
  G128: Single;
  G12C: Single;
  Pad2: array[0..7] of Byte;
  G138: Single;
  G13C: Single;
  Pad3: array[0..151] of Byte;
  G1D8: TEv;
  G1E0: TEv;
  G1E8: TEv;
  Pad4: array[0..151] of Byte;
  G288: TEv;
  G290: TEv;
  G298: TEv;
  G2A0: TEv;
  Pad5: array[0..15] of Byte;
  G2B8: TEv;
  Pad6: array[0..23] of Byte;
  G2D8: TEv;
end;
TV0057B5EC = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW1;
  Pad1: array[0..15] of Byte;
  F70: Single;
  F74: Single;
  F78: Single;
  F7C: Single;
  F80: Single;
  F84: Single;
  F88: Single;
  F8C: Single;
  Pad2: array[0..15] of Byte;
  FA0: Single;
  FA4: Single;
  FA8: Single;
  FAC: Single;
  FB0: TEv;
  FB8: TEv;
  FC0: TEv;
  FC8: TEv;
  procedure dep_0057B72C(Sender: TObject);
  procedure dep_0057B75C(Sender: TObject);
  procedure dep_0057B7BC(Sender: TObject);
  procedure dep_0057B7D8(Sender: TObject);
  procedure dep_0057B7F4(Sender: TObject);
  procedure sub_0057B5EC;
end;
implementation
procedure TV0057B5EC.dep_0057B72C(Sender: TObject); begin end;
procedure TV0057B5EC.dep_0057B75C(Sender: TObject); begin end;
procedure TV0057B5EC.dep_0057B7BC(Sender: TObject); begin end;
procedure TV0057B5EC.dep_0057B7D8(Sender: TObject); begin end;
procedure TV0057B5EC.dep_0057B7F4(Sender: TObject); begin end;
procedure TV0057B5EC.sub_0057B5EC;
begin
  if F5C <> nil then
    with F5C do begin
      GD0 := F70;
      GD4 := F74;
      GE0 := F78;
      GE4 := F7C;
      GD8 := F80;
      GDC := F84;
      G138 := F88;
      G13C := F8C;
      G120 := FA0;
      G124 := FA4;
      G128 := FA8;
      G12C := FAC;
      G298 := dep_0057B72C;
      G290 := FC8;
      G1E8 := FB8;
      G1D8 := FB0;
      G1E0 := FC0;
      G2B8 := dep_0057B75C;
      G288 := dep_0057B7BC;
      G2A0 := dep_0057B7D8;
      G2D8 := dep_0057B7F4;
    end;
end;
end.
