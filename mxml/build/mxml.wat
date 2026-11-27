(module
 (type $0 (func (result i32)))
 (type $1 (func (param i32) (result i32)))
 (type $2 (func (param i32 i32) (result i32)))
 (type $3 (func (param i32 i32 i32)))
 (type $4 (func))
 (type $5 (func (param i32 i32 i32 i32)))
 (type $6 (func (param i32 i32 i32 i32 i32) (result i32)))
 (type $7 (func (param i32 i32 i32) (result i32)))
 (type $8 (func (param i32 i32 i32 i32) (result i32)))
 (import "env" "abort" (func $~lib/builtins/abort (param i32 i32 i32 i32)))
 (global $build/stage/parser/pos (mut i32) (i32.const 0))
 (global $build/stage/codegen/cgPos (mut i32) (i32.const 0))
 (global $build/stage/parser/inputLen (mut i32) (i32.const 0))
 (global $build/stage/expressions/exprOutLen (mut i32) (i32.const 0))
 (global $build/stage/expressions/tokPos (mut i32) (i32.const 0))
 (global $build/stage/parser/errCode (mut i32) (i32.const 0))
 (global $build/stage/parser/doc (mut i32) (i32.const 0))
 (global $build/stage/expressions/exprErr (mut i32) (i32.const 0))
 (global $build/stage/parser/errOff (mut i32) (i32.const 0))
 (global $build/stage/parser/poolPos (mut i32) (i32.const 0))
 (global $build/stage/ir/irInstrCount (mut i32) (i32.const 0))
 (global $build/stage/expressions/tokVal (mut i32) (i32.const 0))
 (global $build/stage/expressions/tokCount (mut i32) (i32.const 0))
 (global $build/stage/parser/tagLen (mut i32) (i32.const 0))
 (global $build/stage/parser/tagOff (mut i32) (i32.const 0))
 (global $build/stage/ir/irPoolLen (mut i32) (i32.const 0))
 (global $build/stage/parser/valLen (mut i32) (i32.const 0))
 (global $build/stage/parser/valOff (mut i32) (i32.const 0))
 (global $build/stage/expressions/tokKind (mut i32) (i32.const 0))
 (global $build/stage/parser/attrCount (mut i32) (i32.const 0))
 (global $build/stage/diagnostics/diagCode (mut i32) (i32.const 0))
 (global $build/stage/diagnostics/diagStage (mut i32) (i32.const 0))
 (global $build/stage/diagnostics/diagOffset (mut i32) (i32.const 0))
 (global $~lib/rt/stub/offset (mut i32) (i32.const 0))
 (global $build/stage/ir/irPoolStart (mut i32) (i32.const 0))
 (global $build/stage/parser/attrValLen (mut i32) (i32.const 0))
 (global $build/stage/codegen/cgErr (mut i32) (i32.const 0))
 (global $build/stage/validator/visiting (mut i32) (i32.const 0))
 (global $build/stage/parser/attrValOff (mut i32) (i32.const 0))
 (global $build/stage/parser/nameLen (mut i32) (i32.const 0))
 (global $build/stage/parser/nameOff (mut i32) (i32.const 0))
 (global $build/stage/ir/irLen (mut i32) (i32.const 0))
 (global $build/stage/expressions/tokLen (mut i32) (i32.const 0))
 (global $build/stage/expressions/tokOff (mut i32) (i32.const 0))
 (global $build/stage/validator/visited (mut i32) (i32.const 0))
 (global $build/stage/parser/attrNameLen (mut i32) (i32.const 0))
 (global $build/stage/parser/attrNameOff (mut i32) (i32.const 0))
 (global $build/stage/parser/depLenTmp (mut i32) (i32.const 0))
 (global $build/stage/parser/depOffTmp (mut i32) (i32.const 0))
 (global $build/stage/parser/taskPool (mut i32) (i32.const 0))
 (global $build/stage/parser/cmdPool (mut i32) (i32.const 0))
 (global $build/stage/codegen/cgDigits (mut i32) (i32.const 0))
 (global $build/stage/parser/shaHv (mut i32) (i32.const 0))
 (global $build/stage/parser/shaW (mut i32) (i32.const 0))
 (memory $0 4)
 (data $0 (i32.const 1036) "<")
 (data $0.1 (i32.const 1048) "\02\00\00\00(\00\00\00A\00l\00l\00o\00c\00a\00t\00i\00o\00n\00 \00t\00o\00o\00 \00l\00a\00r\00g\00e")
 (data $1 (i32.const 1100) "<")
 (data $1.1 (i32.const 1112) "\02\00\00\00\1e\00\00\00~\00l\00i\00b\00/\00r\00t\00/\00s\00t\00u\00b\00.\00t\00s")
 (data $2 (i32.const 1164) ",")
 (data $2.1 (i32.const 1176) "\02\00\00\00\1c\00\00\00I\00n\00v\00a\00l\00i\00d\00 \00l\00e\00n\00g\00t\00h")
 (data $3 (i32.const 1212) ",")
 (data $3.1 (i32.const 1224) "\02\00\00\00\1a\00\00\00~\00l\00i\00b\00/\00a\00r\00r\00a\00y\00.\00t\00s")
 (data $4 (i32.const 1260) "<")
 (data $4.1 (i32.const 1272) "\02\00\00\00$\00\00\00I\00n\00d\00e\00x\00 \00o\00u\00t\00 \00o\00f\00 \00r\00a\00n\00g\00e")
 (data $5 (i32.const 1324) "\1c\01")
 (data $5.1 (i32.const 1336) "\01\00\00\00\00\01\00\00\98/\8aB\91D7q\cf\fb\c0\b5\a5\db\b5\e9[\c2V9\f1\11\f1Y\a4\82?\92\d5^\1c\ab\98\aa\07\d8\01[\83\12\be\851$\c3}\0cUt]\ber\fe\b1\de\80\a7\06\dc\9bt\f1\9b\c1\c1i\9b\e4\86G\be\ef\c6\9d\c1\0f\cc\a1\0c$o,\e9-\aa\84tJ\dc\a9\b0\\\da\88\f9vRQ>\98m\c61\a8\c8\'\03\b0\c7\7fY\bf\f3\0b\e0\c6G\91\a7\d5Qc\ca\06g))\14\85\n\b7\'8!\1b.\fcm,M\13\r8STs\ne\bb\njv.\c9\c2\81\85,r\92\a1\e8\bf\a2Kf\1a\a8p\8bK\c2\a3Ql\c7\19\e8\92\d1$\06\99\d6\855\0e\f4p\a0j\10\16\c1\a4\19\08l7\1eLwH\'\b5\bc\b04\b3\0c\1c9J\aa\d8NO\ca\9c[\f3o.h\ee\82\8ftoc\a5x\14x\c8\84\08\02\c7\8c\fa\ff\be\90\eblP\a4\f7\a3\f9\be\f2xq\c6")
 (data $6 (i32.const 1612) ",")
 (data $6.1 (i32.const 1624) "\0c\00\00\00\10\00\00\00@\05\00\00@\05\00\00\00\01\00\00@")
 (data $7 (i32.const 1660) "\1c")
 (data $7.1 (i32.const 1672) "\02\00\00\00\08\00\00\00m\00x\00m\00l")
 (data $8 (i32.const 1692) ",")
 (data $8.1 (i32.const 1704) "\02\00\00\00\0e\00\00\00v\00e\00r\00s\00i\00o\00n")
 (data $9 (i32.const 1740) ",")
 (data $9.1 (i32.const 1752) "\02\00\00\00\0e\00\00\00r\00u\00n\00t\00i\00m\00e")
 (data $10 (i32.const 1788) "\1c")
 (data $10.1 (i32.const 1800) "\02\00\00\00\04\00\00\00i\00d")
 (data $11 (i32.const 1820) "\1c")
 (data $11.1 (i32.const 1832) "\02\00\00\00\0c\00\00\00l\00i\00m\00i\00t\00s")
 (data $12 (i32.const 1852) "\1c")
 (data $12.1 (i32.const 1864) "\02")
 (data $13 (i32.const 1884) ",")
 (data $13.1 (i32.const 1896) "\02\00\00\00\16\00\00\00m\00a\00x\00_\00w\00o\00r\00k\00e\00r\00s")
 (data $14 (i32.const 1932) ",")
 (data $14.1 (i32.const 1944) "\02\00\00\00\1a\00\00\00m\00a\00x\00_\00r\00e\00v\00i\00s\00i\00o\00n\00s")
 (data $15 (i32.const 1980) "<")
 (data $15.1 (i32.const 1992) "\02\00\00\00\1e\00\00\00t\00i\00m\00e\00o\00u\00t\00_\00s\00e\00c\00o\00n\00d\00s")
 (data $16 (i32.const 2044) ",")
 (data $16.1 (i32.const 2056) "\02\00\00\00\12\00\00\00m\00a\00x\00_\00t\00a\00s\00k\00s")
 (data $17 (i32.const 2092) ",")
 (data $17.1 (i32.const 2104) "\02\00\00\00\1c\00\00\00m\00a\00x\00_\00t\00o\00o\00l\00_\00c\00a\00l\00l\00s")
 (data $18 (i32.const 2140) ",")
 (data $18.1 (i32.const 2152) "\02\00\00\00\18\00\00\00c\00o\00n\00s\00t\00i\00t\00u\00t\00i\00o\00n")
 (data $19 (i32.const 2188) "\1c")
 (data $19.1 (i32.const 2200) "\02\00\00\00\n\00\00\00a\00x\00i\00o\00m")
 (data $20 (i32.const 2220) "\1c")
 (data $20.1 (i32.const 2232) "\02\00\00\00\06\00\00\00r\00e\00f")
 (data $21 (i32.const 2252) ",")
 (data $21.1 (i32.const 2264) "\02\00\00\00\10\00\00\00c\00o\00m\00m\00a\00n\00d\00s")
 (data $22 (i32.const 2300) ",")
 (data $22.1 (i32.const 2312) "\02\00\00\00\0e\00\00\00c\00o\00m\00m\00a\00n\00d")
 (data $23 (i32.const 2348) "|")
 (data $23.1 (i32.const 2360) "\02\00\00\00^\00\00\00E\00l\00e\00m\00e\00n\00t\00 \00t\00y\00p\00e\00 \00m\00u\00s\00t\00 \00b\00e\00 \00n\00u\00l\00l\00a\00b\00l\00e\00 \00i\00f\00 \00a\00r\00r\00a\00y\00 \00i\00s\00 \00h\00o\00l\00e\00y")
 (data $24 (i32.const 2476) "\1c")
 (data $24.1 (i32.const 2488) "\02\00\00\00\08\00\00\00t\00y\00p\00e")
 (data $25 (i32.const 2508) ",")
 (data $25.1 (i32.const 2520) "\02\00\00\00\12\00\00\00i\00s\00o\00l\00a\00t\00i\00o\00n")
 (data $26 (i32.const 2556) "\1c")
 (data $26.1 (i32.const 2568) "\02\00\00\00\08\00\00\00n\00o\00n\00e")
 (data $27 (i32.const 2588) ",")
 (data $27.1 (i32.const 2600) "\02\00\00\00\0e\00\00\00p\00r\00o\00c\00e\00s\00s")
 (data $28 (i32.const 2636) "\1c")
 (data $28.1 (i32.const 2648) "\02\00\00\00\n\00\00\00t\00a\00s\00k\00s")
 (data $29 (i32.const 2668) "\1c")
 (data $29.1 (i32.const 2680) "\02\00\00\00\08\00\00\00t\00a\00s\00k")
 (data $30 (i32.const 2700) ",")
 (data $30.1 (i32.const 2712) "\02\00\00\00\14\00\00\00d\00e\00p\00e\00n\00d\00s\00_\00o\00n")
 (data $31 (i32.const 2748) ",")
 (data $31.1 (i32.const 2760) "\02\00\00\00\1c\00\00\00r\00e\00v\00i\00s\00i\00o\00n\00_\00l\00i\00m\00i\00t")
 (data $32 (i32.const 2796) "\1c")
 (data $32.1 (i32.const 2808) "\02\00\00\00\n\00\00\00i\00n\00p\00u\00t")
 (data $33 (i32.const 2828) "<")
 (data $33.1 (i32.const 2840) "\02\00\00\00 \00\00\000\001\002\003\004\005\006\007\008\009\00a\00b\00c\00d\00e\00f")
 (data $34 (i32.const 2892) "\\")
 (data $34.1 (i32.const 2904) "\02\00\00\00F\00\00\00/\00/\00 \00C\00o\00p\00y\00r\00i\00g\00h\00t\00 \00(\00C\00)\00 \002\000\002\006\00 \00A\00H\00M\00A\00D\00A\00L\00I\00P\00A\00R\00R\00\n")
 (data $35 (i32.const 2988) "\ac")
 (data $35.1 (i32.const 3000) "\02\00\00\00\90\00\00\00/\00/\00 \00S\00P\00D\00X\00-\00L\00i\00c\00e\00n\00s\00e\00-\00I\00d\00e\00n\00t\00i\00f\00i\00e\00r\00:\00 \00L\00i\00c\00e\00n\00s\00e\00R\00e\00f\00-\00S\00o\00v\00e\00r\00e\00i\00g\00n\00-\00L\00e\00v\00i\00a\00t\00h\00a\00n\00-\00S\00L\00-\00A\00G\00P\00L\003\00-\000\000\001\00\n")
 (data $36 (i32.const 3164) "\\")
 (data $36.1 (i32.const 3176) "\02\00\00\00@\00\00\00/\00/\00 \00G\00e\00n\00e\00r\00a\00t\00e\00d\00 \00f\00r\00o\00m\00 \00M\00X\00M\00L\00 \00r\00u\00n\00t\00i\00m\00e\00=\00\"")
 (data $37 (i32.const 3260) "\1c")
 (data $37.1 (i32.const 3272) "\02\00\00\00\04\00\00\00\\\00\"")
 (data $38 (i32.const 3292) "\1c")
 (data $38.1 (i32.const 3304) "\02\00\00\00\04\00\00\00\\\00\\")
 (data $39 (i32.const 3324) "\1c")
 (data $39.1 (i32.const 3336) "\02\00\00\00\04\00\00\00\\\00n")
 (data $40 (i32.const 3356) "\1c")
 (data $40.1 (i32.const 3368) "\02\00\00\00\04\00\00\00\\\00r")
 (data $41 (i32.const 3388) "\1c")
 (data $41.1 (i32.const 3400) "\02\00\00\00\04\00\00\00\\\00t")
 (data $42 (i32.const 3420) ",")
 (data $42.1 (i32.const 3432) "\02\00\00\00\10\00\00\00\"\00 \00h\00a\00s\00h\00=\00\"")
 (data $43 (i32.const 3468) "\9c")
 (data $43.1 (i32.const 3480) "\02\00\00\00\8a\00\00\00\"\00\n\00/\00/\00 \00D\00o\00 \00n\00o\00t\00 \00e\00d\00i\00t\00.\00 \00D\00e\00t\00e\00r\00m\00i\00n\00i\00s\00t\00i\00c\00 \00l\00o\00w\00e\00r\00i\00n\00g\00 \00o\00f\00 \00t\00h\00e\00 \00v\00a\00l\00i\00d\00a\00t\00e\00d\00 \00d\00o\00c\00u\00m\00e\00n\00t\00.\00\n\00\n")
 (data $44 (i32.const 3628) "\\")
 (data $44.1 (i32.const 3640) "\02\00\00\00@\00\00\00e\00x\00p\00o\00r\00t\00 \00c\00o\00n\00s\00t\00 \00M\00A\00X\00_\00W\00O\00R\00K\00E\00R\00S\00:\00 \00i\003\002\00 \00=\00 ")
 (data $45 (i32.const 3724) "\1c")
 (data $45.1 (i32.const 3736) "\02\00\00\00\02\00\00\000")
 (data $46 (i32.const 3756) "\\")
 (data $46.1 (i32.const 3768) "\02\00\00\00L\00\00\00;\00\n\00e\00x\00p\00o\00r\00t\00 \00c\00o\00n\00s\00t\00 \00T\00I\00M\00E\00O\00U\00T\00_\00S\00E\00C\00O\00N\00D\00S\00:\00 \00i\003\002\00 \00=\00 ")
 (data $47 (i32.const 3852) "\\")
 (data $47.1 (i32.const 3864) "\02\00\00\00B\00\00\00;\00\n\00e\00x\00p\00o\00r\00t\00 \00c\00o\00n\00s\00t\00 \00T\00A\00S\00K\00_\00C\00O\00U\00N\00T\00:\00 \00i\003\002\00 \00=\00 ")
 (data $48 (i32.const 3948) "\1c")
 (data $48.1 (i32.const 3960) "\02\00\00\00\06\00\00\00;\00\n\00\n")
 (data $49 (i32.const 3980) "\8c")
 (data $49.1 (i32.const 3992) "\02\00\00\00r\00\00\00/\00/\00 \00C\00o\00m\00m\00a\00n\00d\00 \00t\00a\00b\00l\00e\00:\00 \00i\00n\00d\00e\00x\00 \00-\00>\00 \00i\00d\00,\00 \00t\00y\00p\00e\00,\00 \00i\00s\00o\00l\00a\00t\00i\00o\00n\00,\00 \00v\00e\00r\00s\00i\00o\00n\00.\00\n")
 (data $50 (i32.const 4124) "<")
 (data $50.1 (i32.const 4136) "\02\00\00\00\"\00\00\00e\00x\00p\00o\00r\00t\00 \00c\00o\00n\00s\00t\00 \00C\00M\00D\00_")
 (data $51 (i32.const 4188) "<")
 (data $51.1 (i32.const 4200) "\02\00\00\00\1e\00\00\00_\00I\00D\00:\00 \00s\00t\00r\00i\00n\00g\00 \00=\00 \00\"")
 (data $52 (i32.const 4252) "<")
 (data $52.1 (i32.const 4264) "\02\00\00\00(\00\00\00\"\00;\00\n\00e\00x\00p\00o\00r\00t\00 \00c\00o\00n\00s\00t\00 \00C\00M\00D\00_")
 (data $53 (i32.const 4316) "<")
 (data $53.1 (i32.const 4328) "\02\00\00\00\"\00\00\00_\00T\00Y\00P\00E\00:\00 \00s\00t\00r\00i\00n\00g\00 \00=\00 \00\"")
 (data $54 (i32.const 4380) "\1c")
 (data $54.1 (i32.const 4392) "\02\00\00\00\06\00\00\00\"\00;\00\n")
 (data $55 (i32.const 4412) "\1c")
 (data $55.1 (i32.const 4424) "\02\00\00\00\02\00\00\00\n")
 (data $56 (i32.const 4444) ",")
 (data $56.1 (i32.const 4456) "\02\00\00\00\10\00\00\00/\00/\00 \00t\00a\00s\00k\00 ")
 (data $57 (i32.const 4492) ",")
 (data $57.1 (i32.const 4504) "\02\00\00\00\12\00\00\00 \00c\00o\00m\00m\00a\00n\00d\00 ")
 (data $58 (i32.const 4540) "\1c")
 (data $58.1 (i32.const 4552) "\02\00\00\00\0c\00\00\00 \00d\00e\00p\00s\00 ")
 (data $59 (i32.const 4572) "\1c")
 (data $59.1 (i32.const 4584) "\02\00\00\00\02\00\00\00,")
 (data $60 (i32.const 4604) "L")
 (data $60.1 (i32.const 4616) "\02\00\00\000\00\00\00e\00x\00p\00o\00r\00t\00 \00f\00u\00n\00c\00t\00i\00o\00n\00 \00h\00a\00n\00d\00l\00e\00r\00_")
 (data $61 (i32.const 4684) ",")
 (data $61.1 (i32.const 4696) "\02\00\00\00\14\00\00\00(\00)\00:\00 \00i\003\002\00 \00{\00\n")
 (data $62 (i32.const 4732) ",")
 (data $62.1 (i32.const 4744) "\02\00\00\00\10\00\00\00 \00 \00b\00i\00n\00d\00(\00\"")
 (data $63 (i32.const 4780) "\1c")
 (data $63.1 (i32.const 4792) "\02\00\00\00\06\00\00\00\"\00,\00 ")
 (data $64 (i32.const 4812) "\1c")
 (data $64.1 (i32.const 4824) "\02\00\00\00\06\00\00\00)\00;\00\n")
 (data $65 (i32.const 4844) ",")
 (data $65.1 (i32.const 4856) "\02\00\00\00\0e\00\00\00 \00 \00s\00e\00t\00(\00\"")
 (data $66 (i32.const 4892) "\1c")
 (data $66.1 (i32.const 4904) "\02\00\00\00\08\00\00\00\"\00,\00 \00\"")
 (data $67 (i32.const 4924) "\1c")
 (data $67.1 (i32.const 4936) "\02\00\00\00\08\00\00\00\"\00)\00;\00\n")
 (data $68 (i32.const 4956) ",")
 (data $68.1 (i32.const 4968) "\02\00\00\00\12\00\00\00 \00 \00r\00e\00t\00u\00r\00n\00 ")
 (data $69 (i32.const 5004) "\1c")
 (data $69.1 (i32.const 5016) "\02\00\00\00\n\00\00\00;\00\n\00}\00\n\00\n")
 (data $70 (i32.const 5036) "\9c")
 (data $70.1 (i32.const 5048) "\02\00\00\00\86\00\00\00/\00/\00 \00D\00i\00s\00p\00a\00t\00c\00h\00:\00 \00t\00a\00s\00k\00 \00i\00n\00d\00e\00x\00 \00-\00>\00 \00h\00a\00n\00d\00l\00e\00r\00.\00 \00R\00e\00t\00u\00r\00n\00s\00 \00t\00h\00e\00 \00t\00a\00s\00k\00 \00i\00n\00d\00e\00x\00,\00 \00o\00r\00 \00-\001\00.\00\n")
 (data $71 (i32.const 5196) "|")
 (data $71.1 (i32.const 5208) "\02\00\00\00`\00\00\00e\00x\00p\00o\00r\00t\00 \00f\00u\00n\00c\00t\00i\00o\00n\00 \00d\00i\00s\00p\00a\00t\00c\00h\00(\00t\00a\00s\00k\00I\00n\00d\00e\00x\00:\00 \00i\003\002\00)\00:\00 \00i\003\002\00 \00{\00\n")
 (data $72 (i32.const 5324) "<")
 (data $72.1 (i32.const 5336) "\02\00\00\00&\00\00\00 \00 \00i\00f\00 \00(\00t\00a\00s\00k\00I\00n\00d\00e\00x\00 \00=\00=\00 ")
 (data $73 (i32.const 5388) "<")
 (data $73.1 (i32.const 5400) "\02\00\00\00\"\00\00\00)\00 \00r\00e\00t\00u\00r\00n\00 \00h\00a\00n\00d\00l\00e\00r\00_")
 (data $74 (i32.const 5452) "\1c")
 (data $74.1 (i32.const 5464) "\02\00\00\00\08\00\00\00(\00)\00;\00\n")
 (data $75 (i32.const 5484) "<")
 (data $75.1 (i32.const 5496) "\02\00\00\00\1e\00\00\00 \00 \00r\00e\00t\00u\00r\00n\00 \00-\001\00;\00\n\00}\00\n")
 (data $76 (i32.const 5548) ",")
 (data $76.1 (i32.const 5560) "\02\00\00\00\12\00\00\00E\00_\00U\00N\00K\00N\00O\00W\00N")
 (data $77 (i32.const 5596) "\1c")
 (data $77.1 (i32.const 5608) "\02\00\00\00\08\00\00\00E\00_\00O\00K")
 (data $78 (i32.const 5628) "\1c")
 (data $78.1 (i32.const 5640) "\02\00\00\00\n\00\00\00E\00_\00X\00M\00L")
 (data $79 (i32.const 5660) ",")
 (data $79.1 (i32.const 5672) "\02\00\00\00\18\00\00\00E\00_\00W\00R\00O\00N\00G\00_\00R\00O\00O\00T")
 (data $80 (i32.const 5708) "<")
 (data $80.1 (i32.const 5720) "\02\00\00\00\"\00\00\00E\00_\00M\00I\00S\00S\00I\00N\00G\00_\00V\00E\00R\00S\00I\00O\00N")
 (data $81 (i32.const 5772) "<")
 (data $81.1 (i32.const 5784) "\02\00\00\00\1e\00\00\00E\00_\00M\00I\00S\00S\00I\00N\00G\00_\00C\00H\00I\00L\00D")
 (data $82 (i32.const 5836) ",")
 (data $82.1 (i32.const 5848) "\02\00\00\00\1c\00\00\00E\00_\00M\00I\00S\00S\00I\00N\00G\00_\00A\00T\00T\00R")
 (data $83 (i32.const 5884) ",")
 (data $83.1 (i32.const 5896) "\02\00\00\00\12\00\00\00E\00_\00B\00A\00D\00_\00I\00N\00T")
 (data $84 (i32.const 5932) ",")
 (data $84.1 (i32.const 5944) "\02\00\00\00\12\00\00\00E\00_\00N\00E\00G\00_\00I\00N\00T")
 (data $85 (i32.const 5980) ",")
 (data $85.1 (i32.const 5992) "\02\00\00\00\18\00\00\00E\00_\00D\00U\00P\00_\00C\00M\00D\00_\00I\00D")
 (data $86 (i32.const 6028) ",")
 (data $86.1 (i32.const 6040) "\02\00\00\00\1a\00\00\00E\00_\00D\00U\00P\00_\00T\00A\00S\00K\00_\00I\00D")
 (data $87 (i32.const 6076) "<")
 (data $87.1 (i32.const 6088) "\02\00\00\00\1e\00\00\00E\00_\00B\00A\00D\00_\00I\00S\00O\00L\00A\00T\00I\00O\00N")
 (data $88 (i32.const 6140) ",")
 (data $88.1 (i32.const 6152) "\02\00\00\00\18\00\00\00E\00_\00N\00O\00_\00C\00O\00M\00M\00A\00N\00D")
 (data $89 (i32.const 6188) ",")
 (data $89.1 (i32.const 6200) "\02\00\00\00\12\00\00\00E\00_\00N\00O\00_\00T\00A\00S\00K")
 (data $90 (i32.const 6236) ",")
 (data $90.1 (i32.const 6248) "\02\00\00\00\10\00\00\00E\00_\00B\00O\00U\00N\00D\00S")
 (data $91 (i32.const 6284) ",")
 (data $91.1 (i32.const 6296) "\02\00\00\00\1a\00\00\00E\00_\00U\00N\00K\00N\00O\00W\00N\00_\00T\00A\00G")
 (data $92 (i32.const 6332) ",")
 (data $92.1 (i32.const 6344) "\02\00\00\00\1c\00\00\00E\00_\00B\00A\00D\00_\00R\00E\00V\00I\00S\00I\00O\00N")
 (data $93 (i32.const 6380) ",")
 (data $93.1 (i32.const 6392) "\02\00\00\00\1a\00\00\00E\00_\00M\00A\00X\00_\00W\00O\00R\00K\00E\00R\00S")
 (data $94 (i32.const 6428) ",")
 (data $94.1 (i32.const 6440) "\02\00\00\00\12\00\00\00E\00_\00T\00I\00M\00E\00O\00U\00T")
 (data $95 (i32.const 6476) "<")
 (data $95.1 (i32.const 6488) "\02\00\00\00 \00\00\00E\00_\00T\00O\00O\00_\00M\00A\00N\00Y\00_\00T\00A\00S\00K\00S")
 (data $96 (i32.const 6540) "<")
 (data $96.1 (i32.const 6552) "\02\00\00\00\"\00\00\00E\00_\00U\00N\00K\00N\00O\00W\00N\00_\00C\00O\00M\00M\00A\00N\00D")
 (data $97 (i32.const 6604) ",")
 (data $97.1 (i32.const 6616) "\02\00\00\00\14\00\00\00E\00_\00S\00E\00L\00F\00_\00D\00E\00P")
 (data $98 (i32.const 6652) ",")
 (data $98.1 (i32.const 6664) "\02\00\00\00\0e\00\00\00E\00_\00C\00Y\00C\00L\00E")
 (data $99 (i32.const 6700) ",")
 (data $99.1 (i32.const 6712) "\02\00\00\00\1a\00\00\00E\00_\00U\00N\00K\00N\00O\00W\00N\00_\00D\00E\00P")
 (data $100 (i32.const 6748) ",")
 (data $100.1 (i32.const 6760) "\02\00\00\00\1c\00\00\00E\00_\00I\00N\00T\00_\00O\00V\00E\00R\00F\00L\00O\00W")
 (data $101 (i32.const 6796) "\1c")
 (data $101.1 (i32.const 6808) "\02\00\00\00\0c\00\00\00E\00_\00E\00X\00P\00R")
 (data $102 (i32.const 6828) ",")
 (data $102.1 (i32.const 6840) "\02\00\00\00\10\00\00\00E\00_\00B\00U\00D\00G\00E\00T")
 (data $103 (i32.const 6876) "\1c")
 (data $103.1 (i32.const 6888) "\02\00\00\00\08\00\00\00E\00_\00I\00R")
 (data $104 (i32.const 6908) "\1c")
 (data $104.1 (i32.const 6920) "\02\00\00\00\08\00\00\00E\00_\00V\00M")
 (data $105 (i32.const 6940) ",")
 (data $105.1 (i32.const 6952) "\02\00\00\00\0e\00\00\00E\00_\00S\00T\00A\00T\00E")
 (data $106 (i32.const 6988) ",")
 (data $106.1 (i32.const 7000) "\02\00\00\00\10\00\00\00E\00_\00R\00E\00P\00L\00A\00Y")
 (data $107 (i32.const 7036) ",")
 (data $107.1 (i32.const 7048) "\02\00\00\00\0e\00\00\00u\00n\00k\00n\00o\00w\00n")
 (data $108 (i32.const 7084) "\1c")
 (data $108.1 (i32.const 7096) "\02\00\00\00\n\00\00\00p\00a\00r\00s\00e")
 (data $109 (i32.const 7116) ",")
 (data $109.1 (i32.const 7128) "\02\00\00\00\10\00\00\00v\00a\00l\00i\00d\00a\00t\00e")
 (data $110 (i32.const 7164) ",")
 (data $110.1 (i32.const 7176) "\02\00\00\00\0e\00\00\00c\00o\00d\00e\00g\00e\00n")
 (data $111 (i32.const 7212) "\1c")
 (data $111.1 (i32.const 7224) "\02\00\00\00\04\00\00\00i\00r")
 (data $112 (i32.const 7244) "\1c")
 (data $112.1 (i32.const 7256) "\02\00\00\00\04\00\00\00v\00m")
 (export "getInputPtr" (func $build/stage/runtime/getInputPtr))
 (export "getCodegenPtr" (func $build/stage/runtime/getCodegenPtr))
 (export "getIRPtr" (func $build/stage/runtime/getIRPtr))
 (export "run" (func $build/stage/runtime/run))
 (export "main" (func $build/stage/runtime/main))
 (export "parseMXML" (func $build/stage/parser/parseMXML))
 (export "getDoc" (func $build/stage/parser/getDoc))
 (export "getErrorCode" (func $build/stage/parser/getErrorCode))
 (export "getErrorOffset" (func $build/stage/parser/getErrorOffset))
 (export "validateMXML" (func $build/stage/validator/validateMXML))
 (export "codegenMXML" (func $build/stage/codegen/codegenMXML))
 (export "getCodegenLen" (func $build/stage/codegen/getCodegenLen))
 (export "getCodegenError" (func $build/stage/codegen/getCodegenError))
 (export "emitIR" (func $build/stage/ir/emitIR))
 (export "getIRLen" (func $build/stage/ir/getIRLen))
 (export "setDiagnostic" (func $build/stage/diagnostics/setDiagnostic))
 (export "getDiagCode" (func $build/stage/diagnostics/getDiagCode))
 (export "getDiagOffset" (func $build/stage/diagnostics/getDiagOffset))
 (export "getDiagStage" (func $build/stage/diagnostics/getDiagStage))
 (export "errorNameInto" (func $build/stage/diagnostics/errorNameInto))
 (export "stageNameInto" (func $build/stage/diagnostics/stageNameInto))
 (export "getErrorNamePtr" (func $build/stage/diagnostics/getErrorNamePtr))
 (export "getVersionOff" (func $build/stage/parser/getVersionOff))
 (export "getVersionLen" (func $build/stage/parser/getVersionLen))
 (export "getRuntimeIdOff" (func $build/stage/parser/getRuntimeIdOff))
 (export "getRuntimeIdLen" (func $build/stage/parser/getRuntimeIdLen))
 (export "getHashOff" (func $build/stage/parser/getHashOff))
 (export "getHashLen" (func $build/stage/parser/getHashLen))
 (export "getMaxWorkers" (func $build/stage/parser/getMaxWorkers))
 (export "getMaxRevisions" (func $build/stage/parser/getMaxRevisions))
 (export "getTimeoutSeconds" (func $build/stage/parser/getTimeoutSeconds))
 (export "getMaxTasks" (func $build/stage/parser/getMaxTasks))
 (export "getMaxToolCalls" (func $build/stage/parser/getMaxToolCalls))
 (export "getCommandCount" (func $build/stage/parser/getCommandCount))
 (export "getTaskCount" (func $build/stage/parser/getTaskCount))
 (export "getAxiomCount" (func $build/stage/parser/getAxiomCount))
 (export "getCommandIdOff" (func $build/stage/parser/getCommandIdOff))
 (export "getCommandIdLen" (func $build/stage/parser/getCommandIdLen))
 (export "getCommandTypeOff" (func $build/stage/parser/getCommandTypeOff))
 (export "getCommandTypeLen" (func $build/stage/parser/getCommandTypeLen))
 (export "getCommandIsoOff" (func $build/stage/parser/getCommandIsoOff))
 (export "getCommandIsoLen" (func $build/stage/parser/getCommandIsoLen))
 (export "getCommandVerOff" (func $build/stage/parser/getCommandVerOff))
 (export "getCommandVerLen" (func $build/stage/parser/getCommandVerLen))
 (export "getTaskIdOff" (func $build/stage/parser/getTaskIdOff))
 (export "getTaskIdLen" (func $build/stage/parser/getTaskIdLen))
 (export "getTaskCmdOff" (func $build/stage/parser/getTaskCmdOff))
 (export "getTaskCmdLen" (func $build/stage/parser/getTaskCmdLen))
 (export "getTaskDepCount" (func $build/stage/parser/getTaskDepCount))
 (export "getTaskDepOff" (func $build/stage/parser/getTaskDepOff))
 (export "getTaskDepLen" (func $build/stage/parser/getTaskDepLen))
 (export "getTaskInputCount" (func $build/stage/parser/getTaskInputCount))
 (export "getTaskInputKeyOff" (func $build/stage/parser/getTaskInputKeyOff))
 (export "getTaskInputKeyLen" (func $build/stage/parser/getTaskInputKeyLen))
 (export "getTaskInputValOff" (func $build/stage/parser/getTaskInputValOff))
 (export "getTaskInputValLen" (func $build/stage/parser/getTaskInputValLen))
 (export "getTaskRevLimit" (func $build/stage/parser/getTaskRevLimit))
 (export "getTaskHasRevLimit" (func $build/stage/parser/getTaskHasRevLimit))
 (export "getAxiomOff" (func $build/stage/parser/getAxiomOff))
 (export "getAxiomLen" (func $build/stage/parser/getAxiomLen))
 (export "memory" (memory $0))
 (start $~start)
 (func $~lib/rt/stub/__alloc (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  local.get $0
  i32.const 1073741820
  i32.gt_u
  if
   i32.const 1056
   i32.const 1120
   i32.const 33
   i32.const 29
   call $~lib/builtins/abort
   unreachable
  end
  global.get $~lib/rt/stub/offset
  local.set $1
  global.get $~lib/rt/stub/offset
  i32.const 4
  i32.add
  local.tee $2
  local.get $0
  i32.const 19
  i32.add
  i32.const -16
  i32.and
  i32.const 4
  i32.sub
  local.tee $0
  i32.add
  local.tee $3
  memory.size
  local.tee $4
  i32.const 16
  i32.shl
  i32.const 15
  i32.add
  i32.const -16
  i32.and
  local.tee $5
  i32.gt_u
  if
   local.get $4
   local.get $3
   local.get $5
   i32.sub
   i32.const 65535
   i32.add
   i32.const -65536
   i32.and
   i32.const 16
   i32.shr_u
   local.tee $5
   local.get $4
   local.get $5
   i32.gt_s
   select
   memory.grow
   i32.const 0
   i32.lt_s
   if
    local.get $5
    memory.grow
    i32.const 0
    i32.lt_s
    if
     unreachable
    end
   end
  end
  local.get $3
  global.set $~lib/rt/stub/offset
  local.get $1
  local.get $0
  i32.store
  local.get $2
 )
 (func $~lib/rt/stub/__new (param $0 i32) (param $1 i32) (result i32)
  (local $2 i32)
  (local $3 i32)
  local.get $0
  i32.const 1073741804
  i32.gt_u
  if
   i32.const 1056
   i32.const 1120
   i32.const 86
   i32.const 30
   call $~lib/builtins/abort
   unreachable
  end
  local.get $0
  i32.const 16
  i32.add
  call $~lib/rt/stub/__alloc
  local.tee $3
  i32.const 4
  i32.sub
  local.tee $2
  i32.const 0
  i32.store offset=4
  local.get $2
  i32.const 0
  i32.store offset=8
  local.get $2
  local.get $1
  i32.store offset=12
  local.get $2
  local.get $0
  i32.store offset=16
  local.get $3
  i32.const 16
  i32.add
 )
 (func $~lib/array/Array<i32>#constructor (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  i32.const 16
  i32.const 7
  call $~lib/rt/stub/__new
  local.tee $1
  i32.const 0
  i32.store
  local.get $1
  i32.const 0
  i32.store offset=4
  local.get $1
  i32.const 0
  i32.store offset=8
  local.get $1
  i32.const 0
  i32.store offset=12
  local.get $0
  i32.const 268435455
  i32.gt_u
  if
   i32.const 1184
   i32.const 1232
   i32.const 70
   i32.const 60
   call $~lib/builtins/abort
   unreachable
  end
  i32.const 8
  local.get $0
  local.get $0
  i32.const 8
  i32.le_u
  select
  i32.const 2
  i32.shl
  local.tee $2
  i32.const 1
  call $~lib/rt/stub/__new
  local.tee $3
  i32.const 0
  local.get $2
  memory.fill
  local.get $1
  local.get $3
  i32.store
  local.get $1
  local.get $3
  i32.store offset=4
  local.get $1
  local.get $2
  i32.store offset=8
  local.get $1
  local.get $0
  i32.store offset=12
  local.get $1
 )
 (func $~lib/array/Array<build/stage/schema/CommandDecl>#constructor (result i32)
  (local $0 i32)
  (local $1 i32)
  i32.const 16
  i32.const 9
  call $~lib/rt/stub/__new
  local.tee $0
  i32.const 0
  i32.store
  local.get $0
  i32.const 0
  i32.store offset=4
  local.get $0
  i32.const 0
  i32.store offset=8
  local.get $0
  i32.const 0
  i32.store offset=12
  i32.const 512
  i32.const 1
  call $~lib/rt/stub/__new
  local.tee $1
  i32.const 0
  i32.const 512
  memory.fill
  local.get $0
  local.get $1
  i32.store
  local.get $0
  local.get $1
  i32.store offset=4
  local.get $0
  i32.const 512
  i32.store offset=8
  local.get $0
  i32.const 128
  i32.store offset=12
  local.get $0
 )
 (func $~lib/array/Array<build/stage/schema/TaskDecl>#constructor (result i32)
  (local $0 i32)
  (local $1 i32)
  i32.const 16
  i32.const 11
  call $~lib/rt/stub/__new
  local.tee $0
  i32.const 0
  i32.store
  local.get $0
  i32.const 0
  i32.store offset=4
  local.get $0
  i32.const 0
  i32.store offset=8
  local.get $0
  i32.const 0
  i32.store offset=12
  i32.const 1024
  i32.const 1
  call $~lib/rt/stub/__new
  local.tee $1
  i32.const 0
  i32.const 1024
  memory.fill
  local.get $0
  local.get $1
  i32.store
  local.get $0
  local.get $1
  i32.store offset=4
  local.get $0
  i32.const 1024
  i32.store offset=8
  local.get $0
  i32.const 256
  i32.store offset=12
  local.get $0
 )
 (func $~lib/array/ensureCapacity (param $0 i32) (param $1 i32) (param $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  local.get $1
  local.get $0
  i32.load offset=8
  local.tee $3
  local.get $2
  i32.shr_u
  i32.gt_u
  if
   local.get $1
   i32.const 1073741820
   local.get $2
   i32.shr_u
   i32.gt_u
   if
    i32.const 1184
    i32.const 1232
    i32.const 19
    i32.const 48
    call $~lib/builtins/abort
    unreachable
   end
   local.get $0
   i32.load
   local.set $4
   i32.const 1073741820
   local.get $3
   i32.const 1
   i32.shl
   local.tee $5
   local.get $5
   i32.const 1073741820
   i32.ge_u
   select
   local.tee $5
   i32.const 8
   local.get $1
   local.get $1
   i32.const 8
   i32.le_u
   select
   local.get $2
   i32.shl
   local.tee $1
   local.get $1
   local.get $5
   i32.lt_u
   select
   local.tee $5
   i32.const 1073741804
   i32.gt_u
   if
    i32.const 1056
    i32.const 1120
    i32.const 99
    i32.const 30
    call $~lib/builtins/abort
    unreachable
   end
   local.get $4
   i32.const 16
   i32.sub
   local.tee $1
   i32.const 15
   i32.and
   i32.const 1
   local.get $1
   select
   if
    i32.const 0
    i32.const 1120
    i32.const 45
    i32.const 3
    call $~lib/builtins/abort
    unreachable
   end
   global.get $~lib/rt/stub/offset
   local.get $1
   i32.const 4
   i32.sub
   local.tee $6
   i32.load
   local.tee $7
   local.get $1
   i32.add
   i32.eq
   local.set $8
   local.get $5
   i32.const 16
   i32.add
   local.tee $9
   i32.const 19
   i32.add
   i32.const -16
   i32.and
   i32.const 4
   i32.sub
   local.set $2
   local.get $7
   local.get $9
   i32.lt_u
   if
    local.get $8
    if
     local.get $9
     i32.const 1073741820
     i32.gt_u
     if
      i32.const 1056
      i32.const 1120
      i32.const 52
      i32.const 33
      call $~lib/builtins/abort
      unreachable
     end
     local.get $1
     local.get $2
     i32.add
     local.tee $7
     memory.size
     local.tee $8
     i32.const 16
     i32.shl
     i32.const 15
     i32.add
     i32.const -16
     i32.and
     local.tee $9
     i32.gt_u
     if
      local.get $8
      local.get $7
      local.get $9
      i32.sub
      i32.const 65535
      i32.add
      i32.const -65536
      i32.and
      i32.const 16
      i32.shr_u
      local.tee $9
      local.get $8
      local.get $9
      i32.gt_s
      select
      memory.grow
      i32.const 0
      i32.lt_s
      if
       local.get $9
       memory.grow
       i32.const 0
       i32.lt_s
       if
        unreachable
       end
      end
     end
     local.get $7
     global.set $~lib/rt/stub/offset
     local.get $6
     local.get $2
     i32.store
    else
     local.get $2
     local.get $7
     i32.const 1
     i32.shl
     local.tee $6
     local.get $2
     local.get $6
     i32.gt_u
     select
     call $~lib/rt/stub/__alloc
     local.tee $2
     local.get $1
     local.get $7
     memory.copy
     local.get $2
     local.set $1
    end
   else
    local.get $8
    if
     local.get $1
     local.get $2
     i32.add
     global.set $~lib/rt/stub/offset
     local.get $6
     local.get $2
     i32.store
    end
   end
   local.get $1
   i32.const 4
   i32.sub
   local.get $5
   i32.store offset=16
   local.get $3
   local.get $1
   i32.const 16
   i32.add
   local.tee $1
   i32.add
   i32.const 0
   local.get $5
   local.get $3
   i32.sub
   memory.fill
   local.get $1
   local.get $4
   i32.ne
   if
    local.get $0
    local.get $1
    i32.store
    local.get $0
    local.get $1
    i32.store offset=4
   end
   local.get $0
   local.get $5
   i32.store offset=8
  end
 )
 (func $~lib/array/Array<build/stage/schema/CommandDecl>#__set (param $0 i32) (param $1 i32) (param $2 i32)
  (local $3 i32)
  local.get $1
  local.get $0
  i32.load offset=12
  i32.ge_u
  if
   local.get $1
   i32.const 0
   i32.lt_s
   if
    i32.const 1280
    i32.const 1232
    i32.const 130
    i32.const 22
    call $~lib/builtins/abort
    unreachable
   end
   local.get $0
   local.get $1
   i32.const 1
   i32.add
   local.tee $3
   i32.const 2
   call $~lib/array/ensureCapacity
   local.get $0
   local.get $3
   i32.store offset=12
  end
  local.get $0
  i32.load offset=4
  local.get $1
  i32.const 2
  i32.shl
  i32.add
  local.get $2
  i32.store
 )
 (func $~lib/array/Array<u32>#constructor (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  i32.const 16
  i32.const 12
  call $~lib/rt/stub/__new
  local.tee $1
  i32.const 0
  i32.store
  local.get $1
  i32.const 0
  i32.store offset=4
  local.get $1
  i32.const 0
  i32.store offset=8
  local.get $1
  i32.const 0
  i32.store offset=12
  local.get $0
  i32.const 268435455
  i32.gt_u
  if
   i32.const 1184
   i32.const 1232
   i32.const 70
   i32.const 60
   call $~lib/builtins/abort
   unreachable
  end
  i32.const 8
  local.get $0
  local.get $0
  i32.const 8
  i32.le_u
  select
  i32.const 2
  i32.shl
  local.tee $2
  i32.const 1
  call $~lib/rt/stub/__new
  local.tee $3
  i32.const 0
  local.get $2
  memory.fill
  local.get $1
  local.get $3
  i32.store
  local.get $1
  local.get $3
  i32.store offset=4
  local.get $1
  local.get $2
  i32.store offset=8
  local.get $1
  local.get $0
  i32.store offset=12
  local.get $1
 )
 (func $~lib/array/Array<bool>#constructor (result i32)
  (local $0 i32)
  (local $1 i32)
  i32.const 16
  i32.const 13
  call $~lib/rt/stub/__new
  local.tee $0
  i32.const 0
  i32.store
  local.get $0
  i32.const 0
  i32.store offset=4
  local.get $0
  i32.const 0
  i32.store offset=8
  local.get $0
  i32.const 0
  i32.store offset=12
  i32.const 256
  i32.const 1
  call $~lib/rt/stub/__new
  local.tee $1
  i32.const 0
  i32.const 256
  memory.fill
  local.get $0
  local.get $1
  i32.store
  local.get $0
  local.get $1
  i32.store offset=4
  local.get $0
  i32.const 256
  i32.store offset=8
  local.get $0
  i32.const 256
  i32.store offset=12
  local.get $0
 )
 (func $start:build/stage/runtime
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  i32.const 0
  global.set $build/stage/parser/errCode
  i32.const 7276
  global.set $~lib/rt/stub/offset
  i32.const 20
  i32.const 4
  call $~lib/rt/stub/__new
  local.tee $0
  i32.eqz
  if
   i32.const 0
   i32.const 0
   call $~lib/rt/stub/__new
   local.set $0
  end
  local.get $0
  i32.const 0
  i32.store
  local.get $0
  i32.const 0
  i32.store offset=4
  i32.const 40
  i32.const 5
  call $~lib/rt/stub/__new
  local.tee $1
  i32.eqz
  if
   i32.const 0
   i32.const 0
   call $~lib/rt/stub/__new
   local.set $1
  end
  local.get $1
  i32.const 0
  i32.store
  local.get $1
  i32.const 0
  i32.store offset=4
  i32.const 20
  i32.const 6
  call $~lib/rt/stub/__new
  local.tee $2
  i32.eqz
  if
   i32.const 0
   i32.const 0
   call $~lib/rt/stub/__new
   local.set $2
  end
  local.get $2
  i32.const 0
  i32.store
  local.get $2
  i32.const 0
  i32.store offset=4
  local.get $2
  i32.const 0
  i32.store offset=8
  local.get $2
  i32.const 256
  i32.store offset=12
  local.get $2
  i32.const 64
  i32.store offset=16
  local.get $1
  local.get $2
  i32.store offset=8
  local.get $1
  i32.const 0
  i32.store offset=12
  local.get $1
  i32.const 16
  call $~lib/array/Array<i32>#constructor
  i32.store offset=16
  local.get $1
  i32.const 16
  call $~lib/array/Array<i32>#constructor
  i32.store offset=20
  local.get $1
  call $~lib/array/Array<build/stage/schema/CommandDecl>#constructor
  i32.store offset=24
  local.get $1
  i32.const 0
  i32.store offset=28
  local.get $1
  call $~lib/array/Array<build/stage/schema/TaskDecl>#constructor
  i32.store offset=32
  local.get $1
  i32.const 0
  i32.store offset=36
  local.get $0
  local.get $1
  i32.store offset=8
  local.get $0
  i32.const 0
  i32.store offset=12
  local.get $0
  i32.const 0
  i32.store offset=16
  local.get $0
  global.set $build/stage/parser/doc
  call $~lib/array/Array<build/stage/schema/CommandDecl>#constructor
  global.set $build/stage/parser/cmdPool
  call $~lib/array/Array<build/stage/schema/TaskDecl>#constructor
  global.set $build/stage/parser/taskPool
  loop $for-loop|0
   local.get $3
   i32.const 128
   i32.lt_s
   if
    global.get $build/stage/parser/cmdPool
    local.set $1
    i32.const 32
    i32.const 8
    call $~lib/rt/stub/__new
    local.tee $0
    i32.eqz
    if
     i32.const 0
     i32.const 0
     call $~lib/rt/stub/__new
     local.set $0
    end
    local.get $0
    i32.const 0
    i32.store
    local.get $0
    i32.const 0
    i32.store offset=4
    local.get $0
    i32.const 0
    i32.store offset=8
    local.get $0
    i32.const 0
    i32.store offset=12
    local.get $0
    i32.const 0
    i32.store offset=16
    local.get $0
    i32.const 0
    i32.store offset=20
    local.get $0
    i32.const 0
    i32.store offset=24
    local.get $0
    i32.const 0
    i32.store offset=28
    local.get $1
    local.get $3
    local.get $0
    call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
    local.get $3
    i32.const 1
    i32.add
    local.set $3
    br $for-loop|0
   end
  end
  i32.const 0
  local.set $1
  loop $for-loop|1
   local.get $1
   i32.const 256
   i32.lt_s
   if
    global.get $build/stage/parser/taskPool
    local.get $1
    i32.const 53
    i32.const 10
    call $~lib/rt/stub/__new
    local.tee $0
    i32.eqz
    if
     i32.const 0
     i32.const 0
     call $~lib/rt/stub/__new
     local.set $0
    end
    local.get $0
    i32.const 0
    i32.store
    local.get $0
    i32.const 0
    i32.store offset=4
    local.get $0
    i32.const 0
    i32.store offset=8
    local.get $0
    i32.const 0
    i32.store offset=12
    local.get $0
    i32.const 0
    i32.store offset=16
    local.get $0
    i32.const 16
    call $~lib/array/Array<i32>#constructor
    i32.store offset=20
    local.get $0
    i32.const 16
    call $~lib/array/Array<i32>#constructor
    i32.store offset=24
    local.get $0
    i32.const 0
    i32.store offset=28
    local.get $0
    i32.const 16
    call $~lib/array/Array<i32>#constructor
    i32.store offset=32
    local.get $0
    i32.const 16
    call $~lib/array/Array<i32>#constructor
    i32.store offset=36
    local.get $0
    i32.const 16
    call $~lib/array/Array<i32>#constructor
    i32.store offset=40
    local.get $0
    i32.const 16
    call $~lib/array/Array<i32>#constructor
    i32.store offset=44
    local.get $0
    i32.const 0
    i32.store offset=48
    local.get $0
    i32.const 0
    i32.store8 offset=52
    local.get $0
    call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
    local.get $1
    i32.const 1
    i32.add
    local.set $1
    br $for-loop|1
   end
  end
  i32.const 64
  call $~lib/array/Array<u32>#constructor
  global.set $build/stage/parser/shaW
  i32.const 4
  call $~lib/array/Array<u32>#constructor
  global.set $build/stage/parser/shaHv
  i32.const 16
  call $~lib/array/Array<i32>#constructor
  global.set $build/stage/parser/depOffTmp
  i32.const 16
  call $~lib/array/Array<i32>#constructor
  global.set $build/stage/parser/depLenTmp
  i32.const 8
  call $~lib/array/Array<i32>#constructor
  global.set $build/stage/parser/attrNameOff
  i32.const 8
  call $~lib/array/Array<i32>#constructor
  global.set $build/stage/parser/attrNameLen
  i32.const 8
  call $~lib/array/Array<i32>#constructor
  global.set $build/stage/parser/attrValOff
  i32.const 8
  call $~lib/array/Array<i32>#constructor
  global.set $build/stage/parser/attrValLen
  call $~lib/array/Array<bool>#constructor
  global.set $build/stage/validator/visiting
  call $~lib/array/Array<bool>#constructor
  global.set $build/stage/validator/visited
  i32.const 128
  call $~lib/array/Array<i32>#constructor
  global.set $build/stage/expressions/tokKind
  i32.const 128
  call $~lib/array/Array<i32>#constructor
  global.set $build/stage/expressions/tokOff
  i32.const 128
  call $~lib/array/Array<i32>#constructor
  global.set $build/stage/expressions/tokLen
  i32.const 128
  call $~lib/array/Array<i32>#constructor
  global.set $build/stage/expressions/tokVal
  i32.const 0
  global.set $build/stage/expressions/exprErr
  i32.const 16
  i32.const 14
  call $~lib/rt/stub/__new
  local.tee $0
  i32.const 0
  i32.store
  local.get $0
  i32.const 0
  i32.store offset=4
  local.get $0
  i32.const 0
  i32.store offset=8
  local.get $0
  i32.const 0
  i32.store offset=12
  i32.const 12
  i32.const 1
  call $~lib/rt/stub/__new
  local.tee $1
  i32.const 0
  i32.const 12
  memory.fill
  local.get $0
  local.get $1
  i32.store
  local.get $0
  local.get $1
  i32.store offset=4
  local.get $0
  i32.const 12
  i32.store offset=8
  local.get $0
  i32.const 12
  i32.store offset=12
  local.get $0
  global.set $build/stage/codegen/cgDigits
  i32.const 0
  global.set $build/stage/codegen/cgErr
  i32.const 0
  global.set $build/stage/diagnostics/diagCode
 )
 (func $build/stage/runtime/getInputPtr (result i32)
  i32.const 73728
 )
 (func $build/stage/runtime/getCodegenPtr (result i32)
  i32.const 106496
 )
 (func $build/stage/runtime/getIRPtr (result i32)
  i32.const 122880
 )
 (func $build/stage/parser/parseName (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  loop $while-continue|0
   global.get $build/stage/parser/pos
   global.get $build/stage/parser/inputLen
   i32.lt_s
   if (result i32)
    global.get $build/stage/parser/pos
    global.get $build/stage/parser/inputLen
    i32.ge_s
    if (result i32)
     i32.const 0
    else
     global.get $build/stage/parser/pos
     i32.const 73728
     i32.add
     i32.load8_u
    end
    i32.const 255
    i32.and
    local.tee $0
    i32.const 9
    i32.eq
    local.get $0
    i32.const 32
    i32.eq
    i32.or
    local.get $0
    i32.const 10
    i32.eq
    i32.or
    local.get $0
    i32.const 13
    i32.eq
    i32.or
   else
    i32.const 0
   end
   if
    global.get $build/stage/parser/pos
    i32.const 1
    i32.add
    global.set $build/stage/parser/pos
    br $while-continue|0
   end
  end
  global.get $build/stage/parser/pos
  global.get $build/stage/parser/inputLen
  i32.ge_s
  if (result i32)
   i32.const 0
  else
   global.get $build/stage/parser/pos
   global.get $build/stage/parser/inputLen
   i32.ge_s
   if (result i32)
    i32.const 0
   else
    global.get $build/stage/parser/pos
    i32.const 73728
    i32.add
    i32.load8_u
   end
   local.tee $0
   i32.const 255
   i32.and
   local.tee $2
   i32.const 95
   i32.eq
   local.set $3
   local.get $2
   i32.const 90
   i32.le_u
   local.get $2
   i32.const 65
   i32.ge_u
   i32.and
   if (result i32)
    i32.const 1
   else
    local.get $0
    i32.const 255
    i32.and
    local.tee $0
    i32.const 122
    i32.le_u
    local.get $0
    i32.const 97
    i32.ge_u
    i32.and
   end
   local.get $3
   i32.or
  end
  i32.eqz
  if
   global.get $build/stage/parser/errCode
   i32.eqz
   if
    i32.const 1
    global.set $build/stage/parser/errCode
    global.get $build/stage/parser/pos
    global.set $build/stage/parser/errOff
   end
   i32.const 0
   return
  end
  global.get $build/stage/parser/pos
  local.set $3
  global.get $build/stage/parser/pos
  i32.const 1
  i32.add
  global.set $build/stage/parser/pos
  loop $while-continue|01
   global.get $build/stage/parser/pos
   global.get $build/stage/parser/inputLen
   i32.lt_s
   if (result i32)
    global.get $build/stage/parser/pos
    global.get $build/stage/parser/inputLen
    i32.ge_s
    if (result i32)
     i32.const 0
    else
     global.get $build/stage/parser/pos
     i32.const 73728
     i32.add
     i32.load8_u
    end
    local.tee $0
    i32.const 255
    i32.and
    local.tee $4
    i32.const 46
    i32.eq
    local.set $2
    local.get $4
    i32.const 45
    i32.eq
    local.set $5
    local.get $4
    i32.const 95
    i32.eq
    local.set $6
    local.get $2
    local.get $4
    i32.const 90
    i32.le_u
    local.get $4
    i32.const 65
    i32.ge_u
    i32.and
    if (result i32)
     i32.const 1
    else
     local.get $0
     i32.const 255
     i32.and
     local.tee $2
     i32.const 122
     i32.le_u
     local.get $2
     i32.const 97
     i32.ge_u
     i32.and
    end
    local.get $6
    i32.or
    if (result i32)
     i32.const 1
    else
     local.get $0
     i32.const 255
     i32.and
     local.tee $0
     i32.const 57
     i32.le_u
     local.get $0
     i32.const 48
     i32.ge_u
     i32.and
    end
    local.get $5
    i32.or
    i32.or
   else
    i32.const 0
   end
   if
    global.get $build/stage/parser/pos
    i32.const 1
    i32.add
    global.set $build/stage/parser/pos
    br $while-continue|01
   end
  end
  global.get $build/stage/parser/pos
  local.get $3
  i32.sub
  local.tee $2
  global.get $build/stage/parser/poolPos
  i32.add
  i32.const 4096
  i32.gt_s
  if
   i32.const -1
   local.set $0
  else
   global.get $build/stage/parser/poolPos
   local.set $0
   global.get $build/stage/parser/poolPos
   local.get $2
   i32.add
   global.set $build/stage/parser/poolPos
  end
  local.get $0
  i32.const 0
  i32.lt_s
  if
   global.get $build/stage/parser/errCode
   i32.eqz
   if
    i32.const 13
    global.set $build/stage/parser/errCode
    local.get $3
    global.set $build/stage/parser/errOff
   end
   i32.const 0
   return
  end
  loop $for-loop|1
   local.get $1
   local.get $2
   i32.lt_s
   if
    local.get $0
    i32.const 65536
    i32.add
    local.get $1
    i32.add
    local.get $3
    i32.const 73728
    i32.add
    local.get $1
    i32.add
    i32.load8_u
    i32.store8
    local.get $1
    i32.const 1
    i32.add
    local.set $1
    br $for-loop|1
   end
  end
  local.get $0
  global.set $build/stage/parser/nameOff
  local.get $2
  global.set $build/stage/parser/nameLen
  i32.const 1
 )
 (func $build/stage/parser/decodeEntity (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  global.get $build/stage/parser/pos
  local.set $2
  global.get $build/stage/parser/pos
  i32.const 1
  i32.add
  global.set $build/stage/parser/pos
  block $folding-inner3 (result i32)
   block $folding-inner2
    block $folding-inner1
     block $folding-inner0
      global.get $build/stage/parser/pos
      global.get $build/stage/parser/inputLen
      i32.ge_s
      local.tee $3
      br_if $folding-inner0
      local.get $3
      if (result i32)
       i32.const 0
      else
       global.get $build/stage/parser/pos
       i32.const 73728
       i32.add
       i32.load8_u
      end
      i32.const 35
      i32.eq
      if
       global.get $build/stage/parser/pos
       i32.const 1
       i32.add
       global.set $build/stage/parser/pos
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.lt_s
       if (result i32)
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.ge_s
        if (result i32)
         i32.const 0
        else
         global.get $build/stage/parser/pos
         i32.const 73728
         i32.add
         i32.load8_u
        end
        i32.const 120
        i32.eq
        if (result i32)
         i32.const 1
        else
         global.get $build/stage/parser/pos
         global.get $build/stage/parser/inputLen
         i32.ge_s
         if (result i32)
          i32.const 0
         else
          global.get $build/stage/parser/pos
          i32.const 73728
          i32.add
          i32.load8_u
         end
         i32.const 88
         i32.eq
        end
       else
        i32.const 0
       end
       if (result i32)
        global.get $build/stage/parser/pos
        i32.const 1
        i32.add
        global.set $build/stage/parser/pos
        i32.const 1
       else
        i32.const 0
       end
       local.set $4
       loop $while-continue|0
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.lt_s
        if (result i32)
         global.get $build/stage/parser/pos
         global.get $build/stage/parser/inputLen
         i32.ge_s
         if (result i32)
          i32.const 0
         else
          global.get $build/stage/parser/pos
          i32.const 73728
          i32.add
          i32.load8_u
         end
         i32.const 59
         i32.ne
        else
         i32.const 0
        end
        if
         global.get $build/stage/parser/pos
         global.get $build/stage/parser/inputLen
         i32.ge_s
         if (result i32)
          i32.const 0
         else
          global.get $build/stage/parser/pos
          i32.const 73728
          i32.add
          i32.load8_u
         end
         local.set $5
         local.get $4
         if (result i32)
          local.get $5
          i32.const 57
          i32.le_u
          local.get $5
          i32.const 48
          i32.ge_u
          i32.and
          if (result i32)
           local.get $5
           i32.const 48
           i32.sub
           i32.const 255
           i32.and
           local.get $0
           i32.const 4
           i32.shl
           i32.add
          else
           local.get $5
           i32.const 102
           i32.le_u
           local.get $5
           i32.const 97
           i32.ge_u
           i32.and
           if (result i32)
            local.get $5
            i32.const 87
            i32.sub
            i32.const 255
            i32.and
            local.get $0
            i32.const 4
            i32.shl
            i32.add
           else
            local.get $5
            i32.const 70
            i32.le_u
            local.get $5
            i32.const 65
            i32.ge_u
            i32.and
            i32.eqz
            br_if $folding-inner1
            local.get $5
            i32.const 55
            i32.sub
            i32.const 255
            i32.and
            local.get $0
            i32.const 4
            i32.shl
            i32.add
           end
          end
         else
          local.get $5
          i32.const 255
          i32.and
          local.tee $3
          i32.const 57
          i32.le_u
          local.get $3
          i32.const 48
          i32.ge_u
          i32.and
          i32.eqz
          br_if $folding-inner1
          local.get $0
          i32.const 10
          i32.mul
          local.get $5
          i32.const 48
          i32.sub
          i32.const 255
          i32.and
          i32.add
         end
         local.set $0
         local.get $1
         i32.const 1
         i32.add
         local.set $1
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         global.set $build/stage/parser/pos
         br $while-continue|0
        end
       end
       local.get $1
       i32.eqz
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.ge_s
       i32.or
       if (result i32)
        i32.const 1
       else
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.ge_s
        if (result i32)
         i32.const 0
        else
         global.get $build/stage/parser/pos
         i32.const 73728
         i32.add
         i32.load8_u
        end
        i32.const 59
        i32.ne
       end
       br_if $folding-inner0
       global.get $build/stage/parser/pos
       i32.const 1
       i32.add
       global.set $build/stage/parser/pos
       local.get $0
       i32.const 0
       i32.lt_s
       local.get $0
       i32.const 127
       i32.gt_s
       i32.or
       br_if $folding-inner0
       global.get $build/stage/parser/poolPos
       i32.const 4096
       i32.ge_s
       if (result i32)
        i32.const 0
       else
        global.get $build/stage/parser/poolPos
        i32.const 65536
        i32.add
        local.get $0
        i32.store8
        global.get $build/stage/parser/poolPos
        i32.const 1
        i32.add
        global.set $build/stage/parser/poolPos
        i32.const 1
       end
       i32.eqz
       br_if $folding-inner2
       i32.const 1
       return
      end
      global.get $build/stage/parser/pos
      local.set $0
      loop $while-continue|1
       global.get $build/stage/parser/pos
       local.get $0
       i32.sub
       i32.const 8
       i32.lt_s
       local.set $1
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.lt_s
       if (result i32)
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.ge_s
        if (result i32)
         i32.const 0
        else
         global.get $build/stage/parser/pos
         i32.const 73728
         i32.add
         i32.load8_u
        end
        i32.const 59
        i32.ne
       else
        i32.const 0
       end
       local.get $1
       i32.and
       if
        global.get $build/stage/parser/pos
        i32.const 1
        i32.add
        global.set $build/stage/parser/pos
        br $while-continue|1
       end
      end
      global.get $build/stage/parser/pos
      global.get $build/stage/parser/inputLen
      i32.ge_s
      if (result i32)
       i32.const 1
      else
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.ge_s
       if (result i32)
        i32.const 0
       else
        global.get $build/stage/parser/pos
        i32.const 73728
        i32.add
        i32.load8_u
       end
       i32.const 59
       i32.ne
      end
      br_if $folding-inner0
      global.get $build/stage/parser/pos
      local.get $0
      i32.sub
      local.set $1
      global.get $build/stage/parser/pos
      i32.const 1
      i32.add
      global.set $build/stage/parser/pos
      local.get $1
      i32.const 3
      i32.eq
      if (result i32)
       local.get $0
       i32.const 73728
       i32.add
       i32.load8_u
       i32.const 97
       i32.eq
      else
       i32.const 0
      end
      if (result i32)
       local.get $0
       i32.const 73729
       i32.add
       i32.load8_u
       i32.const 109
       i32.eq
      else
       i32.const 0
      end
      if (result i32)
       local.get $0
       i32.const 73730
       i32.add
       i32.load8_u
       i32.const 112
       i32.eq
      else
       i32.const 0
      end
      if (result i32)
       i32.const 38
      else
       local.get $1
       i32.const 2
       i32.eq
       if (result i32)
        local.get $0
        i32.const 73728
        i32.add
        i32.load8_u
        i32.const 108
        i32.eq
       else
        i32.const 0
       end
       if (result i32)
        local.get $0
        i32.const 73729
        i32.add
        i32.load8_u
        i32.const 116
        i32.eq
       else
        i32.const 0
       end
       if (result i32)
        i32.const 60
       else
        local.get $1
        i32.const 2
        i32.eq
        if (result i32)
         local.get $0
         i32.const 73728
         i32.add
         i32.load8_u
         i32.const 103
         i32.eq
        else
         i32.const 0
        end
        if (result i32)
         local.get $0
         i32.const 73729
         i32.add
         i32.load8_u
         i32.const 116
         i32.eq
        else
         i32.const 0
        end
        if (result i32)
         i32.const 62
        else
         local.get $1
         i32.const 4
         i32.eq
         if (result i32)
          local.get $0
          i32.const 73728
          i32.add
          i32.load8_u
          i32.const 113
          i32.eq
         else
          i32.const 0
         end
         if (result i32)
          local.get $0
          i32.const 73729
          i32.add
          i32.load8_u
          i32.const 117
          i32.eq
         else
          i32.const 0
         end
         if (result i32)
          local.get $0
          i32.const 73730
          i32.add
          i32.load8_u
          i32.const 111
          i32.eq
         else
          i32.const 0
         end
         if (result i32)
          local.get $0
          i32.const 73731
          i32.add
          i32.load8_u
          i32.const 116
          i32.eq
         else
          i32.const 0
         end
         if (result i32)
          i32.const 34
         else
          i32.const 39
          i32.const -1
          local.get $1
          i32.const 4
          i32.eq
          if (result i32)
           local.get $0
           i32.const 73728
           i32.add
           i32.load8_u
           i32.const 97
           i32.eq
          else
           i32.const 0
          end
          if (result i32)
           local.get $0
           i32.const 73729
           i32.add
           i32.load8_u
           i32.const 112
           i32.eq
          else
           i32.const 0
          end
          if (result i32)
           local.get $0
           i32.const 73730
           i32.add
           i32.load8_u
           i32.const 111
           i32.eq
          else
           i32.const 0
          end
          if (result i32)
           local.get $0
           i32.const 73731
           i32.add
           i32.load8_u
           i32.const 115
           i32.eq
          else
           i32.const 0
          end
          select
         end
        end
       end
      end
      local.tee $0
      i32.const 0
      i32.lt_s
      br_if $folding-inner0
      global.get $build/stage/parser/poolPos
      i32.const 4096
      i32.ge_s
      if (result i32)
       i32.const 0
      else
       global.get $build/stage/parser/poolPos
       i32.const 65536
       i32.add
       local.get $0
       i32.store8
       global.get $build/stage/parser/poolPos
       i32.const 1
       i32.add
       global.set $build/stage/parser/poolPos
       i32.const 1
      end
      i32.eqz
      br_if $folding-inner2
      i32.const 1
      return
     end
     i32.const 1
     br $folding-inner3
    end
    global.get $build/stage/parser/errCode
    i32.eqz
    if
     i32.const 1
     global.set $build/stage/parser/errCode
     global.get $build/stage/parser/pos
     global.set $build/stage/parser/errOff
    end
    i32.const 0
    return
   end
   i32.const 13
  end
  local.set $0
  global.get $build/stage/parser/errCode
  i32.eqz
  if
   local.get $0
   global.set $build/stage/parser/errCode
   local.get $2
   global.set $build/stage/parser/errOff
  end
  i32.const 0
 )
 (func $build/stage/parser/parseAttributes (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  i32.const 0
  global.set $build/stage/parser/attrCount
  block $folding-inner1 (result i32)
   block $folding-inner0
    loop $while-continue|0
     loop $while-continue|01
      global.get $build/stage/parser/pos
      global.get $build/stage/parser/inputLen
      i32.lt_s
      if (result i32)
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.ge_s
       if (result i32)
        i32.const 0
       else
        global.get $build/stage/parser/pos
        i32.const 73728
        i32.add
        i32.load8_u
       end
       i32.const 255
       i32.and
       local.tee $0
       i32.const 9
       i32.eq
       local.get $0
       i32.const 32
       i32.eq
       i32.or
       local.get $0
       i32.const 10
       i32.eq
       i32.or
       local.get $0
       i32.const 13
       i32.eq
       i32.or
      else
       i32.const 0
      end
      if
       global.get $build/stage/parser/pos
       i32.const 1
       i32.add
       global.set $build/stage/parser/pos
       br $while-continue|01
      end
     end
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.ge_s
     local.tee $0
     br_if $folding-inner0
     local.get $0
     if (result i32)
      i32.const 0
     else
      global.get $build/stage/parser/pos
      i32.const 73728
      i32.add
      i32.load8_u
     end
     local.tee $0
     i32.const 62
     i32.eq
     if
      i32.const 1
      return
     end
     local.get $0
     i32.const 47
     i32.eq
     if
      i32.const 1
      return
     end
     local.get $0
     i32.const 255
     i32.and
     local.tee $1
     i32.const 95
     i32.eq
     local.set $2
     local.get $1
     i32.const 90
     i32.le_u
     local.get $1
     i32.const 65
     i32.ge_u
     i32.and
     if (result i32)
      i32.const 1
     else
      local.get $0
      i32.const 255
      i32.and
      local.tee $0
      i32.const 122
      i32.le_u
      local.get $0
      i32.const 97
      i32.ge_u
      i32.and
     end
     local.get $2
     i32.or
     i32.eqz
     br_if $folding-inner0
     i32.const 13
     global.get $build/stage/parser/attrCount
     i32.const 8
     i32.ge_s
     br_if $folding-inner1
     drop
     call $build/stage/parser/parseName
     i32.eqz
     if
      i32.const 0
      return
     end
     global.get $build/stage/parser/attrNameOff
     global.get $build/stage/parser/attrCount
     global.get $build/stage/parser/nameOff
     call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
     global.get $build/stage/parser/attrNameLen
     global.get $build/stage/parser/attrCount
     global.get $build/stage/parser/nameLen
     call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
     loop $while-continue|02
      global.get $build/stage/parser/pos
      global.get $build/stage/parser/inputLen
      i32.lt_s
      if (result i32)
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.ge_s
       if (result i32)
        i32.const 0
       else
        global.get $build/stage/parser/pos
        i32.const 73728
        i32.add
        i32.load8_u
       end
       i32.const 255
       i32.and
       local.tee $0
       i32.const 9
       i32.eq
       local.get $0
       i32.const 32
       i32.eq
       i32.or
       local.get $0
       i32.const 10
       i32.eq
       i32.or
       local.get $0
       i32.const 13
       i32.eq
       i32.or
      else
       i32.const 0
      end
      if
       global.get $build/stage/parser/pos
       i32.const 1
       i32.add
       global.set $build/stage/parser/pos
       br $while-continue|02
      end
     end
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.ge_s
     if (result i32)
      i32.const 1
     else
      global.get $build/stage/parser/pos
      global.get $build/stage/parser/inputLen
      i32.ge_s
      if (result i32)
       i32.const 0
      else
       global.get $build/stage/parser/pos
       i32.const 73728
       i32.add
       i32.load8_u
      end
      i32.const 61
      i32.ne
     end
     br_if $folding-inner0
     global.get $build/stage/parser/pos
     i32.const 1
     i32.add
     global.set $build/stage/parser/pos
     loop $while-continue|03
      global.get $build/stage/parser/pos
      global.get $build/stage/parser/inputLen
      i32.lt_s
      if (result i32)
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.ge_s
       if (result i32)
        i32.const 0
       else
        global.get $build/stage/parser/pos
        i32.const 73728
        i32.add
        i32.load8_u
       end
       i32.const 255
       i32.and
       local.tee $0
       i32.const 9
       i32.eq
       local.get $0
       i32.const 32
       i32.eq
       i32.or
       local.get $0
       i32.const 10
       i32.eq
       i32.or
       local.get $0
       i32.const 13
       i32.eq
       i32.or
      else
       i32.const 0
      end
      if
       global.get $build/stage/parser/pos
       i32.const 1
       i32.add
       global.set $build/stage/parser/pos
       br $while-continue|03
      end
     end
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.ge_s
     if (result i32)
      i32.const 1
     else
      global.get $build/stage/parser/pos
      global.get $build/stage/parser/inputLen
      i32.ge_s
      if (result i32)
       i32.const 0
      else
       global.get $build/stage/parser/pos
       i32.const 73728
       i32.add
       i32.load8_u
      end
      i32.const 34
      i32.ne
      if (result i32)
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.ge_s
       if (result i32)
        i32.const 0
       else
        global.get $build/stage/parser/pos
        i32.const 73728
        i32.add
        i32.load8_u
       end
       i32.const 39
       i32.ne
      else
       i32.const 0
      end
     end
     br_if $folding-inner0
     block $__inlined_func$build/stage/parser/parseAttrValue$777 (result i32)
      global.get $build/stage/parser/pos
      global.get $build/stage/parser/inputLen
      i32.ge_s
      if (result i32)
       i32.const 0
      else
       global.get $build/stage/parser/pos
       i32.const 73728
       i32.add
       i32.load8_u
      end
      local.tee $0
      i32.const 39
      i32.ne
      local.get $0
      i32.const 34
      i32.ne
      i32.and
      if
       global.get $build/stage/parser/errCode
       i32.eqz
       if
        i32.const 1
        global.set $build/stage/parser/errCode
        global.get $build/stage/parser/pos
        global.set $build/stage/parser/errOff
       end
       i32.const 0
       br $__inlined_func$build/stage/parser/parseAttrValue$777
      end
      global.get $build/stage/parser/pos
      i32.const 1
      i32.add
      global.set $build/stage/parser/pos
      global.get $build/stage/parser/poolPos
      local.set $1
      loop $while-continue|04
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.lt_s
       if
        local.get $0
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.ge_s
        if (result i32)
         i32.const 0
        else
         global.get $build/stage/parser/pos
         i32.const 73728
         i32.add
         i32.load8_u
        end
        local.tee $2
        i32.eq
        if
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         global.set $build/stage/parser/pos
         local.get $1
         global.set $build/stage/parser/valOff
         global.get $build/stage/parser/poolPos
         local.get $1
         i32.sub
         global.set $build/stage/parser/valLen
         i32.const 1
         br $__inlined_func$build/stage/parser/parseAttrValue$777
        end
        local.get $2
        i32.const 60
        i32.eq
        if
         global.get $build/stage/parser/errCode
         i32.eqz
         if
          i32.const 1
          global.set $build/stage/parser/errCode
          global.get $build/stage/parser/pos
          global.set $build/stage/parser/errOff
         end
         i32.const 0
         br $__inlined_func$build/stage/parser/parseAttrValue$777
        end
        local.get $2
        i32.const 38
        i32.eq
        if
         i32.const 0
         call $build/stage/parser/decodeEntity
         i32.eqz
         br_if $__inlined_func$build/stage/parser/parseAttrValue$777
         drop
        else
         global.get $build/stage/parser/poolPos
         i32.const 4096
         i32.ge_s
         if (result i32)
          i32.const 0
         else
          global.get $build/stage/parser/poolPos
          i32.const 65536
          i32.add
          local.get $2
          i32.store8
          global.get $build/stage/parser/poolPos
          i32.const 1
          i32.add
          global.set $build/stage/parser/poolPos
          i32.const 1
         end
         i32.eqz
         if
          global.get $build/stage/parser/errCode
          i32.eqz
          if
           i32.const 13
           global.set $build/stage/parser/errCode
           global.get $build/stage/parser/pos
           global.set $build/stage/parser/errOff
          end
          i32.const 0
          br $__inlined_func$build/stage/parser/parseAttrValue$777
         end
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         global.set $build/stage/parser/pos
        end
        br $while-continue|04
       end
      end
      global.get $build/stage/parser/errCode
      i32.eqz
      if
       i32.const 1
       global.set $build/stage/parser/errCode
       global.get $build/stage/parser/pos
       global.set $build/stage/parser/errOff
      end
      i32.const 0
     end
     if
      global.get $build/stage/parser/attrValOff
      global.get $build/stage/parser/attrCount
      global.get $build/stage/parser/valOff
      call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
      global.get $build/stage/parser/attrValLen
      global.get $build/stage/parser/attrCount
      global.get $build/stage/parser/valLen
      call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
      global.get $build/stage/parser/attrCount
      i32.const 1
      i32.add
      global.set $build/stage/parser/attrCount
      br $while-continue|0
     end
    end
    i32.const 0
    return
   end
   i32.const 1
  end
  local.set $0
  global.get $build/stage/parser/errCode
  i32.eqz
  if
   local.get $0
   global.set $build/stage/parser/errCode
   global.get $build/stage/parser/pos
   global.set $build/stage/parser/errOff
  end
  i32.const 0
 )
 (func $build/stage/parser/openElement (result i32)
  (local $0 i32)
  global.get $build/stage/parser/pos
  local.set $0
  block $folding-inner2
   block $folding-inner1
    global.get $build/stage/parser/pos
    global.get $build/stage/parser/inputLen
    i32.ge_s
    if (result i32)
     i32.const 1
    else
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.ge_s
     if (result i32)
      i32.const 0
     else
      global.get $build/stage/parser/pos
      i32.const 73728
      i32.add
      i32.load8_u
     end
     i32.const 60
     i32.ne
    end
    br_if $folding-inner2
    global.get $build/stage/parser/pos
    i32.const 1
    i32.add
    global.set $build/stage/parser/pos
    global.get $build/stage/parser/pos
    global.get $build/stage/parser/inputLen
    i32.lt_s
    if (result i32)
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.ge_s
     if (result i32)
      i32.const 0
     else
      global.get $build/stage/parser/pos
      i32.const 73728
      i32.add
      i32.load8_u
     end
     i32.const 47
     i32.eq
    else
     i32.const 0
    end
    br_if $folding-inner1
    global.get $build/stage/parser/pos
    global.get $build/stage/parser/inputLen
    i32.lt_s
    if (result i32)
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.ge_s
     if (result i32)
      i32.const 0
     else
      global.get $build/stage/parser/pos
      i32.const 73728
      i32.add
      i32.load8_u
     end
     i32.const 33
     i32.eq
    else
     i32.const 0
    end
    br_if $folding-inner1
    global.get $build/stage/parser/pos
    global.get $build/stage/parser/inputLen
    i32.lt_s
    if (result i32)
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.ge_s
     if (result i32)
      i32.const 0
     else
      global.get $build/stage/parser/pos
      i32.const 73728
      i32.add
      i32.load8_u
     end
     i32.const 63
     i32.eq
    else
     i32.const 0
    end
    br_if $folding-inner1
    call $build/stage/parser/parseName
    i32.eqz
    if
     i32.const 0
     return
    end
    global.get $build/stage/parser/nameOff
    global.set $build/stage/parser/tagOff
    global.get $build/stage/parser/nameLen
    global.set $build/stage/parser/tagLen
    call $build/stage/parser/parseAttributes
    i32.eqz
    if
     i32.const 0
     return
    end
    global.get $build/stage/parser/pos
    global.get $build/stage/parser/inputLen
    i32.ge_s
    local.tee $0
    br_if $folding-inner2
    local.get $0
    if (result i32)
     i32.const 0
    else
     global.get $build/stage/parser/pos
     i32.const 73728
     i32.add
     i32.load8_u
    end
    i32.const 47
    i32.eq
    if
     global.get $build/stage/parser/pos
     i32.const 1
     i32.add
     global.set $build/stage/parser/pos
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.ge_s
     if (result i32)
      i32.const 1
     else
      global.get $build/stage/parser/pos
      global.get $build/stage/parser/inputLen
      i32.ge_s
      if (result i32)
       i32.const 0
      else
       global.get $build/stage/parser/pos
       i32.const 73728
       i32.add
       i32.load8_u
      end
      i32.const 62
      i32.ne
     end
     br_if $folding-inner2
     global.get $build/stage/parser/pos
     i32.const 1
     i32.add
     global.set $build/stage/parser/pos
     i32.const 2
     return
    end
    global.get $build/stage/parser/pos
    global.get $build/stage/parser/inputLen
    i32.ge_s
    if (result i32)
     i32.const 0
    else
     global.get $build/stage/parser/pos
     i32.const 73728
     i32.add
     i32.load8_u
    end
    i32.const 62
    i32.eq
    if
     global.get $build/stage/parser/pos
     i32.const 1
     i32.add
     global.set $build/stage/parser/pos
     i32.const 1
     return
    end
    br $folding-inner2
   end
   global.get $build/stage/parser/errCode
   i32.eqz
   if
    i32.const 1
    global.set $build/stage/parser/errCode
    local.get $0
    global.set $build/stage/parser/errOff
   end
   i32.const 0
   return
  end
  global.get $build/stage/parser/errCode
  i32.eqz
  if
   i32.const 1
   global.set $build/stage/parser/errCode
   global.get $build/stage/parser/pos
   global.set $build/stage/parser/errOff
  end
  i32.const 0
 )
 (func $~lib/array/Array<i32>#__get (param $0 i32) (param $1 i32) (result i32)
  local.get $1
  local.get $0
  i32.load offset=12
  i32.ge_u
  if
   i32.const 1280
   i32.const 1232
   i32.const 114
   i32.const 42
   call $~lib/builtins/abort
   unreachable
  end
  local.get $0
  i32.load offset=4
  local.get $1
  i32.const 2
  i32.shl
  i32.add
  i32.load
 )
 (func $build/stage/parser/findAttr (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  loop $for-loop|0
   local.get $2
   global.get $build/stage/parser/attrCount
   i32.lt_s
   if
    block $__inlined_func$build/stage/parser/sliceEqStr$3 (result i32)
     global.get $build/stage/parser/attrNameOff
     local.get $2
     call $~lib/array/Array<i32>#__get
     local.set $4
     i32.const 0
     local.set $1
     i32.const 0
     global.get $build/stage/parser/attrNameLen
     local.get $2
     call $~lib/array/Array<i32>#__get
     local.tee $3
     local.get $0
     i32.const 20
     i32.sub
     i32.load offset=16
     i32.const 1
     i32.shr_u
     i32.ne
     br_if $__inlined_func$build/stage/parser/sliceEqStr$3
     drop
     loop $for-loop|00
      local.get $1
      local.get $3
      i32.lt_s
      if
       i32.const 0
       local.get $4
       i32.const 65536
       i32.add
       local.get $1
       i32.add
       i32.load8_u
       local.get $1
       local.get $0
       i32.const 20
       i32.sub
       i32.load offset=16
       i32.const 1
       i32.shr_u
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $0
        local.get $1
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
       end
       i32.const 255
       i32.and
       i32.ne
       br_if $__inlined_func$build/stage/parser/sliceEqStr$3
       drop
       local.get $1
       i32.const 1
       i32.add
       local.set $1
       br $for-loop|00
      end
     end
     i32.const 1
    end
    if
     local.get $2
     return
    end
    local.get $2
    i32.const 1
    i32.add
    local.set $2
    br $for-loop|0
   end
  end
  i32.const -1
 )
 (func $build/stage/parser/skipComment (result i32)
  (local $0 i32)
  block $folding-inner0
   global.get $build/stage/parser/inputLen
   global.get $build/stage/parser/pos
   i32.const 3
   i32.add
   i32.le_s
   br_if $folding-inner0
   global.get $build/stage/parser/pos
   i32.const 73729
   i32.add
   i32.load8_u
   i32.const 33
   i32.ne
   if (result i32)
    i32.const 1
   else
    global.get $build/stage/parser/pos
    i32.const 73730
    i32.add
    i32.load8_u
    i32.const 45
    i32.ne
   end
   if (result i32)
    i32.const 1
   else
    global.get $build/stage/parser/pos
    i32.const 73731
    i32.add
    i32.load8_u
    i32.const 45
    i32.ne
   end
   br_if $folding-inner0
   global.get $build/stage/parser/pos
   i32.const 4
   i32.add
   global.set $build/stage/parser/pos
   loop $while-continue|0
    global.get $build/stage/parser/inputLen
    global.get $build/stage/parser/pos
    i32.const 2
    i32.add
    i32.gt_s
    if
     global.get $build/stage/parser/pos
     i32.const 73728
     i32.add
     i32.load8_u
     i32.const 45
     i32.eq
     if (result i32)
      global.get $build/stage/parser/pos
      i32.const 73729
      i32.add
      i32.load8_u
      i32.const 45
      i32.eq
     else
      i32.const 0
     end
     if (result i32)
      global.get $build/stage/parser/pos
      i32.const 73730
      i32.add
      i32.load8_u
      i32.const 62
      i32.eq
     else
      i32.const 0
     end
     if
      global.get $build/stage/parser/pos
      i32.const 3
      i32.add
      global.set $build/stage/parser/pos
      i32.const 1
      return
     end
     global.get $build/stage/parser/pos
     i32.const 1
     i32.add
     global.set $build/stage/parser/pos
     br $while-continue|0
    end
   end
   global.get $build/stage/parser/errCode
   i32.eqz
   if
    i32.const 1
    global.set $build/stage/parser/errCode
    global.get $build/stage/parser/pos
    global.set $build/stage/parser/errOff
   end
   i32.const 0
   return
  end
  global.get $build/stage/parser/errCode
  i32.eqz
  if
   i32.const 1
   global.set $build/stage/parser/errCode
   global.get $build/stage/parser/pos
   global.set $build/stage/parser/errOff
  end
  i32.const 0
 )
 (func $build/stage/parser/requireAttr (param $0 i32) (result i32)
  block $folding-inner0
   local.get $0
   call $build/stage/parser/findAttr
   local.tee $0
   i32.const 0
   i32.lt_s
   br_if $folding-inner0
   global.get $build/stage/parser/attrValOff
   local.get $0
   call $~lib/array/Array<i32>#__get
   global.set $build/stage/parser/valOff
   global.get $build/stage/parser/attrValLen
   local.get $0
   call $~lib/array/Array<i32>#__get
   global.set $build/stage/parser/valLen
   global.get $build/stage/parser/valLen
   i32.eqz
   br_if $folding-inner0
   i32.const 1
   return
  end
  global.get $build/stage/parser/errCode
  i32.eqz
  if
   i32.const 5
   global.set $build/stage/parser/errCode
   global.get $build/stage/parser/pos
   global.set $build/stage/parser/errOff
  end
  i32.const 0
 )
 (func $build/stage/parser/expectClose (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  global.get $build/stage/parser/pos
  local.set $2
  block $folding-inner1
   block $folding-inner0
    global.get $build/stage/parser/inputLen
    global.get $build/stage/parser/pos
    i32.const 1
    i32.add
    i32.le_s
    if (result i32)
     i32.const 1
    else
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.ge_s
     if (result i32)
      i32.const 0
     else
      global.get $build/stage/parser/pos
      i32.const 73728
      i32.add
      i32.load8_u
     end
     i32.const 60
     i32.ne
    end
    if (result i32)
     i32.const 1
    else
     global.get $build/stage/parser/pos
     i32.const 1
     i32.add
     local.tee $3
     global.get $build/stage/parser/inputLen
     i32.ge_s
     if (result i32)
      i32.const 0
     else
      local.get $3
      i32.const 73728
      i32.add
      i32.load8_u
     end
     i32.const 47
     i32.ne
    end
    br_if $folding-inner0
    global.get $build/stage/parser/pos
    i32.const 2
    i32.add
    global.set $build/stage/parser/pos
    call $build/stage/parser/parseName
    i32.eqz
    if
     i32.const 0
     return
    end
    block $__inlined_func$build/stage/parser/sliceEqStr$4 (result i32)
     i32.const 0
     global.get $build/stage/parser/nameLen
     local.tee $3
     local.get $0
     i32.const 20
     i32.sub
     i32.load offset=16
     i32.const 1
     i32.shr_u
     i32.ne
     br_if $__inlined_func$build/stage/parser/sliceEqStr$4
     drop
     global.get $build/stage/parser/nameOff
     local.set $4
     loop $for-loop|0
      local.get $1
      local.get $3
      i32.lt_s
      if
       i32.const 0
       local.get $4
       i32.const 65536
       i32.add
       local.get $1
       i32.add
       i32.load8_u
       local.get $1
       local.get $0
       i32.const 20
       i32.sub
       i32.load offset=16
       i32.const 1
       i32.shr_u
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $0
        local.get $1
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
       end
       i32.const 255
       i32.and
       i32.ne
       br_if $__inlined_func$build/stage/parser/sliceEqStr$4
       drop
       local.get $1
       i32.const 1
       i32.add
       local.set $1
       br $for-loop|0
      end
     end
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner1
    loop $while-continue|0
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.lt_s
     if (result i32)
      global.get $build/stage/parser/pos
      global.get $build/stage/parser/inputLen
      i32.ge_s
      if (result i32)
       i32.const 0
      else
       global.get $build/stage/parser/pos
       i32.const 73728
       i32.add
       i32.load8_u
      end
      i32.const 255
      i32.and
      local.tee $0
      i32.const 9
      i32.eq
      local.get $0
      i32.const 32
      i32.eq
      i32.or
      local.get $0
      i32.const 10
      i32.eq
      i32.or
      local.get $0
      i32.const 13
      i32.eq
      i32.or
     else
      i32.const 0
     end
     if
      global.get $build/stage/parser/pos
      i32.const 1
      i32.add
      global.set $build/stage/parser/pos
      br $while-continue|0
     end
    end
    global.get $build/stage/parser/pos
    global.get $build/stage/parser/inputLen
    i32.ge_s
    if (result i32)
     i32.const 1
    else
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.ge_s
     if (result i32)
      i32.const 0
     else
      global.get $build/stage/parser/pos
      i32.const 73728
      i32.add
      i32.load8_u
     end
     i32.const 62
     i32.ne
    end
    br_if $folding-inner0
    global.get $build/stage/parser/pos
    i32.const 1
    i32.add
    global.set $build/stage/parser/pos
    i32.const 1
    return
   end
   global.get $build/stage/parser/pos
   local.set $2
  end
  global.get $build/stage/parser/errCode
  i32.eqz
  if
   i32.const 1
   global.set $build/stage/parser/errCode
   local.get $2
   global.set $build/stage/parser/errOff
  end
  i32.const 0
 )
 (func $build/stage/parser/parseText (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  global.get $build/stage/parser/poolPos
  local.set $0
  loop $while-continue|0
   global.get $build/stage/parser/pos
   global.get $build/stage/parser/inputLen
   i32.lt_s
   if
    global.get $build/stage/parser/pos
    global.get $build/stage/parser/inputLen
    i32.ge_s
    if (result i32)
     i32.const 0
    else
     global.get $build/stage/parser/pos
     i32.const 73728
     i32.add
     i32.load8_u
    end
    local.tee $1
    i32.const 60
    i32.ne
    if
     local.get $1
     i32.const 38
     i32.eq
     if
      call $build/stage/parser/decodeEntity
      i32.eqz
      if
       i32.const 0
       return
      end
     else
      global.get $build/stage/parser/poolPos
      i32.const 4096
      i32.ge_s
      if (result i32)
       i32.const 0
      else
       global.get $build/stage/parser/poolPos
       i32.const 65536
       i32.add
       local.get $1
       i32.store8
       global.get $build/stage/parser/poolPos
       i32.const 1
       i32.add
       global.set $build/stage/parser/poolPos
       i32.const 1
      end
      i32.eqz
      if
       global.get $build/stage/parser/errCode
       i32.eqz
       if
        i32.const 13
        global.set $build/stage/parser/errCode
        global.get $build/stage/parser/pos
        global.set $build/stage/parser/errOff
       end
       i32.const 0
       return
      end
      global.get $build/stage/parser/pos
      i32.const 1
      i32.add
      global.set $build/stage/parser/pos
     end
     br $while-continue|0
    end
   end
  end
  global.get $build/stage/parser/poolPos
  local.set $1
  loop $while-continue|1
   local.get $0
   local.get $1
   i32.lt_s
   if (result i32)
    local.get $0
    i32.const 65536
    i32.add
    i32.load8_u
    local.tee $2
    i32.const 9
    i32.eq
    local.get $2
    i32.const 32
    i32.eq
    i32.or
    local.get $2
    i32.const 10
    i32.eq
    i32.or
    local.get $2
    i32.const 13
    i32.eq
    i32.or
   else
    i32.const 0
   end
   if
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $while-continue|1
   end
  end
  loop $while-continue|2
   local.get $0
   local.get $1
   i32.lt_s
   if (result i32)
    local.get $1
    i32.const 65535
    i32.add
    i32.load8_u
    local.tee $2
    i32.const 9
    i32.eq
    local.get $2
    i32.const 32
    i32.eq
    i32.or
    local.get $2
    i32.const 10
    i32.eq
    i32.or
    local.get $2
    i32.const 13
    i32.eq
    i32.or
   else
    i32.const 0
   end
   if
    local.get $1
    i32.const 1
    i32.sub
    local.set $1
    br $while-continue|2
   end
  end
  local.get $0
  global.set $build/stage/parser/valOff
  local.get $1
  local.get $0
  i32.sub
  global.set $build/stage/parser/valLen
  i32.const 1
 )
 (func $~lib/string/String.__eq (param $0 i32) (param $1 i32) (result i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  local.get $0
  local.get $1
  i32.eq
  if
   i32.const 1
   return
  end
  local.get $1
  i32.eqz
  local.get $0
  i32.eqz
  i32.or
  if
   i32.const 0
   return
  end
  local.get $0
  i32.const 20
  i32.sub
  i32.load offset=16
  i32.const 1
  i32.shr_u
  local.tee $3
  local.get $1
  i32.const 20
  i32.sub
  i32.load offset=16
  i32.const 1
  i32.shr_u
  i32.ne
  if
   i32.const 0
   return
  end
  local.get $0
  local.set $2
  local.get $3
  local.tee $0
  i32.const 4
  i32.ge_u
  if (result i32)
   local.get $2
   i32.const 7
   i32.and
   local.get $1
   i32.const 7
   i32.and
   i32.or
  else
   i32.const 1
  end
  i32.eqz
  if
   loop $do-loop|0
    local.get $2
    i64.load
    local.get $1
    i64.load
    i64.eq
    if
     local.get $2
     i32.const 8
     i32.add
     local.set $2
     local.get $1
     i32.const 8
     i32.add
     local.set $1
     local.get $0
     i32.const 4
     i32.sub
     local.tee $0
     i32.const 4
     i32.ge_u
     br_if $do-loop|0
    end
   end
  end
  block $__inlined_func$~lib/util/string/compareImpl$217
   loop $while-continue|1
    local.get $0
    local.tee $3
    i32.const 1
    i32.sub
    local.set $0
    local.get $3
    if
     local.get $2
     i32.load16_u
     local.tee $5
     local.get $1
     i32.load16_u
     local.tee $4
     i32.sub
     local.set $3
     local.get $4
     local.get $5
     i32.ne
     br_if $__inlined_func$~lib/util/string/compareImpl$217
     local.get $2
     i32.const 2
     i32.add
     local.set $2
     local.get $1
     i32.const 2
     i32.add
     local.set $1
     br $while-continue|1
    end
   end
   i32.const 0
   local.set $3
  end
  local.get $3
  i32.eqz
 )
 (func $build/stage/parser/parseLimits (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i64)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  (local $10 i32)
  (local $11 i64)
  (local $12 i64)
  (local $13 i32)
  (local $14 i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=8
  local.set $3
  block $folding-inner3
   block $folding-inner2 (result i32)
    block $folding-inner1
     block $folding-inner0
      loop $while-continue|0
       block $while-break|0
        loop $while-continue|01
         global.get $build/stage/parser/pos
         global.get $build/stage/parser/inputLen
         i32.lt_s
         if (result i32)
          global.get $build/stage/parser/pos
          global.get $build/stage/parser/inputLen
          i32.ge_s
          if (result i32)
           i32.const 0
          else
           global.get $build/stage/parser/pos
           i32.const 73728
           i32.add
           i32.load8_u
          end
          i32.const 255
          i32.and
          local.tee $0
          i32.const 9
          i32.eq
          local.get $0
          i32.const 32
          i32.eq
          i32.or
          local.get $0
          i32.const 10
          i32.eq
          i32.or
          local.get $0
          i32.const 13
          i32.eq
          i32.or
         else
          i32.const 0
         end
         if
          global.get $build/stage/parser/pos
          i32.const 1
          i32.add
          global.set $build/stage/parser/pos
          br $while-continue|01
         end
        end
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.ge_s
        local.tee $0
        br_if $folding-inner0
        local.get $0
        if (result i32)
         i32.const 0
        else
         global.get $build/stage/parser/pos
         i32.const 73728
         i32.add
         i32.load8_u
        end
        i32.const 60
        i32.eq
        if (result i32)
         global.get $build/stage/parser/inputLen
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         i32.gt_s
        else
         i32.const 0
        end
        if (result i32)
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         local.tee $0
         global.get $build/stage/parser/inputLen
         i32.ge_s
         if (result i32)
          i32.const 0
         else
          local.get $0
          i32.const 73728
          i32.add
          i32.load8_u
         end
         i32.const 47
         i32.eq
        else
         i32.const 0
        end
        if
         i32.const 1840
         call $build/stage/parser/expectClose
         i32.eqz
         br_if $folding-inner3
         br $while-break|0
        end
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.ge_s
        if (result i32)
         i32.const 0
        else
         global.get $build/stage/parser/pos
         i32.const 73728
         i32.add
         i32.load8_u
        end
        i32.const 60
        i32.eq
        if (result i32)
         global.get $build/stage/parser/inputLen
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         i32.gt_s
        else
         i32.const 0
        end
        if (result i32)
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         local.tee $0
         global.get $build/stage/parser/inputLen
         i32.ge_s
         if (result i32)
          i32.const 0
         else
          local.get $0
          i32.const 73728
          i32.add
          i32.load8_u
         end
         i32.const 33
         i32.eq
        else
         i32.const 0
        end
        if
         call $build/stage/parser/skipComment
         i32.eqz
         br_if $folding-inner3
         br $while-continue|0
        end
        call $build/stage/parser/openElement
        local.tee $0
        i32.eqz
        br_if $folding-inner3
        local.get $0
        i32.const 2
        i32.eq
        br_if $folding-inner0
        block $__inlined_func$build/stage/parser/sliceEqStr$5 (result i32)
         i32.const 0
         local.set $0
         i32.const 0
         global.get $build/stage/parser/tagLen
         local.tee $1
         i32.const 1900
         i32.load
         i32.const 1
         i32.shr_u
         i32.ne
         br_if $__inlined_func$build/stage/parser/sliceEqStr$5
         drop
         global.get $build/stage/parser/tagOff
         local.set $2
         loop $for-loop|0
          local.get $0
          local.get $1
          i32.lt_s
          if
           i32.const 0
           local.get $2
           i32.const 65536
           i32.add
           local.get $0
           i32.add
           i32.load8_u
           local.get $0
           i32.const 1900
           i32.load
           i32.const 1
           i32.shr_u
           i32.ge_u
           if (result i32)
            i32.const -1
           else
            local.get $0
            i32.const 1
            i32.shl
            i32.const 1904
            i32.add
            i32.load16_u
           end
           i32.const 255
           i32.and
           i32.ne
           br_if $__inlined_func$build/stage/parser/sliceEqStr$5
           drop
           local.get $0
           i32.const 1
           i32.add
           local.set $0
           br $for-loop|0
          end
         end
         i32.const 1
        end
        if
         i32.const 1904
         local.set $1
         local.get $5
         br_if $folding-inner0
         i32.const 1
         local.set $5
        else
         block $__inlined_func$build/stage/parser/sliceEqStr$6 (result i32)
          i32.const 0
          local.set $0
          i32.const 0
          global.get $build/stage/parser/tagLen
          local.tee $1
          i32.const 1948
          i32.load
          i32.const 1
          i32.shr_u
          i32.ne
          br_if $__inlined_func$build/stage/parser/sliceEqStr$6
          drop
          global.get $build/stage/parser/tagOff
          local.set $2
          loop $for-loop|00
           local.get $0
           local.get $1
           i32.lt_s
           if
            i32.const 0
            local.get $2
            i32.const 65536
            i32.add
            local.get $0
            i32.add
            i32.load8_u
            local.get $0
            i32.const 1948
            i32.load
            i32.const 1
            i32.shr_u
            i32.ge_u
            if (result i32)
             i32.const -1
            else
             local.get $0
             i32.const 1
             i32.shl
             i32.const 1952
             i32.add
             i32.load16_u
            end
            i32.const 255
            i32.and
            i32.ne
            br_if $__inlined_func$build/stage/parser/sliceEqStr$6
            drop
            local.get $0
            i32.const 1
            i32.add
            local.set $0
            br $for-loop|00
           end
          end
          i32.const 1
         end
         if
          i32.const 1952
          local.set $1
          local.get $6
          br_if $folding-inner0
          i32.const 1
          local.set $6
         else
          block $__inlined_func$build/stage/parser/sliceEqStr$7 (result i32)
           i32.const 0
           local.set $0
           i32.const 0
           global.get $build/stage/parser/tagLen
           local.tee $1
           i32.const 1996
           i32.load
           i32.const 1
           i32.shr_u
           i32.ne
           br_if $__inlined_func$build/stage/parser/sliceEqStr$7
           drop
           global.get $build/stage/parser/tagOff
           local.set $2
           loop $for-loop|01
            local.get $0
            local.get $1
            i32.lt_s
            if
             i32.const 0
             local.get $2
             i32.const 65536
             i32.add
             local.get $0
             i32.add
             i32.load8_u
             local.get $0
             i32.const 1996
             i32.load
             i32.const 1
             i32.shr_u
             i32.ge_u
             if (result i32)
              i32.const -1
             else
              local.get $0
              i32.const 1
              i32.shl
              i32.const 2000
              i32.add
              i32.load16_u
             end
             i32.const 255
             i32.and
             i32.ne
             br_if $__inlined_func$build/stage/parser/sliceEqStr$7
             drop
             local.get $0
             i32.const 1
             i32.add
             local.set $0
             br $for-loop|01
            end
           end
           i32.const 1
          end
          if
           i32.const 2000
           local.set $1
           local.get $7
           br_if $folding-inner0
           i32.const 1
           local.set $7
          else
           block $__inlined_func$build/stage/parser/sliceEqStr$8 (result i32)
            i32.const 0
            local.set $0
            i32.const 0
            global.get $build/stage/parser/tagLen
            local.tee $1
            i32.const 2060
            i32.load
            i32.const 1
            i32.shr_u
            i32.ne
            br_if $__inlined_func$build/stage/parser/sliceEqStr$8
            drop
            global.get $build/stage/parser/tagOff
            local.set $2
            loop $for-loop|02
             local.get $0
             local.get $1
             i32.lt_s
             if
              i32.const 0
              local.get $2
              i32.const 65536
              i32.add
              local.get $0
              i32.add
              i32.load8_u
              local.get $0
              i32.const 2060
              i32.load
              i32.const 1
              i32.shr_u
              i32.ge_u
              if (result i32)
               i32.const -1
              else
               local.get $0
               i32.const 1
               i32.shl
               i32.const 2064
               i32.add
               i32.load16_u
              end
              i32.const 255
              i32.and
              i32.ne
              br_if $__inlined_func$build/stage/parser/sliceEqStr$8
              drop
              local.get $0
              i32.const 1
              i32.add
              local.set $0
              br $for-loop|02
             end
            end
            i32.const 1
           end
           if
            i32.const 2064
            local.set $1
            local.get $9
            br_if $folding-inner0
            i32.const 1
            local.set $9
           else
            i32.const 14
            block $__inlined_func$build/stage/parser/sliceEqStr$9 (result i32)
             i32.const 0
             local.set $0
             i32.const 0
             global.get $build/stage/parser/tagLen
             local.tee $1
             i32.const 2108
             i32.load
             i32.const 1
             i32.shr_u
             i32.ne
             br_if $__inlined_func$build/stage/parser/sliceEqStr$9
             drop
             global.get $build/stage/parser/tagOff
             local.set $2
             loop $for-loop|03
              local.get $0
              local.get $1
              i32.lt_s
              if
               i32.const 0
               local.get $2
               i32.const 65536
               i32.add
               local.get $0
               i32.add
               i32.load8_u
               local.get $0
               i32.const 2108
               i32.load
               i32.const 1
               i32.shr_u
               i32.ge_u
               if (result i32)
                i32.const -1
               else
                local.get $0
                i32.const 1
                i32.shl
                i32.const 2112
                i32.add
                i32.load16_u
               end
               i32.const 255
               i32.and
               i32.ne
               br_if $__inlined_func$build/stage/parser/sliceEqStr$9
               drop
               local.get $0
               i32.const 1
               i32.add
               local.set $0
               br $for-loop|03
              end
             end
             i32.const 1
            end
            i32.eqz
            br_if $folding-inner2
            drop
            i32.const 2112
            local.set $1
            local.get $10
            br_if $folding-inner0
            i32.const 1
            local.set $10
           end
          end
         end
        end
        call $build/stage/parser/parseText
        i32.eqz
        br_if $folding-inner3
        block $__inlined_func$build/stage/parser/parseIntSlice$784 (result i32)
         global.get $build/stage/parser/valLen
         local.tee $13
         i32.eqz
         if
          global.get $build/stage/parser/errCode
          i32.eqz
          if
           i32.const 6
           global.set $build/stage/parser/errCode
           global.get $build/stage/parser/pos
           global.set $build/stage/parser/errOff
          end
          i32.const -1
          br $__inlined_func$build/stage/parser/parseIntSlice$784
         end
         i32.const 0
         local.set $0
         i32.const 0
         local.set $2
         global.get $build/stage/parser/valOff
         local.tee $14
         i32.const 65536
         i32.add
         i32.load8_u
         i32.const 45
         i32.eq
         if
          i32.const 1
          local.set $2
          i32.const 1
          local.set $0
          local.get $13
          i32.const 1
          i32.eq
          if
           global.get $build/stage/parser/errCode
           i32.eqz
           if
            i32.const 6
            global.set $build/stage/parser/errCode
            global.get $build/stage/parser/pos
            global.set $build/stage/parser/errOff
           end
           i32.const -1
           br $__inlined_func$build/stage/parser/parseIntSlice$784
          end
         end
         i64.const 2147483648
         i64.const 2147483647
         local.get $2
         select
         local.set $11
         i64.const 0
         local.set $4
         loop $while-continue|02
          local.get $0
          local.get $13
          i32.lt_s
          if
           local.get $14
           i32.const 65536
           i32.add
           local.get $0
           i32.add
           i32.load8_u
           local.tee $8
           i32.const 57
           i32.le_u
           local.get $8
           i32.const 48
           i32.ge_u
           i32.and
           i32.eqz
           if
            global.get $build/stage/parser/errCode
            i32.eqz
            if
             i32.const 6
             global.set $build/stage/parser/errCode
             global.get $build/stage/parser/pos
             global.set $build/stage/parser/errOff
            end
            i32.const -1
            br $__inlined_func$build/stage/parser/parseIntSlice$784
           end
           local.get $4
           local.get $11
           local.get $8
           i32.const 48
           i32.sub
           i32.const 255
           i32.and
           i64.extend_i32_u
           local.tee $12
           i64.sub
           i64.const 10
           i64.div_s
           i64.gt_s
           if
            global.get $build/stage/parser/errCode
            i32.eqz
            if
             i32.const 23
             global.set $build/stage/parser/errCode
             global.get $build/stage/parser/pos
             global.set $build/stage/parser/errOff
            end
            i32.const -1
            br $__inlined_func$build/stage/parser/parseIntSlice$784
           end
           local.get $4
           i64.const 10
           i64.mul
           local.get $12
           i64.add
           local.set $4
           local.get $0
           i32.const 1
           i32.add
           local.set $0
           br $while-continue|02
          end
         end
         local.get $2
         if
          i32.const 0
          local.get $4
          i64.eqz
          br_if $__inlined_func$build/stage/parser/parseIntSlice$784
          drop
          global.get $build/stage/parser/errCode
          i32.eqz
          if
           i32.const 7
           global.set $build/stage/parser/errCode
           global.get $build/stage/parser/pos
           global.set $build/stage/parser/errOff
          end
          i32.const -1
          br $__inlined_func$build/stage/parser/parseIntSlice$784
         end
         local.get $4
         i32.wrap_i64
        end
        local.set $0
        global.get $build/stage/parser/errCode
        br_if $folding-inner3
        local.get $1
        i32.const 1904
        call $~lib/string/String.__eq
        if
         local.get $3
         local.get $0
         i32.store
        else
         local.get $1
         i32.const 1952
         call $~lib/string/String.__eq
         if
          local.get $3
          local.get $0
          i32.store offset=4
         else
          local.get $1
          i32.const 2000
          call $~lib/string/String.__eq
          if
           local.get $3
           local.get $0
           i32.store offset=8
          else
           local.get $1
           i32.const 2064
           call $~lib/string/String.__eq
           if
            local.get $3
            local.get $0
            i32.store offset=12
           else
            local.get $3
            local.get $0
            i32.store offset=16
           end
          end
         end
        end
        local.get $1
        call $build/stage/parser/expectClose
        br_if $while-continue|0
        br $folding-inner3
       end
      end
      local.get $5
      i32.eqz
      br_if $folding-inner1
      local.get $6
      i32.eqz
      br_if $folding-inner1
      local.get $7
      i32.eqz
      br_if $folding-inner1
      i32.const 1
      return
     end
     i32.const 1
     br $folding-inner2
    end
    i32.const 4
   end
   local.set $0
   global.get $build/stage/parser/errCode
   i32.eqz
   if
    local.get $0
    global.set $build/stage/parser/errCode
    global.get $build/stage/parser/pos
    global.set $build/stage/parser/errOff
   end
  end
  i32.const 0
 )
 (func $build/stage/parser/optionalAttr (param $0 i32) (result i32)
  local.get $0
  call $build/stage/parser/findAttr
  local.tee $0
  i32.const 0
  i32.lt_s
  if
   i32.const 0
   return
  end
  global.get $build/stage/parser/attrValOff
  local.get $0
  call $~lib/array/Array<i32>#__get
  global.set $build/stage/parser/valOff
  global.get $build/stage/parser/attrValLen
  local.get $0
  call $~lib/array/Array<i32>#__get
  global.set $build/stage/parser/valLen
  i32.const 1
 )
 (func $build/stage/parser/parseConstitution (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  local.set $1
  block $folding-inner0
   loop $while-continue|0
    block $while-break|0
     loop $while-continue|01
      global.get $build/stage/parser/pos
      global.get $build/stage/parser/inputLen
      i32.lt_s
      if (result i32)
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.ge_s
       if (result i32)
        i32.const 0
       else
        global.get $build/stage/parser/pos
        i32.const 73728
        i32.add
        i32.load8_u
       end
       i32.const 255
       i32.and
       local.tee $0
       i32.const 9
       i32.eq
       local.get $0
       i32.const 32
       i32.eq
       i32.or
       local.get $0
       i32.const 10
       i32.eq
       i32.or
       local.get $0
       i32.const 13
       i32.eq
       i32.or
      else
       i32.const 0
      end
      if
       global.get $build/stage/parser/pos
       i32.const 1
       i32.add
       global.set $build/stage/parser/pos
       br $while-continue|01
      end
     end
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.ge_s
     if
      i32.const 1
      local.set $0
      br $folding-inner0
     end
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.ge_s
     if (result i32)
      i32.const 0
     else
      global.get $build/stage/parser/pos
      i32.const 73728
      i32.add
      i32.load8_u
     end
     i32.const 60
     i32.eq
     if (result i32)
      global.get $build/stage/parser/inputLen
      global.get $build/stage/parser/pos
      i32.const 1
      i32.add
      i32.gt_s
     else
      i32.const 0
     end
     if (result i32)
      global.get $build/stage/parser/pos
      i32.const 1
      i32.add
      local.tee $0
      global.get $build/stage/parser/inputLen
      i32.ge_s
      if (result i32)
       i32.const 0
      else
       local.get $0
       i32.const 73728
       i32.add
       i32.load8_u
      end
      i32.const 47
      i32.eq
     else
      i32.const 0
     end
     if
      i32.const 2160
      call $build/stage/parser/expectClose
      i32.eqz
      if
       i32.const 0
       return
      end
      br $while-break|0
     end
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.ge_s
     if (result i32)
      i32.const 0
     else
      global.get $build/stage/parser/pos
      i32.const 73728
      i32.add
      i32.load8_u
     end
     i32.const 60
     i32.eq
     if (result i32)
      global.get $build/stage/parser/inputLen
      global.get $build/stage/parser/pos
      i32.const 1
      i32.add
      i32.gt_s
     else
      i32.const 0
     end
     if (result i32)
      global.get $build/stage/parser/pos
      i32.const 1
      i32.add
      local.tee $0
      global.get $build/stage/parser/inputLen
      i32.ge_s
      if (result i32)
       i32.const 0
      else
       local.get $0
       i32.const 73728
       i32.add
       i32.load8_u
      end
      i32.const 33
      i32.eq
     else
      i32.const 0
     end
     if
      call $build/stage/parser/skipComment
      i32.eqz
      if
       i32.const 0
       return
      end
      br $while-continue|0
     end
     call $build/stage/parser/openElement
     local.tee $2
     i32.eqz
     if
      i32.const 0
      return
     end
     block $__inlined_func$build/stage/parser/sliceEqStr$10 (result i32)
      i32.const 0
      local.set $0
      i32.const 0
      global.get $build/stage/parser/tagLen
      local.tee $3
      i32.const 2204
      i32.load
      i32.const 1
      i32.shr_u
      i32.ne
      br_if $__inlined_func$build/stage/parser/sliceEqStr$10
      drop
      global.get $build/stage/parser/tagOff
      local.set $4
      loop $for-loop|0
       local.get $0
       local.get $3
       i32.lt_s
       if
        i32.const 0
        local.get $4
        i32.const 65536
        i32.add
        local.get $0
        i32.add
        i32.load8_u
        local.get $0
        i32.const 2204
        i32.load
        i32.const 1
        i32.shr_u
        i32.ge_u
        if (result i32)
         i32.const -1
        else
         local.get $0
         i32.const 1
         i32.shl
         i32.const 2208
         i32.add
         i32.load16_u
        end
        i32.const 255
        i32.and
        i32.ne
        br_if $__inlined_func$build/stage/parser/sliceEqStr$10
        drop
        local.get $0
        i32.const 1
        i32.add
        local.set $0
        br $for-loop|0
       end
      end
      i32.const 1
     end
     i32.eqz
     if
      i32.const 14
      local.set $0
      br $folding-inner0
     end
     i32.const 2240
     call $build/stage/parser/optionalAttr
     local.set $0
     global.get $build/stage/parser/valOff
     local.set $3
     global.get $build/stage/parser/valLen
     local.set $4
     local.get $2
     i32.const 1
     i32.eq
     if
      i32.const 2208
      call $build/stage/parser/expectClose
      i32.eqz
      if
       i32.const 0
       return
      end
     end
     local.get $4
     i32.eqz
     local.get $0
     i32.eqz
     i32.or
     br_if $while-continue|0
     local.get $1
     i32.load offset=12
     i32.const 16
     i32.ge_s
     if
      i32.const 13
      local.set $0
      br $folding-inner0
     else
      local.get $1
      i32.load offset=16
      local.get $1
      i32.load offset=12
      local.get $3
      call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
      local.get $1
      i32.load offset=20
      local.get $1
      i32.load offset=12
      local.get $4
      call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
      local.get $1
      local.get $1
      i32.load offset=12
      i32.const 1
      i32.add
      i32.store offset=12
      br $while-continue|0
     end
     unreachable
    end
   end
   i32.const 1
   return
  end
  global.get $build/stage/parser/errCode
  i32.eqz
  if
   local.get $0
   global.set $build/stage/parser/errCode
   global.get $build/stage/parser/pos
   global.set $build/stage/parser/errOff
  end
  i32.const 0
 )
 (func $~lib/array/Array<build/stage/schema/CommandDecl>#__get (param $0 i32) (param $1 i32) (result i32)
  local.get $1
  local.get $0
  i32.load offset=12
  i32.ge_u
  if
   i32.const 1280
   i32.const 1232
   i32.const 114
   i32.const 42
   call $~lib/builtins/abort
   unreachable
  end
  local.get $0
  i32.load offset=4
  local.get $1
  i32.const 2
  i32.shl
  i32.add
  i32.load
  local.tee $0
  i32.eqz
  if
   i32.const 2368
   i32.const 1232
   i32.const 118
   i32.const 40
   call $~lib/builtins/abort
   unreachable
  end
  local.get $0
 )
 (func $build/stage/parser/parseCommands (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  local.set $3
  block $folding-inner2
   block $folding-inner1 (result i32)
    block $folding-inner0
     loop $while-continue|0
      block $while-break|0
       loop $while-continue|01
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.lt_s
        if (result i32)
         global.get $build/stage/parser/pos
         global.get $build/stage/parser/inputLen
         i32.ge_s
         if (result i32)
          i32.const 0
         else
          global.get $build/stage/parser/pos
          i32.const 73728
          i32.add
          i32.load8_u
         end
         i32.const 255
         i32.and
         local.tee $0
         i32.const 9
         i32.eq
         local.get $0
         i32.const 32
         i32.eq
         i32.or
         local.get $0
         i32.const 10
         i32.eq
         i32.or
         local.get $0
         i32.const 13
         i32.eq
         i32.or
        else
         i32.const 0
        end
        if
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         global.set $build/stage/parser/pos
         br $while-continue|01
        end
       end
       i32.const 1
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.ge_s
       local.tee $0
       br_if $folding-inner1
       drop
       local.get $0
       if (result i32)
        i32.const 0
       else
        global.get $build/stage/parser/pos
        i32.const 73728
        i32.add
        i32.load8_u
       end
       i32.const 60
       i32.eq
       if (result i32)
        global.get $build/stage/parser/inputLen
        global.get $build/stage/parser/pos
        i32.const 1
        i32.add
        i32.gt_s
       else
        i32.const 0
       end
       if (result i32)
        global.get $build/stage/parser/pos
        i32.const 1
        i32.add
        local.tee $0
        global.get $build/stage/parser/inputLen
        i32.ge_s
        if (result i32)
         i32.const 0
        else
         local.get $0
         i32.const 73728
         i32.add
         i32.load8_u
        end
        i32.const 47
        i32.eq
       else
        i32.const 0
       end
       if
        i32.const 2272
        call $build/stage/parser/expectClose
        i32.eqz
        br_if $folding-inner2
        br $while-break|0
       end
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.ge_s
       if (result i32)
        i32.const 0
       else
        global.get $build/stage/parser/pos
        i32.const 73728
        i32.add
        i32.load8_u
       end
       i32.const 60
       i32.eq
       if (result i32)
        global.get $build/stage/parser/inputLen
        global.get $build/stage/parser/pos
        i32.const 1
        i32.add
        i32.gt_s
       else
        i32.const 0
       end
       if (result i32)
        global.get $build/stage/parser/pos
        i32.const 1
        i32.add
        local.tee $0
        global.get $build/stage/parser/inputLen
        i32.ge_s
        if (result i32)
         i32.const 0
        else
         local.get $0
         i32.const 73728
         i32.add
         i32.load8_u
        end
        i32.const 33
        i32.eq
       else
        i32.const 0
       end
       if
        call $build/stage/parser/skipComment
        i32.eqz
        br_if $folding-inner2
        br $while-continue|0
       end
       call $build/stage/parser/openElement
       local.tee $6
       i32.eqz
       br_if $folding-inner2
       i32.const 14
       block $__inlined_func$build/stage/parser/sliceEqStr$11 (result i32)
        i32.const 0
        local.set $0
        i32.const 0
        global.get $build/stage/parser/tagLen
        local.tee $1
        i32.const 2316
        i32.load
        i32.const 1
        i32.shr_u
        i32.ne
        br_if $__inlined_func$build/stage/parser/sliceEqStr$11
        drop
        global.get $build/stage/parser/tagOff
        local.set $2
        loop $for-loop|0
         local.get $0
         local.get $1
         i32.lt_s
         if
          i32.const 0
          local.get $2
          i32.const 65536
          i32.add
          local.get $0
          i32.add
          i32.load8_u
          local.get $0
          i32.const 2316
          i32.load
          i32.const 1
          i32.shr_u
          i32.ge_u
          if (result i32)
           i32.const -1
          else
           local.get $0
           i32.const 1
           i32.shl
           i32.const 2320
           i32.add
           i32.load16_u
          end
          i32.const 255
          i32.and
          i32.ne
          br_if $__inlined_func$build/stage/parser/sliceEqStr$11
          drop
          local.get $0
          i32.const 1
          i32.add
          local.set $0
          br $for-loop|0
         end
        end
        i32.const 1
       end
       i32.eqz
       br_if $folding-inner1
       drop
       i32.const 1808
       call $build/stage/parser/requireAttr
       i32.eqz
       br_if $folding-inner2
       global.get $build/stage/parser/valOff
       local.set $7
       global.get $build/stage/parser/valLen
       local.set $4
       i32.const 0
       local.set $1
       loop $for-loop|1
        local.get $1
        local.get $3
        i32.load offset=28
        i32.lt_s
        if
         i32.const 8
         block $__inlined_func$build/stage/parser/sliceEq$268 (result i32)
          local.get $3
          i32.load offset=24
          local.get $1
          call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
          local.tee $0
          i32.load
          local.set $2
          i32.const 0
          local.get $0
          i32.load offset=4
          local.tee $5
          local.get $4
          i32.ne
          br_if $__inlined_func$build/stage/parser/sliceEq$268
          drop
          i32.const 0
          local.set $0
          loop $for-loop|00
           local.get $0
           local.get $5
           i32.lt_s
           if
            i32.const 0
            local.get $2
            i32.const 65536
            i32.add
            local.get $0
            i32.add
            i32.load8_u
            local.get $7
            i32.const 65536
            i32.add
            local.get $0
            i32.add
            i32.load8_u
            i32.ne
            br_if $__inlined_func$build/stage/parser/sliceEq$268
            drop
            local.get $0
            i32.const 1
            i32.add
            local.set $0
            br $for-loop|00
           end
          end
          i32.const 1
         end
         br_if $folding-inner1
         drop
         local.get $1
         i32.const 1
         i32.add
         local.set $1
         br $for-loop|1
        end
       end
       i32.const 2496
       call $build/stage/parser/requireAttr
       i32.eqz
       br_if $folding-inner2
       global.get $build/stage/parser/valOff
       local.set $5
       global.get $build/stage/parser/valLen
       local.set $8
       i32.const 2528
       call $build/stage/parser/optionalAttr
       if
        global.get $build/stage/parser/valOff
        local.set $0
        i32.const 10
        block $__inlined_func$build/stage/parser/sliceEqStr$12 (result i32)
         i32.const 0
         local.set $1
         i32.const 0
         global.get $build/stage/parser/valLen
         local.tee $2
         i32.const 2572
         i32.load
         i32.const 1
         i32.shr_u
         i32.ne
         br_if $__inlined_func$build/stage/parser/sliceEqStr$12
         drop
         loop $for-loop|01
          local.get $1
          local.get $2
          i32.lt_s
          if
           i32.const 0
           local.get $0
           i32.const 65536
           i32.add
           local.get $1
           i32.add
           i32.load8_u
           local.get $1
           i32.const 2572
           i32.load
           i32.const 1
           i32.shr_u
           i32.ge_u
           if (result i32)
            i32.const -1
           else
            local.get $1
            i32.const 1
            i32.shl
            i32.const 2576
            i32.add
            i32.load16_u
           end
           i32.const 255
           i32.and
           i32.ne
           br_if $__inlined_func$build/stage/parser/sliceEqStr$12
           drop
           local.get $1
           i32.const 1
           i32.add
           local.set $1
           br $for-loop|01
          end
         end
         i32.const 1
        end
        if (result i32)
         i32.const 1
        else
         block $__inlined_func$build/stage/parser/sliceEqStr$13 (result i32)
          i32.const 0
          local.set $1
          i32.const 0
          local.get $2
          i32.const 2604
          i32.load
          i32.const 1
          i32.shr_u
          i32.ne
          br_if $__inlined_func$build/stage/parser/sliceEqStr$13
          drop
          loop $for-loop|02
           local.get $1
           local.get $2
           i32.lt_s
           if
            i32.const 0
            local.get $0
            i32.const 65536
            i32.add
            local.get $1
            i32.add
            i32.load8_u
            local.get $1
            i32.const 2604
            i32.load
            i32.const 1
            i32.shr_u
            i32.ge_u
            if (result i32)
             i32.const -1
            else
             local.get $1
             i32.const 1
             i32.shl
             i32.const 2608
             i32.add
             i32.load16_u
            end
            i32.const 255
            i32.and
            i32.ne
            br_if $__inlined_func$build/stage/parser/sliceEqStr$13
            drop
            local.get $1
            i32.const 1
            i32.add
            local.set $1
            br $for-loop|02
           end
          end
          i32.const 1
         end
        end
        i32.eqz
        br_if $folding-inner1
        drop
       else
        global.get $build/stage/parser/poolPos
        i32.const 4
        i32.add
        i32.const 4096
        i32.gt_s
        if
         i32.const -1
         local.set $0
        else
         global.get $build/stage/parser/poolPos
         local.set $0
         global.get $build/stage/parser/poolPos
         i32.const 4
         i32.add
         global.set $build/stage/parser/poolPos
        end
        local.get $0
        i32.const 0
        i32.lt_s
        br_if $folding-inner0
        local.get $0
        i32.const 65536
        i32.add
        i32.const 110
        i32.store8
        local.get $0
        i32.const 65537
        i32.add
        i32.const 111
        i32.store8
        local.get $0
        i32.const 65538
        i32.add
        i32.const 110
        i32.store8
        local.get $0
        i32.const 65539
        i32.add
        i32.const 101
        i32.store8
        i32.const 4
        local.set $2
       end
       i32.const 1712
       call $build/stage/parser/optionalAttr
       if (result i32)
        global.get $build/stage/parser/valOff
        local.set $1
        global.get $build/stage/parser/valLen
       else
        global.get $build/stage/parser/poolPos
        i32.const 3
        i32.add
        i32.const 4096
        i32.gt_s
        if
         i32.const -1
         local.set $1
        else
         global.get $build/stage/parser/poolPos
         local.set $1
         global.get $build/stage/parser/poolPos
         i32.const 3
         i32.add
         global.set $build/stage/parser/poolPos
        end
        local.get $1
        i32.const 0
        i32.lt_s
        br_if $folding-inner0
        local.get $1
        i32.const 65536
        i32.add
        i32.const 49
        i32.store8
        local.get $1
        i32.const 65537
        i32.add
        i32.const 46
        i32.store8
        local.get $1
        i32.const 65538
        i32.add
        i32.const 48
        i32.store8
        i32.const 3
       end
       local.set $9
       local.get $6
       i32.const 1
       i32.eq
       if
        i32.const 2320
        call $build/stage/parser/expectClose
        i32.eqz
        br_if $folding-inner2
       end
       local.get $3
       i32.load offset=28
       local.tee $6
       i32.const 128
       i32.ge_s
       br_if $folding-inner0
       global.get $build/stage/parser/cmdPool
       local.get $6
       call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
       local.tee $6
       local.get $7
       i32.store
       local.get $6
       local.get $4
       i32.store offset=4
       local.get $6
       local.get $5
       i32.store offset=8
       local.get $6
       local.get $8
       i32.store offset=12
       local.get $6
       local.get $0
       i32.store offset=16
       local.get $6
       local.get $2
       i32.store offset=20
       local.get $6
       local.get $1
       i32.store offset=24
       local.get $6
       local.get $9
       i32.store offset=28
       local.get $3
       i32.load offset=24
       local.get $3
       i32.load offset=28
       local.get $6
       call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
       local.get $3
       local.get $3
       i32.load offset=28
       i32.const 1
       i32.add
       i32.store offset=28
       br $while-continue|0
      end
     end
     i32.const 11
     local.get $3
     i32.load offset=28
     i32.eqz
     br_if $folding-inner1
     drop
     i32.const 1
     return
    end
    i32.const 13
   end
   local.set $0
   global.get $build/stage/parser/errCode
   i32.eqz
   if
    local.get $0
    global.set $build/stage/parser/errCode
    global.get $build/stage/parser/pos
    global.set $build/stage/parser/errOff
   end
  end
  i32.const 0
 )
 (func $build/stage/parser/addInput (param $0 i32) (param $1 i32) (param $2 i32) (param $3 i32) (param $4 i32) (result i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  loop $for-loop|0
   local.get $5
   local.get $0
   i32.load offset=28
   i32.lt_s
   if
    block $__inlined_func$build/stage/parser/sliceEq$300 (result i32)
     local.get $0
     i32.load offset=32
     local.get $5
     call $~lib/array/Array<i32>#__get
     local.set $7
     i32.const 0
     local.get $0
     i32.load offset=36
     local.get $5
     call $~lib/array/Array<i32>#__get
     local.tee $8
     local.get $2
     i32.ne
     br_if $__inlined_func$build/stage/parser/sliceEq$300
     drop
     i32.const 0
     local.set $6
     loop $for-loop|00
      local.get $6
      local.get $8
      i32.lt_s
      if
       i32.const 0
       local.get $7
       i32.const 65536
       i32.add
       local.get $6
       i32.add
       i32.load8_u
       local.get $1
       i32.const 65536
       i32.add
       local.get $6
       i32.add
       i32.load8_u
       i32.ne
       br_if $__inlined_func$build/stage/parser/sliceEq$300
       drop
       local.get $6
       i32.const 1
       i32.add
       local.set $6
       br $for-loop|00
      end
     end
     i32.const 1
    end
    if
     local.get $0
     i32.load offset=40
     local.get $5
     local.get $3
     call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
     local.get $0
     i32.load offset=44
     local.get $5
     local.get $4
     call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
     i32.const 1
     return
    end
    local.get $5
    i32.const 1
    i32.add
    local.set $5
    br $for-loop|0
   end
  end
  local.get $0
  i32.load offset=28
  i32.const 16
  i32.ge_s
  if
   global.get $build/stage/parser/errCode
   i32.eqz
   if
    i32.const 13
    global.set $build/stage/parser/errCode
    global.get $build/stage/parser/pos
    global.set $build/stage/parser/errOff
   end
   i32.const 0
   return
  end
  local.get $0
  i32.load offset=32
  local.get $0
  i32.load offset=28
  local.get $1
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
  local.get $0
  i32.load offset=36
  local.get $0
  i32.load offset=28
  local.get $2
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
  local.get $0
  i32.load offset=40
  local.get $0
  i32.load offset=28
  local.get $3
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
  local.get $0
  i32.load offset=44
  local.get $0
  i32.load offset=28
  local.get $4
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
  local.get $0
  local.get $0
  i32.load offset=28
  i32.const 1
  i32.add
  i32.store offset=28
  i32.const 1
 )
 (func $build/stage/parser/expectCloseBySlice (param $0 i32) (param $1 i32) (result i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  global.get $build/stage/parser/pos
  local.set $2
  block $folding-inner0
   global.get $build/stage/parser/inputLen
   global.get $build/stage/parser/pos
   i32.const 1
   i32.add
   i32.le_s
   if (result i32)
    i32.const 1
   else
    global.get $build/stage/parser/pos
    global.get $build/stage/parser/inputLen
    i32.ge_s
    if (result i32)
     i32.const 0
    else
     global.get $build/stage/parser/pos
     i32.const 73728
     i32.add
     i32.load8_u
    end
    i32.const 60
    i32.ne
   end
   if (result i32)
    i32.const 1
   else
    global.get $build/stage/parser/pos
    i32.const 1
    i32.add
    local.tee $3
    global.get $build/stage/parser/inputLen
    i32.ge_s
    if (result i32)
     i32.const 0
    else
     local.get $3
     i32.const 73728
     i32.add
     i32.load8_u
    end
    i32.const 47
    i32.ne
   end
   br_if $folding-inner0
   global.get $build/stage/parser/pos
   i32.const 2
   i32.add
   global.set $build/stage/parser/pos
   call $build/stage/parser/parseName
   i32.eqz
   if
    i32.const 0
    return
   end
   block $__inlined_func$build/stage/parser/sliceEq$318 (result i32)
    i32.const 0
    global.get $build/stage/parser/nameLen
    local.tee $3
    local.get $1
    i32.ne
    br_if $__inlined_func$build/stage/parser/sliceEq$318
    drop
    global.get $build/stage/parser/nameOff
    local.set $4
    i32.const 0
    local.set $1
    loop $for-loop|0
     local.get $1
     local.get $3
     i32.lt_s
     if
      i32.const 0
      local.get $4
      i32.const 65536
      i32.add
      local.get $1
      i32.add
      i32.load8_u
      local.get $0
      i32.const 65536
      i32.add
      local.get $1
      i32.add
      i32.load8_u
      i32.ne
      br_if $__inlined_func$build/stage/parser/sliceEq$318
      drop
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $for-loop|0
     end
    end
    i32.const 1
   end
   i32.eqz
   if
    global.get $build/stage/parser/errCode
    i32.eqz
    if
     i32.const 1
     global.set $build/stage/parser/errCode
     local.get $2
     global.set $build/stage/parser/errOff
    end
    i32.const 0
    return
   end
   loop $while-continue|0
    global.get $build/stage/parser/pos
    global.get $build/stage/parser/inputLen
    i32.lt_s
    if (result i32)
     global.get $build/stage/parser/pos
     global.get $build/stage/parser/inputLen
     i32.ge_s
     if (result i32)
      i32.const 0
     else
      global.get $build/stage/parser/pos
      i32.const 73728
      i32.add
      i32.load8_u
     end
     i32.const 255
     i32.and
     local.tee $0
     i32.const 9
     i32.eq
     local.get $0
     i32.const 32
     i32.eq
     i32.or
     local.get $0
     i32.const 10
     i32.eq
     i32.or
     local.get $0
     i32.const 13
     i32.eq
     i32.or
    else
     i32.const 0
    end
    if
     global.get $build/stage/parser/pos
     i32.const 1
     i32.add
     global.set $build/stage/parser/pos
     br $while-continue|0
    end
   end
   global.get $build/stage/parser/pos
   global.get $build/stage/parser/inputLen
   i32.ge_s
   if (result i32)
    i32.const 1
   else
    global.get $build/stage/parser/pos
    global.get $build/stage/parser/inputLen
    i32.ge_s
    if (result i32)
     i32.const 0
    else
     global.get $build/stage/parser/pos
     i32.const 73728
     i32.add
     i32.load8_u
    end
    i32.const 62
    i32.ne
   end
   br_if $folding-inner0
   global.get $build/stage/parser/pos
   i32.const 1
   i32.add
   global.set $build/stage/parser/pos
   i32.const 1
   return
  end
  global.get $build/stage/parser/errCode
  i32.eqz
  if
   i32.const 1
   global.set $build/stage/parser/errCode
   global.get $build/stage/parser/pos
   global.set $build/stage/parser/errOff
  end
  i32.const 0
 )
 (func $build/stage/parser/parseTasks (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i64)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  (local $10 i64)
  (local $11 i64)
  (local $12 i32)
  (local $13 i32)
  (local $14 i32)
  (local $15 i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  local.set $4
  block $folding-inner3
   block $folding-inner2 (result i32)
    block $folding-inner1
     block $folding-inner0
      loop $while-continue|0
       block $while-break|0
        loop $while-continue|01
         global.get $build/stage/parser/pos
         global.get $build/stage/parser/inputLen
         i32.lt_s
         if (result i32)
          global.get $build/stage/parser/pos
          global.get $build/stage/parser/inputLen
          i32.ge_s
          if (result i32)
           i32.const 0
          else
           global.get $build/stage/parser/pos
           i32.const 73728
           i32.add
           i32.load8_u
          end
          i32.const 255
          i32.and
          local.tee $0
          i32.const 9
          i32.eq
          local.get $0
          i32.const 32
          i32.eq
          i32.or
          local.get $0
          i32.const 10
          i32.eq
          i32.or
          local.get $0
          i32.const 13
          i32.eq
          i32.or
         else
          i32.const 0
         end
         if
          global.get $build/stage/parser/pos
          i32.const 1
          i32.add
          global.set $build/stage/parser/pos
          br $while-continue|01
         end
        end
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.ge_s
        local.tee $0
        br_if $folding-inner0
        local.get $0
        if (result i32)
         i32.const 0
        else
         global.get $build/stage/parser/pos
         i32.const 73728
         i32.add
         i32.load8_u
        end
        i32.const 60
        i32.eq
        if (result i32)
         global.get $build/stage/parser/inputLen
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         i32.gt_s
        else
         i32.const 0
        end
        if (result i32)
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         local.tee $0
         global.get $build/stage/parser/inputLen
         i32.ge_s
         if (result i32)
          i32.const 0
         else
          local.get $0
          i32.const 73728
          i32.add
          i32.load8_u
         end
         i32.const 47
         i32.eq
        else
         i32.const 0
        end
        if
         i32.const 2656
         call $build/stage/parser/expectClose
         i32.eqz
         br_if $folding-inner3
         br $while-break|0
        end
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.ge_s
        if (result i32)
         i32.const 0
        else
         global.get $build/stage/parser/pos
         i32.const 73728
         i32.add
         i32.load8_u
        end
        i32.const 60
        i32.eq
        if (result i32)
         global.get $build/stage/parser/inputLen
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         i32.gt_s
        else
         i32.const 0
        end
        if (result i32)
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         local.tee $0
         global.get $build/stage/parser/inputLen
         i32.ge_s
         if (result i32)
          i32.const 0
         else
          local.get $0
          i32.const 73728
          i32.add
          i32.load8_u
         end
         i32.const 33
         i32.eq
        else
         i32.const 0
        end
        if
         call $build/stage/parser/skipComment
         i32.eqz
         br_if $folding-inner3
         br $while-continue|0
        end
        call $build/stage/parser/openElement
        local.tee $7
        i32.eqz
        br_if $folding-inner3
        i32.const 14
        block $__inlined_func$build/stage/parser/sliceEqStr$14 (result i32)
         i32.const 0
         local.set $1
         i32.const 0
         global.get $build/stage/parser/tagLen
         local.tee $0
         i32.const 2684
         i32.load
         i32.const 1
         i32.shr_u
         i32.ne
         br_if $__inlined_func$build/stage/parser/sliceEqStr$14
         drop
         global.get $build/stage/parser/tagOff
         local.set $2
         loop $for-loop|0
          local.get $0
          local.get $1
          i32.gt_s
          if
           i32.const 0
           local.get $2
           i32.const 65536
           i32.add
           local.get $1
           i32.add
           i32.load8_u
           local.get $1
           i32.const 2684
           i32.load
           i32.const 1
           i32.shr_u
           i32.ge_u
           if (result i32)
            i32.const -1
           else
            local.get $1
            i32.const 1
            i32.shl
            i32.const 2688
            i32.add
            i32.load16_u
           end
           i32.const 255
           i32.and
           i32.ne
           br_if $__inlined_func$build/stage/parser/sliceEqStr$14
           drop
           local.get $1
           i32.const 1
           i32.add
           local.set $1
           br $for-loop|0
          end
         end
         i32.const 1
        end
        i32.eqz
        br_if $folding-inner2
        drop
        i32.const 1808
        call $build/stage/parser/requireAttr
        i32.eqz
        br_if $folding-inner3
        global.get $build/stage/parser/valOff
        local.set $13
        global.get $build/stage/parser/valLen
        local.set $6
        i32.const 0
        local.set $2
        loop $for-loop|1
         local.get $2
         local.get $4
         i32.load offset=36
         i32.lt_s
         if
          i32.const 9
          block $__inlined_func$build/stage/parser/sliceEq$333 (result i32)
           local.get $4
           i32.load offset=32
           local.get $2
           call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
           local.tee $0
           i32.load
           local.set $3
           i32.const 0
           local.get $0
           i32.load offset=4
           local.tee $0
           local.get $6
           i32.ne
           br_if $__inlined_func$build/stage/parser/sliceEq$333
           drop
           i32.const 0
           local.set $1
           loop $for-loop|00
            local.get $0
            local.get $1
            i32.gt_s
            if
             i32.const 0
             local.get $3
             i32.const 65536
             i32.add
             local.get $1
             i32.add
             i32.load8_u
             local.get $13
             i32.const 65536
             i32.add
             local.get $1
             i32.add
             i32.load8_u
             i32.ne
             br_if $__inlined_func$build/stage/parser/sliceEq$333
             drop
             local.get $1
             i32.const 1
             i32.add
             local.set $1
             br $for-loop|00
            end
           end
           i32.const 1
          end
          br_if $folding-inner2
          drop
          local.get $2
          i32.const 1
          i32.add
          local.set $2
          br $for-loop|1
         end
        end
        i32.const 2320
        call $build/stage/parser/requireAttr
        i32.eqz
        br_if $folding-inner3
        global.get $build/stage/parser/valOff
        local.set $8
        global.get $build/stage/parser/valLen
        local.set $9
        i32.const 0
        local.set $0
        i32.const 2720
        call $build/stage/parser/optionalAttr
        if
         global.get $build/stage/parser/valOff
         local.set $14
         global.get $build/stage/parser/valLen
         local.set $12
         i32.const 0
         local.set $1
         loop $while-continue|2
          local.get $1
          local.get $12
          i32.lt_s
          if
           block $while-break|2
            loop $while-continue|3
             local.get $1
             local.get $12
             i32.lt_s
             if (result i32)
              local.get $14
              i32.const 65536
              i32.add
              local.get $1
              i32.add
              i32.load8_u
              i32.const 32
              i32.eq
              if (result i32)
               i32.const 1
              else
               local.get $14
               i32.const 65536
               i32.add
               local.get $1
               i32.add
               i32.load8_u
               i32.const 9
               i32.eq
              end
              if (result i32)
               i32.const 1
              else
               local.get $14
               i32.const 65536
               i32.add
               local.get $1
               i32.add
               i32.load8_u
               i32.const 10
               i32.eq
              end
              if (result i32)
               i32.const 1
              else
               local.get $14
               i32.const 65536
               i32.add
               local.get $1
               i32.add
               i32.load8_u
               i32.const 13
               i32.eq
              end
              if (result i32)
               i32.const 1
              else
               local.get $14
               i32.const 65536
               i32.add
               local.get $1
               i32.add
               i32.load8_u
               i32.const 44
               i32.eq
              end
             else
              i32.const 0
             end
             if
              local.get $1
              i32.const 1
              i32.add
              local.set $1
              br $while-continue|3
             end
            end
            local.get $1
            local.get $12
            i32.ge_s
            br_if $while-break|2
            local.get $1
            local.set $3
            loop $while-continue|4
             local.get $1
             local.get $12
             i32.lt_s
             if (result i32)
              local.get $14
              i32.const 65536
              i32.add
              local.get $1
              i32.add
              i32.load8_u
              i32.const 44
              i32.ne
             else
              i32.const 0
             end
             if
              local.get $1
              i32.const 1
              i32.add
              local.set $1
              br $while-continue|4
             end
            end
            local.get $1
            local.set $2
            loop $while-continue|5
             local.get $2
             local.get $3
             i32.gt_s
             if (result i32)
              local.get $2
              local.get $14
              i32.add
              i32.const 65535
              i32.add
              i32.load8_u
              local.tee $15
              i32.const 9
              i32.eq
              local.get $15
              i32.const 32
              i32.eq
              i32.or
              local.get $15
              i32.const 10
              i32.eq
              i32.or
              local.get $15
              i32.const 13
              i32.eq
              i32.or
             else
              i32.const 0
             end
             if
              local.get $2
              i32.const 1
              i32.sub
              local.set $2
              br $while-continue|5
             end
            end
            local.get $2
            local.get $3
            i32.gt_s
            if
             local.get $0
             i32.const 16
             i32.ge_s
             br_if $folding-inner1
             global.get $build/stage/parser/depOffTmp
             local.get $0
             local.get $3
             local.get $14
             i32.add
             call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
             global.get $build/stage/parser/depLenTmp
             local.get $0
             local.get $2
             local.get $3
             i32.sub
             call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
             local.get $0
             i32.const 1
             i32.add
             local.set $0
            end
            br $while-continue|2
           end
          end
         end
        end
        i32.const 0
        local.set $1
        i32.const 0
        local.set $2
        i32.const 2768
        call $build/stage/parser/optionalAttr
        if (result i32)
         i32.const 0
         global.set $build/stage/parser/errCode
         block $__inlined_func$build/stage/parser/parseIntAllowNeg$789 (result i32)
          global.get $build/stage/parser/valLen
          local.tee $3
          i32.eqz
          if
           i32.const 6
           global.set $build/stage/parser/errCode
           global.get $build/stage/parser/pos
           global.set $build/stage/parser/errOff
           i32.const 0
           br $__inlined_func$build/stage/parser/parseIntAllowNeg$789
          end
          global.get $build/stage/parser/valOff
          local.tee $12
          i32.const 65536
          i32.add
          i32.load8_u
          i32.const 45
          i32.eq
          if
           i32.const 1
           local.set $2
           i32.const 1
           local.set $1
           local.get $3
           i32.const 1
           i32.eq
           if
            global.get $build/stage/parser/errCode
            i32.eqz
            if
             i32.const 6
             global.set $build/stage/parser/errCode
             global.get $build/stage/parser/pos
             global.set $build/stage/parser/errOff
            end
            i32.const 0
            br $__inlined_func$build/stage/parser/parseIntAllowNeg$789
           end
          end
          i64.const 2147483648
          i64.const 2147483647
          local.get $2
          select
          local.set $10
          i64.const 0
          local.set $5
          loop $while-continue|02
           local.get $1
           local.get $3
           i32.lt_s
           if
            local.get $12
            i32.const 65536
            i32.add
            local.get $1
            i32.add
            i32.load8_u
            local.tee $14
            i32.const 57
            i32.le_u
            local.get $14
            i32.const 48
            i32.ge_u
            i32.and
            i32.eqz
            if
             global.get $build/stage/parser/errCode
             i32.eqz
             if
              i32.const 6
              global.set $build/stage/parser/errCode
              global.get $build/stage/parser/pos
              global.set $build/stage/parser/errOff
             end
             i32.const 0
             br $__inlined_func$build/stage/parser/parseIntAllowNeg$789
            end
            local.get $5
            local.get $10
            local.get $14
            i32.const 48
            i32.sub
            i32.const 255
            i32.and
            i64.extend_i32_u
            local.tee $11
            i64.sub
            i64.const 10
            i64.div_s
            i64.gt_s
            if
             global.get $build/stage/parser/errCode
             i32.eqz
             if
              i32.const 23
              global.set $build/stage/parser/errCode
              global.get $build/stage/parser/pos
              global.set $build/stage/parser/errOff
             end
             i32.const 0
             br $__inlined_func$build/stage/parser/parseIntAllowNeg$789
            end
            local.get $5
            i64.const 10
            i64.mul
            local.get $11
            i64.add
            local.set $5
            local.get $1
            i32.const 1
            i32.add
            local.set $1
            br $while-continue|02
           end
          end
          i64.const 0
          local.get $5
          i64.sub
          local.get $5
          local.get $2
          select
          i32.wrap_i64
         end
         local.set $1
         global.get $build/stage/parser/errCode
         if
          i32.const 15
          global.set $build/stage/parser/errCode
          global.get $build/stage/parser/pos
          global.set $build/stage/parser/errOff
          br $folding-inner3
         end
         i32.const 1
        else
         i32.const 0
        end
        local.set $2
        global.get $build/stage/parser/taskPool
        local.get $4
        i32.load offset=36
        call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
        local.tee $3
        local.get $13
        i32.store
        local.get $3
        local.get $6
        i32.store offset=4
        local.get $3
        local.get $8
        i32.store offset=8
        local.get $3
        local.get $9
        i32.store offset=12
        local.get $3
        local.get $1
        i32.store offset=48
        local.get $3
        local.get $2
        i32.store8 offset=52
        local.get $3
        i32.const 0
        i32.store offset=16
        local.get $3
        i32.const 0
        i32.store offset=28
        i32.const 0
        local.set $1
        loop $for-loop|6
         local.get $0
         local.get $1
         i32.gt_s
         if
          local.get $3
          i32.load offset=20
          local.get $1
          global.get $build/stage/parser/depOffTmp
          local.get $1
          call $~lib/array/Array<i32>#__get
          call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
          local.get $3
          i32.load offset=24
          local.get $1
          global.get $build/stage/parser/depLenTmp
          local.get $1
          call $~lib/array/Array<i32>#__get
          call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
          local.get $1
          i32.const 1
          i32.add
          local.set $1
          br $for-loop|6
         end
        end
        local.get $3
        local.get $0
        i32.store offset=16
        local.get $7
        i32.const 2
        i32.eq
        if
         local.get $4
         i32.load offset=36
         local.tee $0
         i32.const 256
         i32.ge_s
         br_if $folding-inner1
         local.get $4
         i32.load offset=32
         local.get $0
         local.get $3
         call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
         local.get $4
         local.get $4
         i32.load offset=36
         i32.const 1
         i32.add
         i32.store offset=36
         br $while-continue|0
        end
        loop $while-continue|7
         block $while-break|7
          loop $while-continue|03
           global.get $build/stage/parser/pos
           global.get $build/stage/parser/inputLen
           i32.lt_s
           if (result i32)
            global.get $build/stage/parser/pos
            global.get $build/stage/parser/inputLen
            i32.ge_s
            if (result i32)
             i32.const 0
            else
             global.get $build/stage/parser/pos
             i32.const 73728
             i32.add
             i32.load8_u
            end
            i32.const 255
            i32.and
            local.tee $0
            i32.const 9
            i32.eq
            local.get $0
            i32.const 32
            i32.eq
            i32.or
            local.get $0
            i32.const 10
            i32.eq
            i32.or
            local.get $0
            i32.const 13
            i32.eq
            i32.or
           else
            i32.const 0
           end
           if
            global.get $build/stage/parser/pos
            i32.const 1
            i32.add
            global.set $build/stage/parser/pos
            br $while-continue|03
           end
          end
          global.get $build/stage/parser/pos
          global.get $build/stage/parser/inputLen
          i32.ge_s
          local.tee $0
          br_if $folding-inner0
          local.get $0
          if (result i32)
           i32.const 0
          else
           global.get $build/stage/parser/pos
           i32.const 73728
           i32.add
           i32.load8_u
          end
          i32.const 60
          i32.eq
          if (result i32)
           global.get $build/stage/parser/inputLen
           global.get $build/stage/parser/pos
           i32.const 1
           i32.add
           i32.gt_s
          else
           i32.const 0
          end
          if (result i32)
           global.get $build/stage/parser/pos
           i32.const 1
           i32.add
           local.tee $0
           global.get $build/stage/parser/inputLen
           i32.ge_s
           if (result i32)
            i32.const 0
           else
            local.get $0
            i32.const 73728
            i32.add
            i32.load8_u
           end
           i32.const 47
           i32.eq
          else
           i32.const 0
          end
          if
           i32.const 2688
           call $build/stage/parser/expectClose
           i32.eqz
           br_if $folding-inner3
           br $while-break|7
          end
          global.get $build/stage/parser/pos
          global.get $build/stage/parser/inputLen
          i32.ge_s
          if (result i32)
           i32.const 0
          else
           global.get $build/stage/parser/pos
           i32.const 73728
           i32.add
           i32.load8_u
          end
          i32.const 60
          i32.eq
          if (result i32)
           global.get $build/stage/parser/inputLen
           global.get $build/stage/parser/pos
           i32.const 1
           i32.add
           i32.gt_s
          else
           i32.const 0
          end
          if (result i32)
           global.get $build/stage/parser/pos
           i32.const 1
           i32.add
           local.tee $0
           global.get $build/stage/parser/inputLen
           i32.ge_s
           if (result i32)
            i32.const 0
           else
            local.get $0
            i32.const 73728
            i32.add
            i32.load8_u
           end
           i32.const 33
           i32.eq
          else
           i32.const 0
          end
          if
           call $build/stage/parser/skipComment
           i32.eqz
           br_if $folding-inner3
           br $while-continue|7
          end
          call $build/stage/parser/openElement
          local.tee $0
          i32.eqz
          br_if $folding-inner3
          block $__inlined_func$build/stage/parser/sliceEqStr$15 (result i32)
           i32.const 0
           local.set $1
           i32.const 0
           global.get $build/stage/parser/tagLen
           local.tee $2
           i32.const 2812
           i32.load
           i32.const 1
           i32.shr_u
           i32.ne
           br_if $__inlined_func$build/stage/parser/sliceEqStr$15
           drop
           global.get $build/stage/parser/tagOff
           local.set $6
           loop $for-loop|01
            local.get $1
            local.get $2
            i32.lt_s
            if
             i32.const 0
             local.get $6
             i32.const 65536
             i32.add
             local.get $1
             i32.add
             i32.load8_u
             local.get $1
             i32.const 2812
             i32.load
             i32.const 1
             i32.shr_u
             i32.ge_u
             if (result i32)
              i32.const -1
             else
              local.get $1
              i32.const 1
              i32.shl
              i32.const 2816
              i32.add
              i32.load16_u
             end
             i32.const 255
             i32.and
             i32.ne
             br_if $__inlined_func$build/stage/parser/sliceEqStr$15
             drop
             local.get $1
             i32.const 1
             i32.add
             local.set $1
             br $for-loop|01
            end
           end
           i32.const 1
          end
          if (result i32)
           i32.const 1
          else
           block $__inlined_func$build/stage/parser/sliceEqStr$16 (result i32)
            i32.const 0
            local.set $1
            i32.const 0
            global.get $build/stage/parser/tagLen
            local.tee $2
            i32.const 2716
            i32.load
            i32.const 1
            i32.shr_u
            i32.ne
            br_if $__inlined_func$build/stage/parser/sliceEqStr$16
            drop
            global.get $build/stage/parser/tagOff
            local.set $6
            loop $for-loop|02
             local.get $1
             local.get $2
             i32.lt_s
             if
              i32.const 0
              local.get $6
              i32.const 65536
              i32.add
              local.get $1
              i32.add
              i32.load8_u
              local.get $1
              i32.const 2716
              i32.load
              i32.const 1
              i32.shr_u
              i32.ge_u
              if (result i32)
               i32.const -1
              else
               local.get $1
               i32.const 1
               i32.shl
               i32.const 2720
               i32.add
               i32.load16_u
              end
              i32.const 255
              i32.and
              i32.ne
              br_if $__inlined_func$build/stage/parser/sliceEqStr$16
              drop
              local.get $1
              i32.const 1
              i32.add
              local.set $1
              br $for-loop|02
             end
            end
            i32.const 1
           end
          end
          i32.eqz
          if
           global.get $build/stage/parser/tagOff
           local.set $1
           global.get $build/stage/parser/tagLen
           local.set $2
           local.get $0
           i32.const 2
           i32.eq
           if
            local.get $3
            local.get $1
            local.get $2
            local.get $1
            i32.const 0
            call $build/stage/parser/addInput
            i32.eqz
            br_if $folding-inner3
            br $while-continue|7
           end
           call $build/stage/parser/parseText
           i32.eqz
           br_if $folding-inner3
           global.get $build/stage/parser/valOff
           local.set $0
           global.get $build/stage/parser/valLen
           local.set $6
           local.get $1
           local.get $2
           call $build/stage/parser/expectCloseBySlice
           i32.eqz
           br_if $folding-inner3
           local.get $3
           local.get $1
           local.get $2
           local.get $0
           local.get $6
           call $build/stage/parser/addInput
           i32.eqz
           br_if $folding-inner3
           br $while-continue|7
          end
          block $__inlined_func$build/stage/parser/sliceEqStr$17 (result i32)
           i32.const 0
           local.set $1
           i32.const 0
           global.get $build/stage/parser/tagLen
           local.tee $2
           i32.const 2716
           i32.load
           i32.const 1
           i32.shr_u
           i32.ne
           br_if $__inlined_func$build/stage/parser/sliceEqStr$17
           drop
           global.get $build/stage/parser/tagOff
           local.set $6
           loop $for-loop|03
            local.get $1
            local.get $2
            i32.lt_s
            if
             i32.const 0
             local.get $6
             i32.const 65536
             i32.add
             local.get $1
             i32.add
             i32.load8_u
             local.get $1
             i32.const 2716
             i32.load
             i32.const 1
             i32.shr_u
             i32.ge_u
             if (result i32)
              i32.const -1
             else
              local.get $1
              i32.const 1
              i32.shl
              i32.const 2720
              i32.add
              i32.load16_u
             end
             i32.const 255
             i32.and
             i32.ne
             br_if $__inlined_func$build/stage/parser/sliceEqStr$17
             drop
             local.get $1
             i32.const 1
             i32.add
             local.set $1
             br $for-loop|03
            end
           end
           i32.const 1
          end
          if
           local.get $0
           i32.const 1
           i32.eq
           if
            call $build/stage/parser/parseText
            i32.eqz
            br_if $folding-inner3
            i32.const 2720
            call $build/stage/parser/expectClose
            i32.eqz
            br_if $folding-inner3
           end
           br $while-continue|7
          end
          local.get $0
          i32.const 2
          i32.eq
          br_if $while-continue|7
          loop $while-continue|8
           block $while-break|8
            loop $while-continue|04
             global.get $build/stage/parser/pos
             global.get $build/stage/parser/inputLen
             i32.lt_s
             if (result i32)
              global.get $build/stage/parser/pos
              global.get $build/stage/parser/inputLen
              i32.ge_s
              if (result i32)
               i32.const 0
              else
               global.get $build/stage/parser/pos
               i32.const 73728
               i32.add
               i32.load8_u
              end
              i32.const 255
              i32.and
              local.tee $0
              i32.const 9
              i32.eq
              local.get $0
              i32.const 32
              i32.eq
              i32.or
              local.get $0
              i32.const 10
              i32.eq
              i32.or
              local.get $0
              i32.const 13
              i32.eq
              i32.or
             else
              i32.const 0
             end
             if
              global.get $build/stage/parser/pos
              i32.const 1
              i32.add
              global.set $build/stage/parser/pos
              br $while-continue|04
             end
            end
            global.get $build/stage/parser/pos
            global.get $build/stage/parser/inputLen
            i32.ge_s
            local.tee $0
            br_if $folding-inner0
            local.get $0
            if (result i32)
             i32.const 0
            else
             global.get $build/stage/parser/pos
             i32.const 73728
             i32.add
             i32.load8_u
            end
            i32.const 60
            i32.eq
            if (result i32)
             global.get $build/stage/parser/inputLen
             global.get $build/stage/parser/pos
             i32.const 1
             i32.add
             i32.gt_s
            else
             i32.const 0
            end
            if (result i32)
             global.get $build/stage/parser/pos
             i32.const 1
             i32.add
             local.tee $0
             global.get $build/stage/parser/inputLen
             i32.ge_s
             if (result i32)
              i32.const 0
             else
              local.get $0
              i32.const 73728
              i32.add
              i32.load8_u
             end
             i32.const 47
             i32.eq
            else
             i32.const 0
            end
            if
             i32.const 2816
             call $build/stage/parser/expectClose
             i32.eqz
             br_if $folding-inner3
             br $while-break|8
            end
            global.get $build/stage/parser/pos
            global.get $build/stage/parser/inputLen
            i32.ge_s
            if (result i32)
             i32.const 0
            else
             global.get $build/stage/parser/pos
             i32.const 73728
             i32.add
             i32.load8_u
            end
            i32.const 60
            i32.eq
            if (result i32)
             global.get $build/stage/parser/inputLen
             global.get $build/stage/parser/pos
             i32.const 1
             i32.add
             i32.gt_s
            else
             i32.const 0
            end
            if (result i32)
             global.get $build/stage/parser/pos
             i32.const 1
             i32.add
             local.tee $0
             global.get $build/stage/parser/inputLen
             i32.ge_s
             if (result i32)
              i32.const 0
             else
              local.get $0
              i32.const 73728
              i32.add
              i32.load8_u
             end
             i32.const 33
             i32.eq
            else
             i32.const 0
            end
            if
             call $build/stage/parser/skipComment
             i32.eqz
             br_if $folding-inner3
             br $while-continue|8
            end
            call $build/stage/parser/openElement
            local.tee $0
            i32.eqz
            br_if $folding-inner3
            global.get $build/stage/parser/tagOff
            local.set $1
            global.get $build/stage/parser/tagLen
            local.set $2
            local.get $0
            i32.const 2
            i32.eq
            if
             local.get $3
             local.get $1
             local.get $2
             local.get $1
             i32.const 0
             call $build/stage/parser/addInput
             i32.eqz
             br_if $folding-inner3
             br $while-continue|8
            end
            call $build/stage/parser/parseText
            i32.eqz
            br_if $folding-inner3
            global.get $build/stage/parser/valOff
            local.set $0
            global.get $build/stage/parser/valLen
            local.set $6
            local.get $1
            local.get $2
            call $build/stage/parser/expectCloseBySlice
            i32.eqz
            br_if $folding-inner3
            local.get $3
            local.get $1
            local.get $2
            local.get $0
            local.get $6
            call $build/stage/parser/addInput
            br_if $while-continue|8
            br $folding-inner3
           end
          end
          br $while-continue|7
         end
        end
        local.get $4
        i32.load offset=36
        local.tee $0
        i32.const 256
        i32.ge_s
        br_if $folding-inner1
        local.get $4
        i32.load offset=32
        local.get $0
        local.get $3
        call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
        local.get $4
        local.get $4
        i32.load offset=36
        i32.const 1
        i32.add
        i32.store offset=36
        br $while-continue|0
       end
      end
      i32.const 12
      local.get $4
      i32.load offset=36
      i32.eqz
      br_if $folding-inner2
      drop
      i32.const 1
      return
     end
     i32.const 1
     br $folding-inner2
    end
    i32.const 13
   end
   local.set $0
   global.get $build/stage/parser/errCode
   i32.eqz
   if
    local.get $0
    global.set $build/stage/parser/errCode
    global.get $build/stage/parser/pos
    global.set $build/stage/parser/errOff
   end
  end
  i32.const 0
 )
 (func $build/stage/parser/parseRuntime (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  drop
  block $folding-inner3
   block $folding-inner2 (result i32)
    block $folding-inner1
     block $folding-inner0
      loop $while-continue|0
       block $while-break|0
        loop $while-continue|01
         global.get $build/stage/parser/pos
         global.get $build/stage/parser/inputLen
         i32.lt_s
         if (result i32)
          global.get $build/stage/parser/pos
          global.get $build/stage/parser/inputLen
          i32.ge_s
          if (result i32)
           i32.const 0
          else
           global.get $build/stage/parser/pos
           i32.const 73728
           i32.add
           i32.load8_u
          end
          i32.const 255
          i32.and
          local.tee $0
          i32.const 9
          i32.eq
          local.get $0
          i32.const 32
          i32.eq
          i32.or
          local.get $0
          i32.const 10
          i32.eq
          i32.or
          local.get $0
          i32.const 13
          i32.eq
          i32.or
         else
          i32.const 0
         end
         if
          global.get $build/stage/parser/pos
          i32.const 1
          i32.add
          global.set $build/stage/parser/pos
          br $while-continue|01
         end
        end
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.ge_s
        local.tee $0
        br_if $folding-inner0
        local.get $0
        if (result i32)
         i32.const 0
        else
         global.get $build/stage/parser/pos
         i32.const 73728
         i32.add
         i32.load8_u
        end
        i32.const 60
        i32.eq
        if (result i32)
         global.get $build/stage/parser/inputLen
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         i32.gt_s
        else
         i32.const 0
        end
        if (result i32)
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         local.tee $0
         global.get $build/stage/parser/inputLen
         i32.ge_s
         if (result i32)
          i32.const 0
         else
          local.get $0
          i32.const 73728
          i32.add
          i32.load8_u
         end
         i32.const 47
         i32.eq
        else
         i32.const 0
        end
        if
         i32.const 1760
         call $build/stage/parser/expectClose
         i32.eqz
         br_if $folding-inner3
         br $while-break|0
        end
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.ge_s
        if (result i32)
         i32.const 0
        else
         global.get $build/stage/parser/pos
         i32.const 73728
         i32.add
         i32.load8_u
        end
        i32.const 60
        i32.eq
        if (result i32)
         global.get $build/stage/parser/inputLen
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         i32.gt_s
        else
         i32.const 0
        end
        if (result i32)
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         local.tee $0
         global.get $build/stage/parser/inputLen
         i32.ge_s
         if (result i32)
          i32.const 0
         else
          local.get $0
          i32.const 73728
          i32.add
          i32.load8_u
         end
         i32.const 33
         i32.eq
        else
         i32.const 0
        end
        if
         call $build/stage/parser/skipComment
         i32.eqz
         br_if $folding-inner3
         br $while-continue|0
        end
        call $build/stage/parser/openElement
        local.tee $5
        i32.eqz
        br_if $folding-inner3
        block $__inlined_func$build/stage/parser/sliceEqStr$18 (result i32)
         i32.const 0
         local.set $0
         i32.const 0
         global.get $build/stage/parser/tagLen
         local.tee $6
         i32.const 1836
         i32.load
         i32.const 1
         i32.shr_u
         i32.ne
         br_if $__inlined_func$build/stage/parser/sliceEqStr$18
         drop
         global.get $build/stage/parser/tagOff
         local.set $7
         loop $for-loop|0
          local.get $0
          local.get $6
          i32.lt_s
          if
           i32.const 0
           local.get $7
           i32.const 65536
           i32.add
           local.get $0
           i32.add
           i32.load8_u
           local.get $0
           i32.const 1836
           i32.load
           i32.const 1
           i32.shr_u
           i32.ge_u
           if (result i32)
            i32.const -1
           else
            local.get $0
            i32.const 1
            i32.shl
            i32.const 1840
            i32.add
            i32.load16_u
           end
           i32.const 255
           i32.and
           i32.ne
           br_if $__inlined_func$build/stage/parser/sliceEqStr$18
           drop
           local.get $0
           i32.const 1
           i32.add
           local.set $0
           br $for-loop|0
          end
         end
         i32.const 1
        end
        if
         local.get $1
         br_if $folding-inner0
         i32.const 1
         local.set $1
         local.get $5
         i32.const 2
         i32.eq
         br_if $folding-inner1
         call $build/stage/parser/parseLimits
         i32.eqz
         br_if $folding-inner3
        else
         block $__inlined_func$build/stage/parser/sliceEqStr$19 (result i32)
          i32.const 0
          local.set $0
          i32.const 0
          global.get $build/stage/parser/tagLen
          local.tee $6
          i32.const 2156
          i32.load
          i32.const 1
          i32.shr_u
          i32.ne
          br_if $__inlined_func$build/stage/parser/sliceEqStr$19
          drop
          global.get $build/stage/parser/tagOff
          local.set $7
          loop $for-loop|00
           local.get $0
           local.get $6
           i32.lt_s
           if
            i32.const 0
            local.get $7
            i32.const 65536
            i32.add
            local.get $0
            i32.add
            i32.load8_u
            local.get $0
            i32.const 2156
            i32.load
            i32.const 1
            i32.shr_u
            i32.ge_u
            if (result i32)
             i32.const -1
            else
             local.get $0
             i32.const 1
             i32.shl
             i32.const 2160
             i32.add
             i32.load16_u
            end
            i32.const 255
            i32.and
            i32.ne
            br_if $__inlined_func$build/stage/parser/sliceEqStr$19
            drop
            local.get $0
            i32.const 1
            i32.add
            local.set $0
            br $for-loop|00
           end
          end
          i32.const 1
         end
         if
          local.get $4
          br_if $folding-inner0
          i32.const 1
          local.set $4
          local.get $5
          i32.const 2
          i32.eq
          br_if $while-continue|0
          call $build/stage/parser/parseConstitution
          i32.eqz
          br_if $folding-inner3
         else
          block $__inlined_func$build/stage/parser/sliceEqStr$20 (result i32)
           i32.const 0
           local.set $0
           i32.const 0
           global.get $build/stage/parser/tagLen
           local.tee $6
           i32.const 2268
           i32.load
           i32.const 1
           i32.shr_u
           i32.ne
           br_if $__inlined_func$build/stage/parser/sliceEqStr$20
           drop
           global.get $build/stage/parser/tagOff
           local.set $7
           loop $for-loop|01
            local.get $0
            local.get $6
            i32.lt_s
            if
             i32.const 0
             local.get $7
             i32.const 65536
             i32.add
             local.get $0
             i32.add
             i32.load8_u
             local.get $0
             i32.const 2268
             i32.load
             i32.const 1
             i32.shr_u
             i32.ge_u
             if (result i32)
              i32.const -1
             else
              local.get $0
              i32.const 1
              i32.shl
              i32.const 2272
              i32.add
              i32.load16_u
             end
             i32.const 255
             i32.and
             i32.ne
             br_if $__inlined_func$build/stage/parser/sliceEqStr$20
             drop
             local.get $0
             i32.const 1
             i32.add
             local.set $0
             br $for-loop|01
            end
           end
           i32.const 1
          end
          if
           local.get $2
           br_if $folding-inner0
           i32.const 1
           local.set $2
           i32.const 11
           local.get $5
           i32.const 2
           i32.eq
           br_if $folding-inner2
           drop
           call $build/stage/parser/parseCommands
           i32.eqz
           br_if $folding-inner3
          else
           block $__inlined_func$build/stage/parser/sliceEqStr$21 (result i32)
            i32.const 0
            local.set $0
            i32.const 0
            global.get $build/stage/parser/tagLen
            local.tee $6
            i32.const 2652
            i32.load
            i32.const 1
            i32.shr_u
            i32.ne
            br_if $__inlined_func$build/stage/parser/sliceEqStr$21
            drop
            global.get $build/stage/parser/tagOff
            local.set $7
            loop $for-loop|02
             local.get $0
             local.get $6
             i32.lt_s
             if
              i32.const 0
              local.get $7
              i32.const 65536
              i32.add
              local.get $0
              i32.add
              i32.load8_u
              local.get $0
              i32.const 2652
              i32.load
              i32.const 1
              i32.shr_u
              i32.ge_u
              if (result i32)
               i32.const -1
              else
               local.get $0
               i32.const 1
               i32.shl
               i32.const 2656
               i32.add
               i32.load16_u
              end
              i32.const 255
              i32.and
              i32.ne
              br_if $__inlined_func$build/stage/parser/sliceEqStr$21
              drop
              local.get $0
              i32.const 1
              i32.add
              local.set $0
              br $for-loop|02
             end
            end
            i32.const 1
           end
           if
            local.get $3
            br_if $folding-inner0
            i32.const 1
            local.set $3
            i32.const 12
            local.get $5
            i32.const 2
            i32.eq
            br_if $folding-inner2
            drop
            call $build/stage/parser/parseTasks
            i32.eqz
            br_if $folding-inner3
           else
            i32.const 14
            br $folding-inner2
           end
          end
         end
        end
        br $while-continue|0
       end
      end
      local.get $1
      i32.eqz
      br_if $folding-inner1
      local.get $2
      i32.eqz
      br_if $folding-inner1
      local.get $3
      i32.eqz
      br_if $folding-inner1
      i32.const 1
      return
     end
     i32.const 1
     br $folding-inner2
    end
    i32.const 4
   end
   local.set $0
   global.get $build/stage/parser/errCode
   i32.eqz
   if
    local.get $0
    global.set $build/stage/parser/errCode
    global.get $build/stage/parser/pos
    global.set $build/stage/parser/errOff
   end
  end
  i32.const 0
 )
 (func $~lib/array/Array<u32>#__get (param $0 i32) (param $1 i32) (result i32)
  local.get $1
  local.get $0
  i32.load offset=12
  i32.ge_u
  if
   i32.const 1280
   i32.const 1232
   i32.const 114
   i32.const 42
   call $~lib/builtins/abort
   unreachable
  end
  local.get $0
  i32.load offset=4
  local.get $1
  i32.const 2
  i32.shl
  i32.add
  i32.load
 )
 (func $build/stage/parser/sha256Hex32 (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  (local $10 i32)
  (local $11 i32)
  (local $12 i32)
  (local $13 i32)
  (local $14 i32)
  (local $15 i32)
  (local $16 i32)
  (local $17 i32)
  (local $18 i32)
  (local $19 i32)
  (local $20 i32)
  (local $21 i32)
  i32.const 1779033703
  local.set $8
  i32.const -1150833019
  local.set $9
  i32.const 1013904242
  local.set $10
  i32.const -1521486534
  local.set $11
  i32.const 1359893119
  local.set $12
  i32.const -1694144372
  local.set $13
  i32.const 528734635
  local.set $14
  i32.const 1541459225
  local.set $15
  global.get $build/stage/parser/inputLen
  i32.const 72
  i32.add
  i32.const 64
  i32.div_s
  i32.const 6
  i32.shl
  local.set $18
  global.get $build/stage/parser/shaW
  local.set $16
  loop $while-continue|0
   local.get $18
   local.get $19
   i32.gt_s
   if
    i32.const 0
    local.set $1
    loop $for-loop|1
     local.get $1
     i32.const 16
     i32.lt_s
     if
      local.get $19
      local.get $1
      i32.const 2
      i32.shl
      i32.add
      local.set $0
      i32.const 0
      local.set $3
      i32.const 0
      local.set $2
      loop $for-loop|2
       local.get $2
       i32.const 4
       i32.lt_s
       if
        local.get $0
        local.get $2
        i32.add
        local.tee $4
        global.get $build/stage/parser/inputLen
        i32.lt_s
        if (result i32)
         local.get $4
         i32.const 73728
         i32.add
         i32.load8_u
        else
         local.get $4
         global.get $build/stage/parser/inputLen
         i32.eq
         if (result i32)
          i32.const 128
         else
          local.get $4
          local.get $18
          i32.const 8
          i32.sub
          i32.ge_s
          if (result i32)
           global.get $build/stage/parser/inputLen
           i64.extend_i32_s
           i64.const 3
           i64.shl
           local.get $18
           i32.const 1
           i32.sub
           local.get $4
           i32.sub
           i32.const 3
           i32.shl
           i64.extend_i32_s
           i64.shr_u
           i64.const 255
           i64.and
           i32.wrap_i64
          else
           i32.const 0
          end
         end
        end
        local.get $3
        i32.const 8
        i32.shl
        i32.or
        local.set $3
        local.get $2
        i32.const 1
        i32.add
        local.set $2
        br $for-loop|2
       end
      end
      local.get $16
      local.get $1
      local.get $3
      call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $for-loop|1
     end
    end
    i32.const 16
    local.set $1
    loop $for-loop|3
     local.get $1
     i32.const 64
     i32.lt_s
     if
      local.get $16
      local.get $1
      i32.const 15
      i32.sub
      call $~lib/array/Array<u32>#__get
      i32.const 7
      i32.rotr
      local.get $16
      local.get $1
      i32.const 15
      i32.sub
      call $~lib/array/Array<u32>#__get
      i32.const 18
      i32.rotr
      i32.xor
      local.get $16
      local.get $1
      i32.const 15
      i32.sub
      call $~lib/array/Array<u32>#__get
      i32.const 3
      i32.shr_u
      i32.xor
      local.set $0
      local.get $16
      local.get $1
      local.get $16
      local.get $1
      i32.const 2
      i32.sub
      call $~lib/array/Array<u32>#__get
      i32.const 17
      i32.rotr
      local.get $16
      local.get $1
      i32.const 2
      i32.sub
      call $~lib/array/Array<u32>#__get
      i32.const 19
      i32.rotr
      i32.xor
      local.get $16
      local.get $1
      i32.const 2
      i32.sub
      call $~lib/array/Array<u32>#__get
      i32.const 10
      i32.shr_u
      i32.xor
      local.get $16
      local.get $1
      i32.const 16
      i32.sub
      call $~lib/array/Array<u32>#__get
      local.get $0
      i32.add
      local.get $16
      local.get $1
      i32.const 7
      i32.sub
      call $~lib/array/Array<u32>#__get
      i32.add
      i32.add
      call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $for-loop|3
     end
    end
    local.get $8
    local.set $5
    local.get $9
    local.set $1
    local.get $10
    local.set $0
    local.get $11
    local.set $7
    local.get $12
    local.set $4
    local.get $13
    local.set $2
    local.get $14
    local.set $3
    local.get $15
    local.set $6
    i32.const 0
    local.set $17
    loop $for-loop|4
     local.get $17
     i32.const 64
     i32.lt_s
     if
      i32.const 1632
      local.get $17
      call $~lib/array/Array<u32>#__get
      local.get $4
      i32.const 6
      i32.rotr
      local.get $4
      i32.const 11
      i32.rotr
      i32.xor
      local.get $4
      i32.const 25
      i32.rotr
      i32.xor
      local.get $6
      i32.add
      local.get $2
      local.get $4
      i32.and
      local.get $4
      i32.const -1
      i32.xor
      local.get $3
      i32.and
      i32.xor
      i32.add
      i32.add
      local.get $16
      local.get $17
      call $~lib/array/Array<u32>#__get
      i32.add
      local.set $20
      local.get $5
      i32.const 2
      i32.rotr
      local.get $5
      i32.const 13
      i32.rotr
      i32.xor
      local.get $5
      i32.const 22
      i32.rotr
      i32.xor
      local.get $0
      local.get $1
      i32.and
      local.get $1
      local.get $5
      i32.and
      local.get $0
      local.get $5
      i32.and
      i32.xor
      i32.xor
      i32.add
      local.set $21
      local.get $3
      local.set $6
      local.get $2
      local.set $3
      local.get $4
      local.set $2
      local.get $7
      local.get $20
      i32.add
      local.set $4
      local.get $0
      local.set $7
      local.get $1
      local.set $0
      local.get $5
      local.set $1
      local.get $20
      local.get $21
      i32.add
      local.set $5
      local.get $17
      i32.const 1
      i32.add
      local.set $17
      br $for-loop|4
     end
    end
    local.get $5
    local.get $8
    i32.add
    local.set $8
    local.get $1
    local.get $9
    i32.add
    local.set $9
    local.get $0
    local.get $10
    i32.add
    local.set $10
    local.get $7
    local.get $11
    i32.add
    local.set $11
    local.get $4
    local.get $12
    i32.add
    local.set $12
    local.get $2
    local.get $13
    i32.add
    local.set $13
    local.get $3
    local.get $14
    i32.add
    local.set $14
    local.get $6
    local.get $15
    i32.add
    local.set $15
    local.get $19
    i32.const -64
    i32.sub
    local.set $19
    br $while-continue|0
   end
  end
  global.get $build/stage/parser/poolPos
  i32.const 32
  i32.add
  i32.const 4096
  i32.gt_s
  if
   i32.const -1
   local.set $0
  else
   global.get $build/stage/parser/poolPos
   local.set $0
   global.get $build/stage/parser/poolPos
   i32.const 32
   i32.add
   global.set $build/stage/parser/poolPos
  end
  local.get $0
  local.tee $1
  i32.const 0
  i32.lt_s
  if
   i32.const -1
   return
  end
  global.get $build/stage/parser/shaHv
  local.tee $4
  i32.const 0
  local.get $8
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
  local.get $4
  i32.const 1
  local.get $9
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
  local.get $4
  i32.const 2
  local.get $10
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
  local.get $4
  i32.const 3
  local.get $11
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
  i32.const 0
  local.set $3
  i32.const 0
  local.set $0
  loop $for-loop|5
   local.get $0
   i32.const 4
   i32.lt_s
   if
    local.get $4
    local.get $0
    call $~lib/array/Array<u32>#__get
    local.set $5
    i32.const 28
    local.set $2
    loop $for-loop|6
     local.get $2
     i32.const 0
     i32.ge_s
     if
      local.get $1
      i32.const 65536
      i32.add
      local.get $3
      i32.add
      local.get $5
      local.get $2
      i32.shr_u
      i32.const 15
      i32.and
      local.tee $6
      i32.const 2844
      i32.load
      i32.const 1
      i32.shr_u
      i32.ge_u
      if (result i32)
       i32.const -1
      else
       local.get $6
       i32.const 1
       i32.shl
       i32.const 2848
       i32.add
       i32.load16_u
      end
      i32.store8
      local.get $3
      i32.const 1
      i32.add
      local.set $3
      local.get $2
      i32.const 4
      i32.sub
      local.set $2
      br $for-loop|6
     end
    end
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|5
   end
  end
  local.get $1
 )
 (func $build/stage/parser/parseMXML (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  i32.const 0
  global.set $build/stage/parser/pos
  local.get $0
  global.set $build/stage/parser/inputLen
  i32.const 0
  global.set $build/stage/parser/errCode
  i32.const 0
  global.set $build/stage/parser/errOff
  i32.const 0
  global.set $build/stage/parser/poolPos
  global.get $build/stage/parser/doc
  i32.const 0
  i32.store
  global.get $build/stage/parser/doc
  i32.const 0
  i32.store offset=4
  global.get $build/stage/parser/doc
  i32.const 0
  i32.store offset=12
  global.get $build/stage/parser/doc
  i32.const 0
  i32.store offset=16
  global.get $build/stage/parser/doc
  i32.load offset=8
  local.tee $1
  i32.const 0
  i32.store
  local.get $1
  i32.const 0
  i32.store offset=4
  local.get $1
  i32.load offset=8
  i32.const 0
  i32.store
  local.get $1
  i32.load offset=8
  i32.const 0
  i32.store offset=4
  local.get $1
  i32.load offset=8
  i32.const 0
  i32.store offset=8
  local.get $1
  i32.load offset=8
  i32.const 256
  i32.store offset=12
  local.get $1
  i32.load offset=8
  i32.const 64
  i32.store offset=16
  local.get $1
  i32.const 0
  i32.store offset=12
  local.get $1
  i32.const 0
  i32.store offset=28
  local.get $1
  i32.const 0
  i32.store offset=36
  local.get $0
  i32.const 0
  i32.lt_s
  local.get $0
  i32.const 32768
  i32.gt_s
  i32.or
  if
   i32.const 13
   global.set $build/stage/parser/errCode
   i32.const 0
   global.set $build/stage/parser/errOff
   i32.const 69632
   i32.const 13
   i32.store
   i32.const 69636
   i32.const 0
   i32.store
   i32.const 69640
   global.get $build/stage/parser/doc
   i32.load offset=8
   i32.load offset=28
   i32.store
   i32.const 69644
   global.get $build/stage/parser/doc
   i32.load offset=8
   i32.load offset=36
   i32.store
   i32.const 69648
   global.get $build/stage/parser/doc
   i32.load offset=8
   i32.load offset=12
   i32.store
   i32.const 13
   return
  end
  loop $while-continue|0
   global.get $build/stage/parser/pos
   global.get $build/stage/parser/inputLen
   i32.lt_s
   if (result i32)
    global.get $build/stage/parser/pos
    global.get $build/stage/parser/inputLen
    i32.ge_s
    if (result i32)
     i32.const 0
    else
     global.get $build/stage/parser/pos
     i32.const 73728
     i32.add
     i32.load8_u
    end
    i32.const 255
    i32.and
    local.tee $0
    i32.const 9
    i32.eq
    local.get $0
    i32.const 32
    i32.eq
    i32.or
    local.get $0
    i32.const 10
    i32.eq
    i32.or
    local.get $0
    i32.const 13
    i32.eq
    i32.or
   else
    i32.const 0
   end
   if
    global.get $build/stage/parser/pos
    i32.const 1
    i32.add
    global.set $build/stage/parser/pos
    br $while-continue|0
   end
  end
  block $folding-inner3
   block $folding-inner2 (result i32)
    block $folding-inner1
     block $folding-inner0
      global.get $build/stage/parser/inputLen
      global.get $build/stage/parser/pos
      i32.const 1
      i32.add
      i32.gt_s
      if (result i32)
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.ge_s
       if (result i32)
        i32.const 0
       else
        global.get $build/stage/parser/pos
        i32.const 73728
        i32.add
        i32.load8_u
       end
       i32.const 60
       i32.eq
      else
       i32.const 0
      end
      if (result i32)
       global.get $build/stage/parser/pos
       i32.const 1
       i32.add
       local.tee $0
       global.get $build/stage/parser/inputLen
       i32.ge_s
       if (result i32)
        i32.const 0
       else
        local.get $0
        i32.const 73728
        i32.add
        i32.load8_u
       end
       i32.const 63
       i32.eq
      else
       i32.const 0
      end
      br_if $folding-inner0
      call $build/stage/parser/openElement
      local.tee $1
      i32.eqz
      br_if $folding-inner3
      i32.const 2
      block $__inlined_func$build/stage/parser/sliceEqStr$22 (result i32)
       i32.const 0
       local.set $0
       i32.const 0
       global.get $build/stage/parser/tagLen
       local.tee $2
       i32.const 1676
       i32.load
       i32.const 1
       i32.shr_u
       i32.ne
       br_if $__inlined_func$build/stage/parser/sliceEqStr$22
       drop
       global.get $build/stage/parser/tagOff
       local.set $3
       loop $for-loop|0
        local.get $0
        local.get $2
        i32.lt_s
        if
         i32.const 0
         local.get $3
         i32.const 65536
         i32.add
         local.get $0
         i32.add
         i32.load8_u
         local.get $0
         i32.const 1676
         i32.load
         i32.const 1
         i32.shr_u
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $0
          i32.const 1
          i32.shl
          i32.const 1680
          i32.add
          i32.load16_u
         end
         i32.const 255
         i32.and
         i32.ne
         br_if $__inlined_func$build/stage/parser/sliceEqStr$22
         drop
         local.get $0
         i32.const 1
         i32.add
         local.set $0
         br $for-loop|0
        end
       end
       i32.const 1
      end
      i32.eqz
      br_if $folding-inner2
      drop
      i32.const 3
      i32.const 1712
      call $build/stage/parser/findAttr
      local.tee $0
      i32.const 0
      i32.lt_s
      if (result i32)
       i32.const 0
      else
       global.get $build/stage/parser/attrValLen
       local.get $0
       call $~lib/array/Array<i32>#__get
      end
      i32.eqz
      br_if $folding-inner2
      drop
      global.get $build/stage/parser/doc
      global.get $build/stage/parser/attrValOff
      local.get $0
      call $~lib/array/Array<i32>#__get
      i32.store
      global.get $build/stage/parser/doc
      global.get $build/stage/parser/attrValLen
      local.get $0
      call $~lib/array/Array<i32>#__get
      i32.store offset=4
      local.get $1
      i32.const 2
      i32.eq
      br_if $folding-inner1
      loop $while-continue|01
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.lt_s
       if (result i32)
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.ge_s
        if (result i32)
         i32.const 0
        else
         global.get $build/stage/parser/pos
         i32.const 73728
         i32.add
         i32.load8_u
        end
        i32.const 255
        i32.and
        local.tee $0
        i32.const 9
        i32.eq
        local.get $0
        i32.const 32
        i32.eq
        i32.or
        local.get $0
        i32.const 10
        i32.eq
        i32.or
        local.get $0
        i32.const 13
        i32.eq
        i32.or
       else
        i32.const 0
       end
       if
        global.get $build/stage/parser/pos
        i32.const 1
        i32.add
        global.set $build/stage/parser/pos
        br $while-continue|01
       end
      end
      global.get $build/stage/parser/pos
      global.get $build/stage/parser/inputLen
      i32.ge_s
      local.tee $0
      br_if $folding-inner1
      local.get $0
      if (result i32)
       i32.const 0
      else
       global.get $build/stage/parser/pos
       i32.const 73728
       i32.add
       i32.load8_u
      end
      i32.const 60
      i32.eq
      if (result i32)
       global.get $build/stage/parser/inputLen
       global.get $build/stage/parser/pos
       i32.const 1
       i32.add
       i32.gt_s
      else
       i32.const 0
      end
      if (result i32)
       global.get $build/stage/parser/pos
       i32.const 1
       i32.add
       local.tee $0
       global.get $build/stage/parser/inputLen
       i32.ge_s
       if (result i32)
        i32.const 0
       else
        local.get $0
        i32.const 73728
        i32.add
        i32.load8_u
       end
       i32.const 33
       i32.eq
      else
       i32.const 0
      end
      if
       call $build/stage/parser/skipComment
       i32.eqz
       br_if $folding-inner3
       loop $while-continue|02
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.lt_s
        if (result i32)
         global.get $build/stage/parser/pos
         global.get $build/stage/parser/inputLen
         i32.ge_s
         if (result i32)
          i32.const 0
         else
          global.get $build/stage/parser/pos
          i32.const 73728
          i32.add
          i32.load8_u
         end
         i32.const 255
         i32.and
         local.tee $0
         i32.const 9
         i32.eq
         local.get $0
         i32.const 32
         i32.eq
         i32.or
         local.get $0
         i32.const 10
         i32.eq
         i32.or
         local.get $0
         i32.const 13
         i32.eq
         i32.or
        else
         i32.const 0
        end
        if
         global.get $build/stage/parser/pos
         i32.const 1
         i32.add
         global.set $build/stage/parser/pos
         br $while-continue|02
        end
       end
      end
      call $build/stage/parser/openElement
      local.tee $1
      i32.eqz
      br_if $folding-inner3
      block $__inlined_func$build/stage/parser/sliceEqStr$23 (result i32)
       i32.const 0
       local.set $0
       i32.const 0
       global.get $build/stage/parser/tagLen
       local.tee $2
       i32.const 1756
       i32.load
       i32.const 1
       i32.shr_u
       i32.ne
       br_if $__inlined_func$build/stage/parser/sliceEqStr$23
       drop
       global.get $build/stage/parser/tagOff
       local.set $3
       loop $for-loop|00
        local.get $0
        local.get $2
        i32.lt_s
        if
         i32.const 0
         local.get $3
         i32.const 65536
         i32.add
         local.get $0
         i32.add
         i32.load8_u
         local.get $0
         i32.const 1756
         i32.load
         i32.const 1
         i32.shr_u
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $0
          i32.const 1
          i32.shl
          i32.const 1760
          i32.add
          i32.load16_u
         end
         i32.const 255
         i32.and
         i32.ne
         br_if $__inlined_func$build/stage/parser/sliceEqStr$23
         drop
         local.get $0
         i32.const 1
         i32.add
         local.set $0
         br $for-loop|00
        end
       end
       i32.const 1
      end
      i32.eqz
      br_if $folding-inner1
      i32.const 1808
      call $build/stage/parser/requireAttr
      i32.eqz
      br_if $folding-inner3
      global.get $build/stage/parser/doc
      i32.load offset=8
      global.get $build/stage/parser/valOff
      i32.store
      global.get $build/stage/parser/doc
      i32.load offset=8
      global.get $build/stage/parser/valLen
      i32.store offset=4
      local.get $1
      i32.const 2
      i32.eq
      br_if $folding-inner1
      call $build/stage/parser/parseRuntime
      i32.eqz
      br_if $folding-inner3
      loop $while-continue|03
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.lt_s
       if (result i32)
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.ge_s
        if (result i32)
         i32.const 0
        else
         global.get $build/stage/parser/pos
         i32.const 73728
         i32.add
         i32.load8_u
        end
        i32.const 255
        i32.and
        local.tee $0
        i32.const 9
        i32.eq
        local.get $0
        i32.const 32
        i32.eq
        i32.or
        local.get $0
        i32.const 10
        i32.eq
        i32.or
        local.get $0
        i32.const 13
        i32.eq
        i32.or
       else
        i32.const 0
       end
       if
        global.get $build/stage/parser/pos
        i32.const 1
        i32.add
        global.set $build/stage/parser/pos
        br $while-continue|03
       end
      end
      i32.const 1680
      call $build/stage/parser/expectClose
      i32.eqz
      br_if $folding-inner3
      loop $while-continue|04
       global.get $build/stage/parser/pos
       global.get $build/stage/parser/inputLen
       i32.lt_s
       if (result i32)
        global.get $build/stage/parser/pos
        global.get $build/stage/parser/inputLen
        i32.ge_s
        if (result i32)
         i32.const 0
        else
         global.get $build/stage/parser/pos
         i32.const 73728
         i32.add
         i32.load8_u
        end
        i32.const 255
        i32.and
        local.tee $0
        i32.const 9
        i32.eq
        local.get $0
        i32.const 32
        i32.eq
        i32.or
        local.get $0
        i32.const 10
        i32.eq
        i32.or
        local.get $0
        i32.const 13
        i32.eq
        i32.or
       else
        i32.const 0
       end
       if
        global.get $build/stage/parser/pos
        i32.const 1
        i32.add
        global.set $build/stage/parser/pos
        br $while-continue|04
       end
      end
      global.get $build/stage/parser/pos
      global.get $build/stage/parser/inputLen
      i32.lt_s
      br_if $folding-inner0
      i32.const 13
      call $build/stage/parser/sha256Hex32
      local.tee $0
      i32.const 0
      i32.lt_s
      br_if $folding-inner2
      drop
      global.get $build/stage/parser/doc
      local.get $0
      i32.store offset=12
      global.get $build/stage/parser/doc
      i32.const 32
      i32.store offset=16
      i32.const 69632
      global.get $build/stage/parser/errCode
      i32.store
      i32.const 69636
      global.get $build/stage/parser/errOff
      i32.store
      i32.const 69640
      global.get $build/stage/parser/doc
      i32.load offset=8
      i32.load offset=28
      i32.store
      i32.const 69644
      global.get $build/stage/parser/doc
      i32.load offset=8
      i32.load offset=36
      i32.store
      i32.const 69648
      global.get $build/stage/parser/doc
      i32.load offset=8
      i32.load offset=12
      i32.store
      i32.const 0
      return
     end
     i32.const 1
     br $folding-inner2
    end
    i32.const 4
   end
   local.set $0
   global.get $build/stage/parser/errCode
   i32.eqz
   if
    local.get $0
    global.set $build/stage/parser/errCode
    global.get $build/stage/parser/pos
    global.set $build/stage/parser/errOff
   end
  end
  i32.const 69632
  global.get $build/stage/parser/errCode
  i32.store
  i32.const 69636
  global.get $build/stage/parser/errOff
  i32.store
  i32.const 69640
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=28
  i32.store
  i32.const 69644
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=36
  i32.store
  i32.const 69648
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=12
  i32.store
  global.get $build/stage/parser/errCode
 )
 (func $build/stage/parser/getErrorOffset (result i32)
  global.get $build/stage/parser/errOff
 )
 (func $build/stage/diagnostics/setDiagnostic (param $0 i32) (param $1 i32) (param $2 i32)
  local.get $0
  global.set $build/stage/diagnostics/diagCode
  local.get $1
  global.set $build/stage/diagnostics/diagOffset
  local.get $2
  global.set $build/stage/diagnostics/diagStage
 )
 (func $build/stage/parser/getDoc (result i32)
  global.get $build/stage/parser/doc
 )
 (func $build/stage/validator/findTaskIndex (param $0 i32) (param $1 i32) (param $2 i32) (result i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  loop $for-loop|0
   local.get $4
   local.get $0
   i32.load offset=8
   local.tee $3
   i32.load offset=36
   i32.lt_s
   if
    block $__inlined_func$build/stage/parser/sliceEq$427 (result i32)
     local.get $3
     i32.load offset=32
     local.get $4
     call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
     local.tee $3
     i32.load
     local.set $5
     i32.const 0
     local.get $3
     i32.load offset=4
     local.tee $6
     local.get $2
     i32.ne
     br_if $__inlined_func$build/stage/parser/sliceEq$427
     drop
     i32.const 0
     local.set $3
     loop $for-loop|00
      local.get $3
      local.get $6
      i32.lt_s
      if
       i32.const 0
       local.get $5
       i32.const 65536
       i32.add
       local.get $3
       i32.add
       i32.load8_u
       local.get $1
       i32.const 65536
       i32.add
       local.get $3
       i32.add
       i32.load8_u
       i32.ne
       br_if $__inlined_func$build/stage/parser/sliceEq$427
       drop
       local.get $3
       i32.const 1
       i32.add
       local.set $3
       br $for-loop|00
      end
     end
     i32.const 1
    end
    if
     local.get $4
     return
    end
    local.get $4
    i32.const 1
    i32.add
    local.set $4
    br $for-loop|0
   end
  end
  i32.const -1
 )
 (func $~lib/array/Array<bool>#__set (param $0 i32) (param $1 i32) (param $2 i32)
  (local $3 i32)
  local.get $1
  local.get $0
  i32.load offset=12
  i32.ge_u
  if
   local.get $1
   i32.const 0
   i32.lt_s
   if
    i32.const 1280
    i32.const 1232
    i32.const 130
    i32.const 22
    call $~lib/builtins/abort
    unreachable
   end
   local.get $0
   local.get $1
   i32.const 1
   i32.add
   local.tee $3
   i32.const 0
   call $~lib/array/ensureCapacity
   local.get $0
   local.get $3
   i32.store offset=12
  end
  local.get $0
  i32.load offset=4
  local.get $1
  i32.add
  local.get $2
  i32.store8
 )
 (func $~lib/array/Array<bool>#__get (param $0 i32) (param $1 i32) (result i32)
  local.get $1
  local.get $0
  i32.load offset=12
  i32.ge_u
  if
   i32.const 1280
   i32.const 1232
   i32.const 114
   i32.const 42
   call $~lib/builtins/abort
   unreachable
  end
  local.get $0
  i32.load offset=4
  local.get $1
  i32.add
  i32.load8_u
 )
 (func $build/stage/validator/dfs (param $0 i32) (param $1 i32) (result i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  global.get $build/stage/validator/visiting
  local.get $1
  call $~lib/array/Array<bool>#__get
  if
   i32.const 0
   return
  end
  global.get $build/stage/validator/visited
  local.get $1
  call $~lib/array/Array<bool>#__get
  if
   i32.const 1
   return
  end
  global.get $build/stage/validator/visiting
  local.get $1
  i32.const 1
  call $~lib/array/Array<bool>#__set
  local.get $0
  i32.load offset=8
  i32.load offset=32
  local.get $1
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  local.set $3
  loop $for-loop|0
   local.get $2
   local.get $3
   i32.load offset=16
   i32.lt_s
   if
    local.get $0
    local.get $3
    i32.load offset=20
    local.get $2
    call $~lib/array/Array<i32>#__get
    local.get $3
    i32.load offset=24
    local.get $2
    call $~lib/array/Array<i32>#__get
    call $build/stage/validator/findTaskIndex
    local.tee $4
    i32.const 0
    i32.ge_s
    if
     local.get $0
     local.get $4
     call $build/stage/validator/dfs
     i32.eqz
     if
      i32.const 0
      return
     end
    end
    local.get $2
    i32.const 1
    i32.add
    local.set $2
    br $for-loop|0
   end
  end
  global.get $build/stage/validator/visiting
  local.get $1
  i32.const 0
  call $~lib/array/Array<bool>#__set
  global.get $build/stage/validator/visited
  local.get $1
  i32.const 1
  call $~lib/array/Array<bool>#__set
  i32.const 1
 )
 (func $build/stage/validator/validateMXML (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  local.get $0
  i32.load offset=8
  local.tee $4
  i32.load offset=8
  local.tee $1
  i32.load
  i32.const 0
  i32.le_s
  if
   i32.const 16
   return
  end
  local.get $1
  i32.load offset=4
  i32.const 0
  i32.lt_s
  if
   i32.const 16
   return
  end
  local.get $1
  i32.load offset=8
  i32.const 0
  i32.le_s
  if
   i32.const 17
   return
  end
  local.get $4
  i32.load offset=36
  local.get $1
  i32.load offset=12
  i32.gt_s
  if
   i32.const 18
   return
  end
  loop $for-loop|0
   local.get $5
   local.get $4
   i32.load offset=36
   i32.lt_s
   if
    block $__inlined_func$build/stage/validator/findCommandIndex$816 (result i32)
     local.get $4
     i32.load offset=32
     local.get $5
     call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
     local.tee $1
     i32.load offset=8
     local.set $2
     local.get $1
     i32.load offset=12
     local.set $6
     i32.const 0
     local.set $1
     loop $for-loop|00
      local.get $1
      local.get $0
      i32.load offset=8
      local.tee $3
      i32.load offset=28
      i32.lt_s
      if
       local.get $1
       block $__inlined_func$build/stage/parser/sliceEq$420 (result i32)
        local.get $3
        i32.load offset=24
        local.get $1
        call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
        local.tee $3
        i32.load
        local.set $7
        i32.const 0
        local.get $6
        local.get $3
        i32.load offset=4
        local.tee $8
        i32.ne
        br_if $__inlined_func$build/stage/parser/sliceEq$420
        drop
        i32.const 0
        local.set $3
        loop $for-loop|001
         local.get $3
         local.get $8
         i32.lt_s
         if
          i32.const 0
          local.get $7
          i32.const 65536
          i32.add
          local.get $3
          i32.add
          i32.load8_u
          local.get $2
          i32.const 65536
          i32.add
          local.get $3
          i32.add
          i32.load8_u
          i32.ne
          br_if $__inlined_func$build/stage/parser/sliceEq$420
          drop
          local.get $3
          i32.const 1
          i32.add
          local.set $3
          br $for-loop|001
         end
        end
        i32.const 1
       end
       br_if $__inlined_func$build/stage/validator/findCommandIndex$816
       drop
       local.get $1
       i32.const 1
       i32.add
       local.set $1
       br $for-loop|00
      end
     end
     i32.const -1
    end
    i32.const 0
    i32.lt_s
    if
     i32.const 19
     return
    end
    local.get $5
    i32.const 1
    i32.add
    local.set $5
    br $for-loop|0
   end
  end
  i32.const 0
  local.set $5
  loop $for-loop|1
   local.get $5
   local.get $4
   i32.load offset=36
   i32.lt_s
   if
    local.get $4
    i32.load offset=32
    local.get $5
    call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
    local.set $3
    i32.const 0
    local.set $1
    loop $for-loop|2
     local.get $1
     local.get $3
     i32.load offset=16
     i32.lt_s
     if
      block $__inlined_func$build/stage/parser/sliceEq$456 (result i32)
       local.get $3
       i32.load
       local.set $6
       local.get $3
       i32.load offset=4
       local.set $7
       local.get $3
       i32.load offset=20
       local.get $1
       call $~lib/array/Array<i32>#__get
       local.set $8
       i32.const 0
       local.get $3
       i32.load offset=24
       local.get $1
       call $~lib/array/Array<i32>#__get
       local.get $7
       i32.ne
       br_if $__inlined_func$build/stage/parser/sliceEq$456
       drop
       i32.const 0
       local.set $2
       loop $for-loop|002
        local.get $2
        local.get $7
        i32.lt_s
        if
         i32.const 0
         local.get $6
         i32.const 65536
         i32.add
         local.get $2
         i32.add
         i32.load8_u
         local.get $8
         i32.const 65536
         i32.add
         local.get $2
         i32.add
         i32.load8_u
         i32.ne
         br_if $__inlined_func$build/stage/parser/sliceEq$456
         drop
         local.get $2
         i32.const 1
         i32.add
         local.set $2
         br $for-loop|002
        end
       end
       i32.const 1
      end
      if
       i32.const 20
       return
      end
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $for-loop|2
     end
    end
    local.get $5
    i32.const 1
    i32.add
    local.set $5
    br $for-loop|1
   end
  end
  i32.const 0
  local.set $3
  loop $for-loop|3
   local.get $3
   local.get $4
   i32.load offset=36
   i32.lt_s
   if
    local.get $4
    i32.load offset=32
    local.get $3
    call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
    local.set $1
    i32.const 0
    local.set $2
    loop $for-loop|4
     local.get $2
     local.get $1
     i32.load offset=16
     i32.lt_s
     if
      local.get $0
      local.get $1
      i32.load offset=20
      local.get $2
      call $~lib/array/Array<i32>#__get
      local.get $1
      i32.load offset=24
      local.get $2
      call $~lib/array/Array<i32>#__get
      call $build/stage/validator/findTaskIndex
      i32.const 0
      i32.lt_s
      if
       i32.const 22
       return
      end
      local.get $2
      i32.const 1
      i32.add
      local.set $2
      br $for-loop|4
     end
    end
    local.get $3
    i32.const 1
    i32.add
    local.set $3
    br $for-loop|3
   end
  end
  i32.const 0
  local.set $2
  loop $for-loop|5
   local.get $2
   i32.const 256
   i32.lt_s
   if
    global.get $build/stage/validator/visiting
    local.get $2
    i32.const 0
    call $~lib/array/Array<bool>#__set
    global.get $build/stage/validator/visited
    local.get $2
    i32.const 0
    call $~lib/array/Array<bool>#__set
    local.get $2
    i32.const 1
    i32.add
    local.set $2
    br $for-loop|5
   end
  end
  i32.const 0
  local.set $2
  loop $for-loop|6
   local.get $2
   local.get $4
   i32.load offset=36
   i32.lt_s
   if
    local.get $0
    local.get $2
    call $build/stage/validator/dfs
    i32.eqz
    if
     i32.const 21
     return
    end
    local.get $2
    i32.const 1
    i32.add
    local.set $2
    br $for-loop|6
   end
  end
  i32.const 0
 )
 (func $build/stage/codegen/cgEscapedSlice (param $0 i32) (param $1 i32) (result i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  block $folding-inner0
   loop $for-loop|0
    local.get $1
    local.get $3
    i32.gt_s
    if
     local.get $0
     i32.const 65536
     i32.add
     local.get $3
     i32.add
     i32.load8_u
     local.tee $2
     i32.const 34
     i32.eq
     if (result i32)
      block $__inlined_func$build/stage/codegen/cgStr$24 (result i32)
       i32.const 0
       local.set $2
       loop $for-loop|00
        i32.const 3276
        i32.load
        i32.const 1
        i32.shr_u
        local.tee $4
        local.get $2
        i32.gt_s
        if
         i32.const 0
         block $__inlined_func$build/stage/codegen/cgByte$463 (result i32)
          local.get $2
          local.get $4
          i32.ge_u
          if (result i32)
           i32.const -1
          else
           local.get $2
           i32.const 1
           i32.shl
           i32.const 3280
           i32.add
           i32.load16_u
          end
          local.set $4
          i32.const 0
          global.get $build/stage/codegen/cgPos
          i32.const 16384
          i32.ge_s
          br_if $__inlined_func$build/stage/codegen/cgByte$463
          drop
          global.get $build/stage/codegen/cgPos
          i32.const 106496
          i32.add
          local.get $4
          i32.store8
          global.get $build/stage/codegen/cgPos
          i32.const 1
          i32.add
          global.set $build/stage/codegen/cgPos
          i32.const 1
         end
         i32.eqz
         br_if $__inlined_func$build/stage/codegen/cgStr$24
         drop
         local.get $2
         i32.const 1
         i32.add
         local.set $2
         br $for-loop|00
        end
       end
       i32.const 1
      end
     else
      local.get $2
      i32.const 92
      i32.eq
      if (result i32)
       block $__inlined_func$build/stage/codegen/cgStr$25 (result i32)
        i32.const 0
        local.set $2
        loop $for-loop|01
         i32.const 3308
         i32.load
         i32.const 1
         i32.shr_u
         local.tee $4
         local.get $2
         i32.gt_s
         if
          i32.const 0
          block $__inlined_func$build/stage/codegen/cgByte$4632 (result i32)
           local.get $2
           local.get $4
           i32.ge_u
           if (result i32)
            i32.const -1
           else
            local.get $2
            i32.const 1
            i32.shl
            i32.const 3312
            i32.add
            i32.load16_u
           end
           local.set $4
           i32.const 0
           global.get $build/stage/codegen/cgPos
           i32.const 16384
           i32.ge_s
           br_if $__inlined_func$build/stage/codegen/cgByte$4632
           drop
           global.get $build/stage/codegen/cgPos
           i32.const 106496
           i32.add
           local.get $4
           i32.store8
           global.get $build/stage/codegen/cgPos
           i32.const 1
           i32.add
           global.set $build/stage/codegen/cgPos
           i32.const 1
          end
          i32.eqz
          br_if $__inlined_func$build/stage/codegen/cgStr$25
          drop
          local.get $2
          i32.const 1
          i32.add
          local.set $2
          br $for-loop|01
         end
        end
        i32.const 1
       end
      else
       local.get $2
       i32.const 10
       i32.eq
       if (result i32)
        block $__inlined_func$build/stage/codegen/cgStr$26 (result i32)
         i32.const 0
         local.set $2
         loop $for-loop|02
          i32.const 3340
          i32.load
          i32.const 1
          i32.shr_u
          local.tee $4
          local.get $2
          i32.gt_s
          if
           i32.const 0
           block $__inlined_func$build/stage/codegen/cgByte$4633 (result i32)
            local.get $2
            local.get $4
            i32.ge_u
            if (result i32)
             i32.const -1
            else
             local.get $2
             i32.const 1
             i32.shl
             i32.const 3344
             i32.add
             i32.load16_u
            end
            local.set $4
            i32.const 0
            global.get $build/stage/codegen/cgPos
            i32.const 16384
            i32.ge_s
            br_if $__inlined_func$build/stage/codegen/cgByte$4633
            drop
            global.get $build/stage/codegen/cgPos
            i32.const 106496
            i32.add
            local.get $4
            i32.store8
            global.get $build/stage/codegen/cgPos
            i32.const 1
            i32.add
            global.set $build/stage/codegen/cgPos
            i32.const 1
           end
           i32.eqz
           br_if $__inlined_func$build/stage/codegen/cgStr$26
           drop
           local.get $2
           i32.const 1
           i32.add
           local.set $2
           br $for-loop|02
          end
         end
         i32.const 1
        end
       else
        local.get $2
        i32.const 13
        i32.eq
        if (result i32)
         block $__inlined_func$build/stage/codegen/cgStr$27 (result i32)
          i32.const 0
          local.set $2
          loop $for-loop|03
           i32.const 3372
           i32.load
           i32.const 1
           i32.shr_u
           local.tee $4
           local.get $2
           i32.gt_s
           if
            i32.const 0
            block $__inlined_func$build/stage/codegen/cgByte$4634 (result i32)
             local.get $2
             local.get $4
             i32.ge_u
             if (result i32)
              i32.const -1
             else
              local.get $2
              i32.const 1
              i32.shl
              i32.const 3376
              i32.add
              i32.load16_u
             end
             local.set $4
             i32.const 0
             global.get $build/stage/codegen/cgPos
             i32.const 16384
             i32.ge_s
             br_if $__inlined_func$build/stage/codegen/cgByte$4634
             drop
             global.get $build/stage/codegen/cgPos
             i32.const 106496
             i32.add
             local.get $4
             i32.store8
             global.get $build/stage/codegen/cgPos
             i32.const 1
             i32.add
             global.set $build/stage/codegen/cgPos
             i32.const 1
            end
            i32.eqz
            br_if $__inlined_func$build/stage/codegen/cgStr$27
            drop
            local.get $2
            i32.const 1
            i32.add
            local.set $2
            br $for-loop|03
           end
          end
          i32.const 1
         end
        else
         local.get $2
         i32.const 9
         i32.eq
         if (result i32)
          block $__inlined_func$build/stage/codegen/cgStr$28 (result i32)
           i32.const 0
           local.set $2
           loop $for-loop|04
            i32.const 3404
            i32.load
            i32.const 1
            i32.shr_u
            local.tee $4
            local.get $2
            i32.gt_s
            if
             i32.const 0
             block $__inlined_func$build/stage/codegen/cgByte$4635 (result i32)
              local.get $2
              local.get $4
              i32.ge_u
              if (result i32)
               i32.const -1
              else
               local.get $2
               i32.const 1
               i32.shl
               i32.const 3408
               i32.add
               i32.load16_u
              end
              local.set $4
              i32.const 0
              global.get $build/stage/codegen/cgPos
              i32.const 16384
              i32.ge_s
              br_if $__inlined_func$build/stage/codegen/cgByte$4635
              drop
              global.get $build/stage/codegen/cgPos
              i32.const 106496
              i32.add
              local.get $4
              i32.store8
              global.get $build/stage/codegen/cgPos
              i32.const 1
              i32.add
              global.set $build/stage/codegen/cgPos
              i32.const 1
             end
             i32.eqz
             br_if $__inlined_func$build/stage/codegen/cgStr$28
             drop
             local.get $2
             i32.const 1
             i32.add
             local.set $2
             br $for-loop|04
            end
           end
           i32.const 1
          end
         else
          global.get $build/stage/codegen/cgPos
          i32.const 16384
          i32.ge_s
          if (result i32)
           i32.const 0
          else
           global.get $build/stage/codegen/cgPos
           i32.const 106496
           i32.add
           local.get $2
           i32.store8
           global.get $build/stage/codegen/cgPos
           i32.const 1
           i32.add
           global.set $build/stage/codegen/cgPos
           i32.const 1
          end
         end
        end
       end
      end
     end
     i32.eqz
     br_if $folding-inner0
     local.get $3
     i32.const 1
     i32.add
     local.set $3
     br $for-loop|0
    end
   end
   i32.const 1
   return
  end
  i32.const 0
 )
 (func $build/stage/codegen/cgInt (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  local.get $0
  i32.eqz
  if
   block $__inlined_func$build/stage/codegen/cgStr$29 (result i32)
    i32.const 0
    local.set $0
    loop $for-loop|0
     i32.const 3740
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $1
     local.get $0
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$463 (result i32)
       local.get $0
       local.get $1
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $0
        i32.const 1
        i32.shl
        i32.const 3744
        i32.add
        i32.load16_u
       end
       local.set $1
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$463
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $1
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$29
      drop
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|0
     end
    end
    i32.const 1
   end
   return
  end
  local.get $0
  i32.const 0
  i32.lt_s
  if
   i32.const 1
   local.set $2
   i32.const 0
   local.get $0
   i32.sub
   local.set $0
  end
  global.get $build/stage/codegen/cgDigits
  local.set $3
  loop $while-continue|0
   local.get $0
   i32.const 0
   i32.gt_s
   if
    local.get $3
    local.get $1
    local.get $0
    i32.const 10
    i32.rem_s
    i32.const 48
    i32.add
    call $~lib/array/Array<bool>#__set
    local.get $0
    i32.const 10
    i32.div_s
    local.set $0
    local.get $1
    i32.const 1
    i32.add
    local.set $1
    br $while-continue|0
   end
  end
  local.get $2
  if
   global.get $build/stage/codegen/cgPos
   i32.const 16384
   i32.ge_s
   if (result i32)
    i32.const 0
   else
    global.get $build/stage/codegen/cgPos
    i32.const 106496
    i32.add
    i32.const 45
    i32.store8
    global.get $build/stage/codegen/cgPos
    i32.const 1
    i32.add
    global.set $build/stage/codegen/cgPos
    i32.const 1
   end
   i32.eqz
   if
    i32.const 0
    return
   end
  end
  local.get $1
  i32.const 1
  i32.sub
  local.set $0
  loop $for-loop|1
   local.get $0
   i32.const 0
   i32.ge_s
   if
    block $__inlined_func$build/stage/codegen/cgByte$467 (result i32)
     local.get $3
     local.get $0
     call $~lib/array/Array<bool>#__get
     local.set $1
     i32.const 0
     global.get $build/stage/codegen/cgPos
     i32.const 16384
     i32.ge_s
     br_if $__inlined_func$build/stage/codegen/cgByte$467
     drop
     global.get $build/stage/codegen/cgPos
     i32.const 106496
     i32.add
     local.get $1
     i32.store8
     global.get $build/stage/codegen/cgPos
     i32.const 1
     i32.add
     global.set $build/stage/codegen/cgPos
     i32.const 1
    end
    i32.eqz
    if
     i32.const 0
     return
    end
    local.get $0
    i32.const 1
    i32.sub
    local.set $0
    br $for-loop|1
   end
  end
  i32.const 1
 )
 (func $build/stage/expressions/addTok (param $0 i32) (param $1 i32) (param $2 i32) (param $3 i32) (result i32)
  global.get $build/stage/expressions/tokCount
  i32.const 128
  i32.ge_s
  if
   i32.const 24
   global.set $build/stage/expressions/exprErr
   i32.const 0
   return
  end
  global.get $build/stage/expressions/tokKind
  global.get $build/stage/expressions/tokCount
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
  global.get $build/stage/expressions/tokOff
  global.get $build/stage/expressions/tokCount
  local.get $1
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
  global.get $build/stage/expressions/tokLen
  global.get $build/stage/expressions/tokCount
  local.get $2
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
  global.get $build/stage/expressions/tokVal
  global.get $build/stage/expressions/tokCount
  local.get $3
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__set
  global.get $build/stage/expressions/tokCount
  i32.const 1
  i32.add
  global.set $build/stage/expressions/tokCount
  i32.const 1
 )
 (func $build/stage/expressions/tokenize (param $0 i32) (param $1 i32) (result i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i64)
  (local $5 i64)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  i32.const 0
  global.set $build/stage/expressions/tokCount
  i32.const 0
  global.set $build/stage/expressions/tokPos
  i32.const 0
  global.set $build/stage/expressions/exprErr
  block $folding-inner1
   block $folding-inner0
    loop $while-continue|0
     local.get $1
     local.get $2
     i32.gt_s
     if
      local.get $0
      i32.const 65536
      i32.add
      local.get $2
      i32.add
      i32.load8_u
      local.tee $3
      i32.const 9
      i32.eq
      local.get $3
      i32.const 32
      i32.eq
      i32.or
      local.get $3
      i32.const 10
      i32.eq
      i32.or
      local.get $3
      i32.const 13
      i32.eq
      i32.or
      if
       local.get $2
       i32.const 1
       i32.add
       local.set $2
       br $while-continue|0
      end
      local.get $3
      i32.const 57
      i32.le_u
      local.get $3
      i32.const 48
      i32.ge_u
      i32.and
      if
       local.get $2
       local.set $3
       i64.const 0
       local.set $4
       loop $while-continue|1
        local.get $1
        local.get $2
        i32.gt_s
        if (result i32)
         local.get $0
         i32.const 65536
         i32.add
         local.get $2
         i32.add
         i32.load8_u
         local.tee $6
         i32.const 57
         i32.le_u
         local.get $6
         i32.const 48
         i32.ge_u
         i32.and
        else
         i32.const 0
        end
        if
         local.get $4
         i64.const 2147483647
         local.get $0
         i32.const 65536
         i32.add
         local.get $2
         i32.add
         i64.load8_u
         i64.const 48
         i64.sub
         local.tee $5
         i64.sub
         i64.const 10
         i64.div_s
         i64.gt_s
         if
          i32.const 23
          global.set $build/stage/expressions/exprErr
          i32.const 23
          return
         end
         local.get $4
         i64.const 10
         i64.mul
         local.get $5
         i64.add
         local.set $4
         local.get $2
         i32.const 1
         i32.add
         local.set $2
         br $while-continue|1
        end
       end
       i32.const 1
       local.get $3
       local.get $2
       local.get $3
       i32.sub
       local.get $4
       i32.wrap_i64
       call $build/stage/expressions/addTok
       i32.eqz
       br_if $folding-inner0
       br $while-continue|0
      end
      local.get $3
      i32.const 34
      i32.eq
      if
       local.get $2
       i32.const 1
       i32.add
       local.tee $3
       local.set $2
       loop $while-continue|2
        local.get $1
        local.get $2
        i32.gt_s
        if (result i32)
         local.get $0
         i32.const 65536
         i32.add
         local.get $2
         i32.add
         i32.load8_u
         i32.const 34
         i32.ne
        else
         i32.const 0
        end
        if
         local.get $0
         i32.const 65536
         i32.add
         local.get $2
         i32.add
         i32.load8_u
         i32.const 92
         i32.eq
         br_if $folding-inner1
         local.get $2
         i32.const 1
         i32.add
         local.set $2
         br $while-continue|2
        end
       end
       local.get $1
       local.get $2
       i32.le_s
       br_if $folding-inner1
       i32.const 2
       local.get $3
       local.get $2
       local.get $3
       i32.sub
       i32.const 0
       call $build/stage/expressions/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $2
       i32.const 1
       i32.add
       local.set $2
       br $while-continue|0
      end
      local.get $3
      i32.const 95
      i32.eq
      local.set $6
      local.get $3
      i32.const 90
      i32.le_u
      local.get $3
      i32.const 65
      i32.ge_u
      i32.and
      if (result i32)
       i32.const 1
      else
       local.get $3
       i32.const 122
       i32.le_u
       local.get $3
       i32.const 97
       i32.ge_u
       i32.and
      end
      local.get $6
      i32.or
      if
       local.get $2
       local.set $3
       loop $while-continue|3
        local.get $1
        local.get $2
        i32.gt_s
        if
         local.get $0
         i32.const 65536
         i32.add
         local.get $2
         i32.add
         i32.load8_u
         local.tee $7
         i32.const 46
         i32.eq
         local.set $8
         local.get $7
         i32.const 95
         i32.eq
         local.set $6
         local.get $7
         i32.const 90
         i32.le_u
         local.get $7
         i32.const 65
         i32.ge_u
         i32.and
         if (result i32)
          i32.const 1
         else
          local.get $7
          i32.const 122
          i32.le_u
          local.get $7
          i32.const 97
          i32.ge_u
          i32.and
         end
         local.get $6
         i32.or
         if (result i32)
          i32.const 1
         else
          local.get $7
          i32.const 57
          i32.le_u
          local.get $7
          i32.const 48
          i32.ge_u
          i32.and
         end
         local.get $8
         i32.or
         if
          local.get $2
          i32.const 1
          i32.add
          local.set $2
          br $while-continue|3
         end
        end
       end
       local.get $2
       local.get $3
       i32.sub
       local.tee $6
       i32.const 4
       i32.eq
       if (result i32)
        local.get $0
        i32.const 65536
        i32.add
        local.get $3
        i32.add
        i32.load8_u
        i32.const 116
        i32.eq
       else
        i32.const 0
       end
       if (result i32)
        i32.const 3
        local.get $3
        local.get $6
        i32.const 1
        call $build/stage/expressions/addTok
       else
        local.get $6
        i32.const 5
        i32.eq
        if (result i32)
         local.get $0
         i32.const 65536
         i32.add
         local.get $3
         i32.add
         i32.load8_u
         i32.const 102
         i32.eq
        else
         i32.const 0
        end
        if (result i32)
         i32.const 3
         local.get $3
         local.get $6
         i32.const 0
         call $build/stage/expressions/addTok
        else
         i32.const 4
         local.get $3
         local.get $6
         i32.const 0
         call $build/stage/expressions/addTok
        end
       end
       i32.eqz
       br_if $folding-inner0
       br $while-continue|0
      end
      local.get $3
      i32.const 40
      i32.eq
      if
       i32.const 6
       local.get $2
       i32.const 1
       i32.const 0
       call $build/stage/expressions/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $2
       i32.const 1
       i32.add
       local.set $2
       br $while-continue|0
      end
      local.get $3
      i32.const 41
      i32.eq
      if
       i32.const 7
       local.get $2
       i32.const 1
       i32.const 0
       call $build/stage/expressions/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $2
       i32.const 1
       i32.add
       local.set $2
       br $while-continue|0
      end
      local.get $2
      i32.const 1
      i32.add
      local.get $1
      i32.lt_s
      if
       local.get $0
       local.get $2
       i32.add
       i32.const 65537
       i32.add
       i32.load8_u
       local.tee $6
       i32.const 61
       i32.eq
       local.get $3
       i32.const 61
       i32.eq
       i32.and
       if
        i32.const 5
        local.get $2
        i32.const 2
        i32.const 3
        call $build/stage/expressions/addTok
        i32.eqz
        br_if $folding-inner0
        local.get $2
        i32.const 2
        i32.add
        local.set $2
        br $while-continue|0
       end
       local.get $6
       i32.const 61
       i32.eq
       local.get $3
       i32.const 33
       i32.eq
       i32.and
       if
        i32.const 5
        local.get $2
        i32.const 2
        i32.const 4
        call $build/stage/expressions/addTok
        i32.eqz
        br_if $folding-inner0
        local.get $2
        i32.const 2
        i32.add
        local.set $2
        br $while-continue|0
       end
       local.get $6
       i32.const 61
       i32.eq
       local.get $3
       i32.const 60
       i32.eq
       i32.and
       if
        i32.const 5
        local.get $2
        i32.const 2
        i32.const 7
        call $build/stage/expressions/addTok
        i32.eqz
        br_if $folding-inner0
        local.get $2
        i32.const 2
        i32.add
        local.set $2
        br $while-continue|0
       end
       local.get $6
       i32.const 61
       i32.eq
       local.get $3
       i32.const 62
       i32.eq
       i32.and
       if
        i32.const 5
        local.get $2
        i32.const 2
        i32.const 8
        call $build/stage/expressions/addTok
        i32.eqz
        br_if $folding-inner0
        local.get $2
        i32.const 2
        i32.add
        local.set $2
        br $while-continue|0
       end
       local.get $6
       i32.const 38
       i32.eq
       local.get $3
       i32.const 38
       i32.eq
       i32.and
       if
        i32.const 5
        local.get $2
        i32.const 2
        i32.const 2
        call $build/stage/expressions/addTok
        i32.eqz
        br_if $folding-inner0
        local.get $2
        i32.const 2
        i32.add
        local.set $2
        br $while-continue|0
       end
       local.get $6
       i32.const 124
       i32.eq
       local.get $3
       i32.const 124
       i32.eq
       i32.and
       if
        i32.const 5
        local.get $2
        i32.const 2
        i32.const 1
        call $build/stage/expressions/addTok
        i32.eqz
        br_if $folding-inner0
        local.get $2
        i32.const 2
        i32.add
        local.set $2
        br $while-continue|0
       end
      end
      local.get $3
      i32.const 43
      i32.eq
      if
       i32.const 5
       local.get $2
       i32.const 1
       i32.const 9
       call $build/stage/expressions/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $2
       i32.const 1
       i32.add
       local.set $2
       br $while-continue|0
      end
      local.get $3
      i32.const 45
      i32.eq
      if
       i32.const 5
       local.get $2
       i32.const 1
       i32.const 10
       call $build/stage/expressions/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $2
       i32.const 1
       i32.add
       local.set $2
       br $while-continue|0
      end
      local.get $3
      i32.const 42
      i32.eq
      if
       i32.const 5
       local.get $2
       i32.const 1
       i32.const 11
       call $build/stage/expressions/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $2
       i32.const 1
       i32.add
       local.set $2
       br $while-continue|0
      end
      local.get $3
      i32.const 47
      i32.eq
      if
       i32.const 5
       local.get $2
       i32.const 1
       i32.const 12
       call $build/stage/expressions/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $2
       i32.const 1
       i32.add
       local.set $2
       br $while-continue|0
      end
      local.get $3
      i32.const 37
      i32.eq
      if
       i32.const 5
       local.get $2
       i32.const 1
       i32.const 13
       call $build/stage/expressions/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $2
       i32.const 1
       i32.add
       local.set $2
       br $while-continue|0
      end
      local.get $3
      i32.const 60
      i32.eq
      if
       i32.const 5
       local.get $2
       i32.const 1
       i32.const 5
       call $build/stage/expressions/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $2
       i32.const 1
       i32.add
       local.set $2
       br $while-continue|0
      end
      local.get $3
      i32.const 62
      i32.eq
      if
       i32.const 5
       local.get $2
       i32.const 1
       i32.const 6
       call $build/stage/expressions/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $2
       i32.const 1
       i32.add
       local.set $2
       br $while-continue|0
      end
      local.get $3
      i32.const 33
      i32.eq
      if
       i32.const 5
       local.get $2
       i32.const 1
       i32.const 14
       call $build/stage/expressions/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $2
       i32.const 1
       i32.add
       local.set $2
       br $while-continue|0
      end
      br $folding-inner1
     end
    end
    i32.const 8
    local.get $1
    i32.const 0
    i32.const 0
    call $build/stage/expressions/addTok
    i32.eqz
    br_if $folding-inner0
    i32.const 0
    return
   end
   global.get $build/stage/expressions/exprErr
   return
  end
  i32.const 24
  global.set $build/stage/expressions/exprErr
  i32.const 24
 )
 (func $build/stage/expressions/parsePrimary (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  block $folding-inner0
   global.get $build/stage/expressions/tokKind
   global.get $build/stage/expressions/tokPos
   call $~lib/array/Array<i32>#__get
   local.tee $1
   i32.const 1
   i32.eq
   if
    global.get $build/stage/expressions/tokVal
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $0
    global.get $build/stage/expressions/tokPos
    global.get $build/stage/expressions/tokCount
    i32.lt_s
    if
     global.get $build/stage/expressions/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/expressions/tokPos
    end
    block $__inlined_func$build/stage/expressions/emitByte$475 (result i32)
     global.get $build/stage/expressions/exprOutLen
     i32.const 4096
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitByte$475
     end
     global.get $build/stage/expressions/exprOutLen
     i32.const 155712
     i32.add
     i32.const 1
     i32.store8
     global.get $build/stage/expressions/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    block $__inlined_func$build/stage/expressions/emitI32$476 (result i32)
     global.get $build/stage/expressions/exprOutLen
     i32.const 4
     i32.add
     i32.const 4096
     i32.gt_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitI32$476
     end
     global.get $build/stage/expressions/exprOutLen
     i32.const 155712
     i32.add
     local.get $0
     i32.store
     global.get $build/stage/expressions/exprOutLen
     i32.const 4
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    i32.const 1
    return
   end
   local.get $1
   i32.const 2
   i32.eq
   if
    global.get $build/stage/expressions/tokOff
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $1
    global.get $build/stage/expressions/tokLen
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $2
    global.get $build/stage/expressions/tokPos
    global.get $build/stage/expressions/tokCount
    i32.lt_s
    if
     global.get $build/stage/expressions/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/expressions/tokPos
    end
    block $__inlined_func$build/stage/expressions/emitByte$478 (result i32)
     global.get $build/stage/expressions/exprOutLen
     i32.const 4096
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitByte$478
     end
     global.get $build/stage/expressions/exprOutLen
     i32.const 155712
     i32.add
     i32.const 2
     i32.store8
     global.get $build/stage/expressions/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    block $__inlined_func$build/stage/expressions/emitU16$479 (result i32)
     global.get $build/stage/expressions/exprOutLen
     i32.const 2
     i32.add
     i32.const 4096
     i32.gt_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitU16$479
     end
     global.get $build/stage/expressions/exprOutLen
     i32.const 155712
     i32.add
     local.get $2
     i32.store16
     global.get $build/stage/expressions/exprOutLen
     i32.const 2
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    block $__inlined_func$build/stage/expressions/emitSlice$480 (result i32)
     global.get $build/stage/expressions/exprOutLen
     local.get $2
     i32.add
     i32.const 4096
     i32.gt_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitSlice$480
     end
     loop $for-loop|0
      local.get $0
      local.get $2
      i32.lt_s
      if
       global.get $build/stage/expressions/exprOutLen
       i32.const 155712
       i32.add
       local.get $0
       i32.add
       local.get $1
       i32.const 65536
       i32.add
       local.get $0
       i32.add
       i32.load8_u
       i32.store8
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $for-loop|0
      end
     end
     global.get $build/stage/expressions/exprOutLen
     local.get $2
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    i32.const 2
    return
   end
   local.get $1
   i32.const 3
   i32.eq
   if
    global.get $build/stage/expressions/tokVal
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $0
    global.get $build/stage/expressions/tokPos
    global.get $build/stage/expressions/tokCount
    i32.lt_s
    if
     global.get $build/stage/expressions/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/expressions/tokPos
    end
    block $__inlined_func$build/stage/expressions/emitByte$482 (result i32)
     global.get $build/stage/expressions/exprOutLen
     i32.const 4096
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitByte$482
     end
     global.get $build/stage/expressions/exprOutLen
     i32.const 155712
     i32.add
     i32.const 3
     i32.store8
     global.get $build/stage/expressions/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    block $__inlined_func$build/stage/expressions/emitByte$483 (result i32)
     global.get $build/stage/expressions/exprOutLen
     i32.const 4096
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitByte$483
     end
     global.get $build/stage/expressions/exprOutLen
     i32.const 155712
     i32.add
     local.get $0
     i32.store8
     global.get $build/stage/expressions/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    i32.const 3
    return
   end
   local.get $1
   i32.const 4
   i32.eq
   if
    global.get $build/stage/expressions/tokOff
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $1
    global.get $build/stage/expressions/tokLen
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $2
    global.get $build/stage/expressions/tokPos
    global.get $build/stage/expressions/tokCount
    i32.lt_s
    if
     global.get $build/stage/expressions/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/expressions/tokPos
    end
    block $__inlined_func$build/stage/expressions/emitByte$485 (result i32)
     global.get $build/stage/expressions/exprOutLen
     i32.const 4096
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitByte$485
     end
     global.get $build/stage/expressions/exprOutLen
     i32.const 155712
     i32.add
     i32.const 4
     i32.store8
     global.get $build/stage/expressions/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    block $__inlined_func$build/stage/expressions/emitU16$486 (result i32)
     global.get $build/stage/expressions/exprOutLen
     i32.const 2
     i32.add
     i32.const 4096
     i32.gt_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitU16$486
     end
     global.get $build/stage/expressions/exprOutLen
     i32.const 155712
     i32.add
     local.get $2
     i32.store16
     global.get $build/stage/expressions/exprOutLen
     i32.const 2
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    block $__inlined_func$build/stage/expressions/emitSlice$487
     global.get $build/stage/expressions/exprOutLen
     local.get $2
     i32.add
     i32.const 4096
     i32.gt_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      br $__inlined_func$build/stage/expressions/emitSlice$487
     end
     loop $for-loop|00
      local.get $0
      local.get $2
      i32.lt_s
      if
       global.get $build/stage/expressions/exprOutLen
       i32.const 155712
       i32.add
       local.get $0
       i32.add
       local.get $1
       i32.const 65536
       i32.add
       local.get $0
       i32.add
       i32.load8_u
       i32.store8
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $for-loop|00
      end
     end
     global.get $build/stage/expressions/exprOutLen
     local.get $2
     i32.add
     global.set $build/stage/expressions/exprOutLen
    end
    br $folding-inner0
   end
   local.get $1
   i32.const 6
   i32.eq
   if
    global.get $build/stage/expressions/tokPos
    global.get $build/stage/expressions/tokCount
    i32.lt_s
    if
     global.get $build/stage/expressions/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/expressions/tokPos
    end
    call $build/stage/expressions/parseOr
    local.set $0
    global.get $build/stage/expressions/exprErr
    br_if $folding-inner0
    global.get $build/stage/expressions/tokKind
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 7
    i32.ne
    if
     i32.const 24
     global.set $build/stage/expressions/exprErr
     br $folding-inner0
    end
    global.get $build/stage/expressions/tokPos
    global.get $build/stage/expressions/tokCount
    i32.lt_s
    if
     global.get $build/stage/expressions/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/expressions/tokPos
    end
    local.get $0
    return
   end
   i32.const 24
   global.set $build/stage/expressions/exprErr
   i32.const 0
   return
  end
  i32.const 0
 )
 (func $build/stage/expressions/parseUnary (result i32)
  (local $0 i32)
  block $folding-inner0
   global.get $build/stage/expressions/tokKind
   global.get $build/stage/expressions/tokPos
   call $~lib/array/Array<i32>#__get
   i32.const 5
   i32.eq
   if (result i32)
    global.get $build/stage/expressions/tokVal
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 14
    i32.eq
   else
    i32.const 0
   end
   if
    global.get $build/stage/expressions/tokPos
    global.get $build/stage/expressions/tokCount
    i32.lt_s
    if
     global.get $build/stage/expressions/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/expressions/tokPos
    end
    call $build/stage/expressions/parseUnary
    local.set $0
    global.get $build/stage/expressions/exprErr
    br_if $folding-inner0
    local.get $0
    i32.eqz
    local.get $0
    i32.const 3
    i32.eq
    i32.or
    i32.eqz
    if
     i32.const 24
     global.set $build/stage/expressions/exprErr
     br $folding-inner0
    end
    block $__inlined_func$build/stage/expressions/emitByte$495 (result i32)
     global.get $build/stage/expressions/exprOutLen
     i32.const 4096
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitByte$495
     end
     global.get $build/stage/expressions/exprOutLen
     i32.const 155712
     i32.add
     i32.const 23
     i32.store8
     global.get $build/stage/expressions/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    i32.const 3
    return
   end
   global.get $build/stage/expressions/tokKind
   global.get $build/stage/expressions/tokPos
   call $~lib/array/Array<i32>#__get
   i32.const 5
   i32.eq
   if (result i32)
    global.get $build/stage/expressions/tokVal
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 10
    i32.eq
   else
    i32.const 0
   end
   if
    global.get $build/stage/expressions/tokPos
    global.get $build/stage/expressions/tokCount
    i32.lt_s
    if
     global.get $build/stage/expressions/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/expressions/tokPos
    end
    call $build/stage/expressions/parseUnary
    local.set $0
    global.get $build/stage/expressions/exprErr
    br_if $folding-inner0
    local.get $0
    i32.eqz
    local.get $0
    i32.const 1
    i32.eq
    i32.or
    i32.eqz
    if
     i32.const 24
     global.set $build/stage/expressions/exprErr
     br $folding-inner0
    end
    block $__inlined_func$build/stage/expressions/emitByte$500 (result i32)
     global.get $build/stage/expressions/exprOutLen
     i32.const 4096
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitByte$500
     end
     global.get $build/stage/expressions/exprOutLen
     i32.const 155712
     i32.add
     i32.const 24
     i32.store8
     global.get $build/stage/expressions/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    i32.const 1
    return
   end
   call $build/stage/expressions/parsePrimary
   return
  end
  i32.const 0
 )
 (func $build/stage/expressions/parseMul (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  call $build/stage/expressions/parseUnary
  local.set $0
  block $folding-inner0
   global.get $build/stage/expressions/exprErr
   br_if $folding-inner0
   loop $while-continue|0
    global.get $build/stage/expressions/tokKind
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 5
    i32.eq
    if (result i32)
     global.get $build/stage/expressions/tokVal
     global.get $build/stage/expressions/tokPos
     call $~lib/array/Array<i32>#__get
     i32.const 11
     i32.eq
     if (result i32)
      i32.const 1
     else
      global.get $build/stage/expressions/tokVal
      global.get $build/stage/expressions/tokPos
      call $~lib/array/Array<i32>#__get
      i32.const 12
      i32.eq
     end
     if (result i32)
      i32.const 1
     else
      global.get $build/stage/expressions/tokVal
      global.get $build/stage/expressions/tokPos
      call $~lib/array/Array<i32>#__get
      i32.const 13
      i32.eq
     end
    else
     i32.const 0
    end
    if
     global.get $build/stage/expressions/tokVal
     global.get $build/stage/expressions/tokPos
     call $~lib/array/Array<i32>#__get
     local.set $1
     global.get $build/stage/expressions/tokPos
     global.get $build/stage/expressions/tokCount
     i32.lt_s
     if
      global.get $build/stage/expressions/tokPos
      i32.const 1
      i32.add
      global.set $build/stage/expressions/tokPos
     end
     call $build/stage/expressions/parseUnary
     local.set $2
     global.get $build/stage/expressions/exprErr
     br_if $folding-inner0
     local.get $2
     i32.eqz
     local.get $2
     i32.const 1
     i32.eq
     i32.or
     local.get $0
     i32.eqz
     local.get $0
     i32.const 1
     i32.eq
     i32.or
     i32.and
     i32.eqz
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      br $folding-inner0
     end
     local.get $1
     i32.const 11
     i32.eq
     if (result i32)
      block $__inlined_func$build/stage/expressions/emitByte$509 (result i32)
       global.get $build/stage/expressions/exprOutLen
       i32.const 4096
       i32.ge_s
       if
        i32.const 24
        global.set $build/stage/expressions/exprErr
        i32.const 0
        br $__inlined_func$build/stage/expressions/emitByte$509
       end
       global.get $build/stage/expressions/exprOutLen
       i32.const 155712
       i32.add
       i32.const 12
       i32.store8
       global.get $build/stage/expressions/exprOutLen
       i32.const 1
       i32.add
       global.set $build/stage/expressions/exprOutLen
       i32.const 1
      end
     else
      local.get $1
      i32.const 12
      i32.eq
      if (result i32)
       block $__inlined_func$build/stage/expressions/emitByte$510 (result i32)
        global.get $build/stage/expressions/exprOutLen
        i32.const 4096
        i32.ge_s
        if
         i32.const 24
         global.set $build/stage/expressions/exprErr
         i32.const 0
         br $__inlined_func$build/stage/expressions/emitByte$510
        end
        global.get $build/stage/expressions/exprOutLen
        i32.const 155712
        i32.add
        i32.const 13
        i32.store8
        global.get $build/stage/expressions/exprOutLen
        i32.const 1
        i32.add
        global.set $build/stage/expressions/exprOutLen
        i32.const 1
       end
      else
       block $__inlined_func$build/stage/expressions/emitByte$511 (result i32)
        global.get $build/stage/expressions/exprOutLen
        i32.const 4096
        i32.ge_s
        if
         i32.const 24
         global.set $build/stage/expressions/exprErr
         i32.const 0
         br $__inlined_func$build/stage/expressions/emitByte$511
        end
        global.get $build/stage/expressions/exprOutLen
        i32.const 155712
        i32.add
        i32.const 14
        i32.store8
        global.get $build/stage/expressions/exprOutLen
        i32.const 1
        i32.add
        global.set $build/stage/expressions/exprOutLen
        i32.const 1
       end
      end
     end
     i32.eqz
     br_if $folding-inner0
     i32.const 1
     local.set $0
     br $while-continue|0
    end
   end
   local.get $0
   return
  end
  i32.const 0
 )
 (func $build/stage/expressions/parseAdd (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  call $build/stage/expressions/parseMul
  local.set $0
  global.get $build/stage/expressions/exprErr
  if
   i32.const 0
   return
  end
  loop $while-continue|0
   global.get $build/stage/expressions/tokKind
   global.get $build/stage/expressions/tokPos
   call $~lib/array/Array<i32>#__get
   i32.const 5
   i32.eq
   if (result i32)
    global.get $build/stage/expressions/tokVal
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 9
    i32.eq
    if (result i32)
     i32.const 1
    else
     global.get $build/stage/expressions/tokVal
     global.get $build/stage/expressions/tokPos
     call $~lib/array/Array<i32>#__get
     i32.const 10
     i32.eq
    end
   else
    i32.const 0
   end
   if
    global.get $build/stage/expressions/tokVal
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $2
    global.get $build/stage/expressions/tokPos
    global.get $build/stage/expressions/tokCount
    i32.lt_s
    if
     global.get $build/stage/expressions/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/expressions/tokPos
    end
    call $build/stage/expressions/parseMul
    local.set $1
    global.get $build/stage/expressions/exprErr
    if
     i32.const 0
     return
    end
    local.get $1
    i32.eqz
    local.get $1
    i32.const 1
    i32.eq
    i32.or
    local.get $0
    i32.eqz
    local.get $0
    i32.const 1
    i32.eq
    i32.or
    i32.and
    i32.eqz
    if
     i32.const 24
     global.set $build/stage/expressions/exprErr
     i32.const 0
     return
    end
    block $__inlined_func$build/stage/expressions/emitByte$519 (result i32)
     global.get $build/stage/expressions/exprOutLen
     i32.const 4096
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitByte$519
     end
     global.get $build/stage/expressions/exprOutLen
     i32.const 155712
     i32.add
     i32.const 10
     i32.const 11
     local.get $2
     i32.const 9
     i32.eq
     select
     i32.store8
     global.get $build/stage/expressions/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    if
     i32.const 0
     return
    end
    i32.const 1
    local.set $0
    br $while-continue|0
   end
  end
  local.get $0
 )
 (func $build/stage/expressions/parseRel (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  call $build/stage/expressions/parseAdd
  local.set $0
  block $folding-inner0
   global.get $build/stage/expressions/exprErr
   br_if $folding-inner0
   loop $while-continue|0
    global.get $build/stage/expressions/tokKind
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 5
    i32.eq
    if (result i32)
     global.get $build/stage/expressions/tokVal
     global.get $build/stage/expressions/tokPos
     call $~lib/array/Array<i32>#__get
     i32.const 5
     i32.eq
     if (result i32)
      i32.const 1
     else
      global.get $build/stage/expressions/tokVal
      global.get $build/stage/expressions/tokPos
      call $~lib/array/Array<i32>#__get
      i32.const 6
      i32.eq
     end
     if (result i32)
      i32.const 1
     else
      global.get $build/stage/expressions/tokVal
      global.get $build/stage/expressions/tokPos
      call $~lib/array/Array<i32>#__get
      i32.const 7
      i32.eq
     end
     if (result i32)
      i32.const 1
     else
      global.get $build/stage/expressions/tokVal
      global.get $build/stage/expressions/tokPos
      call $~lib/array/Array<i32>#__get
      i32.const 8
      i32.eq
     end
    else
     i32.const 0
    end
    if
     global.get $build/stage/expressions/tokVal
     global.get $build/stage/expressions/tokPos
     call $~lib/array/Array<i32>#__get
     local.set $1
     global.get $build/stage/expressions/tokPos
     global.get $build/stage/expressions/tokCount
     i32.lt_s
     if
      global.get $build/stage/expressions/tokPos
      i32.const 1
      i32.add
      global.set $build/stage/expressions/tokPos
     end
     call $build/stage/expressions/parseAdd
     local.set $2
     global.get $build/stage/expressions/exprErr
     br_if $folding-inner0
     block $__inlined_func$build/stage/expressions/typesMatchForRel$527 (result i32)
      i32.const 1
      local.get $2
      i32.eqz
      local.get $0
      i32.eqz
      i32.or
      br_if $__inlined_func$build/stage/expressions/typesMatchForRel$527
      drop
      i32.const 0
      local.get $0
      local.get $2
      i32.ne
      br_if $__inlined_func$build/stage/expressions/typesMatchForRel$527
      drop
      local.get $0
      i32.const 2
      i32.eq
      local.get $0
      i32.const 1
      i32.eq
      i32.or
     end
     i32.eqz
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      br $folding-inner0
     end
     local.get $1
     i32.const 5
     i32.eq
     if (result i32)
      block $__inlined_func$build/stage/expressions/emitByte$528 (result i32)
       global.get $build/stage/expressions/exprOutLen
       i32.const 4096
       i32.ge_s
       if
        i32.const 24
        global.set $build/stage/expressions/exprErr
        i32.const 0
        br $__inlined_func$build/stage/expressions/emitByte$528
       end
       global.get $build/stage/expressions/exprOutLen
       i32.const 155712
       i32.add
       i32.const 17
       i32.store8
       global.get $build/stage/expressions/exprOutLen
       i32.const 1
       i32.add
       global.set $build/stage/expressions/exprOutLen
       i32.const 1
      end
     else
      local.get $1
      i32.const 6
      i32.eq
      if (result i32)
       block $__inlined_func$build/stage/expressions/emitByte$529 (result i32)
        global.get $build/stage/expressions/exprOutLen
        i32.const 4096
        i32.ge_s
        if
         i32.const 24
         global.set $build/stage/expressions/exprErr
         i32.const 0
         br $__inlined_func$build/stage/expressions/emitByte$529
        end
        global.get $build/stage/expressions/exprOutLen
        i32.const 155712
        i32.add
        i32.const 18
        i32.store8
        global.get $build/stage/expressions/exprOutLen
        i32.const 1
        i32.add
        global.set $build/stage/expressions/exprOutLen
        i32.const 1
       end
      else
       local.get $1
       i32.const 7
       i32.eq
       if (result i32)
        block $__inlined_func$build/stage/expressions/emitByte$530 (result i32)
         global.get $build/stage/expressions/exprOutLen
         i32.const 4096
         i32.ge_s
         if
          i32.const 24
          global.set $build/stage/expressions/exprErr
          i32.const 0
          br $__inlined_func$build/stage/expressions/emitByte$530
         end
         global.get $build/stage/expressions/exprOutLen
         i32.const 155712
         i32.add
         i32.const 19
         i32.store8
         global.get $build/stage/expressions/exprOutLen
         i32.const 1
         i32.add
         global.set $build/stage/expressions/exprOutLen
         i32.const 1
        end
       else
        block $__inlined_func$build/stage/expressions/emitByte$531 (result i32)
         global.get $build/stage/expressions/exprOutLen
         i32.const 4096
         i32.ge_s
         if
          i32.const 24
          global.set $build/stage/expressions/exprErr
          i32.const 0
          br $__inlined_func$build/stage/expressions/emitByte$531
         end
         global.get $build/stage/expressions/exprOutLen
         i32.const 155712
         i32.add
         i32.const 20
         i32.store8
         global.get $build/stage/expressions/exprOutLen
         i32.const 1
         i32.add
         global.set $build/stage/expressions/exprOutLen
         i32.const 1
        end
       end
      end
     end
     i32.eqz
     br_if $folding-inner0
     i32.const 3
     local.set $0
     br $while-continue|0
    end
   end
   local.get $0
   return
  end
  i32.const 0
 )
 (func $build/stage/expressions/parseEq (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  call $build/stage/expressions/parseRel
  local.set $0
  global.get $build/stage/expressions/exprErr
  if
   i32.const 0
   return
  end
  loop $while-continue|0
   global.get $build/stage/expressions/tokKind
   global.get $build/stage/expressions/tokPos
   call $~lib/array/Array<i32>#__get
   i32.const 5
   i32.eq
   if (result i32)
    global.get $build/stage/expressions/tokVal
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 3
    i32.eq
    if (result i32)
     i32.const 1
    else
     global.get $build/stage/expressions/tokVal
     global.get $build/stage/expressions/tokPos
     call $~lib/array/Array<i32>#__get
     i32.const 4
     i32.eq
    end
   else
    i32.const 0
   end
   if
    global.get $build/stage/expressions/tokVal
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $2
    global.get $build/stage/expressions/tokPos
    global.get $build/stage/expressions/tokCount
    i32.lt_s
    if
     global.get $build/stage/expressions/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/expressions/tokPos
    end
    call $build/stage/expressions/parseRel
    local.set $1
    global.get $build/stage/expressions/exprErr
    if
     i32.const 0
     return
    end
    local.get $0
    local.get $1
    i32.ne
    i32.const 0
    local.get $1
    i32.const 0
    local.get $0
    select
    select
    if
     i32.const 24
     global.set $build/stage/expressions/exprErr
     i32.const 0
     return
    end
    block $__inlined_func$build/stage/expressions/emitByte$537 (result i32)
     global.get $build/stage/expressions/exprOutLen
     i32.const 4096
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitByte$537
     end
     global.get $build/stage/expressions/exprOutLen
     i32.const 155712
     i32.add
     i32.const 15
     i32.const 16
     local.get $2
     i32.const 3
     i32.eq
     select
     i32.store8
     global.get $build/stage/expressions/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    if
     i32.const 0
     return
    end
    i32.const 3
    local.set $0
    br $while-continue|0
   end
  end
  local.get $0
 )
 (func $build/stage/expressions/parseAnd (result i32)
  (local $0 i32)
  (local $1 i32)
  call $build/stage/expressions/parseEq
  local.set $0
  global.get $build/stage/expressions/exprErr
  if
   i32.const 0
   return
  end
  loop $while-continue|0
   global.get $build/stage/expressions/tokKind
   global.get $build/stage/expressions/tokPos
   call $~lib/array/Array<i32>#__get
   i32.const 5
   i32.eq
   if (result i32)
    global.get $build/stage/expressions/tokVal
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 2
    i32.eq
   else
    i32.const 0
   end
   if
    global.get $build/stage/expressions/tokPos
    global.get $build/stage/expressions/tokCount
    i32.lt_s
    if
     global.get $build/stage/expressions/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/expressions/tokPos
    end
    call $build/stage/expressions/parseEq
    local.set $1
    global.get $build/stage/expressions/exprErr
    if
     i32.const 0
     return
    end
    local.get $1
    i32.eqz
    local.get $1
    i32.const 3
    i32.eq
    i32.or
    local.get $0
    i32.eqz
    local.get $0
    i32.const 3
    i32.eq
    i32.or
    i32.and
    i32.eqz
    if
     i32.const 24
     global.set $build/stage/expressions/exprErr
     i32.const 0
     return
    end
    block $__inlined_func$build/stage/expressions/emitByte$543 (result i32)
     global.get $build/stage/expressions/exprOutLen
     i32.const 4096
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitByte$543
     end
     global.get $build/stage/expressions/exprOutLen
     i32.const 155712
     i32.add
     i32.const 21
     i32.store8
     global.get $build/stage/expressions/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    if
     i32.const 0
     return
    end
    i32.const 3
    local.set $0
    br $while-continue|0
   end
  end
  local.get $0
 )
 (func $build/stage/expressions/parseOr (result i32)
  (local $0 i32)
  (local $1 i32)
  call $build/stage/expressions/parseAnd
  local.set $0
  global.get $build/stage/expressions/exprErr
  if
   i32.const 0
   return
  end
  loop $while-continue|0
   global.get $build/stage/expressions/tokKind
   global.get $build/stage/expressions/tokPos
   call $~lib/array/Array<i32>#__get
   i32.const 5
   i32.eq
   if (result i32)
    global.get $build/stage/expressions/tokVal
    global.get $build/stage/expressions/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 1
    i32.eq
   else
    i32.const 0
   end
   if
    global.get $build/stage/expressions/tokPos
    global.get $build/stage/expressions/tokCount
    i32.lt_s
    if
     global.get $build/stage/expressions/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/expressions/tokPos
    end
    call $build/stage/expressions/parseAnd
    local.set $1
    global.get $build/stage/expressions/exprErr
    if
     i32.const 0
     return
    end
    local.get $1
    i32.eqz
    local.get $1
    i32.const 3
    i32.eq
    i32.or
    local.get $0
    i32.eqz
    local.get $0
    i32.const 3
    i32.eq
    i32.or
    i32.and
    i32.eqz
    if
     i32.const 24
     global.set $build/stage/expressions/exprErr
     i32.const 0
     return
    end
    block $__inlined_func$build/stage/expressions/emitByte$549 (result i32)
     global.get $build/stage/expressions/exprOutLen
     i32.const 4096
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/expressions/exprErr
      i32.const 0
      br $__inlined_func$build/stage/expressions/emitByte$549
     end
     global.get $build/stage/expressions/exprOutLen
     i32.const 155712
     i32.add
     i32.const 22
     i32.store8
     global.get $build/stage/expressions/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/expressions/exprOutLen
     i32.const 1
    end
    i32.eqz
    if
     i32.const 0
     return
    end
    i32.const 3
    local.set $0
    br $while-continue|0
   end
  end
  local.get $0
 )
 (func $build/stage/codegen/codegenMXML (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  i32.const 0
  global.set $build/stage/codegen/cgPos
  i32.const 0
  global.set $build/stage/codegen/cgErr
  local.get $0
  i32.load offset=8
  local.set $3
  block $folding-inner0
   block $__inlined_func$build/stage/codegen/cgStr$30 (result i32)
    loop $for-loop|0
     i32.const 2908
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $4
     local.get $1
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$463 (result i32)
       local.get $1
       local.get $4
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $1
        i32.const 1
        i32.shl
        i32.const 2912
        i32.add
        i32.load16_u
       end
       local.set $4
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$463
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $4
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$30
      drop
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $for-loop|0
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   block $__inlined_func$build/stage/codegen/cgStr$31 (result i32)
    i32.const 0
    local.set $1
    loop $for-loop|00
     i32.const 3004
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $4
     local.get $1
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$4631 (result i32)
       local.get $1
       local.get $4
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $1
        i32.const 1
        i32.shl
        i32.const 3008
        i32.add
        i32.load16_u
       end
       local.set $4
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$4631
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $4
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$31
      drop
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $for-loop|00
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   block $__inlined_func$build/stage/codegen/cgStr$32 (result i32)
    i32.const 0
    local.set $1
    loop $for-loop|01
     i32.const 3180
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $4
     local.get $1
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$4632 (result i32)
       local.get $1
       local.get $4
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $1
        i32.const 1
        i32.shl
        i32.const 3184
        i32.add
        i32.load16_u
       end
       local.set $4
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$4632
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $4
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$32
      drop
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $for-loop|01
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   local.get $3
   i32.load
   local.get $3
   i32.load offset=4
   call $build/stage/codegen/cgEscapedSlice
   i32.eqz
   br_if $folding-inner0
   block $__inlined_func$build/stage/codegen/cgStr$33 (result i32)
    i32.const 0
    local.set $1
    loop $for-loop|02
     i32.const 3436
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $4
     local.get $1
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$4633 (result i32)
       local.get $1
       local.get $4
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $1
        i32.const 1
        i32.shl
        i32.const 3440
        i32.add
        i32.load16_u
       end
       local.set $4
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$4633
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $4
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$33
      drop
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $for-loop|02
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   block $__inlined_func$build/stage/codegen/cgSlice$819 (result i32)
    local.get $0
    i32.load offset=12
    local.set $1
    local.get $0
    i32.load offset=16
    local.set $4
    i32.const 0
    local.set $0
    loop $for-loop|002
     local.get $0
     local.get $4
     i32.lt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$465 (result i32)
       local.get $1
       i32.const 65536
       i32.add
       local.get $0
       i32.add
       i32.load8_u
       local.set $5
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$465
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $5
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgSlice$819
      drop
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|002
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   block $__inlined_func$build/stage/codegen/cgStr$34 (result i32)
    i32.const 0
    local.set $0
    loop $for-loop|03
     i32.const 3484
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $1
     local.get $0
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$4634 (result i32)
       local.get $0
       local.get $1
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $0
        i32.const 1
        i32.shl
        i32.const 3488
        i32.add
        i32.load16_u
       end
       local.set $1
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$4634
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $1
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$34
      drop
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|03
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   block $__inlined_func$build/stage/codegen/cgStr$35 (result i32)
    i32.const 0
    local.set $0
    loop $for-loop|04
     i32.const 3644
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $1
     local.get $0
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$4635 (result i32)
       local.get $0
       local.get $1
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $0
        i32.const 1
        i32.shl
        i32.const 3648
        i32.add
        i32.load16_u
       end
       local.set $1
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$4635
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $1
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$35
      drop
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|04
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   local.get $3
   i32.load offset=8
   i32.load
   call $build/stage/codegen/cgInt
   i32.eqz
   br_if $folding-inner0
   block $__inlined_func$build/stage/codegen/cgStr$36 (result i32)
    i32.const 0
    local.set $0
    loop $for-loop|05
     i32.const 3772
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $1
     local.get $0
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$4636 (result i32)
       local.get $0
       local.get $1
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $0
        i32.const 1
        i32.shl
        i32.const 3776
        i32.add
        i32.load16_u
       end
       local.set $1
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$4636
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $1
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$36
      drop
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|05
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   local.get $3
   i32.load offset=8
   i32.load offset=8
   call $build/stage/codegen/cgInt
   i32.eqz
   br_if $folding-inner0
   block $__inlined_func$build/stage/codegen/cgStr$37 (result i32)
    i32.const 0
    local.set $0
    loop $for-loop|06
     i32.const 3868
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $1
     local.get $0
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$4637 (result i32)
       local.get $0
       local.get $1
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $0
        i32.const 1
        i32.shl
        i32.const 3872
        i32.add
        i32.load16_u
       end
       local.set $1
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$4637
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $1
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$37
      drop
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|06
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   local.get $3
   i32.load offset=36
   call $build/stage/codegen/cgInt
   i32.eqz
   br_if $folding-inner0
   block $__inlined_func$build/stage/codegen/cgStr$38 (result i32)
    i32.const 0
    local.set $0
    loop $for-loop|07
     i32.const 3964
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $1
     local.get $0
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$4638 (result i32)
       local.get $0
       local.get $1
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $0
        i32.const 1
        i32.shl
        i32.const 3968
        i32.add
        i32.load16_u
       end
       local.set $1
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$4638
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $1
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$38
      drop
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|07
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   block $__inlined_func$build/stage/codegen/cgStr$39 (result i32)
    i32.const 0
    local.set $0
    loop $for-loop|08
     i32.const 3996
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $1
     local.get $0
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$4639 (result i32)
       local.get $0
       local.get $1
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $0
        i32.const 1
        i32.shl
        i32.const 4000
        i32.add
        i32.load16_u
       end
       local.set $1
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$4639
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $1
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$39
      drop
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|08
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   i32.const 0
   local.set $0
   loop $for-loop|001
    local.get $0
    local.get $3
    i32.load offset=28
    i32.lt_s
    if
     local.get $3
     i32.load offset=24
     local.get $0
     call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
     local.set $4
     block $__inlined_func$build/stage/codegen/cgStr$40 (result i32)
      i32.const 0
      local.set $1
      loop $for-loop|09
       i32.const 4140
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $5
       local.get $1
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46310 (result i32)
         local.get $1
         local.get $5
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $1
          i32.const 1
          i32.shl
          i32.const 4144
          i32.add
          i32.load16_u
         end
         local.set $5
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46310
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $5
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$40
        drop
        local.get $1
        i32.const 1
        i32.add
        local.set $1
        br $for-loop|09
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     local.get $0
     call $build/stage/codegen/cgInt
     i32.eqz
     br_if $folding-inner0
     block $__inlined_func$build/stage/codegen/cgStr$41 (result i32)
      i32.const 0
      local.set $1
      loop $for-loop|010
       i32.const 4204
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $5
       local.get $1
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46311 (result i32)
         local.get $1
         local.get $5
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $1
          i32.const 1
          i32.shl
          i32.const 4208
          i32.add
          i32.load16_u
         end
         local.set $5
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46311
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $5
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$41
        drop
        local.get $1
        i32.const 1
        i32.add
        local.set $1
        br $for-loop|010
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     local.get $4
     i32.load
     local.get $4
     i32.load offset=4
     call $build/stage/codegen/cgEscapedSlice
     i32.eqz
     br_if $folding-inner0
     block $__inlined_func$build/stage/codegen/cgStr$42 (result i32)
      i32.const 0
      local.set $1
      loop $for-loop|011
       i32.const 4268
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $5
       local.get $1
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46312 (result i32)
         local.get $1
         local.get $5
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $1
          i32.const 1
          i32.shl
          i32.const 4272
          i32.add
          i32.load16_u
         end
         local.set $5
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46312
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $5
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$42
        drop
        local.get $1
        i32.const 1
        i32.add
        local.set $1
        br $for-loop|011
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     local.get $0
     call $build/stage/codegen/cgInt
     i32.eqz
     br_if $folding-inner0
     block $__inlined_func$build/stage/codegen/cgStr$43 (result i32)
      i32.const 0
      local.set $1
      loop $for-loop|012
       i32.const 4332
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $5
       local.get $1
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46313 (result i32)
         local.get $1
         local.get $5
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $1
          i32.const 1
          i32.shl
          i32.const 4336
          i32.add
          i32.load16_u
         end
         local.set $5
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46313
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $5
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$43
        drop
        local.get $1
        i32.const 1
        i32.add
        local.set $1
        br $for-loop|012
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     local.get $4
     i32.load offset=8
     local.get $4
     i32.load offset=12
     call $build/stage/codegen/cgEscapedSlice
     i32.eqz
     br_if $folding-inner0
     block $__inlined_func$build/stage/codegen/cgStr$44 (result i32)
      i32.const 0
      local.set $1
      loop $for-loop|013
       i32.const 4396
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $4
       local.get $1
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46314 (result i32)
         local.get $1
         local.get $4
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $1
          i32.const 1
          i32.shl
          i32.const 4400
          i32.add
          i32.load16_u
         end
         local.set $4
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46314
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $4
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$44
        drop
        local.get $1
        i32.const 1
        i32.add
        local.set $1
        br $for-loop|013
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     local.get $0
     i32.const 1
     i32.add
     local.set $0
     br $for-loop|001
    end
   end
   block $__inlined_func$build/stage/codegen/cgStr$45 (result i32)
    i32.const 0
    local.set $0
    loop $for-loop|014
     i32.const 4428
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $1
     local.get $0
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$46315 (result i32)
       local.get $0
       local.get $1
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $0
        i32.const 1
        i32.shl
        i32.const 4432
        i32.add
        i32.load16_u
       end
       local.set $1
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$46315
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $1
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$45
      drop
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|014
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   loop $for-loop|1
    local.get $2
    local.get $3
    i32.load offset=36
    i32.lt_s
    if
     local.get $3
     i32.load offset=32
     local.get $2
     call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
     local.set $5
     block $__inlined_func$build/stage/codegen/cgStr$46 (result i32)
      i32.const 0
      local.set $0
      loop $for-loop|015
       i32.const 4460
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $1
       local.get $0
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46316 (result i32)
         local.get $0
         local.get $1
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $0
          i32.const 1
          i32.shl
          i32.const 4464
          i32.add
          i32.load16_u
         end
         local.set $1
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46316
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $1
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$46
        drop
        local.get $0
        i32.const 1
        i32.add
        local.set $0
        br $for-loop|015
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     block $__inlined_func$build/stage/codegen/cgSlice$820 (result i32)
      local.get $5
      i32.load
      local.set $1
      local.get $5
      i32.load offset=4
      local.set $4
      i32.const 0
      local.set $0
      loop $for-loop|01315
       local.get $0
       local.get $4
       i32.lt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$4652 (result i32)
         local.get $1
         i32.const 65536
         i32.add
         local.get $0
         i32.add
         i32.load8_u
         local.set $6
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$4652
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $6
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgSlice$820
        drop
        local.get $0
        i32.const 1
        i32.add
        local.set $0
        br $for-loop|01315
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     block $__inlined_func$build/stage/codegen/cgStr$47 (result i32)
      i32.const 0
      local.set $0
      loop $for-loop|016
       i32.const 4508
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $1
       local.get $0
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46317 (result i32)
         local.get $0
         local.get $1
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $0
          i32.const 1
          i32.shl
          i32.const 4512
          i32.add
          i32.load16_u
         end
         local.set $1
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46317
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $1
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$47
        drop
        local.get $0
        i32.const 1
        i32.add
        local.set $0
        br $for-loop|016
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     block $__inlined_func$build/stage/codegen/cgSlice$821 (result i32)
      local.get $5
      i32.load offset=8
      local.set $1
      local.get $5
      i32.load offset=12
      local.set $4
      i32.const 0
      local.set $0
      loop $for-loop|024
       local.get $0
       local.get $4
       i32.lt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$4653 (result i32)
         local.get $1
         i32.const 65536
         i32.add
         local.get $0
         i32.add
         i32.load8_u
         local.set $6
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$4653
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $6
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgSlice$821
        drop
        local.get $0
        i32.const 1
        i32.add
        local.set $0
        br $for-loop|024
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     local.get $5
     i32.load offset=16
     i32.const 0
     i32.gt_s
     if
      block $__inlined_func$build/stage/codegen/cgStr$48 (result i32)
       i32.const 0
       local.set $0
       loop $for-loop|017
        i32.const 4556
        i32.load
        i32.const 1
        i32.shr_u
        local.tee $1
        local.get $0
        i32.gt_s
        if
         i32.const 0
         block $__inlined_func$build/stage/codegen/cgByte$46318 (result i32)
          local.get $0
          local.get $1
          i32.ge_u
          if (result i32)
           i32.const -1
          else
           local.get $0
           i32.const 1
           i32.shl
           i32.const 4560
           i32.add
           i32.load16_u
          end
          local.set $1
          i32.const 0
          global.get $build/stage/codegen/cgPos
          i32.const 16384
          i32.ge_s
          br_if $__inlined_func$build/stage/codegen/cgByte$46318
          drop
          global.get $build/stage/codegen/cgPos
          i32.const 106496
          i32.add
          local.get $1
          i32.store8
          global.get $build/stage/codegen/cgPos
          i32.const 1
          i32.add
          global.set $build/stage/codegen/cgPos
          i32.const 1
         end
         i32.eqz
         br_if $__inlined_func$build/stage/codegen/cgStr$48
         drop
         local.get $0
         i32.const 1
         i32.add
         local.set $0
         br $for-loop|017
        end
       end
       i32.const 1
      end
      i32.eqz
      br_if $folding-inner0
      i32.const 0
      local.set $0
      loop $for-loop|2
       local.get $0
       local.get $5
       i32.load offset=16
       i32.lt_s
       if
        local.get $0
        i32.const 0
        i32.gt_s
        if
         block $__inlined_func$build/stage/codegen/cgStr$49 (result i32)
          i32.const 0
          local.set $1
          loop $for-loop|018
           i32.const 4588
           i32.load
           i32.const 1
           i32.shr_u
           local.tee $4
           local.get $1
           i32.gt_s
           if
            i32.const 0
            block $__inlined_func$build/stage/codegen/cgByte$46319 (result i32)
             local.get $1
             local.get $4
             i32.ge_u
             if (result i32)
              i32.const -1
             else
              local.get $1
              i32.const 1
              i32.shl
              i32.const 4592
              i32.add
              i32.load16_u
             end
             local.set $4
             i32.const 0
             global.get $build/stage/codegen/cgPos
             i32.const 16384
             i32.ge_s
             br_if $__inlined_func$build/stage/codegen/cgByte$46319
             drop
             global.get $build/stage/codegen/cgPos
             i32.const 106496
             i32.add
             local.get $4
             i32.store8
             global.get $build/stage/codegen/cgPos
             i32.const 1
             i32.add
             global.set $build/stage/codegen/cgPos
             i32.const 1
            end
            i32.eqz
            br_if $__inlined_func$build/stage/codegen/cgStr$49
            drop
            local.get $1
            i32.const 1
            i32.add
            local.set $1
            br $for-loop|018
           end
          end
          i32.const 1
         end
         i32.eqz
         br_if $folding-inner0
        end
        block $__inlined_func$build/stage/codegen/cgSlice$822 (result i32)
         local.get $5
         i32.load offset=20
         local.get $0
         call $~lib/array/Array<i32>#__get
         local.set $4
         local.get $5
         i32.load offset=24
         local.get $0
         call $~lib/array/Array<i32>#__get
         local.set $6
         i32.const 0
         local.set $1
         loop $for-loop|035
          local.get $1
          local.get $6
          i32.lt_s
          if
           i32.const 0
           block $__inlined_func$build/stage/codegen/cgByte$4654 (result i32)
            local.get $4
            i32.const 65536
            i32.add
            local.get $1
            i32.add
            i32.load8_u
            local.set $7
            i32.const 0
            global.get $build/stage/codegen/cgPos
            i32.const 16384
            i32.ge_s
            br_if $__inlined_func$build/stage/codegen/cgByte$4654
            drop
            global.get $build/stage/codegen/cgPos
            i32.const 106496
            i32.add
            local.get $7
            i32.store8
            global.get $build/stage/codegen/cgPos
            i32.const 1
            i32.add
            global.set $build/stage/codegen/cgPos
            i32.const 1
           end
           i32.eqz
           br_if $__inlined_func$build/stage/codegen/cgSlice$822
           drop
           local.get $1
           i32.const 1
           i32.add
           local.set $1
           br $for-loop|035
          end
         end
         i32.const 1
        end
        i32.eqz
        br_if $folding-inner0
        local.get $0
        i32.const 1
        i32.add
        local.set $0
        br $for-loop|2
       end
      end
     end
     block $__inlined_func$build/stage/codegen/cgStr$50 (result i32)
      i32.const 0
      local.set $0
      loop $for-loop|019
       i32.const 4428
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $1
       local.get $0
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46320 (result i32)
         local.get $0
         local.get $1
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $0
          i32.const 1
          i32.shl
          i32.const 4432
          i32.add
          i32.load16_u
         end
         local.set $1
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46320
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $1
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$50
        drop
        local.get $0
        i32.const 1
        i32.add
        local.set $0
        br $for-loop|019
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     block $__inlined_func$build/stage/codegen/cgStr$51 (result i32)
      i32.const 0
      local.set $0
      loop $for-loop|020
       i32.const 4620
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $1
       local.get $0
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46321 (result i32)
         local.get $0
         local.get $1
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $0
          i32.const 1
          i32.shl
          i32.const 4624
          i32.add
          i32.load16_u
         end
         local.set $1
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46321
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $1
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$51
        drop
        local.get $0
        i32.const 1
        i32.add
        local.set $0
        br $for-loop|020
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     local.get $2
     call $build/stage/codegen/cgInt
     i32.eqz
     br_if $folding-inner0
     block $__inlined_func$build/stage/codegen/cgStr$52 (result i32)
      i32.const 0
      local.set $0
      loop $for-loop|021
       i32.const 4700
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $1
       local.get $0
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46322 (result i32)
         local.get $0
         local.get $1
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $0
          i32.const 1
          i32.shl
          i32.const 4704
          i32.add
          i32.load16_u
         end
         local.set $1
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46322
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $1
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$52
        drop
        local.get $0
        i32.const 1
        i32.add
        local.set $0
        br $for-loop|021
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     i32.const 0
     local.set $0
     loop $for-loop|3
      local.get $0
      local.get $5
      i32.load offset=28
      i32.lt_s
      if
       local.get $5
       i32.load offset=32
       local.get $0
       call $~lib/array/Array<i32>#__get
       local.set $6
       local.get $5
       i32.load offset=36
       local.get $0
       call $~lib/array/Array<i32>#__get
       local.set $7
       block $__inlined_func$build/stage/codegen/isBinding$582 (result i32)
        local.get $5
        i32.load offset=40
        local.get $0
        call $~lib/array/Array<i32>#__get
        local.set $8
        i32.const 0
        local.get $5
        i32.load offset=44
        local.get $0
        call $~lib/array/Array<i32>#__get
        local.tee $4
        i32.const 2
        i32.lt_s
        br_if $__inlined_func$build/stage/codegen/isBinding$582
        drop
        local.get $8
        i32.const 65536
        i32.add
        i32.load8_u
        i32.const 123
        i32.eq
        if (result i32)
         local.get $4
         local.get $8
         i32.add
         i32.const 65535
         i32.add
         i32.load8_u
         i32.const 125
         i32.eq
        else
         i32.const 0
        end
       end
       if
        i32.const 0
        global.set $build/stage/expressions/exprErr
        i32.const 0
        global.set $build/stage/expressions/exprOutLen
        block $__inlined_func$build/stage/expressions/compileExpr$823
         local.get $8
         i32.const 1
         i32.add
         local.get $4
         i32.const 2
         i32.sub
         call $build/stage/expressions/tokenize
         local.tee $1
         br_if $__inlined_func$build/stage/expressions/compileExpr$823
         i32.const 0
         global.set $build/stage/expressions/tokPos
         call $build/stage/expressions/parseOr
         drop
         global.get $build/stage/expressions/exprErr
         local.set $1
         global.get $build/stage/expressions/exprErr
         br_if $__inlined_func$build/stage/expressions/compileExpr$823
         global.get $build/stage/expressions/tokKind
         global.get $build/stage/expressions/tokPos
         call $~lib/array/Array<i32>#__get
         i32.const 8
         i32.ne
         if
          i32.const 24
          global.set $build/stage/expressions/exprErr
          i32.const 24
          local.set $1
          br $__inlined_func$build/stage/expressions/compileExpr$823
         end
         i32.const 0
         local.set $1
        end
        local.get $1
        if
         local.get $1
         global.set $build/stage/codegen/cgErr
         br $folding-inner0
        end
        block $__inlined_func$build/stage/codegen/cgStr$53 (result i32)
         i32.const 0
         local.set $1
         loop $for-loop|022
          i32.const 4748
          i32.load
          i32.const 1
          i32.shr_u
          local.tee $9
          local.get $1
          i32.gt_s
          if
           i32.const 0
           block $__inlined_func$build/stage/codegen/cgByte$46323 (result i32)
            local.get $1
            local.get $9
            i32.ge_u
            if (result i32)
             i32.const -1
            else
             local.get $1
             i32.const 1
             i32.shl
             i32.const 4752
             i32.add
             i32.load16_u
            end
            local.set $9
            i32.const 0
            global.get $build/stage/codegen/cgPos
            i32.const 16384
            i32.ge_s
            br_if $__inlined_func$build/stage/codegen/cgByte$46323
            drop
            global.get $build/stage/codegen/cgPos
            i32.const 106496
            i32.add
            local.get $9
            i32.store8
            global.get $build/stage/codegen/cgPos
            i32.const 1
            i32.add
            global.set $build/stage/codegen/cgPos
            i32.const 1
           end
           i32.eqz
           br_if $__inlined_func$build/stage/codegen/cgStr$53
           drop
           local.get $1
           i32.const 1
           i32.add
           local.set $1
           br $for-loop|022
          end
         end
         i32.const 1
        end
        i32.eqz
        br_if $folding-inner0
        local.get $6
        local.get $7
        call $build/stage/codegen/cgEscapedSlice
        i32.eqz
        br_if $folding-inner0
        block $__inlined_func$build/stage/codegen/cgStr$54 (result i32)
         i32.const 0
         local.set $1
         loop $for-loop|023
          i32.const 4796
          i32.load
          i32.const 1
          i32.shr_u
          local.tee $6
          local.get $1
          i32.gt_s
          if
           i32.const 0
           block $__inlined_func$build/stage/codegen/cgByte$46324 (result i32)
            local.get $1
            local.get $6
            i32.ge_u
            if (result i32)
             i32.const -1
            else
             local.get $1
             i32.const 1
             i32.shl
             i32.const 4800
             i32.add
             i32.load16_u
            end
            local.set $6
            i32.const 0
            global.get $build/stage/codegen/cgPos
            i32.const 16384
            i32.ge_s
            br_if $__inlined_func$build/stage/codegen/cgByte$46324
            drop
            global.get $build/stage/codegen/cgPos
            i32.const 106496
            i32.add
            local.get $6
            i32.store8
            global.get $build/stage/codegen/cgPos
            i32.const 1
            i32.add
            global.set $build/stage/codegen/cgPos
            i32.const 1
           end
           i32.eqz
           br_if $__inlined_func$build/stage/codegen/cgStr$54
           drop
           local.get $1
           i32.const 1
           i32.add
           local.set $1
           br $for-loop|023
          end
         end
         i32.const 1
        end
        i32.eqz
        br_if $folding-inner0
        local.get $8
        i32.const 1
        i32.add
        local.get $4
        i32.const 2
        i32.sub
        call $build/stage/codegen/cgEscapedSlice
        i32.eqz
        br_if $folding-inner0
        block $__inlined_func$build/stage/codegen/cgStr$55 (result i32)
         i32.const 0
         local.set $1
         loop $for-loop|025
          i32.const 4828
          i32.load
          i32.const 1
          i32.shr_u
          local.tee $4
          local.get $1
          i32.gt_s
          if
           i32.const 0
           block $__inlined_func$build/stage/codegen/cgByte$46326 (result i32)
            local.get $1
            local.get $4
            i32.ge_u
            if (result i32)
             i32.const -1
            else
             local.get $1
             i32.const 1
             i32.shl
             i32.const 4832
             i32.add
             i32.load16_u
            end
            local.set $4
            i32.const 0
            global.get $build/stage/codegen/cgPos
            i32.const 16384
            i32.ge_s
            br_if $__inlined_func$build/stage/codegen/cgByte$46326
            drop
            global.get $build/stage/codegen/cgPos
            i32.const 106496
            i32.add
            local.get $4
            i32.store8
            global.get $build/stage/codegen/cgPos
            i32.const 1
            i32.add
            global.set $build/stage/codegen/cgPos
            i32.const 1
           end
           i32.eqz
           br_if $__inlined_func$build/stage/codegen/cgStr$55
           drop
           local.get $1
           i32.const 1
           i32.add
           local.set $1
           br $for-loop|025
          end
         end
         i32.const 1
        end
        i32.eqz
        br_if $folding-inner0
       else
        block $__inlined_func$build/stage/codegen/cgStr$56 (result i32)
         i32.const 0
         local.set $1
         loop $for-loop|026
          i32.const 4860
          i32.load
          i32.const 1
          i32.shr_u
          local.tee $9
          local.get $1
          i32.gt_s
          if
           i32.const 0
           block $__inlined_func$build/stage/codegen/cgByte$46327 (result i32)
            local.get $1
            local.get $9
            i32.ge_u
            if (result i32)
             i32.const -1
            else
             local.get $1
             i32.const 1
             i32.shl
             i32.const 4864
             i32.add
             i32.load16_u
            end
            local.set $9
            i32.const 0
            global.get $build/stage/codegen/cgPos
            i32.const 16384
            i32.ge_s
            br_if $__inlined_func$build/stage/codegen/cgByte$46327
            drop
            global.get $build/stage/codegen/cgPos
            i32.const 106496
            i32.add
            local.get $9
            i32.store8
            global.get $build/stage/codegen/cgPos
            i32.const 1
            i32.add
            global.set $build/stage/codegen/cgPos
            i32.const 1
           end
           i32.eqz
           br_if $__inlined_func$build/stage/codegen/cgStr$56
           drop
           local.get $1
           i32.const 1
           i32.add
           local.set $1
           br $for-loop|026
          end
         end
         i32.const 1
        end
        i32.eqz
        br_if $folding-inner0
        local.get $6
        local.get $7
        call $build/stage/codegen/cgEscapedSlice
        i32.eqz
        br_if $folding-inner0
        block $__inlined_func$build/stage/codegen/cgStr$57 (result i32)
         i32.const 0
         local.set $1
         loop $for-loop|027
          i32.const 4908
          i32.load
          i32.const 1
          i32.shr_u
          local.tee $6
          local.get $1
          i32.gt_s
          if
           i32.const 0
           block $__inlined_func$build/stage/codegen/cgByte$46328 (result i32)
            local.get $1
            local.get $6
            i32.ge_u
            if (result i32)
             i32.const -1
            else
             local.get $1
             i32.const 1
             i32.shl
             i32.const 4912
             i32.add
             i32.load16_u
            end
            local.set $6
            i32.const 0
            global.get $build/stage/codegen/cgPos
            i32.const 16384
            i32.ge_s
            br_if $__inlined_func$build/stage/codegen/cgByte$46328
            drop
            global.get $build/stage/codegen/cgPos
            i32.const 106496
            i32.add
            local.get $6
            i32.store8
            global.get $build/stage/codegen/cgPos
            i32.const 1
            i32.add
            global.set $build/stage/codegen/cgPos
            i32.const 1
           end
           i32.eqz
           br_if $__inlined_func$build/stage/codegen/cgStr$57
           drop
           local.get $1
           i32.const 1
           i32.add
           local.set $1
           br $for-loop|027
          end
         end
         i32.const 1
        end
        i32.eqz
        br_if $folding-inner0
        local.get $8
        local.get $4
        call $build/stage/codegen/cgEscapedSlice
        i32.eqz
        br_if $folding-inner0
        block $__inlined_func$build/stage/codegen/cgStr$58 (result i32)
         i32.const 0
         local.set $1
         loop $for-loop|028
          i32.const 4940
          i32.load
          i32.const 1
          i32.shr_u
          local.tee $4
          local.get $1
          i32.gt_s
          if
           i32.const 0
           block $__inlined_func$build/stage/codegen/cgByte$46329 (result i32)
            local.get $1
            local.get $4
            i32.ge_u
            if (result i32)
             i32.const -1
            else
             local.get $1
             i32.const 1
             i32.shl
             i32.const 4944
             i32.add
             i32.load16_u
            end
            local.set $4
            i32.const 0
            global.get $build/stage/codegen/cgPos
            i32.const 16384
            i32.ge_s
            br_if $__inlined_func$build/stage/codegen/cgByte$46329
            drop
            global.get $build/stage/codegen/cgPos
            i32.const 106496
            i32.add
            local.get $4
            i32.store8
            global.get $build/stage/codegen/cgPos
            i32.const 1
            i32.add
            global.set $build/stage/codegen/cgPos
            i32.const 1
           end
           i32.eqz
           br_if $__inlined_func$build/stage/codegen/cgStr$58
           drop
           local.get $1
           i32.const 1
           i32.add
           local.set $1
           br $for-loop|028
          end
         end
         i32.const 1
        end
        i32.eqz
        br_if $folding-inner0
       end
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $for-loop|3
      end
     end
     block $__inlined_func$build/stage/codegen/cgStr$59 (result i32)
      i32.const 0
      local.set $0
      loop $for-loop|029
       i32.const 4972
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $1
       local.get $0
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46330 (result i32)
         local.get $0
         local.get $1
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $0
          i32.const 1
          i32.shl
          i32.const 4976
          i32.add
          i32.load16_u
         end
         local.set $1
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46330
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $1
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$59
        drop
        local.get $0
        i32.const 1
        i32.add
        local.set $0
        br $for-loop|029
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     local.get $2
     call $build/stage/codegen/cgInt
     i32.eqz
     br_if $folding-inner0
     block $__inlined_func$build/stage/codegen/cgStr$60 (result i32)
      i32.const 0
      local.set $0
      loop $for-loop|030
       i32.const 5020
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $1
       local.get $0
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46331 (result i32)
         local.get $0
         local.get $1
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $0
          i32.const 1
          i32.shl
          i32.const 5024
          i32.add
          i32.load16_u
         end
         local.set $1
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46331
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $1
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$60
        drop
        local.get $0
        i32.const 1
        i32.add
        local.set $0
        br $for-loop|030
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     local.get $2
     i32.const 1
     i32.add
     local.set $2
     br $for-loop|1
    end
   end
   block $__inlined_func$build/stage/codegen/cgStr$61 (result i32)
    i32.const 0
    local.set $0
    loop $for-loop|031
     i32.const 5052
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $1
     local.get $0
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$46332 (result i32)
       local.get $0
       local.get $1
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $0
        i32.const 1
        i32.shl
        i32.const 5056
        i32.add
        i32.load16_u
       end
       local.set $1
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$46332
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $1
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$61
      drop
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|031
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   block $__inlined_func$build/stage/codegen/cgStr$62 (result i32)
    i32.const 0
    local.set $0
    loop $for-loop|032
     i32.const 5212
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $1
     local.get $0
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$46333 (result i32)
       local.get $0
       local.get $1
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $0
        i32.const 1
        i32.shl
        i32.const 5216
        i32.add
        i32.load16_u
       end
       local.set $1
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$46333
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $1
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$62
      drop
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|032
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   i32.const 0
   local.set $0
   loop $for-loop|4
    local.get $0
    local.get $3
    i32.load offset=36
    i32.lt_s
    if
     block $__inlined_func$build/stage/codegen/cgStr$63 (result i32)
      i32.const 0
      local.set $1
      loop $for-loop|033
       i32.const 5340
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $2
       local.get $1
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46334 (result i32)
         local.get $1
         local.get $2
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $1
          i32.const 1
          i32.shl
          i32.const 5344
          i32.add
          i32.load16_u
         end
         local.set $2
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46334
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $2
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$63
        drop
        local.get $1
        i32.const 1
        i32.add
        local.set $1
        br $for-loop|033
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     local.get $0
     call $build/stage/codegen/cgInt
     i32.eqz
     br_if $folding-inner0
     block $__inlined_func$build/stage/codegen/cgStr$64 (result i32)
      i32.const 0
      local.set $1
      loop $for-loop|034
       i32.const 5404
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $2
       local.get $1
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46335 (result i32)
         local.get $1
         local.get $2
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $1
          i32.const 1
          i32.shl
          i32.const 5408
          i32.add
          i32.load16_u
         end
         local.set $2
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46335
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $2
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$64
        drop
        local.get $1
        i32.const 1
        i32.add
        local.set $1
        br $for-loop|034
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     local.get $0
     call $build/stage/codegen/cgInt
     i32.eqz
     br_if $folding-inner0
     block $__inlined_func$build/stage/codegen/cgStr$65 (result i32)
      i32.const 0
      local.set $1
      loop $for-loop|036
       i32.const 5468
       i32.load
       i32.const 1
       i32.shr_u
       local.tee $2
       local.get $1
       i32.gt_s
       if
        i32.const 0
        block $__inlined_func$build/stage/codegen/cgByte$46337 (result i32)
         local.get $1
         local.get $2
         i32.ge_u
         if (result i32)
          i32.const -1
         else
          local.get $1
          i32.const 1
          i32.shl
          i32.const 5472
          i32.add
          i32.load16_u
         end
         local.set $2
         i32.const 0
         global.get $build/stage/codegen/cgPos
         i32.const 16384
         i32.ge_s
         br_if $__inlined_func$build/stage/codegen/cgByte$46337
         drop
         global.get $build/stage/codegen/cgPos
         i32.const 106496
         i32.add
         local.get $2
         i32.store8
         global.get $build/stage/codegen/cgPos
         i32.const 1
         i32.add
         global.set $build/stage/codegen/cgPos
         i32.const 1
        end
        i32.eqz
        br_if $__inlined_func$build/stage/codegen/cgStr$65
        drop
        local.get $1
        i32.const 1
        i32.add
        local.set $1
        br $for-loop|036
       end
      end
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner0
     local.get $0
     i32.const 1
     i32.add
     local.set $0
     br $for-loop|4
    end
   end
   block $__inlined_func$build/stage/codegen/cgStr$66 (result i32)
    i32.const 0
    local.set $0
    loop $for-loop|037
     i32.const 5500
     i32.load
     i32.const 1
     i32.shr_u
     local.tee $1
     local.get $0
     i32.gt_s
     if
      i32.const 0
      block $__inlined_func$build/stage/codegen/cgByte$46338 (result i32)
       local.get $0
       local.get $1
       i32.ge_u
       if (result i32)
        i32.const -1
       else
        local.get $0
        i32.const 1
        i32.shl
        i32.const 5504
        i32.add
        i32.load16_u
       end
       local.set $1
       i32.const 0
       global.get $build/stage/codegen/cgPos
       i32.const 16384
       i32.ge_s
       br_if $__inlined_func$build/stage/codegen/cgByte$46338
       drop
       global.get $build/stage/codegen/cgPos
       i32.const 106496
       i32.add
       local.get $1
       i32.store8
       global.get $build/stage/codegen/cgPos
       i32.const 1
       i32.add
       global.set $build/stage/codegen/cgPos
       i32.const 1
      end
      i32.eqz
      br_if $__inlined_func$build/stage/codegen/cgStr$66
      drop
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|037
     end
    end
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner0
   global.get $build/stage/codegen/cgPos
   return
  end
  i32.const -1
 )
 (func $build/stage/codegen/getCodegenError (result i32)
  global.get $build/stage/codegen/cgErr
 )
 (func $build/stage/ir/emitIR (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  (local $10 i32)
  i32.const 0
  global.set $build/stage/ir/irInstrCount
  i32.const 0
  global.set $build/stage/ir/irPoolLen
  i32.const 0
  global.set $build/stage/ir/irLen
  local.get $0
  i32.load offset=8
  local.tee $7
  i32.load offset=12
  i32.const 2
  i32.add
  local.set $5
  local.get $0
  i32.load offset=16
  local.set $10
  loop $for-loop|0
   local.get $8
   local.get $7
   i32.load offset=12
   i32.lt_s
   if
    local.get $7
    i32.load offset=20
    local.get $8
    call $~lib/array/Array<i32>#__get
    local.get $10
    i32.add
    local.set $10
    local.get $8
    i32.const 1
    i32.add
    local.set $8
    br $for-loop|0
   end
  end
  loop $for-loop|1
   local.get $9
   local.get $7
   i32.load offset=36
   i32.lt_s
   if
    local.get $5
    local.get $7
    i32.load offset=32
    local.get $9
    call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
    local.tee $1
    i32.load offset=16
    local.get $1
    i32.load offset=28
    i32.add
    i32.const 5
    i32.add
    i32.add
    local.set $5
    i32.const 0
    local.set $8
    loop $for-loop|2
     local.get $8
     local.get $1
     i32.load offset=28
     i32.lt_s
     if
      local.get $10
      local.get $1
      i32.load offset=36
      local.get $8
      call $~lib/array/Array<i32>#__get
      local.get $1
      i32.load offset=44
      local.get $8
      call $~lib/array/Array<i32>#__get
      i32.add
      i32.add
      local.set $10
      local.get $8
      i32.const 1
      i32.add
      local.set $8
      br $for-loop|2
     end
    end
    local.get $9
    i32.const 1
    i32.add
    local.set $9
    br $for-loop|1
   end
  end
  local.get $5
  i32.const 24
  i32.mul
  i32.const 122896
  i32.add
  global.set $build/stage/ir/irPoolStart
  block $folding-inner1
   global.get $build/stage/ir/irPoolStart
   local.get $10
   i32.add
   i32.const 155648
   i32.gt_s
   br_if $folding-inner1
   i32.const 122880
   i32.const 1296650801
   i32.store
   i32.const 122884
   i32.const 1
   i32.store
   i32.const 122888
   i32.const 0
   i32.store
   i32.const 122892
   i32.const 0
   i32.store
   block $__inlined_func$build/stage/ir/poolCopy$824 (result i32)
    local.get $0
    i32.load offset=12
    local.set $3
    i32.const -1
    local.get $0
    i32.load offset=16
    local.tee $2
    global.get $build/stage/ir/irPoolStart
    global.get $build/stage/ir/irPoolLen
    i32.add
    local.tee $1
    i32.add
    i32.const 155648
    i32.gt_s
    br_if $__inlined_func$build/stage/ir/poolCopy$824
    drop
    i32.const 0
    local.set $10
    loop $for-loop|00
     local.get $2
     local.get $10
     i32.gt_s
     if
      local.get $1
      local.get $10
      i32.add
      local.get $3
      i32.const 65536
      i32.add
      local.get $10
      i32.add
      i32.load8_u
      i32.store8
      local.get $10
      i32.const 1
      i32.add
      local.set $10
      br $for-loop|00
     end
    end
    global.get $build/stage/ir/irPoolLen
    local.set $1
    global.get $build/stage/ir/irPoolLen
    local.get $2
    i32.add
    global.set $build/stage/ir/irPoolLen
    local.get $1
   end
   local.tee $3
   i32.const 0
   i32.lt_s
   br_if $folding-inner1
   block $__inlined_func$build/stage/ir/emit$67 (result i32)
    local.get $0
    i32.load offset=16
    local.set $2
    i32.const 0
    global.get $build/stage/ir/irInstrCount
    i32.const 24
    i32.mul
    i32.const 122896
    i32.add
    local.tee $1
    i32.const 24
    i32.add
    i32.const 155648
    i32.gt_s
    br_if $__inlined_func$build/stage/ir/emit$67
    drop
    local.get $1
    i32.const 10
    i32.store8
    local.get $1
    i32.const 0
    i32.store8 offset=1
    local.get $1
    i32.const 0
    i32.store8 offset=2
    local.get $1
    i32.const 0
    i32.store8 offset=3
    local.get $1
    local.get $3
    i32.store offset=4
    local.get $1
    local.get $2
    i32.store offset=8
    local.get $1
    i32.const 0
    i32.store offset=12
    local.get $1
    i32.const 0
    i32.store offset=16
    local.get $1
    i32.const 0
    i32.store offset=20
    global.get $build/stage/ir/irInstrCount
    i32.const 1
    i32.add
    global.set $build/stage/ir/irInstrCount
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner1
   i32.const 0
   local.set $10
   loop $for-loop|3
    local.get $10
    local.get $7
    i32.load offset=12
    i32.lt_s
    if
     local.get $7
     i32.load offset=16
     local.get $10
     call $~lib/array/Array<i32>#__get
     local.set $3
     i32.const -1
     local.set $8
     local.get $7
     i32.load offset=20
     local.get $10
     call $~lib/array/Array<i32>#__get
     local.tee $2
     global.get $build/stage/ir/irPoolStart
     global.get $build/stage/ir/irPoolLen
     i32.add
     local.tee $1
     i32.add
     i32.const 155648
     i32.le_s
     if
      i32.const 0
      local.set $8
      loop $for-loop|01
       local.get $2
       local.get $8
       i32.gt_s
       if
        local.get $1
        local.get $8
        i32.add
        local.get $3
        i32.const 65536
        i32.add
        local.get $8
        i32.add
        i32.load8_u
        i32.store8
        local.get $8
        i32.const 1
        i32.add
        local.set $8
        br $for-loop|01
       end
      end
      global.get $build/stage/ir/irPoolLen
      local.set $8
      global.get $build/stage/ir/irPoolLen
      local.get $2
      i32.add
      global.set $build/stage/ir/irPoolLen
     end
     local.get $8
     i32.const 0
     i32.lt_s
     br_if $folding-inner1
     block $__inlined_func$build/stage/ir/emit$68 (result i32)
      local.get $7
      i32.load offset=20
      local.get $10
      call $~lib/array/Array<i32>#__get
      local.set $2
      i32.const 0
      global.get $build/stage/ir/irInstrCount
      i32.const 24
      i32.mul
      i32.const 122896
      i32.add
      local.tee $1
      i32.const 24
      i32.add
      i32.const 155648
      i32.gt_s
      br_if $__inlined_func$build/stage/ir/emit$68
      drop
      local.get $1
      i32.const 3
      i32.store8
      local.get $1
      i32.const 0
      i32.store8 offset=1
      local.get $1
      i32.const 0
      i32.store8 offset=2
      local.get $1
      i32.const 0
      i32.store8 offset=3
      local.get $1
      local.get $8
      i32.store offset=4
      local.get $1
      local.get $2
      i32.store offset=8
      local.get $1
      i32.const 0
      i32.store offset=12
      local.get $1
      i32.const 0
      i32.store offset=16
      local.get $1
      i32.const 0
      i32.store offset=20
      global.get $build/stage/ir/irInstrCount
      i32.const 1
      i32.add
      global.set $build/stage/ir/irInstrCount
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner1
     local.get $10
     i32.const 1
     i32.add
     local.set $10
     br $for-loop|3
    end
   end
   i32.const 0
   local.set $8
   loop $for-loop|4
    local.get $8
    local.get $7
    i32.load offset=36
    i32.lt_s
    if
     local.get $7
     i32.load offset=32
     local.get $8
     call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
     local.set $6
     i32.const 0
     local.set $2
     loop $for-loop|5
      local.get $2
      local.get $6
      i32.load offset=16
      i32.lt_s
      if
       block $__inlined_func$build/stage/ir/findTaskIndex$826 (result i32)
        local.get $6
        i32.load offset=20
        local.get $2
        call $~lib/array/Array<i32>#__get
        local.set $3
        local.get $6
        i32.load offset=24
        local.get $2
        call $~lib/array/Array<i32>#__get
        local.set $4
        i32.const 0
        local.set $5
        loop $for-loop|02
         local.get $5
         local.get $0
         i32.load offset=8
         local.tee $1
         i32.load offset=36
         i32.lt_s
         if
          local.get $1
          i32.load offset=32
          local.get $5
          call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
          local.tee $1
          i32.load offset=4
          local.get $4
          i32.eq
          if
           i32.const 1
           local.set $10
           i32.const 0
           local.set $9
           loop $for-loop|13
            local.get $4
            local.get $9
            i32.gt_s
            if
             block $for-break1
              local.get $1
              i32.load
              i32.const 65536
              i32.add
              local.get $9
              i32.add
              i32.load8_u
              local.get $3
              i32.const 65536
              i32.add
              local.get $9
              i32.add
              i32.load8_u
              i32.ne
              if
               i32.const 0
               local.set $10
               br $for-break1
              end
              local.get $9
              i32.const 1
              i32.add
              local.set $9
              br $for-loop|13
             end
            end
           end
           local.get $5
           local.get $10
           br_if $__inlined_func$build/stage/ir/findTaskIndex$826
           drop
          end
          local.get $5
          i32.const 1
          i32.add
          local.set $5
          br $for-loop|02
         end
        end
        i32.const -1
       end
       local.tee $3
       i32.const 0
       i32.lt_s
       br_if $folding-inner1
       global.get $build/stage/ir/irInstrCount
       i32.const 24
       i32.mul
       i32.const 122896
       i32.add
       local.tee $1
       i32.const 24
       i32.add
       i32.const 155648
       i32.gt_s
       if (result i32)
        i32.const 0
       else
        local.get $1
        i32.const 4
        i32.store8
        local.get $1
        i32.const 0
        i32.store8 offset=1
        local.get $1
        i32.const 0
        i32.store8 offset=2
        local.get $1
        i32.const 0
        i32.store8 offset=3
        local.get $1
        local.get $8
        i32.store offset=4
        local.get $1
        local.get $3
        i32.store offset=8
        local.get $1
        i32.const 0
        i32.store offset=12
        local.get $1
        i32.const 0
        i32.store offset=16
        local.get $1
        i32.const 0
        i32.store offset=20
        global.get $build/stage/ir/irInstrCount
        i32.const 1
        i32.add
        global.set $build/stage/ir/irInstrCount
        i32.const 1
       end
       i32.eqz
       br_if $folding-inner1
       local.get $2
       i32.const 1
       i32.add
       local.set $2
       br $for-loop|5
      end
     end
     i32.const 0
     local.set $9
     loop $for-loop|6
      local.get $9
      local.get $6
      i32.load offset=28
      i32.lt_s
      if
       local.get $6
       i32.load offset=32
       local.get $9
       call $~lib/array/Array<i32>#__get
       local.set $4
       i32.const -1
       local.set $2
       local.get $6
       i32.load offset=36
       local.get $9
       call $~lib/array/Array<i32>#__get
       local.tee $3
       global.get $build/stage/ir/irPoolStart
       global.get $build/stage/ir/irPoolLen
       i32.add
       local.tee $1
       i32.add
       i32.const 155648
       i32.le_s
       if
        i32.const 0
        local.set $2
        loop $for-loop|03
         local.get $2
         local.get $3
         i32.lt_s
         if
          local.get $1
          local.get $2
          i32.add
          local.get $4
          i32.const 65536
          i32.add
          local.get $2
          i32.add
          i32.load8_u
          i32.store8
          local.get $2
          i32.const 1
          i32.add
          local.set $2
          br $for-loop|03
         end
        end
        global.get $build/stage/ir/irPoolLen
        local.set $2
        global.get $build/stage/ir/irPoolLen
        local.get $3
        i32.add
        global.set $build/stage/ir/irPoolLen
       end
       local.get $2
       local.tee $1
       i32.const 0
       i32.lt_s
       br_if $folding-inner1
       local.get $6
       i32.load offset=40
       local.get $9
       call $~lib/array/Array<i32>#__get
       local.set $5
       i32.const -1
       local.set $2
       local.get $6
       i32.load offset=44
       local.get $9
       call $~lib/array/Array<i32>#__get
       local.tee $4
       global.get $build/stage/ir/irPoolStart
       global.get $build/stage/ir/irPoolLen
       i32.add
       local.tee $3
       i32.add
       i32.const 155648
       i32.le_s
       if
        i32.const 0
        local.set $2
        loop $for-loop|04
         local.get $2
         local.get $4
         i32.lt_s
         if
          local.get $2
          local.get $3
          i32.add
          local.get $5
          i32.const 65536
          i32.add
          local.get $2
          i32.add
          i32.load8_u
          i32.store8
          local.get $2
          i32.const 1
          i32.add
          local.set $2
          br $for-loop|04
         end
        end
        global.get $build/stage/ir/irPoolLen
        local.set $2
        global.get $build/stage/ir/irPoolLen
        local.get $4
        i32.add
        global.set $build/stage/ir/irPoolLen
       end
       local.get $2
       i32.const 0
       i32.lt_s
       br_if $folding-inner1
       block $__inlined_func$build/stage/ir/emit$70 (result i32)
        local.get $6
        i32.load offset=36
        local.get $9
        call $~lib/array/Array<i32>#__get
        local.set $5
        local.get $6
        i32.load offset=44
        local.get $9
        call $~lib/array/Array<i32>#__get
        local.set $4
        i32.const 0
        global.get $build/stage/ir/irInstrCount
        i32.const 24
        i32.mul
        i32.const 122896
        i32.add
        local.tee $3
        i32.const 24
        i32.add
        i32.const 155648
        i32.gt_s
        br_if $__inlined_func$build/stage/ir/emit$70
        drop
        local.get $3
        i32.const 5
        i32.store8
        local.get $3
        i32.const 0
        i32.store8 offset=1
        local.get $3
        i32.const 0
        i32.store8 offset=2
        local.get $3
        i32.const 0
        i32.store8 offset=3
        local.get $3
        local.get $8
        i32.store offset=4
        local.get $3
        local.get $1
        i32.store offset=8
        local.get $3
        local.get $5
        i32.store offset=12
        local.get $3
        local.get $2
        i32.store offset=16
        local.get $3
        local.get $4
        i32.store offset=20
        global.get $build/stage/ir/irInstrCount
        i32.const 1
        i32.add
        global.set $build/stage/ir/irInstrCount
        i32.const 1
       end
       i32.eqz
       br_if $folding-inner1
       local.get $9
       i32.const 1
       i32.add
       local.set $9
       br $for-loop|6
      end
     end
     global.get $build/stage/ir/irInstrCount
     i32.const 24
     i32.mul
     i32.const 122896
     i32.add
     local.tee $1
     i32.const 24
     i32.add
     i32.const 155648
     i32.gt_s
     if (result i32)
      i32.const 0
     else
      local.get $1
      i32.const 6
      i32.store8
      local.get $1
      i32.const 0
      i32.store8 offset=1
      local.get $1
      i32.const 0
      i32.store8 offset=2
      local.get $1
      i32.const 0
      i32.store8 offset=3
      local.get $1
      local.get $8
      i32.store offset=4
      local.get $1
      i32.const 1
      i32.store offset=8
      local.get $1
      i32.const 1
      i32.store offset=12
      local.get $1
      i32.const 0
      i32.store offset=16
      local.get $1
      i32.const 0
      i32.store offset=20
      global.get $build/stage/ir/irInstrCount
      i32.const 1
      i32.add
      global.set $build/stage/ir/irInstrCount
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner1
     global.get $build/stage/ir/irInstrCount
     i32.const 24
     i32.mul
     i32.const 122896
     i32.add
     local.tee $1
     i32.const 24
     i32.add
     i32.const 155648
     i32.gt_s
     if (result i32)
      i32.const 0
     else
      local.get $1
      i32.const 1
      i32.store8
      local.get $1
      i32.const 0
      i32.store8 offset=1
      local.get $1
      i32.const 0
      i32.store8 offset=2
      local.get $1
      i32.const 0
      i32.store8 offset=3
      local.get $1
      local.get $8
      i32.store offset=4
      local.get $1
      i32.const 0
      i32.store offset=8
      local.get $1
      i32.const 0
      i32.store offset=12
      local.get $1
      i32.const 0
      i32.store offset=16
      local.get $1
      i32.const 0
      i32.store offset=20
      global.get $build/stage/ir/irInstrCount
      i32.const 1
      i32.add
      global.set $build/stage/ir/irInstrCount
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner1
     local.get $6
     i32.load offset=8
     local.set $4
     local.get $6
     i32.load offset=12
     local.set $3
     i32.const 0
     local.set $9
     block $__inlined_func$build/stage/ir/findCommandIndex$829
      loop $for-loop|05
       local.get $9
       local.get $0
       i32.load offset=8
       local.tee $1
       i32.load offset=28
       i32.lt_s
       if
        local.get $1
        i32.load offset=24
        local.get $9
        call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
        local.tee $1
        i32.load offset=4
        local.get $3
        i32.eq
        if
         i32.const 1
         local.set $2
         i32.const 0
         local.set $10
         loop $for-loop|18
          local.get $3
          local.get $10
          i32.gt_s
          if
           block $for-break17
            local.get $1
            i32.load
            i32.const 65536
            i32.add
            local.get $10
            i32.add
            i32.load8_u
            local.get $4
            i32.const 65536
            i32.add
            local.get $10
            i32.add
            i32.load8_u
            i32.ne
            if
             i32.const 0
             local.set $2
             br $for-break17
            end
            local.get $10
            i32.const 1
            i32.add
            local.set $10
            br $for-loop|18
           end
          end
         end
         local.get $2
         br_if $__inlined_func$build/stage/ir/findCommandIndex$829
        end
        local.get $9
        i32.const 1
        i32.add
        local.set $9
        br $for-loop|05
       end
      end
      i32.const -1
      local.set $9
     end
     local.get $9
     i32.const 0
     i32.lt_s
     br_if $folding-inner1
     global.get $build/stage/ir/irInstrCount
     i32.const 24
     i32.mul
     i32.const 122896
     i32.add
     local.tee $1
     i32.const 24
     i32.add
     i32.const 155648
     i32.gt_s
     if (result i32)
      i32.const 0
     else
      local.get $1
      i32.const 8
      i32.store8
      local.get $1
      i32.const 0
      i32.store8 offset=1
      local.get $1
      i32.const 0
      i32.store8 offset=2
      local.get $1
      i32.const 0
      i32.store8 offset=3
      local.get $1
      local.get $8
      i32.store offset=4
      local.get $1
      local.get $9
      i32.store offset=8
      local.get $1
      i32.const 0
      i32.store offset=12
      local.get $1
      i32.const 0
      i32.store offset=16
      local.get $1
      i32.const 0
      i32.store offset=20
      global.get $build/stage/ir/irInstrCount
      i32.const 1
      i32.add
      global.set $build/stage/ir/irInstrCount
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner1
     global.get $build/stage/ir/irInstrCount
     i32.const 24
     i32.mul
     i32.const 122896
     i32.add
     local.tee $1
     i32.const 24
     i32.add
     i32.const 155648
     i32.gt_s
     if (result i32)
      i32.const 0
     else
      local.get $1
      i32.const 9
      i32.store8
      local.get $1
      i32.const 0
      i32.store8 offset=1
      local.get $1
      i32.const 0
      i32.store8 offset=2
      local.get $1
      i32.const 0
      i32.store8 offset=3
      local.get $1
      local.get $8
      i32.store offset=4
      local.get $1
      i32.const 0
      i32.store offset=8
      local.get $1
      i32.const 0
      i32.store offset=12
      local.get $1
      i32.const 0
      i32.store offset=16
      local.get $1
      i32.const 0
      i32.store offset=20
      global.get $build/stage/ir/irInstrCount
      i32.const 1
      i32.add
      global.set $build/stage/ir/irInstrCount
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner1
     global.get $build/stage/ir/irInstrCount
     i32.const 24
     i32.mul
     i32.const 122896
     i32.add
     local.tee $1
     i32.const 24
     i32.add
     i32.const 155648
     i32.gt_s
     if (result i32)
      i32.const 0
     else
      local.get $1
      i32.const 7
      i32.store8
      local.get $1
      i32.const 0
      i32.store8 offset=1
      local.get $1
      i32.const 0
      i32.store8 offset=2
      local.get $1
      i32.const 0
      i32.store8 offset=3
      local.get $1
      local.get $8
      i32.store offset=4
      local.get $1
      i32.const 0
      i32.store offset=8
      local.get $1
      i32.const 0
      i32.store offset=12
      local.get $1
      i32.const 0
      i32.store offset=16
      local.get $1
      i32.const 0
      i32.store offset=20
      global.get $build/stage/ir/irInstrCount
      i32.const 1
      i32.add
      global.set $build/stage/ir/irInstrCount
      i32.const 1
     end
     i32.eqz
     br_if $folding-inner1
     local.get $8
     i32.const 1
     i32.add
     local.set $8
     br $for-loop|4
    end
   end
   global.get $build/stage/ir/irInstrCount
   i32.const 24
   i32.mul
   i32.const 122896
   i32.add
   local.tee $0
   i32.const 24
   i32.add
   i32.const 155648
   i32.gt_s
   if (result i32)
    i32.const 0
   else
    local.get $0
    i32.const 11
    i32.store8
    local.get $0
    i32.const 0
    i32.store8 offset=1
    local.get $0
    i32.const 0
    i32.store8 offset=2
    local.get $0
    i32.const 0
    i32.store8 offset=3
    local.get $0
    i32.const 0
    i32.store offset=4
    local.get $0
    i32.const 0
    i32.store offset=8
    local.get $0
    i32.const 0
    i32.store offset=12
    local.get $0
    i32.const 0
    i32.store offset=16
    local.get $0
    i32.const 0
    i32.store offset=20
    global.get $build/stage/ir/irInstrCount
    i32.const 1
    i32.add
    global.set $build/stage/ir/irInstrCount
    i32.const 1
   end
   i32.eqz
   br_if $folding-inner1
   i32.const 122888
   global.get $build/stage/ir/irInstrCount
   i32.store
   i32.const 122892
   global.get $build/stage/ir/irPoolLen
   i32.store
   global.get $build/stage/ir/irPoolLen
   global.get $build/stage/ir/irInstrCount
   i32.const 24
   i32.mul
   i32.const 16
   i32.add
   i32.add
   global.set $build/stage/ir/irLen
   global.get $build/stage/ir/irLen
   return
  end
  i32.const -1
 )
 (func $build/stage/runtime/run (param $0 i32) (result i32)
  local.get $0
  call $build/stage/parser/parseMXML
  local.tee $0
  if
   local.get $0
   global.set $build/stage/diagnostics/diagCode
   global.get $build/stage/parser/errOff
   global.set $build/stage/diagnostics/diagOffset
   i32.const 1
   global.set $build/stage/diagnostics/diagStage
   local.get $0
   return
  end
  global.get $build/stage/parser/doc
  call $build/stage/validator/validateMXML
  local.tee $0
  if
   local.get $0
   global.set $build/stage/diagnostics/diagCode
   i32.const 0
   global.set $build/stage/diagnostics/diagOffset
   i32.const 2
   global.set $build/stage/diagnostics/diagStage
   local.get $0
   return
  end
  global.get $build/stage/parser/doc
  call $build/stage/codegen/codegenMXML
  i32.const 0
  i32.lt_s
  if
   global.get $build/stage/codegen/cgErr
   local.tee $0
   i32.eqz
   if
    i32.const -1
    local.set $0
   end
   local.get $0
   global.set $build/stage/diagnostics/diagCode
   i32.const 0
   global.set $build/stage/diagnostics/diagOffset
   i32.const 3
   global.set $build/stage/diagnostics/diagStage
   local.get $0
   return
  end
  global.get $build/stage/parser/doc
  call $build/stage/ir/emitIR
  i32.const 0
  i32.lt_s
  if
   i32.const -1
   global.set $build/stage/diagnostics/diagCode
   i32.const 0
   global.set $build/stage/diagnostics/diagOffset
   i32.const 4
   global.set $build/stage/diagnostics/diagStage
   i32.const -1
   return
  end
  i32.const 0
  global.set $build/stage/diagnostics/diagCode
  i32.const 0
  global.set $build/stage/diagnostics/diagOffset
  i32.const 0
  global.set $build/stage/diagnostics/diagStage
  i32.const 0
 )
 (func $build/stage/runtime/main (result i32)
  i32.const 0
 )
 (func $build/stage/parser/getErrorCode (result i32)
  global.get $build/stage/parser/errCode
 )
 (func $build/stage/codegen/getCodegenLen (result i32)
  global.get $build/stage/codegen/cgPos
 )
 (func $build/stage/ir/getIRLen (result i32)
  global.get $build/stage/ir/irLen
 )
 (func $build/stage/diagnostics/getDiagCode (result i32)
  global.get $build/stage/diagnostics/diagCode
 )
 (func $build/stage/diagnostics/getDiagOffset (result i32)
  global.get $build/stage/diagnostics/diagOffset
 )
 (func $build/stage/diagnostics/getDiagStage (result i32)
  global.get $build/stage/diagnostics/diagStage
 )
 (func $build/stage/diagnostics/errorNameInto (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  local.get $0
  if (result i32)
   local.get $0
   i32.const 1
   i32.eq
   if (result i32)
    i32.const 5648
   else
    local.get $0
    i32.const 2
    i32.eq
    if (result i32)
     i32.const 5680
    else
     local.get $0
     i32.const 3
     i32.eq
     if (result i32)
      i32.const 5728
     else
      local.get $0
      i32.const 4
      i32.eq
      if (result i32)
       i32.const 5792
      else
       local.get $0
       i32.const 5
       i32.eq
       if (result i32)
        i32.const 5856
       else
        local.get $0
        i32.const 6
        i32.eq
        if (result i32)
         i32.const 5904
        else
         local.get $0
         i32.const 7
         i32.eq
         if (result i32)
          i32.const 5952
         else
          local.get $0
          i32.const 8
          i32.eq
          if (result i32)
           i32.const 6000
          else
           local.get $0
           i32.const 9
           i32.eq
           if (result i32)
            i32.const 6048
           else
            local.get $0
            i32.const 10
            i32.eq
            if (result i32)
             i32.const 6096
            else
             local.get $0
             i32.const 11
             i32.eq
             if (result i32)
              i32.const 6160
             else
              local.get $0
              i32.const 12
              i32.eq
              if (result i32)
               i32.const 6208
              else
               local.get $0
               i32.const 13
               i32.eq
               if (result i32)
                i32.const 6256
               else
                local.get $0
                i32.const 14
                i32.eq
                if (result i32)
                 i32.const 6304
                else
                 local.get $0
                 i32.const 15
                 i32.eq
                 if (result i32)
                  i32.const 6352
                 else
                  local.get $0
                  i32.const 16
                  i32.eq
                  if (result i32)
                   i32.const 6400
                  else
                   local.get $0
                   i32.const 17
                   i32.eq
                   if (result i32)
                    i32.const 6448
                   else
                    local.get $0
                    i32.const 18
                    i32.eq
                    if (result i32)
                     i32.const 6496
                    else
                     local.get $0
                     i32.const 19
                     i32.eq
                     if (result i32)
                      i32.const 6560
                     else
                      local.get $0
                      i32.const 20
                      i32.eq
                      if (result i32)
                       i32.const 6624
                      else
                       local.get $0
                       i32.const 21
                       i32.eq
                       if (result i32)
                        i32.const 6672
                       else
                        local.get $0
                        i32.const 22
                        i32.eq
                        if (result i32)
                         i32.const 6720
                        else
                         local.get $0
                         i32.const 23
                         i32.eq
                         if (result i32)
                          i32.const 6768
                         else
                          local.get $0
                          i32.const 24
                          i32.eq
                          if (result i32)
                           i32.const 6816
                          else
                           local.get $0
                           i32.const 25
                           i32.eq
                           if (result i32)
                            i32.const 6848
                           else
                            local.get $0
                            i32.const 26
                            i32.eq
                            if (result i32)
                             i32.const 6896
                            else
                             local.get $0
                             i32.const 27
                             i32.eq
                             if (result i32)
                              i32.const 6928
                             else
                              i32.const 6960
                              i32.const 7008
                              i32.const 5568
                              local.get $0
                              i32.const 29
                              i32.eq
                              select
                              local.get $0
                              i32.const 28
                              i32.eq
                              select
                             end
                            end
                           end
                          end
                         end
                        end
                       end
                      end
                     end
                    end
                   end
                  end
                 end
                end
               end
              end
             end
            end
           end
          end
         end
        end
       end
      end
     end
    end
   end
  else
   i32.const 5616
  end
  local.tee $2
  i32.const 20
  i32.sub
  i32.load offset=16
  i32.const 1
  i32.shr_u
  local.tee $1
  i32.const 32
  i32.gt_u
  if
   i32.const 32
   local.set $1
  end
  i32.const 0
  local.set $0
  loop $for-loop|0
   local.get $0
   local.get $1
   i32.lt_s
   if
    local.get $0
    i32.const 155648
    i32.add
    local.get $0
    local.get $2
    i32.const 20
    i32.sub
    i32.load offset=16
    i32.const 1
    i32.shr_u
    i32.ge_u
    if (result i32)
     i32.const -1
    else
     local.get $2
     local.get $0
     i32.const 1
     i32.shl
     i32.add
     i32.load16_u
    end
    i32.store8
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|0
   end
  end
  local.get $1
 )
 (func $build/stage/diagnostics/stageNameInto (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  local.get $0
  i32.const 1
  i32.eq
  if (result i32)
   i32.const 7104
  else
   local.get $0
   i32.const 2
   i32.eq
   if (result i32)
    i32.const 7136
   else
    local.get $0
    i32.const 3
    i32.eq
    if (result i32)
     i32.const 7184
    else
     i32.const 7232
     i32.const 7264
     i32.const 7056
     local.get $0
     i32.const 5
     i32.eq
     select
     local.get $0
     i32.const 4
     i32.eq
     select
    end
   end
  end
  local.tee $1
  i32.const 20
  i32.sub
  i32.load offset=16
  i32.const 1
  i32.shr_u
  local.set $2
  i32.const 0
  local.set $0
  loop $for-loop|0
   local.get $0
   local.get $2
   i32.lt_s
   if
    local.get $0
    i32.const 155648
    i32.add
    local.get $0
    local.get $1
    i32.const 20
    i32.sub
    i32.load offset=16
    i32.const 1
    i32.shr_u
    i32.ge_u
    if (result i32)
     i32.const -1
    else
     local.get $1
     local.get $0
     i32.const 1
     i32.shl
     i32.add
     i32.load16_u
    end
    i32.store8
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|0
   end
  end
  local.get $2
 )
 (func $build/stage/diagnostics/getErrorNamePtr (result i32)
  i32.const 155648
 )
 (func $build/stage/parser/getVersionOff (result i32)
  global.get $build/stage/parser/doc
  i32.load
 )
 (func $build/stage/parser/getVersionLen (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=4
 )
 (func $build/stage/parser/getRuntimeIdOff (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load
 )
 (func $build/stage/parser/getRuntimeIdLen (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=4
 )
 (func $build/stage/parser/getHashOff (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=12
 )
 (func $build/stage/parser/getHashLen (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=16
 )
 (func $build/stage/parser/getMaxWorkers (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=8
  i32.load
 )
 (func $build/stage/parser/getMaxRevisions (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=8
  i32.load offset=4
 )
 (func $build/stage/parser/getTimeoutSeconds (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=8
  i32.load offset=8
 )
 (func $build/stage/parser/getMaxTasks (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=8
  i32.load offset=12
 )
 (func $build/stage/parser/getMaxToolCalls (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=8
  i32.load offset=16
 )
 (func $build/stage/parser/getCommandCount (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=28
 )
 (func $build/stage/parser/getTaskCount (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=36
 )
 (func $build/stage/parser/getAxiomCount (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=12
 )
 (func $build/stage/parser/getCommandIdOff (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=24
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load
 )
 (func $build/stage/parser/getCommandIdLen (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=24
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=4
 )
 (func $build/stage/parser/getCommandTypeOff (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=24
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=8
 )
 (func $build/stage/parser/getCommandTypeLen (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=24
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=12
 )
 (func $build/stage/parser/getCommandIsoOff (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=24
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=16
 )
 (func $build/stage/parser/getCommandIsoLen (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=24
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=20
 )
 (func $build/stage/parser/getCommandVerOff (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=24
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=24
 )
 (func $build/stage/parser/getCommandVerLen (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=24
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=28
 )
 (func $build/stage/parser/getTaskIdOff (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=32
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load
 )
 (func $build/stage/parser/getTaskIdLen (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=32
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=4
 )
 (func $build/stage/parser/getTaskCmdOff (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=32
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=8
 )
 (func $build/stage/parser/getTaskCmdLen (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=32
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=12
 )
 (func $build/stage/parser/getTaskDepCount (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=32
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=16
 )
 (func $build/stage/parser/getTaskDepOff (param $0 i32) (param $1 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=32
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=20
  local.get $1
  call $~lib/array/Array<i32>#__get
 )
 (func $build/stage/parser/getTaskDepLen (param $0 i32) (param $1 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=32
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=24
  local.get $1
  call $~lib/array/Array<i32>#__get
 )
 (func $build/stage/parser/getTaskInputCount (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=32
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=28
 )
 (func $build/stage/parser/getTaskInputKeyOff (param $0 i32) (param $1 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=32
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=32
  local.get $1
  call $~lib/array/Array<i32>#__get
 )
 (func $build/stage/parser/getTaskInputKeyLen (param $0 i32) (param $1 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=32
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=36
  local.get $1
  call $~lib/array/Array<i32>#__get
 )
 (func $build/stage/parser/getTaskInputValOff (param $0 i32) (param $1 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=32
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=40
  local.get $1
  call $~lib/array/Array<i32>#__get
 )
 (func $build/stage/parser/getTaskInputValLen (param $0 i32) (param $1 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=32
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=44
  local.get $1
  call $~lib/array/Array<i32>#__get
 )
 (func $build/stage/parser/getTaskRevLimit (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=32
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load offset=48
 )
 (func $build/stage/parser/getTaskHasRevLimit (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=32
  local.get $0
  call $~lib/array/Array<build/stage/schema/CommandDecl>#__get
  i32.load8_u offset=52
  i32.const 0
  i32.ne
 )
 (func $build/stage/parser/getAxiomOff (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=16
  local.get $0
  call $~lib/array/Array<i32>#__get
 )
 (func $build/stage/parser/getAxiomLen (param $0 i32) (result i32)
  global.get $build/stage/parser/doc
  i32.load offset=8
  i32.load offset=20
  local.get $0
  call $~lib/array/Array<i32>#__get
 )
 (func $~start
  call $start:build/stage/runtime
 )
)
