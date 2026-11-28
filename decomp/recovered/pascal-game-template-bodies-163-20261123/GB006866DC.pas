unit GB006866DC;
interface
type
TSS = class(TObject)
  constructor dep_0042861C(const S: string);
end;
TSSC = class of TSS;
T74 = class(TObject)
  procedure dep_008983A4(S: TSS);
end;
procedure dep_0067E180(A, B, C, D, E: Integer; var S: string);
procedure sub_006866DC(O: T74; A, B, C, D, E: Integer); stdcall;
var dep_00422D78: TSSC;
implementation
constructor TSS.dep_0042861C(const S: string); begin end;
procedure T74.dep_008983A4(S: TSS); begin end;
procedure dep_0067E180(A, B, C, D, E: Integer; var S: string); begin end;
procedure sub_006866DC(O: T74; A, B, C, D, E: Integer); stdcall;
var S: string; Strm: TSS; L: T74;
begin
  try
    dep_0067E180(A, B, C, D, E, S);
    try
      L := O;
      Strm := dep_00422D78.dep_0042861C(S);
      L.dep_008983A4(Strm);
    finally
      Strm.Free;
    end;
  except
  end;
end;
end.
