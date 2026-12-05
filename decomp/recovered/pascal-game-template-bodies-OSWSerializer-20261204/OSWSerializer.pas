unit OSWSerializer;

{ Source revision of C3OSWCodecs.ReadOSWStruct (object-graph-04, pascal-osw-codecs, 0x898D6C): the recursive struct
  reader in the real unit OSWSerializer, with the lexeme record under its native name TLexeme.

  Unit evidence: IDR puts the reader, the line classifier 0x898844, the child lookup 0x898C28, the parser
  constructor/destructor 0x8986C0/0x898714 and the node method 0x8957C4 (VMT slot 0 of TOSWParserStruct) in one unit
  segment (_Unit93); the class TypeInfo of TOSWParserStruct (tkClass, VMT 0x894E08) names the unit OSWSerializer
  (segment TypeInfo, owner decisions B1/Q-META12-1; also detached-class-type-headers-20261128).

  TLexeme: the native record TypeInfo 0x898754 (cell 0x898750) is named TLexeme, size 0x14, four AnsiString fields at
  0/4/8/C. It sits between TOSWParserEx.Destroy 0x898714 and the routine 0x898788, so the record is declared in the
  implementation section (Delphi emits an implementation type's RTTI where it is declared). It is the accepted
  C3OSWCodecs.TOSWToken (object-graph-04 checks both descriptors), whose field names and the Byte kind at 0x10
  (the reader's `mov bl, [ebp-10h]`) are kept; record field names do not reach the image.

  Layouts and names: TOSWParserStruct (VMT 0x894E08, size 0x1C, parent TObject, strings at 0x10/0x14) and
  TOSWParserEx (VMT 0x894EB4, size 0x10, parent TObject) are the accepted C3 views of C3CastleImport (pascal-castle-
  import README: Parent 4, Parser 8, Children C, Value 10, Name 14, token kind 18) with an F prefix. TOSWParserEx: the
  node list FNodes 4 (TPersistentObjectList, created by the constructor 0x8986C0), two Booleans 8 and 9 (the
  constructor sets both to True; 9 is the write mode of the accepted C3OSWCodecs view, 8 selects between the two path
  writers 0x8994D0/0x8995F8 in the text writer 0x899740) and the error line C (Integer, -1 after the constructor and
  the destructor; C3OSWCodecs README). The names of fields without RTTI are invented and do not reach the image.
  OSWPersistentClasses is META4's declaration, copied unchanged (owner decision V1). The methods of both classes
  are outside this description.

  The reader is copied from the accepted body unchanged except for the type names: the absolute aliases and the
  unused Text local of the accepted source keep its frame and register allocation.

  Boundaries (placeholders bound to the native bodies, owner decision V1; targets.json): the line classifier
  0x898844 and the child lookup 0x898C28 (accepted in object-graph-04, unchanged) as dep_<VA> routines. }

interface

uses
  Classes, SysUtils, OSWPersistentClasses;

type
  TOSWParserEx = class;

  TOSWParserStruct = class(TObject)
  private
    FParent: TOSWParserStruct;                { 04 }
    FParser: TOSWParserEx;                    { 08 }
    FChildren: TPersistentObjectList;         { 0C }
    FValue: AnsiString;                       { 10 }
    FName: AnsiString;                        { 14 }
    FTokenKind: Integer;                      { 18 }
  public
    property Value: AnsiString read FValue write FValue;
  end;

  TOSWParserEx = class(TObject)
  private
    FNodes: TPersistentObjectList;            { 04 }
    FIndexedPaths: Boolean;                   { 08 }
    FWriting: Boolean;                        { 09 }
    FErrorLine: Integer;                      { 0C }
  end;

function ReadOSWStruct(Node: TOSWParserStruct; Lines: TStrings; Index: Integer; var Last: Integer): Boolean;

implementation

type
  TLexeme = record
    Name, Value, ReferenceFile, ReferenceName: AnsiString;
    Kind: Byte;
  end;

procedure dep_00898844(const Line: AnsiString; var Token: TLexeme); begin end;
function dep_00898C28(const Name: AnsiString; Node: TOSWParserStruct; ReferenceFile, ReferenceName: AnsiString): TOSWParserStruct; begin Result := nil; end;

function ReadOSWStruct(Node: TOSWParserStruct; Lines: TStrings; Index: Integer; var Last: Integer): Boolean;
var I: Integer; Child: TOSWParserStruct; Kind: Byte; Token: TLexeme; Text: AnsiString;
  NodeAlias: TOSWParserStruct absolute Node;
  LinesAlias: TStrings absolute Lines;
begin
  Result := False;
  if (Node <> nil) and (Lines <> nil) then begin
    Last := Lines.Count - 1; I := Index;
    while I < Lines.Count do begin
      dep_00898844(Lines[I], Token);
      Kind := Token.Kind;
      if Kind = 2 then begin Inc(I); Continue; end;
      if Kind = 4 then begin
        Result := False;
        if SameText(Token.Name, 'struct.end') then begin Result := True; Last := I; Exit; end;
        if SameText(Token.Name, 'struct.begin') then begin
          Child := dep_00898C28(Token.Value, Node, Token.ReferenceFile, Token.ReferenceName);
          Result := ReadOSWStruct(Child, Lines, I + 1, Last);
          if Result then I := Last;
        end;
        if not Result then Exit;
      end;
      if Kind = 0 then begin
        Child := dep_00898C28(Token.Name, Node, Token.ReferenceFile, Token.ReferenceName);
        if Child <> nil then Child.Value := Token.Value;
      end;
      Inc(I);
    end;
    Result := False;
  end;
end;

end.
