unit GB00892270_G6;
{ _Unit359 initialization: the unit's string globals (finalized by the accepted
  _Unit359.Finalization 008921F8) make the compiler frame the section in try/finally; the first
  of them is initialized from the Consts resource string sAllFilter, which the compiler loads
  through its resource-string import table before the section's own statement stores the
  start time. }
interface
uses Consts;
var
  dep_008FB27C: AnsiString = sAllFilter;
  dep_009052FC: AnsiString;
  dep_008FB284: AnsiString;
  dep_008FB288: AnsiString;
  dep_008FB28C: AnsiString;
  dep_008FB290: array[0..24] of AnsiString;
  dep_00905300: Double;
function dep_008916C4: Double;   { local time of day in milliseconds }
implementation
function dep_008916C4: Double; begin Result := 0; end;
initialization
  dep_00905300 := dep_008916C4;
end.
