unit XRenderPool;

{ Render / shader pool collections of the native unit XRenderPool (IDR segment _Unit144), declared by the sixteenth
  class witness route (class-metadata-witness-16). The game links them without RTTI; the Real Warfare and XIII
  Century editors (sibling builds of the same unit) carry TXRenderPoolCollection's class TypeInfo with unit name
  XRenderPool, InstanceSize 8 and parent TObject (coordinator decision 2026-12-04, extension of Q-ANONE-1);
  TXShaderPoolCollection lies in the same game segment (Q-META12-3); TXRenderShaderLODPoolCollection has its own
  class TypeInfo in both editors (InstanceSize $10). Each holds the TPersistentObjectList its constructor creates
  (descriptive name FItems); the LOD collection also the two shader pool collections it creates (FShaderPool0/1). Only the layout is described: the methods stay native. }

interface

uses OSWPersistentClasses;

type
  TXRenderPoolCollection = class(TObject)
  private
    FItems: TPersistentObjectList;           { 04 }
  end;

  TXShaderPoolCollection = class(TObject)
  private
    FItems: TPersistentObjectList;           { 04 }
  end;

  TXRenderShaderLODPoolCollection = class(TObject)
  private
    FShaderPool0: TXShaderPoolCollection;    { 04 }
    FShaderPool1: TXShaderPoolCollection;    { 08 }
    FItems: TPersistentObjectList;           { 0C }
  end;

  { Eighty-first route (FREE20): the shader pool item; its unit from the XRenderPool segment mates (sibling build
    segment unit, Q-META12-3). }
  TXShaderPoolItem = class(TObject)
  private
    FRenderPool: TXRenderPoolCollection;         { 04; identifier not evidenced; role from code }
    FUnknown8: Integer;                          { 08; only written (-1) by the constructor; role not evidenced }
    FUnknownC: Byte;                             { 0C; only written (zero) by the constructor; role not evidenced }
    FUnknownD: Byte;                             { 0D; only written (zero) by the constructor; role not evidenced }
    FUnknownE: Word;                             { 0E: no access in any build; type not evidenced; owner decision 2026-12-07 }
  end;

implementation

end.
