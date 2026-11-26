unit GB0051DEDC;
//va=51DEDC
//size=75
//sym=sub_0051DEDC
//keep=@sub_0051DEDC
interface
function dep_0040C758(I: Integer): string;
procedure sub_0051DEDC(var S: string; I: Integer); stdcall;
implementation
function dep_0040C758(I: Integer): string; begin end;
procedure sub_0051DEDC(var S: string; I: Integer); stdcall;
begin
  S := dep_0040C758(I);
end;
end.
