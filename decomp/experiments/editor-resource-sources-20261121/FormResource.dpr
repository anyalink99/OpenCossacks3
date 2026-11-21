program FormResource;
{$APPTYPE CONSOLE}
uses SysUtils, Classes;
var Input, Output: TFileStream;
begin
  if ParamCount <> 3 then Halt(2);
  Input := TFileStream.Create(ParamStr(2), fmOpenRead or fmShareDenyWrite);
  try
    Output := TFileStream.Create(ParamStr(3), fmCreate);
    try
      if ParamStr(1) = 'decode' then ObjectBinaryToText(Input, Output)
      else if ParamStr(1) = 'encode' then ObjectTextToBinary(Input, Output)
      else Halt(2);
    finally
      Output.Free;
    end;
  finally
    Input.Free;
  end;
end.
