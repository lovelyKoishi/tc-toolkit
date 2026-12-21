; ModuleID = 'simplex'
source_filename = "simplex"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-gnu"

@last_command_id = internal unnamed_addr global i64 0

; Function Attrs: nobuiltin
define void @tc_main() local_unnamed_addr #0 {
entry:
  %ft.i1091 = alloca i64, align 8
  %ft.i1084 = alloca i64, align 8
  %ft.i = alloca i64, align 8
  %g.init13 = load i64, ptr @last_command_id, align 8
  br label %loop

loop.loopexit:                                    ; preds = %vector.body
  br label %loop, !llvm.loop !0

loop:                                             ; preds = %loop.loopexit, %entry
  %g.last_command_id.0 = phi i64 [ %g.init13, %entry ], [ %ld2.i97.lcssa, %loop.loopexit ]
  store i16 0, ptr inttoptr (i64 1864642789376 to ptr), align 65536
  store i64 -1, ptr inttoptr (i64 1864638791680 to ptr), align 131072
  store i64 0, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791696 to ptr), align 16
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1864705638448, i64 8192) #3
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1864705650736, i64 8192) #3
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1864693252096, i64 1768) #3
  call void asm sideeffect inteldialect "mov rsi, $0\0Amov rdi, $1\0Amov rcx, $2\0A.byte 0xf3,0xa4", "r,r,r,~{rcx},~{rdi},~{rsi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1875419136000, i64 1875402293248, i64 16781312) #3
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1864211496960, i64 4352) #3
  call void asm sideeffect inteldialect "mov rsi, $0\0Amov rdi, $1\0Amov rcx, $2\0A.byte 0xf3,0xa4", "r,r,r,~{rcx},~{rdi},~{rsi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1864211562496, i64 1864211496960, i64 4352) #3
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1869275594752, i64 268439552) #3
  call void asm sideeffect inteldialect "mov rsi, $0\0Amov rdi, $1\0Amov rcx, $2\0A.byte 0xf3,0xa4", "r,r,r,~{rcx},~{rdi},~{rsi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1869544095744, i64 1869275594752, i64 268439552) #3
  store i64 16777200, ptr inttoptr (i64 1864693253641 to ptr), align 1
  br label %loop17.outer

loop17.outer:                                     ; preds = %mode_run.exit, %loop
  %g.time_component_last.0.ph = phi i64 [ %g.time_component_last.3, %mode_run.exit ], [ 0, %loop ]
  %g.last_command_id.1.ph = phi i64 [ %ld2.i97.lcssa, %mode_run.exit ], [ %g.last_command_id.0, %loop ]
  %g.cycle.0.ph = phi i64 [ %g.cycle.4, %mode_run.exit ], [ -1, %loop ]
  br label %loop17

loop17:                                           ; preds = %loop17.outer, %ifend
  %g.last_command_id.1 = phi i64 [ %ld2.i97.lcssa, %ifend ], [ %g.last_command_id.1.ph, %loop17.outer ]
  store i8 0, ptr inttoptr (i64 1864693253862 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253861 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253860 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693253859 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253858 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252352 to ptr), align 256
  store i8 1, ptr inttoptr (i64 1864693252353 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252354 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252355 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252356 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252357 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252358 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252359 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252360 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1864693252361 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252362 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252363 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252364 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252365 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252366 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252367 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252368 to ptr), align 16
  store i8 0, ptr inttoptr (i64 1864693252369 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253857 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253856 to ptr), align 32
  store i8 0, ptr inttoptr (i64 1864693253855 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253854 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253853 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253852 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693253851 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253850 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253849 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252370 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252371 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252372 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693252373 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252374 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252375 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252376 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1864693252377 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252378 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252379 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252380 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252381 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252382 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252383 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252384 to ptr), align 32
  store i8 0, ptr inttoptr (i64 1864693252385 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252386 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252387 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252388 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252389 to ptr), align 1
  %ld151.i = load i8, ptr inttoptr (i64 1864693252388 to ptr), align 4
  %0 = and i8 %ld151.i, 1
  %t156.i = zext nneg i8 %0 to i32
  store i32 %t156.i, ptr inttoptr (i64 1864693252390 to ptr), align 2
  store i32 %t156.i, ptr inttoptr (i64 1864693252394 to ptr), align 2
  %ld172.i = load i32, ptr inttoptr (i64 1864693252390 to ptr), align 2
  %t177.i = trunc i32 %ld172.i to i8
  store i8 %t177.i, ptr inttoptr (i64 1864693252398 to ptr), align 2
  store i8 %t177.i, ptr inttoptr (i64 1864693252399 to ptr), align 1
  %ld193.i = load i32, ptr inttoptr (i64 1864693252390 to ptr), align 2
  %1 = lshr i32 %ld193.i, 8
  %t202.i = trunc i32 %1 to i8
  store i8 %t202.i, ptr inttoptr (i64 1864693252400 to ptr), align 16
  store i8 %t202.i, ptr inttoptr (i64 1864693252401 to ptr), align 1
  %ld218.i = load i32, ptr inttoptr (i64 1864693252390 to ptr), align 2
  %2 = lshr i32 %ld218.i, 16
  %t228.i = trunc i32 %2 to i8
  store i8 %t228.i, ptr inttoptr (i64 1864693252402 to ptr), align 2
  store i8 %t228.i, ptr inttoptr (i64 1864693252403 to ptr), align 1
  %ld244.i = load i32, ptr inttoptr (i64 1864693252390 to ptr), align 2
  %3 = lshr i32 %ld244.i, 24
  %t254.i = trunc nuw i32 %3 to i8
  store i8 %t254.i, ptr inttoptr (i64 1864693252404 to ptr), align 4
  store i8 %t254.i, ptr inttoptr (i64 1864693252405 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253848 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1864693253847 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253846 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253845 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253844 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252406 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252407 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252408 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1864693252409 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252410 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252411 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252412 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693252413 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252414 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252415 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252416 to ptr), align 64
  store i8 1, ptr inttoptr (i64 1864693252417 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252418 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252419 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252420 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693252421 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252422 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252423 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253842 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253841 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253840 to ptr), align 16
  store i8 0, ptr inttoptr (i64 1864693253839 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253838 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253837 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253836 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693253833 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253832 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1864693253831 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253830 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253829 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253828 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693253827 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253826 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253825 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253824 to ptr), align 64
  store i8 0, ptr inttoptr (i64 1864693253823 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253822 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253821 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253820 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693253819 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253818 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253817 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253816 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1864693253815 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253814 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253813 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253812 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693253807 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253806 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253805 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253804 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252424 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1864693252425 to ptr), align 1
  store i8 4, ptr inttoptr (i64 1864693252426 to ptr), align 2
  store i8 4, ptr inttoptr (i64 1864693252427 to ptr), align 1
  %ld1071.i = load i32, ptr inttoptr (i64 1864693253799 to ptr), align 1
  store i32 %ld1071.i, ptr inttoptr (i64 1864693252428 to ptr), align 4
  store i32 %ld1071.i, ptr inttoptr (i64 1864693252432 to ptr), align 16
  %ld1091.i = load i8, ptr inttoptr (i64 1864693252426 to ptr), align 2
  %z1092.i = zext i8 %ld1091.i to i64
  %ld1098.i = load i32, ptr inttoptr (i64 1864693252428 to ptr), align 4
  %z1099.i = zext i32 %ld1098.i to i64
  %op1112.i = add nuw nsw i64 %z1099.i, %z1092.i
  %t1123.i = trunc i64 %op1112.i to i32
  store i32 %t1123.i, ptr inttoptr (i64 1864693252436 to ptr), align 4
  store i32 %t1123.i, ptr inttoptr (i64 1864693252440 to ptr), align 8
  %shr1133.i = lshr i64 %op1112.i, 32
  %t1141.i = trunc nuw nsw i64 %shr1133.i to i8
  store i8 %t1141.i, ptr inttoptr (i64 1864693253803 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252444 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252445 to ptr), align 1
  %ld1145.i = load i32, ptr inttoptr (i64 1864693253791 to ptr), align 1
  store i32 %ld1145.i, ptr inttoptr (i64 1864693252446 to ptr), align 2
  store i32 %ld1145.i, ptr inttoptr (i64 1864693252450 to ptr), align 2
  store i64 %g.time_component_last.0.ph, ptr inttoptr (i64 1864693252454 to ptr), align 2
  store i64 %g.time_component_last.0.ph, ptr inttoptr (i64 1864693252462 to ptr), align 2
  %ld1170.i = load i64, ptr inttoptr (i64 1864693252454 to ptr), align 2
  %t1173.i = trunc i64 %ld1170.i to i32
  store i32 %t1173.i, ptr inttoptr (i64 1864693252470 to ptr), align 2
  store i32 %t1173.i, ptr inttoptr (i64 1864693252474 to ptr), align 2
  %ld1189.i = load i64, ptr inttoptr (i64 1864693252454 to ptr), align 2
  %shr1190.i = lshr i64 %ld1189.i, 32
  %t1195.i = trunc nuw i64 %shr1190.i to i32
  store i32 %t1195.i, ptr inttoptr (i64 1864693252478 to ptr), align 2
  store i32 %t1195.i, ptr inttoptr (i64 1864693252482 to ptr), align 2
  store i8 2, ptr inttoptr (i64 1864693252486 to ptr), align 2
  store i8 2, ptr inttoptr (i64 1864693252487 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252488 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1864693252489 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693252491 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252490 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252495 to ptr), align 1
  %ld1230.i = load i8, ptr inttoptr (i64 1864693252488 to ptr), align 8
  %4 = and i8 %ld1230.i, 1
  %cmp1233.i.not = icmp eq i8 %4, 0
  br i1 %cmp1233.i.not, label %ifend1317.i, label %ifend1276.i

ifend1276.i:                                      ; preds = %loop17
  %ld1239.i = load i32, ptr inttoptr (i64 1864693253581 to ptr), align 1
  store i32 %ld1239.i, ptr inttoptr (i64 1864693252491 to ptr), align 1
  store i32 %ld1239.i, ptr inttoptr (i64 1864693252496 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1864693252490 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252495 to ptr), align 1
  br label %ifend1317.i

ifend1317.i:                                      ; preds = %loop17, %ifend1276.i
  %ld1319.i = load i32, ptr inttoptr (i64 1864693252491 to ptr), align 1
  store i32 %ld1319.i, ptr inttoptr (i64 1864693252500 to ptr), align 4
  store i32 %ld1319.i, ptr inttoptr (i64 1864693252504 to ptr), align 8
  %ld1339.i = load i32, ptr inttoptr (i64 1864693252500 to ptr), align 4
  %t1345.i = trunc i32 %ld1339.i to i16
  store i16 %t1345.i, ptr inttoptr (i64 1864693252508 to ptr), align 4
  store i16 %t1345.i, ptr inttoptr (i64 1864693252510 to ptr), align 2
  %ld1361.i = load i32, ptr inttoptr (i64 1864693252500 to ptr), align 4
  %5 = lshr i32 %ld1361.i, 28
  %6 = trunc nuw nsw i32 %5 to i8
  %t1369.i = and i8 %6, 1
  store i8 %t1369.i, ptr inttoptr (i64 1864693252512 to ptr), align 32
  store i8 %t1369.i, ptr inttoptr (i64 1864693252513 to ptr), align 1
  %ld1385.i = load i32, ptr inttoptr (i64 1864693252500 to ptr), align 4
  %7 = lshr i32 %ld1385.i, 8
  %8 = trunc i32 %7 to i8
  %t1393.i = and i8 %8, 15
  store i8 %t1393.i, ptr inttoptr (i64 1864693252514 to ptr), align 2
  store i8 %t1393.i, ptr inttoptr (i64 1864693252515 to ptr), align 1
  %ld1409.i = load i8, ptr inttoptr (i64 1864693252514 to ptr), align 2
  %9 = and i8 %ld1409.i, 15
  %m1411.i = zext nneg i8 %9 to i32
  %ld1413.i = load i8, ptr inttoptr (i64 1864693252486 to ptr), align 2
  %10 = and i8 %ld1413.i, 31
  %amt.i = zext nneg i8 %10 to i32
  %shl1418.i = shl i32 %m1411.i, %amt.i
  store i32 %shl1418.i, ptr inttoptr (i64 1864693252516 to ptr), align 4
  store i32 %shl1418.i, ptr inttoptr (i64 1864693252520 to ptr), align 8
  %ld1437.i = load i32, ptr inttoptr (i64 1864693252500 to ptr), align 4
  %11 = lshr i32 %ld1437.i, 16
  %12 = trunc i32 %11 to i8
  %t1445.i = and i8 %12, 15
  store i8 %t1445.i, ptr inttoptr (i64 1864693252524 to ptr), align 4
  store i8 %t1445.i, ptr inttoptr (i64 1864693252525 to ptr), align 1
  %ld1461.i = load i8, ptr inttoptr (i64 1864693252524 to ptr), align 4
  %13 = and i8 %ld1461.i, 15
  %m1463.i = zext nneg i8 %13 to i32
  %ld1465.i = load i8, ptr inttoptr (i64 1864693252486 to ptr), align 2
  %14 = and i8 %ld1465.i, 31
  %amt1470.i = zext nneg i8 %14 to i32
  %shl1471.i = shl i32 %m1463.i, %amt1470.i
  store i32 %shl1471.i, ptr inttoptr (i64 1864693252526 to ptr), align 2
  store i32 %shl1471.i, ptr inttoptr (i64 1864693252530 to ptr), align 2
  %ld1490.i = load i32, ptr inttoptr (i64 1864693252500 to ptr), align 4
  %15 = lshr i32 %ld1490.i, 20
  %16 = trunc i32 %15 to i8
  %t1498.i = and i8 %16, 15
  store i8 %t1498.i, ptr inttoptr (i64 1864693252534 to ptr), align 2
  store i8 %t1498.i, ptr inttoptr (i64 1864693252535 to ptr), align 1
  %ld1514.i = load i8, ptr inttoptr (i64 1864693252534 to ptr), align 2
  %17 = and i8 %ld1514.i, 15
  %cmp1518.i = icmp eq i8 %17, 0
  %t1521.i = zext i1 %cmp1518.i to i8
  store i8 %t1521.i, ptr inttoptr (i64 1864693252536 to ptr), align 8
  store i8 %t1521.i, ptr inttoptr (i64 1864693252537 to ptr), align 1
  %ld1537.i = load i8, ptr inttoptr (i64 1864693252536 to ptr), align 8
  %18 = and i8 %ld1537.i, 1
  %19 = xor i8 %18, 1
  store i8 %19, ptr inttoptr (i64 1864693252538 to ptr), align 2
  store i8 %19, ptr inttoptr (i64 1864693252539 to ptr), align 1
  %ld1560.i = load i8, ptr inttoptr (i64 1864693252534 to ptr), align 2
  %20 = and i8 %ld1560.i, 15
  %m1562.i = zext nneg i8 %20 to i32
  %ld1564.i = load i8, ptr inttoptr (i64 1864693252486 to ptr), align 2
  %21 = and i8 %ld1564.i, 31
  %amt1569.i = zext nneg i8 %21 to i32
  %shl1570.i = shl i32 %m1562.i, %amt1569.i
  store i32 %shl1570.i, ptr inttoptr (i64 1864693252540 to ptr), align 4
  store i32 %shl1570.i, ptr inttoptr (i64 1864693252544 to ptr), align 64
  %ld1589.i = load i32, ptr inttoptr (i64 1864693252500 to ptr), align 4
  %22 = lshr i32 %ld1589.i, 24
  %23 = trunc nuw i32 %22 to i8
  %t1597.i = and i8 %23, 15
  store i8 %t1597.i, ptr inttoptr (i64 1864693252548 to ptr), align 4
  store i8 %t1597.i, ptr inttoptr (i64 1864693252549 to ptr), align 1
  %ld1613.i = load i8, ptr inttoptr (i64 1864693252548 to ptr), align 4
  %24 = and i8 %ld1613.i, 15
  store i8 %24, ptr inttoptr (i64 1864693252550 to ptr), align 2
  store i8 %24, ptr inttoptr (i64 1864693252551 to ptr), align 1
  %ld1633.i = load i8, ptr inttoptr (i64 1864693252550 to ptr), align 2
  %25 = and i8 %ld1633.i, 1
  store i8 %25, ptr inttoptr (i64 1864693252552 to ptr), align 8
  store i8 %25, ptr inttoptr (i64 1864693252553 to ptr), align 1
  %shr1661.i = lshr i8 %ld1633.i, 1
  %op1664.i = and i8 %shr1661.i, 1
  store i8 %op1664.i, ptr inttoptr (i64 1864693252554 to ptr), align 2
  store i8 %op1664.i, ptr inttoptr (i64 1864693252555 to ptr), align 1
  %shr1686.i = lshr i8 %ld1633.i, 2
  %op1689.i = and i8 %shr1686.i, 1
  store i8 %op1689.i, ptr inttoptr (i64 1864693252556 to ptr), align 4
  store i8 %op1689.i, ptr inttoptr (i64 1864693252557 to ptr), align 1
  %26 = lshr i8 %ld1633.i, 3
  %27 = and i8 %26, 1
  store i8 %27, ptr inttoptr (i64 1864693252558 to ptr), align 2
  store i8 %27, ptr inttoptr (i64 1864693252559 to ptr), align 1
  %ld1733.i = load i8, ptr inttoptr (i64 1864693252548 to ptr), align 4
  %28 = and i8 %ld1733.i, 15
  store i8 %28, ptr inttoptr (i64 1864693252560 to ptr), align 16
  store i8 %28, ptr inttoptr (i64 1864693252561 to ptr), align 1
  %ld1753.i = load i8, ptr inttoptr (i64 1864693252560 to ptr), align 16
  %29 = and i8 %ld1753.i, 7
  %cmp1761.i = icmp eq i8 %29, 0
  %t1767.i = zext i1 %cmp1761.i to i8
  store i8 %t1767.i, ptr inttoptr (i64 1864693252562 to ptr), align 2
  store i8 %t1767.i, ptr inttoptr (i64 1864693252563 to ptr), align 1
  %cmp1774.i = icmp eq i8 %29, 1
  %t1780.i = zext i1 %cmp1774.i to i8
  store i8 %t1780.i, ptr inttoptr (i64 1864693252564 to ptr), align 4
  store i8 %t1780.i, ptr inttoptr (i64 1864693252565 to ptr), align 1
  %cmp1787.i = icmp eq i8 %29, 2
  %t1793.i = zext i1 %cmp1787.i to i8
  store i8 %t1793.i, ptr inttoptr (i64 1864693252566 to ptr), align 2
  store i8 %t1793.i, ptr inttoptr (i64 1864693252567 to ptr), align 1
  %cmp1800.i = icmp eq i8 %29, 3
  %t1806.i = zext i1 %cmp1800.i to i8
  store i8 %t1806.i, ptr inttoptr (i64 1864693252568 to ptr), align 8
  store i8 %t1806.i, ptr inttoptr (i64 1864693252569 to ptr), align 1
  %cmp1813.i = icmp eq i8 %29, 4
  %t1819.i = zext i1 %cmp1813.i to i8
  store i8 %t1819.i, ptr inttoptr (i64 1864693253808 to ptr), align 16
  %cmp1821.i = icmp eq i8 %29, 5
  %t1827.i = zext i1 %cmp1821.i to i8
  store i8 %t1827.i, ptr inttoptr (i64 1864693253809 to ptr), align 1
  %cmp1829.i = icmp eq i8 %29, 6
  %t1835.i = zext i1 %cmp1829.i to i8
  store i8 %t1835.i, ptr inttoptr (i64 1864693253810 to ptr), align 2
  %cmp1837.i = icmp eq i8 %29, 7
  %t1843.i = zext i1 %cmp1837.i to i8
  store i8 %t1843.i, ptr inttoptr (i64 1864693253811 to ptr), align 1
  %ld1845.i = load i8, ptr inttoptr (i64 1864693252560 to ptr), align 16
  %30 = and i8 %ld1845.i, 1
  store i8 %30, ptr inttoptr (i64 1864693252570 to ptr), align 2
  store i8 %30, ptr inttoptr (i64 1864693252571 to ptr), align 1
  %shr1873.i = lshr i8 %ld1845.i, 1
  %op1876.i = and i8 %shr1873.i, 1
  store i8 %op1876.i, ptr inttoptr (i64 1864693252572 to ptr), align 4
  store i8 %op1876.i, ptr inttoptr (i64 1864693252573 to ptr), align 1
  %shr1898.i = lshr i8 %ld1845.i, 2
  %op1901.i = and i8 %shr1898.i, 1
  store i8 %op1901.i, ptr inttoptr (i64 1864693252574 to ptr), align 2
  store i8 %op1901.i, ptr inttoptr (i64 1864693252575 to ptr), align 1
  %31 = lshr i8 %ld1845.i, 3
  %32 = and i8 %31, 1
  store i8 %32, ptr inttoptr (i64 1864693252576 to ptr), align 32
  store i8 %32, ptr inttoptr (i64 1864693252577 to ptr), align 1
  %ld1945.i = load i8, ptr inttoptr (i64 1864693252568 to ptr), align 8
  %ld1949.i = load i8, ptr inttoptr (i64 1864693252576 to ptr), align 32
  %33 = and i8 %ld1945.i, 1
  %op1954.i3144 = and i8 %33, %ld1949.i
  store i8 %op1954.i3144, ptr inttoptr (i64 1864693252578 to ptr), align 2
  store i8 %op1954.i3144, ptr inttoptr (i64 1864693252579 to ptr), align 1
  %ld1973.i = load i8, ptr inttoptr (i64 1864693252562 to ptr), align 2
  %ld1977.i = load i8, ptr inttoptr (i64 1864693252576 to ptr), align 32
  %34 = and i8 %ld1973.i, 1
  %op1982.i3145 = and i8 %34, %ld1977.i
  %t1985.i = zext nneg i8 %op1982.i3145 to i32
  store i32 %t1985.i, ptr inttoptr (i64 1864693252580 to ptr), align 4
  store i32 %t1985.i, ptr inttoptr (i64 1864693252584 to ptr), align 8
  %ld2001.i = load i8, ptr inttoptr (i64 1864693252564 to ptr), align 4
  %ld2005.i = load i8, ptr inttoptr (i64 1864693252576 to ptr), align 32
  %35 = and i8 %ld2001.i, 1
  %op2010.i3146 = and i8 %35, %ld2005.i
  %t2013.i = zext nneg i8 %op2010.i3146 to i32
  store i32 %t2013.i, ptr inttoptr (i64 1864693252588 to ptr), align 4
  store i32 %t2013.i, ptr inttoptr (i64 1864693252592 to ptr), align 16
  %ld2029.i = load i8, ptr inttoptr (i64 1864693252566 to ptr), align 2
  %ld2033.i = load i8, ptr inttoptr (i64 1864693252576 to ptr), align 32
  %36 = and i8 %ld2029.i, 1
  %op2038.i3147 = and i8 %36, %ld2033.i
  store i8 %op2038.i3147, ptr inttoptr (i64 1864693252596 to ptr), align 4
  store i8 %op2038.i3147, ptr inttoptr (i64 1864693252597 to ptr), align 1
  %ld2057.i = load i8, ptr inttoptr (i64 1864693252570 to ptr), align 2
  %37 = and i8 %ld2057.i, 1
  %ld2061.i = load i8, ptr inttoptr (i64 1864693252572 to ptr), align 4
  %38 = shl i8 %ld2061.i, 1
  %39 = and i8 %38, 2
  %op2072.i3148 = or disjoint i8 %39, %37
  %ld2075.i = load i8, ptr inttoptr (i64 1864693252574 to ptr), align 2
  %40 = shl i8 %ld2075.i, 2
  %41 = and i8 %40, 4
  %op2086.i3149 = or disjoint i8 %op2072.i3148, %41
  store i8 %op2086.i3149, ptr inttoptr (i64 1864693252598 to ptr), align 2
  store i8 %op2086.i3149, ptr inttoptr (i64 1864693252599 to ptr), align 1
  %ld2108.i = load i8, ptr inttoptr (i64 1864693252576 to ptr), align 32
  %42 = and i8 %ld2108.i, 1
  %cmp2114.i.not = icmp eq i8 %42, 0
  br i1 %cmp2114.i.not, label %t_else2118.i, label %t_end2119.i

t_else2118.i:                                     ; preds = %ifend1317.i
  %ld2121.i = load i8, ptr inttoptr (i64 1864693252598 to ptr), align 2
  %43 = and i8 %ld2121.i, 7
  %m2123.i = zext nneg i8 %43 to i64
  br label %t_end2119.i

t_end2119.i:                                      ; preds = %ifend1317.i, %t_else2118.i
  %cnd2128.i = phi i64 [ %m2123.i, %t_else2118.i ], [ 8, %ifend1317.i ]
  %cmp2130.i = icmp eq i64 %cnd2128.i, 0
  %t2136.i = zext i1 %cmp2130.i to i8
  store i8 %t2136.i, ptr inttoptr (i64 1864693252600 to ptr), align 8
  store i8 %t2136.i, ptr inttoptr (i64 1864693252601 to ptr), align 1
  %cmp2143.i = icmp eq i64 %cnd2128.i, 1
  %t2149.i = zext i1 %cmp2143.i to i8
  store i8 %t2149.i, ptr inttoptr (i64 1864693252602 to ptr), align 2
  store i8 %t2149.i, ptr inttoptr (i64 1864693252603 to ptr), align 1
  %cmp2156.i = icmp eq i64 %cnd2128.i, 2
  %t2162.i = zext i1 %cmp2156.i to i8
  store i8 %t2162.i, ptr inttoptr (i64 1864693252604 to ptr), align 4
  store i8 %t2162.i, ptr inttoptr (i64 1864693252605 to ptr), align 1
  %cmp2169.i = icmp eq i64 %cnd2128.i, 3
  %t2175.i = zext i1 %cmp2169.i to i8
  store i8 %t2175.i, ptr inttoptr (i64 1864693252606 to ptr), align 2
  store i8 %t2175.i, ptr inttoptr (i64 1864693252607 to ptr), align 1
  %cmp2182.i = icmp eq i64 %cnd2128.i, 4
  %t2188.i = zext i1 %cmp2182.i to i8
  store i8 %t2188.i, ptr inttoptr (i64 1864693252608 to ptr), align 512
  store i8 %t2188.i, ptr inttoptr (i64 1864693252609 to ptr), align 1
  %cmp2195.i = icmp eq i64 %cnd2128.i, 5
  %t2201.i = zext i1 %cmp2195.i to i8
  store i8 %t2201.i, ptr inttoptr (i64 1864693252610 to ptr), align 2
  store i8 %t2201.i, ptr inttoptr (i64 1864693252611 to ptr), align 1
  %cmp2208.i = icmp eq i64 %cnd2128.i, 6
  %t2214.i = zext i1 %cmp2208.i to i8
  store i8 %t2214.i, ptr inttoptr (i64 1864693252612 to ptr), align 4
  store i8 %t2214.i, ptr inttoptr (i64 1864693252613 to ptr), align 1
  %cmp2221.i = icmp eq i64 %cnd2128.i, 7
  %t2227.i = zext i1 %cmp2221.i to i8
  store i8 %t2227.i, ptr inttoptr (i64 1864693252614 to ptr), align 2
  store i8 %t2227.i, ptr inttoptr (i64 1864693252615 to ptr), align 1
  %ld2234.i = load i32, ptr inttoptr (i64 1864693252500 to ptr), align 4
  %44 = lshr i32 %ld2234.i, 29
  %45 = trunc nuw nsw i32 %44 to i8
  %t2242.i = and i8 %45, 3
  store i8 %t2242.i, ptr inttoptr (i64 1864693252616 to ptr), align 8
  store i8 %t2242.i, ptr inttoptr (i64 1864693252617 to ptr), align 1
  %ld2258.i = load i8, ptr inttoptr (i64 1864693252616 to ptr), align 8
  %46 = and i8 %ld2258.i, 3
  %cmp2266.i = icmp eq i8 %46, 0
  %t2272.i = zext i1 %cmp2266.i to i8
  store i8 %t2272.i, ptr inttoptr (i64 1864693252618 to ptr), align 2
  store i8 %t2272.i, ptr inttoptr (i64 1864693252619 to ptr), align 1
  %cmp2281.i = icmp eq i8 %46, 1
  %t2287.i = zext i1 %cmp2281.i to i8
  store i8 %t2287.i, ptr inttoptr (i64 1864693252620 to ptr), align 4
  store i8 %t2287.i, ptr inttoptr (i64 1864693252621 to ptr), align 1
  %cmp2296.i = icmp eq i8 %46, 2
  %t2302.i = zext i1 %cmp2296.i to i8
  store i8 %t2302.i, ptr inttoptr (i64 1864693252622 to ptr), align 2
  store i8 %t2302.i, ptr inttoptr (i64 1864693252623 to ptr), align 1
  %cmp2311.i = icmp eq i8 %46, 3
  %t2317.i = zext i1 %cmp2311.i to i8
  store i8 %t2317.i, ptr inttoptr (i64 1864693252624 to ptr), align 16
  store i8 %t2317.i, ptr inttoptr (i64 1864693252625 to ptr), align 1
  %ld2324.i = load i8, ptr inttoptr (i64 1864693252624 to ptr), align 16
  %47 = and i8 %ld2324.i, 1
  %48 = xor i8 %47, 1
  store i8 %48, ptr inttoptr (i64 1864693252626 to ptr), align 2
  store i8 %48, ptr inttoptr (i64 1864693252627 to ptr), align 1
  %ld2347.i = load i8, ptr inttoptr (i64 1864693252626 to ptr), align 2
  %49 = and i8 %ld2347.i, 1
  %cmp2353.i.not = icmp eq i8 %49, 0
  br i1 %cmp2353.i.not, label %t_else2357.i, label %t_end2358.i

t_else2357.i:                                     ; preds = %t_end2119.i
  %ld2360.i = load i8, ptr inttoptr (i64 1864693252548 to ptr), align 4
  %50 = and i8 %ld2360.i, 7
  %m2362.i = zext nneg i8 %50 to i64
  br label %t_end2358.i

t_end2358.i:                                      ; preds = %t_end2119.i, %t_else2357.i
  %cnd2367.i = phi i64 [ %m2362.i, %t_else2357.i ], [ 8, %t_end2119.i ]
  %cmp2369.i = icmp eq i64 %cnd2367.i, 0
  %t2375.i = zext i1 %cmp2369.i to i8
  store i8 %t2375.i, ptr inttoptr (i64 1864693252628 to ptr), align 4
  store i8 %t2375.i, ptr inttoptr (i64 1864693252629 to ptr), align 1
  %cmp2382.i = icmp eq i64 %cnd2367.i, 1
  %t2388.i = zext i1 %cmp2382.i to i8
  store i8 %t2388.i, ptr inttoptr (i64 1864693252630 to ptr), align 2
  store i8 %t2388.i, ptr inttoptr (i64 1864693252631 to ptr), align 1
  %cmp2395.i = icmp eq i64 %cnd2367.i, 2
  %t2401.i = zext i1 %cmp2395.i to i8
  store i8 %t2401.i, ptr inttoptr (i64 1864693252632 to ptr), align 8
  store i8 %t2401.i, ptr inttoptr (i64 1864693252633 to ptr), align 1
  %cmp2408.i = icmp eq i64 %cnd2367.i, 3
  %t2414.i = zext i1 %cmp2408.i to i8
  store i8 %t2414.i, ptr inttoptr (i64 1864693252634 to ptr), align 2
  store i8 %t2414.i, ptr inttoptr (i64 1864693252635 to ptr), align 1
  %cmp2421.i = icmp eq i64 %cnd2367.i, 4
  %t2427.i = zext i1 %cmp2421.i to i8
  store i8 %t2427.i, ptr inttoptr (i64 1864693252636 to ptr), align 4
  store i8 %t2427.i, ptr inttoptr (i64 1864693252637 to ptr), align 1
  %cmp2434.i = icmp eq i64 %cnd2367.i, 5
  %t2440.i = zext i1 %cmp2434.i to i8
  store i8 %t2440.i, ptr inttoptr (i64 1864693252638 to ptr), align 2
  store i8 %t2440.i, ptr inttoptr (i64 1864693252639 to ptr), align 1
  %cmp2447.i = icmp eq i64 %cnd2367.i, 6
  %t2453.i = zext i1 %cmp2447.i to i8
  store i8 %t2453.i, ptr inttoptr (i64 1864693252640 to ptr), align 32
  store i8 %t2453.i, ptr inttoptr (i64 1864693252641 to ptr), align 1
  %cmp2460.i = icmp eq i64 %cnd2367.i, 7
  %t2466.i = zext i1 %cmp2460.i to i8
  store i8 %t2466.i, ptr inttoptr (i64 1864693252642 to ptr), align 2
  store i8 %t2466.i, ptr inttoptr (i64 1864693252643 to ptr), align 1
  %ld2473.i = load i8, ptr inttoptr (i64 1864693252628 to ptr), align 4
  %ld2477.i = load i8, ptr inttoptr (i64 1864693252630 to ptr), align 2
  %51 = or i8 %ld2477.i, %ld2473.i
  %ld2485.i = load i8, ptr inttoptr (i64 1864693252632 to ptr), align 8
  %op2482.i31503152 = or i8 %51, %ld2485.i
  %op2490.i3151 = and i8 %op2482.i31503152, 1
  store i8 %op2490.i3151, ptr inttoptr (i64 1864693252644 to ptr), align 4
  store i8 %op2490.i3151, ptr inttoptr (i64 1864693252645 to ptr), align 1
  %ld2509.i = load i8, ptr inttoptr (i64 1864693252634 to ptr), align 2
  %ld2513.i = load i8, ptr inttoptr (i64 1864693252644 to ptr), align 4
  %52 = or i8 %ld2513.i, %ld2509.i
  %op2518.i3153 = and i8 %52, 1
  store i8 %op2518.i3153, ptr inttoptr (i64 1864693252646 to ptr), align 2
  store i8 %op2518.i3153, ptr inttoptr (i64 1864693252647 to ptr), align 1
  %ld2537.i = load i8, ptr inttoptr (i64 1864693252622 to ptr), align 2
  %ld2541.i = load i8, ptr inttoptr (i64 1864693252624 to ptr), align 16
  %53 = or i8 %ld2541.i, %ld2537.i
  %ld2549.i = load i8, ptr inttoptr (i64 1864693252620 to ptr), align 4
  %op2546.i31543156 = or i8 %53, %ld2549.i
  %op2554.i3155 = and i8 %op2546.i31543156, 1
  store i8 %op2554.i3155, ptr inttoptr (i64 1864693252648 to ptr), align 8
  store i8 %op2554.i3155, ptr inttoptr (i64 1864693252649 to ptr), align 1
  %ld2573.i = load i8, ptr inttoptr (i64 1864693252618 to ptr), align 2
  %ld2577.i = load i8, ptr inttoptr (i64 1864693252648 to ptr), align 8
  %54 = or i8 %ld2577.i, %ld2573.i
  %op2582.i3157 = and i8 %54, 1
  store i8 %op2582.i3157, ptr inttoptr (i64 1864693252650 to ptr), align 2
  store i8 %op2582.i3157, ptr inttoptr (i64 1864693252651 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693252653 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252652 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693252657 to ptr), align 1
  %ld2616.i = load i8, ptr inttoptr (i64 1864693252650 to ptr), align 2
  %55 = and i8 %ld2616.i, 1
  %cmp2619.i.not = icmp eq i8 %55, 0
  br i1 %cmp2619.i.not, label %ifend2704.i, label %ifend2663.i

ifend2663.i:                                      ; preds = %t_end2358.i
  %ld2625.i = load i32, ptr inttoptr (i64 1864693253603 to ptr), align 1
  store i32 %ld2625.i, ptr inttoptr (i64 1864693252653 to ptr), align 1
  store i32 %ld2625.i, ptr inttoptr (i64 1864693252658 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252652 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252657 to ptr), align 1
  br label %ifend2704.i

ifend2704.i:                                      ; preds = %t_end2358.i, %ifend2663.i
  %ld2706.i = load i8, ptr inttoptr (i64 1864693252653 to ptr), align 1
  %56 = and i8 %ld2706.i, 7
  store i8 %56, ptr inttoptr (i64 1864693252662 to ptr), align 2
  store i8 %56, ptr inttoptr (i64 1864693252663 to ptr), align 1
  %ld2727.i = load i8, ptr inttoptr (i64 1864693252662 to ptr), align 2
  %57 = and i8 %ld2727.i, 1
  store i8 %57, ptr inttoptr (i64 1864693252664 to ptr), align 8
  store i8 %57, ptr inttoptr (i64 1864693252665 to ptr), align 1
  %shr2756.i = lshr i8 %ld2727.i, 1
  %op2759.i = and i8 %shr2756.i, 1
  store i8 %op2759.i, ptr inttoptr (i64 1864693252666 to ptr), align 2
  store i8 %op2759.i, ptr inttoptr (i64 1864693252667 to ptr), align 1
  %58 = lshr i8 %ld2727.i, 2
  %59 = and i8 %58, 1
  store i8 %59, ptr inttoptr (i64 1864693252668 to ptr), align 4
  store i8 %59, ptr inttoptr (i64 1864693252669 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253843 to ptr), align 1
  %ld2821.i = load i8, ptr inttoptr (i64 1864693252556 to ptr), align 4
  %ld2825.i = load i8, ptr inttoptr (i64 1864693252668 to ptr), align 4
  %60 = and i8 %ld2821.i, 1
  %op2830.i3158 = and i8 %60, %ld2825.i
  store i8 %op2830.i3158, ptr inttoptr (i64 1864693252670 to ptr), align 2
  store i8 %op2830.i3158, ptr inttoptr (i64 1864693252671 to ptr), align 1
  %ld2849.i = load i8, ptr inttoptr (i64 1864693252666 to ptr), align 2
  %ld2853.i = load i8, ptr inttoptr (i64 1864693252554 to ptr), align 2
  %61 = and i8 %ld2849.i, 1
  %op2858.i3159 = and i8 %61, %ld2853.i
  store i8 %op2858.i3159, ptr inttoptr (i64 1864693252672 to ptr), align 64
  store i8 %op2858.i3159, ptr inttoptr (i64 1864693252673 to ptr), align 1
  %ld2877.i = load i8, ptr inttoptr (i64 1864693252664 to ptr), align 8
  %ld2881.i = load i8, ptr inttoptr (i64 1864693252552 to ptr), align 8
  %62 = and i8 %ld2877.i, 1
  %op2886.i3160 = and i8 %62, %ld2881.i
  store i8 %op2886.i3160, ptr inttoptr (i64 1864693252674 to ptr), align 2
  store i8 %op2886.i3160, ptr inttoptr (i64 1864693252675 to ptr), align 1
  %ld2905.i = load i8, ptr inttoptr (i64 1864693252674 to ptr), align 2
  %ld2909.i = load i8, ptr inttoptr (i64 1864693252672 to ptr), align 64
  %63 = or i8 %ld2909.i, %ld2905.i
  %op2914.i3161 = and i8 %63, 1
  store i8 %op2914.i3161, ptr inttoptr (i64 1864693252676 to ptr), align 4
  store i8 %op2914.i3161, ptr inttoptr (i64 1864693252677 to ptr), align 1
  %ld2933.i = load i8, ptr inttoptr (i64 1864693252676 to ptr), align 4
  %ld2937.i = load i8, ptr inttoptr (i64 1864693252670 to ptr), align 2
  %64 = or i8 %ld2937.i, %ld2933.i
  %op2942.i3162 = and i8 %64, 1
  store i8 %op2942.i3162, ptr inttoptr (i64 1864693252678 to ptr), align 2
  store i8 %op2942.i3162, ptr inttoptr (i64 1864693252679 to ptr), align 1
  %ld2961.i = load i8, ptr inttoptr (i64 1864693252678 to ptr), align 2
  %65 = and i8 %ld2961.i, 1
  %66 = xor i8 %65, 1
  store i8 %66, ptr inttoptr (i64 1864693252680 to ptr), align 8
  store i8 %66, ptr inttoptr (i64 1864693252681 to ptr), align 1
  %ld2983.i = load i8, ptr inttoptr (i64 1864693252558 to ptr), align 2
  %67 = and i8 %ld2983.i, 1
  %cmp2989.i = icmp eq i8 %67, 0
  %.val = load i8, ptr inttoptr (i64 1864693252678 to ptr), align 2
  %.val3317 = load i8, ptr inttoptr (i64 1864693252680 to ptr), align 8
  %cnd3005.i.in.in = select i1 %cmp2989.i, i8 %.val, i8 %.val3317
  %cnd3005.i.in = and i8 %cnd3005.i.in.in, 1
  store i8 %cnd3005.i.in, ptr inttoptr (i64 1864693252682 to ptr), align 2
  store i8 %cnd3005.i.in, ptr inttoptr (i64 1864693252683 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252685 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252684 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693252686 to ptr), align 2
  %ld3033.i = load i8, ptr inttoptr (i64 1864693252622 to ptr), align 2
  %68 = and i8 %ld3033.i, 1
  %cmp3036.i.not = icmp eq i8 %68, 0
  br i1 %cmp3036.i.not, label %ifend3121.i, label %ifend3080.i

ifend3080.i:                                      ; preds = %ifend2704.i
  %ld3042.i = load i8, ptr inttoptr (i64 1864693252682 to ptr), align 2
  %69 = and i8 %ld3042.i, 1
  store i8 %69, ptr inttoptr (i64 1864693252685 to ptr), align 1
  store i8 %69, ptr inttoptr (i64 1864693252687 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252684 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252686 to ptr), align 2
  br label %ifend3121.i

ifend3121.i:                                      ; preds = %ifend2704.i, %ifend3080.i
  %ld3123.i = load i8, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %70 = and i8 %ld3123.i, 1
  store i8 %70, ptr inttoptr (i64 1864693252688 to ptr), align 16
  store i8 %70, ptr inttoptr (i64 1864693252689 to ptr), align 1
  %ld3143.i = load i32, ptr inttoptr (i64 1864693252653 to ptr), align 1
  store i32 %ld3143.i, ptr inttoptr (i64 1864693252690 to ptr), align 2
  store i32 %ld3143.i, ptr inttoptr (i64 1864693252694 to ptr), align 2
  %ld3163.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  store i32 %ld3163.i, ptr inttoptr (i64 1864693252698 to ptr), align 2
  store i32 %ld3163.i, ptr inttoptr (i64 1864693252702 to ptr), align 2
  %ld3183.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  store i32 %ld3183.i, ptr inttoptr (i64 1864693252706 to ptr), align 2
  store i32 %ld3183.i, ptr inttoptr (i64 1864693252710 to ptr), align 2
  %ld3203.i = load i32, ptr inttoptr (i64 1864693252706 to ptr), align 2
  %t3208.i = trunc i32 %ld3203.i to i8
  store i8 %t3208.i, ptr inttoptr (i64 1864693252714 to ptr), align 2
  store i8 %t3208.i, ptr inttoptr (i64 1864693252715 to ptr), align 1
  %ld3224.i = load i32, ptr inttoptr (i64 1864693252706 to ptr), align 2
  %71 = lshr i32 %ld3224.i, 8
  %t3234.i = trunc i32 %71 to i8
  store i8 %t3234.i, ptr inttoptr (i64 1864693252716 to ptr), align 4
  store i8 %t3234.i, ptr inttoptr (i64 1864693252717 to ptr), align 1
  %ld3250.i = load i32, ptr inttoptr (i64 1864693252706 to ptr), align 2
  %72 = lshr i32 %ld3250.i, 16
  %t3260.i = trunc i32 %72 to i8
  store i8 %t3260.i, ptr inttoptr (i64 1864693252718 to ptr), align 2
  store i8 %t3260.i, ptr inttoptr (i64 1864693252719 to ptr), align 1
  %ld3276.i = load i32, ptr inttoptr (i64 1864693252706 to ptr), align 2
  %73 = lshr i32 %ld3276.i, 24
  %t3286.i = trunc nuw i32 %73 to i8
  store i8 %t3286.i, ptr inttoptr (i64 1864693252720 to ptr), align 16
  store i8 %t3286.i, ptr inttoptr (i64 1864693252721 to ptr), align 1
  %ld3302.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  store i32 %ld3302.i, ptr inttoptr (i64 1864693252722 to ptr), align 2
  store i32 %ld3302.i, ptr inttoptr (i64 1864693252726 to ptr), align 2
  %ld3322.i = load i32, ptr inttoptr (i64 1864693252722 to ptr), align 2
  %t3327.i = trunc i32 %ld3322.i to i8
  store i8 %t3327.i, ptr inttoptr (i64 1864693252730 to ptr), align 2
  store i8 %t3327.i, ptr inttoptr (i64 1864693252731 to ptr), align 1
  %ld3343.i = load i32, ptr inttoptr (i64 1864693252722 to ptr), align 2
  %74 = lshr i32 %ld3343.i, 8
  %t3353.i = trunc i32 %74 to i8
  store i8 %t3353.i, ptr inttoptr (i64 1864693252732 to ptr), align 4
  store i8 %t3353.i, ptr inttoptr (i64 1864693252733 to ptr), align 1
  %ld3369.i = load i32, ptr inttoptr (i64 1864693252722 to ptr), align 2
  %75 = lshr i32 %ld3369.i, 16
  %t3379.i = trunc i32 %75 to i8
  store i8 %t3379.i, ptr inttoptr (i64 1864693252734 to ptr), align 2
  store i8 %t3379.i, ptr inttoptr (i64 1864693252735 to ptr), align 1
  %ld3395.i = load i32, ptr inttoptr (i64 1864693252722 to ptr), align 2
  %76 = lshr i32 %ld3395.i, 24
  %t3405.i = trunc nuw i32 %76 to i8
  store i8 %t3405.i, ptr inttoptr (i64 1864693252736 to ptr), align 128
  store i8 %t3405.i, ptr inttoptr (i64 1864693252737 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253835 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253834 to ptr), align 2
  %ld3431.i = load i8, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %77 = and i8 %ld3431.i, 1
  %cmp3435.i.not = icmp eq i8 %77, 0
  br i1 %cmp3435.i.not, label %ifend3486.i, label %ifend3464.i

ifend3464.i:                                      ; preds = %ifend3121.i
  store i8 0, ptr inttoptr (i64 1864693253835 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253834 to ptr), align 2
  br label %ifend3486.i

ifend3486.i:                                      ; preds = %ifend3121.i, %ifend3464.i
  %ld3488.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %78 = xor i32 %ld3488.i, -1
  store i32 %78, ptr inttoptr (i64 1864693252738 to ptr), align 2
  store i32 %78, ptr inttoptr (i64 1864693252742 to ptr), align 2
  %ld3510.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %79 = xor i32 %ld3510.i, -1
  store i32 %79, ptr inttoptr (i64 1864693252746 to ptr), align 2
  store i32 %79, ptr inttoptr (i64 1864693252750 to ptr), align 2
  store i32 0, ptr inttoptr (i64 1864693252755 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252754 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252759 to ptr), align 1
  %ld3547.i = load i8, ptr inttoptr (i64 1864693252650 to ptr), align 2
  %80 = and i8 %ld3547.i, 1
  %cmp3550.i.not = icmp eq i8 %80, 0
  br i1 %cmp3550.i.not, label %ifend3635.i, label %ifend3594.i

ifend3594.i:                                      ; preds = %ifend3486.i
  %ld3556.i = load i32, ptr inttoptr (i64 1864693253595 to ptr), align 1
  store i32 %ld3556.i, ptr inttoptr (i64 1864693252755 to ptr), align 1
  store i32 %ld3556.i, ptr inttoptr (i64 1864693252760 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1864693252754 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252759 to ptr), align 1
  br label %ifend3635.i

ifend3635.i:                                      ; preds = %ifend3486.i, %ifend3594.i
  %ld3637.i = load i8, ptr inttoptr (i64 1864693252512 to ptr), align 32
  %81 = and i8 %ld3637.i, 1
  %cmp3643.i = icmp eq i8 %81, 0
  br i1 %cmp3643.i, label %t_then3646.i, label %t_else3647.i

t_then3646.i:                                     ; preds = %ifend3635.i
  %ld3650.i = load i32, ptr inttoptr (i64 1864693252755 to ptr), align 1
  br label %t_end3648.i

t_else3647.i:                                     ; preds = %ifend3635.i
  %ld3654.i = load i16, ptr inttoptr (i64 1864693252508 to ptr), align 4
  %82 = zext i16 %ld3654.i to i32
  br label %t_end3648.i

t_end3648.i:                                      ; preds = %t_else3647.i, %t_then3646.i
  %cnd3659.i = phi i32 [ %ld3650.i, %t_then3646.i ], [ %82, %t_else3647.i ]
  store i32 %cnd3659.i, ptr inttoptr (i64 1864693252770 to ptr), align 2
  store i32 %cnd3659.i, ptr inttoptr (i64 1864693252774 to ptr), align 2
  %ld3677.i = load i32, ptr inttoptr (i64 1864693252770 to ptr), align 2
  store i32 %ld3677.i, ptr inttoptr (i64 1864693252778 to ptr), align 2
  store i32 %ld3677.i, ptr inttoptr (i64 1864693252782 to ptr), align 2
  %ld3697.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  store i32 %ld3697.i, ptr inttoptr (i64 1864693252786 to ptr), align 2
  store i32 %ld3697.i, ptr inttoptr (i64 1864693252790 to ptr), align 2
  %ld3717.i = load i32, ptr inttoptr (i64 1864693252698 to ptr), align 2
  %ld3721.i = load i32, ptr inttoptr (i64 1864693252786 to ptr), align 2
  %cmp3728.i = icmp slt i32 %ld3717.i, %ld3721.i
  %t3731.i = zext i1 %cmp3728.i to i8
  store i8 %t3731.i, ptr inttoptr (i64 1864693252794 to ptr), align 2
  store i8 %t3731.i, ptr inttoptr (i64 1864693252795 to ptr), align 1
  %ld3747.i = load i32, ptr inttoptr (i64 1864693252698 to ptr), align 2
  %ld3751.i = load i32, ptr inttoptr (i64 1864693252786 to ptr), align 2
  %cmp3754.i = icmp ult i32 %ld3747.i, %ld3751.i
  %t3757.i = zext i1 %cmp3754.i to i8
  store i8 %t3757.i, ptr inttoptr (i64 1864693252796 to ptr), align 4
  store i8 %t3757.i, ptr inttoptr (i64 1864693252797 to ptr), align 1
  %ld3773.i = load i32, ptr inttoptr (i64 1864693252698 to ptr), align 2
  %ld3777.i = load i32, ptr inttoptr (i64 1864693252786 to ptr), align 2
  %cmp3782.i = icmp eq i32 %ld3773.i, %ld3777.i
  %t3785.i = zext i1 %cmp3782.i to i8
  store i8 %t3785.i, ptr inttoptr (i64 1864693252798 to ptr), align 2
  store i8 %t3785.i, ptr inttoptr (i64 1864693252799 to ptr), align 1
  %ld3801.i = load i8, ptr inttoptr (i64 1864693252798 to ptr), align 2
  %83 = and i8 %ld3801.i, 1
  %ld3805.i = load i8, ptr inttoptr (i64 1864693252796 to ptr), align 4
  %84 = shl i8 %ld3805.i, 1
  %85 = and i8 %84, 2
  %op3816.i3163 = or disjoint i8 %85, %83
  %ld3819.i = load i8, ptr inttoptr (i64 1864693252794 to ptr), align 2
  %86 = shl i8 %ld3819.i, 2
  %87 = and i8 %86, 4
  %op3830.i3164 = or disjoint i8 %op3816.i3163, %87
  store i8 %op3830.i3164, ptr inttoptr (i64 1864693252800 to ptr), align 64
  store i8 %op3830.i3164, ptr inttoptr (i64 1864693252801 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253332 to ptr), align 4
  %ld3862.i = load i8, ptr inttoptr (i64 1864693252596 to ptr), align 4
  %88 = and i8 %ld3862.i, 1
  %cmp3865.i.not = icmp eq i8 %88, 0
  br i1 %cmp3865.i.not, label %ifend3950.i, label %ifend3909.i

ifend3909.i:                                      ; preds = %t_end3648.i
  %ld3871.i = load i8, ptr inttoptr (i64 1864693252800 to ptr), align 64
  %89 = and i8 %ld3871.i, 15
  %t3877.i = zext nneg i8 %89 to i32
  store i32 %t3877.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %t3877.i, ptr inttoptr (i64 1864693253333 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253332 to ptr), align 4
  br label %ifend3950.i

ifend3950.i:                                      ; preds = %t_end3648.i, %ifend3909.i
  %vid1187.i.0 = phi i32 [ %t3877.i, %ifend3909.i ], [ 0, %t_end3648.i ]
  %component_id_id1187.i.0 = phi i64 [ 121, %ifend3909.i ], [ 0, %t_end3648.i ]
  %component_top_id_id1187.i.0 = phi i64 [ 26917494862676192, %ifend3909.i ], [ 0, %t_end3648.i ]
  %ld3952.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  store i32 %ld3952.i, ptr inttoptr (i64 1864693252802 to ptr), align 2
  store i32 %ld3952.i, ptr inttoptr (i64 1864693252806 to ptr), align 2
  %ld3972.i = load i32, ptr inttoptr (i64 1864693252802 to ptr), align 2
  %90 = xor i32 %ld3972.i, -1
  store i32 %90, ptr inttoptr (i64 1864693252810 to ptr), align 2
  store i32 %90, ptr inttoptr (i64 1864693252814 to ptr), align 2
  %ld3994.i = load i32, ptr inttoptr (i64 1864693252810 to ptr), align 2
  store i32 %ld3994.i, ptr inttoptr (i64 1864693252818 to ptr), align 2
  store i32 %ld3994.i, ptr inttoptr (i64 1864693252822 to ptr), align 2
  %ld4014.i = load i32, ptr inttoptr (i64 1864693252818 to ptr), align 2
  %t4019.i = trunc i32 %ld4014.i to i8
  store i8 %t4019.i, ptr inttoptr (i64 1864693252826 to ptr), align 2
  store i8 %t4019.i, ptr inttoptr (i64 1864693252827 to ptr), align 1
  %ld4035.i = load i32, ptr inttoptr (i64 1864693252818 to ptr), align 2
  %91 = lshr i32 %ld4035.i, 8
  %t4045.i = trunc i32 %91 to i8
  store i8 %t4045.i, ptr inttoptr (i64 1864693252828 to ptr), align 4
  store i8 %t4045.i, ptr inttoptr (i64 1864693252829 to ptr), align 1
  %ld4061.i = load i32, ptr inttoptr (i64 1864693252818 to ptr), align 2
  %92 = lshr i32 %ld4061.i, 16
  %t4071.i = trunc i32 %92 to i8
  store i8 %t4071.i, ptr inttoptr (i64 1864693252830 to ptr), align 2
  store i8 %t4071.i, ptr inttoptr (i64 1864693252831 to ptr), align 1
  %ld4087.i = load i32, ptr inttoptr (i64 1864693252818 to ptr), align 2
  %93 = lshr i32 %ld4087.i, 24
  %t4097.i = trunc nuw i32 %93 to i8
  store i8 %t4097.i, ptr inttoptr (i64 1864693252832 to ptr), align 32
  store i8 %t4097.i, ptr inttoptr (i64 1864693252833 to ptr), align 1
  %ld4113.i = load i8, ptr inttoptr (i64 1864693252404 to ptr), align 4
  %ld4120.i = load i8, ptr inttoptr (i64 1864693252832 to ptr), align 32
  %ld4127.i = load i8, ptr inttoptr (i64 1864693252352 to ptr), align 256
  %94 = and i8 %ld4127.i, 1
  %m4129.i = zext nneg i8 %94 to i64
  %z4135.i = zext i8 %ld4113.i to i64
  %z4142.i = zext i8 %ld4120.i to i64
  %op4139.i = add nuw nsw i64 %z4142.i, %z4135.i
  %op4146.i = add nuw nsw i64 %op4139.i, %m4129.i
  %t4161.i = trunc i64 %op4146.i to i8
  store i8 %t4161.i, ptr inttoptr (i64 1864693252834 to ptr), align 2
  store i8 %t4161.i, ptr inttoptr (i64 1864693252835 to ptr), align 1
  %shr4173.i = lshr i64 %op4146.i, 8
  %t4183.i = trunc nuw nsw i64 %shr4173.i to i8
  store i8 %t4183.i, ptr inttoptr (i64 1864693252836 to ptr), align 4
  store i8 %t4183.i, ptr inttoptr (i64 1864693252837 to ptr), align 1
  %ld4192.i = load i8, ptr inttoptr (i64 1864693252834 to ptr), align 2
  %z4193.i = zext i8 %ld4192.i to i16
  %ld4196.i = load i8, ptr inttoptr (i64 1864693252836 to ptr), align 4
  %95 = and i8 %ld4196.i, 1
  %m4198.i = zext nneg i8 %95 to i16
  %shl4200.i = shl nuw nsw i16 %m4198.i, 8
  %op4204.i = or disjoint i16 %shl4200.i, %z4193.i
  store i16 %op4204.i, ptr inttoptr (i64 1864693252838 to ptr), align 2
  store i16 %op4204.i, ptr inttoptr (i64 1864693252840 to ptr), align 8
  %ld4223.i = load i8, ptr inttoptr (i64 1864693252404 to ptr), align 4
  %ld4230.i = load i8, ptr inttoptr (i64 1864693252832 to ptr), align 32
  %ld4237.i = load i8, ptr inttoptr (i64 1864693252354 to ptr), align 2
  %96 = and i8 %ld4237.i, 1
  %m4239.i = zext nneg i8 %96 to i64
  %z4245.i = zext i8 %ld4223.i to i64
  %z4252.i = zext i8 %ld4230.i to i64
  %op4249.i = add nuw nsw i64 %z4252.i, %z4245.i
  %op4256.i = add nuw nsw i64 %op4249.i, %m4239.i
  %t4271.i = trunc i64 %op4256.i to i8
  store i8 %t4271.i, ptr inttoptr (i64 1864693252842 to ptr), align 2
  store i8 %t4271.i, ptr inttoptr (i64 1864693252843 to ptr), align 1
  %shr4283.i = lshr i64 %op4256.i, 8
  %t4293.i = trunc nuw nsw i64 %shr4283.i to i8
  store i8 %t4293.i, ptr inttoptr (i64 1864693252844 to ptr), align 4
  store i8 %t4293.i, ptr inttoptr (i64 1864693252845 to ptr), align 1
  %ld4302.i = load i8, ptr inttoptr (i64 1864693252842 to ptr), align 2
  %z4303.i = zext i8 %ld4302.i to i16
  %ld4306.i = load i8, ptr inttoptr (i64 1864693252844 to ptr), align 4
  %97 = and i8 %ld4306.i, 1
  %m4308.i = zext nneg i8 %97 to i16
  %shl4310.i = shl nuw nsw i16 %m4308.i, 8
  %op4314.i = or disjoint i16 %shl4310.i, %z4303.i
  store i16 %op4314.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i16 %op4314.i, ptr inttoptr (i64 1864693252848 to ptr), align 16
  %ld4333.i = load i8, ptr inttoptr (i64 1864693252402 to ptr), align 2
  %ld4340.i = load i8, ptr inttoptr (i64 1864693252830 to ptr), align 2
  %ld4347.i = load i8, ptr inttoptr (i64 1864693252356 to ptr), align 4
  %98 = and i8 %ld4347.i, 1
  %m4349.i = zext nneg i8 %98 to i64
  %z4355.i = zext i8 %ld4333.i to i64
  %z4362.i = zext i8 %ld4340.i to i64
  %op4359.i = add nuw nsw i64 %z4362.i, %z4355.i
  %op4366.i = add nuw nsw i64 %op4359.i, %m4349.i
  %t4381.i = trunc i64 %op4366.i to i8
  store i8 %t4381.i, ptr inttoptr (i64 1864693252850 to ptr), align 2
  store i8 %t4381.i, ptr inttoptr (i64 1864693252851 to ptr), align 1
  %shr4393.i = lshr i64 %op4366.i, 8
  %t4403.i = trunc nuw nsw i64 %shr4393.i to i8
  store i8 %t4403.i, ptr inttoptr (i64 1864693252852 to ptr), align 4
  store i8 %t4403.i, ptr inttoptr (i64 1864693252853 to ptr), align 1
  %ld4412.i = load i8, ptr inttoptr (i64 1864693252850 to ptr), align 2
  %z4413.i = zext i8 %ld4412.i to i16
  %ld4416.i = load i8, ptr inttoptr (i64 1864693252852 to ptr), align 4
  %99 = and i8 %ld4416.i, 1
  %m4418.i = zext nneg i8 %99 to i16
  %shl4420.i = shl nuw nsw i16 %m4418.i, 8
  %op4424.i = or disjoint i16 %shl4420.i, %z4413.i
  store i16 %op4424.i, ptr inttoptr (i64 1864693252854 to ptr), align 2
  store i16 %op4424.i, ptr inttoptr (i64 1864693252856 to ptr), align 8
  %ld4443.i = load i8, ptr inttoptr (i64 1864693252402 to ptr), align 2
  %ld4450.i = load i8, ptr inttoptr (i64 1864693252830 to ptr), align 2
  %ld4457.i = load i8, ptr inttoptr (i64 1864693252358 to ptr), align 2
  %100 = and i8 %ld4457.i, 1
  %m4459.i = zext nneg i8 %100 to i64
  %z4465.i = zext i8 %ld4443.i to i64
  %z4472.i = zext i8 %ld4450.i to i64
  %op4469.i = add nuw nsw i64 %z4472.i, %z4465.i
  %op4476.i = add nuw nsw i64 %op4469.i, %m4459.i
  %t4491.i = trunc i64 %op4476.i to i8
  store i8 %t4491.i, ptr inttoptr (i64 1864693252858 to ptr), align 2
  store i8 %t4491.i, ptr inttoptr (i64 1864693252859 to ptr), align 1
  %shr4503.i = lshr i64 %op4476.i, 8
  %t4513.i = trunc nuw nsw i64 %shr4503.i to i8
  store i8 %t4513.i, ptr inttoptr (i64 1864693252860 to ptr), align 4
  store i8 %t4513.i, ptr inttoptr (i64 1864693252861 to ptr), align 1
  %ld4522.i = load i8, ptr inttoptr (i64 1864693252858 to ptr), align 2
  %z4523.i = zext i8 %ld4522.i to i16
  %ld4526.i = load i8, ptr inttoptr (i64 1864693252860 to ptr), align 4
  %101 = and i8 %ld4526.i, 1
  %m4528.i = zext nneg i8 %101 to i16
  %shl4530.i = shl nuw nsw i16 %m4528.i, 8
  %op4534.i = or disjoint i16 %shl4530.i, %z4523.i
  store i16 %op4534.i, ptr inttoptr (i64 1864693252862 to ptr), align 2
  store i16 %op4534.i, ptr inttoptr (i64 1864693252864 to ptr), align 256
  %ld4553.i = load i8, ptr inttoptr (i64 1864693252400 to ptr), align 16
  %ld4560.i = load i8, ptr inttoptr (i64 1864693252828 to ptr), align 4
  %ld4567.i = load i8, ptr inttoptr (i64 1864693252360 to ptr), align 8
  %102 = and i8 %ld4567.i, 1
  %m4569.i = zext nneg i8 %102 to i64
  %z4575.i = zext i8 %ld4553.i to i64
  %z4582.i = zext i8 %ld4560.i to i64
  %op4579.i = add nuw nsw i64 %z4582.i, %z4575.i
  %op4586.i = add nuw nsw i64 %op4579.i, %m4569.i
  %t4601.i = trunc i64 %op4586.i to i8
  store i8 %t4601.i, ptr inttoptr (i64 1864693252866 to ptr), align 2
  store i8 %t4601.i, ptr inttoptr (i64 1864693252867 to ptr), align 1
  %shr4613.i = lshr i64 %op4586.i, 8
  %t4623.i = trunc nuw nsw i64 %shr4613.i to i8
  store i8 %t4623.i, ptr inttoptr (i64 1864693252868 to ptr), align 4
  store i8 %t4623.i, ptr inttoptr (i64 1864693252869 to ptr), align 1
  %ld4632.i = load i8, ptr inttoptr (i64 1864693252866 to ptr), align 2
  %z4633.i = zext i8 %ld4632.i to i16
  %ld4636.i = load i8, ptr inttoptr (i64 1864693252868 to ptr), align 4
  %103 = and i8 %ld4636.i, 1
  %m4638.i = zext nneg i8 %103 to i16
  %shl4640.i = shl nuw nsw i16 %m4638.i, 8
  %op4644.i = or disjoint i16 %shl4640.i, %z4633.i
  store i16 %op4644.i, ptr inttoptr (i64 1864693252870 to ptr), align 2
  store i16 %op4644.i, ptr inttoptr (i64 1864693252872 to ptr), align 8
  %ld4663.i = load i8, ptr inttoptr (i64 1864693252400 to ptr), align 16
  %ld4670.i = load i8, ptr inttoptr (i64 1864693252828 to ptr), align 4
  %ld4677.i = load i8, ptr inttoptr (i64 1864693252362 to ptr), align 2
  %104 = and i8 %ld4677.i, 1
  %m4679.i = zext nneg i8 %104 to i64
  %z4685.i = zext i8 %ld4663.i to i64
  %z4692.i = zext i8 %ld4670.i to i64
  %op4689.i = add nuw nsw i64 %z4692.i, %z4685.i
  %op4696.i = add nuw nsw i64 %op4689.i, %m4679.i
  %t4711.i = trunc i64 %op4696.i to i8
  store i8 %t4711.i, ptr inttoptr (i64 1864693252874 to ptr), align 2
  store i8 %t4711.i, ptr inttoptr (i64 1864693252875 to ptr), align 1
  %shr4723.i = lshr i64 %op4696.i, 8
  %t4733.i = trunc nuw nsw i64 %shr4723.i to i8
  store i8 %t4733.i, ptr inttoptr (i64 1864693252876 to ptr), align 4
  store i8 %t4733.i, ptr inttoptr (i64 1864693252877 to ptr), align 1
  %ld4742.i = load i8, ptr inttoptr (i64 1864693252874 to ptr), align 2
  %z4743.i = zext i8 %ld4742.i to i16
  %ld4746.i = load i8, ptr inttoptr (i64 1864693252876 to ptr), align 4
  %105 = and i8 %ld4746.i, 1
  %m4748.i = zext nneg i8 %105 to i16
  %shl4750.i = shl nuw nsw i16 %m4748.i, 8
  %op4754.i = or disjoint i16 %shl4750.i, %z4743.i
  store i16 %op4754.i, ptr inttoptr (i64 1864693252878 to ptr), align 2
  store i16 %op4754.i, ptr inttoptr (i64 1864693252880 to ptr), align 16
  %ld4773.i = load i8, ptr inttoptr (i64 1864693252398 to ptr), align 2
  %ld4780.i = load i8, ptr inttoptr (i64 1864693252826 to ptr), align 2
  %ld4787.i = load i8, ptr inttoptr (i64 1864693252366 to ptr), align 2
  %106 = and i8 %ld4787.i, 1
  %m4789.i = zext nneg i8 %106 to i64
  %z4795.i = zext i8 %ld4773.i to i64
  %z4802.i = zext i8 %ld4780.i to i64
  %op4799.i = add nuw nsw i64 %z4802.i, %z4795.i
  %op4806.i = add nuw nsw i64 %op4799.i, %m4789.i
  %t4821.i = trunc i64 %op4806.i to i8
  store i8 %t4821.i, ptr inttoptr (i64 1864693252882 to ptr), align 2
  store i8 %t4821.i, ptr inttoptr (i64 1864693252883 to ptr), align 1
  %shr4833.i = lshr i64 %op4806.i, 8
  %t4843.i = trunc nuw nsw i64 %shr4833.i to i8
  store i8 %t4843.i, ptr inttoptr (i64 1864693252884 to ptr), align 4
  store i8 %t4843.i, ptr inttoptr (i64 1864693252885 to ptr), align 1
  %ld4852.i = load i8, ptr inttoptr (i64 1864693252882 to ptr), align 2
  %z4853.i = zext i8 %ld4852.i to i16
  %ld4856.i = load i8, ptr inttoptr (i64 1864693252884 to ptr), align 4
  %107 = and i8 %ld4856.i, 1
  %m4858.i = zext nneg i8 %107 to i16
  %shl4860.i = shl nuw nsw i16 %m4858.i, 8
  %op4864.i = or disjoint i16 %shl4860.i, %z4853.i
  store i16 %op4864.i, ptr inttoptr (i64 1864693252886 to ptr), align 2
  store i16 %op4864.i, ptr inttoptr (i64 1864693252888 to ptr), align 8
  %ld4883.i = load i8, ptr inttoptr (i64 1864693252398 to ptr), align 2
  %ld4890.i = load i8, ptr inttoptr (i64 1864693252826 to ptr), align 2
  %ld4897.i = load i8, ptr inttoptr (i64 1864693252364 to ptr), align 4
  %108 = and i8 %ld4897.i, 1
  %m4899.i = zext nneg i8 %108 to i64
  %z4905.i = zext i8 %ld4883.i to i64
  %z4912.i = zext i8 %ld4890.i to i64
  %op4909.i = add nuw nsw i64 %z4912.i, %z4905.i
  %op4916.i = add nuw nsw i64 %op4909.i, %m4899.i
  %t4931.i = trunc i64 %op4916.i to i8
  store i8 %t4931.i, ptr inttoptr (i64 1864693252890 to ptr), align 2
  store i8 %t4931.i, ptr inttoptr (i64 1864693252891 to ptr), align 1
  %shr4943.i = lshr i64 %op4916.i, 8
  %t4953.i = trunc nuw nsw i64 %shr4943.i to i8
  store i8 %t4953.i, ptr inttoptr (i64 1864693252892 to ptr), align 4
  store i8 %t4953.i, ptr inttoptr (i64 1864693252893 to ptr), align 1
  %ld4962.i = load i8, ptr inttoptr (i64 1864693252890 to ptr), align 2
  %z4963.i = zext i8 %ld4962.i to i16
  %ld4966.i = load i8, ptr inttoptr (i64 1864693252892 to ptr), align 4
  %109 = and i8 %ld4966.i, 1
  %m4968.i = zext nneg i8 %109 to i16
  %shl4970.i = shl nuw nsw i16 %m4968.i, 8
  %op4974.i = or disjoint i16 %shl4970.i, %z4963.i
  store i16 %op4974.i, ptr inttoptr (i64 1864693252894 to ptr), align 2
  store i16 %op4974.i, ptr inttoptr (i64 1864693252896 to ptr), align 32
  %ld4993.i = load i8, ptr inttoptr (i64 1864693252368 to ptr), align 16
  %110 = and i8 %ld4993.i, 1
  %cmp4999.i = icmp eq i8 %110, 0
  %.val3318 = load i16, ptr inttoptr (i64 1864693252886 to ptr), align 2
  %.val3319 = load i16, ptr inttoptr (i64 1864693252894 to ptr), align 2
  %cnd5015.i.in.in = select i1 %cmp4999.i, i16 %.val3318, i16 %.val3319
  %cnd5015.i.in = and i16 %cnd5015.i.in.in, 511
  store i16 %cnd5015.i.in, ptr inttoptr (i64 1864693252898 to ptr), align 2
  store i16 %cnd5015.i.in, ptr inttoptr (i64 1864693252900 to ptr), align 4
  %ld5033.i = load i16, ptr inttoptr (i64 1864693252898 to ptr), align 2
  %111 = lshr i16 %ld5033.i, 8
  %112 = trunc nuw i16 %111 to i8
  %t5041.i = and i8 %112, 1
  store i8 %t5041.i, ptr inttoptr (i64 1864693252902 to ptr), align 2
  store i8 %t5041.i, ptr inttoptr (i64 1864693252903 to ptr), align 1
  %ld5057.i = load i8, ptr inttoptr (i64 1864693252902 to ptr), align 2
  %113 = and i8 %ld5057.i, 1
  %cmp5063.i = icmp eq i8 %113, 0
  %.val3320 = load i16, ptr inttoptr (i64 1864693252870 to ptr), align 2
  %.val3321 = load i16, ptr inttoptr (i64 1864693252878 to ptr), align 2
  %cnd5079.i.in.in = select i1 %cmp5063.i, i16 %.val3320, i16 %.val3321
  %cnd5079.i.in = and i16 %cnd5079.i.in.in, 511
  store i16 %cnd5079.i.in, ptr inttoptr (i64 1864693252904 to ptr), align 8
  store i16 %cnd5079.i.in, ptr inttoptr (i64 1864693252906 to ptr), align 2
  %ld5097.i = load i16, ptr inttoptr (i64 1864693252904 to ptr), align 8
  %t5104.i = trunc i16 %ld5097.i to i8
  store i8 %t5104.i, ptr inttoptr (i64 1864693252908 to ptr), align 4
  store i8 %t5104.i, ptr inttoptr (i64 1864693252909 to ptr), align 1
  %ld5120.i = load i16, ptr inttoptr (i64 1864693252904 to ptr), align 8
  %114 = lshr i16 %ld5120.i, 8
  %115 = trunc nuw i16 %114 to i8
  %t5128.i = and i8 %115, 1
  store i8 %t5128.i, ptr inttoptr (i64 1864693252910 to ptr), align 2
  store i8 %t5128.i, ptr inttoptr (i64 1864693252911 to ptr), align 1
  %ld5144.i = load i8, ptr inttoptr (i64 1864693252910 to ptr), align 2
  %116 = and i8 %ld5144.i, 1
  %cmp5150.i = icmp eq i8 %116, 0
  %.val3322 = load i16, ptr inttoptr (i64 1864693252862 to ptr), align 2
  %.val3323 = load i16, ptr inttoptr (i64 1864693252854 to ptr), align 2
  %cnd5166.i.in.in = select i1 %cmp5150.i, i16 %.val3322, i16 %.val3323
  %cnd5166.i.in = and i16 %cnd5166.i.in.in, 511
  store i16 %cnd5166.i.in, ptr inttoptr (i64 1864693252912 to ptr), align 16
  store i16 %cnd5166.i.in, ptr inttoptr (i64 1864693252914 to ptr), align 2
  %ld5184.i = load i16, ptr inttoptr (i64 1864693252912 to ptr), align 16
  %t5191.i = trunc i16 %ld5184.i to i8
  store i8 %t5191.i, ptr inttoptr (i64 1864693252916 to ptr), align 4
  store i8 %t5191.i, ptr inttoptr (i64 1864693252917 to ptr), align 1
  %ld5207.i = load i16, ptr inttoptr (i64 1864693252912 to ptr), align 16
  %117 = lshr i16 %ld5207.i, 8
  %118 = trunc nuw i16 %117 to i8
  %t5215.i = and i8 %118, 1
  store i8 %t5215.i, ptr inttoptr (i64 1864693252918 to ptr), align 2
  store i8 %t5215.i, ptr inttoptr (i64 1864693252919 to ptr), align 1
  %ld5231.i = load i8, ptr inttoptr (i64 1864693252918 to ptr), align 2
  %119 = and i8 %ld5231.i, 1
  %cmp5237.i = icmp eq i8 %119, 0
  %.val3324 = load i16, ptr inttoptr (i64 1864693252846 to ptr), align 2
  %.val3325 = load i16, ptr inttoptr (i64 1864693252838 to ptr), align 2
  %cnd5253.i.in.in = select i1 %cmp5237.i, i16 %.val3324, i16 %.val3325
  %cnd5253.i.in = and i16 %cnd5253.i.in.in, 511
  store i16 %cnd5253.i.in, ptr inttoptr (i64 1864693252920 to ptr), align 8
  store i16 %cnd5253.i.in, ptr inttoptr (i64 1864693252922 to ptr), align 2
  %ld5271.i = load i16, ptr inttoptr (i64 1864693252920 to ptr), align 8
  %t5278.i = trunc i16 %ld5271.i to i8
  store i8 %t5278.i, ptr inttoptr (i64 1864693252924 to ptr), align 4
  store i8 %t5278.i, ptr inttoptr (i64 1864693252925 to ptr), align 1
  %ld5294.i = load i16, ptr inttoptr (i64 1864693252920 to ptr), align 8
  %120 = lshr i16 %ld5294.i, 8
  %121 = trunc nuw i16 %120 to i8
  %t5302.i = and i8 %121, 1
  store i8 %t5302.i, ptr inttoptr (i64 1864693252926 to ptr), align 2
  store i8 %t5302.i, ptr inttoptr (i64 1864693252927 to ptr), align 1
  %ld5318.i = load i16, ptr inttoptr (i64 1864693252898 to ptr), align 2
  %t5325.i = trunc i16 %ld5318.i to i8
  store i8 %t5325.i, ptr inttoptr (i64 1864693252928 to ptr), align 64
  store i8 %t5325.i, ptr inttoptr (i64 1864693252929 to ptr), align 1
  %ld5341.i = load i8, ptr inttoptr (i64 1864693252928 to ptr), align 64
  %z5342.i = zext i8 %ld5341.i to i32
  %ld5345.i = load i8, ptr inttoptr (i64 1864693252908 to ptr), align 4
  %z5346.i = zext i8 %ld5345.i to i32
  %shl5349.i = shl nuw nsw i32 %z5346.i, 8
  %op5353.i = or disjoint i32 %shl5349.i, %z5342.i
  %ld5356.i = load i8, ptr inttoptr (i64 1864693252916 to ptr), align 4
  %z5357.i = zext i8 %ld5356.i to i32
  %shl5360.i = shl nuw nsw i32 %z5357.i, 16
  %op5364.i = or disjoint i32 %op5353.i, %shl5360.i
  %ld5367.i = load i8, ptr inttoptr (i64 1864693252924 to ptr), align 4
  %z5368.i = zext i8 %ld5367.i to i32
  %shl5371.i = shl nuw i32 %z5368.i, 24
  %op5375.i = or disjoint i32 %op5364.i, %shl5371.i
  store i32 %op5375.i, ptr inttoptr (i64 1864693252930 to ptr), align 2
  store i32 %op5375.i, ptr inttoptr (i64 1864693252934 to ptr), align 2
  %ld5394.i = load i32, ptr inttoptr (i64 1864693252930 to ptr), align 2
  store i32 %ld5394.i, ptr inttoptr (i64 1864693252938 to ptr), align 2
  store i32 %ld5394.i, ptr inttoptr (i64 1864693252942 to ptr), align 2
  %ld5414.i = load i32, ptr inttoptr (i64 1864693252938 to ptr), align 2
  %t5419.i = trunc i32 %ld5414.i to i8
  store i8 %t5419.i, ptr inttoptr (i64 1864693252946 to ptr), align 2
  store i8 %t5419.i, ptr inttoptr (i64 1864693252947 to ptr), align 1
  %ld5435.i = load i32, ptr inttoptr (i64 1864693252938 to ptr), align 2
  %122 = lshr i32 %ld5435.i, 8
  %t5445.i = trunc i32 %122 to i8
  store i8 %t5445.i, ptr inttoptr (i64 1864693252948 to ptr), align 4
  store i8 %t5445.i, ptr inttoptr (i64 1864693252949 to ptr), align 1
  %ld5461.i = load i32, ptr inttoptr (i64 1864693252938 to ptr), align 2
  %123 = lshr i32 %ld5461.i, 16
  %t5471.i = trunc i32 %123 to i8
  store i8 %t5471.i, ptr inttoptr (i64 1864693252950 to ptr), align 2
  store i8 %t5471.i, ptr inttoptr (i64 1864693252951 to ptr), align 1
  %ld5487.i = load i32, ptr inttoptr (i64 1864693252938 to ptr), align 2
  %124 = lshr i32 %ld5487.i, 24
  %t5497.i = trunc nuw i32 %124 to i8
  store i8 %t5497.i, ptr inttoptr (i64 1864693252952 to ptr), align 8
  store i8 %t5497.i, ptr inttoptr (i64 1864693252953 to ptr), align 1
  %ld5513.i = load i8, ptr inttoptr (i64 1864693252952 to ptr), align 8
  %ld5520.i = load i8, ptr inttoptr (i64 1864693252720 to ptr), align 16
  %ld5527.i = load i8, ptr inttoptr (i64 1864693252370 to ptr), align 2
  %125 = and i8 %ld5527.i, 1
  %m5529.i = zext nneg i8 %125 to i64
  %z5535.i = zext i8 %ld5513.i to i64
  %z5542.i = zext i8 %ld5520.i to i64
  %op5539.i = add nuw nsw i64 %z5542.i, %z5535.i
  %op5546.i = add nuw nsw i64 %op5539.i, %m5529.i
  %t5561.i = trunc i64 %op5546.i to i8
  store i8 %t5561.i, ptr inttoptr (i64 1864693252954 to ptr), align 2
  store i8 %t5561.i, ptr inttoptr (i64 1864693252955 to ptr), align 1
  %shr5573.i = lshr i64 %op5546.i, 8
  %t5583.i = trunc nuw nsw i64 %shr5573.i to i8
  store i8 %t5583.i, ptr inttoptr (i64 1864693252956 to ptr), align 4
  store i8 %t5583.i, ptr inttoptr (i64 1864693252957 to ptr), align 1
  %ld5592.i = load i8, ptr inttoptr (i64 1864693252954 to ptr), align 2
  %z5593.i = zext i8 %ld5592.i to i16
  %ld5596.i = load i8, ptr inttoptr (i64 1864693252956 to ptr), align 4
  %126 = and i8 %ld5596.i, 1
  %m5598.i = zext nneg i8 %126 to i16
  %shl5600.i = shl nuw nsw i16 %m5598.i, 8
  %op5604.i = or disjoint i16 %shl5600.i, %z5593.i
  store i16 %op5604.i, ptr inttoptr (i64 1864693252958 to ptr), align 2
  store i16 %op5604.i, ptr inttoptr (i64 1864693252960 to ptr), align 32
  %ld5623.i = load i8, ptr inttoptr (i64 1864693252952 to ptr), align 8
  %ld5630.i = load i8, ptr inttoptr (i64 1864693252720 to ptr), align 16
  %ld5637.i = load i8, ptr inttoptr (i64 1864693252372 to ptr), align 4
  %127 = and i8 %ld5637.i, 1
  %m5639.i = zext nneg i8 %127 to i64
  %z5645.i = zext i8 %ld5623.i to i64
  %z5652.i = zext i8 %ld5630.i to i64
  %op5649.i = add nuw nsw i64 %z5652.i, %z5645.i
  %op5656.i = add nuw nsw i64 %op5649.i, %m5639.i
  %t5671.i = trunc i64 %op5656.i to i8
  store i8 %t5671.i, ptr inttoptr (i64 1864693252962 to ptr), align 2
  store i8 %t5671.i, ptr inttoptr (i64 1864693252963 to ptr), align 1
  %shr5683.i = lshr i64 %op5656.i, 8
  %t5693.i = trunc nuw nsw i64 %shr5683.i to i8
  store i8 %t5693.i, ptr inttoptr (i64 1864693252964 to ptr), align 4
  store i8 %t5693.i, ptr inttoptr (i64 1864693252965 to ptr), align 1
  %ld5702.i = load i8, ptr inttoptr (i64 1864693252962 to ptr), align 2
  %z5703.i = zext i8 %ld5702.i to i16
  %ld5706.i = load i8, ptr inttoptr (i64 1864693252964 to ptr), align 4
  %128 = and i8 %ld5706.i, 1
  %m5708.i = zext nneg i8 %128 to i16
  %shl5710.i = shl nuw nsw i16 %m5708.i, 8
  %op5714.i = or disjoint i16 %shl5710.i, %z5703.i
  store i16 %op5714.i, ptr inttoptr (i64 1864693252966 to ptr), align 2
  store i16 %op5714.i, ptr inttoptr (i64 1864693252968 to ptr), align 8
  %ld5733.i = load i8, ptr inttoptr (i64 1864693252950 to ptr), align 2
  %ld5740.i = load i8, ptr inttoptr (i64 1864693252718 to ptr), align 2
  %ld5747.i = load i8, ptr inttoptr (i64 1864693252374 to ptr), align 2
  %129 = and i8 %ld5747.i, 1
  %m5749.i = zext nneg i8 %129 to i64
  %z5755.i = zext i8 %ld5733.i to i64
  %z5762.i = zext i8 %ld5740.i to i64
  %op5759.i = add nuw nsw i64 %z5762.i, %z5755.i
  %op5766.i = add nuw nsw i64 %op5759.i, %m5749.i
  %t5781.i = trunc i64 %op5766.i to i8
  store i8 %t5781.i, ptr inttoptr (i64 1864693252970 to ptr), align 2
  store i8 %t5781.i, ptr inttoptr (i64 1864693252971 to ptr), align 1
  %shr5793.i = lshr i64 %op5766.i, 8
  %t5803.i = trunc nuw nsw i64 %shr5793.i to i8
  store i8 %t5803.i, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 %t5803.i, ptr inttoptr (i64 1864693252973 to ptr), align 1
  %ld5812.i = load i8, ptr inttoptr (i64 1864693252970 to ptr), align 2
  %z5813.i = zext i8 %ld5812.i to i16
  %ld5816.i = load i8, ptr inttoptr (i64 1864693252972 to ptr), align 4
  %130 = and i8 %ld5816.i, 1
  %m5818.i = zext nneg i8 %130 to i16
  %shl5820.i = shl nuw nsw i16 %m5818.i, 8
  %op5824.i = or disjoint i16 %shl5820.i, %z5813.i
  store i16 %op5824.i, ptr inttoptr (i64 1864693252974 to ptr), align 2
  store i16 %op5824.i, ptr inttoptr (i64 1864693252976 to ptr), align 16
  %ld5843.i = load i8, ptr inttoptr (i64 1864693252950 to ptr), align 2
  %ld5850.i = load i8, ptr inttoptr (i64 1864693252718 to ptr), align 2
  %ld5857.i = load i8, ptr inttoptr (i64 1864693252376 to ptr), align 8
  %131 = and i8 %ld5857.i, 1
  %m5859.i = zext nneg i8 %131 to i64
  %z5865.i = zext i8 %ld5843.i to i64
  %z5872.i = zext i8 %ld5850.i to i64
  %op5869.i = add nuw nsw i64 %z5872.i, %z5865.i
  %op5876.i = add nuw nsw i64 %op5869.i, %m5859.i
  %t5891.i = trunc i64 %op5876.i to i8
  store i8 %t5891.i, ptr inttoptr (i64 1864693252978 to ptr), align 2
  store i8 %t5891.i, ptr inttoptr (i64 1864693252979 to ptr), align 1
  %shr5903.i = lshr i64 %op5876.i, 8
  %t5913.i = trunc nuw nsw i64 %shr5903.i to i8
  store i8 %t5913.i, ptr inttoptr (i64 1864693252980 to ptr), align 4
  store i8 %t5913.i, ptr inttoptr (i64 1864693252981 to ptr), align 1
  %ld5922.i = load i8, ptr inttoptr (i64 1864693252978 to ptr), align 2
  %z5923.i = zext i8 %ld5922.i to i16
  %ld5926.i = load i8, ptr inttoptr (i64 1864693252980 to ptr), align 4
  %132 = and i8 %ld5926.i, 1
  %m5928.i = zext nneg i8 %132 to i16
  %shl5930.i = shl nuw nsw i16 %m5928.i, 8
  %op5934.i = or disjoint i16 %shl5930.i, %z5923.i
  store i16 %op5934.i, ptr inttoptr (i64 1864693252982 to ptr), align 2
  store i16 %op5934.i, ptr inttoptr (i64 1864693252984 to ptr), align 8
  %ld5953.i = load i8, ptr inttoptr (i64 1864693252948 to ptr), align 4
  %ld5960.i = load i8, ptr inttoptr (i64 1864693252716 to ptr), align 4
  %ld5967.i = load i8, ptr inttoptr (i64 1864693252378 to ptr), align 2
  %133 = and i8 %ld5967.i, 1
  %m5969.i = zext nneg i8 %133 to i64
  %z5975.i = zext i8 %ld5953.i to i64
  %z5982.i = zext i8 %ld5960.i to i64
  %op5979.i = add nuw nsw i64 %z5982.i, %z5975.i
  %op5986.i = add nuw nsw i64 %op5979.i, %m5969.i
  %t6001.i = trunc i64 %op5986.i to i8
  store i8 %t6001.i, ptr inttoptr (i64 1864693252986 to ptr), align 2
  store i8 %t6001.i, ptr inttoptr (i64 1864693252987 to ptr), align 1
  %shr6013.i = lshr i64 %op5986.i, 8
  %t6023.i = trunc nuw nsw i64 %shr6013.i to i8
  store i8 %t6023.i, ptr inttoptr (i64 1864693252988 to ptr), align 4
  store i8 %t6023.i, ptr inttoptr (i64 1864693252989 to ptr), align 1
  %ld6032.i = load i8, ptr inttoptr (i64 1864693252986 to ptr), align 2
  %z6033.i = zext i8 %ld6032.i to i16
  %ld6036.i = load i8, ptr inttoptr (i64 1864693252988 to ptr), align 4
  %134 = and i8 %ld6036.i, 1
  %m6038.i = zext nneg i8 %134 to i16
  %shl6040.i = shl nuw nsw i16 %m6038.i, 8
  %op6044.i = or disjoint i16 %shl6040.i, %z6033.i
  store i16 %op6044.i, ptr inttoptr (i64 1864693252990 to ptr), align 2
  store i16 %op6044.i, ptr inttoptr (i64 1864693252992 to ptr), align 128
  %ld6063.i = load i8, ptr inttoptr (i64 1864693252948 to ptr), align 4
  %ld6070.i = load i8, ptr inttoptr (i64 1864693252716 to ptr), align 4
  %ld6077.i = load i8, ptr inttoptr (i64 1864693252380 to ptr), align 4
  %135 = and i8 %ld6077.i, 1
  %m6079.i = zext nneg i8 %135 to i64
  %z6085.i = zext i8 %ld6063.i to i64
  %z6092.i = zext i8 %ld6070.i to i64
  %op6089.i = add nuw nsw i64 %z6092.i, %z6085.i
  %op6096.i = add nuw nsw i64 %op6089.i, %m6079.i
  %t6111.i = trunc i64 %op6096.i to i8
  store i8 %t6111.i, ptr inttoptr (i64 1864693252994 to ptr), align 2
  store i8 %t6111.i, ptr inttoptr (i64 1864693252995 to ptr), align 1
  %shr6123.i = lshr i64 %op6096.i, 8
  %t6133.i = trunc nuw nsw i64 %shr6123.i to i8
  store i8 %t6133.i, ptr inttoptr (i64 1864693252996 to ptr), align 4
  store i8 %t6133.i, ptr inttoptr (i64 1864693252997 to ptr), align 1
  %ld6142.i = load i8, ptr inttoptr (i64 1864693252994 to ptr), align 2
  %z6143.i = zext i8 %ld6142.i to i16
  %ld6146.i = load i8, ptr inttoptr (i64 1864693252996 to ptr), align 4
  %136 = and i8 %ld6146.i, 1
  %m6148.i = zext nneg i8 %136 to i16
  %shl6150.i = shl nuw nsw i16 %m6148.i, 8
  %op6154.i = or disjoint i16 %shl6150.i, %z6143.i
  store i16 %op6154.i, ptr inttoptr (i64 1864693252998 to ptr), align 2
  store i16 %op6154.i, ptr inttoptr (i64 1864693253000 to ptr), align 8
  %ld6173.i = load i8, ptr inttoptr (i64 1864693252946 to ptr), align 2
  %ld6180.i = load i8, ptr inttoptr (i64 1864693252714 to ptr), align 2
  %ld6187.i = load i8, ptr inttoptr (i64 1864693252384 to ptr), align 32
  %137 = and i8 %ld6187.i, 1
  %m6189.i = zext nneg i8 %137 to i64
  %z6195.i = zext i8 %ld6173.i to i64
  %z6202.i = zext i8 %ld6180.i to i64
  %op6199.i = add nuw nsw i64 %z6202.i, %z6195.i
  %op6206.i = add nuw nsw i64 %op6199.i, %m6189.i
  %t6221.i = trunc i64 %op6206.i to i8
  store i8 %t6221.i, ptr inttoptr (i64 1864693253002 to ptr), align 2
  store i8 %t6221.i, ptr inttoptr (i64 1864693253003 to ptr), align 1
  %shr6233.i = lshr i64 %op6206.i, 8
  %t6243.i = trunc nuw nsw i64 %shr6233.i to i8
  store i8 %t6243.i, ptr inttoptr (i64 1864693253004 to ptr), align 4
  store i8 %t6243.i, ptr inttoptr (i64 1864693253005 to ptr), align 1
  %ld6252.i = load i8, ptr inttoptr (i64 1864693253002 to ptr), align 2
  %z6253.i = zext i8 %ld6252.i to i16
  %ld6256.i = load i8, ptr inttoptr (i64 1864693253004 to ptr), align 4
  %138 = and i8 %ld6256.i, 1
  %m6258.i = zext nneg i8 %138 to i16
  %shl6260.i = shl nuw nsw i16 %m6258.i, 8
  %op6264.i = or disjoint i16 %shl6260.i, %z6253.i
  store i16 %op6264.i, ptr inttoptr (i64 1864693253006 to ptr), align 2
  store i16 %op6264.i, ptr inttoptr (i64 1864693253008 to ptr), align 16
  %ld6283.i = load i8, ptr inttoptr (i64 1864693252946 to ptr), align 2
  %ld6290.i = load i8, ptr inttoptr (i64 1864693252714 to ptr), align 2
  %ld6297.i = load i8, ptr inttoptr (i64 1864693252382 to ptr), align 2
  %139 = and i8 %ld6297.i, 1
  %m6299.i = zext nneg i8 %139 to i64
  %z6305.i = zext i8 %ld6283.i to i64
  %z6312.i = zext i8 %ld6290.i to i64
  %op6309.i = add nuw nsw i64 %z6312.i, %z6305.i
  %op6316.i = add nuw nsw i64 %op6309.i, %m6299.i
  %t6331.i = trunc i64 %op6316.i to i8
  store i8 %t6331.i, ptr inttoptr (i64 1864693253010 to ptr), align 2
  store i8 %t6331.i, ptr inttoptr (i64 1864693253011 to ptr), align 1
  %shr6343.i = lshr i64 %op6316.i, 8
  %t6353.i = trunc nuw nsw i64 %shr6343.i to i8
  store i8 %t6353.i, ptr inttoptr (i64 1864693253012 to ptr), align 4
  store i8 %t6353.i, ptr inttoptr (i64 1864693253013 to ptr), align 1
  %ld6362.i = load i8, ptr inttoptr (i64 1864693253010 to ptr), align 2
  %z6363.i = zext i8 %ld6362.i to i16
  %ld6366.i = load i8, ptr inttoptr (i64 1864693253012 to ptr), align 4
  %140 = and i8 %ld6366.i, 1
  %m6368.i = zext nneg i8 %140 to i16
  %shl6370.i = shl nuw nsw i16 %m6368.i, 8
  %op6374.i = or disjoint i16 %shl6370.i, %z6363.i
  store i16 %op6374.i, ptr inttoptr (i64 1864693253014 to ptr), align 2
  store i16 %op6374.i, ptr inttoptr (i64 1864693253016 to ptr), align 8
  %ld6393.i = load i8, ptr inttoptr (i64 1864693252386 to ptr), align 2
  %141 = and i8 %ld6393.i, 1
  %cmp6399.i = icmp eq i8 %141, 0
  %.val3326 = load i16, ptr inttoptr (i64 1864693253006 to ptr), align 2
  %.val3327 = load i16, ptr inttoptr (i64 1864693253014 to ptr), align 2
  %cnd6415.i.in.in = select i1 %cmp6399.i, i16 %.val3326, i16 %.val3327
  %cnd6415.i.in = and i16 %cnd6415.i.in.in, 511
  store i16 %cnd6415.i.in, ptr inttoptr (i64 1864693253018 to ptr), align 2
  store i16 %cnd6415.i.in, ptr inttoptr (i64 1864693253020 to ptr), align 4
  %ld6433.i = load i16, ptr inttoptr (i64 1864693253018 to ptr), align 2
  %142 = lshr i16 %ld6433.i, 8
  %143 = trunc nuw i16 %142 to i8
  %t6441.i = and i8 %143, 1
  store i8 %t6441.i, ptr inttoptr (i64 1864693253022 to ptr), align 2
  store i8 %t6441.i, ptr inttoptr (i64 1864693253023 to ptr), align 1
  %ld6457.i = load i8, ptr inttoptr (i64 1864693253022 to ptr), align 2
  %144 = and i8 %ld6457.i, 1
  %cmp6463.i = icmp eq i8 %144, 0
  %.val3328 = load i16, ptr inttoptr (i64 1864693252990 to ptr), align 2
  %.val3329 = load i16, ptr inttoptr (i64 1864693252998 to ptr), align 2
  %cnd6479.i.in.in = select i1 %cmp6463.i, i16 %.val3328, i16 %.val3329
  %cnd6479.i.in = and i16 %cnd6479.i.in.in, 511
  store i16 %cnd6479.i.in, ptr inttoptr (i64 1864693253024 to ptr), align 32
  store i16 %cnd6479.i.in, ptr inttoptr (i64 1864693253026 to ptr), align 2
  %ld6497.i = load i16, ptr inttoptr (i64 1864693253024 to ptr), align 32
  %t6504.i = trunc i16 %ld6497.i to i8
  store i8 %t6504.i, ptr inttoptr (i64 1864693253028 to ptr), align 4
  store i8 %t6504.i, ptr inttoptr (i64 1864693253029 to ptr), align 1
  %ld6520.i = load i16, ptr inttoptr (i64 1864693253024 to ptr), align 32
  %145 = lshr i16 %ld6520.i, 8
  %146 = trunc nuw i16 %145 to i8
  %t6528.i = and i8 %146, 1
  store i8 %t6528.i, ptr inttoptr (i64 1864693253030 to ptr), align 2
  store i8 %t6528.i, ptr inttoptr (i64 1864693253031 to ptr), align 1
  %ld6544.i = load i8, ptr inttoptr (i64 1864693253030 to ptr), align 2
  %147 = and i8 %ld6544.i, 1
  %cmp6550.i = icmp eq i8 %147, 0
  %.val3330 = load i16, ptr inttoptr (i64 1864693252982 to ptr), align 2
  %.val3331 = load i16, ptr inttoptr (i64 1864693252974 to ptr), align 2
  %cnd6566.i.in.in = select i1 %cmp6550.i, i16 %.val3330, i16 %.val3331
  %cnd6566.i.in = and i16 %cnd6566.i.in.in, 511
  store i16 %cnd6566.i.in, ptr inttoptr (i64 1864693253032 to ptr), align 8
  store i16 %cnd6566.i.in, ptr inttoptr (i64 1864693253034 to ptr), align 2
  %ld6584.i = load i16, ptr inttoptr (i64 1864693253032 to ptr), align 8
  %t6591.i = trunc i16 %ld6584.i to i8
  store i8 %t6591.i, ptr inttoptr (i64 1864693253036 to ptr), align 4
  store i8 %t6591.i, ptr inttoptr (i64 1864693253037 to ptr), align 1
  %ld6607.i = load i16, ptr inttoptr (i64 1864693253032 to ptr), align 8
  %148 = lshr i16 %ld6607.i, 8
  %149 = trunc nuw i16 %148 to i8
  %t6615.i = and i8 %149, 1
  store i8 %t6615.i, ptr inttoptr (i64 1864693253038 to ptr), align 2
  store i8 %t6615.i, ptr inttoptr (i64 1864693253039 to ptr), align 1
  %ld6631.i = load i8, ptr inttoptr (i64 1864693253038 to ptr), align 2
  %150 = and i8 %ld6631.i, 1
  %cmp6637.i = icmp eq i8 %150, 0
  %.val3332 = load i16, ptr inttoptr (i64 1864693252966 to ptr), align 2
  %.val3333 = load i16, ptr inttoptr (i64 1864693252958 to ptr), align 2
  %cnd6653.i.in.in = select i1 %cmp6637.i, i16 %.val3332, i16 %.val3333
  %cnd6653.i.in = and i16 %cnd6653.i.in.in, 511
  store i16 %cnd6653.i.in, ptr inttoptr (i64 1864693253040 to ptr), align 16
  store i16 %cnd6653.i.in, ptr inttoptr (i64 1864693253042 to ptr), align 2
  %ld6671.i = load i16, ptr inttoptr (i64 1864693253040 to ptr), align 16
  %t6678.i = trunc i16 %ld6671.i to i8
  store i8 %t6678.i, ptr inttoptr (i64 1864693253044 to ptr), align 4
  store i8 %t6678.i, ptr inttoptr (i64 1864693253045 to ptr), align 1
  %ld6694.i = load i16, ptr inttoptr (i64 1864693253040 to ptr), align 16
  %151 = lshr i16 %ld6694.i, 8
  %152 = trunc nuw i16 %151 to i8
  %t6702.i = and i8 %152, 1
  store i8 %t6702.i, ptr inttoptr (i64 1864693253046 to ptr), align 2
  store i8 %t6702.i, ptr inttoptr (i64 1864693253047 to ptr), align 1
  %ld6718.i = load i16, ptr inttoptr (i64 1864693253018 to ptr), align 2
  %t6725.i = trunc i16 %ld6718.i to i8
  store i8 %t6725.i, ptr inttoptr (i64 1864693253048 to ptr), align 8
  store i8 %t6725.i, ptr inttoptr (i64 1864693253049 to ptr), align 1
  %ld6741.i = load i8, ptr inttoptr (i64 1864693253048 to ptr), align 8
  %z6742.i = zext i8 %ld6741.i to i32
  %ld6745.i = load i8, ptr inttoptr (i64 1864693253028 to ptr), align 4
  %z6746.i = zext i8 %ld6745.i to i32
  %shl6749.i = shl nuw nsw i32 %z6746.i, 8
  %op6753.i = or disjoint i32 %shl6749.i, %z6742.i
  %ld6756.i = load i8, ptr inttoptr (i64 1864693253036 to ptr), align 4
  %z6757.i = zext i8 %ld6756.i to i32
  %shl6760.i = shl nuw nsw i32 %z6757.i, 16
  %op6764.i = or disjoint i32 %op6753.i, %shl6760.i
  %ld6767.i = load i8, ptr inttoptr (i64 1864693253044 to ptr), align 4
  %z6768.i = zext i8 %ld6767.i to i32
  %shl6771.i = shl nuw i32 %z6768.i, 24
  %op6775.i = or disjoint i32 %op6764.i, %shl6771.i
  store i32 %op6775.i, ptr inttoptr (i64 1864693253050 to ptr), align 2
  store i32 %op6775.i, ptr inttoptr (i64 1864693253054 to ptr), align 2
  %ld6794.i = load i8, ptr inttoptr (i64 1864693252610 to ptr), align 2
  %153 = and i8 %ld6794.i, 1
  %cmp6797.i.not = icmp eq i8 %153, 0
  br i1 %cmp6797.i.not, label %ifend6882.i, label %then6800.i

then6800.i:                                       ; preds = %ifend3950.i
  %ld6803.i = load i32, ptr inttoptr (i64 1864693253050 to ptr), align 2
  %cmp6824.i.not = icmp eq i32 %vid1187.i.0, %ld6803.i
  %or.cond = select i1 %cmp3865.i.not, i1 true, i1 %cmp6824.i.not
  br i1 %or.cond, label %ifend6841.i, label %then6830.i

then6830.i:                                       ; preds = %then6800.i
  %z6820.i = zext i32 %ld6803.i to i64
  %z6817.i = zext nneg i32 %vid1187.i.0 to i64
  store i64 %component_id_id1187.i.0, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 108, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z6817.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z6820.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend6841.i

ifend6841.i:                                      ; preds = %then6800.i, %then6830.i
  %op6850.i3165 = or i32 %ld6803.i, %vid1187.i.0
  store i32 %ld6803.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld6803.i, ptr inttoptr (i64 1864693253313 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253312 to ptr), align 64
  br label %ifend6882.i

ifend6882.i:                                      ; preds = %ifend3950.i, %ifend6841.i
  %vid1187.i.1 = phi i32 [ %op6850.i3165, %ifend6841.i ], [ %vid1187.i.0, %ifend3950.i ]
  %component_id_id1187.i.1 = phi i64 [ 108, %ifend6841.i ], [ %component_id_id1187.i.0, %ifend3950.i ]
  %component_top_id_id1187.i.1 = phi i64 [ 26917494862676192, %ifend6841.i ], [ %component_top_id_id1187.i.0, %ifend3950.i ]
  %ld6884.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  store i32 %ld6884.i, ptr inttoptr (i64 1864693253058 to ptr), align 2
  store i32 %ld6884.i, ptr inttoptr (i64 1864693253062 to ptr), align 2
  %ld6904.i = load i32, ptr inttoptr (i64 1864693253058 to ptr), align 2
  %t6909.i = trunc i32 %ld6904.i to i8
  store i8 %t6909.i, ptr inttoptr (i64 1864693253066 to ptr), align 2
  store i8 %t6909.i, ptr inttoptr (i64 1864693253067 to ptr), align 1
  %ld6925.i = load i32, ptr inttoptr (i64 1864693253058 to ptr), align 2
  %154 = lshr i32 %ld6925.i, 8
  %t6935.i = trunc i32 %154 to i8
  store i8 %t6935.i, ptr inttoptr (i64 1864693253068 to ptr), align 4
  store i8 %t6935.i, ptr inttoptr (i64 1864693253069 to ptr), align 1
  %ld6951.i = load i32, ptr inttoptr (i64 1864693253058 to ptr), align 2
  %155 = lshr i32 %ld6951.i, 16
  %t6961.i = trunc i32 %155 to i8
  store i8 %t6961.i, ptr inttoptr (i64 1864693253070 to ptr), align 2
  store i8 %t6961.i, ptr inttoptr (i64 1864693253071 to ptr), align 1
  %ld6977.i = load i32, ptr inttoptr (i64 1864693253058 to ptr), align 2
  %156 = lshr i32 %ld6977.i, 24
  %t6987.i = trunc nuw i32 %156 to i8
  store i8 %t6987.i, ptr inttoptr (i64 1864693253072 to ptr), align 16
  store i8 %t6987.i, ptr inttoptr (i64 1864693253073 to ptr), align 1
  %ld7003.i = load i8, ptr inttoptr (i64 1864693253072 to ptr), align 16
  %ld7010.i = load i8, ptr inttoptr (i64 1864693252736 to ptr), align 128
  %ld7017.i = load i8, ptr inttoptr (i64 1864693252406 to ptr), align 2
  %157 = and i8 %ld7017.i, 1
  %m7019.i = zext nneg i8 %157 to i64
  %z7025.i = zext i8 %ld7003.i to i64
  %z7032.i = zext i8 %ld7010.i to i64
  %op7029.i = add nuw nsw i64 %z7032.i, %z7025.i
  %op7036.i = add nuw nsw i64 %op7029.i, %m7019.i
  %t7051.i = trunc i64 %op7036.i to i8
  store i8 %t7051.i, ptr inttoptr (i64 1864693253074 to ptr), align 2
  store i8 %t7051.i, ptr inttoptr (i64 1864693253075 to ptr), align 1
  %shr7063.i = lshr i64 %op7036.i, 8
  %t7073.i = trunc nuw nsw i64 %shr7063.i to i8
  store i8 %t7073.i, ptr inttoptr (i64 1864693253076 to ptr), align 4
  store i8 %t7073.i, ptr inttoptr (i64 1864693253077 to ptr), align 1
  %ld7082.i = load i8, ptr inttoptr (i64 1864693253074 to ptr), align 2
  %z7083.i = zext i8 %ld7082.i to i16
  %ld7086.i = load i8, ptr inttoptr (i64 1864693253076 to ptr), align 4
  %158 = and i8 %ld7086.i, 1
  %m7088.i = zext nneg i8 %158 to i16
  %shl7090.i = shl nuw nsw i16 %m7088.i, 8
  %op7094.i = or disjoint i16 %shl7090.i, %z7083.i
  store i16 %op7094.i, ptr inttoptr (i64 1864693253078 to ptr), align 2
  store i16 %op7094.i, ptr inttoptr (i64 1864693253080 to ptr), align 8
  %ld7113.i = load i8, ptr inttoptr (i64 1864693253072 to ptr), align 16
  %ld7120.i = load i8, ptr inttoptr (i64 1864693252736 to ptr), align 128
  %ld7127.i = load i8, ptr inttoptr (i64 1864693252408 to ptr), align 8
  %159 = and i8 %ld7127.i, 1
  %m7129.i = zext nneg i8 %159 to i64
  %z7135.i = zext i8 %ld7113.i to i64
  %z7142.i = zext i8 %ld7120.i to i64
  %op7139.i = add nuw nsw i64 %z7142.i, %z7135.i
  %op7146.i = add nuw nsw i64 %op7139.i, %m7129.i
  %t7161.i = trunc i64 %op7146.i to i8
  store i8 %t7161.i, ptr inttoptr (i64 1864693253082 to ptr), align 2
  store i8 %t7161.i, ptr inttoptr (i64 1864693253083 to ptr), align 1
  %shr7173.i = lshr i64 %op7146.i, 8
  %t7183.i = trunc nuw nsw i64 %shr7173.i to i8
  store i8 %t7183.i, ptr inttoptr (i64 1864693253084 to ptr), align 4
  store i8 %t7183.i, ptr inttoptr (i64 1864693253085 to ptr), align 1
  %ld7192.i = load i8, ptr inttoptr (i64 1864693253082 to ptr), align 2
  %z7193.i = zext i8 %ld7192.i to i16
  %ld7196.i = load i8, ptr inttoptr (i64 1864693253084 to ptr), align 4
  %160 = and i8 %ld7196.i, 1
  %m7198.i = zext nneg i8 %160 to i16
  %shl7200.i = shl nuw nsw i16 %m7198.i, 8
  %op7204.i = or disjoint i16 %shl7200.i, %z7193.i
  store i16 %op7204.i, ptr inttoptr (i64 1864693253086 to ptr), align 2
  store i16 %op7204.i, ptr inttoptr (i64 1864693253088 to ptr), align 32
  %ld7223.i = load i8, ptr inttoptr (i64 1864693253070 to ptr), align 2
  %ld7230.i = load i8, ptr inttoptr (i64 1864693252734 to ptr), align 2
  %ld7237.i = load i8, ptr inttoptr (i64 1864693252410 to ptr), align 2
  %161 = and i8 %ld7237.i, 1
  %m7239.i = zext nneg i8 %161 to i64
  %z7245.i = zext i8 %ld7223.i to i64
  %z7252.i = zext i8 %ld7230.i to i64
  %op7249.i = add nuw nsw i64 %z7252.i, %z7245.i
  %op7256.i = add nuw nsw i64 %op7249.i, %m7239.i
  %t7271.i = trunc i64 %op7256.i to i8
  store i8 %t7271.i, ptr inttoptr (i64 1864693253090 to ptr), align 2
  store i8 %t7271.i, ptr inttoptr (i64 1864693253091 to ptr), align 1
  %shr7283.i = lshr i64 %op7256.i, 8
  %t7293.i = trunc nuw nsw i64 %shr7283.i to i8
  store i8 %t7293.i, ptr inttoptr (i64 1864693253092 to ptr), align 4
  store i8 %t7293.i, ptr inttoptr (i64 1864693253093 to ptr), align 1
  %ld7302.i = load i8, ptr inttoptr (i64 1864693253090 to ptr), align 2
  %z7303.i = zext i8 %ld7302.i to i16
  %ld7306.i = load i8, ptr inttoptr (i64 1864693253092 to ptr), align 4
  %162 = and i8 %ld7306.i, 1
  %m7308.i = zext nneg i8 %162 to i16
  %shl7310.i = shl nuw nsw i16 %m7308.i, 8
  %op7314.i = or disjoint i16 %shl7310.i, %z7303.i
  store i16 %op7314.i, ptr inttoptr (i64 1864693253094 to ptr), align 2
  store i16 %op7314.i, ptr inttoptr (i64 1864693253096 to ptr), align 8
  %ld7333.i = load i8, ptr inttoptr (i64 1864693253070 to ptr), align 2
  %ld7340.i = load i8, ptr inttoptr (i64 1864693252734 to ptr), align 2
  %ld7347.i = load i8, ptr inttoptr (i64 1864693252412 to ptr), align 4
  %163 = and i8 %ld7347.i, 1
  %m7349.i = zext nneg i8 %163 to i64
  %z7355.i = zext i8 %ld7333.i to i64
  %z7362.i = zext i8 %ld7340.i to i64
  %op7359.i = add nuw nsw i64 %z7362.i, %z7355.i
  %op7366.i = add nuw nsw i64 %op7359.i, %m7349.i
  %t7381.i = trunc i64 %op7366.i to i8
  store i8 %t7381.i, ptr inttoptr (i64 1864693253098 to ptr), align 2
  store i8 %t7381.i, ptr inttoptr (i64 1864693253099 to ptr), align 1
  %shr7393.i = lshr i64 %op7366.i, 8
  %t7403.i = trunc nuw nsw i64 %shr7393.i to i8
  store i8 %t7403.i, ptr inttoptr (i64 1864693253100 to ptr), align 4
  store i8 %t7403.i, ptr inttoptr (i64 1864693253101 to ptr), align 1
  %ld7412.i = load i8, ptr inttoptr (i64 1864693253098 to ptr), align 2
  %z7413.i = zext i8 %ld7412.i to i16
  %ld7416.i = load i8, ptr inttoptr (i64 1864693253100 to ptr), align 4
  %164 = and i8 %ld7416.i, 1
  %m7418.i = zext nneg i8 %164 to i16
  %shl7420.i = shl nuw nsw i16 %m7418.i, 8
  %op7424.i = or disjoint i16 %shl7420.i, %z7413.i
  store i16 %op7424.i, ptr inttoptr (i64 1864693253102 to ptr), align 2
  store i16 %op7424.i, ptr inttoptr (i64 1864693253104 to ptr), align 16
  %ld7443.i = load i8, ptr inttoptr (i64 1864693253068 to ptr), align 4
  %ld7450.i = load i8, ptr inttoptr (i64 1864693252732 to ptr), align 4
  %ld7457.i = load i8, ptr inttoptr (i64 1864693252414 to ptr), align 2
  %165 = and i8 %ld7457.i, 1
  %m7459.i = zext nneg i8 %165 to i64
  %z7465.i = zext i8 %ld7443.i to i64
  %z7472.i = zext i8 %ld7450.i to i64
  %op7469.i = add nuw nsw i64 %z7472.i, %z7465.i
  %op7476.i = add nuw nsw i64 %op7469.i, %m7459.i
  %t7491.i = trunc i64 %op7476.i to i8
  store i8 %t7491.i, ptr inttoptr (i64 1864693253106 to ptr), align 2
  store i8 %t7491.i, ptr inttoptr (i64 1864693253107 to ptr), align 1
  %shr7503.i = lshr i64 %op7476.i, 8
  %t7513.i = trunc nuw nsw i64 %shr7503.i to i8
  store i8 %t7513.i, ptr inttoptr (i64 1864693253108 to ptr), align 4
  store i8 %t7513.i, ptr inttoptr (i64 1864693253109 to ptr), align 1
  %ld7522.i = load i8, ptr inttoptr (i64 1864693253106 to ptr), align 2
  %z7523.i = zext i8 %ld7522.i to i16
  %ld7526.i = load i8, ptr inttoptr (i64 1864693253108 to ptr), align 4
  %166 = and i8 %ld7526.i, 1
  %m7528.i = zext nneg i8 %166 to i16
  %shl7530.i = shl nuw nsw i16 %m7528.i, 8
  %op7534.i = or disjoint i16 %shl7530.i, %z7523.i
  store i16 %op7534.i, ptr inttoptr (i64 1864693253110 to ptr), align 2
  store i16 %op7534.i, ptr inttoptr (i64 1864693253112 to ptr), align 8
  %ld7553.i = load i8, ptr inttoptr (i64 1864693253068 to ptr), align 4
  %ld7560.i = load i8, ptr inttoptr (i64 1864693252732 to ptr), align 4
  %ld7567.i = load i8, ptr inttoptr (i64 1864693252416 to ptr), align 64
  %167 = and i8 %ld7567.i, 1
  %m7569.i = zext nneg i8 %167 to i64
  %z7575.i = zext i8 %ld7553.i to i64
  %z7582.i = zext i8 %ld7560.i to i64
  %op7579.i = add nuw nsw i64 %z7582.i, %z7575.i
  %op7586.i = add nuw nsw i64 %op7579.i, %m7569.i
  %t7601.i = trunc i64 %op7586.i to i8
  store i8 %t7601.i, ptr inttoptr (i64 1864693253114 to ptr), align 2
  store i8 %t7601.i, ptr inttoptr (i64 1864693253115 to ptr), align 1
  %shr7613.i = lshr i64 %op7586.i, 8
  %t7623.i = trunc nuw nsw i64 %shr7613.i to i8
  store i8 %t7623.i, ptr inttoptr (i64 1864693253116 to ptr), align 4
  store i8 %t7623.i, ptr inttoptr (i64 1864693253117 to ptr), align 1
  %ld7632.i = load i8, ptr inttoptr (i64 1864693253114 to ptr), align 2
  %z7633.i = zext i8 %ld7632.i to i16
  %ld7636.i = load i8, ptr inttoptr (i64 1864693253116 to ptr), align 4
  %168 = and i8 %ld7636.i, 1
  %m7638.i = zext nneg i8 %168 to i16
  %shl7640.i = shl nuw nsw i16 %m7638.i, 8
  %op7644.i = or disjoint i16 %shl7640.i, %z7633.i
  store i16 %op7644.i, ptr inttoptr (i64 1864693253118 to ptr), align 2
  store i16 %op7644.i, ptr inttoptr (i64 1864693253120 to ptr), align 1024
  %ld7663.i = load i8, ptr inttoptr (i64 1864693253066 to ptr), align 2
  %ld7670.i = load i8, ptr inttoptr (i64 1864693252730 to ptr), align 2
  %ld7677.i = load i8, ptr inttoptr (i64 1864693252420 to ptr), align 4
  %169 = and i8 %ld7677.i, 1
  %m7679.i = zext nneg i8 %169 to i64
  %z7685.i = zext i8 %ld7663.i to i64
  %z7692.i = zext i8 %ld7670.i to i64
  %op7689.i = add nuw nsw i64 %z7692.i, %z7685.i
  %op7696.i = add nuw nsw i64 %op7689.i, %m7679.i
  %t7711.i = trunc i64 %op7696.i to i8
  store i8 %t7711.i, ptr inttoptr (i64 1864693253122 to ptr), align 2
  store i8 %t7711.i, ptr inttoptr (i64 1864693253123 to ptr), align 1
  %shr7723.i = lshr i64 %op7696.i, 8
  %t7733.i = trunc nuw nsw i64 %shr7723.i to i8
  store i8 %t7733.i, ptr inttoptr (i64 1864693253124 to ptr), align 4
  store i8 %t7733.i, ptr inttoptr (i64 1864693253125 to ptr), align 1
  %ld7742.i = load i8, ptr inttoptr (i64 1864693253122 to ptr), align 2
  %z7743.i = zext i8 %ld7742.i to i16
  %ld7746.i = load i8, ptr inttoptr (i64 1864693253124 to ptr), align 4
  %170 = and i8 %ld7746.i, 1
  %m7748.i = zext nneg i8 %170 to i16
  %shl7750.i = shl nuw nsw i16 %m7748.i, 8
  %op7754.i = or disjoint i16 %shl7750.i, %z7743.i
  store i16 %op7754.i, ptr inttoptr (i64 1864693253126 to ptr), align 2
  store i16 %op7754.i, ptr inttoptr (i64 1864693253128 to ptr), align 8
  %ld7773.i = load i8, ptr inttoptr (i64 1864693253066 to ptr), align 2
  %ld7780.i = load i8, ptr inttoptr (i64 1864693252730 to ptr), align 2
  %ld7787.i = load i8, ptr inttoptr (i64 1864693252418 to ptr), align 2
  %171 = and i8 %ld7787.i, 1
  %m7789.i = zext nneg i8 %171 to i64
  %z7795.i = zext i8 %ld7773.i to i64
  %z7802.i = zext i8 %ld7780.i to i64
  %op7799.i = add nuw nsw i64 %z7802.i, %z7795.i
  %op7806.i = add nuw nsw i64 %op7799.i, %m7789.i
  %t7821.i = trunc i64 %op7806.i to i8
  store i8 %t7821.i, ptr inttoptr (i64 1864693253130 to ptr), align 2
  store i8 %t7821.i, ptr inttoptr (i64 1864693253131 to ptr), align 1
  %shr7833.i = lshr i64 %op7806.i, 8
  %t7843.i = trunc nuw nsw i64 %shr7833.i to i8
  store i8 %t7843.i, ptr inttoptr (i64 1864693253132 to ptr), align 4
  store i8 %t7843.i, ptr inttoptr (i64 1864693253133 to ptr), align 1
  %ld7852.i = load i8, ptr inttoptr (i64 1864693253130 to ptr), align 2
  %z7853.i = zext i8 %ld7852.i to i16
  %ld7856.i = load i8, ptr inttoptr (i64 1864693253132 to ptr), align 4
  %172 = and i8 %ld7856.i, 1
  %m7858.i = zext nneg i8 %172 to i16
  %shl7860.i = shl nuw nsw i16 %m7858.i, 8
  %op7864.i = or disjoint i16 %shl7860.i, %z7853.i
  store i16 %op7864.i, ptr inttoptr (i64 1864693253134 to ptr), align 2
  store i16 %op7864.i, ptr inttoptr (i64 1864693253136 to ptr), align 16
  %ld7883.i = load i8, ptr inttoptr (i64 1864693252422 to ptr), align 2
  %173 = and i8 %ld7883.i, 1
  %cmp7889.i = icmp eq i8 %173, 0
  %.val3334 = load i16, ptr inttoptr (i64 1864693253126 to ptr), align 2
  %.val3335 = load i16, ptr inttoptr (i64 1864693253134 to ptr), align 2
  %cnd7905.i.in.in = select i1 %cmp7889.i, i16 %.val3334, i16 %.val3335
  %cnd7905.i.in = and i16 %cnd7905.i.in.in, 511
  store i16 %cnd7905.i.in, ptr inttoptr (i64 1864693253138 to ptr), align 2
  store i16 %cnd7905.i.in, ptr inttoptr (i64 1864693253140 to ptr), align 4
  %ld7923.i = load i16, ptr inttoptr (i64 1864693253138 to ptr), align 2
  %174 = lshr i16 %ld7923.i, 8
  %175 = trunc nuw i16 %174 to i8
  %t7931.i = and i8 %175, 1
  store i8 %t7931.i, ptr inttoptr (i64 1864693253142 to ptr), align 2
  store i8 %t7931.i, ptr inttoptr (i64 1864693253143 to ptr), align 1
  %ld7947.i = load i8, ptr inttoptr (i64 1864693253142 to ptr), align 2
  %176 = and i8 %ld7947.i, 1
  %cmp7953.i = icmp eq i8 %176, 0
  %.val3336 = load i16, ptr inttoptr (i64 1864693253110 to ptr), align 2
  %.val3337 = load i16, ptr inttoptr (i64 1864693253118 to ptr), align 2
  %cnd7969.i.in.in = select i1 %cmp7953.i, i16 %.val3336, i16 %.val3337
  %cnd7969.i.in = and i16 %cnd7969.i.in.in, 511
  store i16 %cnd7969.i.in, ptr inttoptr (i64 1864693253144 to ptr), align 8
  store i16 %cnd7969.i.in, ptr inttoptr (i64 1864693253146 to ptr), align 2
  %ld7987.i = load i16, ptr inttoptr (i64 1864693253144 to ptr), align 8
  %t7994.i = trunc i16 %ld7987.i to i8
  store i8 %t7994.i, ptr inttoptr (i64 1864693253148 to ptr), align 4
  store i8 %t7994.i, ptr inttoptr (i64 1864693253149 to ptr), align 1
  %ld8010.i = load i16, ptr inttoptr (i64 1864693253144 to ptr), align 8
  %177 = lshr i16 %ld8010.i, 8
  %178 = trunc nuw i16 %177 to i8
  %t8018.i = and i8 %178, 1
  store i8 %t8018.i, ptr inttoptr (i64 1864693253150 to ptr), align 2
  store i8 %t8018.i, ptr inttoptr (i64 1864693253151 to ptr), align 1
  %ld8034.i = load i8, ptr inttoptr (i64 1864693253150 to ptr), align 2
  %179 = and i8 %ld8034.i, 1
  %cmp8040.i = icmp eq i8 %179, 0
  %.val3338 = load i16, ptr inttoptr (i64 1864693253102 to ptr), align 2
  %.val3339 = load i16, ptr inttoptr (i64 1864693253094 to ptr), align 2
  %cnd8056.i.in.in = select i1 %cmp8040.i, i16 %.val3338, i16 %.val3339
  %cnd8056.i.in = and i16 %cnd8056.i.in.in, 511
  store i16 %cnd8056.i.in, ptr inttoptr (i64 1864693253152 to ptr), align 32
  store i16 %cnd8056.i.in, ptr inttoptr (i64 1864693253154 to ptr), align 2
  %ld8074.i = load i16, ptr inttoptr (i64 1864693253152 to ptr), align 32
  %t8081.i = trunc i16 %ld8074.i to i8
  store i8 %t8081.i, ptr inttoptr (i64 1864693253156 to ptr), align 4
  store i8 %t8081.i, ptr inttoptr (i64 1864693253157 to ptr), align 1
  %ld8097.i = load i16, ptr inttoptr (i64 1864693253152 to ptr), align 32
  %180 = lshr i16 %ld8097.i, 8
  %181 = trunc nuw i16 %180 to i8
  %t8105.i = and i8 %181, 1
  store i8 %t8105.i, ptr inttoptr (i64 1864693253158 to ptr), align 2
  store i8 %t8105.i, ptr inttoptr (i64 1864693253159 to ptr), align 1
  %ld8121.i = load i8, ptr inttoptr (i64 1864693253158 to ptr), align 2
  %182 = and i8 %ld8121.i, 1
  %cmp8127.i = icmp eq i8 %182, 0
  %.val3340 = load i16, ptr inttoptr (i64 1864693253086 to ptr), align 2
  %.val3341 = load i16, ptr inttoptr (i64 1864693253078 to ptr), align 2
  %cnd8143.i.in.in = select i1 %cmp8127.i, i16 %.val3340, i16 %.val3341
  %cnd8143.i.in = and i16 %cnd8143.i.in.in, 511
  store i16 %cnd8143.i.in, ptr inttoptr (i64 1864693253160 to ptr), align 8
  store i16 %cnd8143.i.in, ptr inttoptr (i64 1864693253162 to ptr), align 2
  %ld8161.i = load i16, ptr inttoptr (i64 1864693253160 to ptr), align 8
  %t8168.i = trunc i16 %ld8161.i to i8
  store i8 %t8168.i, ptr inttoptr (i64 1864693253164 to ptr), align 4
  store i8 %t8168.i, ptr inttoptr (i64 1864693253165 to ptr), align 1
  %ld8184.i = load i16, ptr inttoptr (i64 1864693253160 to ptr), align 8
  %183 = lshr i16 %ld8184.i, 8
  %184 = trunc nuw i16 %183 to i8
  %t8192.i = and i8 %184, 1
  store i8 %t8192.i, ptr inttoptr (i64 1864693253166 to ptr), align 2
  store i8 %t8192.i, ptr inttoptr (i64 1864693253167 to ptr), align 1
  %ld8208.i = load i16, ptr inttoptr (i64 1864693253138 to ptr), align 2
  %t8215.i = trunc i16 %ld8208.i to i8
  store i8 %t8215.i, ptr inttoptr (i64 1864693253168 to ptr), align 16
  store i8 %t8215.i, ptr inttoptr (i64 1864693253169 to ptr), align 1
  %ld8231.i = load i8, ptr inttoptr (i64 1864693253168 to ptr), align 16
  %z8232.i = zext i8 %ld8231.i to i32
  %ld8235.i = load i8, ptr inttoptr (i64 1864693253148 to ptr), align 4
  %z8236.i = zext i8 %ld8235.i to i32
  %shl8239.i = shl nuw nsw i32 %z8236.i, 8
  %op8243.i = or disjoint i32 %shl8239.i, %z8232.i
  %ld8246.i = load i8, ptr inttoptr (i64 1864693253156 to ptr), align 4
  %z8247.i = zext i8 %ld8246.i to i32
  %shl8250.i = shl nuw nsw i32 %z8247.i, 16
  %op8254.i = or disjoint i32 %op8243.i, %shl8250.i
  %ld8257.i = load i8, ptr inttoptr (i64 1864693253164 to ptr), align 4
  %z8258.i = zext i8 %ld8257.i to i32
  %shl8261.i = shl nuw i32 %z8258.i, 24
  %op8265.i = or disjoint i32 %op8254.i, %shl8261.i
  store i32 %op8265.i, ptr inttoptr (i64 1864693253170 to ptr), align 2
  store i32 %op8265.i, ptr inttoptr (i64 1864693253174 to ptr), align 2
  %ld8284.i = load i8, ptr inttoptr (i64 1864693252608 to ptr), align 512
  %185 = and i8 %ld8284.i, 1
  %cmp8287.i.not = icmp eq i8 %185, 0
  br i1 %cmp8287.i.not, label %ifend8372.i, label %then8290.i

then8290.i:                                       ; preds = %ifend6882.i
  %ld8293.i = load i32, ptr inttoptr (i64 1864693253170 to ptr), align 2
  %cmp8301.i.not = icmp eq i64 %component_id_id1187.i.1, 0
  %cmp8314.i.not = icmp eq i32 %vid1187.i.1, %ld8293.i
  %or.cond3264 = select i1 %cmp8301.i.not, i1 true, i1 %cmp8314.i.not
  br i1 %or.cond3264, label %ifend8331.i, label %then8320.i

then8320.i:                                       ; preds = %then8290.i
  %z8310.i = zext i32 %ld8293.i to i64
  %z8307.i = zext i32 %vid1187.i.1 to i64
  store i64 %component_id_id1187.i.1, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 105, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.1, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z8307.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z8310.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend8331.i

ifend8331.i:                                      ; preds = %then8290.i, %then8320.i
  %op8340.i3166 = or i32 %ld8293.i, %vid1187.i.1
  store i32 %ld8293.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld8293.i, ptr inttoptr (i64 1864693253308 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253307 to ptr), align 1
  br label %ifend8372.i

ifend8372.i:                                      ; preds = %ifend6882.i, %ifend8331.i
  %vid1187.i.2 = phi i32 [ %op8340.i3166, %ifend8331.i ], [ %vid1187.i.1, %ifend6882.i ]
  %component_id_id1187.i.2 = phi i64 [ 105, %ifend8331.i ], [ %component_id_id1187.i.1, %ifend6882.i ]
  %component_top_id_id1187.i.2 = phi i64 [ 26917494862676192, %ifend8331.i ], [ %component_top_id_id1187.i.1, %ifend6882.i ]
  %ld8374.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %ld8378.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %op8383.i.narrow = mul i32 %ld8378.i, %ld8374.i
  store i32 %op8383.i.narrow, ptr inttoptr (i64 1864693253178 to ptr), align 2
  store i32 %op8383.i.narrow, ptr inttoptr (i64 1864693253182 to ptr), align 2
  %ld8402.i = load i8, ptr inttoptr (i64 1864693252578 to ptr), align 2
  %186 = and i8 %ld8402.i, 1
  %cmp8405.i.not = icmp eq i8 %186, 0
  br i1 %cmp8405.i.not, label %ifend8490.i, label %then8408.i

then8408.i:                                       ; preds = %ifend8372.i
  %ld8411.i = load i32, ptr inttoptr (i64 1864693253178 to ptr), align 2
  %cmp8419.i.not = icmp eq i64 %component_id_id1187.i.2, 0
  %cmp8432.i.not = icmp eq i32 %vid1187.i.2, %ld8411.i
  %or.cond3265 = select i1 %cmp8419.i.not, i1 true, i1 %cmp8432.i.not
  br i1 %or.cond3265, label %ifend8449.i, label %then8438.i

then8438.i:                                       ; preds = %then8408.i
  %z8428.i = zext i32 %ld8411.i to i64
  %z8425.i = zext i32 %vid1187.i.2 to i64
  store i64 %component_id_id1187.i.2, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 144, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.2, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z8425.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z8428.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend8449.i

ifend8449.i:                                      ; preds = %then8408.i, %then8438.i
  %op8458.i3167 = or i32 %ld8411.i, %vid1187.i.2
  store i32 %ld8411.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld8411.i, ptr inttoptr (i64 1864693253343 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253342 to ptr), align 2
  br label %ifend8490.i

ifend8490.i:                                      ; preds = %ifend8372.i, %ifend8449.i
  %vid1187.i.3 = phi i32 [ %op8458.i3167, %ifend8449.i ], [ %vid1187.i.2, %ifend8372.i ]
  %component_id_id1187.i.3 = phi i64 [ 144, %ifend8449.i ], [ %component_id_id1187.i.2, %ifend8372.i ]
  %component_top_id_id1187.i.3 = phi i64 [ 26917494862676192, %ifend8449.i ], [ %component_top_id_id1187.i.2, %ifend8372.i ]
  %ld8492.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %ld8496.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %187 = and i32 %ld8496.i, 31
  %shr8502.i = lshr i32 %ld8492.i, %187
  store i32 %shr8502.i, ptr inttoptr (i64 1864693253186 to ptr), align 2
  store i32 %shr8502.i, ptr inttoptr (i64 1864693253190 to ptr), align 2
  %ld8521.i = load i8, ptr inttoptr (i64 1864693252580 to ptr), align 4
  %188 = and i8 %ld8521.i, 1
  %cmp8525.i.not = icmp eq i8 %188, 0
  br i1 %cmp8525.i.not, label %ifend8610.i, label %then8528.i

then8528.i:                                       ; preds = %ifend8490.i
  %ld8531.i = load i32, ptr inttoptr (i64 1864693253186 to ptr), align 2
  %cmp8539.i.not = icmp eq i64 %component_id_id1187.i.3, 0
  %cmp8552.i.not = icmp eq i32 %vid1187.i.3, %ld8531.i
  %or.cond3266 = select i1 %cmp8539.i.not, i1 true, i1 %cmp8552.i.not
  br i1 %or.cond3266, label %ifend8569.i, label %then8558.i

then8558.i:                                       ; preds = %then8528.i
  %z8548.i = zext i32 %ld8531.i to i64
  %z8545.i = zext i32 %vid1187.i.3 to i64
  store i64 %component_id_id1187.i.3, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 135, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.3, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z8545.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z8548.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend8569.i

ifend8569.i:                                      ; preds = %then8528.i, %then8558.i
  %op8578.i3168 = or i32 %ld8531.i, %vid1187.i.3
  store i32 %ld8531.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld8531.i, ptr inttoptr (i64 1864693253338 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253337 to ptr), align 1
  br label %ifend8610.i

ifend8610.i:                                      ; preds = %ifend8490.i, %ifend8569.i
  %vid1187.i.4 = phi i32 [ %op8578.i3168, %ifend8569.i ], [ %vid1187.i.3, %ifend8490.i ]
  %component_id_id1187.i.4 = phi i64 [ 135, %ifend8569.i ], [ %component_id_id1187.i.3, %ifend8490.i ]
  %component_top_id_id1187.i.4 = phi i64 [ 26917494862676192, %ifend8569.i ], [ %component_top_id_id1187.i.3, %ifend8490.i ]
  %ld8612.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %ld8617.i = load i8, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %189 = and i8 %ld8617.i, 31
  %m8619.i = zext nneg i8 %189 to i32
  %asr.i = ashr i32 %ld8612.i, %m8619.i
  store i32 %asr.i, ptr inttoptr (i64 1864693253194 to ptr), align 2
  store i32 %asr.i, ptr inttoptr (i64 1864693253198 to ptr), align 2
  %ld8642.i = load i8, ptr inttoptr (i64 1864693252588 to ptr), align 4
  %190 = and i8 %ld8642.i, 1
  %cmp8646.i.not = icmp eq i8 %190, 0
  br i1 %cmp8646.i.not, label %ifend8731.i, label %then8649.i

then8649.i:                                       ; preds = %ifend8610.i
  %ld8652.i = load i32, ptr inttoptr (i64 1864693253194 to ptr), align 2
  %cmp8660.i.not = icmp eq i64 %component_id_id1187.i.4, 0
  %cmp8673.i.not = icmp eq i32 %vid1187.i.4, %ld8652.i
  %or.cond3267 = select i1 %cmp8660.i.not, i1 true, i1 %cmp8673.i.not
  br i1 %or.cond3267, label %ifend8690.i, label %then8679.i

then8679.i:                                       ; preds = %then8649.i
  %z8669.i = zext i32 %ld8652.i to i64
  %z8666.i = zext i32 %vid1187.i.4 to i64
  store i64 %component_id_id1187.i.4, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 118, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.4, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z8666.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z8669.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend8690.i

ifend8690.i:                                      ; preds = %then8649.i, %then8679.i
  %op8699.i3169 = or i32 %ld8652.i, %vid1187.i.4
  store i32 %ld8652.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld8652.i, ptr inttoptr (i64 1864693253328 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253327 to ptr), align 1
  br label %ifend8731.i

ifend8731.i:                                      ; preds = %ifend8610.i, %ifend8690.i
  %vid1187.i.5 = phi i32 [ %op8699.i3169, %ifend8690.i ], [ %vid1187.i.4, %ifend8610.i ]
  %component_id_id1187.i.5 = phi i64 [ 118, %ifend8690.i ], [ %component_id_id1187.i.4, %ifend8610.i ]
  %component_top_id_id1187.i.5 = phi i64 [ 26917494862676192, %ifend8690.i ], [ %component_top_id_id1187.i.4, %ifend8610.i ]
  %ld8733.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %ld8737.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %191 = and i32 %ld8737.i, 31
  %shl8743.i = shl i32 %ld8733.i, %191
  store i32 %shl8743.i, ptr inttoptr (i64 1864693253202 to ptr), align 2
  store i32 %shl8743.i, ptr inttoptr (i64 1864693253206 to ptr), align 2
  %ld8762.i = load i8, ptr inttoptr (i64 1864693252614 to ptr), align 2
  %192 = and i8 %ld8762.i, 1
  %cmp8765.i.not = icmp eq i8 %192, 0
  br i1 %cmp8765.i.not, label %ifend8850.i, label %then8768.i

then8768.i:                                       ; preds = %ifend8731.i
  %ld8771.i = load i32, ptr inttoptr (i64 1864693253202 to ptr), align 2
  %cmp8779.i.not = icmp eq i64 %component_id_id1187.i.5, 0
  %cmp8792.i.not = icmp eq i32 %vid1187.i.5, %ld8771.i
  %or.cond3268 = select i1 %cmp8779.i.not, i1 true, i1 %cmp8792.i.not
  br i1 %or.cond3268, label %ifend8809.i, label %then8798.i

then8798.i:                                       ; preds = %then8768.i
  %z8788.i = zext i32 %ld8771.i to i64
  %z8785.i = zext i32 %vid1187.i.5 to i64
  store i64 %component_id_id1187.i.5, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 114, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.5, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z8785.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z8788.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend8809.i

ifend8809.i:                                      ; preds = %then8768.i, %then8798.i
  %op8818.i3170 = or i32 %ld8771.i, %vid1187.i.5
  store i32 %ld8771.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld8771.i, ptr inttoptr (i64 1864693253323 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253322 to ptr), align 2
  br label %ifend8850.i

ifend8850.i:                                      ; preds = %ifend8731.i, %ifend8809.i
  %vid1187.i.6 = phi i32 [ %op8818.i3170, %ifend8809.i ], [ %vid1187.i.5, %ifend8731.i ]
  %component_id_id1187.i.6 = phi i64 [ 114, %ifend8809.i ], [ %component_id_id1187.i.5, %ifend8731.i ]
  %component_top_id_id1187.i.6 = phi i64 [ 26917494862676192, %ifend8809.i ], [ %component_top_id_id1187.i.5, %ifend8731.i ]
  %ld8852.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %ld8856.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %op8861.i3171 = xor i32 %ld8856.i, %ld8852.i
  store i32 %op8861.i3171, ptr inttoptr (i64 1864693253210 to ptr), align 2
  store i32 %op8861.i3171, ptr inttoptr (i64 1864693253214 to ptr), align 2
  %ld8880.i = load i8, ptr inttoptr (i64 1864693252612 to ptr), align 4
  %193 = and i8 %ld8880.i, 1
  %cmp8883.i.not = icmp eq i8 %193, 0
  br i1 %cmp8883.i.not, label %ifend8968.i, label %then8886.i

then8886.i:                                       ; preds = %ifend8850.i
  %ld8889.i = load i32, ptr inttoptr (i64 1864693253210 to ptr), align 2
  %cmp8897.i.not = icmp eq i64 %component_id_id1187.i.6, 0
  %cmp8910.i.not = icmp eq i32 %vid1187.i.6, %ld8889.i
  %or.cond3269 = select i1 %cmp8897.i.not, i1 true, i1 %cmp8910.i.not
  br i1 %or.cond3269, label %ifend8927.i, label %then8916.i

then8916.i:                                       ; preds = %then8886.i
  %z8906.i = zext i32 %ld8889.i to i64
  %z8903.i = zext i32 %vid1187.i.6 to i64
  store i64 %component_id_id1187.i.6, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 112, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.6, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z8903.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z8906.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend8927.i

ifend8927.i:                                      ; preds = %then8886.i, %then8916.i
  %op8936.i3172 = or i32 %ld8889.i, %vid1187.i.6
  store i32 %ld8889.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld8889.i, ptr inttoptr (i64 1864693253318 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253317 to ptr), align 1
  br label %ifend8968.i

ifend8968.i:                                      ; preds = %ifend8850.i, %ifend8927.i
  %vid1187.i.7 = phi i32 [ %op8936.i3172, %ifend8927.i ], [ %vid1187.i.6, %ifend8850.i ]
  %component_id_id1187.i.7 = phi i64 [ 112, %ifend8927.i ], [ %component_id_id1187.i.6, %ifend8850.i ]
  %component_top_id_id1187.i.7 = phi i64 [ 26917494862676192, %ifend8927.i ], [ %component_top_id_id1187.i.6, %ifend8850.i ]
  %ld8970.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %194 = xor i32 %ld8970.i, -1
  store i32 %194, ptr inttoptr (i64 1864693253218 to ptr), align 2
  store i32 %194, ptr inttoptr (i64 1864693253222 to ptr), align 2
  %ld8992.i = load i32, ptr inttoptr (i64 1864693252738 to ptr), align 2
  %ld8996.i = load i32, ptr inttoptr (i64 1864693253218 to ptr), align 2
  %op9001.i3173 = and i32 %ld8996.i, %ld8992.i
  %195 = xor i32 %op9001.i3173, -1
  store i32 %195, ptr inttoptr (i64 1864693253226 to ptr), align 2
  store i32 %195, ptr inttoptr (i64 1864693253230 to ptr), align 2
  %ld9022.i = load i32, ptr inttoptr (i64 1864693253226 to ptr), align 2
  %196 = xor i32 %ld9022.i, -1
  store i32 %196, ptr inttoptr (i64 1864693253234 to ptr), align 2
  store i32 %196, ptr inttoptr (i64 1864693253238 to ptr), align 2
  %ld9044.i = load i8, ptr inttoptr (i64 1864693252606 to ptr), align 2
  %197 = and i8 %ld9044.i, 1
  %cmp9047.i.not = icmp eq i8 %197, 0
  br i1 %cmp9047.i.not, label %ifend9132.i, label %then9050.i

then9050.i:                                       ; preds = %ifend8968.i
  %ld9053.i = load i32, ptr inttoptr (i64 1864693253234 to ptr), align 2
  %cmp9061.i.not = icmp eq i64 %component_id_id1187.i.7, 0
  %cmp9074.i.not = icmp eq i32 %vid1187.i.7, %ld9053.i
  %or.cond3270 = select i1 %cmp9061.i.not, i1 true, i1 %cmp9074.i.not
  br i1 %or.cond3270, label %ifend9091.i, label %then9080.i

then9080.i:                                       ; preds = %then9050.i
  %z9070.i = zext i32 %ld9053.i to i64
  %z9067.i = zext i32 %vid1187.i.7 to i64
  store i64 %component_id_id1187.i.7, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 103, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.7, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z9067.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z9070.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend9091.i

ifend9091.i:                                      ; preds = %then9050.i, %then9080.i
  %op9100.i3174 = or i32 %ld9053.i, %vid1187.i.7
  store i32 %ld9053.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld9053.i, ptr inttoptr (i64 1864693253303 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253302 to ptr), align 2
  br label %ifend9132.i

ifend9132.i:                                      ; preds = %ifend8968.i, %ifend9091.i
  %vid1187.i.8 = phi i32 [ %op9100.i3174, %ifend9091.i ], [ %vid1187.i.7, %ifend8968.i ]
  %component_id_id1187.i.8 = phi i64 [ 103, %ifend9091.i ], [ %component_id_id1187.i.7, %ifend8968.i ]
  %component_top_id_id1187.i.8 = phi i64 [ 26917494862676192, %ifend9091.i ], [ %component_top_id_id1187.i.7, %ifend8968.i ]
  %ld9134.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %ld9138.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %op9143.i3175 = and i32 %ld9138.i, %ld9134.i
  %198 = xor i32 %op9143.i3175, -1
  store i32 %198, ptr inttoptr (i64 1864693253242 to ptr), align 2
  store i32 %198, ptr inttoptr (i64 1864693253246 to ptr), align 2
  %ld9164.i = load i32, ptr inttoptr (i64 1864693253242 to ptr), align 2
  %199 = xor i32 %ld9164.i, -1
  store i32 %199, ptr inttoptr (i64 1864693253250 to ptr), align 2
  store i32 %199, ptr inttoptr (i64 1864693253254 to ptr), align 2
  %ld9186.i = load i8, ptr inttoptr (i64 1864693252604 to ptr), align 4
  %200 = and i8 %ld9186.i, 1
  %cmp9189.i.not = icmp eq i8 %200, 0
  br i1 %cmp9189.i.not, label %ifend9274.i, label %then9192.i

then9192.i:                                       ; preds = %ifend9132.i
  %ld9195.i = load i32, ptr inttoptr (i64 1864693253250 to ptr), align 2
  %cmp9203.i.not = icmp eq i64 %component_id_id1187.i.8, 0
  %cmp9216.i.not = icmp eq i32 %vid1187.i.8, %ld9195.i
  %or.cond3271 = select i1 %cmp9203.i.not, i1 true, i1 %cmp9216.i.not
  br i1 %or.cond3271, label %ifend9233.i, label %then9222.i

then9222.i:                                       ; preds = %then9192.i
  %z9212.i = zext i32 %ld9195.i to i64
  %z9209.i = zext i32 %vid1187.i.8 to i64
  store i64 %component_id_id1187.i.8, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 98, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.8, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z9209.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z9212.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend9233.i

ifend9233.i:                                      ; preds = %then9192.i, %then9222.i
  %op9242.i3176 = or i32 %ld9195.i, %vid1187.i.8
  store i32 %ld9195.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld9195.i, ptr inttoptr (i64 1864693253298 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253297 to ptr), align 1
  br label %ifend9274.i

ifend9274.i:                                      ; preds = %ifend9132.i, %ifend9233.i
  %vid1187.i.9 = phi i32 [ %op9242.i3176, %ifend9233.i ], [ %vid1187.i.8, %ifend9132.i ]
  %component_id_id1187.i.9 = phi i64 [ 98, %ifend9233.i ], [ %component_id_id1187.i.8, %ifend9132.i ]
  %component_top_id_id1187.i.9 = phi i64 [ 26917494862676192, %ifend9233.i ], [ %component_top_id_id1187.i.8, %ifend9132.i ]
  %ld9276.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %201 = xor i32 %ld9276.i, -1
  store i32 %201, ptr inttoptr (i64 1864693253258 to ptr), align 2
  store i32 %201, ptr inttoptr (i64 1864693253262 to ptr), align 2
  %ld9298.i = load i32, ptr inttoptr (i64 1864693252746 to ptr), align 2
  %ld9302.i = load i32, ptr inttoptr (i64 1864693253258 to ptr), align 2
  %op9307.i3177 = and i32 %ld9302.i, %ld9298.i
  %202 = xor i32 %op9307.i3177, -1
  store i32 %202, ptr inttoptr (i64 1864693253266 to ptr), align 2
  store i32 %202, ptr inttoptr (i64 1864693253270 to ptr), align 2
  %ld9328.i = load i8, ptr inttoptr (i64 1864693252602 to ptr), align 2
  %203 = and i8 %ld9328.i, 1
  %cmp9331.i.not = icmp eq i8 %203, 0
  br i1 %cmp9331.i.not, label %ifend9416.i, label %then9334.i

then9334.i:                                       ; preds = %ifend9274.i
  %ld9337.i = load i32, ptr inttoptr (i64 1864693253266 to ptr), align 2
  %cmp9345.i.not = icmp eq i64 %component_id_id1187.i.9, 0
  %cmp9358.i.not = icmp eq i32 %vid1187.i.9, %ld9337.i
  %or.cond3272 = select i1 %cmp9345.i.not, i1 true, i1 %cmp9358.i.not
  br i1 %or.cond3272, label %ifend9375.i, label %then9364.i

then9364.i:                                       ; preds = %then9334.i
  %z9354.i = zext i32 %ld9337.i to i64
  %z9351.i = zext i32 %vid1187.i.9 to i64
  store i64 %component_id_id1187.i.9, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 95, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.9, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z9351.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z9354.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend9375.i

ifend9375.i:                                      ; preds = %then9334.i, %then9364.i
  %op9384.i3178 = or i32 %ld9337.i, %vid1187.i.9
  store i32 %ld9337.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld9337.i, ptr inttoptr (i64 1864693253288 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253287 to ptr), align 1
  br label %ifend9416.i

ifend9416.i:                                      ; preds = %ifend9274.i, %ifend9375.i
  %vid1187.i.10 = phi i32 [ %op9384.i3178, %ifend9375.i ], [ %vid1187.i.9, %ifend9274.i ]
  %component_id_id1187.i.10 = phi i64 [ 95, %ifend9375.i ], [ %component_id_id1187.i.9, %ifend9274.i ]
  %component_top_id_id1187.i.10 = phi i64 [ 26917494862676192, %ifend9375.i ], [ %component_top_id_id1187.i.9, %ifend9274.i ]
  %ld9418.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %ld9422.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %op9427.i3179 = and i32 %ld9422.i, %ld9418.i
  %204 = xor i32 %op9427.i3179, -1
  store i32 %204, ptr inttoptr (i64 1864693253274 to ptr), align 2
  store i32 %204, ptr inttoptr (i64 1864693253278 to ptr), align 2
  %ld9448.i = load i8, ptr inttoptr (i64 1864693252600 to ptr), align 8
  %205 = and i8 %ld9448.i, 1
  %cmp9451.i.not = icmp eq i8 %205, 0
  br i1 %cmp9451.i.not, label %ifend9536.i, label %then9454.i

then9454.i:                                       ; preds = %ifend9416.i
  %ld9457.i = load i32, ptr inttoptr (i64 1864693253274 to ptr), align 2
  %cmp9465.i.not = icmp eq i64 %component_id_id1187.i.10, 0
  %cmp9478.i.not = icmp eq i32 %vid1187.i.10, %ld9457.i
  %or.cond3273 = select i1 %cmp9465.i.not, i1 true, i1 %cmp9478.i.not
  br i1 %or.cond3273, label %ifend9495.i, label %then9484.i

then9484.i:                                       ; preds = %then9454.i
  %z9474.i = zext i32 %ld9457.i to i64
  %z9471.i = zext i32 %vid1187.i.10 to i64
  store i64 %component_id_id1187.i.10, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 91, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.10, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z9471.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z9474.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend9495.i

ifend9495.i:                                      ; preds = %then9454.i, %then9484.i
  store i32 %ld9457.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld9457.i, ptr inttoptr (i64 1864693253293 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253292 to ptr), align 4
  br label %ifend9536.i

ifend9536.i:                                      ; preds = %ifend9416.i, %ifend9495.i
  %ld9538.i = load i32, ptr inttoptr (i64 1864693252770 to ptr), align 2
  store i32 %ld9538.i, ptr inttoptr (i64 1864693253347 to ptr), align 1
  store i32 %ld9538.i, ptr inttoptr (i64 1864693253351 to ptr), align 1
  %ld9558.i = load i8, ptr inttoptr (i64 1864693252688 to ptr), align 16
  %206 = and i8 %ld9558.i, 1
  %cmp9564.i = icmp eq i8 %206, 0
  %.3274 = select i1 %cmp9564.i, ptr inttoptr (i64 1864693252436 to ptr), ptr inttoptr (i64 1864693253347 to ptr)
  %cnd9580.i.in = load i32, ptr %.3274, align 1
  store i32 %cnd9580.i.in, ptr inttoptr (i64 1864693253355 to ptr), align 1
  store i32 %cnd9580.i.in, ptr inttoptr (i64 1864693253359 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693253364 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693253363 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253368 to ptr), align 8
  %ld9613.i = load i8, ptr inttoptr (i64 1864693252634 to ptr), align 2
  %207 = and i8 %ld9613.i, 1
  %cmp9616.i.not = icmp eq i8 %207, 0
  br i1 %cmp9616.i.not, label %ifend9701.i, label %ifend9660.i

ifend9660.i:                                      ; preds = %ifend9536.i
  %ld9622.i = load i32, ptr inttoptr (i64 1864693253621 to ptr), align 1
  store i32 %ld9622.i, ptr inttoptr (i64 1864693253364 to ptr), align 4
  store i32 %ld9622.i, ptr inttoptr (i64 1864693253369 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253363 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253368 to ptr), align 8
  br label %ifend9701.i

ifend9701.i:                                      ; preds = %ifend9536.i, %ifend9660.i
  store i32 0, ptr inttoptr (i64 1864693253378 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253377 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253382 to ptr), align 2
  %ld9718.i = load i8, ptr inttoptr (i64 1864693252632 to ptr), align 8
  %208 = and i8 %ld9718.i, 1
  %cmp9721.i.not = icmp eq i8 %208, 0
  br i1 %cmp9721.i.not, label %ifend9806.i, label %ifend9765.i

ifend9765.i:                                      ; preds = %ifend9701.i
  %ld9727.i = load i32, ptr inttoptr (i64 1864693253611 to ptr), align 1
  store i32 %ld9727.i, ptr inttoptr (i64 1864693253378 to ptr), align 2
  store i32 %ld9727.i, ptr inttoptr (i64 1864693253383 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253377 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253382 to ptr), align 2
  br label %ifend9806.i

ifend9806.i:                                      ; preds = %ifend9701.i, %ifend9765.i
  store i16 0, ptr inttoptr (i64 1864693253388 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693253387 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253390 to ptr), align 2
  %ld9823.i = load i8, ptr inttoptr (i64 1864693252630 to ptr), align 2
  %209 = and i8 %ld9823.i, 1
  %cmp9826.i.not = icmp eq i8 %209, 0
  br i1 %cmp9826.i.not, label %ifend9911.i, label %ifend9870.i

ifend9870.i:                                      ; preds = %ifend9806.i
  %ld9832.i = load i16, ptr inttoptr (i64 1864693253587 to ptr), align 1
  store i16 %ld9832.i, ptr inttoptr (i64 1864693253388 to ptr), align 4
  store i16 %ld9832.i, ptr inttoptr (i64 1864693253391 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253387 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253390 to ptr), align 2
  br label %ifend9911.i

ifend9911.i:                                      ; preds = %ifend9806.i, %ifend9870.i
  store i8 0, ptr inttoptr (i64 1864693253394 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253393 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253395 to ptr), align 1
  %ld9928.i = load i8, ptr inttoptr (i64 1864693252628 to ptr), align 4
  %210 = and i8 %ld9928.i, 1
  %cmp9931.i.not = icmp eq i8 %210, 0
  br i1 %cmp9931.i.not, label %ifend10016.i, label %ifend9975.i

ifend9975.i:                                      ; preds = %ifend9911.i
  %ld9937.i = load i8, ptr inttoptr (i64 1864693253574 to ptr), align 2
  store i8 %ld9937.i, ptr inttoptr (i64 1864693253394 to ptr), align 2
  store i8 %ld9937.i, ptr inttoptr (i64 1864693253396 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693253393 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253395 to ptr), align 1
  br label %ifend10016.i

ifend10016.i:                                     ; preds = %ifend9911.i, %ifend9975.i
  %ld10018.i = load i32, ptr inttoptr (i64 1864693253378 to ptr), align 2
  %ld10022.i = load i8, ptr inttoptr (i64 1864693253394 to ptr), align 2
  %211 = zext i8 %ld10022.i to i32
  %op10027.i3180 = or i32 %ld10018.i, %211
  store i32 %op10027.i3180, ptr inttoptr (i64 1864693253415 to ptr), align 1
  store i32 %op10027.i3180, ptr inttoptr (i64 1864693253419 to ptr), align 1
  %ld10046.i = load i32, ptr inttoptr (i64 1864693253415 to ptr), align 1
  %ld10050.i = load i16, ptr inttoptr (i64 1864693253388 to ptr), align 4
  %212 = zext i16 %ld10050.i to i32
  %op10055.i3181 = or i32 %ld10046.i, %212
  store i32 %op10055.i3181, ptr inttoptr (i64 1864693253423 to ptr), align 1
  store i32 %op10055.i3181, ptr inttoptr (i64 1864693253427 to ptr), align 1
  %ld10074.i = load i32, ptr inttoptr (i64 1864693253423 to ptr), align 1
  %ld10078.i = load i32, ptr inttoptr (i64 1864693253364 to ptr), align 4
  %op10083.i3182 = or i32 %ld10078.i, %ld10074.i
  store i32 %op10083.i3182, ptr inttoptr (i64 1864693253431 to ptr), align 1
  store i32 %op10083.i3182, ptr inttoptr (i64 1864693253435 to ptr), align 1
  %ld10102.i = load i8, ptr inttoptr (i64 1864693252624 to ptr), align 16
  %213 = and i8 %ld10102.i, 1
  %cmp10108.i = icmp eq i8 %213, 0
  %.3275 = select i1 %cmp10108.i, ptr inttoptr (i64 1864693253283 to ptr), ptr inttoptr (i64 1864693253431 to ptr)
  %cnd10124.i.in = load i32, ptr %.3275, align 1
  store i32 %cnd10124.i.in, ptr inttoptr (i64 1864693253439 to ptr), align 1
  store i32 %cnd10124.i.in, ptr inttoptr (i64 1864693253443 to ptr), align 1
  %ld10142.i = load i8, ptr inttoptr (i64 1864693252618 to ptr), align 2
  %214 = and i8 %ld10142.i, 1
  %215 = xor i8 %214, 1
  store i8 %215, ptr inttoptr (i64 1864693253447 to ptr), align 1
  store i8 %215, ptr inttoptr (i64 1864693253448 to ptr), align 8
  %ld10165.i = load i8, ptr inttoptr (i64 1864693253447 to ptr), align 1
  %216 = and i8 %ld10165.i, 1
  %cmp10171.i.not = icmp eq i8 %216, 0
  br i1 %cmp10171.i.not, label %t_else10175.i, label %t_end10176.i

t_else10175.i:                                    ; preds = %ifend10016.i
  %ld10178.i = load i8, ptr inttoptr (i64 1864693252548 to ptr), align 4
  %217 = and i8 %ld10178.i, 7
  %m10180.i = zext nneg i8 %217 to i64
  br label %t_end10176.i

t_end10176.i:                                     ; preds = %ifend10016.i, %t_else10175.i
  %cnd10185.i = phi i64 [ %m10180.i, %t_else10175.i ], [ 8, %ifend10016.i ]
  %cmp10187.i = icmp eq i64 %cnd10185.i, 0
  %t10193.i = zext i1 %cmp10187.i to i8
  store i8 %t10193.i, ptr inttoptr (i64 1864693253770 to ptr), align 2
  %cmp10195.i = icmp eq i64 %cnd10185.i, 1
  %t10201.i = zext i1 %cmp10195.i to i8
  store i8 %t10201.i, ptr inttoptr (i64 1864693253449 to ptr), align 1
  store i8 %t10201.i, ptr inttoptr (i64 1864693253450 to ptr), align 2
  %cmp10208.i = icmp eq i64 %cnd10185.i, 2
  %t10214.i = zext i1 %cmp10208.i to i8
  store i8 %t10214.i, ptr inttoptr (i64 1864693253451 to ptr), align 1
  store i8 %t10214.i, ptr inttoptr (i64 1864693253452 to ptr), align 4
  %cmp10221.i = icmp eq i64 %cnd10185.i, 3
  %t10227.i = zext i1 %cmp10221.i to i8
  store i8 %t10227.i, ptr inttoptr (i64 1864693253453 to ptr), align 1
  store i8 %t10227.i, ptr inttoptr (i64 1864693253454 to ptr), align 2
  %cmp10234.i = icmp eq i64 %cnd10185.i, 4
  %t10240.i = zext i1 %cmp10234.i to i8
  store i8 %t10240.i, ptr inttoptr (i64 1864693253455 to ptr), align 1
  store i8 %t10240.i, ptr inttoptr (i64 1864693253456 to ptr), align 16
  %cmp10247.i = icmp eq i64 %cnd10185.i, 5
  %t10253.i = zext i1 %cmp10247.i to i8
  store i8 %t10253.i, ptr inttoptr (i64 1864693253457 to ptr), align 1
  store i8 %t10253.i, ptr inttoptr (i64 1864693253458 to ptr), align 2
  %cmp10260.i = icmp eq i64 %cnd10185.i, 6
  %t10266.i = zext i1 %cmp10260.i to i8
  store i8 %t10266.i, ptr inttoptr (i64 1864693253459 to ptr), align 1
  store i8 %t10266.i, ptr inttoptr (i64 1864693253460 to ptr), align 4
  %cmp10273.i = icmp eq i64 %cnd10185.i, 7
  %t10279.i = zext i1 %cmp10273.i to i8
  store i8 %t10279.i, ptr inttoptr (i64 1864693253461 to ptr), align 1
  store i8 %t10279.i, ptr inttoptr (i64 1864693253462 to ptr), align 2
  %ld10286.i = load i8, ptr inttoptr (i64 1864693253459 to ptr), align 1
  %ld10290.i = load i8, ptr inttoptr (i64 1864693253461 to ptr), align 1
  %218 = or i8 %ld10290.i, %ld10286.i
  %op10295.i3183 = and i8 %218, 1
  store i8 %op10295.i3183, ptr inttoptr (i64 1864693253463 to ptr), align 1
  store i8 %op10295.i3183, ptr inttoptr (i64 1864693253464 to ptr), align 8
  store i32 0, ptr inttoptr (i64 1864693253466 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253465 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253470 to ptr), align 2
  %ld10324.i = load i8, ptr inttoptr (i64 1864693253461 to ptr), align 1
  %219 = and i8 %ld10324.i, 1
  %cmp10327.i.not = icmp eq i8 %219, 0
  br i1 %cmp10327.i.not, label %ifend10412.i, label %ifend10371.i

ifend10371.i:                                     ; preds = %t_end10176.i
  %ld10333.i = load i32, ptr inttoptr (i64 1864693252428 to ptr), align 4
  store i32 %ld10333.i, ptr inttoptr (i64 1864693253466 to ptr), align 2
  store i32 %ld10333.i, ptr inttoptr (i64 1864693253471 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253465 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253470 to ptr), align 2
  br label %ifend10412.i

ifend10412.i:                                     ; preds = %t_end10176.i, %ifend10371.i
  %ld10414.i = load i8, ptr inttoptr (i64 1864693253459 to ptr), align 1
  %220 = and i8 %ld10414.i, 1
  %cmp10420.i = icmp eq i8 %220, 0
  br i1 %cmp10420.i, label %t_end10425.i, label %t_else10424.i

t_else10424.i:                                    ; preds = %ifend10412.i
  %ld10427.i = load i32, ptr inttoptr (i64 1864693252478 to ptr), align 2
  br label %t_end10425.i

t_end10425.i:                                     ; preds = %ifend10412.i, %t_else10424.i
  %cnd10431.i = phi i32 [ %ld10427.i, %t_else10424.i ], [ 0, %ifend10412.i ]
  store i32 %cnd10431.i, ptr inttoptr (i64 1864693253475 to ptr), align 1
  store i32 %cnd10431.i, ptr inttoptr (i64 1864693253479 to ptr), align 1
  %ld10449.i = load i8, ptr inttoptr (i64 1864693253449 to ptr), align 1
  %ld10453.i = load i8, ptr inttoptr (i64 1864693253453 to ptr), align 1
  %221 = or i8 %ld10453.i, %ld10449.i
  %ld10461.i = load i8, ptr inttoptr (i64 1864693253457 to ptr), align 1
  %op10458.i31843186 = or i8 %221, %ld10461.i
  %op10466.i3185 = and i8 %op10458.i31843186, 1
  store i8 %op10466.i3185, ptr inttoptr (i64 1864693253483 to ptr), align 1
  store i8 %op10466.i3185, ptr inttoptr (i64 1864693253484 to ptr), align 4
  %ld10485.i = load i8, ptr inttoptr (i64 1864693253483 to ptr), align 1
  %ld10489.i = load i8, ptr inttoptr (i64 1864693253463 to ptr), align 1
  %222 = or i8 %ld10489.i, %ld10485.i
  %op10494.i3187 = and i8 %222, 1
  store i8 %op10494.i3187, ptr inttoptr (i64 1864693253485 to ptr), align 1
  store i8 %op10494.i3187, ptr inttoptr (i64 1864693253486 to ptr), align 2
  %ld10513.i = load i8, ptr inttoptr (i64 1864693252620 to ptr), align 4
  %ld10517.i = load i8, ptr inttoptr (i64 1864693253485 to ptr), align 1
  %223 = or i8 %ld10517.i, %ld10513.i
  %ld10525.i = load i8, ptr inttoptr (i64 1864693252646 to ptr), align 2
  %op10522.i31883190 = or i8 %223, %ld10525.i
  %op10530.i3189 = and i8 %op10522.i31883190, 1
  store i8 %op10530.i3189, ptr inttoptr (i64 1864693253487 to ptr), align 1
  store i8 %op10530.i3189, ptr inttoptr (i64 1864693253488 to ptr), align 16
  store i8 0, ptr inttoptr (i64 1864693253490 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253489 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253491 to ptr), align 1
  %ld10559.i = load i8, ptr inttoptr (i64 1864693252538 to ptr), align 2
  %224 = and i8 %ld10559.i, 1
  %cmp10562.i.not = icmp eq i8 %224, 0
  br i1 %cmp10562.i.not, label %ifend10647.i, label %ifend10606.i

ifend10606.i:                                     ; preds = %t_end10425.i
  %ld10568.i = load i8, ptr inttoptr (i64 1864693253487 to ptr), align 1
  %225 = and i8 %ld10568.i, 1
  store i8 %225, ptr inttoptr (i64 1864693253490 to ptr), align 2
  store i8 %225, ptr inttoptr (i64 1864693253492 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693253489 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253491 to ptr), align 1
  br label %ifend10647.i

ifend10647.i:                                     ; preds = %t_end10425.i, %ifend10606.i
  store i32 0, ptr inttoptr (i64 1864693253494 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253493 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253498 to ptr), align 2
  %ld10659.i = load i8, ptr inttoptr (i64 1864693253457 to ptr), align 1
  %226 = and i8 %ld10659.i, 1
  %cmp10662.i.not = icmp eq i8 %226, 0
  br i1 %cmp10662.i.not, label %ifend10747.i, label %ifend10706.i

ifend10706.i:                                     ; preds = %ifend10647.i
  %ld10668.i = load i32, ptr inttoptr (i64 1864693252470 to ptr), align 2
  store i32 %ld10668.i, ptr inttoptr (i64 1864693253494 to ptr), align 2
  store i32 %ld10668.i, ptr inttoptr (i64 1864693253499 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253493 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253498 to ptr), align 2
  br label %ifend10747.i

ifend10747.i:                                     ; preds = %ifend10647.i, %ifend10706.i
  %ld10749.i = load i32, ptr inttoptr (i64 1864693252446 to ptr), align 2
  %ld10753.i = load i32, ptr inttoptr (i64 1864693253494 to ptr), align 2
  %op10758.i3191 = or i32 %ld10753.i, %ld10749.i
  store i32 %op10758.i3191, ptr inttoptr (i64 1864693253503 to ptr), align 1
  store i32 %op10758.i3191, ptr inttoptr (i64 1864693253507 to ptr), align 1
  %ld10777.i = load i32, ptr inttoptr (i64 1864693253745 to ptr), align 1
  %227 = lshr i32 %ld10777.i, 16
  %228 = trunc i32 %227 to i8
  %t10791.i = and i8 %228, 1
  store i8 %t10791.i, ptr inttoptr (i64 1864693253753 to ptr), align 1
  %ld10793.i = load i8, ptr inttoptr (i64 1864693253745 to ptr), align 1
  %229 = and i8 %ld10793.i, 1
  store i8 %229, ptr inttoptr (i64 1864693253511 to ptr), align 1
  store i8 %229, ptr inttoptr (i64 1864693253512 to ptr), align 8
  %ld10813.i = load i16, ptr inttoptr (i64 1864693253745 to ptr), align 1
  %230 = lshr i16 %ld10813.i, 8
  %t10827.i = trunc nuw i16 %230 to i8
  store i8 %t10827.i, ptr inttoptr (i64 1864693253513 to ptr), align 1
  store i8 %t10827.i, ptr inttoptr (i64 1864693253514 to ptr), align 2
  %ld10836.i = load i8, ptr inttoptr (i64 1864693253511 to ptr), align 1
  %231 = and i8 %ld10836.i, 1
  %m10838.i = zext nneg i8 %231 to i16
  %ld10841.i = load i8, ptr inttoptr (i64 1864693253513 to ptr), align 1
  %z10842.i = zext i8 %ld10841.i to i16
  %shl10845.i = shl nuw i16 %z10842.i, 8
  %op10849.i = or disjoint i16 %shl10845.i, %m10838.i
  store i16 %op10849.i, ptr inttoptr (i64 1864693253515 to ptr), align 1
  store i16 %op10849.i, ptr inttoptr (i64 1864693253517 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693253520 to ptr), align 16
  store i8 0, ptr inttoptr (i64 1864693253519 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253524 to ptr), align 4
  %ld10878.i = load i8, ptr inttoptr (i64 1864693253453 to ptr), align 1
  %232 = and i8 %ld10878.i, 1
  %cmp10881.i.not = icmp eq i8 %232, 0
  br i1 %cmp10881.i.not, label %t_end10979.i, label %ifend10966.i

ifend10966.i:                                     ; preds = %ifend10747.i
  %ld10887.i = load i16, ptr inttoptr (i64 1864693253515 to ptr), align 1
  %t10893.i = zext i16 %ld10887.i to i32
  store i32 %t10893.i, ptr inttoptr (i64 1864693253520 to ptr), align 16
  store i32 %t10893.i, ptr inttoptr (i64 1864693253525 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253519 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253524 to ptr), align 4
  %ld10968.i.pre = load i8, ptr inttoptr (i64 1864693253453 to ptr), align 1
  %.pre = and i8 %ld10968.i.pre, 1
  %233 = icmp eq i8 %.pre, 0
  br i1 %233, label %t_end10979.i, label %t_else10978.i

t_else10978.i:                                    ; preds = %ifend10966.i
  %ld10981.i = load i32, ptr inttoptr (i64 1864693253520 to ptr), align 16
  br label %t_end10979.i

t_end10979.i:                                     ; preds = %ifend10747.i, %ifend10966.i, %t_else10978.i
  %cnd10985.i = phi i32 [ %ld10981.i, %t_else10978.i ], [ 0, %ifend10966.i ], [ 0, %ifend10747.i ]
  store i32 %cnd10985.i, ptr inttoptr (i64 1864693253529 to ptr), align 1
  store i32 %cnd10985.i, ptr inttoptr (i64 1864693253533 to ptr), align 1
  %ld11003.i = load i32, ptr inttoptr (i64 1864693253503 to ptr), align 1
  %ld11007.i = load i32, ptr inttoptr (i64 1864693253529 to ptr), align 1
  %op11012.i3192 = or i32 %ld11007.i, %ld11003.i
  store i32 %op11012.i3192, ptr inttoptr (i64 1864693253537 to ptr), align 1
  store i32 %op11012.i3192, ptr inttoptr (i64 1864693253541 to ptr), align 1
  %ld11031.i = load i8, ptr inttoptr (i64 1864693253449 to ptr), align 1
  %234 = and i8 %ld11031.i, 1
  %ld11037.i = load i8, ptr inttoptr (i64 1864693253779 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253546 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253545 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253547 to ptr), align 1
  %cmp11056.i.not = icmp eq i8 %234, 0
  br i1 %cmp11056.i.not, label %ifend11140.i, label %ifend11099.i

ifend11099.i:                                     ; preds = %t_end10979.i
  store i8 %ld11037.i, ptr inttoptr (i64 1864693253546 to ptr), align 2
  store i8 %ld11037.i, ptr inttoptr (i64 1864693253548 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693253545 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253547 to ptr), align 1
  br label %ifend11140.i

ifend11140.i:                                     ; preds = %t_end10979.i, %ifend11099.i
  %ld11142.i = load i8, ptr inttoptr (i64 1864693253546 to ptr), align 2
  %ld11146.i = load i32, ptr inttoptr (i64 1864693253537 to ptr), align 1
  %235 = zext i8 %ld11142.i to i32
  %op11151.i3193 = or i32 %ld11146.i, %235
  store i32 %op11151.i3193, ptr inttoptr (i64 1864693253549 to ptr), align 1
  store i32 %op11151.i3193, ptr inttoptr (i64 1864693253553 to ptr), align 1
  %ld11170.i = load i32, ptr inttoptr (i64 1864693253466 to ptr), align 2
  %ld11174.i = load i32, ptr inttoptr (i64 1864693253549 to ptr), align 1
  %op11179.i3194 = or i32 %ld11174.i, %ld11170.i
  store i32 %op11179.i3194, ptr inttoptr (i64 1864693253557 to ptr), align 1
  store i32 %op11179.i3194, ptr inttoptr (i64 1864693253561 to ptr), align 1
  %ld11198.i = load i8, ptr inttoptr (i64 1864693252618 to ptr), align 2
  %236 = and i8 %ld11198.i, 1
  %cmp11204.i = icmp eq i8 %236, 0
  %.3276 = select i1 %cmp11204.i, ptr inttoptr (i64 1864693253439 to ptr), ptr inttoptr (i64 1864693253557 to ptr)
  %cnd11220.i.in = load i32, ptr %.3276, align 1
  store i32 %cnd11220.i.in, ptr inttoptr (i64 1864693253565 to ptr), align 1
  store i32 %cnd11220.i.in, ptr inttoptr (i64 1864693253569 to ptr), align 1
  %ld2.i973370 = load i64, ptr inttoptr (i64 1864638726152 to ptr), align 8
  %cmp3371 = icmp eq i64 %ld2.i973370, %g.last_command_id.1
  br i1 %cmp3371, label %body21, label %ifend

body21:                                           ; preds = %ifend11140.i, %body21
  call void @Sleep(i32 1)
  %ld2.i97 = load i64, ptr inttoptr (i64 1864638726152 to ptr), align 8
  %cmp = icmp eq i64 %ld2.i97, %g.last_command_id.1
  br i1 %cmp, label %body21, label %ifend

ifend:                                            ; preds = %body21, %ifend11140.i
  %ld2.i97.lcssa = phi i64 [ %ld2.i973370, %ifend11140.i ], [ %ld2.i97, %body21 ]
  store i64 %ld2.i97.lcssa, ptr inttoptr (i64 1864638791704 to ptr), align 8
  %ld2.i83 = load i64, ptr inttoptr (i64 1864638726144 to ptr), align 65536
  switch i64 %ld2.i83, label %loop17 [
    i64 0, label %case
    i64 3, label %case51
    i64 2, label %vector.body
  ]

vector.body:                                      ; preds = %ifend, %vector.body
  %index = phi i64 [ %index.next.1, %vector.body ], [ 0, %ifend ]
  %237 = shl nuw nsw i64 %index, 3
  %238 = getelementptr i8, ptr inttoptr (i64 1864638857216 to ptr), i64 %237
  %239 = getelementptr i8, ptr inttoptr (i64 1864642920448 to ptr), i64 %237
  %240 = getelementptr i8, ptr %239, i64 16
  %wide.load = load <2 x i64>, ptr %239, align 64
  %wide.load3423 = load <2 x i64>, ptr %240, align 16
  %241 = getelementptr i8, ptr %238, i64 16
  store <2 x i64> %wide.load, ptr %238, align 64
  store <2 x i64> %wide.load3423, ptr %241, align 16
  %index.next = shl i64 %index, 3
  %242 = or disjoint i64 %index.next, 32
  %243 = getelementptr i8, ptr inttoptr (i64 1864638857216 to ptr), i64 %242
  %244 = getelementptr i8, ptr inttoptr (i64 1864642920448 to ptr), i64 %242
  %245 = getelementptr i8, ptr %244, i64 16
  %wide.load.1 = load <2 x i64>, ptr %244, align 32
  %wide.load3423.1 = load <2 x i64>, ptr %245, align 16
  %246 = getelementptr i8, ptr %243, i64 16
  store <2 x i64> %wide.load.1, ptr %243, align 32
  store <2 x i64> %wide.load3423.1, ptr %246, align 16
  %index.next.1 = add nuw nsw i64 %index, 8
  %247 = icmp eq i64 %index.next.1, 1024
  br i1 %247, label %loop.loopexit, label %vector.body, !llvm.loop !0

case:                                             ; preds = %ifend
  %ld2.i206 = load i64, ptr inttoptr (i64 1864638791688 to ptr), align 8
  store i64 1, ptr inttoptr (i64 1864638791792 to ptr), align 16
  %ld2.i6147.i = load i64, ptr inttoptr (i64 1864638791696 to ptr), align 16
  switch i64 %ld2.i6147.i, label %next9.i [
    i64 1, label %mode_run.exit
    i64 2, label %rhs.i
  ]

rhs.i:                                            ; preds = %case
  %op.i1078 = add i64 %g.cycle.0.ph, 1
  %cmp4.i = icmp sgt i64 %op.i1078, -1
  br i1 %cmp4.i, label %mode_run.exit, label %next9.i

next9.i:                                          ; preds = %case, %rhs.i
  %ld2.i6133.i = load i64, ptr inttoptr (i64 1864638791720 to ptr), align 8
  %cmp12.i.not = icmp eq i64 %ld2.i6133.i, 0
  br i1 %cmp12.i.not, label %loop.i360.preheader, label %mode_run.exit

loop.i360.preheader:                              ; preds = %next9.i
  %ld2.i6113.i3387 = load i64, ptr inttoptr (i64 1864638726152 to ptr), align 8
  %cmp22.i3388 = icmp eq i64 %ld2.i6113.i3387, %ld2.i97.lcssa
  %cmp36.i3389 = icmp sgt i64 %ld2.i206, %g.cycle.0.ph
  %or.cond32773390 = select i1 %cmp22.i3388, i1 %cmp36.i3389, i1 false
  br i1 %or.cond32773390, label %body.i361, label %mode_run.exit

loop.i360.loopexit:                               ; preds = %ifend11140.i.i, %rhs6080.i, %ifend6067.i
  %ld2.i6113.i = load i64, ptr inttoptr (i64 1864638726152 to ptr), align 8
  %cmp22.i = icmp eq i64 %ld2.i6113.i, %ld2.i97.lcssa
  %cmp36.i = icmp sgt i64 %ld2.i206, %g.cycle.2.lcssa
  %or.cond3277 = select i1 %cmp22.i, i1 %cmp36.i, i1 false
  br i1 %or.cond3277, label %body.i361, label %mode_run.exit

body.i361:                                        ; preds = %loop.i360.preheader, %loop.i360.loopexit
  %g.cycle.13400 = phi i64 [ %g.cycle.2.lcssa, %loop.i360.loopexit ], [ %g.cycle.0.ph, %loop.i360.preheader ]
  %g.time_component_last.13399 = phi i64 [ %g.time_component_last.2.lcssa, %loop.i360.loopexit ], [ %g.time_component_last.0.ph, %loop.i360.preheader ]
  %speed.i.03398 = phi i64 [ %speed.i.1, %loop.i360.loopexit ], [ 1, %loop.i360.preheader ]
  %last_target_speed.i.03397 = phi i64 [ %last_target_speed.i.1, %loop.i360.loopexit ], [ 0, %loop.i360.preheader ]
  %nanos_per_cycle.i.03395 = phi i64 [ %qz.i, %loop.i360.loopexit ], [ 0, %loop.i360.preheader ]
  %burst_cycles.i.03394 = phi i64 [ %burst_cycles.i.1, %loop.i360.loopexit ], [ 1, %loop.i360.preheader ]
  %last_time.i.03393 = phi i64 [ %op3.i1096, %loop.i360.loopexit ], [ 0, %loop.i360.preheader ]
  %orig_start_cycle.i.03392 = phi i64 [ %orig_start_cycle.i.1, %loop.i360.loopexit ], [ %g.cycle.0.ph, %loop.i360.preheader ]
  %original_start_time.i.03391 = phi i64 [ %original_start_time.i.1, %loop.i360.loopexit ], [ 0, %loop.i360.preheader ]
  %ld2.i6106.i = load i64, ptr inttoptr (i64 1864638726160 to ptr), align 16
  %mmv.i = call i64 @llvm.smax.i64(i64 %ld2.i6106.i, i64 1)
  %cmp46.i.not = icmp eq i64 %mmv.i, %last_target_speed.i.03397
  br i1 %cmp46.i.not, label %ifend56.i, label %then49.i

then49.i:                                         ; preds = %body.i361
  call void @llvm.lifetime.start.p0(ptr nonnull %ft.i)
  call void @GetSystemTimePreciseAsFileTime(ptr nonnull %ft.i)
  %ld.i1079 = load i64, ptr %ft.i, align 8
  %248 = mul i64 %ld.i1079, 100
  %op3.i = add i64 %248, 6802270473709551616
  call void @llvm.lifetime.end.p0(ptr nonnull %ft.i)
  %ld2.i6099.i = load i64, ptr inttoptr (i64 1864638726160 to ptr), align 16
  %mmv54.i = call i64 @llvm.umin.i64(i64 %ld2.i6099.i, i64 10000000000000)
  br label %ifend56.i

ifend56.i:                                        ; preds = %body.i361, %then49.i
  %original_start_time.i.1 = phi i64 [ %op3.i, %then49.i ], [ %original_start_time.i.03391, %body.i361 ]
  %orig_start_cycle.i.1 = phi i64 [ %g.cycle.13400, %then49.i ], [ %orig_start_cycle.i.03392, %body.i361 ]
  %last_time.i.1 = phi i64 [ %op3.i, %then49.i ], [ %last_time.i.03393, %body.i361 ]
  %last_target_speed.i.1 = phi i64 [ %mmv.i, %then49.i ], [ %last_target_speed.i.03397, %body.i361 ]
  %speed.i.1 = phi i64 [ %mmv54.i, %then49.i ], [ %speed.i.03398, %body.i361 ]
  %op60.i = add i64 %g.cycle.13400, %burst_cycles.i.03394
  %mmv64.i = call i64 @llvm.smin.i64(i64 %ld2.i206, i64 %op60.i)
  %ld65.i = load i32, ptr inttoptr (i64 1864693253787 to ptr), align 1
  %ld70.i = load i32, ptr inttoptr (i64 1864693253795 to ptr), align 1
  %cmp80.i3372 = icmp slt i64 %g.cycle.13400, %mmv64.i, !annotation !3
  br i1 %cmp80.i3372, label %body76.i, label %exit77.i, !annotation !3

body76.i:                                         ; preds = %ifend56.i, %ifend5991.i
  %g.cycle.23376 = phi i64 [ %op6036.i, %ifend5991.i ], [ %g.cycle.13400, %ifend56.i ]
  %g.time_component_last.23375 = phi i64 [ %mmv527.i, %ifend5991.i ], [ %g.time_component_last.13399, %ifend56.i ]
  %__stv_1699.i.03374 = phi i32 [ %t4754.i, %ifend5991.i ], [ %ld70.i, %ifend56.i ]
  %__stv_1691.i.03373 = phi i32 [ %t5323.i, %ifend5991.i ], [ %ld65.i, %ifend56.i ]
  %z489.i = zext i32 %__stv_1699.i.03374 to i64, !annotation !3
  %op503.i = add i32 %__stv_1699.i.03374, 4
  %op522.i = sub i64 %g.cycle.23376, %g.cycle.13400, !annotation !3
  %op524.i = mul i64 %op522.i, %nanos_per_cycle.i.03395, !annotation !3
  %op525.i = add i64 %op524.i, %last_time.i.1, !annotation !3
  %mmv527.i = call i64 @llvm.umax.i64(i64 %g.time_component_last.23375, i64 %op525.i), !annotation !3
  %cmp547.i = icmp ult i32 %__stv_1699.i.03374, -65536, !annotation !3
  br i1 %cmp547.i, label %t_then.i, label %t_else.i, !annotation !3

exit77.i:                                         ; preds = %ifend5991.i, %ifend56.i
  %__stv_1691.i.0.lcssa = phi i32 [ %ld65.i, %ifend56.i ], [ %t5323.i, %ifend5991.i ]
  %__stv_1699.i.0.lcssa = phi i32 [ %ld70.i, %ifend56.i ], [ %t4754.i, %ifend5991.i ]
  %g.time_component_last.2.lcssa = phi i64 [ %g.time_component_last.13399, %ifend56.i ], [ %mmv527.i, %ifend5991.i ]
  %g.cycle.2.lcssa = phi i64 [ %g.cycle.13400, %ifend56.i ], [ %mmv64.i, %ifend5991.i ]
  store i32 %__stv_1691.i.0.lcssa, ptr inttoptr (i64 1864693253787 to ptr), align 1
  store i32 %__stv_1699.i.0.lcssa, ptr inttoptr (i64 1864693253795 to ptr), align 1
  store i64 %g.cycle.2.lcssa, ptr inttoptr (i64 1864638791680 to ptr), align 131072
  call void @llvm.lifetime.start.p0(ptr nonnull %ft.i1091)
  call void @GetSystemTimePreciseAsFileTime(ptr nonnull %ft.i1091)
  %ld.i1092 = load i64, ptr %ft.i1091, align 8
  %249 = mul i64 %ld.i1092, 100
  %op3.i1096 = add i64 %249, 6802270473709551616
  call void @llvm.lifetime.end.p0(ptr nonnull %ft.i1091)
  %op6052.i = sub i64 %op3.i1096, %last_time.i.1
  %bz.i = icmp eq i64 %burst_cycles.i.03394, 0
  %sb.i = call i64 @llvm.umax.i64(i64 %burst_cycles.i.03394, i64 1)
  %q.i366 = udiv i64 %op6052.i, %sb.i
  %qz.i = select i1 %bz.i, i64 0, i64 %q.i366
  %cmp6058.i = icmp ugt i64 %op6052.i, 33000000
  br i1 %cmp6058.i, label %then6061.i, label %next6062.i

t_then.i:                                         ; preds = %body76.i
  %op542.i = and i64 %z489.i, 16777215, !annotation !3
  %pa.i1074 = sub nuw nsw i64 1875419072508, %op542.i, !annotation !3
  %p551.i = inttoptr i64 %pa.i1074 to ptr, !annotation !3
  %ld552.i = load i32, ptr %p551.i, align 1, !annotation !3
  br label %ifend596.i, !annotation !3

t_else.i:                                         ; preds = %body76.i
  %250 = call i64 @tc_mods_mmio_read(i64 1875402295296, i64 16777216, i64 %z489.i), !annotation !3
  %251 = trunc i64 %250 to i32, !annotation !3
  br label %ifend596.i, !annotation !3

ifend596.i:                                       ; preds = %t_then.i, %t_else.i
  %cnd.i = phi i32 [ %ld552.i, %t_then.i ], [ %251, %t_else.i ]
  %z604.i = zext i32 %cnd.i to i64, !annotation !3
  %shr625.i = lshr i64 %z604.i, 20, !annotation !3
  %t629.i = and i64 %shr625.i, 15
  %cmp635.i.not = icmp eq i64 %t629.i, 0, !annotation !3
  %shr653.i = lshr i64 %z604.i, 24, !annotation !3
  %m670.i = and i64 %shr653.i, 7
  %cmp676.i = icmp ne i64 %m670.i, 0, !annotation !3
  %cmp682.i = icmp ne i64 %m670.i, 1, !annotation !3
  %cmp688.i = icmp ne i64 %m670.i, 2, !annotation !3
  %cmp694.i = icmp ne i64 %m670.i, 3, !annotation !3
  %t657.i = lshr i64 %z604.i, 27, !annotation !3
  %shr733.i = and i64 %t657.i, 1, !annotation !3
  %cmp801.i.not = icmp eq i64 %shr733.i, 0, !annotation !3
  %spec.select3368 = select i1 %cmp801.i.not, i64 %m670.i, i64 8
  %cmp881.i = icmp eq i64 %spec.select3368, 0, !annotation !3
  %cmp887.i = icmp eq i64 %spec.select3368, 1, !annotation !3
  %cmp893.i = icmp eq i64 %spec.select3368, 2, !annotation !3
  %cmp899.i = icmp eq i64 %spec.select3368, 3, !annotation !3
  %cmp905.i = icmp eq i64 %spec.select3368, 4, !annotation !3
  %cmp911.i = icmp eq i64 %spec.select3368, 5, !annotation !3
  %cmp917.i = icmp eq i64 %spec.select3368, 6, !annotation !3
  %cmp923.i = icmp eq i64 %spec.select3368, 7, !annotation !3
  %shr932.i = lshr i64 %z604.i, 29, !annotation !3
  %t936.i = and i64 %shr932.i, 3
  %cmp946.i = icmp eq i64 %t936.i, 0, !annotation !3
  %cmp954.i = icmp eq i64 %t936.i, 1, !annotation !3
  %cmp962.i = icmp eq i64 %t936.i, 2, !annotation !3
  %cmp970.i.not = icmp eq i64 %t936.i, 3, !annotation !3
  %cnd1003.i = select i1 %cmp970.i.not, i64 %m670.i, i64 8
  %252 = lshr i64 %z604.i, 30, !annotation !3
  %.lobit = and i64 %252, 1, !annotation !3
  %z1063.i = zext i1 %cmp954.i to i64, !annotation !3
  %op1067.i = or i64 %.lobit, %z1063.i, !annotation !3
  %z1072.i387 = zext i1 %cmp946.i to i64, !annotation !3
  %op1079.i = or i64 %op1067.i, %z1072.i387, !annotation !3
  %cmp1087.i.not = icmp eq i64 %op1079.i, 0, !annotation !3
  br i1 %cmp1087.i.not, label %ifend1162.i, label %then1090.i, !annotation !3

then1090.i:                                       ; preds = %ifend596.i
  %253 = lshr i32 %cnd.i, 14
  %shl1111.i = and i32 %253, 60
  %z1117.i = zext nneg i32 %shl1111.i to i64, !annotation !3
  %pa1122.i = sub nuw nsw i64 1864211499260, %z1117.i, !annotation !3
  %p1123.i = inttoptr i64 %pa1122.i to ptr, !annotation !3
  %ld1124.i = load i32, ptr %p1123.i, align 4, !annotation !3
  %254 = zext i32 %ld1124.i to i64, !annotation !3
  br label %ifend1162.i, !annotation !3

ifend1162.i:                                      ; preds = %ifend596.i, %then1090.i
  %vid557.i313.0 = phi i64 [ %254, %then1090.i ], [ 0, %ifend596.i ]
  br i1 %cmp962.i, label %then1194.i, label %ifend1408.i, !annotation !3

then1194.i:                                       ; preds = %ifend1162.i
  %t1213.i = and i64 %shr653.i, 1
  %shr1218.i = lshr i64 %z604.i, 25, !annotation !3
  %t1224.i = and i64 %shr1218.i, 1
  %255 = lshr i64 %vid557.i313.0, 1
  %shr1246.i = lshr i64 %z604.i, 26, !annotation !3
  %256 = lshr i64 %vid557.i313.0, 2
  %op1272.i = and i64 %t1224.i, %255, !annotation !3
  %op1285.i1036 = and i64 %t1213.i, %vid557.i313.0, !annotation !3
  %t1263.i = and i64 %shr1246.i, 1
  %op1298.i1044 = and i64 %t1263.i, %256, !annotation !3
  %op1311.i = or i64 %op1272.i, %op1285.i1036, !annotation !3
  %op1324.i = or i64 %op1311.i, %op1298.i1044, !annotation !3
  %257 = icmp eq i64 %op1324.i, %shr733.i, !annotation !3
  br label %ifend1408.i, !annotation !3

ifend1408.i:                                      ; preds = %ifend1162.i, %then1194.i
  %vid589.i310.0 = phi i1 [ %257, %then1194.i ], [ true, %ifend1162.i ]
  %t1414.i = trunc nuw i64 %vid557.i313.0 to i32, !annotation !3
  br i1 %cmp1087.i.not, label %ifend1551.i, label %then1478.i, !annotation !3

then1478.i:                                       ; preds = %ifend1408.i
  %258 = lshr i32 %cnd.i, 6
  %shl1500.i = and i32 %258, 60
  %z1506.i = zext nneg i32 %shl1500.i to i64, !annotation !3
  %pa1511.i = sub nuw nsw i64 1864211499260, %z1506.i, !annotation !3
  %p1512.i = inttoptr i64 %pa1511.i to ptr, !annotation !3
  %ld1513.i = load i32, ptr %p1512.i, align 4, !annotation !3
  br label %ifend1551.i, !annotation !3

ifend1551.i:                                      ; preds = %ifend1408.i, %then1478.i
  %vid659.i305.0 = phi i32 [ %ld1513.i, %then1478.i ], [ 0, %ifend1408.i ]
  %259 = and i64 %z604.i, 268435456, !annotation !3
  %cmp1559.i = icmp eq i64 %259, 0, !annotation !3
  %260 = and i32 %cnd.i, 65535, !annotation !3
  %t1576.i = select i1 %cmp1559.i, i32 %vid659.i305.0, i32 %260, !annotation !3
  %z1578.i = zext i32 %t1576.i to i64, !annotation !3
  %cmp1587.i.not = or i1 %cmp688.i, %cmp801.i.not, !annotation !3
  br i1 %cmp1587.i.not, label %ifend1693.i, label %then1590.i, !annotation !3

then1590.i:                                       ; preds = %ifend1551.i
  %sh.i998 = shl nuw i64 %vid557.i313.0, 32, !annotation !3
  %sa.i999 = ashr exact i64 %sh.i998, 32, !annotation !3
  %sa1615.i = sext i32 %t1576.i to i64, !annotation !3
  %cmp1616.i = icmp slt i64 %sa.i999, %sa1615.i, !annotation !3
  %cmp1629.i = icmp samesign ult i64 %vid557.i313.0, %z1578.i, !annotation !3
  %cmp1642.i = icmp eq i64 %vid557.i313.0, %z1578.i, !annotation !3
  %z1648.i = zext i1 %cmp1642.i to i32
  %shl1659.i = select i1 %cmp1629.i, i32 2, i32 0
  %op1663.i = or disjoint i32 %shl1659.i, %z1648.i
  %shl1673.i = select i1 %cmp1616.i, i32 4, i32 0
  %op1677.i = or disjoint i32 %op1663.i, %shl1673.i
  br label %ifend1693.i, !annotation !3

ifend1693.i:                                      ; preds = %ifend1551.i, %then1590.i
  %vid1187.i303.0 = phi i32 [ %op1677.i, %then1590.i ], [ 0, %ifend1551.i ]
  %261 = and i32 %t1576.i, 255, !annotation !3
  %t2632.i = and i64 %vid557.i313.0, 255
  %shr2789.i = lshr i64 %vid557.i313.0, 8, !annotation !3
  %shr2989.i = lshr i64 %vid557.i313.0, 16, !annotation !3
  %shr3189.i = lshr i64 %vid557.i313.0, 24, !annotation !3
  br i1 %cmp911.i, label %then3392.i, label %ifend3592.i, !annotation !3

then3392.i:                                       ; preds = %ifend1693.i
  %bnot1704.i = xor i32 %t1576.i, -1
  %z1723.i = zext i32 %bnot1704.i to i64, !annotation !3
  %shr1922.i = lshr i64 %z1723.i, 8, !annotation !3
  %t2011.i = and i64 %shr1922.i, 255
  %cmp1936.i.not = icmp eq i32 %261, 0, !annotation !3
  %t2090.i = zext i1 %cmp1936.i.not to i64
  %vid808.i.0 = add nuw nsw i64 %t2011.i, %t2090.i
  %t2825.i = and i64 %vid808.i.0, 255
  %t2832.i = and i64 %shr2789.i, 255
  %262 = sub i32 0, %t1576.i, !annotation !3
  %263 = and i32 %262, 255
  %t2625.i = zext nneg i32 %263 to i64
  %op2653.i = add nuw nsw i64 %t2632.i, %t2625.i, !annotation !3
  %264 = lshr i64 %op2653.i, 8
  %vid928.i.0.in.v = add nuw nsw i64 %t2832.i, %264
  %vid928.i.0.in = add nuw nsw i64 %t2825.i, %vid928.i.0.in.v
  %cmp3014.i = icmp samesign ugt i64 %vid928.i.0.in, 255, !annotation !3
  %265 = lshr i64 %vid808.i.0, 8
  %shr2132.i = lshr i64 %z1723.i, 16, !annotation !3
  %t2221.i = and i64 %shr2132.i, 255
  %vid816.i.0 = add nuw nsw i64 %265, %t2221.i
  %t3025.i = and i64 %vid816.i.0, 255
  %t3032.i = and i64 %shr2989.i, 255
  %op3125.i = zext i1 %cmp3014.i to i64
  %vid936.i.0.in.v = add nuw nsw i64 %t3032.i, %op3125.i
  %vid936.i.0.in = add nuw nsw i64 %t3025.i, %vid936.i.0.in.v
  %266 = lshr i64 %vid816.i.0, 8
  %shr2342.i = lshr i64 %z1723.i, 24, !annotation !3
  %vid824.i.0 = add nuw nsw i64 %266, %shr2342.i
  %t3225.i = and i64 %vid824.i.0, 255
  %shr3180.i.mask = lshr i64 %vid936.i.0.in, 8
  %t3225.i.pn = add nuw nsw i64 %t3225.i, %shr3189.i
  %vid944.i.0.in = add nuw nsw i64 %t3225.i.pn, %shr3180.i.mask
  %z3435.i = and i64 %op2653.i, 255, !annotation !3
  %z3439.i = shl nuw nsw i64 %vid928.i.0.in, 8, !annotation !3
  %shl3443.i = and i64 %z3439.i, 65280, !annotation !3
  %op3447.i = or disjoint i64 %shl3443.i, %z3435.i
  %z3450.i = shl nuw nsw i64 %vid936.i.0.in, 16, !annotation !3
  %shl3454.i = and i64 %z3450.i, 16711680, !annotation !3
  %op3458.i = or disjoint i64 %op3447.i, %shl3454.i
  %z3461.i = shl nuw nsw i64 %vid944.i.0.in, 24, !annotation !3
  %op3469.i = or disjoint i64 %op3458.i, %z3461.i
  %t3473.i913 = trunc i64 %op3469.i to i32, !annotation !3
  br label %ifend3592.i, !annotation !3

ifend3592.i:                                      ; preds = %ifend1693.i, %then3392.i
  %vid1187.i303.1 = phi i32 [ %t3473.i913, %then3392.i ], [ %vid1187.i303.0, %ifend1693.i ]
  br i1 %cmp905.i, label %then4287.i, label %ifend4376.i, !annotation !3

then4287.i:                                       ; preds = %ifend3592.i
  %shr3695.i = lshr i64 %z1578.i, 8, !annotation !3
  %t3720.i = and i64 %shr3695.i, 255
  %t3727.i = and i64 %shr2789.i, 255
  %t3520.i = zext nneg i32 %261 to i64
  %op3548.i = add nuw nsw i64 %t2632.i, %t3520.i, !annotation !3
  %267 = lshr i64 %op3548.i, 8
  %vid1048.i.0.in.v = add nuw nsw i64 %t3727.i, %267
  %vid1048.i.0.in = add nuw nsw i64 %t3720.i, %vid1048.i.0.in.v
  %cmp3909.i = icmp samesign ugt i64 %vid1048.i.0.in, 255, !annotation !3
  %shr3895.i = lshr i64 %z1578.i, 16, !annotation !3
  %t3920.i = and i64 %shr3895.i, 255
  %t3927.i = and i64 %shr2989.i, 255
  %op4020.i = zext i1 %cmp3909.i to i64
  %vid1056.i.0.in.v = add nuw nsw i64 %t3927.i, %op4020.i
  %vid1056.i.0.in = add nuw nsw i64 %t3920.i, %vid1056.i.0.in.v
  %shr4095.i = lshr i64 %z1578.i, 24, !annotation !3
  %shr4075.i.mask = lshr i64 %vid1056.i.0.in, 8
  %shr4095.i.pn = add nuw nsw i64 %shr4095.i, %shr3189.i
  %vid1064.i.0.in = add nuw nsw i64 %shr4095.i.pn, %shr4075.i.mask
  %z4330.i = and i64 %op3548.i, 255, !annotation !3
  %z4334.i857 = shl nuw nsw i64 %vid1048.i.0.in, 8, !annotation !3
  %shl4338.i = and i64 %z4334.i857, 65280, !annotation !3
  %op4342.i = or disjoint i64 %shl4338.i, %z4330.i
  %z4345.i = shl nuw nsw i64 %vid1056.i.0.in, 16, !annotation !3
  %shl4349.i = and i64 %z4345.i, 16711680, !annotation !3
  %op4353.i = or disjoint i64 %op4342.i, %shl4349.i
  %z4356.i = shl nuw nsw i64 %vid1064.i.0.in, 24, !annotation !3
  %op4364.i = or disjoint i64 %op4353.i, %z4356.i
  %t4368.i = trunc i64 %op4364.i to i32, !annotation !3
  br label %ifend4376.i, !annotation !3

ifend4376.i:                                      ; preds = %ifend3592.i, %then4287.i
  %vid1187.i303.2 = phi i32 [ %t4368.i, %then4287.i ], [ %vid1187.i303.1, %ifend3592.i ]
  %cmp4394.i.not = or i1 %cmp694.i, %cmp801.i.not, !annotation !3
  %t4389.i = mul i32 %t1576.i, %t1414.i, !annotation !3
  %vid1187.i303.3 = select i1 %cmp4394.i.not, i32 %vid1187.i303.2, i32 %t4389.i
  %268 = and i32 %t1576.i, 31, !annotation !3
  %amt4415.i = zext nneg i32 %268 to i64, !annotation !3
  %cmp4425.i.not = or i1 %cmp676.i, %cmp801.i.not, !annotation !3
  %shr4416.i = lshr i64 %vid557.i313.0, %amt4415.i, !annotation !3
  %t4420.i = trunc nuw i64 %shr4416.i to i32, !annotation !3
  %vid1187.i303.4 = select i1 %cmp4425.i.not, i32 %vid1187.i303.3, i32 %t4420.i
  %cmp4442.i.not = or i1 %cmp682.i, %cmp801.i.not, !annotation !3
  %sh4457.i = shl nuw i64 %vid557.i313.0, 32, !annotation !3
  %sa4458.i = ashr exact i64 %sh4457.i, 32, !annotation !3
  %asr.i846 = ashr i64 %sa4458.i, %amt4415.i, !annotation !3
  %t4462.i = trunc nsw i64 %asr.i846 to i32, !annotation !3
  %vid1187.i303.5 = select i1 %cmp4442.i.not, i32 %vid1187.i303.4, i32 %t4462.i
  %shl4480.i = shl nuw nsw i64 %vid557.i313.0, %amt4415.i, !annotation !3
  %t4484.i656 = trunc i64 %shl4480.i to i32, !annotation !3
  %vid1187.i303.6 = select i1 %cmp923.i, i32 %t4484.i656, i32 %vid1187.i303.5
  %t4514.i = xor i32 %t1576.i, %t1414.i, !annotation !3
  %vid1187.i303.7 = select i1 %cmp917.i, i32 %t4514.i, i32 %vid1187.i303.6
  %269 = or i32 %t1576.i, %t1414.i, !annotation !3
  %t4582.i = xor i32 %269, -1, !annotation !3
  %vid1187.i303.8 = select i1 %cmp899.i, i32 %t4582.i, i32 %vid1187.i303.7
  %270 = and i32 %t1576.i, %t1414.i, !annotation !3
  %t4605.i = xor i32 %270, -1, !annotation !3
  %vid1187.i303.9 = select i1 %cmp893.i, i32 %270, i32 %vid1187.i303.8
  %vid1187.i303.10 = select i1 %cmp887.i, i32 %269, i32 %vid1187.i303.9
  %vid1187.i303.11 = select i1 %cmp881.i, i32 %t4605.i, i32 %vid1187.i303.10
  %t4754.i = select i1 %vid589.i310.0, i32 %op503.i, i32 %t1576.i, !annotation !3
  switch i64 %cnd1003.i, label %ifend5167.i [
    i64 3, label %then4770.i
    i64 7, label %then4842.i
    i64 2, label %then4890.i
    i64 1, label %then4963.i
    i64 0, label %ifend5067.i.thread
    i64 4, label %then5074.i
    i64 5, label %then5100.i
    i64 6, label %then5129.i
  ]

then4770.i:                                       ; preds = %ifend4376.i
  %cmp4781.i = icmp ult i32 %t1576.i, -65536, !annotation !3
  br i1 %cmp4781.i, label %t_then4784.i, label %t_else4785.i, !annotation !3

t_then4784.i:                                     ; preds = %then4770.i
  %op4776.i = and i64 %z1578.i, 268435455, !annotation !3
  %pa4788.i = sub nuw nsw i64 1869544032252, %op4776.i, !annotation !3
  %p4789.i = inttoptr i64 %pa4788.i to ptr, !annotation !3
  %ld4790.i = load i32, ptr %p4789.i, align 1, !annotation !3
  br label %ifend5167.i, !annotation !3

t_else4785.i:                                     ; preds = %then4770.i
  %271 = call i64 @tc_mods_mmio_read(i64 1869275596800, i64 268435456, i64 %z1578.i), !annotation !3
  %272 = trunc i64 %271 to i32, !annotation !3
  br label %ifend5167.i, !annotation !3

then4842.i:                                       ; preds = %ifend4376.i
  %cmp4848.i = icmp ult i32 %t1576.i, -65536, !annotation !3
  br i1 %cmp4848.i, label %then4851.i, label %next4852.i, !annotation !3

then4851.i:                                       ; preds = %then4842.i
  %op4857.i = and i64 %z1578.i, 268435455, !annotation !3
  %op4860.i = sub nsw i64 268435452, %op4857.i, !annotation !3
  %m4861.i813 = and i64 %op4860.i, 4294967295, !annotation !3
  %pa4862.i = add nuw nsw i64 %m4861.i813, 1869275596800, !annotation !3
  %p4863.i = inttoptr i64 %pa4862.i to ptr, !annotation !3
  store i32 %t1414.i, ptr %p4863.i, align 1, !annotation !3
  store i32 0, ptr inttoptr (i64 1869275596796 to ptr), align 4, !annotation !3
  br label %ifend5167.i, !annotation !3

next4852.i:                                       ; preds = %then4842.i
  call void @tc_mods_mmio_write(i64 1869275596800, i64 268435456, i64 %z1578.i, i64 %vid557.i313.0), !annotation !3
  br label %ifend5167.i, !annotation !3

then4890.i:                                       ; preds = %ifend4376.i
  %cmp4901.i = icmp ult i32 %t1576.i, -65536, !annotation !3
  br i1 %cmp4901.i, label %t_then4904.i, label %t_else4905.i, !annotation !3

t_then4904.i:                                     ; preds = %then4890.i
  %op4896.i = and i64 %z1578.i, 16777215, !annotation !3
  %pa4908.i = sub nuw nsw i64 1875419072508, %op4896.i, !annotation !3
  %p4909.i = inttoptr i64 %pa4908.i to ptr, !annotation !3
  %ld4910.i = load i32, ptr %p4909.i, align 1, !annotation !3
  br label %ifend5167.i, !annotation !3

t_else4905.i:                                     ; preds = %then4890.i
  %273 = call i64 @tc_mods_mmio_read(i64 1875402295296, i64 16777216, i64 %z1578.i), !annotation !3
  %274 = trunc i64 %273 to i32, !annotation !3
  br label %ifend5167.i, !annotation !3

then4963.i:                                       ; preds = %ifend4376.i
  %op4969.i = and i64 %z1578.i, 16777215, !annotation !3
  %pa4971.i = sub nuw nsw i64 1875419072510, %op4969.i, !annotation !3
  %p4972.i = inttoptr i64 %pa4971.i to ptr, !annotation !3
  %ld4973.i = load i16, ptr %p4972.i, align 1, !annotation !3
  %275 = zext i16 %ld4973.i to i32
  br label %ifend5167.i, !annotation !3

ifend5067.i.thread:                               ; preds = %ifend4376.i
  %op5025.i = and i64 %z1578.i, 16777215, !annotation !3
  %pa5027.i = sub nuw nsw i64 1875419072511, %op5025.i, !annotation !3
  %p5028.i = inttoptr i64 %pa5027.i to ptr, !annotation !3
  %ld5029.i = load i8, ptr %p5028.i, align 1, !annotation !3
  %276 = zext i8 %ld5029.i to i32
  br label %ifend5167.i

then5074.i:                                       ; preds = %ifend4376.i
  %op5080.i = and i64 %z1578.i, 16777215, !annotation !3
  %pa5085.i = sub nuw nsw i64 1875419072511, %op5080.i, !annotation !3
  %p5086.i = inttoptr i64 %pa5085.i to ptr, !annotation !3
  %t5092.i = trunc i64 %vid557.i313.0 to i8, !annotation !3
  store i8 %t5092.i, ptr %p5086.i, align 1, !annotation !3
  br label %ifend5167.i

then5100.i:                                       ; preds = %ifend4376.i
  %op5106.i = and i64 %z1578.i, 16777215, !annotation !3
  %op5109.i = sub nsw i64 16777214, %op5106.i, !annotation !3
  %m5110.i = and i64 %op5109.i, 4294967295, !annotation !3
  %pa5111.i = add nuw nsw i64 %m5110.i, 1875402295296, !annotation !3
  %p5112.i786 = inttoptr i64 %pa5111.i to ptr, !annotation !3
  %t5118.i790 = trunc i64 %vid557.i313.0 to i16, !annotation !3
  store i16 %t5118.i790, ptr %p5112.i786, align 1, !annotation !3
  store i16 0, ptr inttoptr (i64 1875402295294 to ptr), align 2, !annotation !3
  br label %ifend5167.i

then5129.i:                                       ; preds = %ifend4376.i
  %cmp5135.i = icmp ult i32 %t1576.i, -65536, !annotation !3
  br i1 %cmp5135.i, label %then5138.i, label %next5139.i, !annotation !3

then5138.i:                                       ; preds = %then5129.i
  %op5144.i = and i64 %z1578.i, 16777215, !annotation !3
  %op5147.i = sub nsw i64 16777212, %op5144.i, !annotation !3
  %m5148.i = and i64 %op5147.i, 4294967295, !annotation !3
  %pa5149.i = add nuw nsw i64 %m5148.i, 1875402295296, !annotation !3
  %p5150.i = inttoptr i64 %pa5149.i to ptr, !annotation !3
  store i32 %t1414.i, ptr %p5150.i, align 1, !annotation !3
  store i32 0, ptr inttoptr (i64 1875402295292 to ptr), align 4, !annotation !3
  br label %ifend5167.i, !annotation !3

next5139.i:                                       ; preds = %then5129.i
  call void @tc_mods_mmio_write(i64 1875402295296, i64 16777216, i64 %z1578.i, i64 %vid557.i313.0), !annotation !3
  br label %ifend5167.i, !annotation !3

ifend5167.i:                                      ; preds = %ifend4376.i, %then4963.i, %next4852.i, %then4851.i, %t_then4904.i, %t_else4905.i, %t_then4784.i, %t_else4785.i, %ifend5067.i.thread, %then5100.i, %then5074.i, %then5138.i, %next5139.i
  %vid1268.i230.03297330033053311 = phi i32 [ %276, %ifend5067.i.thread ], [ 0, %then5100.i ], [ 0, %then5074.i ], [ 0, %ifend4376.i ], [ 0, %then5138.i ], [ 0, %next5139.i ], [ %272, %t_else4785.i ], [ %ld4790.i, %t_then4784.i ], [ %ld4910.i, %t_then4904.i ], [ %274, %t_else4905.i ], [ 0, %then4851.i ], [ 0, %next4852.i ], [ %275, %then4963.i ]
  %cnd5196.i = select i1 %cmp946.i, i64 %m670.i, i64 8
  %cmp5210.i = icmp eq i64 %cnd5196.i, 2, !annotation !3
  %cmp5216.i = icmp eq i64 %cnd5196.i, 3, !annotation !3
  %cmp5222.i = icmp eq i64 %cnd5196.i, 4, !annotation !3
  %cmp5228.i = icmp eq i64 %cnd5196.i, 5, !annotation !3
  %cmp5234.i = icmp eq i64 %cnd5196.i, 6, !annotation !3
  %cmp5240.i = icmp eq i64 %cnd5196.i, 7, !annotation !3
  %spec.select = select i1 %cmp5240.i, i32 %__stv_1699.i.03374, i32 0
  %shr5298.i773 = lshr i64 %mmv527.i, 32, !annotation !3
  %277 = trunc nuw i64 %shr5298.i773 to i32, !annotation !3
  %t5323.i = select i1 %cmp5234.i, i32 %277, i32 0, !annotation !3
  br i1 %cmp635.i.not, label %ifend5467.i, label %then5339.i, !annotation !3

then5339.i:                                       ; preds = %ifend5167.i
  %cmp5204.i = icmp eq i64 %cnd5196.i, 1, !annotation !3
  %278 = and i64 %cnd5196.i, 14, !annotation !3
  %op5368.i3255 = icmp eq i64 %278, 6, !annotation !3
  %op5399.i3258 = icmp samesign ult i64 %cnd1003.i, 4, !annotation !3
  %279 = or i1 %op5399.i3258, %op5368.i3255, !annotation !3
  %280 = or i1 %cmp5204.i, %279, !annotation !3
  %281 = or i1 %cmp5216.i, %280, !annotation !3
  %282 = or i1 %cmp5228.i, %281, !annotation !3
  %op5430.i3261 = or i1 %cmp954.i, %282, !annotation !3
  %283 = xor i1 %op5430.i3261, true, !annotation !3
  br label %ifend5467.i, !annotation !3

ifend5467.i:                                      ; preds = %ifend5167.i, %then5339.i
  %vid1394.i219.0 = phi i1 [ %283, %then5339.i ], [ true, %ifend5167.i ]
  %284 = trunc i64 %mmv527.i to i32, !annotation !3
  %285 = select i1 %cmp5228.i, i32 %284, i32 0
  %vid1398.i217.0 = or i32 %285, %__stv_1691.i.03373
  br i1 %cmp5222.i, label %ifend5537.i.thread, label %ifend5537.i, !annotation !3

ifend5537.i.thread:                               ; preds = %ifend5467.i
  %mmv5529.i = call i64 @llvm.umin.i64(i64 %vid557.i313.0, i64 7), !annotation !3
  %op5530.i = shl nuw nsw i64 %mmv5529.i, 3
  %pa5531.i = add nuw nsw i64 %op5530.i, 1864693253625, !annotation !3
  %p5532.i = inttoptr i64 %pa5531.i to ptr, !annotation !3
  store i64 %z1578.i, ptr %p5532.i, align 1, !annotation !3
  br label %ifend5632.i

ifend5537.i:                                      ; preds = %ifend5467.i
  %ld5541.i692 = load i16, ptr inttoptr (i64 1864705642544 to ptr), align 16, !annotation !3
  %286 = and i16 %ld5541.i692, 4095, !annotation !3
  %ld5550.i696 = load i16, ptr inttoptr (i64 1864705642546 to ptr), align 2, !annotation !3
  %287 = and i16 %ld5550.i696, 4095, !annotation !3
  %cmp5566.i.not = icmp ne i16 %286, %287, !annotation !3
  %brmerge.not = and i1 %cmp5216.i, %cmp5566.i.not
  br i1 %brmerge.not, label %then5586.i, label %ifend5632.i, !annotation !3

then5586.i:                                       ; preds = %ifend5537.i
  %z5559.i = zext nneg i16 %286 to i64, !annotation !3
  %pa5591.i = add nuw nsw i64 %z5559.i, 1864705638448, !annotation !3
  %p5592.i = inttoptr i64 %pa5591.i to ptr, !annotation !3
  %ld5593.i = load i16, ptr %p5592.i, align 1, !annotation !3
  %op5627.i = add nuw nsw i16 %286, 8
  store i16 %op5627.i, ptr inttoptr (i64 1864705642544 to ptr), align 16, !annotation !3
  %288 = and i16 %ld5593.i, -255, !annotation !3
  %289 = zext i16 %288 to i32
  %290 = or i32 %__stv_1691.i.03373, %289
  br label %ifend5632.i, !annotation !3

ifend5632.i:                                      ; preds = %ifend5537.i.thread, %ifend5537.i, %then5586.i
  %vid1415.i.0 = phi i32 [ %290, %then5586.i ], [ %vid1398.i217.0, %ifend5537.i ], [ %vid1398.i217.0, %ifend5537.i.thread ]
  br i1 %vid1394.i219.0, label %ifend5991.i, label %then5779.i, !annotation !3

then5779.i:                                       ; preds = %ifend5632.i
  %spec.select3278 = select i1 %cmp5216.i, i32 %vid1415.i.0, i32 %vid1398.i217.0
  %t5816.i = shl nuw nsw i64 %t629.i, 2
  %vid1343.i.0 = select i1 %cmp970.i.not, i32 %vid1268.i230.03297330033053311, i32 %vid1187.i303.11
  %op5959.i = or i32 %spec.select3278, %spec.select
  %vid1469.i.0 = select i1 %cmp946.i, i32 %op5959.i, i32 %vid1343.i.0
  %pa5980.i = sub nuw nsw i64 1864211499260, %t5816.i, !annotation !3
  %p5981.i = inttoptr i64 %pa5980.i to ptr, !annotation !3
  store i32 %vid1469.i.0, ptr %p5981.i, align 4, !annotation !3
  store i32 0, ptr inttoptr (i64 1864211499004 to ptr), align 4, !annotation !3
  br label %ifend5991.i, !annotation !3

ifend5991.i:                                      ; preds = %ifend5632.i, %then5779.i
  %z6000.i = zext i1 %cmp5210.i to i64, !annotation !3
  store i64 %z6000.i, ptr inttoptr (i64 1864638857232 to ptr), align 16, !annotation !3
  %op6036.i = add i64 %g.cycle.23376, 1, !annotation !3
  %exitcond.not = icmp eq i64 %op6036.i, %mmv64.i
  br i1 %exitcond.not, label %exit77.i, label %body76.i, !annotation !3

then6061.i:                                       ; preds = %exit77.i
  %op6064.i = add i64 %burst_cycles.i.03394, -1
  %mmv6066.i = call i64 @llvm.smax.i64(i64 %op6064.i, i64 1)
  br label %ifend6067.i

next6062.i:                                       ; preds = %exit77.i
  %op6069.i = add i64 %burst_cycles.i.03394, 1
  br label %ifend6067.i

ifend6067.i:                                      ; preds = %next6062.i, %then6061.i
  %burst_cycles.i.1 = phi i64 [ %mmv6066.i, %then6061.i ], [ %op6069.i, %next6062.i ]
  %q.i1114.pn.in3381 = sub i64 %op3.i1096, %original_start_time.i.1
  %q.i1114.pn3382 = udiv i64 %q.i1114.pn.in3381, 1000000
  %q6.i1118.pn.in3383 = mul i64 %q.i1114.pn3382, %speed.i.1
  %q6.i1118.pn3384 = udiv i64 %q6.i1118.pn.in3383, 1000000
  %run_target_cycle.i.03385 = add i64 %q6.i1118.pn3384, %orig_start_cycle.i.1
  %cmp6077.i3386 = icmp sgt i64 %g.cycle.2.lcssa, %run_target_cycle.i.03385
  br i1 %cmp6077.i3386, label %rhs6080.i.preheader, label %loop.i360.loopexit

rhs6080.i.preheader:                              ; preds = %ifend6067.i
  %invariant.op = sub i64 6802270473709551616, %original_start_time.i.1
  br label %rhs6080.i

body6073.i:                                       ; preds = %rhs6080.i
  call void @Sleep(i32 1)
  store i8 0, ptr inttoptr (i64 1864693253862 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253861 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253860 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693253859 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253858 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252352 to ptr), align 256
  store i8 1, ptr inttoptr (i64 1864693252353 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252354 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252355 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252356 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252357 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252358 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252359 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252360 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1864693252361 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252362 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252363 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252364 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252365 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252366 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252367 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252368 to ptr), align 16
  store i8 0, ptr inttoptr (i64 1864693252369 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253857 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253856 to ptr), align 32
  store i8 0, ptr inttoptr (i64 1864693253855 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253854 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253853 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253852 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693253851 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253850 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253849 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252370 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252371 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252372 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693252373 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252374 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252375 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252376 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1864693252377 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252378 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252379 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252380 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252381 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252382 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252383 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252384 to ptr), align 32
  store i8 0, ptr inttoptr (i64 1864693252385 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252386 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252387 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252388 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252389 to ptr), align 1
  %ld151.i.i = load i8, ptr inttoptr (i64 1864693252388 to ptr), align 4
  %291 = and i8 %ld151.i.i, 1
  %t156.i.i = zext nneg i8 %291 to i32
  store i32 %t156.i.i, ptr inttoptr (i64 1864693252390 to ptr), align 2
  store i32 %t156.i.i, ptr inttoptr (i64 1864693252394 to ptr), align 2
  %ld172.i.i = load i32, ptr inttoptr (i64 1864693252390 to ptr), align 2
  %t177.i.i = trunc i32 %ld172.i.i to i8
  store i8 %t177.i.i, ptr inttoptr (i64 1864693252398 to ptr), align 2
  store i8 %t177.i.i, ptr inttoptr (i64 1864693252399 to ptr), align 1
  %ld193.i.i = load i32, ptr inttoptr (i64 1864693252390 to ptr), align 2
  %292 = lshr i32 %ld193.i.i, 8
  %t202.i.i = trunc i32 %292 to i8
  store i8 %t202.i.i, ptr inttoptr (i64 1864693252400 to ptr), align 16
  store i8 %t202.i.i, ptr inttoptr (i64 1864693252401 to ptr), align 1
  %ld218.i.i = load i32, ptr inttoptr (i64 1864693252390 to ptr), align 2
  %293 = lshr i32 %ld218.i.i, 16
  %t228.i.i = trunc i32 %293 to i8
  store i8 %t228.i.i, ptr inttoptr (i64 1864693252402 to ptr), align 2
  store i8 %t228.i.i, ptr inttoptr (i64 1864693252403 to ptr), align 1
  %ld244.i.i = load i32, ptr inttoptr (i64 1864693252390 to ptr), align 2
  %294 = lshr i32 %ld244.i.i, 24
  %t254.i.i = trunc nuw i32 %294 to i8
  store i8 %t254.i.i, ptr inttoptr (i64 1864693252404 to ptr), align 4
  store i8 %t254.i.i, ptr inttoptr (i64 1864693252405 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253848 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1864693253847 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253846 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253845 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253844 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252406 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252407 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252408 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1864693252409 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252410 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252411 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252412 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693252413 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252414 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252415 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252416 to ptr), align 64
  store i8 1, ptr inttoptr (i64 1864693252417 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252418 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252419 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252420 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693252421 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252422 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252423 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253842 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253841 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253840 to ptr), align 16
  store i8 0, ptr inttoptr (i64 1864693253839 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253838 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253837 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253836 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693253833 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253832 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1864693253831 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253830 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253829 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253828 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693253827 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253826 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253825 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253824 to ptr), align 64
  store i8 0, ptr inttoptr (i64 1864693253823 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253822 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253821 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253820 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693253819 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253818 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253817 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253816 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1864693253815 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253814 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253813 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253812 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693253807 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253806 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253805 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253804 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252424 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1864693252425 to ptr), align 1
  store i8 4, ptr inttoptr (i64 1864693252426 to ptr), align 2
  store i8 4, ptr inttoptr (i64 1864693252427 to ptr), align 1
  %ld1071.i.i = load i32, ptr inttoptr (i64 1864693253799 to ptr), align 1
  store i32 %ld1071.i.i, ptr inttoptr (i64 1864693252428 to ptr), align 4
  store i32 %ld1071.i.i, ptr inttoptr (i64 1864693252432 to ptr), align 16
  %ld1091.i.i = load i8, ptr inttoptr (i64 1864693252426 to ptr), align 2
  %z1092.i.i = zext i8 %ld1091.i.i to i64
  %ld1098.i.i = load i32, ptr inttoptr (i64 1864693252428 to ptr), align 4
  %z1099.i.i = zext i32 %ld1098.i.i to i64
  %op1112.i.i = add nuw nsw i64 %z1099.i.i, %z1092.i.i
  %t1123.i.i = trunc i64 %op1112.i.i to i32
  store i32 %t1123.i.i, ptr inttoptr (i64 1864693252436 to ptr), align 4
  store i32 %t1123.i.i, ptr inttoptr (i64 1864693252440 to ptr), align 8
  %shr1133.i.i = lshr i64 %op1112.i.i, 32
  %t1141.i.i = trunc nuw nsw i64 %shr1133.i.i to i8
  store i8 %t1141.i.i, ptr inttoptr (i64 1864693253803 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252444 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252445 to ptr), align 1
  %ld1145.i.i = load i32, ptr inttoptr (i64 1864693253791 to ptr), align 1
  store i32 %ld1145.i.i, ptr inttoptr (i64 1864693252446 to ptr), align 2
  store i32 %ld1145.i.i, ptr inttoptr (i64 1864693252450 to ptr), align 2
  store i64 %g.time_component_last.2.lcssa, ptr inttoptr (i64 1864693252454 to ptr), align 2
  store i64 %g.time_component_last.2.lcssa, ptr inttoptr (i64 1864693252462 to ptr), align 2
  %ld1170.i.i = load i64, ptr inttoptr (i64 1864693252454 to ptr), align 2
  %t1173.i.i = trunc i64 %ld1170.i.i to i32
  store i32 %t1173.i.i, ptr inttoptr (i64 1864693252470 to ptr), align 2
  store i32 %t1173.i.i, ptr inttoptr (i64 1864693252474 to ptr), align 2
  %ld1189.i.i = load i64, ptr inttoptr (i64 1864693252454 to ptr), align 2
  %shr1190.i.i = lshr i64 %ld1189.i.i, 32
  %t1195.i.i = trunc nuw i64 %shr1190.i.i to i32
  store i32 %t1195.i.i, ptr inttoptr (i64 1864693252478 to ptr), align 2
  store i32 %t1195.i.i, ptr inttoptr (i64 1864693252482 to ptr), align 2
  store i8 2, ptr inttoptr (i64 1864693252486 to ptr), align 2
  store i8 2, ptr inttoptr (i64 1864693252487 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252488 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1864693252489 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693252491 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252490 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252495 to ptr), align 1
  %ld1230.i.i = load i8, ptr inttoptr (i64 1864693252488 to ptr), align 8
  %295 = and i8 %ld1230.i.i, 1
  %cmp1233.i.i.not = icmp eq i8 %295, 0
  br i1 %cmp1233.i.i.not, label %ifend1317.i.i, label %ifend1276.i.i

ifend1276.i.i:                                    ; preds = %body6073.i
  %ld1239.i.i = load i32, ptr inttoptr (i64 1864693253581 to ptr), align 1
  store i32 %ld1239.i.i, ptr inttoptr (i64 1864693252491 to ptr), align 1
  store i32 %ld1239.i.i, ptr inttoptr (i64 1864693252496 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1864693252490 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252495 to ptr), align 1
  br label %ifend1317.i.i

ifend1317.i.i:                                    ; preds = %body6073.i, %ifend1276.i.i
  %ld1319.i.i = load i32, ptr inttoptr (i64 1864693252491 to ptr), align 1
  store i32 %ld1319.i.i, ptr inttoptr (i64 1864693252500 to ptr), align 4
  store i32 %ld1319.i.i, ptr inttoptr (i64 1864693252504 to ptr), align 8
  %ld1339.i.i = load i32, ptr inttoptr (i64 1864693252500 to ptr), align 4
  %t1345.i.i = trunc i32 %ld1339.i.i to i16
  store i16 %t1345.i.i, ptr inttoptr (i64 1864693252508 to ptr), align 4
  store i16 %t1345.i.i, ptr inttoptr (i64 1864693252510 to ptr), align 2
  %ld1361.i.i = load i32, ptr inttoptr (i64 1864693252500 to ptr), align 4
  %296 = lshr i32 %ld1361.i.i, 28
  %297 = trunc nuw nsw i32 %296 to i8
  %t1369.i.i = and i8 %297, 1
  store i8 %t1369.i.i, ptr inttoptr (i64 1864693252512 to ptr), align 32
  store i8 %t1369.i.i, ptr inttoptr (i64 1864693252513 to ptr), align 1
  %ld1385.i.i = load i32, ptr inttoptr (i64 1864693252500 to ptr), align 4
  %298 = lshr i32 %ld1385.i.i, 8
  %299 = trunc i32 %298 to i8
  %t1393.i.i = and i8 %299, 15
  store i8 %t1393.i.i, ptr inttoptr (i64 1864693252514 to ptr), align 2
  store i8 %t1393.i.i, ptr inttoptr (i64 1864693252515 to ptr), align 1
  %ld1409.i.i = load i8, ptr inttoptr (i64 1864693252514 to ptr), align 2
  %300 = and i8 %ld1409.i.i, 15
  %m1411.i.i = zext nneg i8 %300 to i32
  %ld1413.i.i = load i8, ptr inttoptr (i64 1864693252486 to ptr), align 2
  %301 = and i8 %ld1413.i.i, 31
  %amt.i.i = zext nneg i8 %301 to i32
  %shl1418.i.i = shl i32 %m1411.i.i, %amt.i.i
  store i32 %shl1418.i.i, ptr inttoptr (i64 1864693252516 to ptr), align 4
  store i32 %shl1418.i.i, ptr inttoptr (i64 1864693252520 to ptr), align 8
  %ld1437.i.i = load i32, ptr inttoptr (i64 1864693252500 to ptr), align 4
  %302 = lshr i32 %ld1437.i.i, 16
  %303 = trunc i32 %302 to i8
  %t1445.i.i = and i8 %303, 15
  store i8 %t1445.i.i, ptr inttoptr (i64 1864693252524 to ptr), align 4
  store i8 %t1445.i.i, ptr inttoptr (i64 1864693252525 to ptr), align 1
  %ld1461.i.i = load i8, ptr inttoptr (i64 1864693252524 to ptr), align 4
  %304 = and i8 %ld1461.i.i, 15
  %m1463.i.i = zext nneg i8 %304 to i32
  %ld1465.i.i = load i8, ptr inttoptr (i64 1864693252486 to ptr), align 2
  %305 = and i8 %ld1465.i.i, 31
  %amt1470.i.i = zext nneg i8 %305 to i32
  %shl1471.i.i = shl i32 %m1463.i.i, %amt1470.i.i
  store i32 %shl1471.i.i, ptr inttoptr (i64 1864693252526 to ptr), align 2
  store i32 %shl1471.i.i, ptr inttoptr (i64 1864693252530 to ptr), align 2
  %ld1490.i.i = load i32, ptr inttoptr (i64 1864693252500 to ptr), align 4
  %306 = lshr i32 %ld1490.i.i, 20
  %307 = trunc i32 %306 to i8
  %t1498.i.i = and i8 %307, 15
  store i8 %t1498.i.i, ptr inttoptr (i64 1864693252534 to ptr), align 2
  store i8 %t1498.i.i, ptr inttoptr (i64 1864693252535 to ptr), align 1
  %ld1514.i.i = load i8, ptr inttoptr (i64 1864693252534 to ptr), align 2
  %308 = and i8 %ld1514.i.i, 15
  %cmp1518.i.i = icmp eq i8 %308, 0
  %t1521.i.i = zext i1 %cmp1518.i.i to i8
  store i8 %t1521.i.i, ptr inttoptr (i64 1864693252536 to ptr), align 8
  store i8 %t1521.i.i, ptr inttoptr (i64 1864693252537 to ptr), align 1
  %ld1537.i.i = load i8, ptr inttoptr (i64 1864693252536 to ptr), align 8
  %309 = and i8 %ld1537.i.i, 1
  %310 = xor i8 %309, 1
  store i8 %310, ptr inttoptr (i64 1864693252538 to ptr), align 2
  store i8 %310, ptr inttoptr (i64 1864693252539 to ptr), align 1
  %ld1560.i.i = load i8, ptr inttoptr (i64 1864693252534 to ptr), align 2
  %311 = and i8 %ld1560.i.i, 15
  %m1562.i.i = zext nneg i8 %311 to i32
  %ld1564.i.i = load i8, ptr inttoptr (i64 1864693252486 to ptr), align 2
  %312 = and i8 %ld1564.i.i, 31
  %amt1569.i.i = zext nneg i8 %312 to i32
  %shl1570.i.i = shl i32 %m1562.i.i, %amt1569.i.i
  store i32 %shl1570.i.i, ptr inttoptr (i64 1864693252540 to ptr), align 4
  store i32 %shl1570.i.i, ptr inttoptr (i64 1864693252544 to ptr), align 64
  %ld1589.i.i = load i32, ptr inttoptr (i64 1864693252500 to ptr), align 4
  %313 = lshr i32 %ld1589.i.i, 24
  %314 = trunc nuw i32 %313 to i8
  %t1597.i.i = and i8 %314, 15
  store i8 %t1597.i.i, ptr inttoptr (i64 1864693252548 to ptr), align 4
  store i8 %t1597.i.i, ptr inttoptr (i64 1864693252549 to ptr), align 1
  %ld1613.i.i = load i8, ptr inttoptr (i64 1864693252548 to ptr), align 4
  %315 = and i8 %ld1613.i.i, 15
  store i8 %315, ptr inttoptr (i64 1864693252550 to ptr), align 2
  store i8 %315, ptr inttoptr (i64 1864693252551 to ptr), align 1
  %ld1633.i.i = load i8, ptr inttoptr (i64 1864693252550 to ptr), align 2
  %316 = and i8 %ld1633.i.i, 1
  store i8 %316, ptr inttoptr (i64 1864693252552 to ptr), align 8
  store i8 %316, ptr inttoptr (i64 1864693252553 to ptr), align 1
  %shr1661.i.i = lshr i8 %ld1633.i.i, 1
  %op1664.i.i = and i8 %shr1661.i.i, 1
  store i8 %op1664.i.i, ptr inttoptr (i64 1864693252554 to ptr), align 2
  store i8 %op1664.i.i, ptr inttoptr (i64 1864693252555 to ptr), align 1
  %shr1686.i.i = lshr i8 %ld1633.i.i, 2
  %op1689.i.i = and i8 %shr1686.i.i, 1
  store i8 %op1689.i.i, ptr inttoptr (i64 1864693252556 to ptr), align 4
  store i8 %op1689.i.i, ptr inttoptr (i64 1864693252557 to ptr), align 1
  %317 = lshr i8 %ld1633.i.i, 3
  %318 = and i8 %317, 1
  store i8 %318, ptr inttoptr (i64 1864693252558 to ptr), align 2
  store i8 %318, ptr inttoptr (i64 1864693252559 to ptr), align 1
  %ld1733.i.i = load i8, ptr inttoptr (i64 1864693252548 to ptr), align 4
  %319 = and i8 %ld1733.i.i, 15
  store i8 %319, ptr inttoptr (i64 1864693252560 to ptr), align 16
  store i8 %319, ptr inttoptr (i64 1864693252561 to ptr), align 1
  %ld1753.i.i = load i8, ptr inttoptr (i64 1864693252560 to ptr), align 16
  %320 = and i8 %ld1753.i.i, 7
  %cmp1761.i.i = icmp eq i8 %320, 0
  %t1767.i.i = zext i1 %cmp1761.i.i to i8
  store i8 %t1767.i.i, ptr inttoptr (i64 1864693252562 to ptr), align 2
  store i8 %t1767.i.i, ptr inttoptr (i64 1864693252563 to ptr), align 1
  %cmp1774.i.i = icmp eq i8 %320, 1
  %t1780.i.i = zext i1 %cmp1774.i.i to i8
  store i8 %t1780.i.i, ptr inttoptr (i64 1864693252564 to ptr), align 4
  store i8 %t1780.i.i, ptr inttoptr (i64 1864693252565 to ptr), align 1
  %cmp1787.i.i = icmp eq i8 %320, 2
  %t1793.i.i = zext i1 %cmp1787.i.i to i8
  store i8 %t1793.i.i, ptr inttoptr (i64 1864693252566 to ptr), align 2
  store i8 %t1793.i.i, ptr inttoptr (i64 1864693252567 to ptr), align 1
  %cmp1800.i.i = icmp eq i8 %320, 3
  %t1806.i.i = zext i1 %cmp1800.i.i to i8
  store i8 %t1806.i.i, ptr inttoptr (i64 1864693252568 to ptr), align 8
  store i8 %t1806.i.i, ptr inttoptr (i64 1864693252569 to ptr), align 1
  %cmp1813.i.i = icmp eq i8 %320, 4
  %t1819.i.i = zext i1 %cmp1813.i.i to i8
  store i8 %t1819.i.i, ptr inttoptr (i64 1864693253808 to ptr), align 16
  %cmp1821.i.i = icmp eq i8 %320, 5
  %t1827.i.i = zext i1 %cmp1821.i.i to i8
  store i8 %t1827.i.i, ptr inttoptr (i64 1864693253809 to ptr), align 1
  %cmp1829.i.i = icmp eq i8 %320, 6
  %t1835.i.i = zext i1 %cmp1829.i.i to i8
  store i8 %t1835.i.i, ptr inttoptr (i64 1864693253810 to ptr), align 2
  %cmp1837.i.i = icmp eq i8 %320, 7
  %t1843.i.i = zext i1 %cmp1837.i.i to i8
  store i8 %t1843.i.i, ptr inttoptr (i64 1864693253811 to ptr), align 1
  %ld1845.i.i = load i8, ptr inttoptr (i64 1864693252560 to ptr), align 16
  %321 = and i8 %ld1845.i.i, 1
  store i8 %321, ptr inttoptr (i64 1864693252570 to ptr), align 2
  store i8 %321, ptr inttoptr (i64 1864693252571 to ptr), align 1
  %shr1873.i.i = lshr i8 %ld1845.i.i, 1
  %op1876.i.i = and i8 %shr1873.i.i, 1
  store i8 %op1876.i.i, ptr inttoptr (i64 1864693252572 to ptr), align 4
  store i8 %op1876.i.i, ptr inttoptr (i64 1864693252573 to ptr), align 1
  %shr1898.i.i = lshr i8 %ld1845.i.i, 2
  %op1901.i.i = and i8 %shr1898.i.i, 1
  store i8 %op1901.i.i, ptr inttoptr (i64 1864693252574 to ptr), align 2
  store i8 %op1901.i.i, ptr inttoptr (i64 1864693252575 to ptr), align 1
  %322 = lshr i8 %ld1845.i.i, 3
  %323 = and i8 %322, 1
  store i8 %323, ptr inttoptr (i64 1864693252576 to ptr), align 32
  store i8 %323, ptr inttoptr (i64 1864693252577 to ptr), align 1
  %ld1945.i.i = load i8, ptr inttoptr (i64 1864693252568 to ptr), align 8
  %ld1949.i.i = load i8, ptr inttoptr (i64 1864693252576 to ptr), align 32
  %324 = and i8 %ld1945.i.i, 1
  %op1954.i.i3195 = and i8 %324, %ld1949.i.i
  store i8 %op1954.i.i3195, ptr inttoptr (i64 1864693252578 to ptr), align 2
  store i8 %op1954.i.i3195, ptr inttoptr (i64 1864693252579 to ptr), align 1
  %ld1973.i.i = load i8, ptr inttoptr (i64 1864693252562 to ptr), align 2
  %ld1977.i.i = load i8, ptr inttoptr (i64 1864693252576 to ptr), align 32
  %325 = and i8 %ld1973.i.i, 1
  %op1982.i.i3196 = and i8 %325, %ld1977.i.i
  %t1985.i.i = zext nneg i8 %op1982.i.i3196 to i32
  store i32 %t1985.i.i, ptr inttoptr (i64 1864693252580 to ptr), align 4
  store i32 %t1985.i.i, ptr inttoptr (i64 1864693252584 to ptr), align 8
  %ld2001.i.i = load i8, ptr inttoptr (i64 1864693252564 to ptr), align 4
  %ld2005.i.i = load i8, ptr inttoptr (i64 1864693252576 to ptr), align 32
  %326 = and i8 %ld2001.i.i, 1
  %op2010.i.i3197 = and i8 %326, %ld2005.i.i
  %t2013.i.i = zext nneg i8 %op2010.i.i3197 to i32
  store i32 %t2013.i.i, ptr inttoptr (i64 1864693252588 to ptr), align 4
  store i32 %t2013.i.i, ptr inttoptr (i64 1864693252592 to ptr), align 16
  %ld2029.i.i = load i8, ptr inttoptr (i64 1864693252566 to ptr), align 2
  %ld2033.i.i = load i8, ptr inttoptr (i64 1864693252576 to ptr), align 32
  %327 = and i8 %ld2029.i.i, 1
  %op2038.i.i3198 = and i8 %327, %ld2033.i.i
  store i8 %op2038.i.i3198, ptr inttoptr (i64 1864693252596 to ptr), align 4
  store i8 %op2038.i.i3198, ptr inttoptr (i64 1864693252597 to ptr), align 1
  %ld2057.i.i = load i8, ptr inttoptr (i64 1864693252570 to ptr), align 2
  %328 = and i8 %ld2057.i.i, 1
  %ld2061.i.i = load i8, ptr inttoptr (i64 1864693252572 to ptr), align 4
  %329 = shl i8 %ld2061.i.i, 1
  %330 = and i8 %329, 2
  %op2072.i.i3199 = or disjoint i8 %330, %328
  %ld2075.i.i = load i8, ptr inttoptr (i64 1864693252574 to ptr), align 2
  %331 = shl i8 %ld2075.i.i, 2
  %332 = and i8 %331, 4
  %op2086.i.i3200 = or disjoint i8 %op2072.i.i3199, %332
  store i8 %op2086.i.i3200, ptr inttoptr (i64 1864693252598 to ptr), align 2
  store i8 %op2086.i.i3200, ptr inttoptr (i64 1864693252599 to ptr), align 1
  %ld2108.i.i = load i8, ptr inttoptr (i64 1864693252576 to ptr), align 32
  %333 = and i8 %ld2108.i.i, 1
  %cmp2114.i.i.not = icmp eq i8 %333, 0
  br i1 %cmp2114.i.i.not, label %t_else2118.i.i, label %t_end2119.i.i

t_else2118.i.i:                                   ; preds = %ifend1317.i.i
  %ld2121.i.i = load i8, ptr inttoptr (i64 1864693252598 to ptr), align 2
  %334 = and i8 %ld2121.i.i, 7
  %m2123.i.i = zext nneg i8 %334 to i64
  br label %t_end2119.i.i

t_end2119.i.i:                                    ; preds = %ifend1317.i.i, %t_else2118.i.i
  %cnd2128.i.i = phi i64 [ %m2123.i.i, %t_else2118.i.i ], [ 8, %ifend1317.i.i ]
  %cmp2130.i.i = icmp eq i64 %cnd2128.i.i, 0
  %t2136.i.i = zext i1 %cmp2130.i.i to i8
  store i8 %t2136.i.i, ptr inttoptr (i64 1864693252600 to ptr), align 8
  store i8 %t2136.i.i, ptr inttoptr (i64 1864693252601 to ptr), align 1
  %cmp2143.i.i = icmp eq i64 %cnd2128.i.i, 1
  %t2149.i.i = zext i1 %cmp2143.i.i to i8
  store i8 %t2149.i.i, ptr inttoptr (i64 1864693252602 to ptr), align 2
  store i8 %t2149.i.i, ptr inttoptr (i64 1864693252603 to ptr), align 1
  %cmp2156.i.i = icmp eq i64 %cnd2128.i.i, 2
  %t2162.i.i = zext i1 %cmp2156.i.i to i8
  store i8 %t2162.i.i, ptr inttoptr (i64 1864693252604 to ptr), align 4
  store i8 %t2162.i.i, ptr inttoptr (i64 1864693252605 to ptr), align 1
  %cmp2169.i.i = icmp eq i64 %cnd2128.i.i, 3
  %t2175.i.i = zext i1 %cmp2169.i.i to i8
  store i8 %t2175.i.i, ptr inttoptr (i64 1864693252606 to ptr), align 2
  store i8 %t2175.i.i, ptr inttoptr (i64 1864693252607 to ptr), align 1
  %cmp2182.i.i = icmp eq i64 %cnd2128.i.i, 4
  %t2188.i.i = zext i1 %cmp2182.i.i to i8
  store i8 %t2188.i.i, ptr inttoptr (i64 1864693252608 to ptr), align 512
  store i8 %t2188.i.i, ptr inttoptr (i64 1864693252609 to ptr), align 1
  %cmp2195.i.i = icmp eq i64 %cnd2128.i.i, 5
  %t2201.i.i = zext i1 %cmp2195.i.i to i8
  store i8 %t2201.i.i, ptr inttoptr (i64 1864693252610 to ptr), align 2
  store i8 %t2201.i.i, ptr inttoptr (i64 1864693252611 to ptr), align 1
  %cmp2208.i.i = icmp eq i64 %cnd2128.i.i, 6
  %t2214.i.i = zext i1 %cmp2208.i.i to i8
  store i8 %t2214.i.i, ptr inttoptr (i64 1864693252612 to ptr), align 4
  store i8 %t2214.i.i, ptr inttoptr (i64 1864693252613 to ptr), align 1
  %cmp2221.i.i = icmp eq i64 %cnd2128.i.i, 7
  %t2227.i.i = zext i1 %cmp2221.i.i to i8
  store i8 %t2227.i.i, ptr inttoptr (i64 1864693252614 to ptr), align 2
  store i8 %t2227.i.i, ptr inttoptr (i64 1864693252615 to ptr), align 1
  %ld2234.i.i = load i32, ptr inttoptr (i64 1864693252500 to ptr), align 4
  %335 = lshr i32 %ld2234.i.i, 29
  %336 = trunc nuw nsw i32 %335 to i8
  %t2242.i.i = and i8 %336, 3
  store i8 %t2242.i.i, ptr inttoptr (i64 1864693252616 to ptr), align 8
  store i8 %t2242.i.i, ptr inttoptr (i64 1864693252617 to ptr), align 1
  %ld2258.i.i = load i8, ptr inttoptr (i64 1864693252616 to ptr), align 8
  %337 = and i8 %ld2258.i.i, 3
  %cmp2266.i.i = icmp eq i8 %337, 0
  %t2272.i.i = zext i1 %cmp2266.i.i to i8
  store i8 %t2272.i.i, ptr inttoptr (i64 1864693252618 to ptr), align 2
  store i8 %t2272.i.i, ptr inttoptr (i64 1864693252619 to ptr), align 1
  %cmp2281.i.i = icmp eq i8 %337, 1
  %t2287.i.i = zext i1 %cmp2281.i.i to i8
  store i8 %t2287.i.i, ptr inttoptr (i64 1864693252620 to ptr), align 4
  store i8 %t2287.i.i, ptr inttoptr (i64 1864693252621 to ptr), align 1
  %cmp2296.i.i = icmp eq i8 %337, 2
  %t2302.i.i = zext i1 %cmp2296.i.i to i8
  store i8 %t2302.i.i, ptr inttoptr (i64 1864693252622 to ptr), align 2
  store i8 %t2302.i.i, ptr inttoptr (i64 1864693252623 to ptr), align 1
  %cmp2311.i.i = icmp eq i8 %337, 3
  %t2317.i.i = zext i1 %cmp2311.i.i to i8
  store i8 %t2317.i.i, ptr inttoptr (i64 1864693252624 to ptr), align 16
  store i8 %t2317.i.i, ptr inttoptr (i64 1864693252625 to ptr), align 1
  %ld2324.i.i = load i8, ptr inttoptr (i64 1864693252624 to ptr), align 16
  %338 = and i8 %ld2324.i.i, 1
  %339 = xor i8 %338, 1
  store i8 %339, ptr inttoptr (i64 1864693252626 to ptr), align 2
  store i8 %339, ptr inttoptr (i64 1864693252627 to ptr), align 1
  %ld2347.i.i = load i8, ptr inttoptr (i64 1864693252626 to ptr), align 2
  %340 = and i8 %ld2347.i.i, 1
  %cmp2353.i.i.not = icmp eq i8 %340, 0
  br i1 %cmp2353.i.i.not, label %t_else2357.i.i, label %t_end2358.i.i

t_else2357.i.i:                                   ; preds = %t_end2119.i.i
  %ld2360.i.i = load i8, ptr inttoptr (i64 1864693252548 to ptr), align 4
  %341 = and i8 %ld2360.i.i, 7
  %m2362.i.i = zext nneg i8 %341 to i64
  br label %t_end2358.i.i

t_end2358.i.i:                                    ; preds = %t_end2119.i.i, %t_else2357.i.i
  %cnd2367.i.i = phi i64 [ %m2362.i.i, %t_else2357.i.i ], [ 8, %t_end2119.i.i ]
  %cmp2369.i.i = icmp eq i64 %cnd2367.i.i, 0
  %t2375.i.i = zext i1 %cmp2369.i.i to i8
  store i8 %t2375.i.i, ptr inttoptr (i64 1864693252628 to ptr), align 4
  store i8 %t2375.i.i, ptr inttoptr (i64 1864693252629 to ptr), align 1
  %cmp2382.i.i = icmp eq i64 %cnd2367.i.i, 1
  %t2388.i.i = zext i1 %cmp2382.i.i to i8
  store i8 %t2388.i.i, ptr inttoptr (i64 1864693252630 to ptr), align 2
  store i8 %t2388.i.i, ptr inttoptr (i64 1864693252631 to ptr), align 1
  %cmp2395.i.i = icmp eq i64 %cnd2367.i.i, 2
  %t2401.i.i = zext i1 %cmp2395.i.i to i8
  store i8 %t2401.i.i, ptr inttoptr (i64 1864693252632 to ptr), align 8
  store i8 %t2401.i.i, ptr inttoptr (i64 1864693252633 to ptr), align 1
  %cmp2408.i.i = icmp eq i64 %cnd2367.i.i, 3
  %t2414.i.i = zext i1 %cmp2408.i.i to i8
  store i8 %t2414.i.i, ptr inttoptr (i64 1864693252634 to ptr), align 2
  store i8 %t2414.i.i, ptr inttoptr (i64 1864693252635 to ptr), align 1
  %cmp2421.i.i = icmp eq i64 %cnd2367.i.i, 4
  %t2427.i.i = zext i1 %cmp2421.i.i to i8
  store i8 %t2427.i.i, ptr inttoptr (i64 1864693252636 to ptr), align 4
  store i8 %t2427.i.i, ptr inttoptr (i64 1864693252637 to ptr), align 1
  %cmp2434.i.i = icmp eq i64 %cnd2367.i.i, 5
  %t2440.i.i = zext i1 %cmp2434.i.i to i8
  store i8 %t2440.i.i, ptr inttoptr (i64 1864693252638 to ptr), align 2
  store i8 %t2440.i.i, ptr inttoptr (i64 1864693252639 to ptr), align 1
  %cmp2447.i.i = icmp eq i64 %cnd2367.i.i, 6
  %t2453.i.i = zext i1 %cmp2447.i.i to i8
  store i8 %t2453.i.i, ptr inttoptr (i64 1864693252640 to ptr), align 32
  store i8 %t2453.i.i, ptr inttoptr (i64 1864693252641 to ptr), align 1
  %cmp2460.i.i = icmp eq i64 %cnd2367.i.i, 7
  %t2466.i.i = zext i1 %cmp2460.i.i to i8
  store i8 %t2466.i.i, ptr inttoptr (i64 1864693252642 to ptr), align 2
  store i8 %t2466.i.i, ptr inttoptr (i64 1864693252643 to ptr), align 1
  %ld2473.i.i = load i8, ptr inttoptr (i64 1864693252628 to ptr), align 4
  %ld2477.i.i = load i8, ptr inttoptr (i64 1864693252630 to ptr), align 2
  %342 = or i8 %ld2477.i.i, %ld2473.i.i
  %ld2485.i.i = load i8, ptr inttoptr (i64 1864693252632 to ptr), align 8
  %op2482.i.i32013203 = or i8 %342, %ld2485.i.i
  %op2490.i.i3202 = and i8 %op2482.i.i32013203, 1
  store i8 %op2490.i.i3202, ptr inttoptr (i64 1864693252644 to ptr), align 4
  store i8 %op2490.i.i3202, ptr inttoptr (i64 1864693252645 to ptr), align 1
  %ld2509.i.i = load i8, ptr inttoptr (i64 1864693252634 to ptr), align 2
  %ld2513.i.i = load i8, ptr inttoptr (i64 1864693252644 to ptr), align 4
  %343 = or i8 %ld2513.i.i, %ld2509.i.i
  %op2518.i.i3204 = and i8 %343, 1
  store i8 %op2518.i.i3204, ptr inttoptr (i64 1864693252646 to ptr), align 2
  store i8 %op2518.i.i3204, ptr inttoptr (i64 1864693252647 to ptr), align 1
  %ld2537.i.i = load i8, ptr inttoptr (i64 1864693252622 to ptr), align 2
  %ld2541.i.i = load i8, ptr inttoptr (i64 1864693252624 to ptr), align 16
  %344 = or i8 %ld2541.i.i, %ld2537.i.i
  %ld2549.i.i = load i8, ptr inttoptr (i64 1864693252620 to ptr), align 4
  %op2546.i.i32053207 = or i8 %344, %ld2549.i.i
  %op2554.i.i3206 = and i8 %op2546.i.i32053207, 1
  store i8 %op2554.i.i3206, ptr inttoptr (i64 1864693252648 to ptr), align 8
  store i8 %op2554.i.i3206, ptr inttoptr (i64 1864693252649 to ptr), align 1
  %ld2573.i.i = load i8, ptr inttoptr (i64 1864693252618 to ptr), align 2
  %ld2577.i.i = load i8, ptr inttoptr (i64 1864693252648 to ptr), align 8
  %345 = or i8 %ld2577.i.i, %ld2573.i.i
  %op2582.i.i3208 = and i8 %345, 1
  store i8 %op2582.i.i3208, ptr inttoptr (i64 1864693252650 to ptr), align 2
  store i8 %op2582.i.i3208, ptr inttoptr (i64 1864693252651 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693252653 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252652 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693252657 to ptr), align 1
  %ld2616.i.i = load i8, ptr inttoptr (i64 1864693252650 to ptr), align 2
  %346 = and i8 %ld2616.i.i, 1
  %cmp2619.i.i.not = icmp eq i8 %346, 0
  br i1 %cmp2619.i.i.not, label %ifend2704.i.i, label %ifend2663.i.i

ifend2663.i.i:                                    ; preds = %t_end2358.i.i
  %ld2625.i.i = load i32, ptr inttoptr (i64 1864693253603 to ptr), align 1
  store i32 %ld2625.i.i, ptr inttoptr (i64 1864693252653 to ptr), align 1
  store i32 %ld2625.i.i, ptr inttoptr (i64 1864693252658 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252652 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252657 to ptr), align 1
  br label %ifend2704.i.i

ifend2704.i.i:                                    ; preds = %t_end2358.i.i, %ifend2663.i.i
  %ld2706.i.i = load i8, ptr inttoptr (i64 1864693252653 to ptr), align 1
  %347 = and i8 %ld2706.i.i, 7
  store i8 %347, ptr inttoptr (i64 1864693252662 to ptr), align 2
  store i8 %347, ptr inttoptr (i64 1864693252663 to ptr), align 1
  %ld2727.i.i = load i8, ptr inttoptr (i64 1864693252662 to ptr), align 2
  %348 = and i8 %ld2727.i.i, 1
  store i8 %348, ptr inttoptr (i64 1864693252664 to ptr), align 8
  store i8 %348, ptr inttoptr (i64 1864693252665 to ptr), align 1
  %shr2756.i.i = lshr i8 %ld2727.i.i, 1
  %op2759.i.i = and i8 %shr2756.i.i, 1
  store i8 %op2759.i.i, ptr inttoptr (i64 1864693252666 to ptr), align 2
  store i8 %op2759.i.i, ptr inttoptr (i64 1864693252667 to ptr), align 1
  %349 = lshr i8 %ld2727.i.i, 2
  %350 = and i8 %349, 1
  store i8 %350, ptr inttoptr (i64 1864693252668 to ptr), align 4
  store i8 %350, ptr inttoptr (i64 1864693252669 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253843 to ptr), align 1
  %ld2821.i.i = load i8, ptr inttoptr (i64 1864693252556 to ptr), align 4
  %ld2825.i.i = load i8, ptr inttoptr (i64 1864693252668 to ptr), align 4
  %351 = and i8 %ld2821.i.i, 1
  %op2830.i.i3209 = and i8 %351, %ld2825.i.i
  store i8 %op2830.i.i3209, ptr inttoptr (i64 1864693252670 to ptr), align 2
  store i8 %op2830.i.i3209, ptr inttoptr (i64 1864693252671 to ptr), align 1
  %ld2849.i.i = load i8, ptr inttoptr (i64 1864693252666 to ptr), align 2
  %ld2853.i.i = load i8, ptr inttoptr (i64 1864693252554 to ptr), align 2
  %352 = and i8 %ld2849.i.i, 1
  %op2858.i.i3210 = and i8 %352, %ld2853.i.i
  store i8 %op2858.i.i3210, ptr inttoptr (i64 1864693252672 to ptr), align 64
  store i8 %op2858.i.i3210, ptr inttoptr (i64 1864693252673 to ptr), align 1
  %ld2877.i.i = load i8, ptr inttoptr (i64 1864693252664 to ptr), align 8
  %ld2881.i.i = load i8, ptr inttoptr (i64 1864693252552 to ptr), align 8
  %353 = and i8 %ld2877.i.i, 1
  %op2886.i.i3211 = and i8 %353, %ld2881.i.i
  store i8 %op2886.i.i3211, ptr inttoptr (i64 1864693252674 to ptr), align 2
  store i8 %op2886.i.i3211, ptr inttoptr (i64 1864693252675 to ptr), align 1
  %ld2905.i.i = load i8, ptr inttoptr (i64 1864693252674 to ptr), align 2
  %ld2909.i.i = load i8, ptr inttoptr (i64 1864693252672 to ptr), align 64
  %354 = or i8 %ld2909.i.i, %ld2905.i.i
  %op2914.i.i3212 = and i8 %354, 1
  store i8 %op2914.i.i3212, ptr inttoptr (i64 1864693252676 to ptr), align 4
  store i8 %op2914.i.i3212, ptr inttoptr (i64 1864693252677 to ptr), align 1
  %ld2933.i.i = load i8, ptr inttoptr (i64 1864693252676 to ptr), align 4
  %ld2937.i.i = load i8, ptr inttoptr (i64 1864693252670 to ptr), align 2
  %355 = or i8 %ld2937.i.i, %ld2933.i.i
  %op2942.i.i3213 = and i8 %355, 1
  store i8 %op2942.i.i3213, ptr inttoptr (i64 1864693252678 to ptr), align 2
  store i8 %op2942.i.i3213, ptr inttoptr (i64 1864693252679 to ptr), align 1
  %ld2961.i.i = load i8, ptr inttoptr (i64 1864693252678 to ptr), align 2
  %356 = and i8 %ld2961.i.i, 1
  %357 = xor i8 %356, 1
  store i8 %357, ptr inttoptr (i64 1864693252680 to ptr), align 8
  store i8 %357, ptr inttoptr (i64 1864693252681 to ptr), align 1
  %ld2983.i.i = load i8, ptr inttoptr (i64 1864693252558 to ptr), align 2
  %358 = and i8 %ld2983.i.i, 1
  %cmp2989.i.i = icmp eq i8 %358, 0
  %.val3342 = load i8, ptr inttoptr (i64 1864693252678 to ptr), align 2
  %.val3343 = load i8, ptr inttoptr (i64 1864693252680 to ptr), align 8
  %cnd3005.i.i.in.in = select i1 %cmp2989.i.i, i8 %.val3342, i8 %.val3343
  %cnd3005.i.i.in = and i8 %cnd3005.i.i.in.in, 1
  store i8 %cnd3005.i.i.in, ptr inttoptr (i64 1864693252682 to ptr), align 2
  store i8 %cnd3005.i.i.in, ptr inttoptr (i64 1864693252683 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252685 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252684 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693252686 to ptr), align 2
  %ld3033.i.i = load i8, ptr inttoptr (i64 1864693252622 to ptr), align 2
  %359 = and i8 %ld3033.i.i, 1
  %cmp3036.i.i.not = icmp eq i8 %359, 0
  br i1 %cmp3036.i.i.not, label %ifend3121.i.i, label %ifend3080.i.i

ifend3080.i.i:                                    ; preds = %ifend2704.i.i
  %ld3042.i.i = load i8, ptr inttoptr (i64 1864693252682 to ptr), align 2
  %360 = and i8 %ld3042.i.i, 1
  store i8 %360, ptr inttoptr (i64 1864693252685 to ptr), align 1
  store i8 %360, ptr inttoptr (i64 1864693252687 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252684 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252686 to ptr), align 2
  br label %ifend3121.i.i

ifend3121.i.i:                                    ; preds = %ifend2704.i.i, %ifend3080.i.i
  %ld3123.i.i = load i8, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %361 = and i8 %ld3123.i.i, 1
  store i8 %361, ptr inttoptr (i64 1864693252688 to ptr), align 16
  store i8 %361, ptr inttoptr (i64 1864693252689 to ptr), align 1
  %ld3143.i.i = load i32, ptr inttoptr (i64 1864693252653 to ptr), align 1
  store i32 %ld3143.i.i, ptr inttoptr (i64 1864693252690 to ptr), align 2
  store i32 %ld3143.i.i, ptr inttoptr (i64 1864693252694 to ptr), align 2
  %ld3163.i.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  store i32 %ld3163.i.i, ptr inttoptr (i64 1864693252698 to ptr), align 2
  store i32 %ld3163.i.i, ptr inttoptr (i64 1864693252702 to ptr), align 2
  %ld3183.i.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  store i32 %ld3183.i.i, ptr inttoptr (i64 1864693252706 to ptr), align 2
  store i32 %ld3183.i.i, ptr inttoptr (i64 1864693252710 to ptr), align 2
  %ld3203.i.i = load i32, ptr inttoptr (i64 1864693252706 to ptr), align 2
  %t3208.i.i = trunc i32 %ld3203.i.i to i8
  store i8 %t3208.i.i, ptr inttoptr (i64 1864693252714 to ptr), align 2
  store i8 %t3208.i.i, ptr inttoptr (i64 1864693252715 to ptr), align 1
  %ld3224.i.i = load i32, ptr inttoptr (i64 1864693252706 to ptr), align 2
  %362 = lshr i32 %ld3224.i.i, 8
  %t3234.i.i = trunc i32 %362 to i8
  store i8 %t3234.i.i, ptr inttoptr (i64 1864693252716 to ptr), align 4
  store i8 %t3234.i.i, ptr inttoptr (i64 1864693252717 to ptr), align 1
  %ld3250.i.i = load i32, ptr inttoptr (i64 1864693252706 to ptr), align 2
  %363 = lshr i32 %ld3250.i.i, 16
  %t3260.i.i = trunc i32 %363 to i8
  store i8 %t3260.i.i, ptr inttoptr (i64 1864693252718 to ptr), align 2
  store i8 %t3260.i.i, ptr inttoptr (i64 1864693252719 to ptr), align 1
  %ld3276.i.i = load i32, ptr inttoptr (i64 1864693252706 to ptr), align 2
  %364 = lshr i32 %ld3276.i.i, 24
  %t3286.i.i = trunc nuw i32 %364 to i8
  store i8 %t3286.i.i, ptr inttoptr (i64 1864693252720 to ptr), align 16
  store i8 %t3286.i.i, ptr inttoptr (i64 1864693252721 to ptr), align 1
  %ld3302.i.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  store i32 %ld3302.i.i, ptr inttoptr (i64 1864693252722 to ptr), align 2
  store i32 %ld3302.i.i, ptr inttoptr (i64 1864693252726 to ptr), align 2
  %ld3322.i.i = load i32, ptr inttoptr (i64 1864693252722 to ptr), align 2
  %t3327.i.i = trunc i32 %ld3322.i.i to i8
  store i8 %t3327.i.i, ptr inttoptr (i64 1864693252730 to ptr), align 2
  store i8 %t3327.i.i, ptr inttoptr (i64 1864693252731 to ptr), align 1
  %ld3343.i.i = load i32, ptr inttoptr (i64 1864693252722 to ptr), align 2
  %365 = lshr i32 %ld3343.i.i, 8
  %t3353.i.i = trunc i32 %365 to i8
  store i8 %t3353.i.i, ptr inttoptr (i64 1864693252732 to ptr), align 4
  store i8 %t3353.i.i, ptr inttoptr (i64 1864693252733 to ptr), align 1
  %ld3369.i.i = load i32, ptr inttoptr (i64 1864693252722 to ptr), align 2
  %366 = lshr i32 %ld3369.i.i, 16
  %t3379.i.i = trunc i32 %366 to i8
  store i8 %t3379.i.i, ptr inttoptr (i64 1864693252734 to ptr), align 2
  store i8 %t3379.i.i, ptr inttoptr (i64 1864693252735 to ptr), align 1
  %ld3395.i.i = load i32, ptr inttoptr (i64 1864693252722 to ptr), align 2
  %367 = lshr i32 %ld3395.i.i, 24
  %t3405.i.i = trunc nuw i32 %367 to i8
  store i8 %t3405.i.i, ptr inttoptr (i64 1864693252736 to ptr), align 128
  store i8 %t3405.i.i, ptr inttoptr (i64 1864693252737 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253835 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253834 to ptr), align 2
  %ld3431.i.i = load i8, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %368 = and i8 %ld3431.i.i, 1
  %cmp3435.i.i.not = icmp eq i8 %368, 0
  br i1 %cmp3435.i.i.not, label %ifend3486.i.i, label %ifend3464.i.i

ifend3464.i.i:                                    ; preds = %ifend3121.i.i
  store i8 0, ptr inttoptr (i64 1864693253835 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253834 to ptr), align 2
  br label %ifend3486.i.i

ifend3486.i.i:                                    ; preds = %ifend3121.i.i, %ifend3464.i.i
  %ld3488.i.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %369 = xor i32 %ld3488.i.i, -1
  store i32 %369, ptr inttoptr (i64 1864693252738 to ptr), align 2
  store i32 %369, ptr inttoptr (i64 1864693252742 to ptr), align 2
  %ld3510.i.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %370 = xor i32 %ld3510.i.i, -1
  store i32 %370, ptr inttoptr (i64 1864693252746 to ptr), align 2
  store i32 %370, ptr inttoptr (i64 1864693252750 to ptr), align 2
  store i32 0, ptr inttoptr (i64 1864693252755 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252754 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252759 to ptr), align 1
  %ld3547.i.i = load i8, ptr inttoptr (i64 1864693252650 to ptr), align 2
  %371 = and i8 %ld3547.i.i, 1
  %cmp3550.i.i.not = icmp eq i8 %371, 0
  br i1 %cmp3550.i.i.not, label %ifend3635.i.i, label %ifend3594.i.i

ifend3594.i.i:                                    ; preds = %ifend3486.i.i
  %ld3556.i.i = load i32, ptr inttoptr (i64 1864693253595 to ptr), align 1
  store i32 %ld3556.i.i, ptr inttoptr (i64 1864693252755 to ptr), align 1
  store i32 %ld3556.i.i, ptr inttoptr (i64 1864693252760 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1864693252754 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252759 to ptr), align 1
  br label %ifend3635.i.i

ifend3635.i.i:                                    ; preds = %ifend3486.i.i, %ifend3594.i.i
  %ld3637.i.i = load i8, ptr inttoptr (i64 1864693252512 to ptr), align 32
  %372 = and i8 %ld3637.i.i, 1
  %cmp3643.i.i = icmp eq i8 %372, 0
  br i1 %cmp3643.i.i, label %t_then3646.i.i, label %t_else3647.i.i

t_then3646.i.i:                                   ; preds = %ifend3635.i.i
  %ld3650.i.i = load i32, ptr inttoptr (i64 1864693252755 to ptr), align 1
  br label %t_end3648.i.i

t_else3647.i.i:                                   ; preds = %ifend3635.i.i
  %ld3654.i.i = load i16, ptr inttoptr (i64 1864693252508 to ptr), align 4
  %373 = zext i16 %ld3654.i.i to i32
  br label %t_end3648.i.i

t_end3648.i.i:                                    ; preds = %t_else3647.i.i, %t_then3646.i.i
  %cnd3659.i.i = phi i32 [ %ld3650.i.i, %t_then3646.i.i ], [ %373, %t_else3647.i.i ]
  store i32 %cnd3659.i.i, ptr inttoptr (i64 1864693252770 to ptr), align 2
  store i32 %cnd3659.i.i, ptr inttoptr (i64 1864693252774 to ptr), align 2
  %ld3677.i.i = load i32, ptr inttoptr (i64 1864693252770 to ptr), align 2
  store i32 %ld3677.i.i, ptr inttoptr (i64 1864693252778 to ptr), align 2
  store i32 %ld3677.i.i, ptr inttoptr (i64 1864693252782 to ptr), align 2
  %ld3697.i.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  store i32 %ld3697.i.i, ptr inttoptr (i64 1864693252786 to ptr), align 2
  store i32 %ld3697.i.i, ptr inttoptr (i64 1864693252790 to ptr), align 2
  %ld3717.i.i = load i32, ptr inttoptr (i64 1864693252698 to ptr), align 2
  %ld3721.i.i = load i32, ptr inttoptr (i64 1864693252786 to ptr), align 2
  %cmp3728.i.i = icmp slt i32 %ld3717.i.i, %ld3721.i.i
  %t3731.i.i = zext i1 %cmp3728.i.i to i8
  store i8 %t3731.i.i, ptr inttoptr (i64 1864693252794 to ptr), align 2
  store i8 %t3731.i.i, ptr inttoptr (i64 1864693252795 to ptr), align 1
  %ld3747.i.i = load i32, ptr inttoptr (i64 1864693252698 to ptr), align 2
  %ld3751.i.i = load i32, ptr inttoptr (i64 1864693252786 to ptr), align 2
  %cmp3754.i.i = icmp ult i32 %ld3747.i.i, %ld3751.i.i
  %t3757.i.i = zext i1 %cmp3754.i.i to i8
  store i8 %t3757.i.i, ptr inttoptr (i64 1864693252796 to ptr), align 4
  store i8 %t3757.i.i, ptr inttoptr (i64 1864693252797 to ptr), align 1
  %ld3773.i.i = load i32, ptr inttoptr (i64 1864693252698 to ptr), align 2
  %ld3777.i.i = load i32, ptr inttoptr (i64 1864693252786 to ptr), align 2
  %cmp3782.i.i = icmp eq i32 %ld3773.i.i, %ld3777.i.i
  %t3785.i.i = zext i1 %cmp3782.i.i to i8
  store i8 %t3785.i.i, ptr inttoptr (i64 1864693252798 to ptr), align 2
  store i8 %t3785.i.i, ptr inttoptr (i64 1864693252799 to ptr), align 1
  %ld3801.i.i = load i8, ptr inttoptr (i64 1864693252798 to ptr), align 2
  %374 = and i8 %ld3801.i.i, 1
  %ld3805.i.i = load i8, ptr inttoptr (i64 1864693252796 to ptr), align 4
  %375 = shl i8 %ld3805.i.i, 1
  %376 = and i8 %375, 2
  %op3816.i.i3214 = or disjoint i8 %376, %374
  %ld3819.i.i = load i8, ptr inttoptr (i64 1864693252794 to ptr), align 2
  %377 = shl i8 %ld3819.i.i, 2
  %378 = and i8 %377, 4
  %op3830.i.i3215 = or disjoint i8 %op3816.i.i3214, %378
  store i8 %op3830.i.i3215, ptr inttoptr (i64 1864693252800 to ptr), align 64
  store i8 %op3830.i.i3215, ptr inttoptr (i64 1864693252801 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253332 to ptr), align 4
  %ld3862.i.i = load i8, ptr inttoptr (i64 1864693252596 to ptr), align 4
  %379 = and i8 %ld3862.i.i, 1
  %cmp3865.i.i.not = icmp eq i8 %379, 0
  br i1 %cmp3865.i.i.not, label %ifend3950.i.i, label %ifend3909.i.i

ifend3909.i.i:                                    ; preds = %t_end3648.i.i
  %ld3871.i.i = load i8, ptr inttoptr (i64 1864693252800 to ptr), align 64
  %380 = and i8 %ld3871.i.i, 15
  %t3877.i.i = zext nneg i8 %380 to i32
  store i32 %t3877.i.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %t3877.i.i, ptr inttoptr (i64 1864693253333 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253332 to ptr), align 4
  br label %ifend3950.i.i

ifend3950.i.i:                                    ; preds = %t_end3648.i.i, %ifend3909.i.i
  %vid1187.i.i.0 = phi i32 [ %t3877.i.i, %ifend3909.i.i ], [ 0, %t_end3648.i.i ]
  %component_id_id1187.i.i.0 = phi i64 [ 121, %ifend3909.i.i ], [ 0, %t_end3648.i.i ]
  %component_top_id_id1187.i.i.0 = phi i64 [ 26917494862676192, %ifend3909.i.i ], [ 0, %t_end3648.i.i ]
  %ld3952.i.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  store i32 %ld3952.i.i, ptr inttoptr (i64 1864693252802 to ptr), align 2
  store i32 %ld3952.i.i, ptr inttoptr (i64 1864693252806 to ptr), align 2
  %ld3972.i.i = load i32, ptr inttoptr (i64 1864693252802 to ptr), align 2
  %381 = xor i32 %ld3972.i.i, -1
  store i32 %381, ptr inttoptr (i64 1864693252810 to ptr), align 2
  store i32 %381, ptr inttoptr (i64 1864693252814 to ptr), align 2
  %ld3994.i.i = load i32, ptr inttoptr (i64 1864693252810 to ptr), align 2
  store i32 %ld3994.i.i, ptr inttoptr (i64 1864693252818 to ptr), align 2
  store i32 %ld3994.i.i, ptr inttoptr (i64 1864693252822 to ptr), align 2
  %ld4014.i.i = load i32, ptr inttoptr (i64 1864693252818 to ptr), align 2
  %t4019.i.i = trunc i32 %ld4014.i.i to i8
  store i8 %t4019.i.i, ptr inttoptr (i64 1864693252826 to ptr), align 2
  store i8 %t4019.i.i, ptr inttoptr (i64 1864693252827 to ptr), align 1
  %ld4035.i.i = load i32, ptr inttoptr (i64 1864693252818 to ptr), align 2
  %382 = lshr i32 %ld4035.i.i, 8
  %t4045.i.i = trunc i32 %382 to i8
  store i8 %t4045.i.i, ptr inttoptr (i64 1864693252828 to ptr), align 4
  store i8 %t4045.i.i, ptr inttoptr (i64 1864693252829 to ptr), align 1
  %ld4061.i.i = load i32, ptr inttoptr (i64 1864693252818 to ptr), align 2
  %383 = lshr i32 %ld4061.i.i, 16
  %t4071.i.i = trunc i32 %383 to i8
  store i8 %t4071.i.i, ptr inttoptr (i64 1864693252830 to ptr), align 2
  store i8 %t4071.i.i, ptr inttoptr (i64 1864693252831 to ptr), align 1
  %ld4087.i.i = load i32, ptr inttoptr (i64 1864693252818 to ptr), align 2
  %384 = lshr i32 %ld4087.i.i, 24
  %t4097.i.i = trunc nuw i32 %384 to i8
  store i8 %t4097.i.i, ptr inttoptr (i64 1864693252832 to ptr), align 32
  store i8 %t4097.i.i, ptr inttoptr (i64 1864693252833 to ptr), align 1
  %ld4113.i.i = load i8, ptr inttoptr (i64 1864693252404 to ptr), align 4
  %ld4120.i.i = load i8, ptr inttoptr (i64 1864693252832 to ptr), align 32
  %ld4127.i.i = load i8, ptr inttoptr (i64 1864693252352 to ptr), align 256
  %385 = and i8 %ld4127.i.i, 1
  %m4129.i.i = zext nneg i8 %385 to i64
  %z4135.i.i = zext i8 %ld4113.i.i to i64
  %z4142.i.i = zext i8 %ld4120.i.i to i64
  %op4139.i.i = add nuw nsw i64 %z4142.i.i, %z4135.i.i
  %op4146.i.i = add nuw nsw i64 %op4139.i.i, %m4129.i.i
  %t4161.i.i = trunc i64 %op4146.i.i to i8
  store i8 %t4161.i.i, ptr inttoptr (i64 1864693252834 to ptr), align 2
  store i8 %t4161.i.i, ptr inttoptr (i64 1864693252835 to ptr), align 1
  %shr4173.i.i = lshr i64 %op4146.i.i, 8
  %t4183.i.i = trunc nuw nsw i64 %shr4173.i.i to i8
  store i8 %t4183.i.i, ptr inttoptr (i64 1864693252836 to ptr), align 4
  store i8 %t4183.i.i, ptr inttoptr (i64 1864693252837 to ptr), align 1
  %ld4192.i.i = load i8, ptr inttoptr (i64 1864693252834 to ptr), align 2
  %z4193.i.i = zext i8 %ld4192.i.i to i16
  %ld4196.i.i = load i8, ptr inttoptr (i64 1864693252836 to ptr), align 4
  %386 = and i8 %ld4196.i.i, 1
  %m4198.i.i = zext nneg i8 %386 to i16
  %shl4200.i.i = shl nuw nsw i16 %m4198.i.i, 8
  %op4204.i.i = or disjoint i16 %shl4200.i.i, %z4193.i.i
  store i16 %op4204.i.i, ptr inttoptr (i64 1864693252838 to ptr), align 2
  store i16 %op4204.i.i, ptr inttoptr (i64 1864693252840 to ptr), align 8
  %ld4223.i.i = load i8, ptr inttoptr (i64 1864693252404 to ptr), align 4
  %ld4230.i.i = load i8, ptr inttoptr (i64 1864693252832 to ptr), align 32
  %ld4237.i.i = load i8, ptr inttoptr (i64 1864693252354 to ptr), align 2
  %387 = and i8 %ld4237.i.i, 1
  %m4239.i.i = zext nneg i8 %387 to i64
  %z4245.i.i = zext i8 %ld4223.i.i to i64
  %z4252.i.i = zext i8 %ld4230.i.i to i64
  %op4249.i.i = add nuw nsw i64 %z4252.i.i, %z4245.i.i
  %op4256.i.i = add nuw nsw i64 %op4249.i.i, %m4239.i.i
  %t4271.i.i = trunc i64 %op4256.i.i to i8
  store i8 %t4271.i.i, ptr inttoptr (i64 1864693252842 to ptr), align 2
  store i8 %t4271.i.i, ptr inttoptr (i64 1864693252843 to ptr), align 1
  %shr4283.i.i = lshr i64 %op4256.i.i, 8
  %t4293.i.i = trunc nuw nsw i64 %shr4283.i.i to i8
  store i8 %t4293.i.i, ptr inttoptr (i64 1864693252844 to ptr), align 4
  store i8 %t4293.i.i, ptr inttoptr (i64 1864693252845 to ptr), align 1
  %ld4302.i.i = load i8, ptr inttoptr (i64 1864693252842 to ptr), align 2
  %z4303.i.i = zext i8 %ld4302.i.i to i16
  %ld4306.i.i = load i8, ptr inttoptr (i64 1864693252844 to ptr), align 4
  %388 = and i8 %ld4306.i.i, 1
  %m4308.i.i = zext nneg i8 %388 to i16
  %shl4310.i.i = shl nuw nsw i16 %m4308.i.i, 8
  %op4314.i.i = or disjoint i16 %shl4310.i.i, %z4303.i.i
  store i16 %op4314.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i16 %op4314.i.i, ptr inttoptr (i64 1864693252848 to ptr), align 16
  %ld4333.i.i = load i8, ptr inttoptr (i64 1864693252402 to ptr), align 2
  %ld4340.i.i = load i8, ptr inttoptr (i64 1864693252830 to ptr), align 2
  %ld4347.i.i = load i8, ptr inttoptr (i64 1864693252356 to ptr), align 4
  %389 = and i8 %ld4347.i.i, 1
  %m4349.i.i = zext nneg i8 %389 to i64
  %z4355.i.i = zext i8 %ld4333.i.i to i64
  %z4362.i.i = zext i8 %ld4340.i.i to i64
  %op4359.i.i = add nuw nsw i64 %z4362.i.i, %z4355.i.i
  %op4366.i.i = add nuw nsw i64 %op4359.i.i, %m4349.i.i
  %t4381.i.i = trunc i64 %op4366.i.i to i8
  store i8 %t4381.i.i, ptr inttoptr (i64 1864693252850 to ptr), align 2
  store i8 %t4381.i.i, ptr inttoptr (i64 1864693252851 to ptr), align 1
  %shr4393.i.i = lshr i64 %op4366.i.i, 8
  %t4403.i.i = trunc nuw nsw i64 %shr4393.i.i to i8
  store i8 %t4403.i.i, ptr inttoptr (i64 1864693252852 to ptr), align 4
  store i8 %t4403.i.i, ptr inttoptr (i64 1864693252853 to ptr), align 1
  %ld4412.i.i = load i8, ptr inttoptr (i64 1864693252850 to ptr), align 2
  %z4413.i.i = zext i8 %ld4412.i.i to i16
  %ld4416.i.i = load i8, ptr inttoptr (i64 1864693252852 to ptr), align 4
  %390 = and i8 %ld4416.i.i, 1
  %m4418.i.i = zext nneg i8 %390 to i16
  %shl4420.i.i = shl nuw nsw i16 %m4418.i.i, 8
  %op4424.i.i = or disjoint i16 %shl4420.i.i, %z4413.i.i
  store i16 %op4424.i.i, ptr inttoptr (i64 1864693252854 to ptr), align 2
  store i16 %op4424.i.i, ptr inttoptr (i64 1864693252856 to ptr), align 8
  %ld4443.i.i = load i8, ptr inttoptr (i64 1864693252402 to ptr), align 2
  %ld4450.i.i = load i8, ptr inttoptr (i64 1864693252830 to ptr), align 2
  %ld4457.i.i = load i8, ptr inttoptr (i64 1864693252358 to ptr), align 2
  %391 = and i8 %ld4457.i.i, 1
  %m4459.i.i = zext nneg i8 %391 to i64
  %z4465.i.i = zext i8 %ld4443.i.i to i64
  %z4472.i.i = zext i8 %ld4450.i.i to i64
  %op4469.i.i = add nuw nsw i64 %z4472.i.i, %z4465.i.i
  %op4476.i.i = add nuw nsw i64 %op4469.i.i, %m4459.i.i
  %t4491.i.i = trunc i64 %op4476.i.i to i8
  store i8 %t4491.i.i, ptr inttoptr (i64 1864693252858 to ptr), align 2
  store i8 %t4491.i.i, ptr inttoptr (i64 1864693252859 to ptr), align 1
  %shr4503.i.i = lshr i64 %op4476.i.i, 8
  %t4513.i.i = trunc nuw nsw i64 %shr4503.i.i to i8
  store i8 %t4513.i.i, ptr inttoptr (i64 1864693252860 to ptr), align 4
  store i8 %t4513.i.i, ptr inttoptr (i64 1864693252861 to ptr), align 1
  %ld4522.i.i = load i8, ptr inttoptr (i64 1864693252858 to ptr), align 2
  %z4523.i.i = zext i8 %ld4522.i.i to i16
  %ld4526.i.i = load i8, ptr inttoptr (i64 1864693252860 to ptr), align 4
  %392 = and i8 %ld4526.i.i, 1
  %m4528.i.i = zext nneg i8 %392 to i16
  %shl4530.i.i = shl nuw nsw i16 %m4528.i.i, 8
  %op4534.i.i = or disjoint i16 %shl4530.i.i, %z4523.i.i
  store i16 %op4534.i.i, ptr inttoptr (i64 1864693252862 to ptr), align 2
  store i16 %op4534.i.i, ptr inttoptr (i64 1864693252864 to ptr), align 256
  %ld4553.i.i = load i8, ptr inttoptr (i64 1864693252400 to ptr), align 16
  %ld4560.i.i = load i8, ptr inttoptr (i64 1864693252828 to ptr), align 4
  %ld4567.i.i = load i8, ptr inttoptr (i64 1864693252360 to ptr), align 8
  %393 = and i8 %ld4567.i.i, 1
  %m4569.i.i = zext nneg i8 %393 to i64
  %z4575.i.i = zext i8 %ld4553.i.i to i64
  %z4582.i.i = zext i8 %ld4560.i.i to i64
  %op4579.i.i = add nuw nsw i64 %z4582.i.i, %z4575.i.i
  %op4586.i.i = add nuw nsw i64 %op4579.i.i, %m4569.i.i
  %t4601.i.i = trunc i64 %op4586.i.i to i8
  store i8 %t4601.i.i, ptr inttoptr (i64 1864693252866 to ptr), align 2
  store i8 %t4601.i.i, ptr inttoptr (i64 1864693252867 to ptr), align 1
  %shr4613.i.i = lshr i64 %op4586.i.i, 8
  %t4623.i.i = trunc nuw nsw i64 %shr4613.i.i to i8
  store i8 %t4623.i.i, ptr inttoptr (i64 1864693252868 to ptr), align 4
  store i8 %t4623.i.i, ptr inttoptr (i64 1864693252869 to ptr), align 1
  %ld4632.i.i = load i8, ptr inttoptr (i64 1864693252866 to ptr), align 2
  %z4633.i.i = zext i8 %ld4632.i.i to i16
  %ld4636.i.i = load i8, ptr inttoptr (i64 1864693252868 to ptr), align 4
  %394 = and i8 %ld4636.i.i, 1
  %m4638.i.i = zext nneg i8 %394 to i16
  %shl4640.i.i = shl nuw nsw i16 %m4638.i.i, 8
  %op4644.i.i = or disjoint i16 %shl4640.i.i, %z4633.i.i
  store i16 %op4644.i.i, ptr inttoptr (i64 1864693252870 to ptr), align 2
  store i16 %op4644.i.i, ptr inttoptr (i64 1864693252872 to ptr), align 8
  %ld4663.i.i = load i8, ptr inttoptr (i64 1864693252400 to ptr), align 16
  %ld4670.i.i = load i8, ptr inttoptr (i64 1864693252828 to ptr), align 4
  %ld4677.i.i = load i8, ptr inttoptr (i64 1864693252362 to ptr), align 2
  %395 = and i8 %ld4677.i.i, 1
  %m4679.i.i = zext nneg i8 %395 to i64
  %z4685.i.i = zext i8 %ld4663.i.i to i64
  %z4692.i.i = zext i8 %ld4670.i.i to i64
  %op4689.i.i = add nuw nsw i64 %z4692.i.i, %z4685.i.i
  %op4696.i.i = add nuw nsw i64 %op4689.i.i, %m4679.i.i
  %t4711.i.i = trunc i64 %op4696.i.i to i8
  store i8 %t4711.i.i, ptr inttoptr (i64 1864693252874 to ptr), align 2
  store i8 %t4711.i.i, ptr inttoptr (i64 1864693252875 to ptr), align 1
  %shr4723.i.i = lshr i64 %op4696.i.i, 8
  %t4733.i.i = trunc nuw nsw i64 %shr4723.i.i to i8
  store i8 %t4733.i.i, ptr inttoptr (i64 1864693252876 to ptr), align 4
  store i8 %t4733.i.i, ptr inttoptr (i64 1864693252877 to ptr), align 1
  %ld4742.i.i = load i8, ptr inttoptr (i64 1864693252874 to ptr), align 2
  %z4743.i.i = zext i8 %ld4742.i.i to i16
  %ld4746.i.i = load i8, ptr inttoptr (i64 1864693252876 to ptr), align 4
  %396 = and i8 %ld4746.i.i, 1
  %m4748.i.i = zext nneg i8 %396 to i16
  %shl4750.i.i = shl nuw nsw i16 %m4748.i.i, 8
  %op4754.i.i = or disjoint i16 %shl4750.i.i, %z4743.i.i
  store i16 %op4754.i.i, ptr inttoptr (i64 1864693252878 to ptr), align 2
  store i16 %op4754.i.i, ptr inttoptr (i64 1864693252880 to ptr), align 16
  %ld4773.i.i = load i8, ptr inttoptr (i64 1864693252398 to ptr), align 2
  %ld4780.i.i = load i8, ptr inttoptr (i64 1864693252826 to ptr), align 2
  %ld4787.i.i = load i8, ptr inttoptr (i64 1864693252366 to ptr), align 2
  %397 = and i8 %ld4787.i.i, 1
  %m4789.i.i = zext nneg i8 %397 to i64
  %z4795.i.i = zext i8 %ld4773.i.i to i64
  %z4802.i.i = zext i8 %ld4780.i.i to i64
  %op4799.i.i = add nuw nsw i64 %z4802.i.i, %z4795.i.i
  %op4806.i.i = add nuw nsw i64 %op4799.i.i, %m4789.i.i
  %t4821.i.i = trunc i64 %op4806.i.i to i8
  store i8 %t4821.i.i, ptr inttoptr (i64 1864693252882 to ptr), align 2
  store i8 %t4821.i.i, ptr inttoptr (i64 1864693252883 to ptr), align 1
  %shr4833.i.i = lshr i64 %op4806.i.i, 8
  %t4843.i.i = trunc nuw nsw i64 %shr4833.i.i to i8
  store i8 %t4843.i.i, ptr inttoptr (i64 1864693252884 to ptr), align 4
  store i8 %t4843.i.i, ptr inttoptr (i64 1864693252885 to ptr), align 1
  %ld4852.i.i = load i8, ptr inttoptr (i64 1864693252882 to ptr), align 2
  %z4853.i.i = zext i8 %ld4852.i.i to i16
  %ld4856.i.i = load i8, ptr inttoptr (i64 1864693252884 to ptr), align 4
  %398 = and i8 %ld4856.i.i, 1
  %m4858.i.i = zext nneg i8 %398 to i16
  %shl4860.i.i = shl nuw nsw i16 %m4858.i.i, 8
  %op4864.i.i = or disjoint i16 %shl4860.i.i, %z4853.i.i
  store i16 %op4864.i.i, ptr inttoptr (i64 1864693252886 to ptr), align 2
  store i16 %op4864.i.i, ptr inttoptr (i64 1864693252888 to ptr), align 8
  %ld4883.i.i = load i8, ptr inttoptr (i64 1864693252398 to ptr), align 2
  %ld4890.i.i = load i8, ptr inttoptr (i64 1864693252826 to ptr), align 2
  %ld4897.i.i = load i8, ptr inttoptr (i64 1864693252364 to ptr), align 4
  %399 = and i8 %ld4897.i.i, 1
  %m4899.i.i = zext nneg i8 %399 to i64
  %z4905.i.i = zext i8 %ld4883.i.i to i64
  %z4912.i.i = zext i8 %ld4890.i.i to i64
  %op4909.i.i = add nuw nsw i64 %z4912.i.i, %z4905.i.i
  %op4916.i.i = add nuw nsw i64 %op4909.i.i, %m4899.i.i
  %t4931.i.i = trunc i64 %op4916.i.i to i8
  store i8 %t4931.i.i, ptr inttoptr (i64 1864693252890 to ptr), align 2
  store i8 %t4931.i.i, ptr inttoptr (i64 1864693252891 to ptr), align 1
  %shr4943.i.i = lshr i64 %op4916.i.i, 8
  %t4953.i.i = trunc nuw nsw i64 %shr4943.i.i to i8
  store i8 %t4953.i.i, ptr inttoptr (i64 1864693252892 to ptr), align 4
  store i8 %t4953.i.i, ptr inttoptr (i64 1864693252893 to ptr), align 1
  %ld4962.i.i = load i8, ptr inttoptr (i64 1864693252890 to ptr), align 2
  %z4963.i.i = zext i8 %ld4962.i.i to i16
  %ld4966.i.i = load i8, ptr inttoptr (i64 1864693252892 to ptr), align 4
  %400 = and i8 %ld4966.i.i, 1
  %m4968.i.i = zext nneg i8 %400 to i16
  %shl4970.i.i = shl nuw nsw i16 %m4968.i.i, 8
  %op4974.i.i = or disjoint i16 %shl4970.i.i, %z4963.i.i
  store i16 %op4974.i.i, ptr inttoptr (i64 1864693252894 to ptr), align 2
  store i16 %op4974.i.i, ptr inttoptr (i64 1864693252896 to ptr), align 32
  %ld4993.i.i = load i8, ptr inttoptr (i64 1864693252368 to ptr), align 16
  %401 = and i8 %ld4993.i.i, 1
  %cmp4999.i.i = icmp eq i8 %401, 0
  %.val3344 = load i16, ptr inttoptr (i64 1864693252886 to ptr), align 2
  %.val3345 = load i16, ptr inttoptr (i64 1864693252894 to ptr), align 2
  %cnd5015.i.i.in.in = select i1 %cmp4999.i.i, i16 %.val3344, i16 %.val3345
  %cnd5015.i.i.in = and i16 %cnd5015.i.i.in.in, 511
  store i16 %cnd5015.i.i.in, ptr inttoptr (i64 1864693252898 to ptr), align 2
  store i16 %cnd5015.i.i.in, ptr inttoptr (i64 1864693252900 to ptr), align 4
  %ld5033.i.i = load i16, ptr inttoptr (i64 1864693252898 to ptr), align 2
  %402 = lshr i16 %ld5033.i.i, 8
  %403 = trunc nuw i16 %402 to i8
  %t5041.i.i = and i8 %403, 1
  store i8 %t5041.i.i, ptr inttoptr (i64 1864693252902 to ptr), align 2
  store i8 %t5041.i.i, ptr inttoptr (i64 1864693252903 to ptr), align 1
  %ld5057.i.i = load i8, ptr inttoptr (i64 1864693252902 to ptr), align 2
  %404 = and i8 %ld5057.i.i, 1
  %cmp5063.i.i = icmp eq i8 %404, 0
  %.val3346 = load i16, ptr inttoptr (i64 1864693252870 to ptr), align 2
  %.val3347 = load i16, ptr inttoptr (i64 1864693252878 to ptr), align 2
  %cnd5079.i.i.in.in = select i1 %cmp5063.i.i, i16 %.val3346, i16 %.val3347
  %cnd5079.i.i.in = and i16 %cnd5079.i.i.in.in, 511
  store i16 %cnd5079.i.i.in, ptr inttoptr (i64 1864693252904 to ptr), align 8
  store i16 %cnd5079.i.i.in, ptr inttoptr (i64 1864693252906 to ptr), align 2
  %ld5097.i.i = load i16, ptr inttoptr (i64 1864693252904 to ptr), align 8
  %t5104.i.i = trunc i16 %ld5097.i.i to i8
  store i8 %t5104.i.i, ptr inttoptr (i64 1864693252908 to ptr), align 4
  store i8 %t5104.i.i, ptr inttoptr (i64 1864693252909 to ptr), align 1
  %ld5120.i.i = load i16, ptr inttoptr (i64 1864693252904 to ptr), align 8
  %405 = lshr i16 %ld5120.i.i, 8
  %406 = trunc nuw i16 %405 to i8
  %t5128.i.i = and i8 %406, 1
  store i8 %t5128.i.i, ptr inttoptr (i64 1864693252910 to ptr), align 2
  store i8 %t5128.i.i, ptr inttoptr (i64 1864693252911 to ptr), align 1
  %ld5144.i.i = load i8, ptr inttoptr (i64 1864693252910 to ptr), align 2
  %407 = and i8 %ld5144.i.i, 1
  %cmp5150.i.i = icmp eq i8 %407, 0
  %.val3348 = load i16, ptr inttoptr (i64 1864693252862 to ptr), align 2
  %.val3349 = load i16, ptr inttoptr (i64 1864693252854 to ptr), align 2
  %cnd5166.i.i.in.in = select i1 %cmp5150.i.i, i16 %.val3348, i16 %.val3349
  %cnd5166.i.i.in = and i16 %cnd5166.i.i.in.in, 511
  store i16 %cnd5166.i.i.in, ptr inttoptr (i64 1864693252912 to ptr), align 16
  store i16 %cnd5166.i.i.in, ptr inttoptr (i64 1864693252914 to ptr), align 2
  %ld5184.i.i = load i16, ptr inttoptr (i64 1864693252912 to ptr), align 16
  %t5191.i.i = trunc i16 %ld5184.i.i to i8
  store i8 %t5191.i.i, ptr inttoptr (i64 1864693252916 to ptr), align 4
  store i8 %t5191.i.i, ptr inttoptr (i64 1864693252917 to ptr), align 1
  %ld5207.i.i = load i16, ptr inttoptr (i64 1864693252912 to ptr), align 16
  %408 = lshr i16 %ld5207.i.i, 8
  %409 = trunc nuw i16 %408 to i8
  %t5215.i.i = and i8 %409, 1
  store i8 %t5215.i.i, ptr inttoptr (i64 1864693252918 to ptr), align 2
  store i8 %t5215.i.i, ptr inttoptr (i64 1864693252919 to ptr), align 1
  %ld5231.i.i = load i8, ptr inttoptr (i64 1864693252918 to ptr), align 2
  %410 = and i8 %ld5231.i.i, 1
  %cmp5237.i.i = icmp eq i8 %410, 0
  %.val3350 = load i16, ptr inttoptr (i64 1864693252846 to ptr), align 2
  %.val3351 = load i16, ptr inttoptr (i64 1864693252838 to ptr), align 2
  %cnd5253.i.i.in.in = select i1 %cmp5237.i.i, i16 %.val3350, i16 %.val3351
  %cnd5253.i.i.in = and i16 %cnd5253.i.i.in.in, 511
  store i16 %cnd5253.i.i.in, ptr inttoptr (i64 1864693252920 to ptr), align 8
  store i16 %cnd5253.i.i.in, ptr inttoptr (i64 1864693252922 to ptr), align 2
  %ld5271.i.i = load i16, ptr inttoptr (i64 1864693252920 to ptr), align 8
  %t5278.i.i = trunc i16 %ld5271.i.i to i8
  store i8 %t5278.i.i, ptr inttoptr (i64 1864693252924 to ptr), align 4
  store i8 %t5278.i.i, ptr inttoptr (i64 1864693252925 to ptr), align 1
  %ld5294.i.i = load i16, ptr inttoptr (i64 1864693252920 to ptr), align 8
  %411 = lshr i16 %ld5294.i.i, 8
  %412 = trunc nuw i16 %411 to i8
  %t5302.i.i = and i8 %412, 1
  store i8 %t5302.i.i, ptr inttoptr (i64 1864693252926 to ptr), align 2
  store i8 %t5302.i.i, ptr inttoptr (i64 1864693252927 to ptr), align 1
  %ld5318.i.i = load i16, ptr inttoptr (i64 1864693252898 to ptr), align 2
  %t5325.i.i = trunc i16 %ld5318.i.i to i8
  store i8 %t5325.i.i, ptr inttoptr (i64 1864693252928 to ptr), align 64
  store i8 %t5325.i.i, ptr inttoptr (i64 1864693252929 to ptr), align 1
  %ld5341.i.i = load i8, ptr inttoptr (i64 1864693252928 to ptr), align 64
  %z5342.i.i = zext i8 %ld5341.i.i to i32
  %ld5345.i.i = load i8, ptr inttoptr (i64 1864693252908 to ptr), align 4
  %z5346.i.i = zext i8 %ld5345.i.i to i32
  %shl5349.i.i = shl nuw nsw i32 %z5346.i.i, 8
  %op5353.i.i = or disjoint i32 %shl5349.i.i, %z5342.i.i
  %ld5356.i.i = load i8, ptr inttoptr (i64 1864693252916 to ptr), align 4
  %z5357.i.i = zext i8 %ld5356.i.i to i32
  %shl5360.i.i = shl nuw nsw i32 %z5357.i.i, 16
  %op5364.i.i = or disjoint i32 %op5353.i.i, %shl5360.i.i
  %ld5367.i.i = load i8, ptr inttoptr (i64 1864693252924 to ptr), align 4
  %z5368.i.i = zext i8 %ld5367.i.i to i32
  %shl5371.i.i = shl nuw i32 %z5368.i.i, 24
  %op5375.i.i = or disjoint i32 %op5364.i.i, %shl5371.i.i
  store i32 %op5375.i.i, ptr inttoptr (i64 1864693252930 to ptr), align 2
  store i32 %op5375.i.i, ptr inttoptr (i64 1864693252934 to ptr), align 2
  %ld5394.i.i = load i32, ptr inttoptr (i64 1864693252930 to ptr), align 2
  store i32 %ld5394.i.i, ptr inttoptr (i64 1864693252938 to ptr), align 2
  store i32 %ld5394.i.i, ptr inttoptr (i64 1864693252942 to ptr), align 2
  %ld5414.i.i = load i32, ptr inttoptr (i64 1864693252938 to ptr), align 2
  %t5419.i.i = trunc i32 %ld5414.i.i to i8
  store i8 %t5419.i.i, ptr inttoptr (i64 1864693252946 to ptr), align 2
  store i8 %t5419.i.i, ptr inttoptr (i64 1864693252947 to ptr), align 1
  %ld5435.i.i = load i32, ptr inttoptr (i64 1864693252938 to ptr), align 2
  %413 = lshr i32 %ld5435.i.i, 8
  %t5445.i.i = trunc i32 %413 to i8
  store i8 %t5445.i.i, ptr inttoptr (i64 1864693252948 to ptr), align 4
  store i8 %t5445.i.i, ptr inttoptr (i64 1864693252949 to ptr), align 1
  %ld5461.i.i = load i32, ptr inttoptr (i64 1864693252938 to ptr), align 2
  %414 = lshr i32 %ld5461.i.i, 16
  %t5471.i.i = trunc i32 %414 to i8
  store i8 %t5471.i.i, ptr inttoptr (i64 1864693252950 to ptr), align 2
  store i8 %t5471.i.i, ptr inttoptr (i64 1864693252951 to ptr), align 1
  %ld5487.i.i = load i32, ptr inttoptr (i64 1864693252938 to ptr), align 2
  %415 = lshr i32 %ld5487.i.i, 24
  %t5497.i.i = trunc nuw i32 %415 to i8
  store i8 %t5497.i.i, ptr inttoptr (i64 1864693252952 to ptr), align 8
  store i8 %t5497.i.i, ptr inttoptr (i64 1864693252953 to ptr), align 1
  %ld5513.i.i = load i8, ptr inttoptr (i64 1864693252952 to ptr), align 8
  %ld5520.i.i = load i8, ptr inttoptr (i64 1864693252720 to ptr), align 16
  %ld5527.i.i = load i8, ptr inttoptr (i64 1864693252370 to ptr), align 2
  %416 = and i8 %ld5527.i.i, 1
  %m5529.i.i = zext nneg i8 %416 to i64
  %z5535.i.i = zext i8 %ld5513.i.i to i64
  %z5542.i.i = zext i8 %ld5520.i.i to i64
  %op5539.i.i = add nuw nsw i64 %z5542.i.i, %z5535.i.i
  %op5546.i.i = add nuw nsw i64 %op5539.i.i, %m5529.i.i
  %t5561.i.i = trunc i64 %op5546.i.i to i8
  store i8 %t5561.i.i, ptr inttoptr (i64 1864693252954 to ptr), align 2
  store i8 %t5561.i.i, ptr inttoptr (i64 1864693252955 to ptr), align 1
  %shr5573.i.i = lshr i64 %op5546.i.i, 8
  %t5583.i.i = trunc nuw nsw i64 %shr5573.i.i to i8
  store i8 %t5583.i.i, ptr inttoptr (i64 1864693252956 to ptr), align 4
  store i8 %t5583.i.i, ptr inttoptr (i64 1864693252957 to ptr), align 1
  %ld5592.i.i = load i8, ptr inttoptr (i64 1864693252954 to ptr), align 2
  %z5593.i.i = zext i8 %ld5592.i.i to i16
  %ld5596.i.i = load i8, ptr inttoptr (i64 1864693252956 to ptr), align 4
  %417 = and i8 %ld5596.i.i, 1
  %m5598.i.i = zext nneg i8 %417 to i16
  %shl5600.i.i = shl nuw nsw i16 %m5598.i.i, 8
  %op5604.i.i = or disjoint i16 %shl5600.i.i, %z5593.i.i
  store i16 %op5604.i.i, ptr inttoptr (i64 1864693252958 to ptr), align 2
  store i16 %op5604.i.i, ptr inttoptr (i64 1864693252960 to ptr), align 32
  %ld5623.i.i = load i8, ptr inttoptr (i64 1864693252952 to ptr), align 8
  %ld5630.i.i = load i8, ptr inttoptr (i64 1864693252720 to ptr), align 16
  %ld5637.i.i = load i8, ptr inttoptr (i64 1864693252372 to ptr), align 4
  %418 = and i8 %ld5637.i.i, 1
  %m5639.i.i = zext nneg i8 %418 to i64
  %z5645.i.i = zext i8 %ld5623.i.i to i64
  %z5652.i.i = zext i8 %ld5630.i.i to i64
  %op5649.i.i = add nuw nsw i64 %z5652.i.i, %z5645.i.i
  %op5656.i.i = add nuw nsw i64 %op5649.i.i, %m5639.i.i
  %t5671.i.i = trunc i64 %op5656.i.i to i8
  store i8 %t5671.i.i, ptr inttoptr (i64 1864693252962 to ptr), align 2
  store i8 %t5671.i.i, ptr inttoptr (i64 1864693252963 to ptr), align 1
  %shr5683.i.i = lshr i64 %op5656.i.i, 8
  %t5693.i.i = trunc nuw nsw i64 %shr5683.i.i to i8
  store i8 %t5693.i.i, ptr inttoptr (i64 1864693252964 to ptr), align 4
  store i8 %t5693.i.i, ptr inttoptr (i64 1864693252965 to ptr), align 1
  %ld5702.i.i = load i8, ptr inttoptr (i64 1864693252962 to ptr), align 2
  %z5703.i.i = zext i8 %ld5702.i.i to i16
  %ld5706.i.i = load i8, ptr inttoptr (i64 1864693252964 to ptr), align 4
  %419 = and i8 %ld5706.i.i, 1
  %m5708.i.i = zext nneg i8 %419 to i16
  %shl5710.i.i = shl nuw nsw i16 %m5708.i.i, 8
  %op5714.i.i = or disjoint i16 %shl5710.i.i, %z5703.i.i
  store i16 %op5714.i.i, ptr inttoptr (i64 1864693252966 to ptr), align 2
  store i16 %op5714.i.i, ptr inttoptr (i64 1864693252968 to ptr), align 8
  %ld5733.i.i = load i8, ptr inttoptr (i64 1864693252950 to ptr), align 2
  %ld5740.i.i = load i8, ptr inttoptr (i64 1864693252718 to ptr), align 2
  %ld5747.i.i = load i8, ptr inttoptr (i64 1864693252374 to ptr), align 2
  %420 = and i8 %ld5747.i.i, 1
  %m5749.i.i = zext nneg i8 %420 to i64
  %z5755.i.i = zext i8 %ld5733.i.i to i64
  %z5762.i.i = zext i8 %ld5740.i.i to i64
  %op5759.i.i = add nuw nsw i64 %z5762.i.i, %z5755.i.i
  %op5766.i.i = add nuw nsw i64 %op5759.i.i, %m5749.i.i
  %t5781.i.i = trunc i64 %op5766.i.i to i8
  store i8 %t5781.i.i, ptr inttoptr (i64 1864693252970 to ptr), align 2
  store i8 %t5781.i.i, ptr inttoptr (i64 1864693252971 to ptr), align 1
  %shr5793.i.i = lshr i64 %op5766.i.i, 8
  %t5803.i.i = trunc nuw nsw i64 %shr5793.i.i to i8
  store i8 %t5803.i.i, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 %t5803.i.i, ptr inttoptr (i64 1864693252973 to ptr), align 1
  %ld5812.i.i = load i8, ptr inttoptr (i64 1864693252970 to ptr), align 2
  %z5813.i.i = zext i8 %ld5812.i.i to i16
  %ld5816.i.i = load i8, ptr inttoptr (i64 1864693252972 to ptr), align 4
  %421 = and i8 %ld5816.i.i, 1
  %m5818.i.i = zext nneg i8 %421 to i16
  %shl5820.i.i = shl nuw nsw i16 %m5818.i.i, 8
  %op5824.i.i = or disjoint i16 %shl5820.i.i, %z5813.i.i
  store i16 %op5824.i.i, ptr inttoptr (i64 1864693252974 to ptr), align 2
  store i16 %op5824.i.i, ptr inttoptr (i64 1864693252976 to ptr), align 16
  %ld5843.i.i = load i8, ptr inttoptr (i64 1864693252950 to ptr), align 2
  %ld5850.i.i = load i8, ptr inttoptr (i64 1864693252718 to ptr), align 2
  %ld5857.i.i = load i8, ptr inttoptr (i64 1864693252376 to ptr), align 8
  %422 = and i8 %ld5857.i.i, 1
  %m5859.i.i = zext nneg i8 %422 to i64
  %z5865.i.i = zext i8 %ld5843.i.i to i64
  %z5872.i.i = zext i8 %ld5850.i.i to i64
  %op5869.i.i = add nuw nsw i64 %z5872.i.i, %z5865.i.i
  %op5876.i.i = add nuw nsw i64 %op5869.i.i, %m5859.i.i
  %t5891.i.i = trunc i64 %op5876.i.i to i8
  store i8 %t5891.i.i, ptr inttoptr (i64 1864693252978 to ptr), align 2
  store i8 %t5891.i.i, ptr inttoptr (i64 1864693252979 to ptr), align 1
  %shr5903.i.i = lshr i64 %op5876.i.i, 8
  %t5913.i.i = trunc nuw nsw i64 %shr5903.i.i to i8
  store i8 %t5913.i.i, ptr inttoptr (i64 1864693252980 to ptr), align 4
  store i8 %t5913.i.i, ptr inttoptr (i64 1864693252981 to ptr), align 1
  %ld5922.i.i = load i8, ptr inttoptr (i64 1864693252978 to ptr), align 2
  %z5923.i.i = zext i8 %ld5922.i.i to i16
  %ld5926.i.i = load i8, ptr inttoptr (i64 1864693252980 to ptr), align 4
  %423 = and i8 %ld5926.i.i, 1
  %m5928.i.i = zext nneg i8 %423 to i16
  %shl5930.i.i = shl nuw nsw i16 %m5928.i.i, 8
  %op5934.i.i = or disjoint i16 %shl5930.i.i, %z5923.i.i
  store i16 %op5934.i.i, ptr inttoptr (i64 1864693252982 to ptr), align 2
  store i16 %op5934.i.i, ptr inttoptr (i64 1864693252984 to ptr), align 8
  %ld5953.i.i = load i8, ptr inttoptr (i64 1864693252948 to ptr), align 4
  %ld5960.i.i = load i8, ptr inttoptr (i64 1864693252716 to ptr), align 4
  %ld5967.i.i = load i8, ptr inttoptr (i64 1864693252378 to ptr), align 2
  %424 = and i8 %ld5967.i.i, 1
  %m5969.i.i = zext nneg i8 %424 to i64
  %z5975.i.i = zext i8 %ld5953.i.i to i64
  %z5982.i.i = zext i8 %ld5960.i.i to i64
  %op5979.i.i = add nuw nsw i64 %z5982.i.i, %z5975.i.i
  %op5986.i.i = add nuw nsw i64 %op5979.i.i, %m5969.i.i
  %t6001.i.i = trunc i64 %op5986.i.i to i8
  store i8 %t6001.i.i, ptr inttoptr (i64 1864693252986 to ptr), align 2
  store i8 %t6001.i.i, ptr inttoptr (i64 1864693252987 to ptr), align 1
  %shr6013.i.i = lshr i64 %op5986.i.i, 8
  %t6023.i.i = trunc nuw nsw i64 %shr6013.i.i to i8
  store i8 %t6023.i.i, ptr inttoptr (i64 1864693252988 to ptr), align 4
  store i8 %t6023.i.i, ptr inttoptr (i64 1864693252989 to ptr), align 1
  %ld6032.i.i = load i8, ptr inttoptr (i64 1864693252986 to ptr), align 2
  %z6033.i.i = zext i8 %ld6032.i.i to i16
  %ld6036.i.i = load i8, ptr inttoptr (i64 1864693252988 to ptr), align 4
  %425 = and i8 %ld6036.i.i, 1
  %m6038.i.i = zext nneg i8 %425 to i16
  %shl6040.i.i = shl nuw nsw i16 %m6038.i.i, 8
  %op6044.i.i = or disjoint i16 %shl6040.i.i, %z6033.i.i
  store i16 %op6044.i.i, ptr inttoptr (i64 1864693252990 to ptr), align 2
  store i16 %op6044.i.i, ptr inttoptr (i64 1864693252992 to ptr), align 128
  %ld6063.i.i = load i8, ptr inttoptr (i64 1864693252948 to ptr), align 4
  %ld6070.i.i = load i8, ptr inttoptr (i64 1864693252716 to ptr), align 4
  %ld6077.i.i = load i8, ptr inttoptr (i64 1864693252380 to ptr), align 4
  %426 = and i8 %ld6077.i.i, 1
  %m6079.i.i = zext nneg i8 %426 to i64
  %z6085.i.i = zext i8 %ld6063.i.i to i64
  %z6092.i.i = zext i8 %ld6070.i.i to i64
  %op6089.i.i = add nuw nsw i64 %z6092.i.i, %z6085.i.i
  %op6096.i.i = add nuw nsw i64 %op6089.i.i, %m6079.i.i
  %t6111.i.i = trunc i64 %op6096.i.i to i8
  store i8 %t6111.i.i, ptr inttoptr (i64 1864693252994 to ptr), align 2
  store i8 %t6111.i.i, ptr inttoptr (i64 1864693252995 to ptr), align 1
  %shr6123.i.i = lshr i64 %op6096.i.i, 8
  %t6133.i.i = trunc nuw nsw i64 %shr6123.i.i to i8
  store i8 %t6133.i.i, ptr inttoptr (i64 1864693252996 to ptr), align 4
  store i8 %t6133.i.i, ptr inttoptr (i64 1864693252997 to ptr), align 1
  %ld6142.i.i = load i8, ptr inttoptr (i64 1864693252994 to ptr), align 2
  %z6143.i.i = zext i8 %ld6142.i.i to i16
  %ld6146.i.i = load i8, ptr inttoptr (i64 1864693252996 to ptr), align 4
  %427 = and i8 %ld6146.i.i, 1
  %m6148.i.i = zext nneg i8 %427 to i16
  %shl6150.i.i = shl nuw nsw i16 %m6148.i.i, 8
  %op6154.i.i = or disjoint i16 %shl6150.i.i, %z6143.i.i
  store i16 %op6154.i.i, ptr inttoptr (i64 1864693252998 to ptr), align 2
  store i16 %op6154.i.i, ptr inttoptr (i64 1864693253000 to ptr), align 8
  %ld6173.i.i = load i8, ptr inttoptr (i64 1864693252946 to ptr), align 2
  %ld6180.i.i = load i8, ptr inttoptr (i64 1864693252714 to ptr), align 2
  %ld6187.i.i = load i8, ptr inttoptr (i64 1864693252384 to ptr), align 32
  %428 = and i8 %ld6187.i.i, 1
  %m6189.i.i = zext nneg i8 %428 to i64
  %z6195.i.i = zext i8 %ld6173.i.i to i64
  %z6202.i.i = zext i8 %ld6180.i.i to i64
  %op6199.i.i = add nuw nsw i64 %z6202.i.i, %z6195.i.i
  %op6206.i.i = add nuw nsw i64 %op6199.i.i, %m6189.i.i
  %t6221.i.i = trunc i64 %op6206.i.i to i8
  store i8 %t6221.i.i, ptr inttoptr (i64 1864693253002 to ptr), align 2
  store i8 %t6221.i.i, ptr inttoptr (i64 1864693253003 to ptr), align 1
  %shr6233.i.i = lshr i64 %op6206.i.i, 8
  %t6243.i.i = trunc nuw nsw i64 %shr6233.i.i to i8
  store i8 %t6243.i.i, ptr inttoptr (i64 1864693253004 to ptr), align 4
  store i8 %t6243.i.i, ptr inttoptr (i64 1864693253005 to ptr), align 1
  %ld6252.i.i = load i8, ptr inttoptr (i64 1864693253002 to ptr), align 2
  %z6253.i.i = zext i8 %ld6252.i.i to i16
  %ld6256.i.i = load i8, ptr inttoptr (i64 1864693253004 to ptr), align 4
  %429 = and i8 %ld6256.i.i, 1
  %m6258.i.i = zext nneg i8 %429 to i16
  %shl6260.i.i = shl nuw nsw i16 %m6258.i.i, 8
  %op6264.i.i = or disjoint i16 %shl6260.i.i, %z6253.i.i
  store i16 %op6264.i.i, ptr inttoptr (i64 1864693253006 to ptr), align 2
  store i16 %op6264.i.i, ptr inttoptr (i64 1864693253008 to ptr), align 16
  %ld6283.i.i = load i8, ptr inttoptr (i64 1864693252946 to ptr), align 2
  %ld6290.i.i = load i8, ptr inttoptr (i64 1864693252714 to ptr), align 2
  %ld6297.i.i = load i8, ptr inttoptr (i64 1864693252382 to ptr), align 2
  %430 = and i8 %ld6297.i.i, 1
  %m6299.i.i = zext nneg i8 %430 to i64
  %z6305.i.i = zext i8 %ld6283.i.i to i64
  %z6312.i.i = zext i8 %ld6290.i.i to i64
  %op6309.i.i = add nuw nsw i64 %z6312.i.i, %z6305.i.i
  %op6316.i.i = add nuw nsw i64 %op6309.i.i, %m6299.i.i
  %t6331.i.i = trunc i64 %op6316.i.i to i8
  store i8 %t6331.i.i, ptr inttoptr (i64 1864693253010 to ptr), align 2
  store i8 %t6331.i.i, ptr inttoptr (i64 1864693253011 to ptr), align 1
  %shr6343.i.i = lshr i64 %op6316.i.i, 8
  %t6353.i.i = trunc nuw nsw i64 %shr6343.i.i to i8
  store i8 %t6353.i.i, ptr inttoptr (i64 1864693253012 to ptr), align 4
  store i8 %t6353.i.i, ptr inttoptr (i64 1864693253013 to ptr), align 1
  %ld6362.i.i = load i8, ptr inttoptr (i64 1864693253010 to ptr), align 2
  %z6363.i.i = zext i8 %ld6362.i.i to i16
  %ld6366.i.i = load i8, ptr inttoptr (i64 1864693253012 to ptr), align 4
  %431 = and i8 %ld6366.i.i, 1
  %m6368.i.i = zext nneg i8 %431 to i16
  %shl6370.i.i = shl nuw nsw i16 %m6368.i.i, 8
  %op6374.i.i = or disjoint i16 %shl6370.i.i, %z6363.i.i
  store i16 %op6374.i.i, ptr inttoptr (i64 1864693253014 to ptr), align 2
  store i16 %op6374.i.i, ptr inttoptr (i64 1864693253016 to ptr), align 8
  %ld6393.i.i = load i8, ptr inttoptr (i64 1864693252386 to ptr), align 2
  %432 = and i8 %ld6393.i.i, 1
  %cmp6399.i.i = icmp eq i8 %432, 0
  %.val3352 = load i16, ptr inttoptr (i64 1864693253006 to ptr), align 2
  %.val3353 = load i16, ptr inttoptr (i64 1864693253014 to ptr), align 2
  %cnd6415.i.i.in.in = select i1 %cmp6399.i.i, i16 %.val3352, i16 %.val3353
  %cnd6415.i.i.in = and i16 %cnd6415.i.i.in.in, 511
  store i16 %cnd6415.i.i.in, ptr inttoptr (i64 1864693253018 to ptr), align 2
  store i16 %cnd6415.i.i.in, ptr inttoptr (i64 1864693253020 to ptr), align 4
  %ld6433.i.i = load i16, ptr inttoptr (i64 1864693253018 to ptr), align 2
  %433 = lshr i16 %ld6433.i.i, 8
  %434 = trunc nuw i16 %433 to i8
  %t6441.i.i = and i8 %434, 1
  store i8 %t6441.i.i, ptr inttoptr (i64 1864693253022 to ptr), align 2
  store i8 %t6441.i.i, ptr inttoptr (i64 1864693253023 to ptr), align 1
  %ld6457.i.i = load i8, ptr inttoptr (i64 1864693253022 to ptr), align 2
  %435 = and i8 %ld6457.i.i, 1
  %cmp6463.i.i = icmp eq i8 %435, 0
  %.val3354 = load i16, ptr inttoptr (i64 1864693252990 to ptr), align 2
  %.val3355 = load i16, ptr inttoptr (i64 1864693252998 to ptr), align 2
  %cnd6479.i.i.in.in = select i1 %cmp6463.i.i, i16 %.val3354, i16 %.val3355
  %cnd6479.i.i.in = and i16 %cnd6479.i.i.in.in, 511
  store i16 %cnd6479.i.i.in, ptr inttoptr (i64 1864693253024 to ptr), align 32
  store i16 %cnd6479.i.i.in, ptr inttoptr (i64 1864693253026 to ptr), align 2
  %ld6497.i.i = load i16, ptr inttoptr (i64 1864693253024 to ptr), align 32
  %t6504.i.i = trunc i16 %ld6497.i.i to i8
  store i8 %t6504.i.i, ptr inttoptr (i64 1864693253028 to ptr), align 4
  store i8 %t6504.i.i, ptr inttoptr (i64 1864693253029 to ptr), align 1
  %ld6520.i.i = load i16, ptr inttoptr (i64 1864693253024 to ptr), align 32
  %436 = lshr i16 %ld6520.i.i, 8
  %437 = trunc nuw i16 %436 to i8
  %t6528.i.i = and i8 %437, 1
  store i8 %t6528.i.i, ptr inttoptr (i64 1864693253030 to ptr), align 2
  store i8 %t6528.i.i, ptr inttoptr (i64 1864693253031 to ptr), align 1
  %ld6544.i.i = load i8, ptr inttoptr (i64 1864693253030 to ptr), align 2
  %438 = and i8 %ld6544.i.i, 1
  %cmp6550.i.i = icmp eq i8 %438, 0
  %.val3356 = load i16, ptr inttoptr (i64 1864693252982 to ptr), align 2
  %.val3357 = load i16, ptr inttoptr (i64 1864693252974 to ptr), align 2
  %cnd6566.i.i.in.in = select i1 %cmp6550.i.i, i16 %.val3356, i16 %.val3357
  %cnd6566.i.i.in = and i16 %cnd6566.i.i.in.in, 511
  store i16 %cnd6566.i.i.in, ptr inttoptr (i64 1864693253032 to ptr), align 8
  store i16 %cnd6566.i.i.in, ptr inttoptr (i64 1864693253034 to ptr), align 2
  %ld6584.i.i = load i16, ptr inttoptr (i64 1864693253032 to ptr), align 8
  %t6591.i.i = trunc i16 %ld6584.i.i to i8
  store i8 %t6591.i.i, ptr inttoptr (i64 1864693253036 to ptr), align 4
  store i8 %t6591.i.i, ptr inttoptr (i64 1864693253037 to ptr), align 1
  %ld6607.i.i = load i16, ptr inttoptr (i64 1864693253032 to ptr), align 8
  %439 = lshr i16 %ld6607.i.i, 8
  %440 = trunc nuw i16 %439 to i8
  %t6615.i.i = and i8 %440, 1
  store i8 %t6615.i.i, ptr inttoptr (i64 1864693253038 to ptr), align 2
  store i8 %t6615.i.i, ptr inttoptr (i64 1864693253039 to ptr), align 1
  %ld6631.i.i = load i8, ptr inttoptr (i64 1864693253038 to ptr), align 2
  %441 = and i8 %ld6631.i.i, 1
  %cmp6637.i.i = icmp eq i8 %441, 0
  %.val3358 = load i16, ptr inttoptr (i64 1864693252966 to ptr), align 2
  %.val3359 = load i16, ptr inttoptr (i64 1864693252958 to ptr), align 2
  %cnd6653.i.i.in.in = select i1 %cmp6637.i.i, i16 %.val3358, i16 %.val3359
  %cnd6653.i.i.in = and i16 %cnd6653.i.i.in.in, 511
  store i16 %cnd6653.i.i.in, ptr inttoptr (i64 1864693253040 to ptr), align 16
  store i16 %cnd6653.i.i.in, ptr inttoptr (i64 1864693253042 to ptr), align 2
  %ld6671.i.i = load i16, ptr inttoptr (i64 1864693253040 to ptr), align 16
  %t6678.i.i = trunc i16 %ld6671.i.i to i8
  store i8 %t6678.i.i, ptr inttoptr (i64 1864693253044 to ptr), align 4
  store i8 %t6678.i.i, ptr inttoptr (i64 1864693253045 to ptr), align 1
  %ld6694.i.i = load i16, ptr inttoptr (i64 1864693253040 to ptr), align 16
  %442 = lshr i16 %ld6694.i.i, 8
  %443 = trunc nuw i16 %442 to i8
  %t6702.i.i = and i8 %443, 1
  store i8 %t6702.i.i, ptr inttoptr (i64 1864693253046 to ptr), align 2
  store i8 %t6702.i.i, ptr inttoptr (i64 1864693253047 to ptr), align 1
  %ld6718.i.i = load i16, ptr inttoptr (i64 1864693253018 to ptr), align 2
  %t6725.i.i = trunc i16 %ld6718.i.i to i8
  store i8 %t6725.i.i, ptr inttoptr (i64 1864693253048 to ptr), align 8
  store i8 %t6725.i.i, ptr inttoptr (i64 1864693253049 to ptr), align 1
  %ld6741.i.i = load i8, ptr inttoptr (i64 1864693253048 to ptr), align 8
  %z6742.i.i = zext i8 %ld6741.i.i to i32
  %ld6745.i.i = load i8, ptr inttoptr (i64 1864693253028 to ptr), align 4
  %z6746.i.i = zext i8 %ld6745.i.i to i32
  %shl6749.i.i = shl nuw nsw i32 %z6746.i.i, 8
  %op6753.i.i = or disjoint i32 %shl6749.i.i, %z6742.i.i
  %ld6756.i.i = load i8, ptr inttoptr (i64 1864693253036 to ptr), align 4
  %z6757.i.i = zext i8 %ld6756.i.i to i32
  %shl6760.i.i = shl nuw nsw i32 %z6757.i.i, 16
  %op6764.i.i = or disjoint i32 %op6753.i.i, %shl6760.i.i
  %ld6767.i.i = load i8, ptr inttoptr (i64 1864693253044 to ptr), align 4
  %z6768.i.i = zext i8 %ld6767.i.i to i32
  %shl6771.i.i = shl nuw i32 %z6768.i.i, 24
  %op6775.i.i = or disjoint i32 %op6764.i.i, %shl6771.i.i
  store i32 %op6775.i.i, ptr inttoptr (i64 1864693253050 to ptr), align 2
  store i32 %op6775.i.i, ptr inttoptr (i64 1864693253054 to ptr), align 2
  %ld6794.i.i = load i8, ptr inttoptr (i64 1864693252610 to ptr), align 2
  %444 = and i8 %ld6794.i.i, 1
  %cmp6797.i.i.not = icmp eq i8 %444, 0
  br i1 %cmp6797.i.i.not, label %ifend6882.i.i, label %then6800.i.i

then6800.i.i:                                     ; preds = %ifend3950.i.i
  %ld6803.i.i = load i32, ptr inttoptr (i64 1864693253050 to ptr), align 2
  %cmp6824.i.i.not = icmp eq i32 %vid1187.i.i.0, %ld6803.i.i
  %or.cond3281 = select i1 %cmp3865.i.i.not, i1 true, i1 %cmp6824.i.i.not
  br i1 %or.cond3281, label %ifend6841.i.i, label %then6830.i.i

then6830.i.i:                                     ; preds = %then6800.i.i
  %z6820.i.i = zext i32 %ld6803.i.i to i64
  %z6817.i.i = zext nneg i32 %vid1187.i.i.0 to i64
  store i64 %component_id_id1187.i.i.0, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 108, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.i.0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z6817.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z6820.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend6841.i.i

ifend6841.i.i:                                    ; preds = %then6800.i.i, %then6830.i.i
  %op6850.i.i3216 = or i32 %ld6803.i.i, %vid1187.i.i.0
  store i32 %ld6803.i.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld6803.i.i, ptr inttoptr (i64 1864693253313 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253312 to ptr), align 64
  br label %ifend6882.i.i

ifend6882.i.i:                                    ; preds = %ifend3950.i.i, %ifend6841.i.i
  %vid1187.i.i.1 = phi i32 [ %op6850.i.i3216, %ifend6841.i.i ], [ %vid1187.i.i.0, %ifend3950.i.i ]
  %component_id_id1187.i.i.1 = phi i64 [ 108, %ifend6841.i.i ], [ %component_id_id1187.i.i.0, %ifend3950.i.i ]
  %component_top_id_id1187.i.i.1 = phi i64 [ 26917494862676192, %ifend6841.i.i ], [ %component_top_id_id1187.i.i.0, %ifend3950.i.i ]
  %ld6884.i.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  store i32 %ld6884.i.i, ptr inttoptr (i64 1864693253058 to ptr), align 2
  store i32 %ld6884.i.i, ptr inttoptr (i64 1864693253062 to ptr), align 2
  %ld6904.i.i = load i32, ptr inttoptr (i64 1864693253058 to ptr), align 2
  %t6909.i.i = trunc i32 %ld6904.i.i to i8
  store i8 %t6909.i.i, ptr inttoptr (i64 1864693253066 to ptr), align 2
  store i8 %t6909.i.i, ptr inttoptr (i64 1864693253067 to ptr), align 1
  %ld6925.i.i = load i32, ptr inttoptr (i64 1864693253058 to ptr), align 2
  %445 = lshr i32 %ld6925.i.i, 8
  %t6935.i.i = trunc i32 %445 to i8
  store i8 %t6935.i.i, ptr inttoptr (i64 1864693253068 to ptr), align 4
  store i8 %t6935.i.i, ptr inttoptr (i64 1864693253069 to ptr), align 1
  %ld6951.i.i = load i32, ptr inttoptr (i64 1864693253058 to ptr), align 2
  %446 = lshr i32 %ld6951.i.i, 16
  %t6961.i.i = trunc i32 %446 to i8
  store i8 %t6961.i.i, ptr inttoptr (i64 1864693253070 to ptr), align 2
  store i8 %t6961.i.i, ptr inttoptr (i64 1864693253071 to ptr), align 1
  %ld6977.i.i = load i32, ptr inttoptr (i64 1864693253058 to ptr), align 2
  %447 = lshr i32 %ld6977.i.i, 24
  %t6987.i.i = trunc nuw i32 %447 to i8
  store i8 %t6987.i.i, ptr inttoptr (i64 1864693253072 to ptr), align 16
  store i8 %t6987.i.i, ptr inttoptr (i64 1864693253073 to ptr), align 1
  %ld7003.i.i = load i8, ptr inttoptr (i64 1864693253072 to ptr), align 16
  %ld7010.i.i = load i8, ptr inttoptr (i64 1864693252736 to ptr), align 128
  %ld7017.i.i = load i8, ptr inttoptr (i64 1864693252406 to ptr), align 2
  %448 = and i8 %ld7017.i.i, 1
  %m7019.i.i = zext nneg i8 %448 to i64
  %z7025.i.i = zext i8 %ld7003.i.i to i64
  %z7032.i.i = zext i8 %ld7010.i.i to i64
  %op7029.i.i = add nuw nsw i64 %z7032.i.i, %z7025.i.i
  %op7036.i.i = add nuw nsw i64 %op7029.i.i, %m7019.i.i
  %t7051.i.i = trunc i64 %op7036.i.i to i8
  store i8 %t7051.i.i, ptr inttoptr (i64 1864693253074 to ptr), align 2
  store i8 %t7051.i.i, ptr inttoptr (i64 1864693253075 to ptr), align 1
  %shr7063.i.i = lshr i64 %op7036.i.i, 8
  %t7073.i.i = trunc nuw nsw i64 %shr7063.i.i to i8
  store i8 %t7073.i.i, ptr inttoptr (i64 1864693253076 to ptr), align 4
  store i8 %t7073.i.i, ptr inttoptr (i64 1864693253077 to ptr), align 1
  %ld7082.i.i = load i8, ptr inttoptr (i64 1864693253074 to ptr), align 2
  %z7083.i.i = zext i8 %ld7082.i.i to i16
  %ld7086.i.i = load i8, ptr inttoptr (i64 1864693253076 to ptr), align 4
  %449 = and i8 %ld7086.i.i, 1
  %m7088.i.i = zext nneg i8 %449 to i16
  %shl7090.i.i = shl nuw nsw i16 %m7088.i.i, 8
  %op7094.i.i = or disjoint i16 %shl7090.i.i, %z7083.i.i
  store i16 %op7094.i.i, ptr inttoptr (i64 1864693253078 to ptr), align 2
  store i16 %op7094.i.i, ptr inttoptr (i64 1864693253080 to ptr), align 8
  %ld7113.i.i = load i8, ptr inttoptr (i64 1864693253072 to ptr), align 16
  %ld7120.i.i = load i8, ptr inttoptr (i64 1864693252736 to ptr), align 128
  %ld7127.i.i = load i8, ptr inttoptr (i64 1864693252408 to ptr), align 8
  %450 = and i8 %ld7127.i.i, 1
  %m7129.i.i = zext nneg i8 %450 to i64
  %z7135.i.i = zext i8 %ld7113.i.i to i64
  %z7142.i.i = zext i8 %ld7120.i.i to i64
  %op7139.i.i = add nuw nsw i64 %z7142.i.i, %z7135.i.i
  %op7146.i.i = add nuw nsw i64 %op7139.i.i, %m7129.i.i
  %t7161.i.i = trunc i64 %op7146.i.i to i8
  store i8 %t7161.i.i, ptr inttoptr (i64 1864693253082 to ptr), align 2
  store i8 %t7161.i.i, ptr inttoptr (i64 1864693253083 to ptr), align 1
  %shr7173.i.i = lshr i64 %op7146.i.i, 8
  %t7183.i.i = trunc nuw nsw i64 %shr7173.i.i to i8
  store i8 %t7183.i.i, ptr inttoptr (i64 1864693253084 to ptr), align 4
  store i8 %t7183.i.i, ptr inttoptr (i64 1864693253085 to ptr), align 1
  %ld7192.i.i = load i8, ptr inttoptr (i64 1864693253082 to ptr), align 2
  %z7193.i.i = zext i8 %ld7192.i.i to i16
  %ld7196.i.i = load i8, ptr inttoptr (i64 1864693253084 to ptr), align 4
  %451 = and i8 %ld7196.i.i, 1
  %m7198.i.i = zext nneg i8 %451 to i16
  %shl7200.i.i = shl nuw nsw i16 %m7198.i.i, 8
  %op7204.i.i = or disjoint i16 %shl7200.i.i, %z7193.i.i
  store i16 %op7204.i.i, ptr inttoptr (i64 1864693253086 to ptr), align 2
  store i16 %op7204.i.i, ptr inttoptr (i64 1864693253088 to ptr), align 32
  %ld7223.i.i = load i8, ptr inttoptr (i64 1864693253070 to ptr), align 2
  %ld7230.i.i = load i8, ptr inttoptr (i64 1864693252734 to ptr), align 2
  %ld7237.i.i = load i8, ptr inttoptr (i64 1864693252410 to ptr), align 2
  %452 = and i8 %ld7237.i.i, 1
  %m7239.i.i = zext nneg i8 %452 to i64
  %z7245.i.i = zext i8 %ld7223.i.i to i64
  %z7252.i.i = zext i8 %ld7230.i.i to i64
  %op7249.i.i = add nuw nsw i64 %z7252.i.i, %z7245.i.i
  %op7256.i.i = add nuw nsw i64 %op7249.i.i, %m7239.i.i
  %t7271.i.i = trunc i64 %op7256.i.i to i8
  store i8 %t7271.i.i, ptr inttoptr (i64 1864693253090 to ptr), align 2
  store i8 %t7271.i.i, ptr inttoptr (i64 1864693253091 to ptr), align 1
  %shr7283.i.i = lshr i64 %op7256.i.i, 8
  %t7293.i.i = trunc nuw nsw i64 %shr7283.i.i to i8
  store i8 %t7293.i.i, ptr inttoptr (i64 1864693253092 to ptr), align 4
  store i8 %t7293.i.i, ptr inttoptr (i64 1864693253093 to ptr), align 1
  %ld7302.i.i = load i8, ptr inttoptr (i64 1864693253090 to ptr), align 2
  %z7303.i.i = zext i8 %ld7302.i.i to i16
  %ld7306.i.i = load i8, ptr inttoptr (i64 1864693253092 to ptr), align 4
  %453 = and i8 %ld7306.i.i, 1
  %m7308.i.i = zext nneg i8 %453 to i16
  %shl7310.i.i = shl nuw nsw i16 %m7308.i.i, 8
  %op7314.i.i = or disjoint i16 %shl7310.i.i, %z7303.i.i
  store i16 %op7314.i.i, ptr inttoptr (i64 1864693253094 to ptr), align 2
  store i16 %op7314.i.i, ptr inttoptr (i64 1864693253096 to ptr), align 8
  %ld7333.i.i = load i8, ptr inttoptr (i64 1864693253070 to ptr), align 2
  %ld7340.i.i = load i8, ptr inttoptr (i64 1864693252734 to ptr), align 2
  %ld7347.i.i = load i8, ptr inttoptr (i64 1864693252412 to ptr), align 4
  %454 = and i8 %ld7347.i.i, 1
  %m7349.i.i = zext nneg i8 %454 to i64
  %z7355.i.i = zext i8 %ld7333.i.i to i64
  %z7362.i.i = zext i8 %ld7340.i.i to i64
  %op7359.i.i = add nuw nsw i64 %z7362.i.i, %z7355.i.i
  %op7366.i.i = add nuw nsw i64 %op7359.i.i, %m7349.i.i
  %t7381.i.i = trunc i64 %op7366.i.i to i8
  store i8 %t7381.i.i, ptr inttoptr (i64 1864693253098 to ptr), align 2
  store i8 %t7381.i.i, ptr inttoptr (i64 1864693253099 to ptr), align 1
  %shr7393.i.i = lshr i64 %op7366.i.i, 8
  %t7403.i.i = trunc nuw nsw i64 %shr7393.i.i to i8
  store i8 %t7403.i.i, ptr inttoptr (i64 1864693253100 to ptr), align 4
  store i8 %t7403.i.i, ptr inttoptr (i64 1864693253101 to ptr), align 1
  %ld7412.i.i = load i8, ptr inttoptr (i64 1864693253098 to ptr), align 2
  %z7413.i.i = zext i8 %ld7412.i.i to i16
  %ld7416.i.i = load i8, ptr inttoptr (i64 1864693253100 to ptr), align 4
  %455 = and i8 %ld7416.i.i, 1
  %m7418.i.i = zext nneg i8 %455 to i16
  %shl7420.i.i = shl nuw nsw i16 %m7418.i.i, 8
  %op7424.i.i = or disjoint i16 %shl7420.i.i, %z7413.i.i
  store i16 %op7424.i.i, ptr inttoptr (i64 1864693253102 to ptr), align 2
  store i16 %op7424.i.i, ptr inttoptr (i64 1864693253104 to ptr), align 16
  %ld7443.i.i = load i8, ptr inttoptr (i64 1864693253068 to ptr), align 4
  %ld7450.i.i = load i8, ptr inttoptr (i64 1864693252732 to ptr), align 4
  %ld7457.i.i = load i8, ptr inttoptr (i64 1864693252414 to ptr), align 2
  %456 = and i8 %ld7457.i.i, 1
  %m7459.i.i = zext nneg i8 %456 to i64
  %z7465.i.i = zext i8 %ld7443.i.i to i64
  %z7472.i.i = zext i8 %ld7450.i.i to i64
  %op7469.i.i = add nuw nsw i64 %z7472.i.i, %z7465.i.i
  %op7476.i.i = add nuw nsw i64 %op7469.i.i, %m7459.i.i
  %t7491.i.i = trunc i64 %op7476.i.i to i8
  store i8 %t7491.i.i, ptr inttoptr (i64 1864693253106 to ptr), align 2
  store i8 %t7491.i.i, ptr inttoptr (i64 1864693253107 to ptr), align 1
  %shr7503.i.i = lshr i64 %op7476.i.i, 8
  %t7513.i.i = trunc nuw nsw i64 %shr7503.i.i to i8
  store i8 %t7513.i.i, ptr inttoptr (i64 1864693253108 to ptr), align 4
  store i8 %t7513.i.i, ptr inttoptr (i64 1864693253109 to ptr), align 1
  %ld7522.i.i = load i8, ptr inttoptr (i64 1864693253106 to ptr), align 2
  %z7523.i.i = zext i8 %ld7522.i.i to i16
  %ld7526.i.i = load i8, ptr inttoptr (i64 1864693253108 to ptr), align 4
  %457 = and i8 %ld7526.i.i, 1
  %m7528.i.i = zext nneg i8 %457 to i16
  %shl7530.i.i = shl nuw nsw i16 %m7528.i.i, 8
  %op7534.i.i = or disjoint i16 %shl7530.i.i, %z7523.i.i
  store i16 %op7534.i.i, ptr inttoptr (i64 1864693253110 to ptr), align 2
  store i16 %op7534.i.i, ptr inttoptr (i64 1864693253112 to ptr), align 8
  %ld7553.i.i = load i8, ptr inttoptr (i64 1864693253068 to ptr), align 4
  %ld7560.i.i = load i8, ptr inttoptr (i64 1864693252732 to ptr), align 4
  %ld7567.i.i = load i8, ptr inttoptr (i64 1864693252416 to ptr), align 64
  %458 = and i8 %ld7567.i.i, 1
  %m7569.i.i = zext nneg i8 %458 to i64
  %z7575.i.i = zext i8 %ld7553.i.i to i64
  %z7582.i.i = zext i8 %ld7560.i.i to i64
  %op7579.i.i = add nuw nsw i64 %z7582.i.i, %z7575.i.i
  %op7586.i.i = add nuw nsw i64 %op7579.i.i, %m7569.i.i
  %t7601.i.i = trunc i64 %op7586.i.i to i8
  store i8 %t7601.i.i, ptr inttoptr (i64 1864693253114 to ptr), align 2
  store i8 %t7601.i.i, ptr inttoptr (i64 1864693253115 to ptr), align 1
  %shr7613.i.i = lshr i64 %op7586.i.i, 8
  %t7623.i.i = trunc nuw nsw i64 %shr7613.i.i to i8
  store i8 %t7623.i.i, ptr inttoptr (i64 1864693253116 to ptr), align 4
  store i8 %t7623.i.i, ptr inttoptr (i64 1864693253117 to ptr), align 1
  %ld7632.i.i = load i8, ptr inttoptr (i64 1864693253114 to ptr), align 2
  %z7633.i.i = zext i8 %ld7632.i.i to i16
  %ld7636.i.i = load i8, ptr inttoptr (i64 1864693253116 to ptr), align 4
  %459 = and i8 %ld7636.i.i, 1
  %m7638.i.i = zext nneg i8 %459 to i16
  %shl7640.i.i = shl nuw nsw i16 %m7638.i.i, 8
  %op7644.i.i = or disjoint i16 %shl7640.i.i, %z7633.i.i
  store i16 %op7644.i.i, ptr inttoptr (i64 1864693253118 to ptr), align 2
  store i16 %op7644.i.i, ptr inttoptr (i64 1864693253120 to ptr), align 1024
  %ld7663.i.i = load i8, ptr inttoptr (i64 1864693253066 to ptr), align 2
  %ld7670.i.i = load i8, ptr inttoptr (i64 1864693252730 to ptr), align 2
  %ld7677.i.i = load i8, ptr inttoptr (i64 1864693252420 to ptr), align 4
  %460 = and i8 %ld7677.i.i, 1
  %m7679.i.i = zext nneg i8 %460 to i64
  %z7685.i.i = zext i8 %ld7663.i.i to i64
  %z7692.i.i = zext i8 %ld7670.i.i to i64
  %op7689.i.i = add nuw nsw i64 %z7692.i.i, %z7685.i.i
  %op7696.i.i = add nuw nsw i64 %op7689.i.i, %m7679.i.i
  %t7711.i.i = trunc i64 %op7696.i.i to i8
  store i8 %t7711.i.i, ptr inttoptr (i64 1864693253122 to ptr), align 2
  store i8 %t7711.i.i, ptr inttoptr (i64 1864693253123 to ptr), align 1
  %shr7723.i.i = lshr i64 %op7696.i.i, 8
  %t7733.i.i = trunc nuw nsw i64 %shr7723.i.i to i8
  store i8 %t7733.i.i, ptr inttoptr (i64 1864693253124 to ptr), align 4
  store i8 %t7733.i.i, ptr inttoptr (i64 1864693253125 to ptr), align 1
  %ld7742.i.i = load i8, ptr inttoptr (i64 1864693253122 to ptr), align 2
  %z7743.i.i = zext i8 %ld7742.i.i to i16
  %ld7746.i.i = load i8, ptr inttoptr (i64 1864693253124 to ptr), align 4
  %461 = and i8 %ld7746.i.i, 1
  %m7748.i.i = zext nneg i8 %461 to i16
  %shl7750.i.i = shl nuw nsw i16 %m7748.i.i, 8
  %op7754.i.i = or disjoint i16 %shl7750.i.i, %z7743.i.i
  store i16 %op7754.i.i, ptr inttoptr (i64 1864693253126 to ptr), align 2
  store i16 %op7754.i.i, ptr inttoptr (i64 1864693253128 to ptr), align 8
  %ld7773.i.i = load i8, ptr inttoptr (i64 1864693253066 to ptr), align 2
  %ld7780.i.i = load i8, ptr inttoptr (i64 1864693252730 to ptr), align 2
  %ld7787.i.i = load i8, ptr inttoptr (i64 1864693252418 to ptr), align 2
  %462 = and i8 %ld7787.i.i, 1
  %m7789.i.i = zext nneg i8 %462 to i64
  %z7795.i.i = zext i8 %ld7773.i.i to i64
  %z7802.i.i = zext i8 %ld7780.i.i to i64
  %op7799.i.i = add nuw nsw i64 %z7802.i.i, %z7795.i.i
  %op7806.i.i = add nuw nsw i64 %op7799.i.i, %m7789.i.i
  %t7821.i.i = trunc i64 %op7806.i.i to i8
  store i8 %t7821.i.i, ptr inttoptr (i64 1864693253130 to ptr), align 2
  store i8 %t7821.i.i, ptr inttoptr (i64 1864693253131 to ptr), align 1
  %shr7833.i.i = lshr i64 %op7806.i.i, 8
  %t7843.i.i = trunc nuw nsw i64 %shr7833.i.i to i8
  store i8 %t7843.i.i, ptr inttoptr (i64 1864693253132 to ptr), align 4
  store i8 %t7843.i.i, ptr inttoptr (i64 1864693253133 to ptr), align 1
  %ld7852.i.i = load i8, ptr inttoptr (i64 1864693253130 to ptr), align 2
  %z7853.i.i = zext i8 %ld7852.i.i to i16
  %ld7856.i.i = load i8, ptr inttoptr (i64 1864693253132 to ptr), align 4
  %463 = and i8 %ld7856.i.i, 1
  %m7858.i.i = zext nneg i8 %463 to i16
  %shl7860.i.i = shl nuw nsw i16 %m7858.i.i, 8
  %op7864.i.i = or disjoint i16 %shl7860.i.i, %z7853.i.i
  store i16 %op7864.i.i, ptr inttoptr (i64 1864693253134 to ptr), align 2
  store i16 %op7864.i.i, ptr inttoptr (i64 1864693253136 to ptr), align 16
  %ld7883.i.i = load i8, ptr inttoptr (i64 1864693252422 to ptr), align 2
  %464 = and i8 %ld7883.i.i, 1
  %cmp7889.i.i = icmp eq i8 %464, 0
  %.val3360 = load i16, ptr inttoptr (i64 1864693253126 to ptr), align 2
  %.val3361 = load i16, ptr inttoptr (i64 1864693253134 to ptr), align 2
  %cnd7905.i.i.in.in = select i1 %cmp7889.i.i, i16 %.val3360, i16 %.val3361
  %cnd7905.i.i.in = and i16 %cnd7905.i.i.in.in, 511
  store i16 %cnd7905.i.i.in, ptr inttoptr (i64 1864693253138 to ptr), align 2
  store i16 %cnd7905.i.i.in, ptr inttoptr (i64 1864693253140 to ptr), align 4
  %ld7923.i.i = load i16, ptr inttoptr (i64 1864693253138 to ptr), align 2
  %465 = lshr i16 %ld7923.i.i, 8
  %466 = trunc nuw i16 %465 to i8
  %t7931.i.i = and i8 %466, 1
  store i8 %t7931.i.i, ptr inttoptr (i64 1864693253142 to ptr), align 2
  store i8 %t7931.i.i, ptr inttoptr (i64 1864693253143 to ptr), align 1
  %ld7947.i.i = load i8, ptr inttoptr (i64 1864693253142 to ptr), align 2
  %467 = and i8 %ld7947.i.i, 1
  %cmp7953.i.i = icmp eq i8 %467, 0
  %.val3362 = load i16, ptr inttoptr (i64 1864693253110 to ptr), align 2
  %.val3363 = load i16, ptr inttoptr (i64 1864693253118 to ptr), align 2
  %cnd7969.i.i.in.in = select i1 %cmp7953.i.i, i16 %.val3362, i16 %.val3363
  %cnd7969.i.i.in = and i16 %cnd7969.i.i.in.in, 511
  store i16 %cnd7969.i.i.in, ptr inttoptr (i64 1864693253144 to ptr), align 8
  store i16 %cnd7969.i.i.in, ptr inttoptr (i64 1864693253146 to ptr), align 2
  %ld7987.i.i = load i16, ptr inttoptr (i64 1864693253144 to ptr), align 8
  %t7994.i.i = trunc i16 %ld7987.i.i to i8
  store i8 %t7994.i.i, ptr inttoptr (i64 1864693253148 to ptr), align 4
  store i8 %t7994.i.i, ptr inttoptr (i64 1864693253149 to ptr), align 1
  %ld8010.i.i = load i16, ptr inttoptr (i64 1864693253144 to ptr), align 8
  %468 = lshr i16 %ld8010.i.i, 8
  %469 = trunc nuw i16 %468 to i8
  %t8018.i.i = and i8 %469, 1
  store i8 %t8018.i.i, ptr inttoptr (i64 1864693253150 to ptr), align 2
  store i8 %t8018.i.i, ptr inttoptr (i64 1864693253151 to ptr), align 1
  %ld8034.i.i = load i8, ptr inttoptr (i64 1864693253150 to ptr), align 2
  %470 = and i8 %ld8034.i.i, 1
  %cmp8040.i.i = icmp eq i8 %470, 0
  %.val3364 = load i16, ptr inttoptr (i64 1864693253102 to ptr), align 2
  %.val3365 = load i16, ptr inttoptr (i64 1864693253094 to ptr), align 2
  %cnd8056.i.i.in.in = select i1 %cmp8040.i.i, i16 %.val3364, i16 %.val3365
  %cnd8056.i.i.in = and i16 %cnd8056.i.i.in.in, 511
  store i16 %cnd8056.i.i.in, ptr inttoptr (i64 1864693253152 to ptr), align 32
  store i16 %cnd8056.i.i.in, ptr inttoptr (i64 1864693253154 to ptr), align 2
  %ld8074.i.i = load i16, ptr inttoptr (i64 1864693253152 to ptr), align 32
  %t8081.i.i = trunc i16 %ld8074.i.i to i8
  store i8 %t8081.i.i, ptr inttoptr (i64 1864693253156 to ptr), align 4
  store i8 %t8081.i.i, ptr inttoptr (i64 1864693253157 to ptr), align 1
  %ld8097.i.i = load i16, ptr inttoptr (i64 1864693253152 to ptr), align 32
  %471 = lshr i16 %ld8097.i.i, 8
  %472 = trunc nuw i16 %471 to i8
  %t8105.i.i = and i8 %472, 1
  store i8 %t8105.i.i, ptr inttoptr (i64 1864693253158 to ptr), align 2
  store i8 %t8105.i.i, ptr inttoptr (i64 1864693253159 to ptr), align 1
  %ld8121.i.i = load i8, ptr inttoptr (i64 1864693253158 to ptr), align 2
  %473 = and i8 %ld8121.i.i, 1
  %cmp8127.i.i = icmp eq i8 %473, 0
  %.val3366 = load i16, ptr inttoptr (i64 1864693253086 to ptr), align 2
  %.val3367 = load i16, ptr inttoptr (i64 1864693253078 to ptr), align 2
  %cnd8143.i.i.in.in = select i1 %cmp8127.i.i, i16 %.val3366, i16 %.val3367
  %cnd8143.i.i.in = and i16 %cnd8143.i.i.in.in, 511
  store i16 %cnd8143.i.i.in, ptr inttoptr (i64 1864693253160 to ptr), align 8
  store i16 %cnd8143.i.i.in, ptr inttoptr (i64 1864693253162 to ptr), align 2
  %ld8161.i.i = load i16, ptr inttoptr (i64 1864693253160 to ptr), align 8
  %t8168.i.i = trunc i16 %ld8161.i.i to i8
  store i8 %t8168.i.i, ptr inttoptr (i64 1864693253164 to ptr), align 4
  store i8 %t8168.i.i, ptr inttoptr (i64 1864693253165 to ptr), align 1
  %ld8184.i.i = load i16, ptr inttoptr (i64 1864693253160 to ptr), align 8
  %474 = lshr i16 %ld8184.i.i, 8
  %475 = trunc nuw i16 %474 to i8
  %t8192.i.i = and i8 %475, 1
  store i8 %t8192.i.i, ptr inttoptr (i64 1864693253166 to ptr), align 2
  store i8 %t8192.i.i, ptr inttoptr (i64 1864693253167 to ptr), align 1
  %ld8208.i.i = load i16, ptr inttoptr (i64 1864693253138 to ptr), align 2
  %t8215.i.i = trunc i16 %ld8208.i.i to i8
  store i8 %t8215.i.i, ptr inttoptr (i64 1864693253168 to ptr), align 16
  store i8 %t8215.i.i, ptr inttoptr (i64 1864693253169 to ptr), align 1
  %ld8231.i.i = load i8, ptr inttoptr (i64 1864693253168 to ptr), align 16
  %z8232.i.i = zext i8 %ld8231.i.i to i32
  %ld8235.i.i = load i8, ptr inttoptr (i64 1864693253148 to ptr), align 4
  %z8236.i.i = zext i8 %ld8235.i.i to i32
  %shl8239.i.i = shl nuw nsw i32 %z8236.i.i, 8
  %op8243.i.i = or disjoint i32 %shl8239.i.i, %z8232.i.i
  %ld8246.i.i = load i8, ptr inttoptr (i64 1864693253156 to ptr), align 4
  %z8247.i.i = zext i8 %ld8246.i.i to i32
  %shl8250.i.i = shl nuw nsw i32 %z8247.i.i, 16
  %op8254.i.i = or disjoint i32 %op8243.i.i, %shl8250.i.i
  %ld8257.i.i = load i8, ptr inttoptr (i64 1864693253164 to ptr), align 4
  %z8258.i.i = zext i8 %ld8257.i.i to i32
  %shl8261.i.i = shl nuw i32 %z8258.i.i, 24
  %op8265.i.i = or disjoint i32 %op8254.i.i, %shl8261.i.i
  store i32 %op8265.i.i, ptr inttoptr (i64 1864693253170 to ptr), align 2
  store i32 %op8265.i.i, ptr inttoptr (i64 1864693253174 to ptr), align 2
  %ld8284.i.i = load i8, ptr inttoptr (i64 1864693252608 to ptr), align 512
  %476 = and i8 %ld8284.i.i, 1
  %cmp8287.i.i.not = icmp eq i8 %476, 0
  br i1 %cmp8287.i.i.not, label %ifend8372.i.i, label %then8290.i.i

then8290.i.i:                                     ; preds = %ifend6882.i.i
  %ld8293.i.i = load i32, ptr inttoptr (i64 1864693253170 to ptr), align 2
  %cmp8301.i.i.not = icmp eq i64 %component_id_id1187.i.i.1, 0
  %cmp8314.i.i.not = icmp eq i32 %vid1187.i.i.1, %ld8293.i.i
  %or.cond3283 = select i1 %cmp8301.i.i.not, i1 true, i1 %cmp8314.i.i.not
  br i1 %or.cond3283, label %ifend8331.i.i, label %then8320.i.i

then8320.i.i:                                     ; preds = %then8290.i.i
  %z8310.i.i = zext i32 %ld8293.i.i to i64
  %z8307.i.i = zext i32 %vid1187.i.i.1 to i64
  store i64 %component_id_id1187.i.i.1, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 105, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.i.1, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z8307.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z8310.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend8331.i.i

ifend8331.i.i:                                    ; preds = %then8290.i.i, %then8320.i.i
  %op8340.i.i3217 = or i32 %ld8293.i.i, %vid1187.i.i.1
  store i32 %ld8293.i.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld8293.i.i, ptr inttoptr (i64 1864693253308 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253307 to ptr), align 1
  br label %ifend8372.i.i

ifend8372.i.i:                                    ; preds = %ifend6882.i.i, %ifend8331.i.i
  %vid1187.i.i.2 = phi i32 [ %op8340.i.i3217, %ifend8331.i.i ], [ %vid1187.i.i.1, %ifend6882.i.i ]
  %component_id_id1187.i.i.2 = phi i64 [ 105, %ifend8331.i.i ], [ %component_id_id1187.i.i.1, %ifend6882.i.i ]
  %component_top_id_id1187.i.i.2 = phi i64 [ 26917494862676192, %ifend8331.i.i ], [ %component_top_id_id1187.i.i.1, %ifend6882.i.i ]
  %ld8374.i.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %ld8378.i.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %op8383.i.i.narrow = mul i32 %ld8378.i.i, %ld8374.i.i
  store i32 %op8383.i.i.narrow, ptr inttoptr (i64 1864693253178 to ptr), align 2
  store i32 %op8383.i.i.narrow, ptr inttoptr (i64 1864693253182 to ptr), align 2
  %ld8402.i.i = load i8, ptr inttoptr (i64 1864693252578 to ptr), align 2
  %477 = and i8 %ld8402.i.i, 1
  %cmp8405.i.i.not = icmp eq i8 %477, 0
  br i1 %cmp8405.i.i.not, label %ifend8490.i.i, label %then8408.i.i

then8408.i.i:                                     ; preds = %ifend8372.i.i
  %ld8411.i.i = load i32, ptr inttoptr (i64 1864693253178 to ptr), align 2
  %cmp8419.i.i.not = icmp eq i64 %component_id_id1187.i.i.2, 0
  %cmp8432.i.i.not = icmp eq i32 %vid1187.i.i.2, %ld8411.i.i
  %or.cond3284 = select i1 %cmp8419.i.i.not, i1 true, i1 %cmp8432.i.i.not
  br i1 %or.cond3284, label %ifend8449.i.i, label %then8438.i.i

then8438.i.i:                                     ; preds = %then8408.i.i
  %z8428.i.i = zext i32 %ld8411.i.i to i64
  %z8425.i.i = zext i32 %vid1187.i.i.2 to i64
  store i64 %component_id_id1187.i.i.2, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 144, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.i.2, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z8425.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z8428.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend8449.i.i

ifend8449.i.i:                                    ; preds = %then8408.i.i, %then8438.i.i
  %op8458.i.i3218 = or i32 %ld8411.i.i, %vid1187.i.i.2
  store i32 %ld8411.i.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld8411.i.i, ptr inttoptr (i64 1864693253343 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253342 to ptr), align 2
  br label %ifend8490.i.i

ifend8490.i.i:                                    ; preds = %ifend8372.i.i, %ifend8449.i.i
  %vid1187.i.i.3 = phi i32 [ %op8458.i.i3218, %ifend8449.i.i ], [ %vid1187.i.i.2, %ifend8372.i.i ]
  %component_id_id1187.i.i.3 = phi i64 [ 144, %ifend8449.i.i ], [ %component_id_id1187.i.i.2, %ifend8372.i.i ]
  %component_top_id_id1187.i.i.3 = phi i64 [ 26917494862676192, %ifend8449.i.i ], [ %component_top_id_id1187.i.i.2, %ifend8372.i.i ]
  %ld8492.i.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %ld8496.i.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %478 = and i32 %ld8496.i.i, 31
  %shr8502.i.i = lshr i32 %ld8492.i.i, %478
  store i32 %shr8502.i.i, ptr inttoptr (i64 1864693253186 to ptr), align 2
  store i32 %shr8502.i.i, ptr inttoptr (i64 1864693253190 to ptr), align 2
  %ld8521.i.i = load i8, ptr inttoptr (i64 1864693252580 to ptr), align 4
  %479 = and i8 %ld8521.i.i, 1
  %cmp8525.i.i.not = icmp eq i8 %479, 0
  br i1 %cmp8525.i.i.not, label %ifend8610.i.i, label %then8528.i.i

then8528.i.i:                                     ; preds = %ifend8490.i.i
  %ld8531.i.i = load i32, ptr inttoptr (i64 1864693253186 to ptr), align 2
  %cmp8539.i.i.not = icmp eq i64 %component_id_id1187.i.i.3, 0
  %cmp8552.i.i.not = icmp eq i32 %vid1187.i.i.3, %ld8531.i.i
  %or.cond3285 = select i1 %cmp8539.i.i.not, i1 true, i1 %cmp8552.i.i.not
  br i1 %or.cond3285, label %ifend8569.i.i, label %then8558.i.i

then8558.i.i:                                     ; preds = %then8528.i.i
  %z8548.i.i = zext i32 %ld8531.i.i to i64
  %z8545.i.i = zext i32 %vid1187.i.i.3 to i64
  store i64 %component_id_id1187.i.i.3, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 135, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.i.3, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z8545.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z8548.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend8569.i.i

ifend8569.i.i:                                    ; preds = %then8528.i.i, %then8558.i.i
  %op8578.i.i3219 = or i32 %ld8531.i.i, %vid1187.i.i.3
  store i32 %ld8531.i.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld8531.i.i, ptr inttoptr (i64 1864693253338 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253337 to ptr), align 1
  br label %ifend8610.i.i

ifend8610.i.i:                                    ; preds = %ifend8490.i.i, %ifend8569.i.i
  %vid1187.i.i.4 = phi i32 [ %op8578.i.i3219, %ifend8569.i.i ], [ %vid1187.i.i.3, %ifend8490.i.i ]
  %component_id_id1187.i.i.4 = phi i64 [ 135, %ifend8569.i.i ], [ %component_id_id1187.i.i.3, %ifend8490.i.i ]
  %component_top_id_id1187.i.i.4 = phi i64 [ 26917494862676192, %ifend8569.i.i ], [ %component_top_id_id1187.i.i.3, %ifend8490.i.i ]
  %ld8612.i.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %ld8617.i.i = load i8, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %480 = and i8 %ld8617.i.i, 31
  %m8619.i.i = zext nneg i8 %480 to i32
  %asr.i.i = ashr i32 %ld8612.i.i, %m8619.i.i
  store i32 %asr.i.i, ptr inttoptr (i64 1864693253194 to ptr), align 2
  store i32 %asr.i.i, ptr inttoptr (i64 1864693253198 to ptr), align 2
  %ld8642.i.i = load i8, ptr inttoptr (i64 1864693252588 to ptr), align 4
  %481 = and i8 %ld8642.i.i, 1
  %cmp8646.i.i.not = icmp eq i8 %481, 0
  br i1 %cmp8646.i.i.not, label %ifend8731.i.i, label %then8649.i.i

then8649.i.i:                                     ; preds = %ifend8610.i.i
  %ld8652.i.i = load i32, ptr inttoptr (i64 1864693253194 to ptr), align 2
  %cmp8660.i.i.not = icmp eq i64 %component_id_id1187.i.i.4, 0
  %cmp8673.i.i.not = icmp eq i32 %vid1187.i.i.4, %ld8652.i.i
  %or.cond3286 = select i1 %cmp8660.i.i.not, i1 true, i1 %cmp8673.i.i.not
  br i1 %or.cond3286, label %ifend8690.i.i, label %then8679.i.i

then8679.i.i:                                     ; preds = %then8649.i.i
  %z8669.i.i = zext i32 %ld8652.i.i to i64
  %z8666.i.i = zext i32 %vid1187.i.i.4 to i64
  store i64 %component_id_id1187.i.i.4, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 118, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.i.4, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z8666.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z8669.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend8690.i.i

ifend8690.i.i:                                    ; preds = %then8649.i.i, %then8679.i.i
  %op8699.i.i3220 = or i32 %ld8652.i.i, %vid1187.i.i.4
  store i32 %ld8652.i.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld8652.i.i, ptr inttoptr (i64 1864693253328 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253327 to ptr), align 1
  br label %ifend8731.i.i

ifend8731.i.i:                                    ; preds = %ifend8610.i.i, %ifend8690.i.i
  %vid1187.i.i.5 = phi i32 [ %op8699.i.i3220, %ifend8690.i.i ], [ %vid1187.i.i.4, %ifend8610.i.i ]
  %component_id_id1187.i.i.5 = phi i64 [ 118, %ifend8690.i.i ], [ %component_id_id1187.i.i.4, %ifend8610.i.i ]
  %component_top_id_id1187.i.i.5 = phi i64 [ 26917494862676192, %ifend8690.i.i ], [ %component_top_id_id1187.i.i.4, %ifend8610.i.i ]
  %ld8733.i.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %ld8737.i.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %482 = and i32 %ld8737.i.i, 31
  %shl8743.i.i = shl i32 %ld8733.i.i, %482
  store i32 %shl8743.i.i, ptr inttoptr (i64 1864693253202 to ptr), align 2
  store i32 %shl8743.i.i, ptr inttoptr (i64 1864693253206 to ptr), align 2
  %ld8762.i.i = load i8, ptr inttoptr (i64 1864693252614 to ptr), align 2
  %483 = and i8 %ld8762.i.i, 1
  %cmp8765.i.i.not = icmp eq i8 %483, 0
  br i1 %cmp8765.i.i.not, label %ifend8850.i.i, label %then8768.i.i

then8768.i.i:                                     ; preds = %ifend8731.i.i
  %ld8771.i.i = load i32, ptr inttoptr (i64 1864693253202 to ptr), align 2
  %cmp8779.i.i.not = icmp eq i64 %component_id_id1187.i.i.5, 0
  %cmp8792.i.i.not = icmp eq i32 %vid1187.i.i.5, %ld8771.i.i
  %or.cond3287 = select i1 %cmp8779.i.i.not, i1 true, i1 %cmp8792.i.i.not
  br i1 %or.cond3287, label %ifend8809.i.i, label %then8798.i.i

then8798.i.i:                                     ; preds = %then8768.i.i
  %z8788.i.i = zext i32 %ld8771.i.i to i64
  %z8785.i.i = zext i32 %vid1187.i.i.5 to i64
  store i64 %component_id_id1187.i.i.5, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 114, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.i.5, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z8785.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z8788.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend8809.i.i

ifend8809.i.i:                                    ; preds = %then8768.i.i, %then8798.i.i
  %op8818.i.i3221 = or i32 %ld8771.i.i, %vid1187.i.i.5
  store i32 %ld8771.i.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld8771.i.i, ptr inttoptr (i64 1864693253323 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253322 to ptr), align 2
  br label %ifend8850.i.i

ifend8850.i.i:                                    ; preds = %ifend8731.i.i, %ifend8809.i.i
  %vid1187.i.i.6 = phi i32 [ %op8818.i.i3221, %ifend8809.i.i ], [ %vid1187.i.i.5, %ifend8731.i.i ]
  %component_id_id1187.i.i.6 = phi i64 [ 114, %ifend8809.i.i ], [ %component_id_id1187.i.i.5, %ifend8731.i.i ]
  %component_top_id_id1187.i.i.6 = phi i64 [ 26917494862676192, %ifend8809.i.i ], [ %component_top_id_id1187.i.i.5, %ifend8731.i.i ]
  %ld8852.i.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %ld8856.i.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %op8861.i.i3222 = xor i32 %ld8856.i.i, %ld8852.i.i
  store i32 %op8861.i.i3222, ptr inttoptr (i64 1864693253210 to ptr), align 2
  store i32 %op8861.i.i3222, ptr inttoptr (i64 1864693253214 to ptr), align 2
  %ld8880.i.i = load i8, ptr inttoptr (i64 1864693252612 to ptr), align 4
  %484 = and i8 %ld8880.i.i, 1
  %cmp8883.i.i.not = icmp eq i8 %484, 0
  br i1 %cmp8883.i.i.not, label %ifend8968.i.i, label %then8886.i.i

then8886.i.i:                                     ; preds = %ifend8850.i.i
  %ld8889.i.i = load i32, ptr inttoptr (i64 1864693253210 to ptr), align 2
  %cmp8897.i.i.not = icmp eq i64 %component_id_id1187.i.i.6, 0
  %cmp8910.i.i.not = icmp eq i32 %vid1187.i.i.6, %ld8889.i.i
  %or.cond3288 = select i1 %cmp8897.i.i.not, i1 true, i1 %cmp8910.i.i.not
  br i1 %or.cond3288, label %ifend8927.i.i, label %then8916.i.i

then8916.i.i:                                     ; preds = %then8886.i.i
  %z8906.i.i = zext i32 %ld8889.i.i to i64
  %z8903.i.i = zext i32 %vid1187.i.i.6 to i64
  store i64 %component_id_id1187.i.i.6, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 112, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.i.6, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z8903.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z8906.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend8927.i.i

ifend8927.i.i:                                    ; preds = %then8886.i.i, %then8916.i.i
  %op8936.i.i3223 = or i32 %ld8889.i.i, %vid1187.i.i.6
  store i32 %ld8889.i.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld8889.i.i, ptr inttoptr (i64 1864693253318 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253317 to ptr), align 1
  br label %ifend8968.i.i

ifend8968.i.i:                                    ; preds = %ifend8850.i.i, %ifend8927.i.i
  %vid1187.i.i.7 = phi i32 [ %op8936.i.i3223, %ifend8927.i.i ], [ %vid1187.i.i.6, %ifend8850.i.i ]
  %component_id_id1187.i.i.7 = phi i64 [ 112, %ifend8927.i.i ], [ %component_id_id1187.i.i.6, %ifend8850.i.i ]
  %component_top_id_id1187.i.i.7 = phi i64 [ 26917494862676192, %ifend8927.i.i ], [ %component_top_id_id1187.i.i.6, %ifend8850.i.i ]
  %ld8970.i.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %485 = xor i32 %ld8970.i.i, -1
  store i32 %485, ptr inttoptr (i64 1864693253218 to ptr), align 2
  store i32 %485, ptr inttoptr (i64 1864693253222 to ptr), align 2
  %ld8992.i.i = load i32, ptr inttoptr (i64 1864693252738 to ptr), align 2
  %ld8996.i.i = load i32, ptr inttoptr (i64 1864693253218 to ptr), align 2
  %op9001.i.i3224 = and i32 %ld8996.i.i, %ld8992.i.i
  %486 = xor i32 %op9001.i.i3224, -1
  store i32 %486, ptr inttoptr (i64 1864693253226 to ptr), align 2
  store i32 %486, ptr inttoptr (i64 1864693253230 to ptr), align 2
  %ld9022.i.i = load i32, ptr inttoptr (i64 1864693253226 to ptr), align 2
  %487 = xor i32 %ld9022.i.i, -1
  store i32 %487, ptr inttoptr (i64 1864693253234 to ptr), align 2
  store i32 %487, ptr inttoptr (i64 1864693253238 to ptr), align 2
  %ld9044.i.i = load i8, ptr inttoptr (i64 1864693252606 to ptr), align 2
  %488 = and i8 %ld9044.i.i, 1
  %cmp9047.i.i.not = icmp eq i8 %488, 0
  br i1 %cmp9047.i.i.not, label %ifend9132.i.i, label %then9050.i.i

then9050.i.i:                                     ; preds = %ifend8968.i.i
  %ld9053.i.i = load i32, ptr inttoptr (i64 1864693253234 to ptr), align 2
  %cmp9061.i.i.not = icmp eq i64 %component_id_id1187.i.i.7, 0
  %cmp9074.i.i.not = icmp eq i32 %vid1187.i.i.7, %ld9053.i.i
  %or.cond3289 = select i1 %cmp9061.i.i.not, i1 true, i1 %cmp9074.i.i.not
  br i1 %or.cond3289, label %ifend9091.i.i, label %then9080.i.i

then9080.i.i:                                     ; preds = %then9050.i.i
  %z9070.i.i = zext i32 %ld9053.i.i to i64
  %z9067.i.i = zext i32 %vid1187.i.i.7 to i64
  store i64 %component_id_id1187.i.i.7, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 103, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.i.7, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z9067.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z9070.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend9091.i.i

ifend9091.i.i:                                    ; preds = %then9050.i.i, %then9080.i.i
  %op9100.i.i3225 = or i32 %ld9053.i.i, %vid1187.i.i.7
  store i32 %ld9053.i.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld9053.i.i, ptr inttoptr (i64 1864693253303 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253302 to ptr), align 2
  br label %ifend9132.i.i

ifend9132.i.i:                                    ; preds = %ifend8968.i.i, %ifend9091.i.i
  %vid1187.i.i.8 = phi i32 [ %op9100.i.i3225, %ifend9091.i.i ], [ %vid1187.i.i.7, %ifend8968.i.i ]
  %component_id_id1187.i.i.8 = phi i64 [ 103, %ifend9091.i.i ], [ %component_id_id1187.i.i.7, %ifend8968.i.i ]
  %component_top_id_id1187.i.i.8 = phi i64 [ 26917494862676192, %ifend9091.i.i ], [ %component_top_id_id1187.i.i.7, %ifend8968.i.i ]
  %ld9134.i.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %ld9138.i.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %op9143.i.i3226 = and i32 %ld9138.i.i, %ld9134.i.i
  %489 = xor i32 %op9143.i.i3226, -1
  store i32 %489, ptr inttoptr (i64 1864693253242 to ptr), align 2
  store i32 %489, ptr inttoptr (i64 1864693253246 to ptr), align 2
  %ld9164.i.i = load i32, ptr inttoptr (i64 1864693253242 to ptr), align 2
  %490 = xor i32 %ld9164.i.i, -1
  store i32 %490, ptr inttoptr (i64 1864693253250 to ptr), align 2
  store i32 %490, ptr inttoptr (i64 1864693253254 to ptr), align 2
  %ld9186.i.i = load i8, ptr inttoptr (i64 1864693252604 to ptr), align 4
  %491 = and i8 %ld9186.i.i, 1
  %cmp9189.i.i.not = icmp eq i8 %491, 0
  br i1 %cmp9189.i.i.not, label %ifend9274.i.i, label %then9192.i.i

then9192.i.i:                                     ; preds = %ifend9132.i.i
  %ld9195.i.i = load i32, ptr inttoptr (i64 1864693253250 to ptr), align 2
  %cmp9203.i.i.not = icmp eq i64 %component_id_id1187.i.i.8, 0
  %cmp9216.i.i.not = icmp eq i32 %vid1187.i.i.8, %ld9195.i.i
  %or.cond3290 = select i1 %cmp9203.i.i.not, i1 true, i1 %cmp9216.i.i.not
  br i1 %or.cond3290, label %ifend9233.i.i, label %then9222.i.i

then9222.i.i:                                     ; preds = %then9192.i.i
  %z9212.i.i = zext i32 %ld9195.i.i to i64
  %z9209.i.i = zext i32 %vid1187.i.i.8 to i64
  store i64 %component_id_id1187.i.i.8, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 98, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.i.8, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z9209.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z9212.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend9233.i.i

ifend9233.i.i:                                    ; preds = %then9192.i.i, %then9222.i.i
  %op9242.i.i3227 = or i32 %ld9195.i.i, %vid1187.i.i.8
  store i32 %ld9195.i.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld9195.i.i, ptr inttoptr (i64 1864693253298 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253297 to ptr), align 1
  br label %ifend9274.i.i

ifend9274.i.i:                                    ; preds = %ifend9132.i.i, %ifend9233.i.i
  %vid1187.i.i.9 = phi i32 [ %op9242.i.i3227, %ifend9233.i.i ], [ %vid1187.i.i.8, %ifend9132.i.i ]
  %component_id_id1187.i.i.9 = phi i64 [ 98, %ifend9233.i.i ], [ %component_id_id1187.i.i.8, %ifend9132.i.i ]
  %component_top_id_id1187.i.i.9 = phi i64 [ 26917494862676192, %ifend9233.i.i ], [ %component_top_id_id1187.i.i.8, %ifend9132.i.i ]
  %ld9276.i.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %492 = xor i32 %ld9276.i.i, -1
  store i32 %492, ptr inttoptr (i64 1864693253258 to ptr), align 2
  store i32 %492, ptr inttoptr (i64 1864693253262 to ptr), align 2
  %ld9298.i.i = load i32, ptr inttoptr (i64 1864693252746 to ptr), align 2
  %ld9302.i.i = load i32, ptr inttoptr (i64 1864693253258 to ptr), align 2
  %op9307.i.i3228 = and i32 %ld9302.i.i, %ld9298.i.i
  %493 = xor i32 %op9307.i.i3228, -1
  store i32 %493, ptr inttoptr (i64 1864693253266 to ptr), align 2
  store i32 %493, ptr inttoptr (i64 1864693253270 to ptr), align 2
  %ld9328.i.i = load i8, ptr inttoptr (i64 1864693252602 to ptr), align 2
  %494 = and i8 %ld9328.i.i, 1
  %cmp9331.i.i.not = icmp eq i8 %494, 0
  br i1 %cmp9331.i.i.not, label %ifend9416.i.i, label %then9334.i.i

then9334.i.i:                                     ; preds = %ifend9274.i.i
  %ld9337.i.i = load i32, ptr inttoptr (i64 1864693253266 to ptr), align 2
  %cmp9345.i.i.not = icmp eq i64 %component_id_id1187.i.i.9, 0
  %cmp9358.i.i.not = icmp eq i32 %vid1187.i.i.9, %ld9337.i.i
  %or.cond3291 = select i1 %cmp9345.i.i.not, i1 true, i1 %cmp9358.i.i.not
  br i1 %or.cond3291, label %ifend9375.i.i, label %then9364.i.i

then9364.i.i:                                     ; preds = %then9334.i.i
  %z9354.i.i = zext i32 %ld9337.i.i to i64
  %z9351.i.i = zext i32 %vid1187.i.i.9 to i64
  store i64 %component_id_id1187.i.i.9, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 95, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.i.9, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z9351.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z9354.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend9375.i.i

ifend9375.i.i:                                    ; preds = %then9334.i.i, %then9364.i.i
  %op9384.i.i3229 = or i32 %ld9337.i.i, %vid1187.i.i.9
  store i32 %ld9337.i.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld9337.i.i, ptr inttoptr (i64 1864693253288 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253287 to ptr), align 1
  br label %ifend9416.i.i

ifend9416.i.i:                                    ; preds = %ifend9274.i.i, %ifend9375.i.i
  %vid1187.i.i.10 = phi i32 [ %op9384.i.i3229, %ifend9375.i.i ], [ %vid1187.i.i.9, %ifend9274.i.i ]
  %component_id_id1187.i.i.10 = phi i64 [ 95, %ifend9375.i.i ], [ %component_id_id1187.i.i.9, %ifend9274.i.i ]
  %component_top_id_id1187.i.i.10 = phi i64 [ 26917494862676192, %ifend9375.i.i ], [ %component_top_id_id1187.i.i.9, %ifend9274.i.i ]
  %ld9418.i.i = load i32, ptr inttoptr (i64 1864693252690 to ptr), align 2
  %ld9422.i.i = load i32, ptr inttoptr (i64 1864693252778 to ptr), align 2
  %op9427.i.i3230 = and i32 %ld9422.i.i, %ld9418.i.i
  %495 = xor i32 %op9427.i.i3230, -1
  store i32 %495, ptr inttoptr (i64 1864693253274 to ptr), align 2
  store i32 %495, ptr inttoptr (i64 1864693253278 to ptr), align 2
  %ld9448.i.i = load i8, ptr inttoptr (i64 1864693252600 to ptr), align 8
  %496 = and i8 %ld9448.i.i, 1
  %cmp9451.i.i.not = icmp eq i8 %496, 0
  br i1 %cmp9451.i.i.not, label %ifend9536.i.i, label %then9454.i.i

then9454.i.i:                                     ; preds = %ifend9416.i.i
  %ld9457.i.i = load i32, ptr inttoptr (i64 1864693253274 to ptr), align 2
  %cmp9465.i.i.not = icmp eq i64 %component_id_id1187.i.i.10, 0
  %cmp9478.i.i.not = icmp eq i32 %vid1187.i.i.10, %ld9457.i.i
  %or.cond3292 = select i1 %cmp9465.i.i.not, i1 true, i1 %cmp9478.i.i.not
  br i1 %or.cond3292, label %ifend9495.i.i, label %then9484.i.i

then9484.i.i:                                     ; preds = %then9454.i.i
  %z9474.i.i = zext i32 %ld9457.i.i to i64
  %z9471.i.i = zext i32 %vid1187.i.i.10 to i64
  store i64 %component_id_id1187.i.i.10, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 91, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id1187.i.i.10, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 26917494862676192, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 87, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z9471.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z9474.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend9495.i.i

ifend9495.i.i:                                    ; preds = %then9454.i.i, %then9484.i.i
  store i32 %ld9457.i.i, ptr inttoptr (i64 1864693253283 to ptr), align 1
  store i32 %ld9457.i.i, ptr inttoptr (i64 1864693253293 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253282 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693253292 to ptr), align 4
  br label %ifend9536.i.i

ifend9536.i.i:                                    ; preds = %ifend9416.i.i, %ifend9495.i.i
  %ld9538.i.i = load i32, ptr inttoptr (i64 1864693252770 to ptr), align 2
  store i32 %ld9538.i.i, ptr inttoptr (i64 1864693253347 to ptr), align 1
  store i32 %ld9538.i.i, ptr inttoptr (i64 1864693253351 to ptr), align 1
  %ld9558.i.i = load i8, ptr inttoptr (i64 1864693252688 to ptr), align 16
  %497 = and i8 %ld9558.i.i, 1
  %cmp9564.i.i = icmp eq i8 %497, 0
  %.3293 = select i1 %cmp9564.i.i, ptr inttoptr (i64 1864693252436 to ptr), ptr inttoptr (i64 1864693253347 to ptr)
  %cnd9580.i.i.in = load i32, ptr %.3293, align 1
  store i32 %cnd9580.i.i.in, ptr inttoptr (i64 1864693253355 to ptr), align 1
  store i32 %cnd9580.i.i.in, ptr inttoptr (i64 1864693253359 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693253364 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693253363 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253368 to ptr), align 8
  %ld9613.i.i = load i8, ptr inttoptr (i64 1864693252634 to ptr), align 2
  %498 = and i8 %ld9613.i.i, 1
  %cmp9616.i.i.not = icmp eq i8 %498, 0
  br i1 %cmp9616.i.i.not, label %ifend9701.i.i, label %ifend9660.i.i

ifend9660.i.i:                                    ; preds = %ifend9536.i.i
  %ld9622.i.i = load i32, ptr inttoptr (i64 1864693253621 to ptr), align 1
  store i32 %ld9622.i.i, ptr inttoptr (i64 1864693253364 to ptr), align 4
  store i32 %ld9622.i.i, ptr inttoptr (i64 1864693253369 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253363 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253368 to ptr), align 8
  br label %ifend9701.i.i

ifend9701.i.i:                                    ; preds = %ifend9536.i.i, %ifend9660.i.i
  store i32 0, ptr inttoptr (i64 1864693253378 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253377 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253382 to ptr), align 2
  %ld9718.i.i = load i8, ptr inttoptr (i64 1864693252632 to ptr), align 8
  %499 = and i8 %ld9718.i.i, 1
  %cmp9721.i.i.not = icmp eq i8 %499, 0
  br i1 %cmp9721.i.i.not, label %ifend9806.i.i, label %ifend9765.i.i

ifend9765.i.i:                                    ; preds = %ifend9701.i.i
  %ld9727.i.i = load i32, ptr inttoptr (i64 1864693253611 to ptr), align 1
  store i32 %ld9727.i.i, ptr inttoptr (i64 1864693253378 to ptr), align 2
  store i32 %ld9727.i.i, ptr inttoptr (i64 1864693253383 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253377 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253382 to ptr), align 2
  br label %ifend9806.i.i

ifend9806.i.i:                                    ; preds = %ifend9701.i.i, %ifend9765.i.i
  store i16 0, ptr inttoptr (i64 1864693253388 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693253387 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253390 to ptr), align 2
  %ld9823.i.i = load i8, ptr inttoptr (i64 1864693252630 to ptr), align 2
  %500 = and i8 %ld9823.i.i, 1
  %cmp9826.i.i.not = icmp eq i8 %500, 0
  br i1 %cmp9826.i.i.not, label %ifend9911.i.i, label %ifend9870.i.i

ifend9870.i.i:                                    ; preds = %ifend9806.i.i
  %ld9832.i.i = load i16, ptr inttoptr (i64 1864693253587 to ptr), align 1
  store i16 %ld9832.i.i, ptr inttoptr (i64 1864693253388 to ptr), align 4
  store i16 %ld9832.i.i, ptr inttoptr (i64 1864693253391 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253387 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253390 to ptr), align 2
  br label %ifend9911.i.i

ifend9911.i.i:                                    ; preds = %ifend9806.i.i, %ifend9870.i.i
  store i8 0, ptr inttoptr (i64 1864693253394 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253393 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253395 to ptr), align 1
  %ld9928.i.i = load i8, ptr inttoptr (i64 1864693252628 to ptr), align 4
  %501 = and i8 %ld9928.i.i, 1
  %cmp9931.i.i.not = icmp eq i8 %501, 0
  br i1 %cmp9931.i.i.not, label %ifend10016.i.i, label %ifend9975.i.i

ifend9975.i.i:                                    ; preds = %ifend9911.i.i
  %ld9937.i.i = load i8, ptr inttoptr (i64 1864693253574 to ptr), align 2
  store i8 %ld9937.i.i, ptr inttoptr (i64 1864693253394 to ptr), align 2
  store i8 %ld9937.i.i, ptr inttoptr (i64 1864693253396 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693253393 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253395 to ptr), align 1
  br label %ifend10016.i.i

ifend10016.i.i:                                   ; preds = %ifend9911.i.i, %ifend9975.i.i
  %ld10018.i.i = load i32, ptr inttoptr (i64 1864693253378 to ptr), align 2
  %ld10022.i.i = load i8, ptr inttoptr (i64 1864693253394 to ptr), align 2
  %502 = zext i8 %ld10022.i.i to i32
  %op10027.i.i3231 = or i32 %ld10018.i.i, %502
  store i32 %op10027.i.i3231, ptr inttoptr (i64 1864693253415 to ptr), align 1
  store i32 %op10027.i.i3231, ptr inttoptr (i64 1864693253419 to ptr), align 1
  %ld10046.i.i = load i32, ptr inttoptr (i64 1864693253415 to ptr), align 1
  %ld10050.i.i = load i16, ptr inttoptr (i64 1864693253388 to ptr), align 4
  %503 = zext i16 %ld10050.i.i to i32
  %op10055.i.i3232 = or i32 %ld10046.i.i, %503
  store i32 %op10055.i.i3232, ptr inttoptr (i64 1864693253423 to ptr), align 1
  store i32 %op10055.i.i3232, ptr inttoptr (i64 1864693253427 to ptr), align 1
  %ld10074.i.i = load i32, ptr inttoptr (i64 1864693253423 to ptr), align 1
  %ld10078.i.i = load i32, ptr inttoptr (i64 1864693253364 to ptr), align 4
  %op10083.i.i3233 = or i32 %ld10078.i.i, %ld10074.i.i
  store i32 %op10083.i.i3233, ptr inttoptr (i64 1864693253431 to ptr), align 1
  store i32 %op10083.i.i3233, ptr inttoptr (i64 1864693253435 to ptr), align 1
  %ld10102.i.i = load i8, ptr inttoptr (i64 1864693252624 to ptr), align 16
  %504 = and i8 %ld10102.i.i, 1
  %cmp10108.i.i = icmp eq i8 %504, 0
  %.3294 = select i1 %cmp10108.i.i, ptr inttoptr (i64 1864693253283 to ptr), ptr inttoptr (i64 1864693253431 to ptr)
  %cnd10124.i.i.in = load i32, ptr %.3294, align 1
  store i32 %cnd10124.i.i.in, ptr inttoptr (i64 1864693253439 to ptr), align 1
  store i32 %cnd10124.i.i.in, ptr inttoptr (i64 1864693253443 to ptr), align 1
  %ld10142.i.i = load i8, ptr inttoptr (i64 1864693252618 to ptr), align 2
  %505 = and i8 %ld10142.i.i, 1
  %506 = xor i8 %505, 1
  store i8 %506, ptr inttoptr (i64 1864693253447 to ptr), align 1
  store i8 %506, ptr inttoptr (i64 1864693253448 to ptr), align 8
  %ld10165.i.i = load i8, ptr inttoptr (i64 1864693253447 to ptr), align 1
  %507 = and i8 %ld10165.i.i, 1
  %cmp10171.i.i.not = icmp eq i8 %507, 0
  br i1 %cmp10171.i.i.not, label %t_else10175.i.i, label %t_end10176.i.i

t_else10175.i.i:                                  ; preds = %ifend10016.i.i
  %ld10178.i.i = load i8, ptr inttoptr (i64 1864693252548 to ptr), align 4
  %508 = and i8 %ld10178.i.i, 7
  %m10180.i.i = zext nneg i8 %508 to i64
  br label %t_end10176.i.i

t_end10176.i.i:                                   ; preds = %ifend10016.i.i, %t_else10175.i.i
  %cnd10185.i.i = phi i64 [ %m10180.i.i, %t_else10175.i.i ], [ 8, %ifend10016.i.i ]
  %cmp10187.i.i = icmp eq i64 %cnd10185.i.i, 0
  %t10193.i.i = zext i1 %cmp10187.i.i to i8
  store i8 %t10193.i.i, ptr inttoptr (i64 1864693253770 to ptr), align 2
  %cmp10195.i.i = icmp eq i64 %cnd10185.i.i, 1
  %t10201.i.i = zext i1 %cmp10195.i.i to i8
  store i8 %t10201.i.i, ptr inttoptr (i64 1864693253449 to ptr), align 1
  store i8 %t10201.i.i, ptr inttoptr (i64 1864693253450 to ptr), align 2
  %cmp10208.i.i = icmp eq i64 %cnd10185.i.i, 2
  %t10214.i.i = zext i1 %cmp10208.i.i to i8
  store i8 %t10214.i.i, ptr inttoptr (i64 1864693253451 to ptr), align 1
  store i8 %t10214.i.i, ptr inttoptr (i64 1864693253452 to ptr), align 4
  %cmp10221.i.i = icmp eq i64 %cnd10185.i.i, 3
  %t10227.i.i = zext i1 %cmp10221.i.i to i8
  store i8 %t10227.i.i, ptr inttoptr (i64 1864693253453 to ptr), align 1
  store i8 %t10227.i.i, ptr inttoptr (i64 1864693253454 to ptr), align 2
  %cmp10234.i.i = icmp eq i64 %cnd10185.i.i, 4
  %t10240.i.i = zext i1 %cmp10234.i.i to i8
  store i8 %t10240.i.i, ptr inttoptr (i64 1864693253455 to ptr), align 1
  store i8 %t10240.i.i, ptr inttoptr (i64 1864693253456 to ptr), align 16
  %cmp10247.i.i = icmp eq i64 %cnd10185.i.i, 5
  %t10253.i.i = zext i1 %cmp10247.i.i to i8
  store i8 %t10253.i.i, ptr inttoptr (i64 1864693253457 to ptr), align 1
  store i8 %t10253.i.i, ptr inttoptr (i64 1864693253458 to ptr), align 2
  %cmp10260.i.i = icmp eq i64 %cnd10185.i.i, 6
  %t10266.i.i = zext i1 %cmp10260.i.i to i8
  store i8 %t10266.i.i, ptr inttoptr (i64 1864693253459 to ptr), align 1
  store i8 %t10266.i.i, ptr inttoptr (i64 1864693253460 to ptr), align 4
  %cmp10273.i.i = icmp eq i64 %cnd10185.i.i, 7
  %t10279.i.i = zext i1 %cmp10273.i.i to i8
  store i8 %t10279.i.i, ptr inttoptr (i64 1864693253461 to ptr), align 1
  store i8 %t10279.i.i, ptr inttoptr (i64 1864693253462 to ptr), align 2
  %ld10286.i.i = load i8, ptr inttoptr (i64 1864693253459 to ptr), align 1
  %ld10290.i.i = load i8, ptr inttoptr (i64 1864693253461 to ptr), align 1
  %509 = or i8 %ld10290.i.i, %ld10286.i.i
  %op10295.i.i3234 = and i8 %509, 1
  store i8 %op10295.i.i3234, ptr inttoptr (i64 1864693253463 to ptr), align 1
  store i8 %op10295.i.i3234, ptr inttoptr (i64 1864693253464 to ptr), align 8
  store i32 0, ptr inttoptr (i64 1864693253466 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253465 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253470 to ptr), align 2
  %ld10324.i.i = load i8, ptr inttoptr (i64 1864693253461 to ptr), align 1
  %510 = and i8 %ld10324.i.i, 1
  %cmp10327.i.i.not = icmp eq i8 %510, 0
  br i1 %cmp10327.i.i.not, label %ifend10412.i.i, label %ifend10371.i.i

ifend10371.i.i:                                   ; preds = %t_end10176.i.i
  %ld10333.i.i = load i32, ptr inttoptr (i64 1864693252428 to ptr), align 4
  store i32 %ld10333.i.i, ptr inttoptr (i64 1864693253466 to ptr), align 2
  store i32 %ld10333.i.i, ptr inttoptr (i64 1864693253471 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253465 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253470 to ptr), align 2
  br label %ifend10412.i.i

ifend10412.i.i:                                   ; preds = %t_end10176.i.i, %ifend10371.i.i
  %ld10414.i.i = load i8, ptr inttoptr (i64 1864693253459 to ptr), align 1
  %511 = and i8 %ld10414.i.i, 1
  %cmp10420.i.i = icmp eq i8 %511, 0
  br i1 %cmp10420.i.i, label %t_end10425.i.i, label %t_else10424.i.i

t_else10424.i.i:                                  ; preds = %ifend10412.i.i
  %ld10427.i.i = load i32, ptr inttoptr (i64 1864693252478 to ptr), align 2
  br label %t_end10425.i.i

t_end10425.i.i:                                   ; preds = %ifend10412.i.i, %t_else10424.i.i
  %cnd10431.i.i = phi i32 [ %ld10427.i.i, %t_else10424.i.i ], [ 0, %ifend10412.i.i ]
  store i32 %cnd10431.i.i, ptr inttoptr (i64 1864693253475 to ptr), align 1
  store i32 %cnd10431.i.i, ptr inttoptr (i64 1864693253479 to ptr), align 1
  %ld10449.i.i = load i8, ptr inttoptr (i64 1864693253449 to ptr), align 1
  %ld10453.i.i = load i8, ptr inttoptr (i64 1864693253453 to ptr), align 1
  %512 = or i8 %ld10453.i.i, %ld10449.i.i
  %ld10461.i.i = load i8, ptr inttoptr (i64 1864693253457 to ptr), align 1
  %op10458.i.i32353237 = or i8 %512, %ld10461.i.i
  %op10466.i.i3236 = and i8 %op10458.i.i32353237, 1
  store i8 %op10466.i.i3236, ptr inttoptr (i64 1864693253483 to ptr), align 1
  store i8 %op10466.i.i3236, ptr inttoptr (i64 1864693253484 to ptr), align 4
  %ld10485.i.i = load i8, ptr inttoptr (i64 1864693253483 to ptr), align 1
  %ld10489.i.i = load i8, ptr inttoptr (i64 1864693253463 to ptr), align 1
  %513 = or i8 %ld10489.i.i, %ld10485.i.i
  %op10494.i.i3238 = and i8 %513, 1
  store i8 %op10494.i.i3238, ptr inttoptr (i64 1864693253485 to ptr), align 1
  store i8 %op10494.i.i3238, ptr inttoptr (i64 1864693253486 to ptr), align 2
  %ld10513.i.i = load i8, ptr inttoptr (i64 1864693252620 to ptr), align 4
  %ld10517.i.i = load i8, ptr inttoptr (i64 1864693253485 to ptr), align 1
  %514 = or i8 %ld10517.i.i, %ld10513.i.i
  %ld10525.i.i = load i8, ptr inttoptr (i64 1864693252646 to ptr), align 2
  %op10522.i.i32393241 = or i8 %514, %ld10525.i.i
  %op10530.i.i3240 = and i8 %op10522.i.i32393241, 1
  store i8 %op10530.i.i3240, ptr inttoptr (i64 1864693253487 to ptr), align 1
  store i8 %op10530.i.i3240, ptr inttoptr (i64 1864693253488 to ptr), align 16
  store i8 0, ptr inttoptr (i64 1864693253490 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253489 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253491 to ptr), align 1
  %ld10559.i.i = load i8, ptr inttoptr (i64 1864693252538 to ptr), align 2
  %515 = and i8 %ld10559.i.i, 1
  %cmp10562.i.i.not = icmp eq i8 %515, 0
  br i1 %cmp10562.i.i.not, label %ifend10647.i.i, label %ifend10606.i.i

ifend10606.i.i:                                   ; preds = %t_end10425.i.i
  %ld10568.i.i = load i8, ptr inttoptr (i64 1864693253487 to ptr), align 1
  %516 = and i8 %ld10568.i.i, 1
  store i8 %516, ptr inttoptr (i64 1864693253490 to ptr), align 2
  store i8 %516, ptr inttoptr (i64 1864693253492 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693253489 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253491 to ptr), align 1
  br label %ifend10647.i.i

ifend10647.i.i:                                   ; preds = %t_end10425.i.i, %ifend10606.i.i
  store i32 0, ptr inttoptr (i64 1864693253494 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253493 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253498 to ptr), align 2
  %ld10659.i.i = load i8, ptr inttoptr (i64 1864693253457 to ptr), align 1
  %517 = and i8 %ld10659.i.i, 1
  %cmp10662.i.i.not = icmp eq i8 %517, 0
  br i1 %cmp10662.i.i.not, label %ifend10747.i.i, label %ifend10706.i.i

ifend10706.i.i:                                   ; preds = %ifend10647.i.i
  %ld10668.i.i = load i32, ptr inttoptr (i64 1864693252470 to ptr), align 2
  store i32 %ld10668.i.i, ptr inttoptr (i64 1864693253494 to ptr), align 2
  store i32 %ld10668.i.i, ptr inttoptr (i64 1864693253499 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253493 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253498 to ptr), align 2
  br label %ifend10747.i.i

ifend10747.i.i:                                   ; preds = %ifend10647.i.i, %ifend10706.i.i
  %ld10749.i.i = load i32, ptr inttoptr (i64 1864693252446 to ptr), align 2
  %ld10753.i.i = load i32, ptr inttoptr (i64 1864693253494 to ptr), align 2
  %op10758.i.i3242 = or i32 %ld10753.i.i, %ld10749.i.i
  store i32 %op10758.i.i3242, ptr inttoptr (i64 1864693253503 to ptr), align 1
  store i32 %op10758.i.i3242, ptr inttoptr (i64 1864693253507 to ptr), align 1
  %ld10777.i.i = load i32, ptr inttoptr (i64 1864693253745 to ptr), align 1
  %518 = lshr i32 %ld10777.i.i, 16
  %519 = trunc i32 %518 to i8
  %t10791.i.i = and i8 %519, 1
  store i8 %t10791.i.i, ptr inttoptr (i64 1864693253753 to ptr), align 1
  %ld10793.i.i = load i8, ptr inttoptr (i64 1864693253745 to ptr), align 1
  %520 = and i8 %ld10793.i.i, 1
  store i8 %520, ptr inttoptr (i64 1864693253511 to ptr), align 1
  store i8 %520, ptr inttoptr (i64 1864693253512 to ptr), align 8
  %ld10813.i.i = load i16, ptr inttoptr (i64 1864693253745 to ptr), align 1
  %521 = lshr i16 %ld10813.i.i, 8
  %t10827.i.i = trunc nuw i16 %521 to i8
  store i8 %t10827.i.i, ptr inttoptr (i64 1864693253513 to ptr), align 1
  store i8 %t10827.i.i, ptr inttoptr (i64 1864693253514 to ptr), align 2
  %ld10836.i.i = load i8, ptr inttoptr (i64 1864693253511 to ptr), align 1
  %522 = and i8 %ld10836.i.i, 1
  %m10838.i.i = zext nneg i8 %522 to i16
  %ld10841.i.i = load i8, ptr inttoptr (i64 1864693253513 to ptr), align 1
  %z10842.i.i = zext i8 %ld10841.i.i to i16
  %shl10845.i.i = shl nuw i16 %z10842.i.i, 8
  %op10849.i.i = or disjoint i16 %shl10845.i.i, %m10838.i.i
  store i16 %op10849.i.i, ptr inttoptr (i64 1864693253515 to ptr), align 1
  store i16 %op10849.i.i, ptr inttoptr (i64 1864693253517 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693253520 to ptr), align 16
  store i8 0, ptr inttoptr (i64 1864693253519 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253524 to ptr), align 4
  %ld10878.i.i = load i8, ptr inttoptr (i64 1864693253453 to ptr), align 1
  %523 = and i8 %ld10878.i.i, 1
  %cmp10881.i.i.not = icmp eq i8 %523, 0
  br i1 %cmp10881.i.i.not, label %t_end10979.i.i, label %ifend10966.i.i

ifend10966.i.i:                                   ; preds = %ifend10747.i.i
  %ld10887.i.i = load i16, ptr inttoptr (i64 1864693253515 to ptr), align 1
  %t10893.i.i = zext i16 %ld10887.i.i to i32
  store i32 %t10893.i.i, ptr inttoptr (i64 1864693253520 to ptr), align 16
  store i32 %t10893.i.i, ptr inttoptr (i64 1864693253525 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253519 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253524 to ptr), align 4
  %ld10968.i.i.pre = load i8, ptr inttoptr (i64 1864693253453 to ptr), align 1
  %.pre3409 = and i8 %ld10968.i.i.pre, 1
  %524 = icmp eq i8 %.pre3409, 0
  br i1 %524, label %t_end10979.i.i, label %t_else10978.i.i

t_else10978.i.i:                                  ; preds = %ifend10966.i.i
  %ld10981.i.i = load i32, ptr inttoptr (i64 1864693253520 to ptr), align 16
  br label %t_end10979.i.i

t_end10979.i.i:                                   ; preds = %ifend10747.i.i, %ifend10966.i.i, %t_else10978.i.i
  %cnd10985.i.i = phi i32 [ %ld10981.i.i, %t_else10978.i.i ], [ 0, %ifend10966.i.i ], [ 0, %ifend10747.i.i ]
  store i32 %cnd10985.i.i, ptr inttoptr (i64 1864693253529 to ptr), align 1
  store i32 %cnd10985.i.i, ptr inttoptr (i64 1864693253533 to ptr), align 1
  %ld11003.i.i = load i32, ptr inttoptr (i64 1864693253503 to ptr), align 1
  %ld11007.i.i = load i32, ptr inttoptr (i64 1864693253529 to ptr), align 1
  %op11012.i.i3243 = or i32 %ld11007.i.i, %ld11003.i.i
  store i32 %op11012.i.i3243, ptr inttoptr (i64 1864693253537 to ptr), align 1
  store i32 %op11012.i.i3243, ptr inttoptr (i64 1864693253541 to ptr), align 1
  %ld11031.i.i = load i8, ptr inttoptr (i64 1864693253449 to ptr), align 1
  %525 = and i8 %ld11031.i.i, 1
  %ld11037.i.i = load i8, ptr inttoptr (i64 1864693253779 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253546 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693253545 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693253547 to ptr), align 1
  %cmp11056.i.i.not = icmp eq i8 %525, 0
  br i1 %cmp11056.i.i.not, label %ifend11140.i.i, label %ifend11099.i.i

ifend11099.i.i:                                   ; preds = %t_end10979.i.i
  store i8 %ld11037.i.i, ptr inttoptr (i64 1864693253546 to ptr), align 2
  store i8 %ld11037.i.i, ptr inttoptr (i64 1864693253548 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693253545 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693253547 to ptr), align 1
  br label %ifend11140.i.i

ifend11140.i.i:                                   ; preds = %t_end10979.i.i, %ifend11099.i.i
  %ld11142.i.i = load i8, ptr inttoptr (i64 1864693253546 to ptr), align 2
  %ld11146.i.i = load i32, ptr inttoptr (i64 1864693253537 to ptr), align 1
  %526 = zext i8 %ld11142.i.i to i32
  %op11151.i.i3244 = or i32 %ld11146.i.i, %526
  store i32 %op11151.i.i3244, ptr inttoptr (i64 1864693253549 to ptr), align 1
  store i32 %op11151.i.i3244, ptr inttoptr (i64 1864693253553 to ptr), align 1
  %ld11170.i.i = load i32, ptr inttoptr (i64 1864693253466 to ptr), align 2
  %ld11174.i.i = load i32, ptr inttoptr (i64 1864693253549 to ptr), align 1
  %op11179.i.i3245 = or i32 %ld11174.i.i, %ld11170.i.i
  store i32 %op11179.i.i3245, ptr inttoptr (i64 1864693253557 to ptr), align 1
  store i32 %op11179.i.i3245, ptr inttoptr (i64 1864693253561 to ptr), align 1
  %ld11198.i.i = load i8, ptr inttoptr (i64 1864693252618 to ptr), align 2
  %527 = and i8 %ld11198.i.i, 1
  %cmp11204.i.i = icmp eq i8 %527, 0
  %.3295 = select i1 %cmp11204.i.i, ptr inttoptr (i64 1864693253439 to ptr), ptr inttoptr (i64 1864693253557 to ptr)
  %cnd11220.i.i.in = load i32, ptr %.3295, align 1
  store i32 %cnd11220.i.i.in, ptr inttoptr (i64 1864693253565 to ptr), align 1
  store i32 %cnd11220.i.i.in, ptr inttoptr (i64 1864693253569 to ptr), align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %ft.i1084)
  call void @GetSystemTimePreciseAsFileTime(ptr nonnull %ft.i1084)
  %ld.i1085 = load i64, ptr %ft.i1084, align 8
  %528 = mul i64 %ld.i1085, 100
  call void @llvm.lifetime.end.p0(ptr nonnull %ft.i1084)
  %q.i1114.pn.in.reass.reass.reass = add i64 %528, %invariant.op
  %q.i1114.pn = udiv i64 %q.i1114.pn.in.reass.reass.reass, 1000000
  %q6.i1118.pn.in = mul i64 %q.i1114.pn, %speed.i.1
  %q6.i1118.pn = udiv i64 %q6.i1118.pn.in, 1000000
  %run_target_cycle.i.0 = add i64 %q6.i1118.pn, %orig_start_cycle.i.1
  %cmp6077.i = icmp sgt i64 %g.cycle.2.lcssa, %run_target_cycle.i.0
  br i1 %cmp6077.i, label %rhs6080.i, label %loop.i360.loopexit

rhs6080.i:                                        ; preds = %rhs6080.i.preheader, %ifend11140.i.i
  %ld2.i.i375 = load i64, ptr inttoptr (i64 1864638726152 to ptr), align 8
  %cmp6083.i = icmp eq i64 %ld2.i.i375, %ld2.i97.lcssa
  br i1 %cmp6083.i, label %body6073.i, label %loop.i360.loopexit

mode_run.exit:                                    ; preds = %loop.i360.loopexit, %loop.i360.preheader, %next9.i, %rhs.i, %case
  %g.time_component_last.3 = phi i64 [ %g.time_component_last.0.ph, %next9.i ], [ %g.time_component_last.0.ph, %case ], [ %g.time_component_last.0.ph, %rhs.i ], [ %g.time_component_last.0.ph, %loop.i360.preheader ], [ %g.time_component_last.2.lcssa, %loop.i360.loopexit ]
  %g.cycle.4 = phi i64 [ %g.cycle.0.ph, %next9.i ], [ %g.cycle.0.ph, %case ], [ %g.cycle.0.ph, %rhs.i ], [ %g.cycle.0.ph, %loop.i360.preheader ], [ %g.cycle.2.lcssa, %loop.i360.loopexit ]
  store i64 0, ptr inttoptr (i64 1864638791792 to ptr), align 16
  br label %loop17.outer

case51:                                           ; preds = %ifend
  store i64 %ld2.i97.lcssa, ptr @last_command_id, align 8
  call void @thread_exit()
  ret void
}

declare void @Sleep(i32) local_unnamed_addr

declare void @GetSystemTimePreciseAsFileTime(ptr) local_unnamed_addr

declare i64 @tc_mods_mmio_read(i64, i64, i64) local_unnamed_addr

declare void @tc_mods_mmio_write(i64, i64, i64, i64) local_unnamed_addr

declare void @thread_exit() local_unnamed_addr

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #2

attributes #0 = { nobuiltin }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nounwind }

!0 = distinct !{!0, !1, !2}
!1 = !{!"llvm.loop.isvectorized", i32 1}
!2 = !{!"llvm.loop.unroll.runtime.disable"}
!3 = !{!"tc.hotcycle"}
