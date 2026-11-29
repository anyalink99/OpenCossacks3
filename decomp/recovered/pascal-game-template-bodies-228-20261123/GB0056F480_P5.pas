unit GB0056F480_P5;
{@KEY 0056F480} {@SYM alutInit} {@NOTE hand-written: OpenAL header alutInit; the push loop is the compiler's copy of the value open-array parameter argv}
interface
type
  PALint = ^Integer;
  PALbyte = ^Byte;
  PALCdevice = Pointer;
  PALCcontext = Pointer;
var
  {OpenAL procedures resolved at load time (0056E2D4)}
  dep_009035A4: function(const deviceName: PChar): PALCdevice; cdecl; {alcOpenDevice}
  dep_00903588: function(device: PALCdevice; const attrlist: PALint): PALCcontext; cdecl; {alcCreateContext}
  dep_0090358C: function(context: PALCcontext): Integer; cdecl; {alcMakeContextCurrent}
procedure alutInit(argc: PALint; argv: array of PALbyte);
implementation
procedure alutInit(argc: PALint; argv: array of PALbyte);
var
  Context: PALCcontext;
  Device: PALCdevice;
begin
  //Open device
  Device := dep_009035A4(nil); // this is supposed to select the "preferred device"
  //Create context(s)
  Context := dep_00903588(Device, nil);
  //Set active context
  dep_0090358C(Context);
end;
end.
