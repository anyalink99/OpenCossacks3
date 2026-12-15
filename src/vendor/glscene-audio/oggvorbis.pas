unit oggvorbis;

{$IFDEF FPC}
  {$MODE DELPHI}
{$ENDIF}

{ Ogg and Vorbis headers and stream callbacks by Matthijs Laan. The
  headers are from OGG-Header in the DelphiGL OpenAL_OggStream sample,
  https://www.delphigl.de/files/OpenAL_OggStream.zip. This unit combines
  them with the run-time library loading used by Cossacks. }

interface

uses {$IFDEF LINUX}Dynlibs{$ELSE}Windows{$ENDIF}, Classes;


{************************************************************************}
{                                                                        }
{       Object Pascal Runtime Library                                    }
{       Ogg OS types interface unit                                      }
{                                                                        }
{ The original file is: ogg/os_types.h, released June 2001.              }
{ The original Pascal code is: OSTypes.pas, released 28 Jul 2001.        }
{ The initial developer of the Pascal code is Matthijs Laan              }
{ (matthijsln@xs4all.nl).                                                }
{                                                                        }
{ Portions created by Matthijs Laan are                                  }
{ Copyright (C) 2001 Matthijs Laan.                                      }
{                                                                        }
{ Portions created by Xiph.org are                                       }
{ Copyright (C) 1994-2001 by Xiph.org http://www.xiph.org/               }
{                                                                        }
{       Obtained through:                                                }
{                                                                        }
{       Joint Endeavour of Delphi Innovators (Project JEDI)              }
{                                                                        }
{ You may retrieve the latest version of this file at the Project        }
{ JEDI home page, located at http://delphi-jedi.org                      }
{                                                                        }
{ The contents of this file are used with permission, subject to         }
{ the Mozilla Public License Version 1.1 (the "License"); you may        }
{ not use this file except in compliance with the License. You may       }
{ obtain a copy of the License at                                        }
{ http://www.mozilla.org/MPL/MPL-1.1.html                                }
{                                                                        }
{ Software distributed under the License is distributed on an            }
{ "AS IS" basis, WITHOUT WARRANTY OF ANY KIND, either express or         }
{ implied. See the License for the specific language governing           }
{ rights and limitations under the License.                              }
{                                                                        }
{************************************************************************}

{ Not all the following types are defined in os_types.h; some are an aid
  for header conversion }

type
  size_t         = {$IFDEF FPC}PtrUInt{$ELSE}cardinal{$ENDIF};
  int            = integer;
  long           = integer;
  unsigned_long  = cardinal;
  float          = single;
  signed_char    = shortint;

{ ogg/os_types.h }

  ogg_int64_t  = int64;         { -9223372036854775808..9223372036854775807 } // Tssskk... Delphi can't handle subranges here
  ogg_int32_t  = longint;       { 2147483648..2147483647 }
  ogg_uint32_t = longword;      { 0..4294967295 }                             // Here Delphi can but FPC fails...
  ogg_int16_t  = -32768..32767; { also smallint }

  p_int  = ^int;

{ Array types  }

  p_pchar_array = ^t_pchar_array;
  t_pchar_array = packed array[0..maxint div SizeOf(PChar)-1] of PChar;

  p_int_array = ^t_int_array;
  t_int_array = packed array[0..maxint div SizeOf(int)-1] of int;

  p_float_array = ^t_float_array;
  t_float_array = packed array[0..maxint div SizeOf(float)-1] of float;

  p_p_float_p_float_array = ^p_float_p_float_array;
  p_float_p_float_array = ^t_float_p_float_array;
  t_float_p_float_array = packed array[0..maxint div SizeOf(p_float_array)-1] of p_float_array;

  p_signed_char_array = ^t_signed_char_array;
  t_signed_char_array = packed array[0..maxint div SizeOf(signed_char)-1] of signed_char;

{************************************************************************}
{                                                                        }
{       Object Pascal Runtime Library                                    }
{       Ogg interface unit                                               }
{                                                                        }
{ The original file is: ogg/ogg.h, released June 2001.                   }
{ The original Pascal code is: Ogg.pas, released 28 Jul 2001.            }
{ The initial developer of the Pascal code is Matthijs Laan              }
{ (matthijsln@xs4all.nl).                                                }
{                                                                        }
{ Portions created by Matthijs Laan are                                  }
{ Copyright (C) 2001 Matthijs Laan.                                      }
{                                                                        }
{ Portions created by Xiph.org are                                       }
{ Copyright (C) 1994-2001 by Xiph.org http://www.xiph.org/               }
{                                                                        }
{       Obtained through:                                                }
{                                                                        }
{       Joint Endeavour of Delphi Innovators (Project JEDI)              }
{                                                                        }
{ You may retrieve the latest version of this file at the Project        }
{ JEDI home page, located at http://delphi-jedi.org                      }
{                                                                        }
{ The contents of this file are used with permission, subject to         }
{ the Mozilla Public License Version 1.1 (the "License"); you may        }
{ not use this file except in compliance with the License. You may       }
{ obtain a copy of the License at                                        }
{ http://www.mozilla.org/MPL/MPL-1.1.html                                }
{                                                                        }
{ Software distributed under the License is distributed on an            }
{ "AS IS" basis, WITHOUT WARRANTY OF ANY KIND, either express or         }
{ implied. See the License for the specific language governing           }
{ rights and limitations under the License.                              }
{                                                                        }
{************************************************************************}

const
{$IFDEF MSWINDOWS}
  OggLib = 'ogg.dll';
{$ENDIF MSWINDOWS}

{$IFDEF UNIX}
  OggLib = 'libogg.so';
{$ENDIF UNIX}

{$IFDEF FPC}
  {$IFDEF MSWINDOWS}
    {$PACKRECORDS C}
  {$ENDIF MSWINDOWS}
{$ENDIF FPC}

{ ogg/ogg.h }

type
  p_oggpack_buffer = ^oggpack_buffer;
    oggpack_buffer = record
      endbyte: long;
      endbit: int;
      buffer: PChar;
      ptr: PChar;
      storage: long;
    end;

(* ogg_page is used to encapsulate the data in one Ogg bitstream page *****)

  p_ogg_page = ^ogg_page;
    ogg_page = record
      header: Pointer;
      header_len: long;
      body: Pointer;
      body_len: long;
    end;

(* ogg_stream_state contains the current encode/decode state of a logical
   Ogg bitstream **********************************************************)

  p_ogg_stream_state = ^ogg_stream_state;
    ogg_stream_state = record
      body_data: PChar;          (* bytes from packet bodies *)
      body_storage: long;        (* storage elements allocated *)
      body_fill: long;           (* elements stored; fill mark *)
      body_returned: long;       (* elements of fill returned *)

      lacing_vals: p_int_array;                (* The values that will go to the segment table *)
      granule_vals: Pointer; { ogg_int64_t * } (* granulepos values for headers. Not compact
                                                  this way, but it is simple coupled to the
                                                  lacing fifo *)
      lacing_storage: long;
      lacing_fill: long;
      lacing_packet: long;
      lacing_returned: long;

      header: array[0..282] of Char;   (* working space for header encode *)
      header_fill: int;
      e_o_s: int;                      (* set when we have buffered the last packet in the
                                          logical bitstream *)
      b_o_s: int;                      (* set after we've written the initial page
                                          of a logical bitstream *)
      serialno: long;
      pageno: long;
      packetno: ogg_int64_t;           (* sequence number for decode; the framing
                                          knows where there's a hole in the data,
                                          but we need coupling so that the codec
                                          (which is in a seperate abstraction
                                          layer) also knows about the gap *)
      granulepos: ogg_int64_t;
    end;

(* ogg_packet is used to encapsulate the data and metadata belonging
   to a single raw Ogg/Vorbis packet *************************************)

  p_ogg_packet = ^ogg_packet;
    ogg_packet = record
      packet: PChar;
      bytes: long;
      b_o_s: long;
      e_o_s: long;

      granulepos: ogg_int64_t;

      packetno: ogg_int64_t;        (* sequence number for decode; the framing
                                       knows where there's a hole in the data,
                                       but we need coupling so that the codec
                                       (which is in a seperate abstraction
                                       layer) also knows about the gap *)
    end;

  p_ogg_sync_state = ^ogg_sync_state;
    ogg_sync_state = record
      data: PChar;
      storage: int;
      fill: int;
      returned: int;

      unsynced: int;
      headerbytes: int;
      bodybytes: int;
    end;

(* Ogg BITSTREAM PRIMITIVES: bitstream ************************)


















(* Ogg BITSTREAM PRIMITIVES: encoding **************************)




(* Ogg BITSTREAM PRIMITIVES: decoding **************************)












(* Ogg BITSTREAM PRIMITIVES: general ***************************)

{************************************************************************}
{                                                                        }
{       Object Pascal Runtime Library                                    }
{       Vorbis interface unit                                            }
{                                                                        }
{ The original file is: vorbis/codec.h, released June 2001.              }
{ The original Pascal code is: Codec.pas, released 28 Jul 2001.          }
{ The initial developer of the Pascal code is Matthijs Laan              }
{ (matthijsln@xs4all.nl).                                                }
{                                                                        }
{ Portions created by Matthijs Laan are                                  }
{ Copyright (C) 2001 Matthijs Laan.                                      }
{                                                                        }
{ Portions created by Xiph.org are                                       }
{ Copyright (C) 1994-2001 by Xiph.org http://www.xiph.org/               }
{                                                                        }
{       Obtained through:                                                }
{                                                                        }
{       Joint Endeavour of Delphi Innovators (Project JEDI)              }
{                                                                        }
{ You may retrieve the latest version of this file at the Project        }
{ JEDI home page, located at http://delphi-jedi.org                      }
{                                                                        }
{ The contents of this file are used with permission, subject to         }
{ the Mozilla Public License Version 1.1 (the "License"); you may        }
{ not use this file except in compliance with the License. You may       }
{ obtain a copy of the License at                                        }
{ http://www.mozilla.org/MPL/MPL-1.1.html                                }
{                                                                        }
{ Software distributed under the License is distributed on an            }
{ "AS IS" basis, WITHOUT WARRANTY OF ANY KIND, either express or         }
{ implied. See the License for the specific language governing           }
{ rights and limitations under the License.                              }
{                                                                        }
{************************************************************************}

const
{$IFDEF MSWINDOWS}
  VorbisLib = 'vorbis.dll';
{$ENDIF MSWINDOWS}

{$IFDEF UNIX}
  VorbisLib = 'libvorbis.so';
{$ENDIF UNIX}

{$IFDEF FPC}
  {$IFDEF MSWINDOWS}
    {$PACKRECORDS C}
  {$ENDIF MSWINDOWS}
{$ENDIF FPC}

{ vorbis/codec.h }

type
  p_vorbis_info = ^vorbis_info;
    vorbis_info = record
      version: int;
      channels: int;
      rate: long;

      (* The below bitrate declarations are *hints*.
         Combinations of the three values carry the following implications:

         all three set to the same value:
           implies a fixed rate bitstream
         only nominal set:
           implies a VBR stream that averages the nominal bitrate.  No hard
           upper/lower limit
         upper and or lower set:
           implies a VBR bitstream that obeys the bitrate limits. nominal
           may also be set to give a nominal rate.
         none set:
           the coder does not care to speculate.
      *)

      bitrate_upper: long;
      bitrate_nominal: long;
      bitrate_lower: long;
      bitrate_window: long;
      codec_setup: Pointer;
    end;

(* vorbis_dsp_state buffers the current vorbis audio
   analysis/synthesis state.  The DSP state belongs to a specific
   logical bitstream ****************************************************)
  p_vorbis_dsp_state = ^vorbis_dsp_state;
    vorbis_dsp_state = record
      analysisp: int;
      vi: p_vorbis_info;
      pcm: p_float_p_float_array;
      pcmret: p_float_p_float_array;
      pcm_storage: int;
      pcm_current: int;
      pcm_returned: int;
      preextrapolate: int;
      eofflag: int;
      lW: long;
      W: long;
      nW: long;
      centerW: long;
      granulepos: ogg_int64_t;
      sequence: ogg_int64_t;
      glue_bits: ogg_int64_t;
      time_bits: ogg_int64_t;
      floor_bits: ogg_int64_t;
      res_bits: ogg_int64_t;
      backend_state: Pointer;
    end;

  p_alloc_chain = ^alloc_chain;
    alloc_chain = record
      ptr: Pointer;
      next: p_alloc_chain;
    end;

(* vorbis_block is a single block of data to be processed as part of
the analysis/synthesis stream; it belongs to a specific logical
bitstream, but is independant from other vorbis_blocks belonging to
that logical bitstream. *************************************************)

  p_vorbis_block = ^vorbis_block;
    vorbis_block = record
      (* necessary stream state for linking to the framing abstraction *)
      pcm: p_float_p_float_array; (* this is a pointer into local storage *)
      opb: oggpack_buffer;
      lW: long;
      W: long;
      nW: long;
      pcmend: int;
      mode: int;

      eofflag: int;
      granulepos: ogg_int64_t;
      sequence: ogg_int64_t;
      vd: p_vorbis_dsp_state; (* For read-only access of configuration *)

      (* local storage to avoid remallocing; it's up to the mapping to
         structure it *)

      localstore: Pointer;
      localtop: long;
      localalloc: long;
      totaluse: long;
      reap: p_alloc_chain;

      (* bitmetrics for the frame *)
      glue_bits: long;
      time_bits: long;
      floor_bits: long;
      res_bits: long;

      internal: Pointer;
          end;

  p_vorbis_comment = ^vorbis_comment;
    vorbis_comment = record
      user_comments: p_pchar_array;
      comment_lengths: p_int_array;
      comments: int;
      vendor: PChar;
    end;

(* Vorbis PRIMITIVES: general ***************************************)












(* Vorbis PRIMITIVES: analysis/DSP layer ****************************)








(* Vorbis PRIMITIVES: synthesis layer *******************************)








(* Vorbis ERRORS and return codes ***********************************)

const
  OV_FALSE      = -1;
  OV_EOF        = -2;
  OV_HOLE       = -3;

  OV_EREAD      = -128;
  OV_EFAULT     = -129;
  OV_EIMPL      = -130;
  OV_EINVAL     = -131;
  OV_ENOTVORBIS = -132;
  OV_EBADHEADER = -133;
  OV_EVERSION   = -134;
  OV_ENOTAUDIO  = -135;
  OV_EBADPACKET = -136;
  OV_EBADLINK   = -137;
  OV_ENOSEEK    = -138;

{ Added }

{************************************************************************}
{                                                                        }
{       Object Pascal Runtime Library                                    }
{       Vorbis Comment interface unit                                    }
{                                                                        }
{ The original file is: vorbis-tools/vorbiscomment/vcedit.h,             }
{                                                 released October 2001. }
{ The original Pascal code is: VCEdit.pas, released Nov 2001             }
{ The initial developer of the Pascal code is Matthijs Laan              }
{ <matthijsln@xs4all.nl>                                                 }
{                                                                        }
{ Portions created by Matthijs Laan are                                  }
{ Copyright (C) 2001 Matthijs Laan.                                      }
{                                                                        }
{ Portions created by Michael Smith are                                  }
{ Copyright (C) 2000-2001 Michael Smith <msmith@labyrinth.net.au>        }
{                                                                        }
{       Obtained through:                                                }
{                                                                        }
{       Joint Endeavour of Delphi Innovators (Project JEDI)              }
{                                                                        }
{ You may retrieve the latest version of this file at the Project        }
{ JEDI home page, located at http://delphi-jedi.org                      }
{                                                                        }
{ The contents of this file are used with permission, subject to         }
{ the Mozilla Public License Version 1.1 (the "License"); you may        }
{ not use this file except in compliance with the License. You may       }
{ obtain a copy of the License at                                        }
{ http://www.mozilla.org/MPL/MPL-1.1.html                                }
{                                                                        }
{ Software distributed under the License is distributed on an            }
{ "AS IS" basis, WITHOUT WARRANTY OF ANY KIND, either express or         }
{ implied. See the License for the specific language governing           }
{ rights and limitations under the License.                              }
{                                                                        }
{************************************************************************}


const
{$IFDEF MSWINDOWS}
  VCEditLib = 'vcedit.dll';
{$ENDIF MSWINDOWS}
{$IFDEF UNIX}
  VCEditLib = 'vcedit.so';
{$ENDIF UNIX}

{$IFDEF FPC}
  {$IFDEF MSWINDOWS}
    {$PACKRECORDS C}
  {$ENDIF MSWINDOWS}
{$ENDIF FPC}

type

  vcedit_read_func = function(var ptr; size: size_t; nmemb: size_t; const datasource): size_t; cdecl;
  vcedit_write_func = function(var buffer; size: size_t; count: size_t; const stream): size_t; cdecl;

  p_vcedit_state = ^vcedit_state;
    vcedit_state = record
      oy: p_ogg_sync_state;
      os: p_ogg_stream_state;

      vc: p_vorbis_comment;
      vi: vorbis_info;

      read: vcedit_read_func;
      write: vcedit_write_func;

      in_: Pointer;
      serial: long;
      mainbuf: PChar;
      bookbuf: PChar;
      mainlen: int;
      booklen: int;
      lasterror: PChar;
      vendor: PChar;
      prevW: int;
    end;



{ Do not use "vcedit_open" in Object Pascal }
// function vcedit_open(state: p_vcedit_state; var in_: FILE): int; cdecl; external VCEditLib;




{ The following is added and not found in the original .h file }

{ The vcedit callback for Object Pascal TStreams, vcedit_read_func is compatible
  with ops_read_func in VorbisFile.pas }

{************************************************************************}
{                                                                        }
{       Object Pascal Runtime Library                                    }
{       VorbisEnc interface unit                                         }
{                                                                        }
{ The original file is: vorbis/vorbisenc.h, released June 2001.          }
{ The original Pascal code is: VorbisEnc.pas, released 28 Jul 2001.      }
{ The initial developer of the Pascal code is Matthijs Laan              }
{ (matthijsln@xs4all.nl).                                                }
{                                                                        }
{ Portions created by Matthijs Laan are                                  }
{ Copyright (C) 2001 Matthijs Laan.                                      }
{                                                                        }
{ Portions created by Xiph.org are                                       }
{ Copyright (C) 1994-2001 by Xiph.org http://www.xiph.org/               }
{                                                                        }
{       Obtained through:                                                }
{                                                                        }
{       Joint Endeavour of Delphi Innovators (Project JEDI)              }
{                                                                        }
{ You may retrieve the latest version of this file at the Project        }
{ JEDI home page, located at http://delphi-jedi.org                      }
{                                                                        }
{ The contents of this file are used with permission, subject to         }
{ the Mozilla Public License Version 1.1 (the "License"); you may        }
{ not use this file except in compliance with the License. You may       }
{ obtain a copy of the License at                                        }
{ http://www.mozilla.org/MPL/MPL-1.1.html                                }
{                                                                        }
{ Software distributed under the License is distributed on an            }
{ "AS IS" basis, WITHOUT WARRANTY OF ANY KIND, either express or         }
{ implied. See the License for the specific language governing           }
{ rights and limitations under the License.                              }
{                                                                        }
{************************************************************************}

const
{$IFDEF MSWINDOWS}
  VorbisEncLib = 'vorbisenc.dll';
{$ENDIF MSWINDOWS}

{$IFDEF UNIX}
  VorbisEncLib = 'libvorbisenc.so';
{$ENDIF UNIX}

{ vorbis/vorbisenc.h }


// function vorbis_encode_init_vbr(var vi: vorbis_info; channels: long; rate: long; quality: float (* quality level from 0. (lo) to 1. (hi) *) ): int; cdecl; external VorbisEncLib;

{************************************************************************}
{                                                                        }
{       Object Pascal Runtime Library                                    }
{       Vorbisfile interface unit                                        }
{                                                                        }
{ The original file is: vorbis/vorbisfile.h, released July 2001.         }
{ The original Pascal code is: VorbisFile.pas, released 28 Jul 2001.     }
{ The initial developer of the Pascal code is Matthijs Laan              }
{ (matthijsln@xs4all.nl).                                                }
{                                                                        }
{ Portions created by Matthijs Laan are                                  }
{ Copyright (C) 2001 Matthijs Laan.                                      }
{                                                                        }
{ Portions created by Xiph.org are                                       }
{ Copyright (C) 1994-2001 by Xiph.org http://www.xiph.org/               }
{                                                                        }
{       Obtained through:                                                }
{                                                                        }
{       Joint Endeavour of Delphi Innovators (Project JEDI)              }
{                                                                        }
{ You may retrieve the latest version of this file at the Project        }
{ JEDI home page, located at http://delphi-jedi.org                      }
{                                                                        }
{ The contents of this file are used with permission, subject to         }
{ the Mozilla Public License Version 1.1 (the "License"); you may        }
{ not use this file except in compliance with the License. You may       }
{ obtain a copy of the License at                                        }
{ http://www.mozilla.org/MPL/MPL-1.1.html                                }
{                                                                        }
{ Software distributed under the License is distributed on an            }
{ "AS IS" basis, WITHOUT WARRANTY OF ANY KIND, either express or         }
{ implied. See the License for the specific language governing           }
{ rights and limitations under the License.                              }
{                                                                        }
{************************************************************************}

{ Callbacks for Object Pascal streams added }

const
{$IFDEF MSWINDOWS}
  VorbisfileLib = 'vorbisfile.dll';
{$ENDIF MSWINDOWS}

{$IFDEF UNIX}
  VorbisfileLib = 'libvorbisfile.so';
{$ENDIF UNIX}

{$IFDEF FPC}
  {$IFDEF MSWINDOWS}
    {$PACKRECORDS C}
  {$ENDIF MSWINDOWS}
{$ENDIF FPC}

{ vorbis/vorbisfile.h }

type
  (* The function prototypes for the callbacks are basically the same as for
   * the stdio functions fread, fseek, fclose, ftell.
   * The one difference is that the FILE * arguments have been replaced with
   * a void * - this is to be used as a pointer to whatever internal data these
   * functions might need. In the stdio case, it's just a FILE * cast to a void *
   *
   * If you use other functions, check the docs for these functions and return
   * the right values. For seek_func(), you *MUST* return -1 if the stream is
   * unseekable
   *)
  read_func_t  = function(var ptr; size: size_t; nmemb: size_t; const datasource): size_t; cdecl;
  seek_func_t  = function(const datasource; offset: ogg_int64_t; whence: int): int; cdecl;
  close_func_t = function(const datasource): int; cdecl;
  tell_func_t  = function(const datasource): long; cdecl;

  p_ov_callbacks = ^ov_callbacks;
    ov_callbacks = record
      read_func:  read_func_t;
      seek_func:  seek_func_t;
      close_func: close_func_t;
      tell_func:  tell_func_t;
    end;

const
  NOTOPEN   = 0;
  PARTOPEN  = 1;
  OPENED    = 2;
  STREAMSET = 3;
  INITSET   = 4;

type
  POggVorbis_File = ^OggVorbis_File;
   OggVorbis_File = record
      datasource: Pointer; (* Pointer to a FILE *, etc. *)
      seekable: int;
      offset: ogg_int64_t;
      end_v: ogg_int64_t; { "end" is a reserved word in Pascal }
      oy: ogg_sync_state;

      (* If the FILE handle isn't seekable (eg, a pipe), only the current
         stream appears *)
      links: int;
      offsets: Pointer;
      dataoffsets: Pointer;
      serialnos: Pointer;
      pcmlengths: Pointer;
      vi: p_vorbis_info;
      vc: p_vorbis_comment;

      (* Decoding working state local storage *)
      pcm_offset: ogg_int64_t;
      ready_state: int;
      current_serialno: long;
      current_link: int;

      bittrack: double;
      samptrack: double;

      os: ogg_stream_state;  (* take physical pages, weld into a logical
              stream of packets *)
      vd: vorbis_dsp_state;  (* central working state for the packet->PCM decoder *)
      vb: vorbis_block;      (* local working space for packet->PCM decode *)

      callbacks: ov_callbacks;
         end;

{ Do not use "ov_open" in Object Pascal }
// function ov_open(var f: FILE; var vf: OggVorbis_File; initial: PChar; ibytes: long): int; cdecl; external VorbisfileLib;


{ Do not use "ov_test" in Object Pascal }
// function ov_test(var f: FILE; var vf: OggVorbis_File; initial: PChar; ibytes: long): int; cdecl; external VorbisfileLib;






















{ The following is added and not found in the original .h file }

var
  OggLibHandle: THandle = 0;
  VorbisLibHandle: THandle = 0;
  VCEditLibHandle: THandle = 0;
  VorbisEncLibHandle: THandle = 0;
  VorbisFileLibHandle: THandle = 0;
  OggLibRequired: Boolean = {$IFDEF LINUX}False{$ELSE}True{$ENDIF};
  oggpack_writeinit: procedure(var b: oggpack_buffer); cdecl;
  oggpack_reset: procedure(var b: oggpack_buffer); cdecl;
  oggpack_writeclear: procedure(var b: oggpack_buffer); cdecl;
  oggpack_readinit: procedure(var b: oggpack_buffer; buf: PChar; bytes: int); cdecl;
  oggpack_write: procedure(var b: oggpack_buffer; value: unsigned_long; bits: int); cdecl;
  oggpack_look: function(var b: oggpack_buffer; bits: int): long; cdecl;
  oggpack_look_huff: function(var b: oggpack_buffer; bits: int): long; cdecl;
  oggpack_look1: function(var b: oggpack_buffer): long; cdecl;
  oggpack_adv: procedure(var b: oggpack_buffer; bits: int); cdecl;
  oggpack_adv_huff: function(var b: oggpack_buffer; bits: int): int; cdecl;
  oggpack_adv1: procedure(var b: oggpack_buffer); cdecl;
  oggpack_read: function(var b: oggpack_buffer; bits: int): long; cdecl;
  oggpack_read1: function(var b: oggpack_buffer): long; cdecl;
  oggpack_bytes: function(var b: oggpack_buffer): long; cdecl;
  oggpack_bits: function(var b: oggpack_buffer): long; cdecl;
  oggpack_get_buffer: function(var b: oggpack_buffer): PChar; cdecl;
  ogg_stream_packetin: function(var os: ogg_stream_state; var op: ogg_packet): int; cdecl;
  ogg_stream_pageout: function(var os: ogg_stream_state; var og: ogg_page): int; cdecl;
  ogg_stream_flush: function(var os: ogg_stream_state; var og: ogg_page): int; cdecl;
  ogg_sync_init: function(var oy: ogg_sync_state): int; cdecl;
  ogg_sync_clear: function(var oy: ogg_sync_state): int; cdecl;
  ogg_sync_reset: function(var oy: ogg_sync_state): int; cdecl;
  ogg_sync_destroy: function(var oy: ogg_sync_state): int; cdecl;
  ogg_sync_buffer: function(var oy: ogg_sync_state; size: long): PChar; cdecl;
  ogg_sync_wrote: function(var oy: ogg_sync_state; bytes: long): int; cdecl;
  ogg_sync_pageseek: function(var oy: ogg_sync_state; var og: ogg_page): long; cdecl;
  ogg_sync_pageout: function(var oy: ogg_sync_state; var og: ogg_page): int; cdecl;
  ogg_stream_pagein: function(var os: ogg_stream_state; var og: ogg_page): int; cdecl;
  ogg_stream_packetout: function(var os: ogg_stream_state; var op: ogg_packet): int; cdecl;
  ogg_stream_packetpeek: function(var os: ogg_stream_state; var op: ogg_packet): int; cdecl;
  ogg_stream_init: function(var os: ogg_stream_state; serialno: int): int; cdecl;
  ogg_stream_clear: function(var os: ogg_stream_state): int; cdecl;
  ogg_stream_reset: function(var os: ogg_stream_state): int; cdecl;
  ogg_stream_destroy: function(var os: ogg_stream_state): int; cdecl;
  ogg_stream_eos: function(var os: ogg_stream_state): int; cdecl;
  ogg_page_version: function(var og: ogg_page): int; cdecl;
  ogg_page_continued: function(var og: ogg_page): int; cdecl;
  ogg_page_bos: function(var og: ogg_page): int; cdecl;
  ogg_page_eos: function(var og: ogg_page): int; cdecl;
  ogg_page_granulepos: function(var og: ogg_page): ogg_int64_t; cdecl;
  ogg_page_serialno: function(var og: ogg_page): int; cdecl;
  ogg_page_pageno: function(var og: ogg_page): long; cdecl;
  ogg_page_packets: function(var og: ogg_page): int; cdecl;
  ogg_packet_clear: procedure(var op: ogg_packet); cdecl;
  VorbisLibRequired: Boolean = {$IFDEF LINUX}False{$ELSE}True{$ENDIF};
  vorbis_info_init: procedure(var vi: vorbis_info); cdecl;
  vorbis_info_clear: procedure(var vi: vorbis_info); cdecl;
  vorbis_comment_init: procedure(var vc: vorbis_comment); cdecl;
  vorbis_comment_add: procedure(var vc: vorbis_comment; comment: PChar); cdecl;
  vorbis_comment_add_tag: procedure(var vc: vorbis_comment; tag: PChar; contents: PChar); cdecl;
  vorbis_comment_query: function(var vc: vorbis_comment; tag: PChar; count: int): PChar; cdecl;
  vorbis_comment_query_count: function(var vc: vorbis_comment; tag: PChar): int; cdecl;
  vorbis_comment_clear: procedure(var vc: vorbis_comment); cdecl;
  vorbis_block_init: function(var v: vorbis_dsp_state; var vb: vorbis_block): int; cdecl;
  vorbis_block_clear: function(var vb: vorbis_block): int; cdecl;
  vorbis_dsp_clear: procedure(var v: vorbis_dsp_state); cdecl;
  vorbis_analysis_init: function(var v: vorbis_dsp_state; var vi: vorbis_info): int; cdecl;
  vorbis_commentheader_out: function(var vc: vorbis_comment; var op: ogg_packet): int; cdecl;
  vorbis_analysis_headerout: function(var v: vorbis_dsp_state; var vc: vorbis_comment; var op: ogg_packet; var op_comm: ogg_packet; var op_code: ogg_packet): int; cdecl;
  vorbis_analysis_buffer: function(var v: vorbis_dsp_state; vals: int): p_float_p_float_array; cdecl;
  vorbis_analysis_wrote: function(var v: vorbis_dsp_state; vals: int): int; cdecl;
  vorbis_analysis_blockout: function(var v: vorbis_dsp_state; var vb: vorbis_block): int; cdecl;
  vorbis_analysis: function(var vb: vorbis_block; var op: ogg_packet): int; cdecl;
  vorbis_synthesis_headerin: function(var vi: vorbis_info; var vc: vorbis_comment; var op: ogg_packet): int; cdecl;
  vorbis_synthesis_init: function(var v: vorbis_dsp_state; var vi: vorbis_info): int; cdecl;
  vorbis_synthesis: function(var vb: vorbis_block; var op: ogg_packet): int; cdecl;
  vorbis_synthesis_blockin: function(var v: vorbis_dsp_state; var vb: vorbis_block): int; cdecl;
  vorbis_synthesis_pcmout: function(var v: vorbis_dsp_state; pcm: p_p_float_p_float_array): int; cdecl;
  vorbis_synthesis_read: function(var v: vorbis_dsp_state; samples: int): int; cdecl;
  vorbis_packet_blocksize: function(var vi: vorbis_info; var op: ogg_packet): long; cdecl;
  VCEditLibRequired: Boolean = False;
  vcedit_new_state: function: p_vcedit_state; cdecl;
  vcedit_clear: procedure(state: p_vcedit_state); cdecl;
  vcedit_comments: function(state: p_vcedit_state): p_vorbis_comment; cdecl;
  vcedit_open_callbacks: function(state: p_vcedit_state; const in_; read_func: vcedit_read_func; write_func: vcedit_write_func): int; cdecl;
  vcedit_write: function(state: p_vcedit_state; const out_): int; cdecl;
  vcedit_error: function(state: p_vcedit_state): PChar; cdecl;
  VorbisEncLibRequired: Boolean = False;
  vorbis_encode_init: function(var vi: vorbis_info; channels: long; rate: long; max_bitrate: long; nominal_bitrate: long; min_bitrate: long): int; cdecl;
  vorbis_encode_ctl: function(var vi: vorbis_info; number: int; arg: Pointer): int; cdecl;
  VorbisFileLibRequired: Boolean = True;
  ov_clear: function(var vf: OggVorbis_File): int; cdecl;
  ov_open_callbacks: function(const datasource; var vf: OggVorbis_File; initial: PChar; ibytes: long; callbacks: ov_callbacks): int; cdecl;
  ov_test_callbacks: function(const datasource; var vf: OggVorbis_File; initial: PChar; ibytes: long; callbacks: ov_callbacks): int; cdecl;
  ov_test_open: function(var vf: OggVorbis_File): int; cdecl;
  ov_bitrate: function(var vf: OggVorbis_File; i: int): long; cdecl;
  ov_bitrate_instant: function(var vf: OggVorbis_File): long; cdecl;
  ov_streams: function(var vf: OggVorbis_File): long; cdecl;
  ov_seekable: function(var vf: OggVorbis_File): long; cdecl;
  ov_serialnumber: function(var vf: OggVorbis_File; i: int): long; cdecl;
  ov_raw_total: function(var vf: OggVorbis_File; i: int): ogg_int64_t; cdecl;
  ov_pcm_total: function(var vf: OggVorbis_File; i: int): ogg_int64_t; cdecl;
  ov_time_total: function(var vf: OggVorbis_File; i: int): double; cdecl;
  ov_raw_seek: function(var vf: OggVorbis_File; pos: {$IFDEF CPUX86_64}ogg_int64_t{$ELSE}long{$ENDIF}): int; cdecl;
  ov_pcm_seek: function(var vf: OggVorbis_File; pos: ogg_int64_t): int; cdecl;
  ov_pcm_seek_page: function(var vf: OggVorbis_File; pos: ogg_int64_t): int; cdecl;
  ov_time_seek: function(var vf: OggVorbis_File; pos: double): int; cdecl;
  ov_time_seek_page: function(var vf: OggVorbis_File; pos: double): int; cdecl;
  ov_raw_tell: function(var vf: OggVorbis_File): ogg_int64_t; cdecl;
  ov_pcm_tell: function(var vf: OggVorbis_File): ogg_int64_t; cdecl;
  ov_time_tell: function(var vf: OggVorbis_File): double; cdecl;
  ov_info: function(var vf: OggVorbis_File; link: int): p_vorbis_info; cdecl;
  ov_comment: function(var vf: OggVorbis_File; link: int): p_vorbis_comment; cdecl;
  ov_read: function(var vf: OggVorbis_File; const buffer; length: int; bigendianp: int; word: int; sgned: int; bitstream: p_int): int; cdecl;
  ops_callbacks: ov_callbacks;

  function GetVorbisErrorName(ErrorCode: Integer): string;
  function InitOgg(LibName: string): Boolean;
  procedure FreeOgg;
  function IsOggLoaded: Boolean;
  function InitVorbis(LibName: string): Boolean;
  procedure FreeVorbis;
  function IsVorbisLoaded: Boolean;
  function InitVCEdit(LibName: string): Boolean;
  procedure FreeVCEdit;
  function IsVCEditLoaded: Boolean;
  function InitVorbisEnc(LibName: string): Boolean;
  procedure FreeVorbisEnc;
  function IsVorbisEncLoaded: Boolean;
  function InitVorbisFile(LibName: string): Boolean;
  procedure FreeVorbisFile;
  function IsVorbisFileLoaded: Boolean;

function InitOggVorbis: Boolean;
procedure FreeOggVorbis;
function IsOggVorbisLoaded: Boolean;

implementation

function InitOgg(LibName: string): Boolean;
begin
  Result := False;
  if OggLibHandle <> 0 then
    FreeLibrary(OggLibHandle);
  OggLibHandle := LoadLibrary(PChar(LibName));
  if OggLibHandle <> 0 then
  begin
    oggpack_writeinit := GetProcAddress(OggLibHandle, 'oggpack_writeinit');
    oggpack_reset := GetProcAddress(OggLibHandle, 'oggpack_reset');
    oggpack_writeclear := GetProcAddress(OggLibHandle, 'oggpack_writeclear');
    oggpack_readinit := GetProcAddress(OggLibHandle, 'oggpack_readinit');
    oggpack_write := GetProcAddress(OggLibHandle, 'oggpack_write');
    oggpack_look := GetProcAddress(OggLibHandle, 'oggpack_look');
    oggpack_look_huff := GetProcAddress(OggLibHandle, 'oggpack_look_huff');
    oggpack_look1 := GetProcAddress(OggLibHandle, 'oggpack_look1');
    oggpack_adv := GetProcAddress(OggLibHandle, 'oggpack_adv');
    oggpack_adv_huff := GetProcAddress(OggLibHandle, 'oggpack_adv_huff');
    oggpack_adv1 := GetProcAddress(OggLibHandle, 'oggpack_adv1');
    oggpack_read := GetProcAddress(OggLibHandle, 'oggpack_read');
    oggpack_read1 := GetProcAddress(OggLibHandle, 'oggpack_read1');
    oggpack_bytes := GetProcAddress(OggLibHandle, 'oggpack_bytes');
    oggpack_bits := GetProcAddress(OggLibHandle, 'oggpack_bits');
    oggpack_get_buffer := GetProcAddress(OggLibHandle, 'oggpack_get_buffer');
    ogg_stream_packetin := GetProcAddress(OggLibHandle, 'ogg_stream_packetin');
    ogg_stream_pageout := GetProcAddress(OggLibHandle, 'ogg_stream_pageout');
    ogg_stream_flush := GetProcAddress(OggLibHandle, 'ogg_stream_flush');
    ogg_sync_init := GetProcAddress(OggLibHandle, 'ogg_sync_init');
    ogg_sync_clear := GetProcAddress(OggLibHandle, 'ogg_sync_clear');
    ogg_sync_reset := GetProcAddress(OggLibHandle, 'ogg_sync_reset');
    ogg_sync_destroy := GetProcAddress(OggLibHandle, 'ogg_sync_destroy');
    ogg_sync_buffer := GetProcAddress(OggLibHandle, 'ogg_sync_buffer');
    ogg_sync_wrote := GetProcAddress(OggLibHandle, 'ogg_sync_wrote');
    ogg_sync_pageseek := GetProcAddress(OggLibHandle, 'ogg_sync_pageseek');
    ogg_sync_pageout := GetProcAddress(OggLibHandle, 'ogg_sync_pageout');
    ogg_stream_pagein := GetProcAddress(OggLibHandle, 'ogg_stream_pagein');
    ogg_stream_packetout := GetProcAddress(OggLibHandle, 'ogg_stream_packetout');
    ogg_stream_packetpeek := GetProcAddress(OggLibHandle, 'ogg_stream_packetpeek');
    ogg_stream_init := GetProcAddress(OggLibHandle, 'ogg_stream_init');
    ogg_stream_clear := GetProcAddress(OggLibHandle, 'ogg_stream_clear');
    ogg_stream_reset := GetProcAddress(OggLibHandle, 'ogg_stream_reset');
    ogg_stream_destroy := GetProcAddress(OggLibHandle, 'ogg_stream_destroy');
    ogg_stream_eos := GetProcAddress(OggLibHandle, 'ogg_stream_eos');
    ogg_page_version := GetProcAddress(OggLibHandle, 'ogg_page_version');
    ogg_page_continued := GetProcAddress(OggLibHandle, 'ogg_page_continued');
    ogg_page_bos := GetProcAddress(OggLibHandle, 'ogg_page_bos');
    ogg_page_eos := GetProcAddress(OggLibHandle, 'ogg_page_eos');
    ogg_page_granulepos := GetProcAddress(OggLibHandle, 'ogg_page_granulepos');
    ogg_page_serialno := GetProcAddress(OggLibHandle, 'ogg_page_serialno');
    ogg_page_pageno := GetProcAddress(OggLibHandle, 'ogg_page_pageno');
    ogg_page_packets := GetProcAddress(OggLibHandle, 'ogg_page_packets');
    ogg_packet_clear := GetProcAddress(OggLibHandle, 'ogg_packet_clear');
    Result := True;
  end;
end;

procedure FreeOgg;
begin
  if OggLibHandle <> 0 then
  begin
    FreeLibrary(OggLibHandle);
    OggLibHandle := 0;
  end;
end;

function IsOggLoaded: Boolean;
begin
  Result := OggLibHandle <> 0;
end;

function GetVorbisErrorName(ErrorCode: Integer): string;
begin
  case ErrorCode of
    OV_FALSE: Result := 'OV_FALSE';
    OV_EOF: Result := 'OV_EOF';
    OV_HOLE: Result := 'OV_HOLE';
    OV_EREAD: Result := 'OV_EREAD';
    OV_EFAULT: Result := 'OV_EFAULT';
    OV_EIMPL: Result := 'OV_EIMPL';
    OV_EINVAL: Result := 'OV_EINVAL';
    OV_ENOTVORBIS: Result := 'OV_ENOTVORBIS';
    OV_EBADHEADER: Result := 'OV_EBADHEADER';
    OV_EVERSION: Result := 'OV_EVERSION';
    OV_ENOTAUDIO: Result := 'OV_ENOTAUDIO';
    OV_EBADPACKET: Result := 'OV_EBADPACKET';
    OV_EBADLINK: Result := 'OV_EBADLINK';
    OV_ENOSEEK: Result := 'OV_ENOSEEK';
  else
    Result := 'Unknown';
  end;
end;

function InitVorbis(LibName: string): Boolean;
begin
  Result := False;
  if VorbisLibHandle <> 0 then
    FreeLibrary(VorbisLibHandle);
  VorbisLibHandle := LoadLibrary(PChar(LibName));
  if VorbisLibHandle <> 0 then
  begin
    vorbis_info_init := GetProcAddress(VorbisLibHandle, 'vorbis_info_init');
    vorbis_info_clear := GetProcAddress(VorbisLibHandle, 'vorbis_info_clear');
    vorbis_comment_init := GetProcAddress(VorbisLibHandle, 'vorbis_comment_init');
    vorbis_comment_add := GetProcAddress(VorbisLibHandle, 'vorbis_comment_add');
    vorbis_comment_add_tag := GetProcAddress(VorbisLibHandle, 'vorbis_comment_add_tag');
    vorbis_comment_query := GetProcAddress(VorbisLibHandle, 'vorbis_comment_query');
    vorbis_comment_query_count := GetProcAddress(VorbisLibHandle, 'vorbis_comment_query_count');
    vorbis_comment_clear := GetProcAddress(VorbisLibHandle, 'vorbis_comment_clear');
    vorbis_block_init := GetProcAddress(VorbisLibHandle, 'vorbis_block_init');
    vorbis_block_clear := GetProcAddress(VorbisLibHandle, 'vorbis_block_clear');
    vorbis_dsp_clear := GetProcAddress(VorbisLibHandle, 'vorbis_dsp_clear');
    vorbis_analysis_init := GetProcAddress(VorbisLibHandle, 'vorbis_analysis_init');
    vorbis_commentheader_out := GetProcAddress(VorbisLibHandle, 'vorbis_commentheader_out');
    vorbis_analysis_headerout := GetProcAddress(VorbisLibHandle, 'vorbis_analysis_headerout');
    vorbis_analysis_buffer := GetProcAddress(VorbisLibHandle, 'vorbis_analysis_buffer');
    vorbis_analysis_wrote := GetProcAddress(VorbisLibHandle, 'vorbis_analysis_wrote');
    vorbis_analysis_blockout := GetProcAddress(VorbisLibHandle, 'vorbis_analysis_blockout');
    vorbis_analysis := GetProcAddress(VorbisLibHandle, 'vorbis_analysis');
    vorbis_synthesis_headerin := GetProcAddress(VorbisLibHandle, 'vorbis_synthesis_headerin');
    vorbis_synthesis_init := GetProcAddress(VorbisLibHandle, 'vorbis_synthesis_init');
    vorbis_synthesis := GetProcAddress(VorbisLibHandle, 'vorbis_synthesis');
    vorbis_synthesis_blockin := GetProcAddress(VorbisLibHandle, 'vorbis_synthesis_blockin');
    vorbis_synthesis_pcmout := GetProcAddress(VorbisLibHandle, 'vorbis_synthesis_pcmout');
    vorbis_synthesis_read := GetProcAddress(VorbisLibHandle, 'vorbis_synthesis_read');
    vorbis_packet_blocksize := GetProcAddress(VorbisLibHandle, 'vorbis_packet_blocksize');
    Result := True;
  end;
end;

procedure FreeVorbis;
begin
  if VorbisLibHandle <> 0 then
  begin
    FreeLibrary(VorbisLibHandle);
    VorbisLibHandle := 0;
  end;
end;

function IsVorbisLoaded: Boolean;
begin
  Result := VorbisLibHandle <> 0;
end;

function InitVCEdit(LibName: string): Boolean;
begin
  Result := False;
  if VCEditLibHandle <> 0 then
    FreeLibrary(VCEditLibHandle);
  VCEditLibHandle := LoadLibrary(PChar(LibName));
  if VCEditLibHandle <> 0 then
  begin
    vcedit_new_state := GetProcAddress(VCEditLibHandle, 'vcedit_new_state');
    vcedit_clear := GetProcAddress(VCEditLibHandle, 'vcedit_clear');
    vcedit_comments := GetProcAddress(VCEditLibHandle, 'vcedit_comments');
    vcedit_open_callbacks := GetProcAddress(VCEditLibHandle, 'vcedit_open_callbacks');
    vcedit_write := GetProcAddress(VCEditLibHandle, 'vcedit_write');
    vcedit_error := GetProcAddress(VCEditLibHandle, 'vcedit_error');
    Result := True;
  end;
end;

procedure FreeVCEdit;
begin
  if VCEditLibHandle <> 0 then
  begin
    FreeLibrary(VCEditLibHandle);
    VCEditLibHandle := 0;
  end;
end;

function IsVCEditLoaded: Boolean;
begin
  Result := VCEditLibHandle <> 0;
end;

function InitVorbisEnc(LibName: string): Boolean;
begin
  Result := False;
  if VorbisEncLibHandle <> 0 then
    FreeLibrary(VorbisEncLibHandle);
  VorbisEncLibHandle := LoadLibrary(PChar(LibName));
  if VorbisEncLibHandle <> 0 then
  begin
    vorbis_encode_init := GetProcAddress(VorbisEncLibHandle, 'vorbis_encode_init');
    vorbis_encode_ctl := GetProcAddress(VorbisEncLibHandle, 'vorbis_encode_ctl');
    Result := True;
  end;
end;

procedure FreeVorbisEnc;
begin
  if VorbisEncLibHandle <> 0 then
  begin
    FreeLibrary(VorbisEncLibHandle);
    VorbisEncLibHandle := 0;
  end;
end;

function IsVorbisEncLoaded: Boolean;
begin
  Result := VorbisEncLibHandle <> 0;
end;

function InitVorbisFile(LibName: string): Boolean;
begin
  Result := False;
  if VorbisFileLibHandle <> 0 then
    FreeLibrary(VorbisFileLibHandle);
  VorbisFileLibHandle := LoadLibrary(PChar(LibName));
  {$IFDEF LINUX}
  if VorbisFileLibHandle = 0 then VorbisFileLibHandle := LoadLibrary(PChar(LibName) + '.3');
  {$ENDIF}
  if VorbisFileLibHandle <> 0 then
  begin
    ov_clear := GetProcAddress(VorbisFileLibHandle, 'ov_clear');
    ov_open_callbacks := GetProcAddress(VorbisFileLibHandle, 'ov_open_callbacks');
    ov_test_callbacks := GetProcAddress(VorbisFileLibHandle, 'ov_test_callbacks');
    ov_test_open := GetProcAddress(VorbisFileLibHandle, 'ov_test_open');
    ov_bitrate := GetProcAddress(VorbisFileLibHandle, 'ov_bitrate');
    ov_bitrate_instant := GetProcAddress(VorbisFileLibHandle, 'ov_bitrate_instant');
    ov_streams := GetProcAddress(VorbisFileLibHandle, 'ov_streams');
    ov_seekable := GetProcAddress(VorbisFileLibHandle, 'ov_seekable');
    ov_serialnumber := GetProcAddress(VorbisFileLibHandle, 'ov_serialnumber');
    ov_raw_total := GetProcAddress(VorbisFileLibHandle, 'ov_raw_total');
    ov_pcm_total := GetProcAddress(VorbisFileLibHandle, 'ov_pcm_total');
    ov_time_total := GetProcAddress(VorbisFileLibHandle, 'ov_time_total');
    ov_raw_seek := GetProcAddress(VorbisFileLibHandle, 'ov_raw_seek');
    ov_pcm_seek := GetProcAddress(VorbisFileLibHandle, 'ov_pcm_seek');
    ov_pcm_seek_page := GetProcAddress(VorbisFileLibHandle, 'ov_pcm_seek_page');
    ov_time_seek := GetProcAddress(VorbisFileLibHandle, 'ov_time_seek');
    ov_time_seek_page := GetProcAddress(VorbisFileLibHandle, 'ov_time_seek_page');
    ov_raw_tell := GetProcAddress(VorbisFileLibHandle, 'ov_raw_tell');
    ov_pcm_tell := GetProcAddress(VorbisFileLibHandle, 'ov_pcm_tell');
    ov_time_tell := GetProcAddress(VorbisFileLibHandle, 'ov_time_tell');
    ov_info := GetProcAddress(VorbisFileLibHandle, 'ov_info');
    ov_comment := GetProcAddress(VorbisFileLibHandle, 'ov_comment');
    ov_read := GetProcAddress(VorbisFileLibHandle, 'ov_read');
    Result := True;
  end;
end;

procedure FreeVorbisFile;
begin
  if VorbisFileLibHandle <> 0 then
  begin
    FreeLibrary(VorbisFileLibHandle);
    VorbisFileLibHandle := 0;
  end;
end;

function IsVorbisFileLoaded: Boolean;
begin
  Result := VorbisFileLibHandle <> 0;
end;

function InitOggVorbis: Boolean;
begin
  Result := (not OggLibRequired or InitOgg(OggLib)) and
    (not VorbisLibRequired or InitVorbis(VorbisLib)) and
    (not VCEditLibRequired or InitVCEdit(VCEditLib)) and
    (not VorbisEncLibRequired or InitVorbisEnc(VorbisEncLib)) and
    (not VorbisFileLibRequired or InitVorbisFile(VorbisFileLib));
end;

procedure FreeOggVorbis;
begin
  FreeOgg;
  FreeVorbis;
  FreeVCEdit;
  FreeVorbisEnc;
  FreeVorbisFile;
end;

function IsOggVorbisLoaded: Boolean;
begin
  Result := (not OggLibRequired or IsOggLoaded) and
    (not VorbisLibRequired or IsVorbisLoaded) and
    (not VCEditLibRequired or IsVCEditLoaded) and
    (not VorbisEncLibRequired or IsVorbisEncLoaded) and
    (not VorbisFileLibRequired or IsVorbisFileLoaded);
end;

const
  { Constants taken from the MSVC++6 ANSI C library. These values may be
    different for other C libraries! }
  SEEK_SET = 0;
  SEEK_CUR = 1;
  SEEK_END = 2;

  EOF = -1;

function ops_write_func(var ptr; size, nmemb: size_t; const datasource): size_t; cdecl;
begin
  if size = 0 then
  begin
    Result := High(size_t);
    Exit;
  end;
  try
    Result := Int64(TStream(datasource).Write(ptr, size * nmemb)) div Int64(size);
  except
    Result := 0;
  end;
end;

function ops_read_func(var ptr; size, nmemb: size_t; const datasource): size_t; cdecl;
{ Returns amount of items completely read successfully, returns indeterminate
  value on error. The value of a partially read item cannot be determined. Does
  not lead to valid feof or ferror responses, because they are not possible to
  supply to VorbisFile }
begin
  if (size = 0) or (nmemb = 0) then
  begin
    result := 0;
    exit;
  end;

  try
    result := Int64(TStream(datasource).Read(ptr, size * nmemb)) div Int64(size);
  except
    result := 0; { Assume nothing was read. No way to be sure of TStreams }
  end;
end;

function ops_seek_func (const datasource; offset: ogg_int64_t; whence: int): int; cdecl;
{ Returns zero on success, returns a non-zero value on error, result is undefined
  when device is unseekable. }
begin
  try
    case whence of
      {$IFDEF CPUX86_64}
      SEEK_CUR: TStream(datasource).Seek(offset, soCurrent);
      SEEK_END: TStream(datasource).Seek(offset, soEnd);
      SEEK_SET: TStream(datasource).Seek(offset, soBeginning);
      {$ELSE}
      SEEK_CUR: TStream(datasource).Seek(offset, soFromCurrent);
      SEEK_END: TStream(datasource).Seek(offset, soFromEnd);
      SEEK_SET: TStream(datasource).Seek(offset, soFromBeginning);
      {$ENDIF}
    end;
    result := 0;
  except
    result := -1;
  end;
end;

function ops_close_func(const datasource): int; cdecl;
{ The caller retains ownership of its stream. }
begin
  try
    result := 0;
  except
    result := EOF;
  end;
end;

function ops_tell_func(const datasource): long; cdecl;
{ Returns the current position of the file pointer on success, returns -1 on
  error, result is undefined when device is unseekable, does not set 'errno',
  does not perform linebreak conversion. }
begin
  try
    result := TStream(datasource).Position;
  except
    result := -1;
  end;
end;


{$IFNDEF LINUX}
var
  Saved8087CW: Word;
{$ENDIF}

initialization
  {$IFNDEF LINUX}
  Saved8087CW := Default8087CW;
  Set8087CW($133F);
  {$ENDIF}
  ops_callbacks.read_func := ops_read_func;
  ops_callbacks.seek_func := ops_seek_func;
  ops_callbacks.close_func := ops_close_func;
  ops_callbacks.tell_func := ops_tell_func;

finalization
  FreeOggVorbis;
  {$IFNDEF LINUX}
  Set8087CW(Saved8087CW);
  {$ENDIF}
end.
