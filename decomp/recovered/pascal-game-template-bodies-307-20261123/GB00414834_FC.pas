unit GB00414834_FC;

{ FastMove (Fastcode project, John O'Harrow): Move replacement for SSE3 CPUs.
  Hand-written assembler: 0..36 bytes go through the small-move jump tables,
  longer moves to the SSE3 forward or backward kernel depending on the overlap. }

interface

procedure dep_00413AB4(const Source; var Dest; Count: Integer); { SmallForwardMove }
procedure dep_00413C48(const Source; var Dest; Count: Integer); { SmallBackwardMove }
procedure dep_00414674(const Source; var Dest; Count: Integer); { Forwards_SSE3 }
procedure dep_00414708(const Source; var Dest; Count: Integer); { Backwards_SSE3 }
procedure MoveJOH_SSE3(const Source; var Dest; Count: Integer);

implementation

procedure dep_00413AB4(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_00413C48(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_00414674(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_00414708(const Source; var Dest; Count: Integer);
begin
end;

procedure MoveJOH_SSE3(const Source; var Dest; Count: Integer);
const
  TINYSIZE = 36;
asm
        CMP     ECX, TINYSIZE
        JA      @@Large                 {Count > TINYSIZE or Count < 0}
        CMP     EAX, EDX
        JBE     @@SmallCheck
        ADD     EAX, ECX                {small forward move works from the ends}
        ADD     EDX, ECX
        JMP     dep_00413AB4
@@SmallCheck:
        JNE     dep_00413C48
        RET                             {For Compatibility with Delphi's move for Source = Dest}
@@Large:
        JNG     @@Done                  {For Compatibility with Delphi's move for Count < 0}
        CMP     EAX, EDX
        JA      dep_00414674
        JE      @@Done                  {For Compatibility with Delphi's move for Source = Dest}
        SUB     EDX, ECX
        CMP     EAX, EDX
        LEA     EDX, [EDX+ECX]
        JNA     dep_00414674        {no overlap: forward move is safe}
        JMP     dep_00414708        {Source/Dest Overlap}
@@Done:
end; {MoveJOH_SSE3}

end.
