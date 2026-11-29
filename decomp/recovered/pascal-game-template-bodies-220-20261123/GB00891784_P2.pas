unit GB00891784_P2;
{ SYM ReadTimeStampCounter }
interface

{ Reads the CPU time-stamp counter (RDTSC); the 64-bit count is returned in EDX:EAX. }
function ReadTimeStampCounter: Int64;

implementation

function ReadTimeStampCounter: Int64;
asm
  rdtsc                { EDX:EAX := time-stamp counter = Int64 result }
end;

end.
