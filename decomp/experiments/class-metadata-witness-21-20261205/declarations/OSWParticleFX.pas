unit OSWParticleFX;

{ Classes of the native unit OSWParticleFX declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  GLScene fork classes of their unit (RTTI unit name): the fields their installed code evidences, named as the
  GLScene source of those routines (accepted layers) or the native published property of a child class names them and
  after the role that code gives each field (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses OSWCadencer, OSWPersistentClasses;

type
  TOSWParticleList = class(TPersistentObject)
  private
    FOwner: TOSWCustomCadencedComponent;         { 08 TOSWParticleFXManager }
    FItemList: TPersistentObjectList;            { 0C }
    FDirectList: Pointer;                        { 10 }
  end;

implementation

end.
