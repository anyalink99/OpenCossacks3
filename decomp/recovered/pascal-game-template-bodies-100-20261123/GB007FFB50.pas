unit GB007FFB50;
interface
type
TC007FE480 = class(TObject)
  constructor dep_00410DD4(const Msg: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0, FA4: array of Single;
  FA8: Pointer;
  FAC: Pointer;
  FB0: Integer;
  procedure SetSlices(N: Integer);
end;
procedure dep_004A665C(const A: array of Single; const B: array of Single; X, Y: Single);
implementation
constructor TC007FE480.dep_00410DD4(const Msg: AnsiString); begin end;
procedure dep_004A665C(const A: array of Single; const B: array of Single; X, Y: Single); begin end;
procedure TX.SetSlices(N: Integer);
begin
  if N > 0 then begin
    FB0 := N;
    SetLength(FA0, FB0 + 1);
    SetLength(FA4, FB0 + 1);
    dep_004A665C(FA4, FA0, 0, 360);
    GetMem(FA8, (FB0 + 1) * 2 * 16);
    GetMem(FAC, (FB0 + 1) * 2 * 16);
  end else
    raise TC007FE480.dep_00410DD4('Slices must be more than0!');
end;
end.
