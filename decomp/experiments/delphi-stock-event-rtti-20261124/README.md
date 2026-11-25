# Stock Delphi event method RTTI names

This round installs 55 shortstrings from eight standard event types in Classes, Controls, ExtCtrls and ListActns. The fields identify event types and the names and types of their parameters and return values.

The verifier compiles the full stock Pascal units with Delphi 7. Its private class publishes one property for each event type. An exported, MAP-owned VMT accessor proves the compiler's class type info, the property type references and the complete method name layout. Native published properties in the reference image identify the corresponding records through their own relocation cells. The replay checks method kind, parameter flags, number and order, and the exact shortstrings.

The mixed build produces 565 bytes from these declarations. The scoped comparison inverts all 565 template bytes and restores the reference image with the installed fields. The proof credits only string intervals. Runtime and source-edit checks are pending.
