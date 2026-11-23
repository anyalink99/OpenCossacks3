unit GB008EEE1C;
interface
type
TV008EEE1C = class;
TW008EEE1C_1 = class;
TW008EEE1C_2 = class;
TV008EEE1C = class(TObject)
  Pad0: array[0..759] of Byte;
  F2FC: TW008EEE1C_1;
  Pad1: array[0..7] of Byte;
  F308: TW008EEE1C_2;
  procedure sub_008EEE1C;
end;
TW008EEE1C_1 = class(TObject)

end;
TW008EEE1C_2 = class(TObject)
  procedure dep_004446A4(P0: Integer);
  procedure dep_004446C4(P0: Single; P1: Single);
end;
implementation
procedure TW008EEE1C_2.dep_004446A4(P0: Integer);
begin end;
procedure TW008EEE1C_2.dep_004446C4(P0: Single; P1: Single);
begin end;
procedure TV008EEE1C.sub_008EEE1C;
begin
  if F2FC = nil then Exit;
  if F308 <> nil then begin
F308.dep_004446A4(0);
F308.dep_004446C4(0.0, 0.0);
F308.Free;
F308 := nil;
end;
  F2FC.Destroy;
  F2FC := nil;
end;
end.
