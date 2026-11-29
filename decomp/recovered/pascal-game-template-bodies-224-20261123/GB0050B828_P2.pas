unit GB0050B828_P2;
{ SYM GB0050B828_P2 }
{ KEEP dep_00902EF4 }
{ BIND Windows.RegisterWindowMessage=408CEC }
interface
uses Windows;

const
  cTickOSWCadencer = 'TickOSWCadencer';

var
  dep_00902EF4: Cardinal;   // vWMTickCadencer: the cadencer's private window message
  dep_00902F00: Int64;      // vCounterFrequency: performance counter frequency, 0 when unavailable

{ GLCrossPlatform-style QueryPerformanceFrequency wrapper of _Unit359 (0x891638) }
function dep_00891638(var Val: Int64): Boolean;

implementation

function dep_00891638(var Val: Int64): Boolean; begin Result := False; end;

initialization
  // Get our Windows message ID
  dep_00902EF4 := RegisterWindowMessage(cTickOSWCadencer);
  // Preparation for high resolution timer
  if not dep_00891638(dep_00902F00) then
    dep_00902F00 := 0;
end.
