unit HDRShaderSources;

interface

type
  { Borrowed prefix of TXPHDRToneMapShader; the native object owns these strings. }
  PHDRShaderSourceView = ^THDRShaderSourceView;
  THDRShaderSourceView = packed record
    InstancePrefix: array[0..$13B] of Byte;
    VertexSource01Override: AnsiString;
    VertexSource02Override: AnsiString;
    VertexSource03Override: AnsiString;
    VertexSource04Override: AnsiString;
    VertexSource05Override: AnsiString;
    VertexSource06Override: AnsiString;
    VertexSource07Override: AnsiString;
    VertexSource08Override: AnsiString;
    VertexSource09Override: AnsiString;
    VertexSource10Override: AnsiString;
    VertexSource11Override: AnsiString;
    VertexSource12Override: AnsiString;
    VertexSource13Override: AnsiString;
    VertexSource14Override: AnsiString;
    VertexSource15Override: AnsiString;
    VertexSource16Override: AnsiString;
    VertexSource17Override: AnsiString;
    VertexSource18Override: AnsiString;
    VertexSource19Override: AnsiString;
    VertexSource20Override: AnsiString;
    FragmentSource01Override: AnsiString;
    FragmentSource02Override: AnsiString;
    FragmentSource03Override: AnsiString;
    FragmentSource04Override: AnsiString;
    FragmentSource05Override: AnsiString;
    FragmentSource06Override: AnsiString;
    FragmentSource07Override: AnsiString;
    FragmentSource08Override: AnsiString;
    FragmentSource09Override: AnsiString;
    FragmentSource10Override: AnsiString;
    FragmentSource11Override: AnsiString;
    FragmentSource12Override: AnsiString;
    FragmentSource13Override: AnsiString;
    FragmentSource14Override: AnsiString;
    FragmentSource15Override: AnsiString;
    FragmentSource16Override: AnsiString;
    FragmentSource17Override: AnsiString;
    FragmentSource18Override: AnsiString;
    FragmentSource19Override: AnsiString;
    FragmentSource20Override: AnsiString;
  end;

