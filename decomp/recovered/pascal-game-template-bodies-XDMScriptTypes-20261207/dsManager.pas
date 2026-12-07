unit dsManager;

{ TDSManager (VMT 0x534D78, parent dsUnit.TDSUnit, size 0x4C) in its unit dsManager: IDR segment _Unit377 without
  TypeInfo; unit name by coordinator decision Q-ANONJ2-1 (PACKAGEINFO index 368, class name T + unit name, order as
  in dsUnit's header).
  Own fields (META13, ANONJ2/COORD.md; constructor 0x534DD4, Destroy 0x534E40, Compile 0x534F30):
    38 the compiler: Compile stores TDSCompiler.Create(Self) (0x52F4D4) and clears it; TDSCompiler (dsCompiler,
       parent TDSBaseObject) is not declared here, so the field has its nearest declarable ancestor TDSBaseObject
       (owner decision B2);
    3C the tokenizer: Compile stores TDSPasTokenizer.Create (0x517364) and frees it; not declared here: TObject (B2);
    40 a TCriticalSection (the constructor creates it, Compile enters it, Destroy frees it);
    44 the messages, a TStringList (created by the constructor, cleared by Compile, freed by Destroy);
    48 a Boolean (cleared by the constructor and by Compile, tested after each statement batch): the abort flag.
  The names are descriptive. Methods are outside this description. }

interface

uses Classes, SyncObjs, dsBase, dsUnit;

type
  TDSManager = class(TDSUnit)
  private
    FCompiler: TDSBaseObject;                           { 38 }
    FTokenizer: TObject;                                { 3C }
    FLock: TCriticalSection;                            { 40 }
    FMessages: TStringList;                             { 44 }
    FAborted: Boolean;                                  { 48 }
  end;

implementation

end.
