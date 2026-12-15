unit x64_Instruction;

interface

uses x64_Argument, x64_ModRM, x64_SIB, x64_Immediate, x64_Prefixes;

type
  TX64_InstrContent = (
    x64ic_Prefixes, x64ic_OpcodeEx, x64ic_Opcode, x64ic_ModRm, x64ic_SIB, x64ic_Displacement8,
    x64ic_Displacement16, x64ic_Displacement32, x64ic_Immediate8, x64ic_Immediate16,
    x64ic_Immediate32); // @size 1
  TX64_InstrContents = set of TX64_InstrContent; // @size $02
  TX64_Instruction = object // @size $24
    Prefixes: TX64_Prefixes; // @offset $00
    EscapeByte: Byte; // @offset $02
    Opcode: Byte; // @offset $03
    ModRM: TX64_ModRM; // @offset $04
    SIB: TX64_SIB; // @offset $07
    Displacement: TX64_Immediate; // @offset $0A
    Immediate: TX64_Immediate; // @offset $0E
    Parts: TX64_InstrContents; // @offset $12
    DisplacementLinkKind: TX64_ArgumentState; // @offset $14
    DisplacementLinkValue: TObject; // @offset $18
    ImmediateLinkKind: TX64_ArgumentState; // @offset $1C
    ImmediateLinkValue: TObject; // @offset $20
    procedure Reset; // @addr $52D820
  end;

function x64_ToString(const Instruction: TX64_Instruction): AnsiString; // @unbound

implementation

function x64_ToString(const Instruction: TX64_Instruction): AnsiString;
begin
  Result := '';
end;

{ @routine $52D820 TX64_Instruction_Reset }
procedure TX64_Instruction.Reset;
begin
  Parts := [];
  Prefixes := [];
  EscapeByte := 0;
  Opcode := 0;
  ModRM.Reset;
  SIB.Reset;
  Displacement.Reset;
  Immediate.Reset;
  Parts := [];
  DisplacementLinkKind := x64astate_None;
  DisplacementLinkValue := nil;
  ImmediateLinkKind := x64astate_None;
  ImmediateLinkValue := nil;
end;
{ @end $52D820 }

// @unit-initialization $52D8B0
// @unit-finalization $52D880
initialization
finalization
end.