function VertexSource01(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource02(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource03(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource04(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource05(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource06(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource07(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource08(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource09(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource10(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource11(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource12(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource13(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource14(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource15(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource16(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource17(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource18(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource19(Shader: PHDRShaderSourceView): AnsiString;
function VertexSource20(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource01(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource02(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource03(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource04(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource05(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource06(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource07(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource08(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource09(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource10(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource11(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource12(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource13(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource14(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource15(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource16(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource17(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource18(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource19(Shader: PHDRShaderSourceView): AnsiString;
function FragmentSource20(Shader: PHDRShaderSourceView): AnsiString;

implementation

uses HDRShaderDefaults;

function VertexSource01(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource01Override) > 0 then
    Result := Shader^.VertexSource01Override
  else
    Result := GLSLVertex01;
end;

function VertexSource02(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource02Override) > 0 then
    Result := Shader^.VertexSource02Override
  else
    Result := GLSLVertex01;
end;

function VertexSource03(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource03Override) > 0 then
    Result := Shader^.VertexSource03Override
  else
    Result := GLSLVertex01;
end;

function VertexSource04(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource04Override) > 0 then
    Result := Shader^.VertexSource04Override
  else
    Result := GLSLVertex01;
end;

function VertexSource05(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource05Override) > 0 then
    Result := Shader^.VertexSource05Override
  else
    Result := GLSLVertex05;
end;

function VertexSource06(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource06Override) > 0 then
    Result := Shader^.VertexSource06Override
  else
    Result := GLSLVertex05;
end;

function VertexSource07(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource07Override) > 0 then
    Result := Shader^.VertexSource07Override
  else
    Result := GLSLVertex05;
end;

function VertexSource08(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource08Override) > 0 then
    Result := Shader^.VertexSource08Override
  else
    Result := GLSLVertex05;
end;

function VertexSource09(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource09Override) > 0 then
    Result := Shader^.VertexSource09Override
  else
    Result := GLSLVertex05;
end;

function VertexSource10(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource10Override) > 0 then
    Result := Shader^.VertexSource10Override
  else
    Result := GLSLVertex05;
end;

function VertexSource11(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource11Override) > 0 then
    Result := Shader^.VertexSource11Override
  else
    Result := GLSLVertex05;
end;

function VertexSource12(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource12Override) > 0 then
    Result := Shader^.VertexSource12Override
  else
    Result := GLSLVertex05;
end;

function VertexSource13(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource13Override) > 0 then
    Result := Shader^.VertexSource13Override
  else
    Result := GLSLVertex05;
end;

function VertexSource14(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource14Override) > 0 then
    Result := Shader^.VertexSource14Override
  else
    Result := GLSLVertex05;
end;

function VertexSource15(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource15Override) > 0 then
    Result := Shader^.VertexSource15Override
  else
    Result := GLSLVertex05;
end;

function VertexSource16(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource16Override) > 0 then
    Result := Shader^.VertexSource16Override
  else
    Result := GLSLVertex05;
end;

function VertexSource17(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource17Override) > 0 then
    Result := Shader^.VertexSource17Override
  else
    Result := GLSLVertex05;
end;

function VertexSource18(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource18Override) > 0 then
    Result := Shader^.VertexSource18Override
  else
    Result := GLSLVertex05;
end;

function VertexSource19(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource19Override) > 0 then
    Result := Shader^.VertexSource19Override
  else
    Result := GLSLVertex05;
end;

function VertexSource20(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.VertexSource20Override) > 0 then
    Result := Shader^.VertexSource20Override
  else
    Result := GLSLVertex05;
end;

function FragmentSource01(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource01Override) > 0 then
    Result := Shader^.FragmentSource01Override
  else
    Result := GLSLFragment01;
end;

function FragmentSource02(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource02Override) > 0 then
    Result := Shader^.FragmentSource02Override
  else
    Result := GLSLFragment02;
end;

function FragmentSource03(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource03Override) > 0 then
    Result := Shader^.FragmentSource03Override
  else
    Result := GLSLFragment03;
end;

function FragmentSource04(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource04Override) > 0 then
    Result := Shader^.FragmentSource04Override
  else
    Result := GLSLFragment04;
end;

function FragmentSource05(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource05Override) > 0 then
    Result := Shader^.FragmentSource05Override
  else
    Result := GLSLFragment05;
end;

function FragmentSource06(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource06Override) > 0 then
    Result := Shader^.FragmentSource06Override
  else
    Result := GLSLFragment06;
end;

function FragmentSource07(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource07Override) > 0 then
    Result := Shader^.FragmentSource07Override
  else
    Result := GLSLFragment07;
end;

function FragmentSource08(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource08Override) > 0 then
    Result := Shader^.FragmentSource08Override
  else
    Result := GLSLFragment08;
end;

function FragmentSource09(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource09Override) > 0 then
    Result := Shader^.FragmentSource09Override
  else
    Result := GLSLFragment09;
end;

function FragmentSource10(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource10Override) > 0 then
    Result := Shader^.FragmentSource10Override
  else
    Result := GLSLFragment10;
end;

function FragmentSource11(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource11Override) > 0 then
    Result := Shader^.FragmentSource11Override
  else
    Result := GLSLFragment11;
end;

function FragmentSource12(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource12Override) > 0 then
    Result := Shader^.FragmentSource12Override
  else
    Result := GLSLFragment12;
end;

function FragmentSource13(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource13Override) > 0 then
    Result := Shader^.FragmentSource13Override
  else
    Result := GLSLFragment13;
end;

function FragmentSource14(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource14Override) > 0 then
    Result := Shader^.FragmentSource14Override
  else
    Result := GLSLFragment14;
end;

function FragmentSource15(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource15Override) > 0 then
    Result := Shader^.FragmentSource15Override
  else
    Result := GLSLFragment15;
end;

function FragmentSource16(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource16Override) > 0 then
    Result := Shader^.FragmentSource16Override
  else
    Result := GLSLFragment16;
end;

function FragmentSource17(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource17Override) > 0 then
    Result := Shader^.FragmentSource17Override
  else
    Result := GLSLFragment17;
end;

function FragmentSource18(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource18Override) > 0 then
    Result := Shader^.FragmentSource18Override
  else
    Result := GLSLFragment18;
end;

function FragmentSource19(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource19Override) > 0 then
    Result := Shader^.FragmentSource19Override
  else
    Result := GLSLFragment19;
end;

function FragmentSource20(Shader: PHDRShaderSourceView): AnsiString;
begin
  if Length(Shader^.FragmentSource20Override) > 0 then
    Result := Shader^.FragmentSource20Override
  else
    Result := GLSLFragment20;
end;

end.
