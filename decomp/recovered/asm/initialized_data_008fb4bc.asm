bits 32
; EditorCommandStrs derived from decomp/recovered/pascal-synedit78/upstream/SynEditKeyCmds.pas
    dd 0 ; ecNone
    dd 9072648 ; native AnsiString payload ecNone
    dd 1 ; ecLeft
    dd 9072664 ; native AnsiString payload ecLeft
    dd 2 ; ecRight
    dd 9072680 ; native AnsiString payload ecRight
    dd 3 ; ecUp
    dd 9072696 ; native AnsiString payload ecUp
    dd 4 ; ecDown
    dd 9072712 ; native AnsiString payload ecDown
    dd 5 ; ecWordLeft
    dd 9072728 ; native AnsiString payload ecWordLeft
    dd 6 ; ecWordRight
    dd 9072748 ; native AnsiString payload ecWordRight
    dd 7 ; ecLineStart
    dd 9072768 ; native AnsiString payload ecLineStart
    dd 8 ; ecLineEnd
    dd 9072788 ; native AnsiString payload ecLineEnd
    dd 9 ; ecPageUp
    dd 9072808 ; native AnsiString payload ecPageUp
    dd 10 ; ecPageDown
    dd 9072828 ; native AnsiString payload ecPageDown
    dd 11 ; ecPageLeft
    dd 9072848 ; native AnsiString payload ecPageLeft
    dd 12 ; ecPageRight
    dd 9072868 ; native AnsiString payload ecPageRight
    dd 13 ; ecPageTop
    dd 9072888 ; native AnsiString payload ecPageTop
    dd 14 ; ecPageBottom
    dd 9072908 ; native AnsiString payload ecPageBottom
    dd 15 ; ecEditorTop
    dd 9072932 ; native AnsiString payload ecEditorTop
    dd 16 ; ecEditorBottom
    dd 9072952 ; native AnsiString payload ecEditorBottom
    dd 17 ; ecGotoXY
    dd 9072976 ; native AnsiString payload ecGotoXY
    dd 101 ; ecSelLeft
    dd 9072996 ; native AnsiString payload ecSelLeft
    dd 102 ; ecSelRight
    dd 9073016 ; native AnsiString payload ecSelRight
    dd 103 ; ecSelUp
    dd 9073036 ; native AnsiString payload ecSelUp
    dd 104 ; ecSelDown
    dd 9073052 ; native AnsiString payload ecSelDown
    dd 105 ; ecSelWordLeft
    dd 9073072 ; native AnsiString payload ecSelWordLeft
    dd 106 ; ecSelWordRight
    dd 9073096 ; native AnsiString payload ecSelWordRight
    dd 107 ; ecSelLineStart
    dd 9073120 ; native AnsiString payload ecSelLineStart
    dd 108 ; ecSelLineEnd
    dd 9073144 ; native AnsiString payload ecSelLineEnd
    dd 109 ; ecSelPageUp
    dd 9073168 ; native AnsiString payload ecSelPageUp
    dd 110 ; ecSelPageDown
    dd 9073188 ; native AnsiString payload ecSelPageDown
    dd 111 ; ecSelPageLeft
    dd 9073212 ; native AnsiString payload ecSelPageLeft
    dd 112 ; ecSelPageRight
    dd 9073236 ; native AnsiString payload ecSelPageRight
    dd 113 ; ecSelPageTop
    dd 9073260 ; native AnsiString payload ecSelPageTop
    dd 114 ; ecSelPageBottom
    dd 9073284 ; native AnsiString payload ecSelPageBottom
    dd 115 ; ecSelEditorTop
    dd 9073308 ; native AnsiString payload ecSelEditorTop
    dd 116 ; ecSelEditorBottom
    dd 9073332 ; native AnsiString payload ecSelEditorBottom
    dd 117 ; ecSelGotoXY
    dd 9073360 ; native AnsiString payload ecSelGotoXY
    dd 198 ; ecSelWord
    dd 9073380 ; native AnsiString payload ecSelWord
    dd 199 ; ecSelectAll
    dd 9073400 ; native AnsiString payload ecSelectAll
    dd 501 ; ecDeleteLastChar
    dd 9073420 ; native AnsiString payload ecDeleteLastChar
    dd 502 ; ecDeleteChar
    dd 9073448 ; native AnsiString payload ecDeleteChar
    dd 503 ; ecDeleteWord
    dd 9073472 ; native AnsiString payload ecDeleteWord
    dd 504 ; ecDeleteLastWord
    dd 9073496 ; native AnsiString payload ecDeleteLastWord
    dd 505 ; ecDeleteBOL
    dd 9073524 ; native AnsiString payload ecDeleteBOL
    dd 506 ; ecDeleteEOL
    dd 9073544 ; native AnsiString payload ecDeleteEOL
    dd 507 ; ecDeleteLine
    dd 9073564 ; native AnsiString payload ecDeleteLine
    dd 508 ; ecClearAll
    dd 9073588 ; native AnsiString payload ecClearAll
    dd 509 ; ecLineBreak
    dd 9073608 ; native AnsiString payload ecLineBreak
    dd 510 ; ecInsertLine
    dd 9073628 ; native AnsiString payload ecInsertLine
    dd 511 ; ecChar
    dd 9073652 ; native AnsiString payload ecChar
    dd 550 ; ecImeStr
    dd 9073668 ; native AnsiString payload ecImeStr
    dd 601 ; ecUndo
    dd 9073688 ; native AnsiString payload ecUndo
    dd 602 ; ecRedo
    dd 9073704 ; native AnsiString payload ecRedo
    dd 603 ; ecCut
    dd 9073720 ; native AnsiString payload ecCut
    dd 201 ; ecCopy
    dd 9073736 ; native AnsiString payload ecCopy
    dd 604 ; ecPaste
    dd 9073752 ; native AnsiString payload ecPaste
    dd 211 ; ecScrollUp
    dd 9073768 ; native AnsiString payload ecScrollUp
    dd 212 ; ecScrollDown
    dd 9073788 ; native AnsiString payload ecScrollDown
    dd 213 ; ecScrollLeft
    dd 9073812 ; native AnsiString payload ecScrollLeft
    dd 214 ; ecScrollRight
    dd 9073836 ; native AnsiString payload ecScrollRight
    dd 221 ; ecInsertMode
    dd 9073860 ; native AnsiString payload ecInsertMode
    dd 222 ; ecOverwriteMode
    dd 9073884 ; native AnsiString payload ecOverwriteMode
    dd 223 ; ecToggleMode
    dd 9073908 ; native AnsiString payload ecToggleMode
    dd 610 ; ecBlockIndent
    dd 9073932 ; native AnsiString payload ecBlockIndent
    dd 611 ; ecBlockUnindent
    dd 9073956 ; native AnsiString payload ecBlockUnindent
    dd 612 ; ecTab
    dd 9073980 ; native AnsiString payload ecTab
    dd 613 ; ecShiftTab
    dd 9073996 ; native AnsiString payload ecShiftTab
    dd 250 ; ecMatchBracket
    dd 9074016 ; native AnsiString payload ecMatchBracket
    dd 251 ; ecCommentBlock
    dd 9074040 ; native AnsiString payload ecCommentBlock
    dd 231 ; ecNormalSelect
    dd 9074064 ; native AnsiString payload ecNormalSelect
    dd 232 ; ecColumnSelect
    dd 9074088 ; native AnsiString payload ecColumnSelect
    dd 233 ; ecLineSelect
    dd 9074112 ; native AnsiString payload ecLineSelect
    dd 650 ; ecAutoCompletion
    dd 9074136 ; native AnsiString payload ecAutoCompletion
    dd 1001 ; ecUserFirst
    dd 9074164 ; native AnsiString payload ecUserFirst
    dd 490 ; ecContextHelp
    dd 9074184 ; native AnsiString payload ecContextHelp
    dd 301 ; ecGotoMarker0
    dd 9074208 ; native AnsiString payload ecGotoMarker0
    dd 302 ; ecGotoMarker1
    dd 9074232 ; native AnsiString payload ecGotoMarker1
    dd 303 ; ecGotoMarker2
    dd 9074256 ; native AnsiString payload ecGotoMarker2
    dd 304 ; ecGotoMarker3
    dd 9074280 ; native AnsiString payload ecGotoMarker3
    dd 305 ; ecGotoMarker4
    dd 9074304 ; native AnsiString payload ecGotoMarker4
    dd 306 ; ecGotoMarker5
    dd 9074328 ; native AnsiString payload ecGotoMarker5
    dd 307 ; ecGotoMarker6
    dd 9074352 ; native AnsiString payload ecGotoMarker6
    dd 308 ; ecGotoMarker7
    dd 9074376 ; native AnsiString payload ecGotoMarker7
    dd 309 ; ecGotoMarker8
    dd 9074400 ; native AnsiString payload ecGotoMarker8
    dd 310 ; ecGotoMarker9
    dd 9074424 ; native AnsiString payload ecGotoMarker9
    dd 351 ; ecSetMarker0
    dd 9074448 ; native AnsiString payload ecSetMarker0
    dd 352 ; ecSetMarker1
    dd 9074472 ; native AnsiString payload ecSetMarker1
    dd 353 ; ecSetMarker2
    dd 9074496 ; native AnsiString payload ecSetMarker2
    dd 354 ; ecSetMarker3
    dd 9074520 ; native AnsiString payload ecSetMarker3
    dd 355 ; ecSetMarker4
    dd 9074544 ; native AnsiString payload ecSetMarker4
    dd 356 ; ecSetMarker5
    dd 9074568 ; native AnsiString payload ecSetMarker5
    dd 357 ; ecSetMarker6
    dd 9074592 ; native AnsiString payload ecSetMarker6
    dd 358 ; ecSetMarker7
    dd 9074616 ; native AnsiString payload ecSetMarker7
    dd 359 ; ecSetMarker8
    dd 9074640 ; native AnsiString payload ecSetMarker8
    dd 360 ; ecSetMarker9
    dd 9074664 ; native AnsiString payload ecSetMarker9
    dd 620 ; ecUpperCase
    dd 9074688 ; native AnsiString payload ecUpperCase
    dd 621 ; ecLowerCase
    dd 9074708 ; native AnsiString payload ecLowerCase
    dd 622 ; ecToggleCase
    dd 9074728 ; native AnsiString payload ecToggleCase
    dd 623 ; ecTitleCase
    dd 9074752 ; native AnsiString payload ecTitleCase
    dd 625 ; ecUpperCaseBlock
    dd 9074772 ; native AnsiString payload ecUpperCaseBlock
    dd 626 ; ecLowerCaseBlock
    dd 9074800 ; native AnsiString payload ecLowerCaseBlock
    dd 627 ; ecToggleCaseBlock
    dd 9074828 ; native AnsiString payload ecToggleCaseBlock
    dd 630 ; ecString
    dd 9074856 ; native AnsiString payload ecString
