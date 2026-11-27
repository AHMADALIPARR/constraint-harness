(module
 (type $0 (func (result i32)))
 (type $1 (func (param i32) (result i32)))
 (type $2 (func (param i32 i32) (result i32)))
 (type $3 (func))
 (type $4 (func (param i32 i32 i32)))
 (type $5 (func (param i32 i32 i32 i32) (result i32)))
 (type $6 (func (param i32 i32 i32 i32)))
 (type $7 (func (param i32 i32 i32 i32 i32)))
 (type $8 (func (param i32 i32 i32 i32 i32 i32) (result i32)))
 (type $9 (func (param i32)))
 (type $10 (func (param i32 i32 i32) (result i32)))
 (import "env" "abort" (func $~lib/builtins/abort (param i32 i32 i32 i32)))
 (global $build/stage/vm/expressions_eval/sp (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/exprOutLen (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/tokPos (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/exprErr (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/evalErr (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/tokVal (mut i32) (i32.const 0))
 (global $build/stage/vm/clock/tickCount (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/tokCount (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/popInt (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/popType (mut i32) (i32.const 0))
 (global $build/stage/vm/machine/resultCode (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/popLen (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/popOff (mut i32) (i32.const 0))
 (global $build/stage/evidence/ledger/ledgerCount (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/tokKind (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/exprOff (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/exprBase (mut i32) (i32.const 0))
 (global $build/stage/evidence/trace/traceCount_ (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/bindCount (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/exprLen (mut i32) (i32.const 0))
 (global $build/stage/vm/resources/toolCallsUsed (mut i32) (i32.const 0))
 (global $build/stage/vm/resources/workersUsed (mut i32) (i32.const 0))
 (global $build/stage/vm/scheduler/schedOrderLen (mut i32) (i32.const 0))
 (global $~lib/rt/stub/offset (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/strbufPos (mut i32) (i32.const 0))
 (global $build/stage/vm/permissions/axiomCount (mut i32) (i32.const 0))
 (global $build/stage/vm/machine/irLoaded (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/identPoolBase (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/resStrLen (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/resStrOff (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/resInt (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/resType (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/tokLen (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/tokOff (mut i32) (i32.const 0))
 (global $build/stage/vm/permissions/assertsOk (mut i32) (i32.const 0))
 (global $build/stage/vm/resources/maxToolCalls (mut i32) (i32.const 0))
 (global $build/stage/vm/resources/maxWorkers (mut i32) (i32.const 0))
 (global $build/stage/vm/expressions_eval/exprType (mut i32) (i32.const 0))
 (global $build/stage/vm/permissions/failingLen (mut i32) (i32.const 0))
 (global $build/stage/vm/permissions/failingOff (mut i32) (i32.const 0))
 (global $build/stage/vm/permissions/poolBase (mut i32) (i32.const 0))
 (global $build/stage/vm/machine/taskCount_ (mut i32) (i32.const 0))
 (global $build/stage/vm/machine/irLen (mut i32) (i32.const 0))
 (global $build/stage/vm/resources/maxTasks (mut i32) (i32.const 0))
 (global $build/stage/vm/resources/timeoutSeconds (mut i32) (i32.const 0))
 (global $build/stage/vm/resources/maxRevisions (mut i32) (i32.const 0))
 (memory $0 4)
 (data $0 (i32.const 1036) "\1c\01")
 (data $0.1 (i32.const 1048) "\01\00\00\00\00\01\00\00\98/\8aB\91D7q\cf\fb\c0\b5\a5\db\b5\e9[\c2V9\f1\11\f1Y\a4\82?\92\d5^\1c\ab\98\aa\07\d8\01[\83\12\be\851$\c3}\0cUt]\ber\fe\b1\de\80\a7\06\dc\9bt\f1\9b\c1\c1i\9b\e4\86G\be\ef\c6\9d\c1\0f\cc\a1\0c$o,\e9-\aa\84tJ\dc\a9\b0\\\da\88\f9vRQ>\98m\c61\a8\c8\'\03\b0\c7\7fY\bf\f3\0b\e0\c6G\91\a7\d5Qc\ca\06g))\14\85\n\b7\'8!\1b.\fcm,M\13\r8STs\ne\bb\njv.\c9\c2\81\85,r\92\a1\e8\bf\a2Kf\1a\a8p\8bK\c2\a3Ql\c7\19\e8\92\d1$\06\99\d6\855\0e\f4p\a0j\10\16\c1\a4\19\08l7\1eLwH\'\b5\bc\b04\b3\0c\1c9J\aa\d8NO\ca\9c[\f3o.h\ee\82\8ftoc\a5x\14x\c8\84\08\02\c7\8c\fa\ff\be\90\eblP\a4\f7\a3\f9\be\f2xq\c6")
 (data $1 (i32.const 1324) ",")
 (data $1.1 (i32.const 1336) "\04\00\00\00\10\00\00\00 \04\00\00 \04\00\00\00\01\00\00@")
 (data $2 (i32.const 1372) "<")
 (data $2.1 (i32.const 1384) "\02\00\00\00 \00\00\000\001\002\003\004\005\006\007\008\009\00a\00b\00c\00d\00e\00f")
 (data $3 (i32.const 1436) ",")
 (data $3.1 (i32.const 1448) "\02\00\00\00\1c\00\00\00I\00n\00v\00a\00l\00i\00d\00 \00l\00e\00n\00g\00t\00h")
 (data $4 (i32.const 1484) ",")
 (data $4.1 (i32.const 1496) "\02\00\00\00\1a\00\00\00~\00l\00i\00b\00/\00a\00r\00r\00a\00y\00.\00t\00s")
 (data $5 (i32.const 1532) "<")
 (data $5.1 (i32.const 1544) "\02\00\00\00(\00\00\00A\00l\00l\00o\00c\00a\00t\00i\00o\00n\00 \00t\00o\00o\00 \00l\00a\00r\00g\00e")
 (data $6 (i32.const 1596) "<")
 (data $6.1 (i32.const 1608) "\02\00\00\00\1e\00\00\00~\00l\00i\00b\00/\00r\00t\00/\00s\00t\00u\00b\00.\00t\00s")
 (data $7 (i32.const 1660) "<")
 (data $7.1 (i32.const 1672) "\02\00\00\00$\00\00\00I\00n\00d\00e\00x\00 \00o\00u\00t\00 \00o\00f\00 \00r\00a\00n\00g\00e")
 (data $8 (i32.const 1724) ",")
 (data $8.1 (i32.const 1736) "\02\00\00\00\16\00\00\00m\00a\00x\00_\00w\00o\00r\00k\00e\00r\00s")
 (data $9 (i32.const 1772) ",")
 (data $9.1 (i32.const 1784) "\02\00\00\00\1a\00\00\00m\00a\00x\00_\00r\00e\00v\00i\00s\00i\00o\00n\00s")
 (data $10 (i32.const 1820) "<")
 (data $10.1 (i32.const 1832) "\02\00\00\00\1e\00\00\00t\00i\00m\00e\00o\00u\00t\00_\00s\00e\00c\00o\00n\00d\00s")
 (data $11 (i32.const 1884) ",")
 (data $11.1 (i32.const 1896) "\02\00\00\00\12\00\00\00m\00a\00x\00_\00t\00a\00s\00k\00s")
 (data $12 (i32.const 1932) ",")
 (data $12.1 (i32.const 1944) "\02\00\00\00\1c\00\00\00m\00a\00x\00_\00t\00o\00o\00l\00_\00c\00a\00l\00l\00s")
 (export "getInputPtr" (func $build/stage/vm/machine/getInputPtr))
 (export "getReplayPtr" (func $build/stage/vm/machine/getReplayPtr))
 (export "setLimits" (func $build/stage/vm/machine/setLimits))
 (export "getTaskCount" (func $build/stage/vm/machine/getTaskCount))
 (export "getResultCode" (func $build/stage/vm/machine/getResultCode))
 (export "getTaskState" (func $build/stage/vm/machine/getTaskState))
 (export "getLedgerCount" (func $build/stage/vm/machine/getLedgerCount))
 (export "getTraceCount" (func $build/stage/vm/machine/getTraceCount))
 (export "loadIR" (func $build/stage/vm/machine/loadIR))
 (export "run" (func $build/stage/vm/machine/run))
 (export "main" (func $build/stage/vm/machine/main))
 (export "replay" (func $build/stage/evidence/replay/replay))
 (export "getOrderLen" (func $build/stage/vm/scheduler/getOrderLen))
 (export "getOrderAt" (func $build/stage/vm/scheduler/getOrderAt))
 (export "getTick" (func $build/stage/vm/clock/getTick))
 (export "getMaxWorkers" (func $build/stage/vm/resources/getMaxWorkers))
 (export "getMaxToolCalls" (func $build/stage/vm/resources/getMaxToolCalls))
 (export "getFailingAxiomOff" (func $build/stage/vm/permissions/getFailingAxiomOff))
 (export "getFailingAxiomLen" (func $build/stage/vm/permissions/getFailingAxiomLen))
 (export "getLedgerPtr" (func $build/stage/evidence/ledger/getLedgerPtr))
 (export "getLedgerLen" (func $build/stage/evidence/ledger/getLedgerLen))
 (export "getFinalHashPtr" (func $build/stage/evidence/ledger/getFinalHashPtr))
 (export "getTracePtr" (func $build/stage/evidence/trace/getTracePtr))
 (export "getTraceLen" (func $build/stage/evidence/trace/getTraceLen))
 (export "getEvalType" (func $build/stage/vm/expressions_eval/getEvalType))
 (export "getEvalInt" (func $build/stage/vm/expressions_eval/getEvalInt))
 (export "getEvalStrOff" (func $build/stage/vm/expressions_eval/getEvalStrOff))
 (export "getEvalStrLen" (func $build/stage/vm/expressions_eval/getEvalStrLen))
 (export "getExprLen" (func $build/stage/vm/expressions_eval/getExprLen))
 (export "getExprType" (func $build/stage/vm/expressions_eval/getExprType))
 (export "getBindingCount" (func $build/stage/vm/expressions_eval/getBindingCount))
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
   i32.const 1552
   i32.const 1616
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
   i32.const 1552
   i32.const 1616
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
 (func $~lib/array/Array<i32>#constructor (result i32)
  (local $0 i32)
  (local $1 i32)
  i32.const 16
  i32.const 5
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
 (func $build/stage/vm/machine/getInputPtr (result i32)
  i32.const 65536
 )
 (func $build/stage/vm/machine/getReplayPtr (result i32)
  i32.const 229824
 )
 (func $build/stage/vm/machine/setLimits (param $0 i32) (param $1 i32) (param $2 i32) (param $3 i32) (param $4 i32)
  local.get $0
  global.set $build/stage/vm/resources/maxWorkers
  local.get $1
  global.set $build/stage/vm/resources/maxRevisions
  local.get $2
  global.set $build/stage/vm/resources/timeoutSeconds
  local.get $3
  global.set $build/stage/vm/resources/maxTasks
  local.get $4
  global.set $build/stage/vm/resources/maxToolCalls
  i32.const 0
  global.set $build/stage/vm/resources/workersUsed
  i32.const 0
  global.set $build/stage/vm/resources/toolCallsUsed
 )
 (func $build/stage/vm/machine/getTaskCount (result i32)
  global.get $build/stage/vm/machine/taskCount_
 )
 (func $build/stage/vm/machine/getResultCode (result i32)
  global.get $build/stage/vm/machine/resultCode
 )
 (func $build/stage/vm/machine/getTaskState (param $0 i32) (result i32)
  local.get $0
  i32.const 0
  i32.lt_s
  local.get $0
  i32.const 256
  i32.ge_s
  i32.or
  if (result i32)
   i32.const -1
  else
   local.get $0
   i32.const 2
   i32.shl
   i32.const 223808
   i32.add
   i32.load
  end
 )
 (func $build/stage/vm/machine/getLedgerCount (result i32)
  global.get $build/stage/evidence/ledger/ledgerCount
 )
 (func $build/stage/vm/machine/getTraceCount (result i32)
  global.get $build/stage/evidence/trace/traceCount_
 )
 (func $build/stage/mxml/ir/validateIR (param $0 i32) (param $1 i32) (result i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  block $folding-inner0
   local.get $1
   i32.const 16
   i32.lt_s
   br_if $folding-inner0
   local.get $0
   i32.load
   i32.const 1296650801
   i32.ne
   br_if $folding-inner0
   local.get $0
   i32.load offset=4
   i32.const 1
   i32.ne
   br_if $folding-inner0
   local.get $0
   i32.load offset=12
   local.tee $2
   local.get $0
   i32.load offset=8
   local.tee $4
   i32.or
   i32.const 0
   i32.lt_s
   br_if $folding-inner0
   local.get $1
   local.get $4
   i32.const 24
   i32.mul
   i32.const 16
   i32.add
   local.get $2
   i32.add
   i32.ne
   br_if $folding-inner0
   loop $for-loop|0
    local.get $3
    local.get $4
    i32.lt_s
    if
     local.get $0
     i32.const 16
     i32.add
     local.get $3
     i32.const 24
     i32.mul
     i32.add
     local.tee $5
     i32.load8_u
     local.tee $1
     i32.eqz
     local.get $1
     i32.const 11
     i32.gt_u
     i32.or
     br_if $folding-inner0
     local.get $1
     i32.const 10
     i32.eq
     local.get $1
     i32.const 3
     i32.eq
     i32.or
     if
      local.get $5
      i32.load offset=4
      local.tee $1
      local.get $5
      i32.load offset=8
      local.tee $5
      i32.add
      local.get $2
      i32.gt_s
      local.get $1
      local.get $5
      i32.or
      i32.const 0
      i32.lt_s
      i32.or
      br_if $folding-inner0
     else
      local.get $1
      i32.const 5
      i32.eq
      if
       local.get $5
       i32.load offset=16
       local.set $1
       local.get $5
       i32.load offset=20
       local.set $6
       local.get $5
       i32.load offset=8
       local.tee $7
       local.get $5
       i32.load offset=12
       local.tee $5
       i32.add
       local.get $2
       i32.gt_s
       local.get $5
       local.get $7
       i32.or
       i32.const 0
       i32.lt_s
       i32.or
       br_if $folding-inner0
       local.get $1
       local.get $6
       i32.or
       i32.const 0
       i32.lt_s
       local.get $1
       local.get $6
       i32.add
       local.get $2
       i32.gt_s
       i32.or
       br_if $folding-inner0
      end
     end
     local.get $3
     i32.const 1
     i32.add
     local.set $3
     br $for-loop|0
    end
   end
   i32.const 0
   return
  end
  i32.const 26
 )
 (func $build/stage/vm/machine/loadIR (param $0 i32) (param $1 i32) (result i32)
  (local $2 i32)
  (local $3 i32)
  local.get $0
  local.get $1
  call $build/stage/mxml/ir/validateIR
  local.tee $3
  if
   i32.const 0
   global.set $build/stage/vm/machine/irLoaded
   local.get $3
   global.set $build/stage/vm/machine/resultCode
   local.get $3
   return
  end
  local.get $1
  i32.const 32768
  i32.gt_s
  if
   i32.const 0
   global.set $build/stage/vm/machine/irLoaded
   i32.const 26
   global.set $build/stage/vm/machine/resultCode
   i32.const 26
   return
  end
  local.get $0
  i32.const 65536
  i32.ne
  if
   loop $for-loop|0
    local.get $1
    local.get $2
    i32.gt_s
    if
     local.get $2
     i32.const 65536
     i32.add
     local.get $0
     local.get $2
     i32.add
     i32.load8_u
     i32.store8
     local.get $2
     i32.const 1
     i32.add
     local.set $2
     br $for-loop|0
    end
   end
  end
  local.get $1
  global.set $build/stage/vm/machine/irLen
  i32.const 1
  global.set $build/stage/vm/machine/irLoaded
  i32.const 0
  global.set $build/stage/vm/machine/resultCode
  i32.const 0
  global.set $build/stage/vm/clock/tickCount
  i32.const 0
  global.set $build/stage/evidence/ledger/ledgerCount
  i32.const 0
  global.set $build/stage/evidence/trace/traceCount_
  i32.const 0
  global.set $build/stage/vm/resources/workersUsed
  i32.const 0
  global.set $build/stage/vm/resources/toolCallsUsed
  i32.const 0
  global.set $build/stage/vm/expressions_eval/bindCount
  i32.const 0
  global.set $build/stage/vm/expressions_eval/strbufPos
  i32.const 0
  local.set $1
  i32.const 65544
  i32.load
  local.set $2
  i32.const 0
  local.set $0
  loop $for-loop|00
   local.get $0
   local.get $2
   i32.lt_s
   if
    local.get $1
    i32.const 1
    i32.add
    local.get $1
    local.get $0
    i32.const 24
    i32.mul
    i32.const 65552
    i32.add
    i32.load8_u
    i32.const 1
    i32.eq
    select
    local.set $1
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|00
   end
  end
  local.get $1
  local.tee $0
  global.set $build/stage/vm/machine/taskCount_
  local.get $1
  i32.const 256
  i32.le_s
  local.get $1
  i32.const 0
  i32.gt_s
  i32.and
  if
   i32.const 0
   local.set $1
   loop $for-loop|001
    local.get $0
    local.get $1
    i32.gt_s
    if
     local.get $1
     i32.const 2
     i32.shl
     i32.const 223808
     i32.add
     i32.const 0
     i32.store
     local.get $1
     i32.const 1
     i32.add
     local.set $1
     br $for-loop|001
    end
   end
  end
  i32.const 0
  local.set $0
  loop $for-loop|1
   local.get $0
   i32.const 256
   i32.lt_s
   if
    local.get $0
    i32.const 3
    i32.shl
    local.tee $1
    i32.const 227520
    i32.add
    i32.const 0
    i32.store
    local.get $1
    i32.const 227524
    i32.add
    i32.const 0
    i32.store
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|1
   end
  end
  i32.const 0
 )
 (func $build/stage/vm/scheduler/schedule (param $0 i32) (result i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  i32.const 65536
  local.get $0
  call $build/stage/mxml/ir/validateIR
  local.tee $0
  if
   local.get $0
   return
  end
  i32.const 65544
  i32.load
  local.set $2
  i32.const 0
  local.set $0
  loop $for-loop|0
   local.get $0
   local.get $2
   i32.lt_s
   if
    local.get $1
    i32.const 1
    i32.add
    local.get $1
    local.get $0
    i32.const 24
    i32.mul
    i32.const 65552
    i32.add
    i32.load8_u
    i32.const 1
    i32.eq
    select
    local.set $1
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|0
   end
  end
  local.get $1
  local.tee $2
  i32.const 0
  i32.le_s
  local.get $1
  i32.const 256
  i32.gt_s
  i32.or
  if
   i32.const 26
   return
  end
  i32.const 0
  global.set $build/stage/vm/scheduler/schedOrderLen
  i32.const 65544
  i32.load
  local.set $4
  i32.const 0
  local.set $0
  loop $for-loop|00
   local.get $0
   local.get $4
   i32.lt_s
   if
    local.get $0
    i32.const 24
    i32.mul
    i32.const 65552
    i32.add
    local.tee $1
    i32.load8_u
    local.tee $5
    i32.const 4
    i32.eq
    if
     local.get $1
     i32.load offset=8
     local.set $5
     local.get $1
     i32.load offset=4
     local.tee $1
     i32.const 0
     i32.lt_s
     local.get $1
     local.get $2
     i32.ge_s
     i32.or
     if
      i32.const 26
      return
     end
     local.get $5
     i32.const 0
     i32.lt_s
     local.get $2
     local.get $5
     i32.le_s
     i32.or
     if
      i32.const 22
      return
     end
    else
     local.get $5
     i32.const 5
     i32.eq
     local.get $5
     i32.const 1
     i32.eq
     i32.or
     local.get $5
     i32.const 6
     i32.eq
     i32.or
     local.get $5
     i32.const 7
     i32.eq
     i32.or
     local.get $5
     i32.const 8
     i32.eq
     i32.or
     local.get $5
     i32.const 9
     i32.eq
     i32.or
     local.get $5
     i32.const 2
     i32.eq
     i32.or
     if
      local.get $0
      i32.const 24
      i32.mul
      i32.const 65552
      i32.add
      i32.load offset=4
      local.tee $1
      i32.const 0
      i32.lt_s
      local.get $1
      local.get $2
      i32.ge_s
      i32.or
      if
       i32.const 26
       return
      end
     end
    end
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|00
   end
  end
  i32.const 0
  local.set $0
  loop $for-loop|1
   local.get $0
   local.get $2
   i32.lt_s
   if
    local.get $0
    i32.const 2
    i32.shl
    i32.const 225856
    i32.add
    i32.const 0
    i32.store
    local.get $0
    i32.const 226880
    i32.add
    i32.const 0
    i32.store8
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|1
   end
  end
  i32.const 0
  local.set $0
  loop $for-loop|2
   local.get $0
   local.get $4
   i32.lt_s
   if
    local.get $0
    i32.const 24
    i32.mul
    i32.const 65552
    i32.add
    local.tee $1
    i32.load8_u
    i32.const 4
    i32.eq
    if
     local.get $1
     i32.load offset=4
     i32.const 2
     i32.shl
     i32.const 225856
     i32.add
     local.tee $1
     local.get $1
     i32.load
     i32.const 1
     i32.add
     i32.store
    end
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|2
   end
  end
  loop $for-loop|3
   local.get $2
   local.get $3
   i32.gt_s
   if
    i32.const -1
    local.set $1
    i32.const 0
    local.set $0
    loop $for-loop|4
     local.get $0
     local.get $2
     i32.lt_s
     if
      block $for-break4
       local.get $0
       i32.const 226880
       i32.add
       i32.load8_u
       if (result i32)
        i32.const 1
       else
        local.get $0
        i32.const 2
        i32.shl
        i32.const 225856
        i32.add
        i32.load
       end
       i32.eqz
       if
        local.get $0
        local.set $1
        br $for-break4
       end
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $for-loop|4
      end
     end
    end
    local.get $1
    i32.const 0
    i32.lt_s
    if
     i32.const 21
     return
    end
    global.get $build/stage/vm/scheduler/schedOrderLen
    i32.const 2
    i32.shl
    i32.const 224832
    i32.add
    local.get $1
    i32.store
    global.get $build/stage/vm/scheduler/schedOrderLen
    i32.const 1
    i32.add
    global.set $build/stage/vm/scheduler/schedOrderLen
    local.get $1
    i32.const 226880
    i32.add
    i32.const 1
    i32.store8
    i32.const 0
    local.set $0
    loop $for-loop|5
     local.get $0
     local.get $4
     i32.lt_s
     if
      local.get $0
      i32.const 24
      i32.mul
      i32.const 65552
      i32.add
      local.tee $5
      i32.load8_u
      i32.const 4
      i32.eq
      if (result i32)
       local.get $1
       local.get $5
       i32.load offset=8
       i32.eq
      else
       i32.const 0
      end
      if
       local.get $0
       i32.const 24
       i32.mul
       i32.const 65552
       i32.add
       i32.load offset=4
       i32.const 2
       i32.shl
       i32.const 225856
       i32.add
       local.tee $5
       local.get $5
       i32.load
       i32.const 1
       i32.sub
       i32.store
      end
      local.get $0
      i32.const 1
      i32.add
      local.set $0
      br $for-loop|5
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
 )
 (func $build/stage/evidence/digest/sha256Digest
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
  loop $while-continue|0
   local.get $17
   i32.const 64
   i32.lt_s
   if
    i32.const 0
    local.set $1
    loop $for-loop|1
     local.get $1
     i32.const 16
     i32.lt_s
     if
      local.get $17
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
        i32.const 45
        i32.lt_s
        if (result i32)
         local.get $4
         i32.const 229568
         i32.add
         i32.load8_u
        else
         local.get $4
         i32.const 45
         i32.eq
         if (result i32)
          i32.const 128
         else
          local.get $4
          i32.const 56
          i32.ge_s
          if (result i32)
           i64.const 360
           i32.const 63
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
      local.get $1
      i32.const 2
      i32.shl
      i32.const 230032
      i32.add
      local.get $3
      i32.store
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
      local.get $1
      i32.const 2
      i32.shl
      local.tee $0
      i32.const 229972
      i32.add
      i32.load
      local.set $2
      local.get $0
      i32.const 230032
      i32.add
      local.get $0
      i32.const 230004
      i32.add
      i32.load
      local.get $0
      i32.const 229968
      i32.add
      i32.load
      local.get $2
      i32.const 7
      i32.rotr
      local.get $2
      i32.const 18
      i32.rotr
      i32.xor
      local.get $2
      i32.const 3
      i32.shr_u
      i32.xor
      i32.add
      i32.add
      local.get $0
      i32.const 230024
      i32.add
      i32.load
      local.tee $0
      i32.const 17
      i32.rotr
      local.get $0
      i32.const 19
      i32.rotr
      i32.xor
      local.get $0
      i32.const 10
      i32.shr_u
      i32.xor
      i32.add
      i32.store
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      br $for-loop|3
     end
    end
    local.get $8
    local.set $4
    local.get $9
    local.set $1
    local.get $10
    local.set $0
    local.get $11
    local.set $7
    local.get $12
    local.set $5
    local.get $13
    local.set $2
    local.get $14
    local.set $3
    local.get $15
    local.set $6
    i32.const 0
    local.set $16
    loop $for-loop|4
     local.get $16
     i32.const 64
     i32.lt_s
     if
      local.get $16
      i32.const 1356
      i32.load
      i32.ge_u
      if
       i32.const 1680
       i32.const 1504
       i32.const 114
       i32.const 42
       call $~lib/builtins/abort
       unreachable
      end
      local.get $16
      i32.const 2
      i32.shl
      local.tee $18
      i32.const 230032
      i32.add
      i32.load
      i32.const 1348
      i32.load
      local.get $18
      i32.add
      i32.load
      local.get $6
      local.get $5
      i32.const 6
      i32.rotr
      local.get $5
      i32.const 11
      i32.rotr
      i32.xor
      local.get $5
      i32.const 25
      i32.rotr
      i32.xor
      i32.add
      local.get $2
      local.get $5
      i32.and
      local.get $5
      i32.const -1
      i32.xor
      local.get $3
      i32.and
      i32.xor
      i32.add
      i32.add
      i32.add
      local.set $18
      local.get $4
      i32.const 2
      i32.rotr
      local.get $4
      i32.const 13
      i32.rotr
      i32.xor
      local.get $4
      i32.const 22
      i32.rotr
      i32.xor
      local.get $0
      local.get $1
      i32.and
      local.get $1
      local.get $4
      i32.and
      local.get $0
      local.get $4
      i32.and
      i32.xor
      i32.xor
      i32.add
      local.set $19
      local.get $3
      local.set $6
      local.get $2
      local.set $3
      local.get $5
      local.set $2
      local.get $7
      local.get $18
      i32.add
      local.set $5
      local.get $0
      local.set $7
      local.get $1
      local.set $0
      local.get $4
      local.set $1
      local.get $18
      local.get $19
      i32.add
      local.set $4
      local.get $16
      i32.const 1
      i32.add
      local.set $16
      br $for-loop|4
     end
    end
    local.get $4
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
    local.get $5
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
    local.get $17
    i32.const -64
    i32.sub
    local.set $17
    br $while-continue|0
   end
  end
  i32.const 229632
  local.get $8
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 229633
  local.get $8
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 229634
  local.get $8
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 229635
  local.get $8
  i32.store8
  i32.const 229636
  local.get $9
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 229637
  local.get $9
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 229638
  local.get $9
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 229639
  local.get $9
  i32.store8
  i32.const 229640
  local.get $10
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 229641
  local.get $10
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 229642
  local.get $10
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 229643
  local.get $10
  i32.store8
  i32.const 229644
  local.get $11
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 229645
  local.get $11
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 229646
  local.get $11
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 229647
  local.get $11
  i32.store8
  i32.const 229648
  local.get $12
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 229649
  local.get $12
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 229650
  local.get $12
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 229651
  local.get $12
  i32.store8
  i32.const 229652
  local.get $13
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 229653
  local.get $13
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 229654
  local.get $13
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 229655
  local.get $13
  i32.store8
  i32.const 229656
  local.get $14
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 229657
  local.get $14
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 229658
  local.get $14
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 229659
  local.get $14
  i32.store8
  i32.const 229660
  local.get $15
  i32.const 24
  i32.shr_u
  i32.store8
  i32.const 229661
  local.get $15
  i32.const 16
  i32.shr_u
  i32.store8
  i32.const 229662
  local.get $15
  i32.const 8
  i32.shr_u
  i32.store8
  i32.const 229663
  local.get $15
  i32.store8
 )
 (func $build/stage/evidence/ledger/append (param $0 i32) (param $1 i32) (param $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  global.get $build/stage/evidence/ledger/ledgerCount
  i32.const 1300
  i32.ge_s
  if
   return
  end
  global.get $build/stage/evidence/ledger/ledgerCount
  i32.const 80
  i32.mul
  local.tee $5
  i32.const 98304
  i32.add
  local.tee $4
  global.get $build/stage/evidence/ledger/ledgerCount
  i32.store
  local.get $4
  local.get $2
  i32.store offset=4
  local.get $4
  local.get $0
  i32.store8 offset=8
  local.get $4
  i32.const 0
  i32.store8 offset=9
  local.get $4
  i32.const 0
  i32.store8 offset=10
  local.get $4
  i32.const 0
  i32.store8 offset=11
  local.get $4
  local.get $1
  i32.store offset=12
  global.get $build/stage/evidence/ledger/ledgerCount
  if
   local.get $5
   i32.const 98272
   i32.add
   local.set $5
   loop $for-loop|1
    local.get $3
    i32.const 32
    i32.lt_s
    if
     local.get $4
     i32.const 16
     i32.add
     local.get $3
     i32.add
     local.get $3
     local.get $5
     i32.add
     i32.load8_u
     i32.store8
     local.get $3
     i32.const 1
     i32.add
     local.set $3
     br $for-loop|1
    end
   end
  else
   loop $for-loop|0
    local.get $3
    i32.const 32
    i32.lt_s
    if
     local.get $4
     i32.const 16
     i32.add
     local.get $3
     i32.add
     i32.const 0
     i32.store8
     local.get $3
     i32.const 1
     i32.add
     local.set $3
     br $for-loop|0
    end
   end
  end
  i32.const 0
  local.set $3
  loop $for-loop|2
   local.get $3
   i32.const 32
   i32.lt_s
   if
    local.get $3
    i32.const 229568
    i32.add
    local.get $4
    i32.const 16
    i32.add
    local.get $3
    i32.add
    i32.load8_u
    i32.store8
    local.get $3
    i32.const 1
    i32.add
    local.set $3
    br $for-loop|2
   end
  end
  i32.const 229600
  global.get $build/stage/evidence/ledger/ledgerCount
  i32.store
  i32.const 229604
  local.get $2
  i32.store
  i32.const 229608
  local.get $0
  i32.store8
  i32.const 229609
  local.get $1
  i32.store
  call $build/stage/evidence/digest/sha256Digest
  local.get $4
  i32.const 48
  i32.add
  local.set $1
  i32.const 0
  local.set $0
  loop $for-loop|00
   local.get $0
   i32.const 16
   i32.lt_s
   if
    local.get $1
    local.get $0
    i32.const 1
    i32.shl
    i32.add
    local.get $0
    i32.const 229632
    i32.add
    i32.load8_u
    local.tee $2
    i32.const 4
    i32.shr_u
    local.tee $3
    i32.const 1388
    i32.load
    i32.const 1
    i32.shr_u
    i32.ge_u
    if (result i32)
     i32.const -1
    else
     local.get $3
     i32.const 1
     i32.shl
     i32.const 1392
     i32.add
     i32.load16_u
    end
    i32.store8
    local.get $1
    local.get $0
    i32.const 1
    i32.shl
    i32.add
    local.get $2
    i32.const 15
    i32.and
    local.tee $2
    i32.const 1388
    i32.load
    i32.const 1
    i32.shr_u
    i32.ge_u
    if (result i32)
     i32.const -1
    else
     local.get $2
     i32.const 1
     i32.shl
     i32.const 1392
     i32.add
     i32.load16_u
    end
    i32.store8 offset=1
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|00
   end
  end
  global.get $build/stage/evidence/ledger/ledgerCount
  i32.const 1
  i32.add
  global.set $build/stage/evidence/ledger/ledgerCount
 )
 (func $build/stage/vm/scheduler/getOrderLen (result i32)
  global.get $build/stage/vm/scheduler/schedOrderLen
 )
 (func $build/stage/vm/scheduler/getOrderAt (param $0 i32) (result i32)
  local.get $0
  i32.const 0
  i32.lt_s
  local.get $0
  global.get $build/stage/vm/scheduler/schedOrderLen
  i32.ge_s
  i32.or
  if
   i32.const -1
   return
  end
  local.get $0
  i32.const 2
  i32.shl
  i32.const 224832
  i32.add
  i32.load
 )
 (func $build/stage/vm/expressions_eval/storeBinding (param $0 i32) (param $1 i32) (param $2 i32) (param $3 i32) (param $4 i32) (param $5 i32) (result i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  (local $10 i32)
  (local $11 i32)
  local.get $2
  i32.const 2
  i32.eq
  local.get $4
  i32.const 219712
  i32.ge_s
  i32.and
  local.get $4
  i32.const 221760
  i32.lt_s
  i32.and
  if
   block $__inlined_func$build/stage/vm/expressions_eval/strbufCopy$54 (result i32)
    global.get $build/stage/vm/expressions_eval/strbufPos
    local.get $5
    i32.add
    i32.const 2048
    i32.gt_s
    if
     i32.const 24
     global.set $build/stage/vm/expressions_eval/evalErr
     i32.const -1
     br $__inlined_func$build/stage/vm/expressions_eval/strbufCopy$54
    end
    global.get $build/stage/vm/expressions_eval/strbufPos
    i32.const 221760
    i32.add
    local.set $8
    loop $for-loop|0
     local.get $5
     local.get $6
     i32.gt_s
     if
      local.get $6
      local.get $8
      i32.add
      local.get $4
      local.get $6
      i32.add
      i32.load8_u
      i32.store8
      local.get $6
      i32.const 1
      i32.add
      local.set $6
      br $for-loop|0
     end
    end
    global.get $build/stage/vm/expressions_eval/strbufPos
    local.get $5
    i32.add
    global.set $build/stage/vm/expressions_eval/strbufPos
    local.get $8
   end
   local.tee $4
   i32.const 0
   i32.lt_s
   if
    i32.const 24
    return
   end
  end
  loop $for-loop|00
   local.get $7
   global.get $build/stage/vm/expressions_eval/bindCount
   i32.lt_s
   if
    block $__inlined_func$build/stage/vm/expressions_eval/bytesEq$55 (result i32)
     global.get $build/stage/vm/expressions_eval/identPoolBase
     local.get $7
     i32.const 24
     i32.mul
     i32.const 227136
     i32.add
     local.tee $10
     i32.load
     i32.add
     local.set $11
     i32.const 0
     local.get $10
     i32.load offset=4
     local.tee $9
     local.get $1
     i32.ne
     br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEq$55
     drop
     global.get $build/stage/vm/expressions_eval/identPoolBase
     local.get $0
     i32.add
     local.set $8
     i32.const 0
     local.set $6
     loop $for-loop|01
      local.get $6
      local.get $9
      i32.lt_s
      if
       i32.const 0
       local.get $6
       local.get $11
       i32.add
       i32.load8_u
       local.get $6
       local.get $8
       i32.add
       i32.load8_u
       i32.ne
       br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEq$55
       drop
       local.get $6
       i32.const 1
       i32.add
       local.set $6
       br $for-loop|01
      end
     end
     i32.const 1
    end
    if
     local.get $10
     local.get $2
     i32.store offset=8
     local.get $10
     local.get $3
     i32.store offset=12
     local.get $10
     local.get $4
     i32.store offset=16
     local.get $10
     local.get $5
     i32.store offset=20
     i32.const 0
     return
    end
    local.get $7
    i32.const 1
    i32.add
    local.set $7
    br $for-loop|00
   end
  end
  global.get $build/stage/vm/expressions_eval/bindCount
  i32.const 16
  i32.ge_s
  if
   i32.const 24
   return
  end
  global.get $build/stage/vm/expressions_eval/bindCount
  i32.const 24
  i32.mul
  i32.const 227136
  i32.add
  local.tee $6
  local.get $0
  i32.store
  local.get $6
  local.get $1
  i32.store offset=4
  local.get $6
  local.get $2
  i32.store offset=8
  local.get $6
  local.get $3
  i32.store offset=12
  local.get $6
  local.get $4
  i32.store offset=16
  local.get $6
  local.get $5
  i32.store offset=20
  global.get $build/stage/vm/expressions_eval/bindCount
  i32.const 1
  i32.add
  global.set $build/stage/vm/expressions_eval/bindCount
  i32.const 0
 )
 (func $~lib/array/Array<i32>#__set (param $0 i32) (param $1 i32) (param $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  (local $7 i32)
  (local $8 i32)
  (local $9 i32)
  (local $10 i32)
  (local $11 i32)
  local.get $1
  local.get $0
  i32.load offset=12
  i32.ge_u
  if
   local.get $1
   i32.const 0
   i32.lt_s
   if
    i32.const 1680
    i32.const 1504
    i32.const 130
    i32.const 22
    call $~lib/builtins/abort
    unreachable
   end
   local.get $1
   i32.const 1
   i32.add
   local.tee $5
   local.get $0
   i32.load offset=8
   local.tee $11
   i32.const 2
   i32.shr_u
   i32.gt_u
   if
    local.get $5
    i32.const 268435455
    i32.gt_u
    if
     i32.const 1456
     i32.const 1504
     i32.const 19
     i32.const 48
     call $~lib/builtins/abort
     unreachable
    end
    local.get $0
    i32.load
    local.set $10
    i32.const 1073741820
    local.get $11
    i32.const 1
    i32.shl
    local.tee $3
    local.get $3
    i32.const 1073741820
    i32.ge_u
    select
    local.tee $4
    i32.const 8
    local.get $5
    local.get $5
    i32.const 8
    i32.le_u
    select
    i32.const 2
    i32.shl
    local.tee $3
    local.get $3
    local.get $4
    i32.lt_u
    select
    local.tee $9
    i32.const 1073741804
    i32.gt_u
    if
     i32.const 1552
     i32.const 1616
     i32.const 99
     i32.const 30
     call $~lib/builtins/abort
     unreachable
    end
    local.get $10
    i32.const 16
    i32.sub
    local.tee $4
    i32.const 15
    i32.and
    i32.const 1
    local.get $4
    select
    if
     i32.const 0
     i32.const 1616
     i32.const 45
     i32.const 3
     call $~lib/builtins/abort
     unreachable
    end
    global.get $~lib/rt/stub/offset
    local.get $4
    i32.const 4
    i32.sub
    local.tee $8
    i32.load
    local.tee $6
    local.get $4
    i32.add
    i32.eq
    local.set $5
    local.get $9
    i32.const 16
    i32.add
    local.tee $3
    i32.const 19
    i32.add
    i32.const -16
    i32.and
    i32.const 4
    i32.sub
    local.set $7
    local.get $3
    local.get $6
    i32.gt_u
    if
     local.get $5
     if
      local.get $3
      i32.const 1073741820
      i32.gt_u
      if
       i32.const 1552
       i32.const 1616
       i32.const 52
       i32.const 33
       call $~lib/builtins/abort
       unreachable
      end
      local.get $4
      local.get $7
      i32.add
      local.tee $6
      memory.size
      local.tee $5
      i32.const 16
      i32.shl
      i32.const 15
      i32.add
      i32.const -16
      i32.and
      local.tee $3
      i32.gt_u
      if
       local.get $5
       local.get $6
       local.get $3
       i32.sub
       i32.const 65535
       i32.add
       i32.const -65536
       i32.and
       i32.const 16
       i32.shr_u
       local.tee $3
       local.get $3
       local.get $5
       i32.lt_s
       select
       memory.grow
       i32.const 0
       i32.lt_s
       if
        local.get $3
        memory.grow
        i32.const 0
        i32.lt_s
        if
         unreachable
        end
       end
      end
      local.get $6
      global.set $~lib/rt/stub/offset
      local.get $8
      local.get $7
      i32.store
     else
      local.get $7
      local.get $6
      i32.const 1
      i32.shl
      local.tee $3
      local.get $3
      local.get $7
      i32.lt_u
      select
      call $~lib/rt/stub/__alloc
      local.tee $3
      local.get $4
      local.get $6
      memory.copy
      local.get $3
      local.set $4
     end
    else
     local.get $5
     if
      local.get $4
      local.get $7
      i32.add
      global.set $~lib/rt/stub/offset
      local.get $8
      local.get $7
      i32.store
     end
    end
    local.get $4
    i32.const 4
    i32.sub
    local.get $9
    i32.store offset=16
    local.get $4
    i32.const 16
    i32.add
    local.tee $3
    local.get $11
    i32.add
    i32.const 0
    local.get $9
    local.get $11
    i32.sub
    memory.fill
    local.get $3
    local.get $10
    i32.ne
    if
     local.get $0
     local.get $3
     i32.store
     local.get $0
     local.get $3
     i32.store offset=4
    end
    local.get $0
    local.get $9
    i32.store offset=8
   end
   local.get $0
   local.get $1
   i32.const 1
   i32.add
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
 (func $build/stage/vm/expressions_eval/addTok (param $0 i32) (param $1 i32) (param $2 i32) (param $3 i32) (result i32)
  global.get $build/stage/vm/expressions_eval/tokCount
  i32.const 128
  i32.ge_s
  if
   i32.const 24
   global.set $build/stage/vm/expressions_eval/exprErr
   i32.const 0
   return
  end
  global.get $build/stage/vm/expressions_eval/tokKind
  global.get $build/stage/vm/expressions_eval/tokCount
  local.get $0
  call $~lib/array/Array<i32>#__set
  global.get $build/stage/vm/expressions_eval/tokOff
  global.get $build/stage/vm/expressions_eval/tokCount
  local.get $1
  call $~lib/array/Array<i32>#__set
  global.get $build/stage/vm/expressions_eval/tokLen
  global.get $build/stage/vm/expressions_eval/tokCount
  local.get $2
  call $~lib/array/Array<i32>#__set
  global.get $build/stage/vm/expressions_eval/tokVal
  global.get $build/stage/vm/expressions_eval/tokCount
  local.get $3
  call $~lib/array/Array<i32>#__set
  global.get $build/stage/vm/expressions_eval/tokCount
  i32.const 1
  i32.add
  global.set $build/stage/vm/expressions_eval/tokCount
  i32.const 1
 )
 (func $build/stage/vm/expressions_eval/tokenize (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i64)
  (local $3 i64)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  i32.const 0
  global.set $build/stage/vm/expressions_eval/tokCount
  i32.const 0
  global.set $build/stage/vm/expressions_eval/tokPos
  i32.const 0
  global.set $build/stage/vm/expressions_eval/exprErr
  block $folding-inner1
   block $folding-inner0
    loop $while-continue|0
     local.get $0
     global.get $build/stage/vm/expressions_eval/exprLen
     i32.lt_s
     if
      global.get $build/stage/vm/expressions_eval/exprBase
      global.get $build/stage/vm/expressions_eval/exprOff
      i32.add
      local.get $0
      i32.add
      i32.load8_u
      local.tee $1
      i32.const 9
      i32.eq
      local.get $1
      i32.const 32
      i32.eq
      i32.or
      local.get $1
      i32.const 10
      i32.eq
      i32.or
      local.get $1
      i32.const 13
      i32.eq
      i32.or
      if
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $while-continue|0
      end
      local.get $1
      i32.const 57
      i32.le_u
      local.get $1
      i32.const 48
      i32.ge_u
      i32.and
      if
       local.get $0
       local.set $1
       i64.const 0
       local.set $2
       loop $while-continue|1
        local.get $0
        global.get $build/stage/vm/expressions_eval/exprLen
        i32.lt_s
        if (result i32)
         global.get $build/stage/vm/expressions_eval/exprBase
         global.get $build/stage/vm/expressions_eval/exprOff
         i32.add
         local.get $0
         i32.add
         i32.load8_u
         local.tee $4
         i32.const 57
         i32.le_u
         local.get $4
         i32.const 48
         i32.ge_u
         i32.and
        else
         i32.const 0
        end
        if
         local.get $2
         i64.const 2147483647
         global.get $build/stage/vm/expressions_eval/exprBase
         global.get $build/stage/vm/expressions_eval/exprOff
         i32.add
         local.get $0
         i32.add
         i32.load8_u
         i32.const 48
         i32.sub
         i64.extend_i32_s
         local.tee $3
         i64.sub
         i64.const 10
         i64.div_s
         i64.gt_s
         if
          i32.const 23
          global.set $build/stage/vm/expressions_eval/exprErr
          i32.const 23
          return
         end
         local.get $2
         i64.const 10
         i64.mul
         local.get $3
         i64.add
         local.set $2
         local.get $0
         i32.const 1
         i32.add
         local.set $0
         br $while-continue|1
        end
       end
       i32.const 1
       local.get $1
       local.get $0
       local.get $1
       i32.sub
       local.get $2
       i32.wrap_i64
       call $build/stage/vm/expressions_eval/addTok
       i32.eqz
       br_if $folding-inner0
       br $while-continue|0
      end
      local.get $1
      i32.const 34
      i32.eq
      if
       local.get $0
       i32.const 1
       i32.add
       local.tee $1
       local.set $0
       loop $while-continue|2
        local.get $0
        global.get $build/stage/vm/expressions_eval/exprLen
        i32.lt_s
        if (result i32)
         global.get $build/stage/vm/expressions_eval/exprBase
         global.get $build/stage/vm/expressions_eval/exprOff
         i32.add
         local.get $0
         i32.add
         i32.load8_u
         i32.const 34
         i32.ne
        else
         i32.const 0
        end
        if
         global.get $build/stage/vm/expressions_eval/exprBase
         global.get $build/stage/vm/expressions_eval/exprOff
         i32.add
         local.get $0
         i32.add
         i32.load8_u
         i32.const 92
         i32.eq
         br_if $folding-inner1
         local.get $0
         i32.const 1
         i32.add
         local.set $0
         br $while-continue|2
        end
       end
       local.get $0
       global.get $build/stage/vm/expressions_eval/exprLen
       i32.ge_s
       br_if $folding-inner1
       i32.const 2
       local.get $1
       local.get $0
       local.get $1
       i32.sub
       i32.const 0
       call $build/stage/vm/expressions_eval/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $while-continue|0
      end
      local.get $1
      i32.const 95
      i32.eq
      local.set $4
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
       local.get $1
       i32.const 122
       i32.le_u
       local.get $1
       i32.const 97
       i32.ge_u
       i32.and
      end
      local.get $4
      i32.or
      if
       local.get $0
       local.set $1
       loop $while-continue|3
        local.get $0
        global.get $build/stage/vm/expressions_eval/exprLen
        i32.lt_s
        if
         global.get $build/stage/vm/expressions_eval/exprBase
         global.get $build/stage/vm/expressions_eval/exprOff
         i32.add
         local.get $0
         i32.add
         i32.load8_u
         local.tee $5
         i32.const 46
         i32.eq
         local.set $6
         local.get $5
         i32.const 95
         i32.eq
         local.set $4
         local.get $5
         i32.const 90
         i32.le_u
         local.get $5
         i32.const 65
         i32.ge_u
         i32.and
         if (result i32)
          i32.const 1
         else
          local.get $5
          i32.const 122
          i32.le_u
          local.get $5
          i32.const 97
          i32.ge_u
          i32.and
         end
         local.get $4
         i32.or
         if (result i32)
          i32.const 1
         else
          local.get $5
          i32.const 57
          i32.le_u
          local.get $5
          i32.const 48
          i32.ge_u
          i32.and
         end
         local.get $6
         i32.or
         if
          local.get $0
          i32.const 1
          i32.add
          local.set $0
          br $while-continue|3
         end
        end
       end
       local.get $0
       local.get $1
       i32.sub
       local.tee $4
       i32.const 4
       i32.eq
       if (result i32)
        global.get $build/stage/vm/expressions_eval/exprBase
        global.get $build/stage/vm/expressions_eval/exprOff
        i32.add
        local.get $1
        i32.add
        i32.load8_u
        i32.const 116
        i32.eq
       else
        i32.const 0
       end
       if (result i32)
        i32.const 3
        local.get $1
        local.get $4
        i32.const 1
        call $build/stage/vm/expressions_eval/addTok
       else
        local.get $4
        i32.const 5
        i32.eq
        if (result i32)
         global.get $build/stage/vm/expressions_eval/exprBase
         global.get $build/stage/vm/expressions_eval/exprOff
         i32.add
         local.get $1
         i32.add
         i32.load8_u
         i32.const 102
         i32.eq
        else
         i32.const 0
        end
        if (result i32)
         i32.const 3
         local.get $1
         local.get $4
         i32.const 0
         call $build/stage/vm/expressions_eval/addTok
        else
         i32.const 4
         local.get $1
         local.get $4
         i32.const 0
         call $build/stage/vm/expressions_eval/addTok
        end
       end
       i32.eqz
       br_if $folding-inner0
       br $while-continue|0
      end
      local.get $1
      i32.const 40
      i32.eq
      if
       i32.const 6
       local.get $0
       i32.const 1
       i32.const 0
       call $build/stage/vm/expressions_eval/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $while-continue|0
      end
      local.get $1
      i32.const 41
      i32.eq
      if
       i32.const 7
       local.get $0
       i32.const 1
       i32.const 0
       call $build/stage/vm/expressions_eval/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $while-continue|0
      end
      local.get $0
      i32.const 1
      i32.add
      local.tee $4
      global.get $build/stage/vm/expressions_eval/exprLen
      i32.lt_s
      if
       local.get $4
       global.get $build/stage/vm/expressions_eval/exprBase
       global.get $build/stage/vm/expressions_eval/exprOff
       i32.add
       i32.add
       i32.load8_u
       local.tee $4
       i32.const 61
       i32.eq
       local.get $1
       i32.const 61
       i32.eq
       i32.and
       if
        i32.const 5
        local.get $0
        i32.const 2
        i32.const 3
        call $build/stage/vm/expressions_eval/addTok
        i32.eqz
        br_if $folding-inner0
        local.get $0
        i32.const 2
        i32.add
        local.set $0
        br $while-continue|0
       end
       local.get $4
       i32.const 61
       i32.eq
       local.get $1
       i32.const 33
       i32.eq
       i32.and
       if
        i32.const 5
        local.get $0
        i32.const 2
        i32.const 4
        call $build/stage/vm/expressions_eval/addTok
        i32.eqz
        br_if $folding-inner0
        local.get $0
        i32.const 2
        i32.add
        local.set $0
        br $while-continue|0
       end
       local.get $4
       i32.const 61
       i32.eq
       local.get $1
       i32.const 60
       i32.eq
       i32.and
       if
        i32.const 5
        local.get $0
        i32.const 2
        i32.const 7
        call $build/stage/vm/expressions_eval/addTok
        i32.eqz
        br_if $folding-inner0
        local.get $0
        i32.const 2
        i32.add
        local.set $0
        br $while-continue|0
       end
       local.get $4
       i32.const 61
       i32.eq
       local.get $1
       i32.const 62
       i32.eq
       i32.and
       if
        i32.const 5
        local.get $0
        i32.const 2
        i32.const 8
        call $build/stage/vm/expressions_eval/addTok
        i32.eqz
        br_if $folding-inner0
        local.get $0
        i32.const 2
        i32.add
        local.set $0
        br $while-continue|0
       end
       local.get $4
       i32.const 38
       i32.eq
       local.get $1
       i32.const 38
       i32.eq
       i32.and
       if
        i32.const 5
        local.get $0
        i32.const 2
        i32.const 2
        call $build/stage/vm/expressions_eval/addTok
        i32.eqz
        br_if $folding-inner0
        local.get $0
        i32.const 2
        i32.add
        local.set $0
        br $while-continue|0
       end
       local.get $4
       i32.const 124
       i32.eq
       local.get $1
       i32.const 124
       i32.eq
       i32.and
       if
        i32.const 5
        local.get $0
        i32.const 2
        i32.const 1
        call $build/stage/vm/expressions_eval/addTok
        i32.eqz
        br_if $folding-inner0
        local.get $0
        i32.const 2
        i32.add
        local.set $0
        br $while-continue|0
       end
      end
      local.get $1
      i32.const 43
      i32.eq
      if
       i32.const 5
       local.get $0
       i32.const 1
       i32.const 9
       call $build/stage/vm/expressions_eval/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $while-continue|0
      end
      local.get $1
      i32.const 45
      i32.eq
      if
       i32.const 5
       local.get $0
       i32.const 1
       i32.const 10
       call $build/stage/vm/expressions_eval/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $while-continue|0
      end
      local.get $1
      i32.const 42
      i32.eq
      if
       i32.const 5
       local.get $0
       i32.const 1
       i32.const 11
       call $build/stage/vm/expressions_eval/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $while-continue|0
      end
      local.get $1
      i32.const 47
      i32.eq
      if
       i32.const 5
       local.get $0
       i32.const 1
       i32.const 12
       call $build/stage/vm/expressions_eval/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $while-continue|0
      end
      local.get $1
      i32.const 37
      i32.eq
      if
       i32.const 5
       local.get $0
       i32.const 1
       i32.const 13
       call $build/stage/vm/expressions_eval/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $while-continue|0
      end
      local.get $1
      i32.const 60
      i32.eq
      if
       i32.const 5
       local.get $0
       i32.const 1
       i32.const 5
       call $build/stage/vm/expressions_eval/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $while-continue|0
      end
      local.get $1
      i32.const 62
      i32.eq
      if
       i32.const 5
       local.get $0
       i32.const 1
       i32.const 6
       call $build/stage/vm/expressions_eval/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $while-continue|0
      end
      local.get $1
      i32.const 33
      i32.eq
      if
       i32.const 5
       local.get $0
       i32.const 1
       i32.const 14
       call $build/stage/vm/expressions_eval/addTok
       i32.eqz
       br_if $folding-inner0
       local.get $0
       i32.const 1
       i32.add
       local.set $0
       br $while-continue|0
      end
      br $folding-inner1
     end
    end
    i32.const 8
    global.get $build/stage/vm/expressions_eval/exprLen
    i32.const 0
    i32.const 0
    call $build/stage/vm/expressions_eval/addTok
    i32.eqz
    br_if $folding-inner0
    i32.const 0
    return
   end
   global.get $build/stage/vm/expressions_eval/exprErr
   return
  end
  i32.const 24
  global.set $build/stage/vm/expressions_eval/exprErr
  i32.const 24
 )
 (func $~lib/array/Array<i32>#__get (param $0 i32) (param $1 i32) (result i32)
  local.get $1
  local.get $0
  i32.load offset=12
  i32.ge_u
  if
   i32.const 1680
   i32.const 1504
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
 (func $build/stage/vm/expressions_eval/parsePrimary (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  block $folding-inner0
   global.get $build/stage/vm/expressions_eval/tokKind
   global.get $build/stage/vm/expressions_eval/tokPos
   call $~lib/array/Array<i32>#__get
   local.tee $1
   i32.const 1
   i32.eq
   if
    global.get $build/stage/vm/expressions_eval/tokVal
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $0
    global.get $build/stage/vm/expressions_eval/tokPos
    global.get $build/stage/vm/expressions_eval/tokCount
    i32.lt_s
    if
     global.get $build/stage/vm/expressions_eval/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/tokPos
    end
    block $__inlined_func$build/stage/vm/expressions_eval/emitByte$85 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2048
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitByte$85
     end
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 219712
     i32.add
     i32.const 1
     i32.store8
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    block $__inlined_func$build/stage/vm/expressions_eval/emitI32$86 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 4
     i32.add
     i32.const 2048
     i32.gt_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitI32$86
     end
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 219712
     i32.add
     local.get $0
     i32.store
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 4
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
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
    global.get $build/stage/vm/expressions_eval/tokOff
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $1
    global.get $build/stage/vm/expressions_eval/tokLen
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $2
    global.get $build/stage/vm/expressions_eval/tokPos
    global.get $build/stage/vm/expressions_eval/tokCount
    i32.lt_s
    if
     global.get $build/stage/vm/expressions_eval/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/tokPos
    end
    block $__inlined_func$build/stage/vm/expressions_eval/emitByte$88 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2048
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitByte$88
     end
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 219712
     i32.add
     i32.const 2
     i32.store8
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    block $__inlined_func$build/stage/vm/expressions_eval/emitU16$89 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2
     i32.add
     i32.const 2048
     i32.gt_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitU16$89
     end
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 219712
     i32.add
     local.get $2
     i32.store16
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    block $__inlined_func$build/stage/vm/expressions_eval/emitSlice$90 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     local.get $2
     i32.add
     i32.const 2048
     i32.gt_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitSlice$90
     end
     global.get $build/stage/vm/expressions_eval/exprBase
     global.get $build/stage/vm/expressions_eval/exprOff
     i32.add
     local.get $1
     i32.add
     local.set $1
     loop $for-loop|0
      local.get $0
      local.get $2
      i32.lt_s
      if
       global.get $build/stage/vm/expressions_eval/exprOutLen
       i32.const 219712
       i32.add
       local.get $0
       i32.add
       local.get $0
       local.get $1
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
     global.get $build/stage/vm/expressions_eval/exprOutLen
     local.get $2
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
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
    global.get $build/stage/vm/expressions_eval/tokVal
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $0
    global.get $build/stage/vm/expressions_eval/tokPos
    global.get $build/stage/vm/expressions_eval/tokCount
    i32.lt_s
    if
     global.get $build/stage/vm/expressions_eval/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/tokPos
    end
    block $__inlined_func$build/stage/vm/expressions_eval/emitByte$92 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2048
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitByte$92
     end
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 219712
     i32.add
     i32.const 3
     i32.store8
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    block $__inlined_func$build/stage/vm/expressions_eval/emitByte$93 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2048
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitByte$93
     end
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 219712
     i32.add
     local.get $0
     i32.store8
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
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
    global.get $build/stage/vm/expressions_eval/tokOff
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $1
    global.get $build/stage/vm/expressions_eval/tokLen
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $2
    global.get $build/stage/vm/expressions_eval/tokPos
    global.get $build/stage/vm/expressions_eval/tokCount
    i32.lt_s
    if
     global.get $build/stage/vm/expressions_eval/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/tokPos
    end
    block $__inlined_func$build/stage/vm/expressions_eval/emitByte$95 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2048
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitByte$95
     end
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 219712
     i32.add
     i32.const 4
     i32.store8
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    block $__inlined_func$build/stage/vm/expressions_eval/emitU16$96 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2
     i32.add
     i32.const 2048
     i32.gt_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitU16$96
     end
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 219712
     i32.add
     local.get $2
     i32.store16
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    global.get $build/stage/vm/expressions_eval/exprBase
    global.get $build/stage/vm/expressions_eval/exprOff
    i32.add
    local.get $1
    i32.add
    local.set $1
    block $__inlined_func$build/stage/vm/expressions_eval/emitSlice$97
     global.get $build/stage/vm/expressions_eval/exprOutLen
     local.get $2
     i32.add
     i32.const 2048
     i32.gt_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      br $__inlined_func$build/stage/vm/expressions_eval/emitSlice$97
     end
     loop $for-loop|00
      local.get $0
      local.get $2
      i32.lt_s
      if
       global.get $build/stage/vm/expressions_eval/exprOutLen
       i32.const 219712
       i32.add
       local.get $0
       i32.add
       local.get $0
       local.get $1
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
     global.get $build/stage/vm/expressions_eval/exprOutLen
     local.get $2
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
    end
    br $folding-inner0
   end
   local.get $1
   i32.const 6
   i32.eq
   if
    global.get $build/stage/vm/expressions_eval/tokPos
    global.get $build/stage/vm/expressions_eval/tokCount
    i32.lt_s
    if
     global.get $build/stage/vm/expressions_eval/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/tokPos
    end
    call $build/stage/vm/expressions_eval/parseOr
    local.set $0
    global.get $build/stage/vm/expressions_eval/exprErr
    br_if $folding-inner0
    global.get $build/stage/vm/expressions_eval/tokKind
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 7
    i32.ne
    if
     i32.const 24
     global.set $build/stage/vm/expressions_eval/exprErr
     br $folding-inner0
    end
    global.get $build/stage/vm/expressions_eval/tokPos
    global.get $build/stage/vm/expressions_eval/tokCount
    i32.lt_s
    if
     global.get $build/stage/vm/expressions_eval/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/tokPos
    end
    local.get $0
    return
   end
   i32.const 24
   global.set $build/stage/vm/expressions_eval/exprErr
   i32.const 0
   return
  end
  i32.const 0
 )
 (func $build/stage/vm/expressions_eval/parseUnary (result i32)
  (local $0 i32)
  block $folding-inner0
   global.get $build/stage/vm/expressions_eval/tokKind
   global.get $build/stage/vm/expressions_eval/tokPos
   call $~lib/array/Array<i32>#__get
   i32.const 5
   i32.eq
   if (result i32)
    global.get $build/stage/vm/expressions_eval/tokVal
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 14
    i32.eq
   else
    i32.const 0
   end
   if
    global.get $build/stage/vm/expressions_eval/tokPos
    global.get $build/stage/vm/expressions_eval/tokCount
    i32.lt_s
    if
     global.get $build/stage/vm/expressions_eval/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/tokPos
    end
    call $build/stage/vm/expressions_eval/parseUnary
    local.set $0
    global.get $build/stage/vm/expressions_eval/exprErr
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
     global.set $build/stage/vm/expressions_eval/exprErr
     br $folding-inner0
    end
    block $__inlined_func$build/stage/vm/expressions_eval/emitByte$105 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2048
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitByte$105
     end
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 219712
     i32.add
     i32.const 23
     i32.store8
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    i32.const 3
    return
   end
   global.get $build/stage/vm/expressions_eval/tokKind
   global.get $build/stage/vm/expressions_eval/tokPos
   call $~lib/array/Array<i32>#__get
   i32.const 5
   i32.eq
   if (result i32)
    global.get $build/stage/vm/expressions_eval/tokVal
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 10
    i32.eq
   else
    i32.const 0
   end
   if
    global.get $build/stage/vm/expressions_eval/tokPos
    global.get $build/stage/vm/expressions_eval/tokCount
    i32.lt_s
    if
     global.get $build/stage/vm/expressions_eval/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/tokPos
    end
    call $build/stage/vm/expressions_eval/parseUnary
    local.set $0
    global.get $build/stage/vm/expressions_eval/exprErr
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
     global.set $build/stage/vm/expressions_eval/exprErr
     br $folding-inner0
    end
    block $__inlined_func$build/stage/vm/expressions_eval/emitByte$110 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2048
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitByte$110
     end
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 219712
     i32.add
     i32.const 24
     i32.store8
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
    end
    i32.eqz
    br_if $folding-inner0
    i32.const 1
    return
   end
   call $build/stage/vm/expressions_eval/parsePrimary
   return
  end
  i32.const 0
 )
 (func $build/stage/vm/expressions_eval/parseMul (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  call $build/stage/vm/expressions_eval/parseUnary
  local.set $0
  block $folding-inner0
   global.get $build/stage/vm/expressions_eval/exprErr
   br_if $folding-inner0
   loop $while-continue|0
    global.get $build/stage/vm/expressions_eval/tokKind
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 5
    i32.eq
    if (result i32)
     global.get $build/stage/vm/expressions_eval/tokVal
     global.get $build/stage/vm/expressions_eval/tokPos
     call $~lib/array/Array<i32>#__get
     i32.const 11
     i32.eq
     if (result i32)
      i32.const 1
     else
      global.get $build/stage/vm/expressions_eval/tokVal
      global.get $build/stage/vm/expressions_eval/tokPos
      call $~lib/array/Array<i32>#__get
      i32.const 12
      i32.eq
     end
     if (result i32)
      i32.const 1
     else
      global.get $build/stage/vm/expressions_eval/tokVal
      global.get $build/stage/vm/expressions_eval/tokPos
      call $~lib/array/Array<i32>#__get
      i32.const 13
      i32.eq
     end
    else
     i32.const 0
    end
    if
     global.get $build/stage/vm/expressions_eval/tokVal
     global.get $build/stage/vm/expressions_eval/tokPos
     call $~lib/array/Array<i32>#__get
     local.set $1
     global.get $build/stage/vm/expressions_eval/tokPos
     global.get $build/stage/vm/expressions_eval/tokCount
     i32.lt_s
     if
      global.get $build/stage/vm/expressions_eval/tokPos
      i32.const 1
      i32.add
      global.set $build/stage/vm/expressions_eval/tokPos
     end
     call $build/stage/vm/expressions_eval/parseUnary
     local.set $2
     global.get $build/stage/vm/expressions_eval/exprErr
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
      global.set $build/stage/vm/expressions_eval/exprErr
      br $folding-inner0
     end
     local.get $1
     i32.const 11
     i32.eq
     if (result i32)
      block $__inlined_func$build/stage/vm/expressions_eval/emitByte$119 (result i32)
       global.get $build/stage/vm/expressions_eval/exprOutLen
       i32.const 2048
       i32.ge_s
       if
        i32.const 24
        global.set $build/stage/vm/expressions_eval/exprErr
        i32.const 0
        br $__inlined_func$build/stage/vm/expressions_eval/emitByte$119
       end
       global.get $build/stage/vm/expressions_eval/exprOutLen
       i32.const 219712
       i32.add
       i32.const 12
       i32.store8
       global.get $build/stage/vm/expressions_eval/exprOutLen
       i32.const 1
       i32.add
       global.set $build/stage/vm/expressions_eval/exprOutLen
       i32.const 1
      end
     else
      local.get $1
      i32.const 12
      i32.eq
      if (result i32)
       block $__inlined_func$build/stage/vm/expressions_eval/emitByte$120 (result i32)
        global.get $build/stage/vm/expressions_eval/exprOutLen
        i32.const 2048
        i32.ge_s
        if
         i32.const 24
         global.set $build/stage/vm/expressions_eval/exprErr
         i32.const 0
         br $__inlined_func$build/stage/vm/expressions_eval/emitByte$120
        end
        global.get $build/stage/vm/expressions_eval/exprOutLen
        i32.const 219712
        i32.add
        i32.const 13
        i32.store8
        global.get $build/stage/vm/expressions_eval/exprOutLen
        i32.const 1
        i32.add
        global.set $build/stage/vm/expressions_eval/exprOutLen
        i32.const 1
       end
      else
       block $__inlined_func$build/stage/vm/expressions_eval/emitByte$121 (result i32)
        global.get $build/stage/vm/expressions_eval/exprOutLen
        i32.const 2048
        i32.ge_s
        if
         i32.const 24
         global.set $build/stage/vm/expressions_eval/exprErr
         i32.const 0
         br $__inlined_func$build/stage/vm/expressions_eval/emitByte$121
        end
        global.get $build/stage/vm/expressions_eval/exprOutLen
        i32.const 219712
        i32.add
        i32.const 14
        i32.store8
        global.get $build/stage/vm/expressions_eval/exprOutLen
        i32.const 1
        i32.add
        global.set $build/stage/vm/expressions_eval/exprOutLen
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
 (func $build/stage/vm/expressions_eval/parseAdd (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  call $build/stage/vm/expressions_eval/parseMul
  local.set $0
  global.get $build/stage/vm/expressions_eval/exprErr
  if
   i32.const 0
   return
  end
  loop $while-continue|0
   global.get $build/stage/vm/expressions_eval/tokKind
   global.get $build/stage/vm/expressions_eval/tokPos
   call $~lib/array/Array<i32>#__get
   i32.const 5
   i32.eq
   if (result i32)
    global.get $build/stage/vm/expressions_eval/tokVal
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 9
    i32.eq
    if (result i32)
     i32.const 1
    else
     global.get $build/stage/vm/expressions_eval/tokVal
     global.get $build/stage/vm/expressions_eval/tokPos
     call $~lib/array/Array<i32>#__get
     i32.const 10
     i32.eq
    end
   else
    i32.const 0
   end
   if
    global.get $build/stage/vm/expressions_eval/tokVal
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $2
    global.get $build/stage/vm/expressions_eval/tokPos
    global.get $build/stage/vm/expressions_eval/tokCount
    i32.lt_s
    if
     global.get $build/stage/vm/expressions_eval/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/tokPos
    end
    call $build/stage/vm/expressions_eval/parseMul
    local.set $1
    global.get $build/stage/vm/expressions_eval/exprErr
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
     global.set $build/stage/vm/expressions_eval/exprErr
     i32.const 0
     return
    end
    block $__inlined_func$build/stage/vm/expressions_eval/emitByte$129 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2048
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitByte$129
     end
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 219712
     i32.add
     i32.const 10
     i32.const 11
     local.get $2
     i32.const 9
     i32.eq
     select
     i32.store8
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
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
 (func $build/stage/vm/expressions_eval/parseRel (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  call $build/stage/vm/expressions_eval/parseAdd
  local.set $0
  block $folding-inner0
   global.get $build/stage/vm/expressions_eval/exprErr
   br_if $folding-inner0
   loop $while-continue|0
    global.get $build/stage/vm/expressions_eval/tokKind
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 5
    i32.eq
    if (result i32)
     global.get $build/stage/vm/expressions_eval/tokVal
     global.get $build/stage/vm/expressions_eval/tokPos
     call $~lib/array/Array<i32>#__get
     i32.const 5
     i32.eq
     if (result i32)
      i32.const 1
     else
      global.get $build/stage/vm/expressions_eval/tokVal
      global.get $build/stage/vm/expressions_eval/tokPos
      call $~lib/array/Array<i32>#__get
      i32.const 6
      i32.eq
     end
     if (result i32)
      i32.const 1
     else
      global.get $build/stage/vm/expressions_eval/tokVal
      global.get $build/stage/vm/expressions_eval/tokPos
      call $~lib/array/Array<i32>#__get
      i32.const 7
      i32.eq
     end
     if (result i32)
      i32.const 1
     else
      global.get $build/stage/vm/expressions_eval/tokVal
      global.get $build/stage/vm/expressions_eval/tokPos
      call $~lib/array/Array<i32>#__get
      i32.const 8
      i32.eq
     end
    else
     i32.const 0
    end
    if
     global.get $build/stage/vm/expressions_eval/tokVal
     global.get $build/stage/vm/expressions_eval/tokPos
     call $~lib/array/Array<i32>#__get
     local.set $1
     global.get $build/stage/vm/expressions_eval/tokPos
     global.get $build/stage/vm/expressions_eval/tokCount
     i32.lt_s
     if
      global.get $build/stage/vm/expressions_eval/tokPos
      i32.const 1
      i32.add
      global.set $build/stage/vm/expressions_eval/tokPos
     end
     call $build/stage/vm/expressions_eval/parseAdd
     local.set $2
     global.get $build/stage/vm/expressions_eval/exprErr
     br_if $folding-inner0
     block $__inlined_func$build/stage/vm/expressions_eval/typesMatchForRel$137 (result i32)
      i32.const 1
      local.get $2
      i32.eqz
      local.get $0
      i32.eqz
      i32.or
      br_if $__inlined_func$build/stage/vm/expressions_eval/typesMatchForRel$137
      drop
      i32.const 0
      local.get $0
      local.get $2
      i32.ne
      br_if $__inlined_func$build/stage/vm/expressions_eval/typesMatchForRel$137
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
      global.set $build/stage/vm/expressions_eval/exprErr
      br $folding-inner0
     end
     local.get $1
     i32.const 5
     i32.eq
     if (result i32)
      block $__inlined_func$build/stage/vm/expressions_eval/emitByte$138 (result i32)
       global.get $build/stage/vm/expressions_eval/exprOutLen
       i32.const 2048
       i32.ge_s
       if
        i32.const 24
        global.set $build/stage/vm/expressions_eval/exprErr
        i32.const 0
        br $__inlined_func$build/stage/vm/expressions_eval/emitByte$138
       end
       global.get $build/stage/vm/expressions_eval/exprOutLen
       i32.const 219712
       i32.add
       i32.const 17
       i32.store8
       global.get $build/stage/vm/expressions_eval/exprOutLen
       i32.const 1
       i32.add
       global.set $build/stage/vm/expressions_eval/exprOutLen
       i32.const 1
      end
     else
      local.get $1
      i32.const 6
      i32.eq
      if (result i32)
       block $__inlined_func$build/stage/vm/expressions_eval/emitByte$139 (result i32)
        global.get $build/stage/vm/expressions_eval/exprOutLen
        i32.const 2048
        i32.ge_s
        if
         i32.const 24
         global.set $build/stage/vm/expressions_eval/exprErr
         i32.const 0
         br $__inlined_func$build/stage/vm/expressions_eval/emitByte$139
        end
        global.get $build/stage/vm/expressions_eval/exprOutLen
        i32.const 219712
        i32.add
        i32.const 18
        i32.store8
        global.get $build/stage/vm/expressions_eval/exprOutLen
        i32.const 1
        i32.add
        global.set $build/stage/vm/expressions_eval/exprOutLen
        i32.const 1
       end
      else
       local.get $1
       i32.const 7
       i32.eq
       if (result i32)
        block $__inlined_func$build/stage/vm/expressions_eval/emitByte$140 (result i32)
         global.get $build/stage/vm/expressions_eval/exprOutLen
         i32.const 2048
         i32.ge_s
         if
          i32.const 24
          global.set $build/stage/vm/expressions_eval/exprErr
          i32.const 0
          br $__inlined_func$build/stage/vm/expressions_eval/emitByte$140
         end
         global.get $build/stage/vm/expressions_eval/exprOutLen
         i32.const 219712
         i32.add
         i32.const 19
         i32.store8
         global.get $build/stage/vm/expressions_eval/exprOutLen
         i32.const 1
         i32.add
         global.set $build/stage/vm/expressions_eval/exprOutLen
         i32.const 1
        end
       else
        block $__inlined_func$build/stage/vm/expressions_eval/emitByte$141 (result i32)
         global.get $build/stage/vm/expressions_eval/exprOutLen
         i32.const 2048
         i32.ge_s
         if
          i32.const 24
          global.set $build/stage/vm/expressions_eval/exprErr
          i32.const 0
          br $__inlined_func$build/stage/vm/expressions_eval/emitByte$141
         end
         global.get $build/stage/vm/expressions_eval/exprOutLen
         i32.const 219712
         i32.add
         i32.const 20
         i32.store8
         global.get $build/stage/vm/expressions_eval/exprOutLen
         i32.const 1
         i32.add
         global.set $build/stage/vm/expressions_eval/exprOutLen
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
 (func $build/stage/vm/expressions_eval/parseEq (result i32)
  (local $0 i32)
  (local $1 i32)
  (local $2 i32)
  call $build/stage/vm/expressions_eval/parseRel
  local.set $0
  global.get $build/stage/vm/expressions_eval/exprErr
  if
   i32.const 0
   return
  end
  loop $while-continue|0
   global.get $build/stage/vm/expressions_eval/tokKind
   global.get $build/stage/vm/expressions_eval/tokPos
   call $~lib/array/Array<i32>#__get
   i32.const 5
   i32.eq
   if (result i32)
    global.get $build/stage/vm/expressions_eval/tokVal
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 3
    i32.eq
    if (result i32)
     i32.const 1
    else
     global.get $build/stage/vm/expressions_eval/tokVal
     global.get $build/stage/vm/expressions_eval/tokPos
     call $~lib/array/Array<i32>#__get
     i32.const 4
     i32.eq
    end
   else
    i32.const 0
   end
   if
    global.get $build/stage/vm/expressions_eval/tokVal
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    local.set $2
    global.get $build/stage/vm/expressions_eval/tokPos
    global.get $build/stage/vm/expressions_eval/tokCount
    i32.lt_s
    if
     global.get $build/stage/vm/expressions_eval/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/tokPos
    end
    call $build/stage/vm/expressions_eval/parseRel
    local.set $1
    global.get $build/stage/vm/expressions_eval/exprErr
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
     global.set $build/stage/vm/expressions_eval/exprErr
     i32.const 0
     return
    end
    block $__inlined_func$build/stage/vm/expressions_eval/emitByte$147 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2048
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitByte$147
     end
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 219712
     i32.add
     i32.const 15
     i32.const 16
     local.get $2
     i32.const 3
     i32.eq
     select
     i32.store8
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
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
 (func $build/stage/vm/expressions_eval/parseAnd (result i32)
  (local $0 i32)
  (local $1 i32)
  call $build/stage/vm/expressions_eval/parseEq
  local.set $0
  global.get $build/stage/vm/expressions_eval/exprErr
  if
   i32.const 0
   return
  end
  loop $while-continue|0
   global.get $build/stage/vm/expressions_eval/tokKind
   global.get $build/stage/vm/expressions_eval/tokPos
   call $~lib/array/Array<i32>#__get
   i32.const 5
   i32.eq
   if (result i32)
    global.get $build/stage/vm/expressions_eval/tokVal
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 2
    i32.eq
   else
    i32.const 0
   end
   if
    global.get $build/stage/vm/expressions_eval/tokPos
    global.get $build/stage/vm/expressions_eval/tokCount
    i32.lt_s
    if
     global.get $build/stage/vm/expressions_eval/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/tokPos
    end
    call $build/stage/vm/expressions_eval/parseEq
    local.set $1
    global.get $build/stage/vm/expressions_eval/exprErr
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
     global.set $build/stage/vm/expressions_eval/exprErr
     i32.const 0
     return
    end
    block $__inlined_func$build/stage/vm/expressions_eval/emitByte$153 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2048
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitByte$153
     end
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 219712
     i32.add
     i32.const 21
     i32.store8
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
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
 (func $build/stage/vm/expressions_eval/parseOr (result i32)
  (local $0 i32)
  (local $1 i32)
  call $build/stage/vm/expressions_eval/parseAnd
  local.set $0
  global.get $build/stage/vm/expressions_eval/exprErr
  if
   i32.const 0
   return
  end
  loop $while-continue|0
   global.get $build/stage/vm/expressions_eval/tokKind
   global.get $build/stage/vm/expressions_eval/tokPos
   call $~lib/array/Array<i32>#__get
   i32.const 5
   i32.eq
   if (result i32)
    global.get $build/stage/vm/expressions_eval/tokVal
    global.get $build/stage/vm/expressions_eval/tokPos
    call $~lib/array/Array<i32>#__get
    i32.const 1
    i32.eq
   else
    i32.const 0
   end
   if
    global.get $build/stage/vm/expressions_eval/tokPos
    global.get $build/stage/vm/expressions_eval/tokCount
    i32.lt_s
    if
     global.get $build/stage/vm/expressions_eval/tokPos
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/tokPos
    end
    call $build/stage/vm/expressions_eval/parseAnd
    local.set $1
    global.get $build/stage/vm/expressions_eval/exprErr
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
     global.set $build/stage/vm/expressions_eval/exprErr
     i32.const 0
     return
    end
    block $__inlined_func$build/stage/vm/expressions_eval/emitByte$159 (result i32)
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 2048
     i32.ge_s
     if
      i32.const 24
      global.set $build/stage/vm/expressions_eval/exprErr
      i32.const 0
      br $__inlined_func$build/stage/vm/expressions_eval/emitByte$159
     end
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 219712
     i32.add
     i32.const 22
     i32.store8
     global.get $build/stage/vm/expressions_eval/exprOutLen
     i32.const 1
     i32.add
     global.set $build/stage/vm/expressions_eval/exprOutLen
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
 (func $build/stage/vm/resources/getMaxWorkers (result i32)
  global.get $build/stage/vm/resources/maxWorkers
 )
 (func $build/stage/vm/resources/getMaxToolCalls (result i32)
  global.get $build/stage/vm/resources/maxToolCalls
 )
 (func $build/stage/vm/expressions_eval/resolveIdent (param $0 i32) (param $1 i32) (result i32)
  (local $2 i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  block $folding-inner1
   block $folding-inner0
    local.get $1
    i32.const 7
    i32.gt_s
    if (result i32)
     local.get $0
     i32.load8_u
     i32.const 108
     i32.eq
    else
     i32.const 0
    end
    if (result i32)
     local.get $0
     i32.load8_u offset=1
     i32.const 105
     i32.eq
    else
     i32.const 0
    end
    if (result i32)
     local.get $0
     i32.load8_u offset=2
     i32.const 109
     i32.eq
    else
     i32.const 0
    end
    if (result i32)
     local.get $0
     i32.load8_u offset=3
     i32.const 105
     i32.eq
    else
     i32.const 0
    end
    if (result i32)
     local.get $0
     i32.load8_u offset=4
     i32.const 116
     i32.eq
    else
     i32.const 0
    end
    if (result i32)
     local.get $0
     i32.load8_u offset=5
     i32.const 115
     i32.eq
    else
     i32.const 0
    end
    if (result i32)
     local.get $0
     i32.load8_u offset=6
     i32.const 46
     i32.eq
    else
     i32.const 0
    end
    if
     local.get $0
     i32.const 7
     i32.add
     local.set $0
     local.get $1
     i32.const 7
     i32.sub
     local.set $2
     block $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$1 (result i32)
      i32.const 0
      local.set $1
      i32.const 0
      local.get $2
      i32.const 1740
      i32.load
      i32.const 1
      i32.shr_u
      i32.ne
      br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$1
      drop
      loop $for-loop|0
       local.get $1
       local.get $2
       i32.lt_s
       if
        i32.const 0
        local.get $0
        local.get $1
        i32.add
        i32.load8_u
        local.get $1
        i32.const 1740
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
         i32.const 1744
         i32.add
         i32.load16_u
        end
        i32.const 255
        i32.and
        i32.ne
        br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$1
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
     if
      block $__inlined_func$build/stage/vm/expressions_eval/pushValue$218 (result i32)
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 64
       i32.ge_s
       if
        i32.const 24
        global.set $build/stage/vm/expressions_eval/evalErr
        i32.const 0
        br $__inlined_func$build/stage/vm/expressions_eval/pushValue$218
       end
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 4
       i32.shl
       i32.const 218688
       i32.add
       local.tee $0
       i32.const 1
       i32.store
       local.get $0
       global.get $build/stage/vm/resources/maxWorkers
       i32.store offset=4
       local.get $0
       i32.const 0
       i32.store offset=8
       local.get $0
       i32.const 0
       i32.store offset=12
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 1
       i32.add
       global.set $build/stage/vm/expressions_eval/sp
       i32.const 1
      end
      i32.eqz
      br_if $folding-inner0
      br $folding-inner1
     end
     block $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$2 (result i32)
      i32.const 0
      local.set $1
      i32.const 0
      local.get $2
      i32.const 1788
      i32.load
      i32.const 1
      i32.shr_u
      i32.ne
      br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$2
      drop
      loop $for-loop|00
       local.get $1
       local.get $2
       i32.lt_s
       if
        i32.const 0
        local.get $0
        local.get $1
        i32.add
        i32.load8_u
        local.get $1
        i32.const 1788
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
         i32.const 1792
         i32.add
         i32.load16_u
        end
        i32.const 255
        i32.and
        i32.ne
        br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$2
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
      block $__inlined_func$build/stage/vm/expressions_eval/pushValue$219 (result i32)
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 64
       i32.ge_s
       if
        i32.const 24
        global.set $build/stage/vm/expressions_eval/evalErr
        i32.const 0
        br $__inlined_func$build/stage/vm/expressions_eval/pushValue$219
       end
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 4
       i32.shl
       i32.const 218688
       i32.add
       local.tee $0
       i32.const 1
       i32.store
       local.get $0
       global.get $build/stage/vm/resources/maxRevisions
       i32.store offset=4
       local.get $0
       i32.const 0
       i32.store offset=8
       local.get $0
       i32.const 0
       i32.store offset=12
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 1
       i32.add
       global.set $build/stage/vm/expressions_eval/sp
       i32.const 1
      end
      i32.eqz
      br_if $folding-inner0
      br $folding-inner1
     end
     block $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$3 (result i32)
      i32.const 0
      local.set $1
      i32.const 0
      local.get $2
      i32.const 1836
      i32.load
      i32.const 1
      i32.shr_u
      i32.ne
      br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$3
      drop
      loop $for-loop|01
       local.get $1
       local.get $2
       i32.lt_s
       if
        i32.const 0
        local.get $0
        local.get $1
        i32.add
        i32.load8_u
        local.get $1
        i32.const 1836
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
         i32.const 1840
         i32.add
         i32.load16_u
        end
        i32.const 255
        i32.and
        i32.ne
        br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$3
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
     if
      block $__inlined_func$build/stage/vm/expressions_eval/pushValue$220 (result i32)
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 64
       i32.ge_s
       if
        i32.const 24
        global.set $build/stage/vm/expressions_eval/evalErr
        i32.const 0
        br $__inlined_func$build/stage/vm/expressions_eval/pushValue$220
       end
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 4
       i32.shl
       i32.const 218688
       i32.add
       local.tee $0
       i32.const 1
       i32.store
       local.get $0
       global.get $build/stage/vm/resources/timeoutSeconds
       i32.store offset=4
       local.get $0
       i32.const 0
       i32.store offset=8
       local.get $0
       i32.const 0
       i32.store offset=12
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 1
       i32.add
       global.set $build/stage/vm/expressions_eval/sp
       i32.const 1
      end
      i32.eqz
      br_if $folding-inner0
      br $folding-inner1
     end
     block $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$4 (result i32)
      i32.const 0
      local.set $1
      i32.const 0
      local.get $2
      i32.const 1900
      i32.load
      i32.const 1
      i32.shr_u
      i32.ne
      br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$4
      drop
      loop $for-loop|02
       local.get $1
       local.get $2
       i32.lt_s
       if
        i32.const 0
        local.get $0
        local.get $1
        i32.add
        i32.load8_u
        local.get $1
        i32.const 1900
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
         i32.const 1904
         i32.add
         i32.load16_u
        end
        i32.const 255
        i32.and
        i32.ne
        br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$4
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
     if
      block $__inlined_func$build/stage/vm/expressions_eval/pushValue$221 (result i32)
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 64
       i32.ge_s
       if
        i32.const 24
        global.set $build/stage/vm/expressions_eval/evalErr
        i32.const 0
        br $__inlined_func$build/stage/vm/expressions_eval/pushValue$221
       end
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 4
       i32.shl
       i32.const 218688
       i32.add
       local.tee $0
       i32.const 1
       i32.store
       local.get $0
       global.get $build/stage/vm/resources/maxTasks
       i32.store offset=4
       local.get $0
       i32.const 0
       i32.store offset=8
       local.get $0
       i32.const 0
       i32.store offset=12
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 1
       i32.add
       global.set $build/stage/vm/expressions_eval/sp
       i32.const 1
      end
      i32.eqz
      br_if $folding-inner0
      br $folding-inner1
     end
     block $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$5 (result i32)
      i32.const 0
      local.set $1
      i32.const 0
      local.get $2
      i32.const 1948
      i32.load
      i32.const 1
      i32.shr_u
      i32.ne
      br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$5
      drop
      loop $for-loop|03
       local.get $1
       local.get $2
       i32.lt_s
       if
        i32.const 0
        local.get $0
        local.get $1
        i32.add
        i32.load8_u
        local.get $1
        i32.const 1948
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
         i32.const 1952
         i32.add
         i32.load16_u
        end
        i32.const 255
        i32.and
        i32.ne
        br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEqStr$5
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
      block $__inlined_func$build/stage/vm/expressions_eval/pushValue$222 (result i32)
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 64
       i32.ge_s
       if
        i32.const 24
        global.set $build/stage/vm/expressions_eval/evalErr
        i32.const 0
        br $__inlined_func$build/stage/vm/expressions_eval/pushValue$222
       end
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 4
       i32.shl
       i32.const 218688
       i32.add
       local.tee $0
       i32.const 1
       i32.store
       local.get $0
       global.get $build/stage/vm/resources/maxToolCalls
       i32.store offset=4
       local.get $0
       i32.const 0
       i32.store offset=8
       local.get $0
       i32.const 0
       i32.store offset=12
       global.get $build/stage/vm/expressions_eval/sp
       i32.const 1
       i32.add
       global.set $build/stage/vm/expressions_eval/sp
       i32.const 1
      end
      i32.eqz
      br_if $folding-inner0
      br $folding-inner1
     end
     i32.const 24
     return
    end
    loop $for-loop|002
     local.get $2
     global.get $build/stage/vm/expressions_eval/bindCount
     i32.lt_s
     if
      block $__inlined_func$build/stage/vm/expressions_eval/bytesEq$167 (result i32)
       global.get $build/stage/vm/expressions_eval/identPoolBase
       local.get $2
       i32.const 24
       i32.mul
       i32.const 227136
       i32.add
       local.tee $4
       i32.load
       i32.add
       local.set $5
       i32.const 0
       local.get $4
       i32.load offset=4
       local.get $1
       i32.ne
       br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEq$167
       drop
       i32.const 0
       local.set $3
       loop $for-loop|001
        local.get $1
        local.get $3
        i32.gt_s
        if
         i32.const 0
         local.get $0
         local.get $3
         i32.add
         i32.load8_u
         local.get $3
         local.get $5
         i32.add
         i32.load8_u
         i32.ne
         br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEq$167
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
      if
       block $__inlined_func$build/stage/vm/expressions_eval/pushValue$223 (result i32)
        local.get $4
        i32.load offset=8
        local.set $0
        local.get $4
        i32.load offset=12
        local.set $1
        local.get $4
        i32.load offset=16
        local.set $2
        local.get $4
        i32.load offset=20
        local.set $3
        global.get $build/stage/vm/expressions_eval/sp
        i32.const 64
        i32.ge_s
        if
         i32.const 24
         global.set $build/stage/vm/expressions_eval/evalErr
         i32.const 0
         br $__inlined_func$build/stage/vm/expressions_eval/pushValue$223
        end
        global.get $build/stage/vm/expressions_eval/sp
        i32.const 4
        i32.shl
        i32.const 218688
        i32.add
        local.tee $4
        local.get $0
        i32.store
        local.get $4
        local.get $1
        i32.store offset=4
        local.get $4
        local.get $2
        i32.store offset=8
        local.get $4
        local.get $3
        i32.store offset=12
        global.get $build/stage/vm/expressions_eval/sp
        i32.const 1
        i32.add
        global.set $build/stage/vm/expressions_eval/sp
        i32.const 1
       end
       i32.eqz
       br_if $folding-inner0
       br $folding-inner1
      end
      local.get $2
      i32.const 1
      i32.add
      local.set $2
      br $for-loop|002
     end
    end
    i32.const 24
    return
   end
   global.get $build/stage/vm/expressions_eval/evalErr
   return
  end
  i32.const 0
 )
 (func $build/stage/vm/expressions_eval/evalBytecode (param $0 i32) (result i32)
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
  (local $11 i32)
  (local $12 i32)
  i32.const 0
  global.set $build/stage/vm/expressions_eval/evalErr
  i32.const 0
  global.set $build/stage/vm/expressions_eval/sp
  i32.const 0
  global.set $build/stage/vm/expressions_eval/resType
  i32.const 0
  global.set $build/stage/vm/expressions_eval/resInt
  i32.const 0
  global.set $build/stage/vm/expressions_eval/resStrOff
  i32.const 0
  global.set $build/stage/vm/expressions_eval/resStrLen
  block $folding-inner1
   block $folding-inner0
    loop $while-continue|0
     local.get $0
     local.get $1
     i32.gt_s
     if
      local.get $1
      i32.const 219712
      i32.add
      i32.load8_u
      local.set $5
      local.get $1
      i32.const 1
      i32.add
      local.set $1
      local.get $5
      i32.const 1
      i32.eq
      if
       local.get $1
       i32.const 4
       i32.add
       local.tee $2
       local.get $0
       i32.gt_s
       br_if $folding-inner0
       local.get $1
       i32.const 219712
       i32.add
       i32.load
       local.set $3
       local.get $2
       local.set $1
       block $__inlined_func$build/stage/vm/expressions_eval/pushValue$224 (result i32)
        global.get $build/stage/vm/expressions_eval/sp
        i32.const 64
        i32.ge_s
        if
         i32.const 24
         global.set $build/stage/vm/expressions_eval/evalErr
         i32.const 0
         br $__inlined_func$build/stage/vm/expressions_eval/pushValue$224
        end
        global.get $build/stage/vm/expressions_eval/sp
        i32.const 4
        i32.shl
        i32.const 218688
        i32.add
        local.tee $2
        i32.const 1
        i32.store
        local.get $2
        local.get $3
        i32.store offset=4
        local.get $2
        i32.const 0
        i32.store offset=8
        local.get $2
        i32.const 0
        i32.store offset=12
        global.get $build/stage/vm/expressions_eval/sp
        i32.const 1
        i32.add
        global.set $build/stage/vm/expressions_eval/sp
        i32.const 1
       end
       i32.eqz
       br_if $folding-inner1
      else
       local.get $5
       i32.const 2
       i32.eq
       if
        local.get $1
        i32.const 2
        i32.add
        local.tee $2
        local.get $0
        i32.gt_s
        br_if $folding-inner0
        local.get $1
        i32.const 219712
        i32.add
        i32.load16_u
        local.tee $1
        local.get $2
        i32.add
        local.get $0
        i32.gt_s
        br_if $folding-inner0
        block $__inlined_func$build/stage/vm/expressions_eval/pushValue$225 (result i32)
         global.get $build/stage/vm/expressions_eval/sp
         i32.const 64
         i32.ge_s
         if
          i32.const 24
          global.set $build/stage/vm/expressions_eval/evalErr
          i32.const 0
          br $__inlined_func$build/stage/vm/expressions_eval/pushValue$225
         end
         global.get $build/stage/vm/expressions_eval/sp
         i32.const 4
         i32.shl
         i32.const 218688
         i32.add
         local.tee $3
         i32.const 2
         i32.store
         local.get $3
         i32.const 0
         i32.store offset=4
         local.get $3
         local.get $2
         i32.const 219712
         i32.add
         i32.store offset=8
         local.get $3
         local.get $1
         i32.store offset=12
         global.get $build/stage/vm/expressions_eval/sp
         i32.const 1
         i32.add
         global.set $build/stage/vm/expressions_eval/sp
         i32.const 1
        end
        i32.eqz
        br_if $folding-inner1
        local.get $1
        local.get $2
        i32.add
        local.set $1
       else
        local.get $5
        i32.const 3
        i32.eq
        if
         local.get $1
         i32.const 1
         i32.add
         local.tee $2
         local.get $0
         i32.gt_s
         br_if $folding-inner0
         local.get $1
         i32.const 219712
         i32.add
         i32.load8_u
         local.set $3
         local.get $2
         local.set $1
         block $__inlined_func$build/stage/vm/expressions_eval/pushValue$226 (result i32)
          global.get $build/stage/vm/expressions_eval/sp
          i32.const 64
          i32.ge_s
          if
           i32.const 24
           global.set $build/stage/vm/expressions_eval/evalErr
           i32.const 0
           br $__inlined_func$build/stage/vm/expressions_eval/pushValue$226
          end
          global.get $build/stage/vm/expressions_eval/sp
          i32.const 4
          i32.shl
          i32.const 218688
          i32.add
          local.tee $2
          i32.const 3
          i32.store
          local.get $2
          local.get $3
          i32.store offset=4
          local.get $2
          i32.const 0
          i32.store offset=8
          local.get $2
          i32.const 0
          i32.store offset=12
          global.get $build/stage/vm/expressions_eval/sp
          i32.const 1
          i32.add
          global.set $build/stage/vm/expressions_eval/sp
          i32.const 1
         end
         i32.eqz
         br_if $folding-inner1
        else
         local.get $5
         i32.const 4
         i32.eq
         if
          local.get $1
          i32.const 2
          i32.add
          local.tee $2
          local.get $0
          i32.gt_s
          br_if $folding-inner0
          local.get $2
          local.get $1
          i32.const 219712
          i32.add
          i32.load16_u
          local.tee $1
          i32.add
          local.get $0
          i32.gt_s
          br_if $folding-inner0
          local.get $2
          i32.const 219712
          i32.add
          local.get $1
          call $build/stage/vm/expressions_eval/resolveIdent
          local.tee $3
          if
           local.get $3
           global.set $build/stage/vm/expressions_eval/evalErr
           br $folding-inner1
          end
          local.get $1
          local.get $2
          i32.add
          local.set $1
         else
          local.get $5
          i32.const 11
          i32.eq
          local.get $5
          i32.const 10
          i32.eq
          i32.or
          local.get $5
          i32.const 12
          i32.eq
          i32.or
          local.get $5
          i32.const 13
          i32.eq
          i32.or
          local.get $5
          i32.const 14
          i32.eq
          i32.or
          if
           block $__inlined_func$build/stage/vm/expressions_eval/popRaw$227 (result i32)
            global.get $build/stage/vm/expressions_eval/sp
            i32.const 0
            i32.le_s
            if
             i32.const 24
             global.set $build/stage/vm/expressions_eval/evalErr
             i32.const 0
             br $__inlined_func$build/stage/vm/expressions_eval/popRaw$227
            end
            global.get $build/stage/vm/expressions_eval/sp
            i32.const 1
            i32.sub
            global.set $build/stage/vm/expressions_eval/sp
            global.get $build/stage/vm/expressions_eval/sp
            i32.const 4
            i32.shl
            i32.const 218688
            i32.add
            local.tee $2
            i32.load
            global.set $build/stage/vm/expressions_eval/popType
            local.get $2
            i32.load offset=4
            global.set $build/stage/vm/expressions_eval/popInt
            local.get $2
            i32.load offset=8
            global.set $build/stage/vm/expressions_eval/popOff
            local.get $2
            i32.load offset=12
            global.set $build/stage/vm/expressions_eval/popLen
            i32.const 1
           end
           i32.eqz
           br_if $folding-inner1
           global.get $build/stage/vm/expressions_eval/popType
           local.set $2
           global.get $build/stage/vm/expressions_eval/popInt
           local.set $3
           block $__inlined_func$build/stage/vm/expressions_eval/popRaw$228 (result i32)
            global.get $build/stage/vm/expressions_eval/sp
            i32.const 0
            i32.le_s
            if
             i32.const 24
             global.set $build/stage/vm/expressions_eval/evalErr
             i32.const 0
             br $__inlined_func$build/stage/vm/expressions_eval/popRaw$228
            end
            global.get $build/stage/vm/expressions_eval/sp
            i32.const 1
            i32.sub
            global.set $build/stage/vm/expressions_eval/sp
            global.get $build/stage/vm/expressions_eval/sp
            i32.const 4
            i32.shl
            i32.const 218688
            i32.add
            local.tee $6
            i32.load
            global.set $build/stage/vm/expressions_eval/popType
            local.get $6
            i32.load offset=4
            global.set $build/stage/vm/expressions_eval/popInt
            local.get $6
            i32.load offset=8
            global.set $build/stage/vm/expressions_eval/popOff
            local.get $6
            i32.load offset=12
            global.set $build/stage/vm/expressions_eval/popLen
            i32.const 1
           end
           i32.eqz
           br_if $folding-inner1
           local.get $2
           i32.const 1
           i32.ne
           global.get $build/stage/vm/expressions_eval/popType
           i32.const 1
           i32.ne
           i32.or
           br_if $folding-inner0
           global.get $build/stage/vm/expressions_eval/popInt
           local.set $2
           local.get $5
           i32.const 10
           i32.eq
           if (result i64)
            local.get $2
            i64.extend_i32_s
            local.get $3
            i64.extend_i32_s
            i64.add
           else
            local.get $5
            i32.const 11
            i32.eq
            if (result i64)
             local.get $2
             i64.extend_i32_s
             local.get $3
             i64.extend_i32_s
             i64.sub
            else
             local.get $5
             i32.const 12
             i32.eq
             if (result i64)
              local.get $2
              i64.extend_i32_s
              local.get $3
              i64.extend_i32_s
              i64.mul
             else
              local.get $5
              i32.const 13
              i32.eq
              if (result i64)
               local.get $3
               i32.eqz
               br_if $folding-inner0
               local.get $2
               i64.extend_i32_s
               local.get $3
               i64.extend_i32_s
               i64.div_s
              else
               local.get $3
               i32.eqz
               br_if $folding-inner0
               local.get $2
               i64.extend_i32_s
               local.get $3
               i64.extend_i32_s
               i64.rem_s
              end
             end
            end
           end
           local.tee $4
           i64.const -2147483648
           i64.lt_s
           local.get $4
           i64.const 2147483647
           i64.gt_s
           i32.or
           br_if $folding-inner0
           block $__inlined_func$build/stage/vm/expressions_eval/pushValue$229 (result i32)
            global.get $build/stage/vm/expressions_eval/sp
            i32.const 64
            i32.ge_s
            if
             i32.const 24
             global.set $build/stage/vm/expressions_eval/evalErr
             i32.const 0
             br $__inlined_func$build/stage/vm/expressions_eval/pushValue$229
            end
            global.get $build/stage/vm/expressions_eval/sp
            i32.const 4
            i32.shl
            i32.const 218688
            i32.add
            local.tee $2
            i32.const 1
            i32.store
            local.get $2
            local.get $4
            i64.store32 offset=4
            local.get $2
            i32.const 0
            i32.store offset=8
            local.get $2
            i32.const 0
            i32.store offset=12
            global.get $build/stage/vm/expressions_eval/sp
            i32.const 1
            i32.add
            global.set $build/stage/vm/expressions_eval/sp
            i32.const 1
           end
           i32.eqz
           br_if $folding-inner1
          else
           local.get $5
           i32.const 16
           i32.eq
           local.get $5
           i32.const 15
           i32.eq
           i32.or
           if
            block $__inlined_func$build/stage/vm/expressions_eval/popRaw$230 (result i32)
             global.get $build/stage/vm/expressions_eval/sp
             i32.const 0
             i32.le_s
             if
              i32.const 24
              global.set $build/stage/vm/expressions_eval/evalErr
              i32.const 0
              br $__inlined_func$build/stage/vm/expressions_eval/popRaw$230
             end
             global.get $build/stage/vm/expressions_eval/sp
             i32.const 1
             i32.sub
             global.set $build/stage/vm/expressions_eval/sp
             global.get $build/stage/vm/expressions_eval/sp
             i32.const 4
             i32.shl
             i32.const 218688
             i32.add
             local.tee $2
             i32.load
             global.set $build/stage/vm/expressions_eval/popType
             local.get $2
             i32.load offset=4
             global.set $build/stage/vm/expressions_eval/popInt
             local.get $2
             i32.load offset=8
             global.set $build/stage/vm/expressions_eval/popOff
             local.get $2
             i32.load offset=12
             global.set $build/stage/vm/expressions_eval/popLen
             i32.const 1
            end
            i32.eqz
            br_if $folding-inner1
            global.get $build/stage/vm/expressions_eval/popType
            local.set $2
            global.get $build/stage/vm/expressions_eval/popInt
            local.set $3
            global.get $build/stage/vm/expressions_eval/popOff
            local.set $6
            global.get $build/stage/vm/expressions_eval/popLen
            local.set $7
            block $__inlined_func$build/stage/vm/expressions_eval/popRaw$231 (result i32)
             global.get $build/stage/vm/expressions_eval/sp
             i32.const 0
             i32.le_s
             if
              i32.const 24
              global.set $build/stage/vm/expressions_eval/evalErr
              i32.const 0
              br $__inlined_func$build/stage/vm/expressions_eval/popRaw$231
             end
             global.get $build/stage/vm/expressions_eval/sp
             i32.const 1
             i32.sub
             global.set $build/stage/vm/expressions_eval/sp
             global.get $build/stage/vm/expressions_eval/sp
             i32.const 4
             i32.shl
             i32.const 218688
             i32.add
             local.tee $8
             i32.load
             global.set $build/stage/vm/expressions_eval/popType
             local.get $8
             i32.load offset=4
             global.set $build/stage/vm/expressions_eval/popInt
             local.get $8
             i32.load offset=8
             global.set $build/stage/vm/expressions_eval/popOff
             local.get $8
             i32.load offset=12
             global.set $build/stage/vm/expressions_eval/popLen
             i32.const 1
            end
            i32.eqz
            br_if $folding-inner1
            local.get $2
            global.get $build/stage/vm/expressions_eval/popType
            local.tee $2
            i32.ne
            br_if $folding-inner0
            global.get $build/stage/vm/expressions_eval/popInt
            local.set $8
            global.get $build/stage/vm/expressions_eval/popOff
            local.set $9
            global.get $build/stage/vm/expressions_eval/popLen
            local.set $10
            block $__inlined_func$build/stage/vm/expressions_eval/pushValue$232 (result i32)
             local.get $2
             i32.const 3
             i32.eq
             local.get $2
             i32.const 1
             i32.eq
             i32.or
             if (result i32)
              local.get $3
              local.get $8
              i32.eq
             else
              local.get $2
              i32.const 2
              i32.ne
              br_if $folding-inner0
              block $__inlined_func$build/stage/vm/expressions_eval/bytesEq$170 (result i32)
               i32.const 0
               local.get $7
               local.get $10
               i32.ne
               br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEq$170
               drop
               i32.const 0
               local.set $3
               loop $for-loop|0
                local.get $3
                local.get $10
                i32.lt_s
                if
                 i32.const 0
                 local.get $3
                 local.get $9
                 i32.add
                 i32.load8_u
                 local.get $3
                 local.get $6
                 i32.add
                 i32.load8_u
                 i32.ne
                 br_if $__inlined_func$build/stage/vm/expressions_eval/bytesEq$170
                 drop
                 local.get $3
                 i32.const 1
                 i32.add
                 local.set $3
                 br $for-loop|0
                end
               end
               i32.const 1
              end
             end
             local.tee $2
             local.get $2
             i32.eqz
             local.get $5
             i32.const 15
             i32.eq
             select
             i32.const 0
             i32.ne
             local.set $2
             global.get $build/stage/vm/expressions_eval/sp
             i32.const 64
             i32.ge_s
             if
              i32.const 24
              global.set $build/stage/vm/expressions_eval/evalErr
              i32.const 0
              br $__inlined_func$build/stage/vm/expressions_eval/pushValue$232
             end
             global.get $build/stage/vm/expressions_eval/sp
             i32.const 4
             i32.shl
             i32.const 218688
             i32.add
             local.tee $3
             i32.const 3
             i32.store
             local.get $3
             local.get $2
             i32.store offset=4
             local.get $3
             i32.const 0
             i32.store offset=8
             local.get $3
             i32.const 0
             i32.store offset=12
             global.get $build/stage/vm/expressions_eval/sp
             i32.const 1
             i32.add
             global.set $build/stage/vm/expressions_eval/sp
             i32.const 1
            end
            i32.eqz
            br_if $folding-inner1
           else
            local.get $5
            i32.const 18
            i32.eq
            local.get $5
            i32.const 17
            i32.eq
            i32.or
            local.get $5
            i32.const 19
            i32.eq
            i32.or
            local.get $5
            i32.const 20
            i32.eq
            i32.or
            if
             block $__inlined_func$build/stage/vm/expressions_eval/popRaw$233 (result i32)
              global.get $build/stage/vm/expressions_eval/sp
              i32.const 0
              i32.le_s
              if
               i32.const 24
               global.set $build/stage/vm/expressions_eval/evalErr
               i32.const 0
               br $__inlined_func$build/stage/vm/expressions_eval/popRaw$233
              end
              global.get $build/stage/vm/expressions_eval/sp
              i32.const 1
              i32.sub
              global.set $build/stage/vm/expressions_eval/sp
              global.get $build/stage/vm/expressions_eval/sp
              i32.const 4
              i32.shl
              i32.const 218688
              i32.add
              local.tee $2
              i32.load
              global.set $build/stage/vm/expressions_eval/popType
              local.get $2
              i32.load offset=4
              global.set $build/stage/vm/expressions_eval/popInt
              local.get $2
              i32.load offset=8
              global.set $build/stage/vm/expressions_eval/popOff
              local.get $2
              i32.load offset=12
              global.set $build/stage/vm/expressions_eval/popLen
              i32.const 1
             end
             i32.eqz
             br_if $folding-inner1
             global.get $build/stage/vm/expressions_eval/popType
             local.set $2
             global.get $build/stage/vm/expressions_eval/popInt
             local.set $3
             global.get $build/stage/vm/expressions_eval/popOff
             local.set $8
             global.get $build/stage/vm/expressions_eval/popLen
             local.set $9
             block $__inlined_func$build/stage/vm/expressions_eval/popRaw$234 (result i32)
              global.get $build/stage/vm/expressions_eval/sp
              i32.const 0
              i32.le_s
              if
               i32.const 24
               global.set $build/stage/vm/expressions_eval/evalErr
               i32.const 0
               br $__inlined_func$build/stage/vm/expressions_eval/popRaw$234
              end
              global.get $build/stage/vm/expressions_eval/sp
              i32.const 1
              i32.sub
              global.set $build/stage/vm/expressions_eval/sp
              global.get $build/stage/vm/expressions_eval/sp
              i32.const 4
              i32.shl
              i32.const 218688
              i32.add
              local.tee $6
              i32.load
              global.set $build/stage/vm/expressions_eval/popType
              local.get $6
              i32.load offset=4
              global.set $build/stage/vm/expressions_eval/popInt
              local.get $6
              i32.load offset=8
              global.set $build/stage/vm/expressions_eval/popOff
              local.get $6
              i32.load offset=12
              global.set $build/stage/vm/expressions_eval/popLen
              i32.const 1
             end
             i32.eqz
             br_if $folding-inner1
             local.get $2
             global.get $build/stage/vm/expressions_eval/popType
             local.tee $2
             i32.ne
             if (result i32)
              i32.const 1
             else
              local.get $2
              i32.const 2
              i32.ne
              local.get $2
              i32.const 1
              i32.ne
              i32.and
             end
             br_if $folding-inner0
             local.get $2
             i32.const 1
             i32.eq
             if
              global.get $build/stage/vm/expressions_eval/popInt
              local.get $3
              i32.sub
              local.set $2
             else
              block $__inlined_func$build/stage/vm/expressions_eval/cmpStr$171
               global.get $build/stage/vm/expressions_eval/popOff
               local.set $10
               global.get $build/stage/vm/expressions_eval/popLen
               local.tee $11
               local.get $9
               local.get $9
               local.get $11
               i32.gt_s
               select
               local.set $6
               i32.const 0
               local.set $3
               loop $for-loop|00
                local.get $3
                local.get $6
                i32.lt_s
                if
                 local.get $3
                 local.get $10
                 i32.add
                 i32.load8_u
                 local.tee $7
                 local.get $3
                 local.get $8
                 i32.add
                 i32.load8_u
                 local.tee $12
                 i32.sub
                 local.set $2
                 local.get $7
                 local.get $12
                 i32.ne
                 br_if $__inlined_func$build/stage/vm/expressions_eval/cmpStr$171
                 local.get $3
                 i32.const 1
                 i32.add
                 local.set $3
                 br $for-loop|00
                end
               end
               local.get $11
               local.get $9
               i32.sub
               local.set $2
              end
             end
             block $__inlined_func$build/stage/vm/expressions_eval/pushValue$235 (result i32)
              global.get $build/stage/vm/expressions_eval/sp
              i32.const 64
              i32.ge_s
              if
               i32.const 24
               global.set $build/stage/vm/expressions_eval/evalErr
               i32.const 0
               br $__inlined_func$build/stage/vm/expressions_eval/pushValue$235
              end
              global.get $build/stage/vm/expressions_eval/sp
              i32.const 4
              i32.shl
              i32.const 218688
              i32.add
              local.tee $3
              i32.const 3
              i32.store
              local.get $3
              local.get $5
              i32.const 17
              i32.eq
              if (result i32)
               local.get $2
               i32.const 0
               i32.lt_s
              else
               local.get $5
               i32.const 18
               i32.eq
               if (result i32)
                local.get $2
                i32.const 0
                i32.gt_s
               else
                local.get $2
                i32.const 0
                i32.le_s
                local.get $2
                i32.const 0
                i32.ge_s
                local.get $5
                i32.const 19
                i32.eq
                select
               end
              end
              i32.store offset=4
              local.get $3
              i32.const 0
              i32.store offset=8
              local.get $3
              i32.const 0
              i32.store offset=12
              global.get $build/stage/vm/expressions_eval/sp
              i32.const 1
              i32.add
              global.set $build/stage/vm/expressions_eval/sp
              i32.const 1
             end
             i32.eqz
             br_if $folding-inner1
            else
             local.get $5
             i32.const 22
             i32.eq
             local.get $5
             i32.const 21
             i32.eq
             i32.or
             if
              block $__inlined_func$build/stage/vm/expressions_eval/popRaw$236 (result i32)
               global.get $build/stage/vm/expressions_eval/sp
               i32.const 0
               i32.le_s
               if
                i32.const 24
                global.set $build/stage/vm/expressions_eval/evalErr
                i32.const 0
                br $__inlined_func$build/stage/vm/expressions_eval/popRaw$236
               end
               global.get $build/stage/vm/expressions_eval/sp
               i32.const 1
               i32.sub
               global.set $build/stage/vm/expressions_eval/sp
               global.get $build/stage/vm/expressions_eval/sp
               i32.const 4
               i32.shl
               i32.const 218688
               i32.add
               local.tee $2
               i32.load
               global.set $build/stage/vm/expressions_eval/popType
               local.get $2
               i32.load offset=4
               global.set $build/stage/vm/expressions_eval/popInt
               local.get $2
               i32.load offset=8
               global.set $build/stage/vm/expressions_eval/popOff
               local.get $2
               i32.load offset=12
               global.set $build/stage/vm/expressions_eval/popLen
               i32.const 1
              end
              i32.eqz
              br_if $folding-inner1
              global.get $build/stage/vm/expressions_eval/popType
              local.set $2
              global.get $build/stage/vm/expressions_eval/popInt
              local.set $3
              block $__inlined_func$build/stage/vm/expressions_eval/popRaw$237 (result i32)
               global.get $build/stage/vm/expressions_eval/sp
               i32.const 0
               i32.le_s
               if
                i32.const 24
                global.set $build/stage/vm/expressions_eval/evalErr
                i32.const 0
                br $__inlined_func$build/stage/vm/expressions_eval/popRaw$237
               end
               global.get $build/stage/vm/expressions_eval/sp
               i32.const 1
               i32.sub
               global.set $build/stage/vm/expressions_eval/sp
               global.get $build/stage/vm/expressions_eval/sp
               i32.const 4
               i32.shl
               i32.const 218688
               i32.add
               local.tee $6
               i32.load
               global.set $build/stage/vm/expressions_eval/popType
               local.get $6
               i32.load offset=4
               global.set $build/stage/vm/expressions_eval/popInt
               local.get $6
               i32.load offset=8
               global.set $build/stage/vm/expressions_eval/popOff
               local.get $6
               i32.load offset=12
               global.set $build/stage/vm/expressions_eval/popLen
               i32.const 1
              end
              i32.eqz
              br_if $folding-inner1
              local.get $2
              i32.const 3
              i32.ne
              global.get $build/stage/vm/expressions_eval/popType
              i32.const 3
              i32.ne
              i32.or
              br_if $folding-inner0
              block $__inlined_func$build/stage/vm/expressions_eval/pushValue$238 (result i32)
               local.get $3
               i32.const 0
               i32.ne
               local.tee $2
               i32.const 0
               global.get $build/stage/vm/expressions_eval/popInt
               local.tee $3
               select
               i32.const 1
               local.get $2
               local.get $3
               select
               local.get $5
               i32.const 21
               i32.eq
               select
               i32.const 0
               i32.ne
               local.set $2
               global.get $build/stage/vm/expressions_eval/sp
               i32.const 64
               i32.ge_s
               if
                i32.const 24
                global.set $build/stage/vm/expressions_eval/evalErr
                i32.const 0
                br $__inlined_func$build/stage/vm/expressions_eval/pushValue$238
               end
               global.get $build/stage/vm/expressions_eval/sp
               i32.const 4
               i32.shl
               i32.const 218688
               i32.add
               local.tee $3
               i32.const 3
               i32.store
               local.get $3
               local.get $2
               i32.store offset=4
               local.get $3
               i32.const 0
               i32.store offset=8
               local.get $3
               i32.const 0
               i32.store offset=12
               global.get $build/stage/vm/expressions_eval/sp
               i32.const 1
               i32.add
               global.set $build/stage/vm/expressions_eval/sp
               i32.const 1
              end
              i32.eqz
              br_if $folding-inner1
             else
              local.get $5
              i32.const 23
              i32.eq
              if
               block $__inlined_func$build/stage/vm/expressions_eval/popRaw$239 (result i32)
                global.get $build/stage/vm/expressions_eval/sp
                i32.const 0
                i32.le_s
                if
                 i32.const 24
                 global.set $build/stage/vm/expressions_eval/evalErr
                 i32.const 0
                 br $__inlined_func$build/stage/vm/expressions_eval/popRaw$239
                end
                global.get $build/stage/vm/expressions_eval/sp
                i32.const 1
                i32.sub
                global.set $build/stage/vm/expressions_eval/sp
                global.get $build/stage/vm/expressions_eval/sp
                i32.const 4
                i32.shl
                i32.const 218688
                i32.add
                local.tee $2
                i32.load
                global.set $build/stage/vm/expressions_eval/popType
                local.get $2
                i32.load offset=4
                global.set $build/stage/vm/expressions_eval/popInt
                local.get $2
                i32.load offset=8
                global.set $build/stage/vm/expressions_eval/popOff
                local.get $2
                i32.load offset=12
                global.set $build/stage/vm/expressions_eval/popLen
                i32.const 1
               end
               i32.eqz
               br_if $folding-inner1
               global.get $build/stage/vm/expressions_eval/popType
               i32.const 3
               i32.ne
               br_if $folding-inner0
               block $__inlined_func$build/stage/vm/expressions_eval/pushValue$240 (result i32)
                global.get $build/stage/vm/expressions_eval/sp
                i32.const 64
                i32.ge_s
                if
                 i32.const 24
                 global.set $build/stage/vm/expressions_eval/evalErr
                 i32.const 0
                 br $__inlined_func$build/stage/vm/expressions_eval/pushValue$240
                end
                global.get $build/stage/vm/expressions_eval/sp
                i32.const 4
                i32.shl
                i32.const 218688
                i32.add
                local.tee $2
                i32.const 3
                i32.store
                local.get $2
                global.get $build/stage/vm/expressions_eval/popInt
                i32.eqz
                i32.store offset=4
                local.get $2
                i32.const 0
                i32.store offset=8
                local.get $2
                i32.const 0
                i32.store offset=12
                global.get $build/stage/vm/expressions_eval/sp
                i32.const 1
                i32.add
                global.set $build/stage/vm/expressions_eval/sp
                i32.const 1
               end
               i32.eqz
               br_if $folding-inner1
              else
               local.get $5
               i32.const 24
               i32.eq
               if
                block $__inlined_func$build/stage/vm/expressions_eval/popRaw$241 (result i32)
                 global.get $build/stage/vm/expressions_eval/sp
                 i32.const 0
                 i32.le_s
                 if
                  i32.const 24
                  global.set $build/stage/vm/expressions_eval/evalErr
                  i32.const 0
                  br $__inlined_func$build/stage/vm/expressions_eval/popRaw$241
                 end
                 global.get $build/stage/vm/expressions_eval/sp
                 i32.const 1
                 i32.sub
                 global.set $build/stage/vm/expressions_eval/sp
                 global.get $build/stage/vm/expressions_eval/sp
                 i32.const 4
                 i32.shl
                 i32.const 218688
                 i32.add
                 local.tee $2
                 i32.load
                 global.set $build/stage/vm/expressions_eval/popType
                 local.get $2
                 i32.load offset=4
                 global.set $build/stage/vm/expressions_eval/popInt
                 local.get $2
                 i32.load offset=8
                 global.set $build/stage/vm/expressions_eval/popOff
                 local.get $2
                 i32.load offset=12
                 global.set $build/stage/vm/expressions_eval/popLen
                 i32.const 1
                end
                i32.eqz
                br_if $folding-inner1
                global.get $build/stage/vm/expressions_eval/popType
                i32.const 1
                i32.ne
                br_if $folding-inner0
                global.get $build/stage/vm/expressions_eval/popInt
                i32.const -2147483648
                i32.eq
                br_if $folding-inner0
                block $__inlined_func$build/stage/vm/expressions_eval/pushValue$242 (result i32)
                 global.get $build/stage/vm/expressions_eval/sp
                 i32.const 64
                 i32.ge_s
                 if
                  i32.const 24
                  global.set $build/stage/vm/expressions_eval/evalErr
                  i32.const 0
                  br $__inlined_func$build/stage/vm/expressions_eval/pushValue$242
                 end
                 global.get $build/stage/vm/expressions_eval/sp
                 i32.const 4
                 i32.shl
                 i32.const 218688
                 i32.add
                 local.tee $2
                 i32.const 1
                 i32.store
                 local.get $2
                 i32.const 0
                 global.get $build/stage/vm/expressions_eval/popInt
                 i32.sub
                 i32.store offset=4
                 local.get $2
                 i32.const 0
                 i32.store offset=8
                 local.get $2
                 i32.const 0
                 i32.store offset=12
                 global.get $build/stage/vm/expressions_eval/sp
                 i32.const 1
                 i32.add
                 global.set $build/stage/vm/expressions_eval/sp
                 i32.const 1
                end
                i32.eqz
                br_if $folding-inner1
               else
                br $folding-inner0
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
      br $while-continue|0
     end
    end
    global.get $build/stage/vm/expressions_eval/sp
    i32.const 1
    i32.ne
    br_if $folding-inner0
    i32.const 218688
    i32.load
    global.set $build/stage/vm/expressions_eval/resType
    i32.const 218692
    i32.load
    global.set $build/stage/vm/expressions_eval/resInt
    i32.const 218696
    i32.load
    global.set $build/stage/vm/expressions_eval/resStrOff
    i32.const 218700
    i32.load
    global.set $build/stage/vm/expressions_eval/resStrLen
    i32.const 0
    return
   end
   i32.const 24
   global.set $build/stage/vm/expressions_eval/evalErr
   i32.const 24
   return
  end
  global.get $build/stage/vm/expressions_eval/evalErr
 )
 (func $build/stage/vm/machine/rejectTask (param $0 i32)
  (local $1 i32)
  (local $2 i32)
  (local $3 i32)
  local.get $0
  i32.const 0
  i32.lt_s
  local.get $0
  i32.const 256
  i32.ge_s
  i32.or
  if (result i32)
   i32.const -1
  else
   local.get $0
   i32.const 2
   i32.shl
   i32.const 223808
   i32.add
   i32.load
  end
  local.set $1
  block $__inlined_func$build/stage/vm/state/transition (result i32)
   i32.const 28
   local.get $0
   i32.const 0
   i32.lt_s
   local.get $0
   i32.const 256
   i32.ge_s
   i32.or
   br_if $__inlined_func$build/stage/vm/state/transition
   drop
   i32.const 28
   local.get $0
   i32.const 2
   i32.shl
   i32.const 223808
   i32.add
   local.tee $2
   i32.load
   local.tee $3
   i32.const 1
   i32.eq
   local.get $3
   i32.eqz
   i32.or
   local.get $3
   i32.const 2
   i32.eq
   i32.or
   i32.eqz
   br_if $__inlined_func$build/stage/vm/state/transition
   drop
   local.get $2
   i32.const 4
   i32.store
   i32.const 0
  end
  i32.eqz
  if
   global.get $build/stage/vm/clock/tickCount
   i32.const 1
   i32.add
   global.set $build/stage/vm/clock/tickCount
   i32.const 2
   local.get $0
   global.get $build/stage/vm/clock/tickCount
   local.tee $2
   call $build/stage/evidence/ledger/append
   global.get $build/stage/evidence/trace/traceCount_
   i32.const 1024
   i32.lt_s
   if
    global.get $build/stage/evidence/trace/traceCount_
    i32.const 4
    i32.shl
    i32.const 202304
    i32.add
    local.tee $3
    local.get $2
    i32.store
    local.get $3
    local.get $0
    i32.store offset=4
    local.get $3
    local.get $1
    i32.store offset=8
    local.get $3
    i32.const 4
    i32.store offset=12
    global.get $build/stage/evidence/trace/traceCount_
    i32.const 1
    i32.add
    global.set $build/stage/evidence/trace/traceCount_
   end
  end
 )
 (func $build/stage/vm/machine/doTransition (param $0 i32) (param $1 i32) (param $2 i32) (result i32)
  (local $3 i32)
  (local $4 i32)
  (local $5 i32)
  (local $6 i32)
  local.get $0
  i32.const 0
  i32.lt_s
  local.get $0
  i32.const 256
  i32.ge_s
  i32.or
  if (result i32)
   i32.const -1
  else
   local.get $0
   i32.const 2
   i32.shl
   i32.const 223808
   i32.add
   i32.load
  end
  local.set $3
  block $__inlined_func$build/stage/vm/state/transition$1 (result i32)
   i32.const 28
   local.get $0
   i32.const 0
   i32.lt_s
   local.get $0
   i32.const 256
   i32.ge_s
   i32.or
   br_if $__inlined_func$build/stage/vm/state/transition$1
   drop
   i32.const 28
   block $__inlined_func$build/stage/vm/state/isAllowed$173 (result i32)
    local.get $0
    i32.const 2
    i32.shl
    i32.const 223808
    i32.add
    i32.load
    local.tee $5
    i32.const 1
    i32.eq
    local.tee $6
    local.get $5
    i32.eqz
    local.tee $4
    i32.or
    local.get $5
    i32.const 2
    i32.eq
    local.tee $5
    i32.or
    local.get $1
    i32.const 4
    i32.eq
    br_if $__inlined_func$build/stage/vm/state/isAllowed$173
    drop
    local.get $1
    i32.const 1
    i32.eq
    local.get $4
    br_if $__inlined_func$build/stage/vm/state/isAllowed$173
    drop
    local.get $1
    i32.const 2
    i32.eq
    local.get $6
    br_if $__inlined_func$build/stage/vm/state/isAllowed$173
    drop
    local.get $1
    i32.const 3
    i32.eq
    local.get $5
    br_if $__inlined_func$build/stage/vm/state/isAllowed$173
    drop
    i32.const 0
   end
   i32.eqz
   br_if $__inlined_func$build/stage/vm/state/transition$1
   drop
   local.get $0
   i32.const 2
   i32.shl
   i32.const 223808
   i32.add
   local.get $1
   i32.store
   i32.const 0
  end
  local.tee $4
  if
   local.get $4
   return
  end
  global.get $build/stage/vm/clock/tickCount
  i32.const 1
  i32.add
  global.set $build/stage/vm/clock/tickCount
  local.get $2
  local.get $0
  global.get $build/stage/vm/clock/tickCount
  local.tee $2
  call $build/stage/evidence/ledger/append
  global.get $build/stage/evidence/trace/traceCount_
  i32.const 1024
  i32.lt_s
  if
   global.get $build/stage/evidence/trace/traceCount_
   i32.const 4
   i32.shl
   i32.const 202304
   i32.add
   local.tee $4
   local.get $2
   i32.store
   local.get $4
   local.get $0
   i32.store offset=4
   local.get $4
   local.get $3
   i32.store offset=8
   local.get $4
   local.get $1
   i32.store offset=12
   global.get $build/stage/evidence/trace/traceCount_
   i32.const 1
   i32.add
   global.set $build/stage/evidence/trace/traceCount_
  end
  i32.const 0
 )
 (func $build/stage/vm/machine/run (result i32)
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
  global.get $build/stage/vm/machine/irLoaded
  i32.eqz
  if
   i32.const 27
   global.set $build/stage/vm/machine/resultCode
   i32.const 27
   return
  end
  block $folding-inner2
   block $folding-inner1
    block $folding-inner0
     global.get $build/stage/vm/machine/irLen
     call $build/stage/vm/scheduler/schedule
     local.tee $0
     br_if $folding-inner0
     i32.const 65544
     i32.load
     if (result i32)
      i32.const 65552
      i32.load8_u
      i32.const 10
      i32.ne
     else
      i32.const 1
     end
     if
      i32.const 26
      global.set $build/stage/vm/machine/resultCode
      i32.const 26
      return
     end
     i32.const 65560
     i32.load
     i32.const 0
     i32.le_s
     if
      i32.const 26
      global.set $build/stage/vm/machine/resultCode
      i32.const 26
      return
     end
     global.get $build/stage/vm/clock/tickCount
     i32.const 1
     i32.add
     global.set $build/stage/vm/clock/tickCount
     i32.const 10
     i32.const -1
     global.get $build/stage/vm/clock/tickCount
     call $build/stage/evidence/ledger/append
     block $__inlined_func$build/stage/vm/permissions/loadConstitution$264 (result i32)
      i32.const 0
      global.set $build/stage/vm/permissions/axiomCount
      i32.const 65544
      i32.load
      local.tee $0
      i32.const 24
      i32.mul
      i32.const 65552
      i32.add
      global.set $build/stage/vm/permissions/poolBase
      i32.const 0
      global.set $build/stage/vm/permissions/assertsOk
      i32.const 0
      global.set $build/stage/vm/permissions/failingOff
      i32.const 0
      global.set $build/stage/vm/permissions/failingLen
      loop $for-loop|0
       local.get $0
       local.get $1
       i32.gt_s
       if
        local.get $1
        i32.const 24
        i32.mul
        i32.const 65552
        i32.add
        local.tee $3
        i32.load8_u
        i32.const 3
        i32.eq
        if
         i32.const 26
         global.get $build/stage/vm/permissions/axiomCount
         i32.const 16
         i32.ge_s
         br_if $__inlined_func$build/stage/vm/permissions/loadConstitution$264
         drop
         global.get $build/stage/vm/permissions/axiomCount
         i32.const 3
         i32.shl
         i32.const 229904
         i32.add
         local.tee $5
         local.get $3
         i32.load offset=4
         i32.store
         local.get $5
         local.get $3
         i32.load offset=8
         i32.store offset=4
         global.get $build/stage/vm/permissions/axiomCount
         i32.const 1
         i32.add
         global.set $build/stage/vm/permissions/axiomCount
        end
        local.get $1
        i32.const 1
        i32.add
        local.set $1
        br $for-loop|0
       end
      end
      i32.const 0
     end
     local.tee $0
     br_if $folding-inner0
     block $__inlined_func$build/stage/vm/permissions/evaluateAsserts$7 (result i32)
      i32.const 0
      global.set $build/stage/vm/permissions/assertsOk
      i32.const 65544
      i32.load
      local.set $3
      loop $for-loop|00
       local.get $2
       local.get $3
       i32.lt_s
       if
        local.get $2
        i32.const 24
        i32.mul
        i32.const 65552
        i32.add
        local.tee $0
        i32.load8_u
        i32.const 3
        i32.eq
        if
         block $__inlined_func$build/stage/vm/permissions/checkAxiom$213 (result i32)
          local.get $0
          i32.load offset=4
          local.set $5
          i32.const 0
          local.get $0
          i32.load offset=8
          local.tee $6
          i32.const 0
          i32.le_s
          br_if $__inlined_func$build/stage/vm/permissions/checkAxiom$213
          drop
          i32.const 0
          local.set $1
          loop $for-loop|001
           local.get $1
           global.get $build/stage/vm/permissions/axiomCount
           i32.lt_s
           if
            i32.const 1
            block $__inlined_func$build/stage/vm/permissions/poolEq$49 (result i32)
             local.get $1
             i32.const 3
             i32.shl
             i32.const 229904
             i32.add
             local.tee $0
             i32.load
             local.set $7
             i32.const 0
             local.get $0
             i32.load offset=4
             local.get $6
             i32.ne
             br_if $__inlined_func$build/stage/vm/permissions/poolEq$49
             drop
             i32.const 0
             local.set $0
             loop $for-loop|0012
              local.get $0
              local.get $6
              i32.lt_s
              if
               i32.const 0
               global.get $build/stage/vm/permissions/poolBase
               local.get $5
               i32.add
               local.get $0
               i32.add
               i32.load8_u
               global.get $build/stage/vm/permissions/poolBase
               local.get $7
               i32.add
               local.get $0
               i32.add
               i32.load8_u
               i32.ne
               br_if $__inlined_func$build/stage/vm/permissions/poolEq$49
               drop
               local.get $0
               i32.const 1
               i32.add
               local.set $0
               br $for-loop|0012
              end
             end
             i32.const 1
            end
            br_if $__inlined_func$build/stage/vm/permissions/checkAxiom$213
            drop
            local.get $1
            i32.const 1
            i32.add
            local.set $1
            br $for-loop|001
           end
          end
          i32.const 0
         end
         i32.eqz
         if
          local.get $5
          global.set $build/stage/vm/permissions/failingOff
          local.get $6
          global.set $build/stage/vm/permissions/failingLen
          i32.const 27
          br $__inlined_func$build/stage/vm/permissions/evaluateAsserts$7
         end
        end
        local.get $2
        i32.const 1
        i32.add
        local.set $2
        br $for-loop|00
       end
      end
      i32.const 1
      global.set $build/stage/vm/permissions/assertsOk
      i32.const 0
     end
     local.set $0
     i32.const 0
     local.set $1
     loop $for-loop|02
      local.get $1
      i32.const 65544
      i32.load
      i32.lt_s
      if
       local.get $1
       i32.const 24
       i32.mul
       i32.const 65552
       i32.add
       i32.load8_u
       i32.const 3
       i32.eq
       if
        global.get $build/stage/vm/clock/tickCount
        i32.const 1
        i32.add
        global.set $build/stage/vm/clock/tickCount
        i32.const 3
        i32.const -1
        global.get $build/stage/vm/clock/tickCount
        call $build/stage/evidence/ledger/append
       end
       local.get $1
       i32.const 1
       i32.add
       local.set $1
       br $for-loop|02
      end
     end
     local.get $0
     br_if $folding-inner0
     i32.const 65544
     i32.load
     local.tee $6
     i32.const 24
     i32.mul
     i32.const 65552
     i32.add
     local.set $7
     global.get $build/stage/vm/scheduler/schedOrderLen
     local.set $8
     loop $for-loop|1
      local.get $4
      local.get $8
      i32.lt_s
      if
       local.get $4
       i32.const 0
       i32.lt_s
       local.get $4
       global.get $build/stage/vm/scheduler/schedOrderLen
       i32.ge_s
       i32.or
       if (result i32)
        i32.const -1
       else
        local.get $4
        i32.const 2
        i32.shl
        i32.const 224832
        i32.add
        i32.load
       end
       local.set $5
       i32.const 0
       global.set $build/stage/vm/expressions_eval/bindCount
       i32.const 0
       global.set $build/stage/vm/expressions_eval/strbufPos
       i32.const 0
       local.set $1
       loop $for-loop|2
        local.get $1
        local.get $6
        i32.lt_s
        if
         local.get $1
         i32.const 24
         i32.mul
         i32.const 65552
         i32.add
         local.tee $0
         i32.load8_u
         i32.const 5
         i32.eq
         if (result i32)
          local.get $5
          local.get $0
          i32.load offset=4
          i32.eq
         else
          i32.const 0
         end
         if
          local.get $1
          i32.const 24
          i32.mul
          i32.const 65552
          i32.add
          local.tee $0
          i32.load offset=8
          local.set $2
          local.get $0
          i32.load offset=12
          local.set $3
          local.get $0
          i32.load offset=16
          local.set $9
          local.get $0
          i32.load offset=20
          local.set $0
          local.get $7
          global.set $build/stage/vm/expressions_eval/identPoolBase
          block $__inlined_func$build/stage/vm/expressions_eval/evalBinding$186
           local.get $0
           i32.const 2
           i32.ge_s
           if (result i32)
            local.get $7
            local.get $9
            i32.add
            i32.load8_u
            i32.const 123
            i32.eq
           else
            i32.const 0
           end
           if (result i32)
            local.get $7
            local.get $9
            i32.add
            local.get $0
            i32.add
            i32.const 1
            i32.sub
            i32.load8_u
            i32.const 125
            i32.eq
           else
            i32.const 0
           end
           i32.eqz
           if
            local.get $2
            local.get $3
            i32.const 2
            i32.const 0
            local.get $7
            local.get $9
            i32.add
            local.get $0
            call $build/stage/vm/expressions_eval/storeBinding
            local.set $0
            br $__inlined_func$build/stage/vm/expressions_eval/evalBinding$186
           end
           i32.const 0
           global.set $build/stage/vm/expressions_eval/exprErr
           i32.const 0
           global.set $build/stage/vm/expressions_eval/exprOutLen
           i32.const 0
           global.set $build/stage/vm/expressions_eval/exprType
           local.get $7
           global.set $build/stage/vm/expressions_eval/exprBase
           local.get $9
           i32.const 1
           i32.add
           global.set $build/stage/vm/expressions_eval/exprOff
           local.get $0
           i32.const 2
           i32.sub
           global.set $build/stage/vm/expressions_eval/exprLen
           block $__inlined_func$build/stage/vm/expressions_eval/compileExpr$253
            call $build/stage/vm/expressions_eval/tokenize
            local.tee $0
            br_if $__inlined_func$build/stage/vm/expressions_eval/compileExpr$253
            i32.const 0
            global.set $build/stage/vm/expressions_eval/tokPos
            call $build/stage/vm/expressions_eval/parseOr
            local.set $9
            global.get $build/stage/vm/expressions_eval/exprErr
            local.set $0
            global.get $build/stage/vm/expressions_eval/exprErr
            br_if $__inlined_func$build/stage/vm/expressions_eval/compileExpr$253
            global.get $build/stage/vm/expressions_eval/tokKind
            global.get $build/stage/vm/expressions_eval/tokPos
            call $~lib/array/Array<i32>#__get
            i32.const 8
            i32.ne
            if
             i32.const 24
             global.set $build/stage/vm/expressions_eval/exprErr
             i32.const 24
             local.set $0
             br $__inlined_func$build/stage/vm/expressions_eval/compileExpr$253
            end
            local.get $9
            global.set $build/stage/vm/expressions_eval/exprType
            i32.const 0
            local.set $0
           end
           local.get $0
           br_if $__inlined_func$build/stage/vm/expressions_eval/evalBinding$186
           global.get $build/stage/vm/expressions_eval/exprOutLen
           call $build/stage/vm/expressions_eval/evalBytecode
           local.tee $0
           br_if $__inlined_func$build/stage/vm/expressions_eval/evalBinding$186
           local.get $2
           local.get $3
           global.get $build/stage/vm/expressions_eval/resType
           global.get $build/stage/vm/expressions_eval/resInt
           global.get $build/stage/vm/expressions_eval/resStrOff
           global.get $build/stage/vm/expressions_eval/resStrLen
           call $build/stage/vm/expressions_eval/storeBinding
           local.set $0
          end
          local.get $0
          if
           local.get $5
           call $build/stage/vm/machine/rejectTask
           local.get $0
           global.set $build/stage/vm/machine/resultCode
           global.get $build/stage/vm/machine/resultCode
           return
          end
         end
         local.get $1
         i32.const 1
         i32.add
         local.set $1
         br $for-loop|2
        end
       end
       i32.const 0
       local.set $2
       i32.const 0
       local.set $1
       i32.const 0
       local.set $3
       i32.const 0
       local.set $0
       loop $for-loop|3
        local.get $0
        local.get $6
        i32.lt_s
        if
         block $for-break3
          local.get $0
          i32.const 24
          i32.mul
          i32.const 65552
          i32.add
          local.tee $9
          i32.load8_u
          i32.const 6
          i32.eq
          if (result i32)
           local.get $5
           local.get $9
           i32.load offset=4
           i32.eq
          else
           i32.const 0
          end
          if
           local.get $0
           i32.const 24
           i32.mul
           i32.const 65552
           i32.add
           local.tee $0
           i32.load offset=8
           local.set $2
           local.get $0
           i32.load offset=12
           local.set $1
           i32.const 1
           local.set $3
           br $for-break3
          end
          local.get $0
          i32.const 1
          i32.add
          local.set $0
          br $for-loop|3
         end
        end
       end
       local.get $3
       if
        block $__inlined_func$build/stage/vm/resources/reserve$187 (result i32)
         i32.const 25
         local.get $1
         local.get $2
         i32.or
         i32.const 0
         i32.lt_s
         br_if $__inlined_func$build/stage/vm/resources/reserve$187
         drop
         i32.const 25
         global.get $build/stage/vm/resources/workersUsed
         local.get $2
         i32.add
         local.tee $0
         global.get $build/stage/vm/resources/maxWorkers
         i32.gt_s
         br_if $__inlined_func$build/stage/vm/resources/reserve$187
         drop
         i32.const 25
         global.get $build/stage/vm/resources/toolCallsUsed
         local.get $1
         i32.add
         local.tee $9
         global.get $build/stage/vm/resources/maxToolCalls
         i32.gt_s
         br_if $__inlined_func$build/stage/vm/resources/reserve$187
         drop
         local.get $0
         global.set $build/stage/vm/resources/workersUsed
         local.get $9
         global.set $build/stage/vm/resources/toolCallsUsed
         i32.const 0
        end
        local.tee $0
        br_if $folding-inner1
        local.get $5
        i32.const 3
        i32.shl
        local.tee $0
        i32.const 227520
        i32.add
        local.get $2
        i32.store
        local.get $0
        i32.const 227524
        i32.add
        local.get $1
        i32.store
        global.get $build/stage/vm/clock/tickCount
        i32.const 1
        i32.add
        global.set $build/stage/vm/clock/tickCount
        i32.const 6
        local.get $5
        global.get $build/stage/vm/clock/tickCount
        call $build/stage/evidence/ledger/append
       end
       i32.const 0
       i32.const 27
       global.get $build/stage/vm/permissions/assertsOk
       select
       local.tee $0
       br_if $folding-inner1
       local.get $5
       i32.const 1
       i32.const 1
       call $build/stage/vm/machine/doTransition
       local.tee $0
       br_if $folding-inner2
       local.get $5
       i32.const 2
       i32.const 8
       call $build/stage/vm/machine/doTransition
       local.tee $0
       br_if $folding-inner2
       local.get $5
       i32.const 3
       i32.const 9
       call $build/stage/vm/machine/doTransition
       local.tee $0
       br_if $folding-inner2
       local.get $3
       if
        global.get $build/stage/vm/resources/workersUsed
        local.get $2
        i32.sub
        global.set $build/stage/vm/resources/workersUsed
        global.get $build/stage/vm/resources/workersUsed
        i32.const 0
        i32.lt_s
        if
         i32.const 0
         global.set $build/stage/vm/resources/workersUsed
        end
        global.get $build/stage/vm/resources/toolCallsUsed
        local.get $1
        i32.sub
        global.set $build/stage/vm/resources/toolCallsUsed
        global.get $build/stage/vm/resources/toolCallsUsed
        i32.const 0
        i32.lt_s
        if
         i32.const 0
         global.set $build/stage/vm/resources/toolCallsUsed
        end
        global.get $build/stage/vm/clock/tickCount
        i32.const 1
        i32.add
        global.set $build/stage/vm/clock/tickCount
        i32.const 7
        local.get $5
        global.get $build/stage/vm/clock/tickCount
        call $build/stage/evidence/ledger/append
       end
       local.get $4
       i32.const 1
       i32.add
       local.set $4
       br $for-loop|1
      end
     end
     global.get $build/stage/vm/clock/tickCount
     i32.const 1
     i32.add
     global.set $build/stage/vm/clock/tickCount
     i32.const 11
     i32.const -1
     global.get $build/stage/vm/clock/tickCount
     call $build/stage/evidence/ledger/append
     i32.const 0
     global.set $build/stage/vm/machine/resultCode
     i32.const 0
     return
    end
    local.get $0
    global.set $build/stage/vm/machine/resultCode
    global.get $build/stage/vm/machine/resultCode
    return
   end
   local.get $5
   call $build/stage/vm/machine/rejectTask
  end
  local.get $0
  global.set $build/stage/vm/machine/resultCode
  global.get $build/stage/vm/machine/resultCode
 )
 (func $build/stage/vm/machine/main (result i32)
  i32.const 0
 )
 (func $build/stage/evidence/ledger/getFinalHashPtr (result i32)
  global.get $build/stage/evidence/ledger/ledgerCount
  i32.eqz
  if
   i32.const 0
   return
  end
  global.get $build/stage/evidence/ledger/ledgerCount
  i32.const 80
  i32.mul
  i32.const 98272
  i32.add
 )
 (func $build/stage/evidence/replay/replay (param $0 i32) (param $1 i32) (param $2 i32) (param $3 i32) (result i32)
  local.get $3
  i32.const 0
  i32.le_s
  if (result i32)
   i32.const 1
  else
   local.get $3
   i32.const 80
   i32.rem_s
  end
  if
   i32.const 29
   return
  end
  local.get $2
  local.get $3
  i32.add
  i32.const 32
  i32.sub
  local.set $3
  i32.const 0
  local.set $2
  loop $for-loop|0
   local.get $2
   i32.const 32
   i32.lt_s
   if
    local.get $2
    i32.const 230352
    i32.add
    local.get $2
    local.get $3
    i32.add
    i32.load8_u
    i32.store8
    local.get $2
    i32.const 1
    i32.add
    local.set $2
    br $for-loop|0
   end
  end
  local.get $0
  local.get $1
  call $build/stage/vm/machine/loadIR
  if
   i32.const 29
   return
  end
  call $build/stage/vm/machine/run
  if
   i32.const 29
   return
  end
  global.get $build/stage/evidence/ledger/ledgerCount
  if (result i32)
   global.get $build/stage/evidence/ledger/ledgerCount
   i32.const 80
   i32.mul
   i32.const 98272
   i32.add
  else
   i32.const 0
  end
  local.tee $1
  i32.eqz
  if
   i32.const 29
   return
  end
  i32.const 0
  local.set $0
  loop $for-loop|1
   local.get $0
   i32.const 32
   i32.lt_s
   if
    local.get $0
    i32.const 230352
    i32.add
    i32.load8_u
    local.get $0
    local.get $1
    i32.add
    i32.load8_u
    i32.ne
    if
     i32.const 29
     return
    end
    local.get $0
    i32.const 1
    i32.add
    local.set $0
    br $for-loop|1
   end
  end
  i32.const 0
 )
 (func $build/stage/vm/clock/getTick (result i32)
  global.get $build/stage/vm/clock/tickCount
 )
 (func $build/stage/vm/permissions/getFailingAxiomOff (result i32)
  global.get $build/stage/vm/permissions/failingOff
 )
 (func $build/stage/vm/permissions/getFailingAxiomLen (result i32)
  global.get $build/stage/vm/permissions/failingLen
 )
 (func $build/stage/evidence/ledger/getLedgerPtr (result i32)
  i32.const 98304
 )
 (func $build/stage/evidence/ledger/getLedgerLen (result i32)
  global.get $build/stage/evidence/ledger/ledgerCount
  i32.const 80
  i32.mul
 )
 (func $build/stage/evidence/trace/getTracePtr (result i32)
  i32.const 202304
 )
 (func $build/stage/evidence/trace/getTraceLen (result i32)
  global.get $build/stage/evidence/trace/traceCount_
  i32.const 4
  i32.shl
 )
 (func $build/stage/vm/expressions_eval/getEvalType (result i32)
  global.get $build/stage/vm/expressions_eval/resType
 )
 (func $build/stage/vm/expressions_eval/getEvalInt (result i32)
  global.get $build/stage/vm/expressions_eval/resInt
 )
 (func $build/stage/vm/expressions_eval/getEvalStrOff (result i32)
  global.get $build/stage/vm/expressions_eval/resStrOff
 )
 (func $build/stage/vm/expressions_eval/getEvalStrLen (result i32)
  global.get $build/stage/vm/expressions_eval/resStrLen
 )
 (func $build/stage/vm/expressions_eval/getExprLen (result i32)
  global.get $build/stage/vm/expressions_eval/exprOutLen
 )
 (func $build/stage/vm/expressions_eval/getExprType (result i32)
  global.get $build/stage/vm/expressions_eval/exprType
 )
 (func $build/stage/vm/expressions_eval/getBindingCount (result i32)
  global.get $build/stage/vm/expressions_eval/bindCount
 )
 (func $~start
  i32.const 1980
  global.set $~lib/rt/stub/offset
  call $~lib/array/Array<i32>#constructor
  global.set $build/stage/vm/expressions_eval/tokKind
  call $~lib/array/Array<i32>#constructor
  global.set $build/stage/vm/expressions_eval/tokOff
  call $~lib/array/Array<i32>#constructor
  global.set $build/stage/vm/expressions_eval/tokLen
  call $~lib/array/Array<i32>#constructor
  global.set $build/stage/vm/expressions_eval/tokVal
  i32.const 0
  global.set $build/stage/vm/expressions_eval/exprErr
  i32.const 0
  global.set $build/stage/vm/expressions_eval/evalErr
  i32.const 0
  global.set $build/stage/vm/machine/resultCode
 )
)
