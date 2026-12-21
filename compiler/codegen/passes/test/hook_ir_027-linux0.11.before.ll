; ModuleID = 'simplex'
source_filename = "simplex"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-gnu"

@last_command_id = internal unnamed_addr global i64 0

; Function Attrs: nobuiltin
define void @tc_main() local_unnamed_addr #0 {
entry:
  %ft.i655 = alloca i64, align 8
  %ft.i648 = alloca i64, align 8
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
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1864693252096, i64 1165) #3
  store i64 16777200, ptr inttoptr (i64 1864693253048 to ptr), align 8
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1864569389056, i64 4160) #3
  call void asm sideeffect inteldialect "mov rsi, $0\0Amov rdi, $1\0Amov rcx, $2\0A.byte 0xf3,0xa4", "r,r,r,~{rcx},~{rdi},~{rsi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1864569454592, i64 1864569389056, i64 4160) #3
  call void asm sideeffect inteldialect "mov rsi, $0\0Amov rdi, $1\0Amov rcx, $2\0A.byte 0xf3,0xa4", "r,r,r,~{rcx},~{rdi},~{rsi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1871006334976, i64 1870972715008, i64 33558528) #3
  call void asm sideeffect inteldialect "mov rsi, $0\0Amov rdi, $1\0Amov rcx, $2\0A.byte 0xf3,0xa4", "r,r,r,~{rcx},~{rdi},~{rsi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1871073574912, i64 1871039954944, i64 33558528) #3
  br label %loop17.outer

loop17.outer:                                     ; preds = %mode_run.exit, %loop
  %g.time_component_last.0.ph = phi i64 [ %g.time_component_last.3, %mode_run.exit ], [ 0, %loop ]
  %g.last_command_id.1.ph = phi i64 [ %ld2.i97.lcssa, %mode_run.exit ], [ %g.last_command_id.0, %loop ]
  %g.cycle.0.ph = phi i64 [ %g.cycle.4, %mode_run.exit ], [ -1, %loop ]
  br label %loop17

loop17:                                           ; preds = %loop17.outer, %ifend
  %g.last_command_id.1 = phi i64 [ %ld2.i97.lcssa, %ifend ], [ %g.last_command_id.1.ph, %loop17.outer ]
  store i8 0, ptr inttoptr (i64 1864693252352 to ptr), align 256
  store i8 0, ptr inttoptr (i64 1864693252353 to ptr), align 1
  %ld.i188 = load i8, ptr inttoptr (i64 1864693252352 to ptr), align 256
  %0 = and i8 %ld.i188, 1
  %1 = xor i8 %0, 1
  store i8 %1, ptr inttoptr (i64 1864693252354 to ptr), align 2
  store i8 %1, ptr inttoptr (i64 1864693252355 to ptr), align 1
  %ld21.i = load i32, ptr inttoptr (i64 1864693253249 to ptr), align 1
  store i32 %ld21.i, ptr inttoptr (i64 1864693252356 to ptr), align 4
  store i32 %ld21.i, ptr inttoptr (i64 1864693252360 to ptr), align 8
  store i32 4, ptr inttoptr (i64 1864693252364 to ptr), align 4
  store i32 4, ptr inttoptr (i64 1864693252368 to ptr), align 16
  %ld43.i = load i32, ptr inttoptr (i64 1864693252364 to ptr), align 4
  %ld49.i = load i32, ptr inttoptr (i64 1864693252356 to ptr), align 4
  %add.narrowed = add i32 %ld49.i, %ld43.i
  %add.narrowed.overflow = icmp ult i32 %add.narrowed, %ld43.i
  store i32 %add.narrowed, ptr inttoptr (i64 1864693252372 to ptr), align 4
  store i32 %add.narrowed, ptr inttoptr (i64 1864693252376 to ptr), align 8
  %t90.i = zext i1 %add.narrowed.overflow to i8
  store i8 %t90.i, ptr inttoptr (i64 1864693253253 to ptr), align 1
  store i64 %g.time_component_last.0.ph, ptr inttoptr (i64 1864693252380 to ptr), align 4
  store i64 %g.time_component_last.0.ph, ptr inttoptr (i64 1864693252388 to ptr), align 4
  %ld97.i = load i64, ptr inttoptr (i64 1864693252380 to ptr), align 4
  %t100.i = trunc i64 %ld97.i to i32
  store i32 %t100.i, ptr inttoptr (i64 1864693252396 to ptr), align 4
  store i32 %t100.i, ptr inttoptr (i64 1864693252400 to ptr), align 16
  %ld116.i = load i64, ptr inttoptr (i64 1864693252380 to ptr), align 4
  %shr117.i = lshr i64 %ld116.i, 32
  %t122.i = trunc nuw i64 %shr117.i to i32
  store i32 %t122.i, ptr inttoptr (i64 1864693252404 to ptr), align 4
  store i32 %t122.i, ptr inttoptr (i64 1864693252408 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1864693252412 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252413 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693252415 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252414 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252419 to ptr), align 1
  %ld155.i = load i8, ptr inttoptr (i64 1864693252412 to ptr), align 4
  %2 = and i8 %ld155.i, 1
  %cmp.i195.not = icmp eq i8 %2, 0
  br i1 %cmp.i195.not, label %ifend232.i, label %ifend.i

ifend.i:                                          ; preds = %loop17
  %ld159.i = load i32, ptr inttoptr (i64 1864693253182 to ptr), align 2
  store i32 %ld159.i, ptr inttoptr (i64 1864693252415 to ptr), align 1
  store i32 %ld159.i, ptr inttoptr (i64 1864693252420 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252414 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252419 to ptr), align 1
  br label %ifend232.i

ifend232.i:                                       ; preds = %loop17, %ifend.i
  %ld234.i = load i32, ptr inttoptr (i64 1864693252415 to ptr), align 1
  store i32 %ld234.i, ptr inttoptr (i64 1864693252424 to ptr), align 8
  store i32 %ld234.i, ptr inttoptr (i64 1864693252428 to ptr), align 4
  %ld254.i = load i32, ptr inttoptr (i64 1864693252424 to ptr), align 8
  %t260.i = trunc i32 %ld254.i to i16
  store i16 %t260.i, ptr inttoptr (i64 1864693252432 to ptr), align 16
  store i16 %t260.i, ptr inttoptr (i64 1864693252434 to ptr), align 2
  %ld276.i = load i32, ptr inttoptr (i64 1864693252424 to ptr), align 8
  %3 = lshr i32 %ld276.i, 8
  %4 = trunc i32 %3 to i8
  %t284.i = and i8 %4, 15
  store i8 %t284.i, ptr inttoptr (i64 1864693252436 to ptr), align 4
  store i8 %t284.i, ptr inttoptr (i64 1864693252437 to ptr), align 1
  %ld300.i = load i8, ptr inttoptr (i64 1864693252436 to ptr), align 4
  %5 = shl i8 %ld300.i, 2
  %6 = and i8 %5, 60
  store i8 %6, ptr inttoptr (i64 1864693252438 to ptr), align 2
  store i8 %6, ptr inttoptr (i64 1864693252439 to ptr), align 1
  %ld323.i = load i32, ptr inttoptr (i64 1864693252424 to ptr), align 8
  %7 = lshr i32 %ld323.i, 24
  %8 = trunc nuw i32 %7 to i8
  %t331.i = and i8 %8, 15
  store i8 %t331.i, ptr inttoptr (i64 1864693252440 to ptr), align 8
  store i8 %t331.i, ptr inttoptr (i64 1864693252441 to ptr), align 1
  %ld347.i = load i8, ptr inttoptr (i64 1864693252440 to ptr), align 8
  %9 = and i8 %ld347.i, 15
  store i8 %9, ptr inttoptr (i64 1864693252442 to ptr), align 2
  store i8 %9, ptr inttoptr (i64 1864693252443 to ptr), align 1
  %ld367.i = load i8, ptr inttoptr (i64 1864693252442 to ptr), align 2
  %10 = and i8 %ld367.i, 15
  store i8 %10, ptr inttoptr (i64 1864693252444 to ptr), align 4
  store i8 %10, ptr inttoptr (i64 1864693252445 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252447 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252446 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252448 to ptr), align 32
  %ld397.i = load i8, ptr inttoptr (i64 1864693252354 to ptr), align 2
  %11 = and i8 %ld397.i, 1
  %cmp400.i.not = icmp eq i8 %11, 0
  br i1 %cmp400.i.not, label %ifend485.i, label %ifend444.i

ifend444.i:                                       ; preds = %ifend232.i
  %ld406.i = load i8, ptr inttoptr (i64 1864693252444 to ptr), align 4
  %12 = and i8 %ld406.i, 15
  store i8 %12, ptr inttoptr (i64 1864693252447 to ptr), align 1
  store i8 %12, ptr inttoptr (i64 1864693252449 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252446 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252448 to ptr), align 32
  br label %ifend485.i

ifend485.i:                                       ; preds = %ifend232.i, %ifend444.i
  %ld487.i = load i8, ptr inttoptr (i64 1864693252447 to ptr), align 1
  %13 = and i8 %ld487.i, 1
  store i8 %13, ptr inttoptr (i64 1864693252450 to ptr), align 2
  store i8 %13, ptr inttoptr (i64 1864693252451 to ptr), align 1
  %shr515.i = lshr i8 %ld487.i, 1
  %op518.i = and i8 %shr515.i, 1
  store i8 %op518.i, ptr inttoptr (i64 1864693252452 to ptr), align 4
  store i8 %op518.i, ptr inttoptr (i64 1864693252453 to ptr), align 1
  %shr540.i = lshr i8 %ld487.i, 2
  %op543.i = and i8 %shr540.i, 1
  store i8 %op543.i, ptr inttoptr (i64 1864693252454 to ptr), align 2
  store i8 %op543.i, ptr inttoptr (i64 1864693252455 to ptr), align 1
  %14 = lshr i8 %ld487.i, 3
  %15 = and i8 %14, 1
  store i8 %15, ptr inttoptr (i64 1864693252456 to ptr), align 8
  store i8 %15, ptr inttoptr (i64 1864693252457 to ptr), align 1
  %ld587.i = load i8, ptr inttoptr (i64 1864693252456 to ptr), align 8
  %16 = and i8 %ld587.i, 1
  %cmp593.i.not = icmp eq i8 %16, 0
  br i1 %cmp593.i.not, label %t_else.i, label %t_end.i

t_else.i:                                         ; preds = %ifend485.i
  %ld597.i = load i8, ptr inttoptr (i64 1864693252447 to ptr), align 1
  %17 = and i8 %ld597.i, 7
  %m599.i = zext nneg i8 %17 to i64
  br label %t_end.i

t_end.i:                                          ; preds = %ifend485.i, %t_else.i
  %cnd.i = phi i64 [ %m599.i, %t_else.i ], [ 8, %ifend485.i ]
  %cmp605.i = icmp eq i64 %cnd.i, 0
  %t611.i = zext i1 %cmp605.i to i8
  store i8 %t611.i, ptr inttoptr (i64 1864693252458 to ptr), align 2
  store i8 %t611.i, ptr inttoptr (i64 1864693252459 to ptr), align 1
  %cmp618.i = icmp eq i64 %cnd.i, 1
  %t624.i = zext i1 %cmp618.i to i8
  store i8 %t624.i, ptr inttoptr (i64 1864693252460 to ptr), align 4
  store i8 %t624.i, ptr inttoptr (i64 1864693252461 to ptr), align 1
  %cmp631.i = icmp eq i64 %cnd.i, 2
  %t637.i = zext i1 %cmp631.i to i8
  store i8 %t637.i, ptr inttoptr (i64 1864693252462 to ptr), align 2
  store i8 %t637.i, ptr inttoptr (i64 1864693252463 to ptr), align 1
  %cmp644.i = icmp eq i64 %cnd.i, 3
  %t650.i = zext i1 %cmp644.i to i8
  store i8 %t650.i, ptr inttoptr (i64 1864693252464 to ptr), align 16
  store i8 %t650.i, ptr inttoptr (i64 1864693252465 to ptr), align 1
  %cmp657.i = icmp eq i64 %cnd.i, 4
  %t663.i = zext i1 %cmp657.i to i8
  store i8 %t663.i, ptr inttoptr (i64 1864693252466 to ptr), align 2
  store i8 %t663.i, ptr inttoptr (i64 1864693252467 to ptr), align 1
  %cmp670.i = icmp eq i64 %cnd.i, 5
  %t676.i = zext i1 %cmp670.i to i8
  store i8 %t676.i, ptr inttoptr (i64 1864693252468 to ptr), align 4
  store i8 %t676.i, ptr inttoptr (i64 1864693252469 to ptr), align 1
  %cmp683.i = icmp eq i64 %cnd.i, 6
  %t689.i = zext i1 %cmp683.i to i8
  store i8 %t689.i, ptr inttoptr (i64 1864693252470 to ptr), align 2
  store i8 %t689.i, ptr inttoptr (i64 1864693252471 to ptr), align 1
  %cmp696.i = icmp eq i64 %cnd.i, 7
  %t702.i = zext i1 %cmp696.i to i8
  store i8 %t702.i, ptr inttoptr (i64 1864693252472 to ptr), align 8
  store i8 %t702.i, ptr inttoptr (i64 1864693252473 to ptr), align 1
  %ld709.i = load i8, ptr inttoptr (i64 1864693252456 to ptr), align 8
  %18 = and i8 %ld709.i, 1
  %19 = xor i8 %18, 1
  store i8 %19, ptr inttoptr (i64 1864693252474 to ptr), align 2
  store i8 %19, ptr inttoptr (i64 1864693252475 to ptr), align 1
  %ld732.i = load i8, ptr inttoptr (i64 1864693252450 to ptr), align 2
  %20 = and i8 %ld732.i, 1
  %ld736.i = load i8, ptr inttoptr (i64 1864693252452 to ptr), align 4
  %21 = shl i8 %ld736.i, 1
  %22 = and i8 %21, 2
  %op747.i2459 = or disjoint i8 %22, %20
  %ld750.i = load i8, ptr inttoptr (i64 1864693252454 to ptr), align 2
  %23 = shl i8 %ld750.i, 2
  %24 = and i8 %23, 4
  %op761.i2460 = or disjoint i8 %op747.i2459, %24
  store i8 %op761.i2460, ptr inttoptr (i64 1864693252476 to ptr), align 4
  store i8 %op761.i2460, ptr inttoptr (i64 1864693252477 to ptr), align 1
  %ld783.i = load i8, ptr inttoptr (i64 1864693252474 to ptr), align 2
  %25 = and i8 %ld783.i, 1
  %cmp789.i.not = icmp eq i8 %25, 0
  br i1 %cmp789.i.not, label %t_else793.i, label %t_end794.i

t_else793.i:                                      ; preds = %t_end.i
  %ld796.i = load i8, ptr inttoptr (i64 1864693252476 to ptr), align 4
  %26 = and i8 %ld796.i, 7
  %m798.i = zext nneg i8 %26 to i64
  br label %t_end794.i

t_end794.i:                                       ; preds = %t_end.i, %t_else793.i
  %cnd803.i = phi i64 [ %m798.i, %t_else793.i ], [ 8, %t_end.i ]
  %cmp805.i = icmp eq i64 %cnd803.i, 0
  %t811.i = zext i1 %cmp805.i to i8
  store i8 %t811.i, ptr inttoptr (i64 1864693252478 to ptr), align 2
  store i8 %t811.i, ptr inttoptr (i64 1864693252479 to ptr), align 1
  %cmp818.i = icmp eq i64 %cnd803.i, 1
  %t824.i = zext i1 %cmp818.i to i8
  store i8 %t824.i, ptr inttoptr (i64 1864693252480 to ptr), align 128
  store i8 %t824.i, ptr inttoptr (i64 1864693252481 to ptr), align 1
  %cmp831.i = icmp eq i64 %cnd803.i, 2
  %t837.i = zext i1 %cmp831.i to i8
  store i8 %t837.i, ptr inttoptr (i64 1864693252482 to ptr), align 2
  store i8 %t837.i, ptr inttoptr (i64 1864693252483 to ptr), align 1
  %cmp844.i = icmp eq i64 %cnd803.i, 3
  %t850.i = zext i1 %cmp844.i to i8
  store i8 %t850.i, ptr inttoptr (i64 1864693252484 to ptr), align 4
  store i8 %t850.i, ptr inttoptr (i64 1864693252485 to ptr), align 1
  %cmp857.i = icmp eq i64 %cnd803.i, 4
  %t863.i = zext i1 %cmp857.i to i8
  store i8 %t863.i, ptr inttoptr (i64 1864693252486 to ptr), align 2
  store i8 %t863.i, ptr inttoptr (i64 1864693252487 to ptr), align 1
  %cmp870.i = icmp eq i64 %cnd803.i, 5
  %t876.i = zext i1 %cmp870.i to i8
  store i8 %t876.i, ptr inttoptr (i64 1864693252488 to ptr), align 8
  store i8 %t876.i, ptr inttoptr (i64 1864693252489 to ptr), align 1
  %cmp883.i = icmp eq i64 %cnd803.i, 6
  %t889.i = zext i1 %cmp883.i to i8
  store i8 %t889.i, ptr inttoptr (i64 1864693252490 to ptr), align 2
  store i8 %t889.i, ptr inttoptr (i64 1864693252491 to ptr), align 1
  %cmp896.i = icmp eq i64 %cnd803.i, 7
  %t902.i = zext i1 %cmp896.i to i8
  store i8 %t902.i, ptr inttoptr (i64 1864693252492 to ptr), align 4
  store i8 %t902.i, ptr inttoptr (i64 1864693252493 to ptr), align 1
  %ld909.i = load i8, ptr inttoptr (i64 1864693252440 to ptr), align 8
  %27 = and i8 %ld909.i, 15
  store i8 %27, ptr inttoptr (i64 1864693252494 to ptr), align 2
  store i8 %27, ptr inttoptr (i64 1864693252495 to ptr), align 1
  %ld929.i = load i8, ptr inttoptr (i64 1864693252494 to ptr), align 2
  %28 = and i8 %ld929.i, 1
  store i8 %28, ptr inttoptr (i64 1864693253255 to ptr), align 1
  %shr950.i = lshr i8 %ld929.i, 1
  %op953.i = and i8 %shr950.i, 1
  store i8 %op953.i, ptr inttoptr (i64 1864693253256 to ptr), align 8
  %shr968.i = lshr i8 %ld929.i, 2
  %op971.i = and i8 %shr968.i, 1
  store i8 %op971.i, ptr inttoptr (i64 1864693253257 to ptr), align 1
  %29 = lshr i8 %ld929.i, 3
  %30 = and i8 %29, 1
  store i8 %30, ptr inttoptr (i64 1864693252496 to ptr), align 16
  store i8 %30, ptr inttoptr (i64 1864693252497 to ptr), align 1
  %ld1008.i = load i32, ptr inttoptr (i64 1864693252424 to ptr), align 8
  %31 = lshr i32 %ld1008.i, 16
  %32 = trunc i32 %31 to i8
  %t1016.i = and i8 %32, 15
  store i8 %t1016.i, ptr inttoptr (i64 1864693252498 to ptr), align 2
  store i8 %t1016.i, ptr inttoptr (i64 1864693252499 to ptr), align 1
  %ld1032.i = load i8, ptr inttoptr (i64 1864693252498 to ptr), align 2
  %33 = shl i8 %ld1032.i, 2
  %34 = and i8 %33, 60
  store i8 %34, ptr inttoptr (i64 1864693252500 to ptr), align 4
  store i8 %34, ptr inttoptr (i64 1864693252501 to ptr), align 1
  %ld1055.i = load i32, ptr inttoptr (i64 1864693252424 to ptr), align 8
  %35 = lshr i32 %ld1055.i, 20
  %36 = trunc i32 %35 to i8
  %t1063.i = and i8 %36, 15
  store i8 %t1063.i, ptr inttoptr (i64 1864693252502 to ptr), align 2
  store i8 %t1063.i, ptr inttoptr (i64 1864693252503 to ptr), align 1
  %ld1079.i = load i8, ptr inttoptr (i64 1864693252502 to ptr), align 2
  %37 = shl i8 %ld1079.i, 2
  %38 = and i8 %37, 60
  store i8 %38, ptr inttoptr (i64 1864693252504 to ptr), align 8
  store i8 %38, ptr inttoptr (i64 1864693252505 to ptr), align 1
  %ld1102.i = load i8, ptr inttoptr (i64 1864693252504 to ptr), align 8
  %cmp1106.i = icmp eq i8 %ld1102.i, 0
  %t1109.i = zext i1 %cmp1106.i to i8
  store i8 %t1109.i, ptr inttoptr (i64 1864693252506 to ptr), align 2
  store i8 %t1109.i, ptr inttoptr (i64 1864693252507 to ptr), align 1
  %ld1125.i = load i32, ptr inttoptr (i64 1864693252424 to ptr), align 8
  %39 = lshr i32 %ld1125.i, 28
  %40 = trunc nuw nsw i32 %39 to i8
  %t1133.i = and i8 %40, 1
  store i8 %t1133.i, ptr inttoptr (i64 1864693252508 to ptr), align 4
  store i8 %t1133.i, ptr inttoptr (i64 1864693252509 to ptr), align 1
  %ld1149.i = load i32, ptr inttoptr (i64 1864693252424 to ptr), align 8
  %41 = lshr i32 %ld1149.i, 29
  %42 = trunc nuw nsw i32 %41 to i8
  %t1157.i = and i8 %42, 3
  store i8 %t1157.i, ptr inttoptr (i64 1864693252510 to ptr), align 2
  store i8 %t1157.i, ptr inttoptr (i64 1864693252511 to ptr), align 1
  %ld1173.i = load i8, ptr inttoptr (i64 1864693252510 to ptr), align 2
  %43 = and i8 %ld1173.i, 3
  %cmp1181.i = icmp eq i8 %43, 0
  %t1187.i = zext i1 %cmp1181.i to i8
  store i8 %t1187.i, ptr inttoptr (i64 1864693252512 to ptr), align 32
  store i8 %t1187.i, ptr inttoptr (i64 1864693252513 to ptr), align 1
  %cmp1196.i = icmp eq i8 %43, 1
  %t1202.i = zext i1 %cmp1196.i to i8
  store i8 %t1202.i, ptr inttoptr (i64 1864693252514 to ptr), align 2
  store i8 %t1202.i, ptr inttoptr (i64 1864693252515 to ptr), align 1
  %cmp1211.i = icmp eq i8 %43, 2
  %t1217.i = zext i1 %cmp1211.i to i8
  store i8 %t1217.i, ptr inttoptr (i64 1864693252516 to ptr), align 4
  store i8 %t1217.i, ptr inttoptr (i64 1864693252517 to ptr), align 1
  %cmp1226.i = icmp eq i8 %43, 3
  %t1232.i = zext i1 %cmp1226.i to i8
  store i8 %t1232.i, ptr inttoptr (i64 1864693252518 to ptr), align 2
  store i8 %t1232.i, ptr inttoptr (i64 1864693252519 to ptr), align 1
  %ld1239.i = load i8, ptr inttoptr (i64 1864693252518 to ptr), align 2
  %44 = and i8 %ld1239.i, 1
  %45 = xor i8 %44, 1
  store i8 %45, ptr inttoptr (i64 1864693252520 to ptr), align 8
  store i8 %45, ptr inttoptr (i64 1864693252521 to ptr), align 1
  %ld1262.i = load i8, ptr inttoptr (i64 1864693252520 to ptr), align 8
  %46 = and i8 %ld1262.i, 1
  %cmp1268.i.not = icmp eq i8 %46, 0
  br i1 %cmp1268.i.not, label %t_else1272.i, label %t_end1273.i

t_else1272.i:                                     ; preds = %t_end794.i
  %ld1275.i = load i8, ptr inttoptr (i64 1864693252440 to ptr), align 8
  %47 = and i8 %ld1275.i, 7
  %m1277.i = zext nneg i8 %47 to i64
  br label %t_end1273.i

t_end1273.i:                                      ; preds = %t_end794.i, %t_else1272.i
  %cnd1282.i = phi i64 [ %m1277.i, %t_else1272.i ], [ 8, %t_end794.i ]
  %cmp1284.i = icmp eq i64 %cnd1282.i, 0
  %t1290.i = zext i1 %cmp1284.i to i8
  store i8 %t1290.i, ptr inttoptr (i64 1864693252522 to ptr), align 2
  store i8 %t1290.i, ptr inttoptr (i64 1864693252523 to ptr), align 1
  %cmp1297.i = icmp eq i64 %cnd1282.i, 1
  %t1303.i = zext i1 %cmp1297.i to i8
  store i8 %t1303.i, ptr inttoptr (i64 1864693252524 to ptr), align 4
  store i8 %t1303.i, ptr inttoptr (i64 1864693252525 to ptr), align 1
  %cmp1310.i = icmp eq i64 %cnd1282.i, 2
  %t1316.i = zext i1 %cmp1310.i to i8
  store i8 %t1316.i, ptr inttoptr (i64 1864693252526 to ptr), align 2
  store i8 %t1316.i, ptr inttoptr (i64 1864693252527 to ptr), align 1
  %cmp1323.i = icmp eq i64 %cnd1282.i, 3
  %t1329.i = zext i1 %cmp1323.i to i8
  store i8 %t1329.i, ptr inttoptr (i64 1864693252528 to ptr), align 16
  store i8 %t1329.i, ptr inttoptr (i64 1864693252529 to ptr), align 1
  %cmp1336.i = icmp eq i64 %cnd1282.i, 4
  %t1342.i = zext i1 %cmp1336.i to i8
  store i8 %t1342.i, ptr inttoptr (i64 1864693252530 to ptr), align 2
  store i8 %t1342.i, ptr inttoptr (i64 1864693252531 to ptr), align 1
  %cmp1349.i = icmp eq i64 %cnd1282.i, 5
  %t1355.i = zext i1 %cmp1349.i to i8
  store i8 %t1355.i, ptr inttoptr (i64 1864693252532 to ptr), align 4
  store i8 %t1355.i, ptr inttoptr (i64 1864693252533 to ptr), align 1
  %cmp1362.i = icmp eq i64 %cnd1282.i, 6
  %t1368.i = zext i1 %cmp1362.i to i8
  store i8 %t1368.i, ptr inttoptr (i64 1864693252534 to ptr), align 2
  store i8 %t1368.i, ptr inttoptr (i64 1864693252535 to ptr), align 1
  %cmp1375.i = icmp eq i64 %cnd1282.i, 7
  %t1381.i = zext i1 %cmp1375.i to i8
  store i8 %t1381.i, ptr inttoptr (i64 1864693252536 to ptr), align 8
  store i8 %t1381.i, ptr inttoptr (i64 1864693252537 to ptr), align 1
  %ld1388.i = load i8, ptr inttoptr (i64 1864693252512 to ptr), align 32
  %48 = and i8 %ld1388.i, 1
  %49 = xor i8 %48, 1
  store i8 %49, ptr inttoptr (i64 1864693252538 to ptr), align 2
  store i8 %49, ptr inttoptr (i64 1864693252539 to ptr), align 1
  %ld1411.i = load i8, ptr inttoptr (i64 1864693252538 to ptr), align 2
  %50 = and i8 %ld1411.i, 1
  %cmp1417.i.not = icmp eq i8 %50, 0
  br i1 %cmp1417.i.not, label %t_else1421.i, label %t_end1422.i

t_else1421.i:                                     ; preds = %t_end1273.i
  %ld1424.i = load i8, ptr inttoptr (i64 1864693252440 to ptr), align 8
  %51 = and i8 %ld1424.i, 7
  %m1426.i = zext nneg i8 %51 to i64
  br label %t_end1422.i

t_end1422.i:                                      ; preds = %t_end1273.i, %t_else1421.i
  %cnd1431.i = phi i64 [ %m1426.i, %t_else1421.i ], [ 8, %t_end1273.i ]
  %cmp1433.i = icmp eq i64 %cnd1431.i, 0
  %t1439.i = zext i1 %cmp1433.i to i8
  store i8 %t1439.i, ptr inttoptr (i64 1864693253031 to ptr), align 1
  %cmp1441.i = icmp eq i64 %cnd1431.i, 1
  %t1447.i = zext i1 %cmp1441.i to i8
  store i8 %t1447.i, ptr inttoptr (i64 1864693252540 to ptr), align 4
  store i8 %t1447.i, ptr inttoptr (i64 1864693252541 to ptr), align 1
  %cmp1454.i = icmp eq i64 %cnd1431.i, 2
  %t1460.i = zext i1 %cmp1454.i to i8
  store i8 %t1460.i, ptr inttoptr (i64 1864693252542 to ptr), align 2
  store i8 %t1460.i, ptr inttoptr (i64 1864693252543 to ptr), align 1
  %cmp1467.i = icmp eq i64 %cnd1431.i, 3
  %t1473.i = zext i1 %cmp1467.i to i8
  store i8 %t1473.i, ptr inttoptr (i64 1864693252544 to ptr), align 64
  store i8 %t1473.i, ptr inttoptr (i64 1864693252545 to ptr), align 1
  %cmp1480.i = icmp eq i64 %cnd1431.i, 4
  %t1486.i = zext i1 %cmp1480.i to i8
  store i8 %t1486.i, ptr inttoptr (i64 1864693252546 to ptr), align 2
  store i8 %t1486.i, ptr inttoptr (i64 1864693252547 to ptr), align 1
  %cmp1493.i = icmp eq i64 %cnd1431.i, 5
  %t1499.i = zext i1 %cmp1493.i to i8
  store i8 %t1499.i, ptr inttoptr (i64 1864693252548 to ptr), align 4
  store i8 %t1499.i, ptr inttoptr (i64 1864693252549 to ptr), align 1
  %cmp1506.i = icmp eq i64 %cnd1431.i, 6
  %t1512.i = zext i1 %cmp1506.i to i8
  store i8 %t1512.i, ptr inttoptr (i64 1864693252550 to ptr), align 2
  store i8 %t1512.i, ptr inttoptr (i64 1864693252551 to ptr), align 1
  %cmp1519.i = icmp eq i64 %cnd1431.i, 7
  %t1525.i = zext i1 %cmp1519.i to i8
  store i8 %t1525.i, ptr inttoptr (i64 1864693252552 to ptr), align 8
  store i8 %t1525.i, ptr inttoptr (i64 1864693252553 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693252973 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693252982 to ptr), align 2
  %ld1542.i = load i8, ptr inttoptr (i64 1864693252552 to ptr), align 8
  %52 = and i8 %ld1542.i, 1
  %cmp1545.i.not = icmp eq i8 %52, 0
  br i1 %cmp1545.i.not, label %ifend1630.i, label %ifend1589.i

ifend1589.i:                                      ; preds = %t_end1422.i
  %ld1551.i = load i32, ptr inttoptr (i64 1864693252356 to ptr), align 4
  store i32 %ld1551.i, ptr inttoptr (i64 1864693252973 to ptr), align 1
  store i32 %ld1551.i, ptr inttoptr (i64 1864693252983 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252982 to ptr), align 2
  br label %ifend1630.i

ifend1630.i:                                      ; preds = %t_end1422.i, %ifend1589.i
  %vid877.i.0 = phi i32 [ %ld1551.i, %ifend1589.i ], [ 0, %t_end1422.i ]
  %component_id_id877.i.0 = phi i64 [ 9, %ifend1589.i ], [ 0, %t_end1422.i ]
  %ld1632.i = load i8, ptr inttoptr (i64 1864693252548 to ptr), align 4
  %53 = and i8 %ld1632.i, 1
  %cmp1635.i.not = icmp eq i8 %53, 0
  br i1 %cmp1635.i.not, label %ifend1720.i, label %then1638.i

then1638.i:                                       ; preds = %ifend1630.i
  %ld1641.i = load i32, ptr inttoptr (i64 1864693252396 to ptr), align 4
  %cmp1662.i.not = icmp eq i32 %vid877.i.0, %ld1641.i
  %or.cond = select i1 %cmp1545.i.not, i1 true, i1 %cmp1662.i.not
  br i1 %or.cond, label %ifend1679.i, label %then1668.i

then1668.i:                                       ; preds = %then1638.i
  %z1658.i = zext i32 %ld1641.i to i64
  %z1655.i = zext i32 %vid877.i.0 to i64
  store i64 %component_id_id877.i.0, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 11, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 111, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z1655.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z1658.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend1679.i

ifend1679.i:                                      ; preds = %then1638.i, %then1668.i
  %op1688.i2461 = or i32 %ld1641.i, %vid877.i.0
  store i32 %ld1641.i, ptr inttoptr (i64 1864693252973 to ptr), align 1
  store i32 %ld1641.i, ptr inttoptr (i64 1864693252988 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252987 to ptr), align 1
  br label %ifend1720.i

ifend1720.i:                                      ; preds = %ifend1630.i, %ifend1679.i
  %vid877.i.1 = phi i32 [ %op1688.i2461, %ifend1679.i ], [ %vid877.i.0, %ifend1630.i ]
  %component_id_id877.i.1 = phi i64 [ 11, %ifend1679.i ], [ %component_id_id877.i.0, %ifend1630.i ]
  %ld1722.i = load i32, ptr inttoptr (i64 1864693253220 to ptr), align 4
  %54 = lshr i32 %ld1722.i, 16
  %55 = trunc i32 %54 to i8
  %t1736.i = and i8 %55, 1
  store i8 %t1736.i, ptr inttoptr (i64 1864693253228 to ptr), align 4
  %ld1738.i = load i8, ptr inttoptr (i64 1864693253220 to ptr), align 4
  %56 = and i8 %ld1738.i, 1
  store i8 %56, ptr inttoptr (i64 1864693252554 to ptr), align 2
  store i8 %56, ptr inttoptr (i64 1864693252555 to ptr), align 1
  %ld1758.i = load i16, ptr inttoptr (i64 1864693253220 to ptr), align 4
  %57 = lshr i16 %ld1758.i, 8
  %t1772.i = trunc nuw i16 %57 to i8
  store i8 %t1772.i, ptr inttoptr (i64 1864693252556 to ptr), align 4
  store i8 %t1772.i, ptr inttoptr (i64 1864693252557 to ptr), align 1
  %ld1781.i = load i8, ptr inttoptr (i64 1864693252556 to ptr), align 4
  %z1782.i = zext i8 %ld1781.i to i16
  %ld1785.i = load i8, ptr inttoptr (i64 1864693252554 to ptr), align 2
  %58 = and i8 %ld1785.i, 1
  %m1787.i = zext nneg i8 %58 to i16
  %shl1790.i = shl nuw nsw i16 %m1787.i, 8
  %op1794.i = or disjoint i16 %shl1790.i, %z1782.i
  store i16 %op1794.i, ptr inttoptr (i64 1864693252558 to ptr), align 2
  store i16 %op1794.i, ptr inttoptr (i64 1864693252560 to ptr), align 16
  %ld1813.i = load i8, ptr inttoptr (i64 1864693252544 to ptr), align 64
  %59 = and i8 %ld1813.i, 1
  %cmp1816.i.not = icmp eq i8 %59, 0
  br i1 %cmp1816.i.not, label %ifend1901.i, label %then1819.i

then1819.i:                                       ; preds = %ifend1720.i
  %ld1822.i = load i16, ptr inttoptr (i64 1864693252558 to ptr), align 2
  %cmp1830.i.not = icmp eq i64 %component_id_id877.i.1, 0
  br i1 %cmp1830.i.not, label %ifend1901.i.thread, label %rhs1833.i

rhs1833.i:                                        ; preds = %then1819.i
  %z1836.i = zext i32 %vid877.i.1 to i64
  %z1839.i = zext i16 %ld1822.i to i64
  %cmp1843.i.not = icmp eq i64 %z1836.i, %z1839.i
  br i1 %cmp1843.i.not, label %ifend1901.i.thread, label %then1849.i

then1849.i:                                       ; preds = %rhs1833.i
  store i64 %component_id_id877.i.1, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 5, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 111, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z1836.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z1839.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend1901.i.thread

ifend1901.i:                                      ; preds = %ifend1720.i
  %ld1903.i = load i8, ptr inttoptr (i64 1864693252540 to ptr), align 4
  %60 = and i8 %ld1903.i, 1
  %cmp1918.i.not = icmp eq i8 %60, 0
  br i1 %cmp1918.i.not, label %ifend2003.i, label %then1921.i

ifend1901.i.thread:                               ; preds = %then1849.i, %then1819.i, %rhs1833.i
  %61 = zext i16 %ld1822.i to i32
  %t1873.i = or i32 %vid877.i.1, %61
  store i32 %61, ptr inttoptr (i64 1864693252973 to ptr), align 1
  store i32 %61, ptr inttoptr (i64 1864693252978 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252977 to ptr), align 1
  %ld1903.i2585 = load i8, ptr inttoptr (i64 1864693252540 to ptr), align 4
  %62 = and i8 %ld1903.i2585, 1
  %cmp1918.i.not2586 = icmp eq i8 %62, 0
  br i1 %cmp1918.i.not2586, label %ifend2003.i, label %then1921.i.thread

then1921.i.thread:                                ; preds = %ifend1901.i.thread
  %ld1909.i2591 = load i8, ptr inttoptr (i64 1864693253152 to ptr), align 32
  br label %rhs1935.i

then1921.i:                                       ; preds = %ifend1901.i
  %ld1909.i = load i8, ptr inttoptr (i64 1864693253152 to ptr), align 32
  %cmp1932.i.not = icmp eq i64 %component_id_id877.i.1, 0
  br i1 %cmp1932.i.not, label %ifend1962.i, label %rhs1935.i

rhs1935.i:                                        ; preds = %then1921.i.thread, %then1921.i
  %ld1909.i2596 = phi i8 [ %ld1909.i2591, %then1921.i.thread ], [ %ld1909.i, %then1921.i ]
  %vid877.i.225872594 = phi i32 [ %t1873.i, %then1921.i.thread ], [ %vid877.i.1, %then1921.i ]
  %component_id_id877.i.225882593 = phi i64 [ 5, %then1921.i.thread ], [ %component_id_id877.i.1, %then1921.i ]
  %z1938.i = zext i32 %vid877.i.225872594 to i64
  %z1941.i = zext i8 %ld1909.i2596 to i64
  %cmp1945.i.not = icmp eq i64 %z1938.i, %z1941.i
  br i1 %cmp1945.i.not, label %ifend1962.i, label %then1951.i

then1951.i:                                       ; preds = %rhs1935.i
  store i64 %component_id_id877.i.225882593, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 29, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 111, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z1938.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z1941.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend1962.i

ifend1962.i:                                      ; preds = %rhs1935.i, %then1921.i, %then1951.i
  %ld1909.i2597 = phi i8 [ %ld1909.i2596, %rhs1935.i ], [ %ld1909.i, %then1921.i ], [ %ld1909.i2596, %then1951.i ]
  %vid877.i.225872595 = phi i32 [ %vid877.i.225872594, %rhs1935.i ], [ %vid877.i.1, %then1921.i ], [ %vid877.i.225872594, %then1951.i ]
  %63 = zext i8 %ld1909.i2597 to i32
  %t1975.i = or i32 %vid877.i.225872595, %63
  store i32 %63, ptr inttoptr (i64 1864693252973 to ptr), align 1
  store i32 %63, ptr inttoptr (i64 1864693253003 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693253002 to ptr), align 2
  br label %ifend2003.i

ifend2003.i:                                      ; preds = %ifend1901.i.thread, %ifend1901.i, %ifend1962.i
  %vid877.i.3 = phi i32 [ %t1975.i, %ifend1962.i ], [ %vid877.i.1, %ifend1901.i ], [ %t1873.i, %ifend1901.i.thread ]
  %component_id_id877.i.3 = phi i64 [ 29, %ifend1962.i ], [ %component_id_id877.i.1, %ifend1901.i ], [ 5, %ifend1901.i.thread ]
  store i8 1, ptr inttoptr (i64 1864693252562 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252563 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693252565 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252564 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693252569 to ptr), align 1
  %ld2023.i = load i8, ptr inttoptr (i64 1864693252562 to ptr), align 2
  %64 = and i8 %ld2023.i, 1
  %cmp2026.i.not = icmp eq i8 %64, 0
  br i1 %cmp2026.i.not, label %ifend2111.i, label %ifend2070.i

ifend2070.i:                                      ; preds = %ifend2003.i
  %ld2032.i = load i32, ptr inttoptr (i64 1864693253174 to ptr), align 2
  store i32 %ld2032.i, ptr inttoptr (i64 1864693252565 to ptr), align 1
  store i32 %ld2032.i, ptr inttoptr (i64 1864693252570 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252564 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252569 to ptr), align 1
  br label %ifend2111.i

ifend2111.i:                                      ; preds = %ifend2003.i, %ifend2070.i
  %ld2113.i = load i8, ptr inttoptr (i64 1864693252508 to ptr), align 4
  %65 = and i8 %ld2113.i, 1
  %cmp2119.i = icmp eq i8 %65, 0
  br i1 %cmp2119.i, label %t_then2122.i, label %t_else2123.i

t_then2122.i:                                     ; preds = %ifend2111.i
  %ld2126.i = load i32, ptr inttoptr (i64 1864693252565 to ptr), align 1
  br label %t_end2124.i

t_else2123.i:                                     ; preds = %ifend2111.i
  %ld2130.i = load i16, ptr inttoptr (i64 1864693252432 to ptr), align 16
  %66 = zext i16 %ld2130.i to i32
  br label %t_end2124.i

t_end2124.i:                                      ; preds = %t_else2123.i, %t_then2122.i
  %cnd2135.i = phi i32 [ %ld2126.i, %t_then2122.i ], [ %66, %t_else2123.i ]
  store i32 %cnd2135.i, ptr inttoptr (i64 1864693252574 to ptr), align 2
  store i32 %cnd2135.i, ptr inttoptr (i64 1864693252578 to ptr), align 2
  %ld2153.i = load i32, ptr inttoptr (i64 1864693252574 to ptr), align 2
  store i32 %ld2153.i, ptr inttoptr (i64 1864693252582 to ptr), align 2
  store i32 %ld2153.i, ptr inttoptr (i64 1864693252586 to ptr), align 2
  %ld2173.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  store i32 %ld2173.i, ptr inttoptr (i64 1864693252590 to ptr), align 2
  store i32 %ld2173.i, ptr inttoptr (i64 1864693252594 to ptr), align 2
  %ld2193.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %67 = sub i32 0, %ld2193.i
  store i32 %67, ptr inttoptr (i64 1864693252598 to ptr), align 2
  store i32 %67, ptr inttoptr (i64 1864693252602 to ptr), align 2
  %ld2214.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %68 = xor i32 %ld2214.i, -1
  store i32 %68, ptr inttoptr (i64 1864693252606 to ptr), align 2
  store i32 %68, ptr inttoptr (i64 1864693252610 to ptr), align 2
  %ld2236.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %69 = xor i32 %ld2236.i, -1
  store i32 %69, ptr inttoptr (i64 1864693252614 to ptr), align 2
  store i32 %69, ptr inttoptr (i64 1864693252618 to ptr), align 2
  %ld2258.i = load i32, ptr inttoptr (i64 1864693252574 to ptr), align 2
  store i32 %ld2258.i, ptr inttoptr (i64 1864693252622 to ptr), align 2
  store i32 %ld2258.i, ptr inttoptr (i64 1864693252626 to ptr), align 2
  store i32 0, ptr inttoptr (i64 1864693252635 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252634 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252644 to ptr), align 4
  %ld2293.i = load i8, ptr inttoptr (i64 1864693252528 to ptr), align 16
  %70 = and i8 %ld2293.i, 1
  %cmp2296.i.not = icmp eq i8 %70, 0
  br i1 %cmp2296.i.not, label %ifend2381.i, label %ifend2340.i

ifend2340.i:                                      ; preds = %t_end2124.i
  %ld2302.i = load i32, ptr inttoptr (i64 1864693253206 to ptr), align 2
  store i32 %ld2302.i, ptr inttoptr (i64 1864693252635 to ptr), align 1
  store i32 %ld2302.i, ptr inttoptr (i64 1864693252645 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252634 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252644 to ptr), align 4
  br label %ifend2381.i

ifend2381.i:                                      ; preds = %t_end2124.i, %ifend2340.i
  %vid539.i.0 = phi i32 [ %ld2302.i, %ifend2340.i ], [ 0, %t_end2124.i ]
  %component_id_id539.i.0 = phi i64 [ 43, %ifend2340.i ], [ 0, %t_end2124.i ]
  %ld2388.i = load i8, ptr inttoptr (i64 1864693252526 to ptr), align 2
  %71 = and i8 %ld2388.i, 1
  %cmp2391.i.not = icmp eq i8 %71, 0
  br i1 %cmp2391.i.not, label %ifend2476.i, label %then2394.i

then2394.i:                                       ; preds = %ifend2381.i
  %ld2397.i = load i32, ptr inttoptr (i64 1864693253196 to ptr), align 4
  %cmp2418.i.not = icmp eq i32 %vid539.i.0, %ld2397.i
  %or.cond2541 = select i1 %cmp2296.i.not, i1 true, i1 %cmp2418.i.not
  br i1 %or.cond2541, label %ifend2476.i.thread, label %then2424.i

then2424.i:                                       ; preds = %then2394.i
  %z2414.i = zext i32 %ld2397.i to i64
  %z2411.i = zext i32 %vid539.i.0 to i64
  store i64 %component_id_id539.i.0, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 38, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 6, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z2411.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z2414.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend2476.i.thread

ifend2476.i:                                      ; preds = %ifend2381.i
  %ld2483.i = load i8, ptr inttoptr (i64 1864693252524 to ptr), align 4
  %72 = and i8 %ld2483.i, 1
  %cmp2486.i.not = icmp eq i8 %72, 0
  br i1 %cmp2486.i.not, label %ifend2572.i, label %then2489.i

ifend2476.i.thread:                               ; preds = %then2424.i, %then2394.i
  %op2444.i2462 = or i32 %ld2397.i, %vid539.i.0
  store i32 %ld2397.i, ptr inttoptr (i64 1864693252635 to ptr), align 1
  store i32 %ld2397.i, ptr inttoptr (i64 1864693252640 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1864693252634 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252639 to ptr), align 1
  %ld2483.i2600 = load i8, ptr inttoptr (i64 1864693252524 to ptr), align 4
  %73 = and i8 %ld2483.i2600, 1
  %cmp2486.i.not2601 = icmp eq i8 %73, 0
  br i1 %cmp2486.i.not2601, label %ifend2572.i, label %then2489.i.thread

then2489.i.thread:                                ; preds = %ifend2476.i.thread
  %ld2492.i2606 = load i16, ptr inttoptr (i64 1864693253190 to ptr), align 2
  br label %rhs2504.i

then2489.i:                                       ; preds = %ifend2476.i
  %ld2492.i = load i16, ptr inttoptr (i64 1864693253190 to ptr), align 2
  br i1 %cmp2296.i.not, label %ifend2531.i, label %rhs2504.i

rhs2504.i:                                        ; preds = %then2489.i.thread, %then2489.i
  %ld2492.i2611 = phi i16 [ %ld2492.i2606, %then2489.i.thread ], [ %ld2492.i, %then2489.i ]
  %vid539.i.126022609 = phi i32 [ %op2444.i2462, %then2489.i.thread ], [ %vid539.i.0, %then2489.i ]
  %component_id_id539.i.126032608 = phi i64 [ 38, %then2489.i.thread ], [ %component_id_id539.i.0, %then2489.i ]
  %z2507.i = zext i32 %vid539.i.126022609 to i64
  %z2510.i = zext i16 %ld2492.i2611 to i64
  %cmp2514.i.not = icmp eq i64 %z2507.i, %z2510.i
  br i1 %cmp2514.i.not, label %ifend2531.i, label %then2520.i

then2520.i:                                       ; preds = %rhs2504.i
  store i64 %component_id_id539.i.126032608, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 37, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 6, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z2507.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z2510.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend2531.i

ifend2531.i:                                      ; preds = %rhs2504.i, %then2489.i, %then2520.i
  %ld2492.i2612 = phi i16 [ %ld2492.i2611, %rhs2504.i ], [ %ld2492.i, %then2489.i ], [ %ld2492.i2611, %then2520.i ]
  %vid539.i.126022610 = phi i32 [ %vid539.i.126022609, %rhs2504.i ], [ %vid539.i.0, %then2489.i ], [ %vid539.i.126022609, %then2520.i ]
  %74 = zext i16 %ld2492.i2612 to i32
  %t2544.i = or i32 %vid539.i.126022610, %74
  store i32 %74, ptr inttoptr (i64 1864693252635 to ptr), align 1
  store i32 %74, ptr inttoptr (i64 1864693252650 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252634 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252649 to ptr), align 1
  br label %ifend2572.i

ifend2572.i:                                      ; preds = %ifend2476.i.thread, %ifend2476.i, %ifend2531.i
  %vid539.i.2 = phi i32 [ %t2544.i, %ifend2531.i ], [ %vid539.i.0, %ifend2476.i ], [ %op2444.i2462, %ifend2476.i.thread ]
  %component_id_id539.i.2 = phi i64 [ 37, %ifend2531.i ], [ %component_id_id539.i.0, %ifend2476.i ], [ 38, %ifend2476.i.thread ]
  %ld2579.i = load i8, ptr inttoptr (i64 1864693252522 to ptr), align 2
  %75 = and i8 %ld2579.i, 1
  %cmp2582.i.not = icmp eq i8 %75, 0
  br i1 %cmp2582.i.not, label %ifend2668.i, label %then2585.i

then2585.i:                                       ; preds = %ifend2572.i
  %ld2588.i = load i8, ptr inttoptr (i64 1864693253187 to ptr), align 1
  %t2595.i = zext i8 %ld2588.i to i32
  %cmp2597.i.not = icmp eq i64 %component_id_id539.i.2, 0
  br i1 %cmp2597.i.not, label %ifend2627.i, label %rhs2600.i

rhs2600.i:                                        ; preds = %then2585.i
  %z2603.i = zext i32 %vid539.i.2 to i64
  %z2606.i = zext i8 %ld2588.i to i64
  %cmp2610.i.not = icmp eq i64 %z2603.i, %z2606.i
  br i1 %cmp2610.i.not, label %ifend2627.i, label %then2616.i

then2616.i:                                       ; preds = %rhs2600.i
  store i64 %component_id_id539.i.2, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 36, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 6, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z2603.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z2606.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend2627.i

ifend2627.i:                                      ; preds = %rhs2600.i, %then2585.i, %then2616.i
  store i32 %t2595.i, ptr inttoptr (i64 1864693252635 to ptr), align 1
  store i32 %t2595.i, ptr inttoptr (i64 1864693252655 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252634 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252654 to ptr), align 2
  br label %ifend2668.i

ifend2668.i:                                      ; preds = %ifend2572.i, %ifend2627.i
  store i32 0, ptr inttoptr (i64 1864693252670 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252669 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252674 to ptr), align 2
  %ld2686.i = load i8, ptr inttoptr (i64 1864693252562 to ptr), align 2
  %76 = and i8 %ld2686.i, 1
  %cmp2689.i.not = icmp eq i8 %76, 0
  br i1 %cmp2689.i.not, label %ifend2774.i, label %ifend2733.i

ifend2733.i:                                      ; preds = %ifend2668.i
  %ld2695.i = load i32, ptr inttoptr (i64 1864693253166 to ptr), align 2
  store i32 %ld2695.i, ptr inttoptr (i64 1864693252670 to ptr), align 2
  store i32 %ld2695.i, ptr inttoptr (i64 1864693252675 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252669 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252674 to ptr), align 2
  br label %ifend2774.i

ifend2774.i:                                      ; preds = %ifend2668.i, %ifend2733.i
  %ld2776.i = load i32, ptr inttoptr (i64 1864693252670 to ptr), align 2
  store i32 %ld2776.i, ptr inttoptr (i64 1864693252685 to ptr), align 1
  store i32 %ld2776.i, ptr inttoptr (i64 1864693252689 to ptr), align 1
  %ld2796.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  store i32 %ld2796.i, ptr inttoptr (i64 1864693252693 to ptr), align 1
  store i32 %ld2796.i, ptr inttoptr (i64 1864693252697 to ptr), align 1
  %ld2816.i = load i32, ptr inttoptr (i64 1864693252693 to ptr), align 1
  %ld2820.i = load i32, ptr inttoptr (i64 1864693252590 to ptr), align 2
  %cmp2823.i = icmp ult i32 %ld2816.i, %ld2820.i
  %t2826.i = zext i1 %cmp2823.i to i8
  store i8 %t2826.i, ptr inttoptr (i64 1864693252701 to ptr), align 1
  store i8 %t2826.i, ptr inttoptr (i64 1864693252702 to ptr), align 2
  %ld2842.i = load i32, ptr inttoptr (i64 1864693252693 to ptr), align 1
  %ld2846.i = load i32, ptr inttoptr (i64 1864693252590 to ptr), align 2
  %cmp2853.i = icmp slt i32 %ld2842.i, %ld2846.i
  %t2856.i = zext i1 %cmp2853.i to i8
  store i8 %t2856.i, ptr inttoptr (i64 1864693252703 to ptr), align 1
  store i8 %t2856.i, ptr inttoptr (i64 1864693252704 to ptr), align 32
  %ld2872.i = load i32, ptr inttoptr (i64 1864693252693 to ptr), align 1
  %ld2876.i = load i32, ptr inttoptr (i64 1864693252590 to ptr), align 2
  %cmp2881.i = icmp eq i32 %ld2872.i, %ld2876.i
  %t2884.i = zext i1 %cmp2881.i to i8
  store i8 %t2884.i, ptr inttoptr (i64 1864693252705 to ptr), align 1
  store i8 %t2884.i, ptr inttoptr (i64 1864693252706 to ptr), align 2
  %ld2900.i = load i8, ptr inttoptr (i64 1864693252705 to ptr), align 1
  %77 = and i8 %ld2900.i, 1
  %ld2904.i = load i8, ptr inttoptr (i64 1864693252701 to ptr), align 1
  %78 = shl i8 %ld2904.i, 1
  %79 = and i8 %78, 2
  %op2915.i2463 = or disjoint i8 %79, %77
  %ld2918.i = load i8, ptr inttoptr (i64 1864693252703 to ptr), align 1
  %80 = shl i8 %ld2918.i, 2
  %81 = and i8 %80, 4
  %op2929.i2464 = or disjoint i8 %op2915.i2463, %81
  store i8 %op2929.i2464, ptr inttoptr (i64 1864693252707 to ptr), align 1
  store i8 %op2929.i2464, ptr inttoptr (i64 1864693252708 to ptr), align 4
  store i32 0, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252915 to ptr), align 1
  %ld2961.i = load i8, ptr inttoptr (i64 1864693252482 to ptr), align 2
  %82 = and i8 %ld2961.i, 1
  %cmp2964.i.not = icmp eq i8 %82, 0
  br i1 %cmp2964.i.not, label %ifend3049.i, label %ifend3008.i

ifend3008.i:                                      ; preds = %ifend2774.i
  %ld2970.i = load i8, ptr inttoptr (i64 1864693252707 to ptr), align 1
  %83 = and i8 %ld2970.i, 15
  %t2976.i = zext nneg i8 %83 to i32
  store i32 %t2976.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %t2976.i, ptr inttoptr (i64 1864693252916 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252915 to ptr), align 1
  br label %ifend3049.i

ifend3049.i:                                      ; preds = %ifend2774.i, %ifend3008.i
  %vid750.i.0 = phi i32 [ %t2976.i, %ifend3008.i ], [ 0, %ifend2774.i ]
  %component_id_id750.i.0 = phi i64 [ 104, %ifend3008.i ], [ 0, %ifend2774.i ]
  %component_top_id_id750.i.0 = phi i64 [ 7846444922247638524, %ifend3008.i ], [ 0, %ifend2774.i ]
  %ld3051.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3057.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %bz.i = icmp eq i32 %ld3057.i, 0
  %narrow = call i32 @llvm.umax.i32(i32 %ld3057.i, i32 1)
  %84 = urem i32 %ld3051.i, %narrow
  %rz.i.v = select i1 %bz.i, i32 %ld3051.i, i32 %84
  store i32 %rz.i.v, ptr inttoptr (i64 1864693252709 to ptr), align 1
  store i32 %rz.i.v, ptr inttoptr (i64 1864693252713 to ptr), align 1
  %ld3092.i = load i8, ptr inttoptr (i64 1864693252488 to ptr), align 8
  %85 = and i8 %ld3092.i, 1
  %cmp3095.i.not = icmp eq i8 %85, 0
  br i1 %cmp3095.i.not, label %ifend3180.i, label %then3098.i

then3098.i:                                       ; preds = %ifend3049.i
  %ld3101.i = load i32, ptr inttoptr (i64 1864693252709 to ptr), align 1
  %cmp3122.i.not = icmp eq i32 %vid750.i.0, %ld3101.i
  %or.cond2542 = select i1 %cmp2964.i.not, i1 true, i1 %cmp3122.i.not
  br i1 %or.cond2542, label %ifend3139.i, label %then3128.i

then3128.i:                                       ; preds = %then3098.i
  %z3118.i = zext i32 %ld3101.i to i64
  %z3115.i = zext nneg i32 %vid750.i.0 to i64
  store i64 %component_id_id750.i.0, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 109, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z3115.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z3118.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend3139.i

ifend3139.i:                                      ; preds = %then3098.i, %then3128.i
  %op3148.i2465 = or i32 %ld3101.i, %vid750.i.0
  store i32 %ld3101.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3101.i, ptr inttoptr (i64 1864693252891 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252890 to ptr), align 2
  br label %ifend3180.i

ifend3180.i:                                      ; preds = %ifend3049.i, %ifend3139.i
  %vid750.i.1 = phi i32 [ %op3148.i2465, %ifend3139.i ], [ %vid750.i.0, %ifend3049.i ]
  %component_id_id750.i.1 = phi i64 [ 109, %ifend3139.i ], [ %component_id_id750.i.0, %ifend3049.i ]
  %component_top_id_id750.i.1 = phi i64 [ 7846444922247638524, %ifend3139.i ], [ %component_top_id_id750.i.0, %ifend3049.i ]
  %ld3182.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3188.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %bz3201.i = icmp eq i32 %ld3188.i, 0
  %narrow2466 = call i32 @llvm.umax.i32(i32 %ld3188.i, i32 1)
  %86 = udiv i32 %ld3182.i, %narrow2466
  %narrow2467 = select i1 %bz3201.i, i32 0, i32 %86
  store i32 %narrow2467, ptr inttoptr (i64 1864693252717 to ptr), align 1
  store i32 %narrow2467, ptr inttoptr (i64 1864693252721 to ptr), align 1
  %ld3225.i = load i8, ptr inttoptr (i64 1864693252486 to ptr), align 2
  %87 = and i8 %ld3225.i, 1
  %cmp3228.i.not = icmp eq i8 %87, 0
  br i1 %cmp3228.i.not, label %ifend3313.i, label %then3231.i

then3231.i:                                       ; preds = %ifend3180.i
  %ld3234.i = load i32, ptr inttoptr (i64 1864693252717 to ptr), align 1
  %cmp3242.i.not = icmp eq i64 %component_id_id750.i.1, 0
  %cmp3255.i.not = icmp eq i32 %vid750.i.1, %ld3234.i
  %or.cond2543 = select i1 %cmp3242.i.not, i1 true, i1 %cmp3255.i.not
  br i1 %or.cond2543, label %ifend3272.i, label %then3261.i

then3261.i:                                       ; preds = %then3231.i
  %z3251.i = zext i32 %ld3234.i to i64
  %z3248.i = zext i32 %vid750.i.1 to i64
  store i64 %component_id_id750.i.1, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 108, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.1, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z3248.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z3251.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend3272.i

ifend3272.i:                                      ; preds = %then3231.i, %then3261.i
  %op3281.i2468 = or i32 %ld3234.i, %vid750.i.1
  store i32 %ld3234.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3234.i, ptr inttoptr (i64 1864693252901 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252900 to ptr), align 4
  br label %ifend3313.i

ifend3313.i:                                      ; preds = %ifend3180.i, %ifend3272.i
  %vid750.i.2 = phi i32 [ %op3281.i2468, %ifend3272.i ], [ %vid750.i.1, %ifend3180.i ]
  %component_id_id750.i.2 = phi i64 [ 108, %ifend3272.i ], [ %component_id_id750.i.1, %ifend3180.i ]
  %component_top_id_id750.i.2 = phi i64 [ 7846444922247638524, %ifend3272.i ], [ %component_top_id_id750.i.1, %ifend3180.i ]
  %ld3315.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3319.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %op3324.i.narrow = mul i32 %ld3319.i, %ld3315.i
  store i32 %op3324.i.narrow, ptr inttoptr (i64 1864693252725 to ptr), align 1
  store i32 %op3324.i.narrow, ptr inttoptr (i64 1864693252729 to ptr), align 1
  %ld3343.i = load i8, ptr inttoptr (i64 1864693252484 to ptr), align 4
  %88 = and i8 %ld3343.i, 1
  %cmp3346.i.not = icmp eq i8 %88, 0
  br i1 %cmp3346.i.not, label %ifend3431.i, label %then3349.i

then3349.i:                                       ; preds = %ifend3313.i
  %ld3352.i = load i32, ptr inttoptr (i64 1864693252725 to ptr), align 1
  %cmp3360.i.not = icmp eq i64 %component_id_id750.i.2, 0
  %cmp3373.i.not = icmp eq i32 %vid750.i.2, %ld3352.i
  %or.cond2544 = select i1 %cmp3360.i.not, i1 true, i1 %cmp3373.i.not
  br i1 %or.cond2544, label %ifend3390.i, label %then3379.i

then3379.i:                                       ; preds = %then3349.i
  %z3369.i = zext i32 %ld3352.i to i64
  %z3366.i = zext i32 %vid750.i.2 to i64
  store i64 %component_id_id750.i.2, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 107, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.2, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z3366.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z3369.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend3390.i

ifend3390.i:                                      ; preds = %then3349.i, %then3379.i
  %op3399.i2469 = or i32 %ld3352.i, %vid750.i.2
  store i32 %ld3352.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3352.i, ptr inttoptr (i64 1864693252911 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252910 to ptr), align 2
  br label %ifend3431.i

ifend3431.i:                                      ; preds = %ifend3313.i, %ifend3390.i
  %vid750.i.3 = phi i32 [ %op3399.i2469, %ifend3390.i ], [ %vid750.i.2, %ifend3313.i ]
  %component_id_id750.i.3 = phi i64 [ 107, %ifend3390.i ], [ %component_id_id750.i.2, %ifend3313.i ]
  %component_top_id_id750.i.3 = phi i64 [ 7846444922247638524, %ifend3390.i ], [ %component_top_id_id750.i.2, %ifend3313.i ]
  %ld3433.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3438.i = load i8, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %89 = and i8 %ld3438.i, 31
  %m3440.i = zext nneg i8 %89 to i32
  %asr.i = ashr i32 %ld3433.i, %m3440.i
  store i32 %asr.i, ptr inttoptr (i64 1864693252733 to ptr), align 1
  store i32 %asr.i, ptr inttoptr (i64 1864693252737 to ptr), align 1
  %ld3463.i = load i8, ptr inttoptr (i64 1864693252480 to ptr), align 128
  %90 = and i8 %ld3463.i, 1
  %cmp3466.i.not = icmp eq i8 %90, 0
  br i1 %cmp3466.i.not, label %ifend3551.i, label %then3469.i

then3469.i:                                       ; preds = %ifend3431.i
  %ld3472.i = load i32, ptr inttoptr (i64 1864693252733 to ptr), align 1
  %cmp3480.i.not = icmp eq i64 %component_id_id750.i.3, 0
  %cmp3493.i.not = icmp eq i32 %vid750.i.3, %ld3472.i
  %or.cond2545 = select i1 %cmp3480.i.not, i1 true, i1 %cmp3493.i.not
  br i1 %or.cond2545, label %ifend3510.i, label %then3499.i

then3499.i:                                       ; preds = %then3469.i
  %z3489.i = zext i32 %ld3472.i to i64
  %z3486.i = zext i32 %vid750.i.3 to i64
  store i64 %component_id_id750.i.3, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 102, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.3, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z3486.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z3489.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend3510.i

ifend3510.i:                                      ; preds = %then3469.i, %then3499.i
  %op3519.i2470 = or i32 %ld3472.i, %vid750.i.3
  store i32 %ld3472.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3472.i, ptr inttoptr (i64 1864693252906 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252905 to ptr), align 1
  br label %ifend3551.i

ifend3551.i:                                      ; preds = %ifend3431.i, %ifend3510.i
  %vid750.i.4 = phi i32 [ %op3519.i2470, %ifend3510.i ], [ %vid750.i.3, %ifend3431.i ]
  %component_id_id750.i.4 = phi i64 [ 102, %ifend3510.i ], [ %component_id_id750.i.3, %ifend3431.i ]
  %component_top_id_id750.i.4 = phi i64 [ 7846444922247638524, %ifend3510.i ], [ %component_top_id_id750.i.3, %ifend3431.i ]
  %ld3553.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3557.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %91 = and i32 %ld3557.i, 31
  %shr3562.i = lshr i32 %ld3553.i, %91
  store i32 %shr3562.i, ptr inttoptr (i64 1864693252741 to ptr), align 1
  store i32 %shr3562.i, ptr inttoptr (i64 1864693252745 to ptr), align 1
  %ld3581.i = load i8, ptr inttoptr (i64 1864693252478 to ptr), align 2
  %92 = and i8 %ld3581.i, 1
  %cmp3584.i.not = icmp eq i8 %92, 0
  br i1 %cmp3584.i.not, label %ifend3669.i, label %then3587.i

then3587.i:                                       ; preds = %ifend3551.i
  %ld3590.i = load i32, ptr inttoptr (i64 1864693252741 to ptr), align 1
  %cmp3598.i.not = icmp eq i64 %component_id_id750.i.4, 0
  %cmp3611.i.not = icmp eq i32 %vid750.i.4, %ld3590.i
  %or.cond2546 = select i1 %cmp3598.i.not, i1 true, i1 %cmp3611.i.not
  br i1 %or.cond2546, label %ifend3628.i, label %then3617.i

then3617.i:                                       ; preds = %then3587.i
  %z3607.i = zext i32 %ld3590.i to i64
  %z3604.i = zext i32 %vid750.i.4 to i64
  store i64 %component_id_id750.i.4, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 101, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.4, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z3604.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z3607.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend3628.i

ifend3628.i:                                      ; preds = %then3587.i, %then3617.i
  %op3637.i2471 = or i32 %ld3590.i, %vid750.i.4
  store i32 %ld3590.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3590.i, ptr inttoptr (i64 1864693252896 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252895 to ptr), align 1
  br label %ifend3669.i

ifend3669.i:                                      ; preds = %ifend3551.i, %ifend3628.i
  %vid750.i.5 = phi i32 [ %op3637.i2471, %ifend3628.i ], [ %vid750.i.4, %ifend3551.i ]
  %component_id_id750.i.5 = phi i64 [ 101, %ifend3628.i ], [ %component_id_id750.i.4, %ifend3551.i ]
  %component_top_id_id750.i.5 = phi i64 [ 7846444922247638524, %ifend3628.i ], [ %component_top_id_id750.i.4, %ifend3551.i ]
  %ld3671.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3675.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %93 = and i32 %ld3675.i, 31
  %shl3681.i = shl i32 %ld3671.i, %93
  store i32 %shl3681.i, ptr inttoptr (i64 1864693252749 to ptr), align 1
  store i32 %shl3681.i, ptr inttoptr (i64 1864693252753 to ptr), align 1
  %ld3700.i = load i8, ptr inttoptr (i64 1864693252472 to ptr), align 8
  %94 = and i8 %ld3700.i, 1
  %cmp3703.i.not = icmp eq i8 %94, 0
  br i1 %cmp3703.i.not, label %ifend3788.i, label %then3706.i

then3706.i:                                       ; preds = %ifend3669.i
  %ld3709.i = load i32, ptr inttoptr (i64 1864693252749 to ptr), align 1
  %cmp3717.i.not = icmp eq i64 %component_id_id750.i.5, 0
  %cmp3730.i.not = icmp eq i32 %vid750.i.5, %ld3709.i
  %or.cond2547 = select i1 %cmp3717.i.not, i1 true, i1 %cmp3730.i.not
  br i1 %or.cond2547, label %ifend3747.i, label %then3736.i

then3736.i:                                       ; preds = %then3706.i
  %z3726.i = zext i32 %ld3709.i to i64
  %z3723.i = zext i32 %vid750.i.5 to i64
  store i64 %component_id_id750.i.5, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 100, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.5, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z3723.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z3726.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend3747.i

ifend3747.i:                                      ; preds = %then3706.i, %then3736.i
  %op3756.i2472 = or i32 %ld3709.i, %vid750.i.5
  store i32 %ld3709.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3709.i, ptr inttoptr (i64 1864693252886 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252885 to ptr), align 1
  br label %ifend3788.i

ifend3788.i:                                      ; preds = %ifend3669.i, %ifend3747.i
  %vid750.i.6 = phi i32 [ %op3756.i2472, %ifend3747.i ], [ %vid750.i.5, %ifend3669.i ]
  %component_id_id750.i.6 = phi i64 [ 100, %ifend3747.i ], [ %component_id_id750.i.5, %ifend3669.i ]
  %component_top_id_id750.i.6 = phi i64 [ 7846444922247638524, %ifend3747.i ], [ %component_top_id_id750.i.5, %ifend3669.i ]
  %ld3790.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3796.i = load i32, ptr inttoptr (i64 1864693252598 to ptr), align 2
  %add.narrowed2473 = add i32 %ld3796.i, %ld3790.i
  %add.narrowed.overflow2474 = icmp ult i32 %add.narrowed2473, %ld3790.i
  store i32 %add.narrowed2473, ptr inttoptr (i64 1864693252757 to ptr), align 1
  store i32 %add.narrowed2473, ptr inttoptr (i64 1864693252761 to ptr), align 1
  %t3839.i = zext i1 %add.narrowed.overflow2474 to i8
  store i8 %t3839.i, ptr inttoptr (i64 1864693253259 to ptr), align 1
  %ld3841.i = load i8, ptr inttoptr (i64 1864693252468 to ptr), align 4
  %95 = and i8 %ld3841.i, 1
  %cmp3844.i.not = icmp eq i8 %95, 0
  br i1 %cmp3844.i.not, label %ifend3929.i, label %then3847.i

then3847.i:                                       ; preds = %ifend3788.i
  %ld3850.i = load i32, ptr inttoptr (i64 1864693252757 to ptr), align 1
  %cmp3858.i.not = icmp eq i64 %component_id_id750.i.6, 0
  %cmp3871.i.not = icmp eq i32 %vid750.i.6, %ld3850.i
  %or.cond2548 = select i1 %cmp3858.i.not, i1 true, i1 %cmp3871.i.not
  br i1 %or.cond2548, label %ifend3888.i, label %then3877.i

then3877.i:                                       ; preds = %then3847.i
  %z3867.i = zext i32 %ld3850.i to i64
  %z3864.i = zext i32 %vid750.i.6 to i64
  store i64 %component_id_id750.i.6, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 92, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.6, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z3864.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z3867.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend3888.i

ifend3888.i:                                      ; preds = %then3847.i, %then3877.i
  %op3897.i2475 = or i32 %ld3850.i, %vid750.i.6
  store i32 %ld3850.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3850.i, ptr inttoptr (i64 1864693252866 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252865 to ptr), align 1
  br label %ifend3929.i

ifend3929.i:                                      ; preds = %ifend3788.i, %ifend3888.i
  %vid750.i.7 = phi i32 [ %op3897.i2475, %ifend3888.i ], [ %vid750.i.6, %ifend3788.i ]
  %component_id_id750.i.7 = phi i64 [ 92, %ifend3888.i ], [ %component_id_id750.i.6, %ifend3788.i ]
  %component_top_id_id750.i.7 = phi i64 [ 7846444922247638524, %ifend3888.i ], [ %component_top_id_id750.i.6, %ifend3788.i ]
  %ld3931.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3937.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %add.narrowed2476 = add i32 %ld3937.i, %ld3931.i
  %add.narrowed.overflow2477 = icmp ult i32 %add.narrowed2476, %ld3931.i
  store i32 %add.narrowed2476, ptr inttoptr (i64 1864693252765 to ptr), align 1
  store i32 %add.narrowed2476, ptr inttoptr (i64 1864693252769 to ptr), align 1
  %t3980.i = zext i1 %add.narrowed.overflow2477 to i8
  store i8 %t3980.i, ptr inttoptr (i64 1864693253258 to ptr), align 2
  %ld3982.i = load i8, ptr inttoptr (i64 1864693252466 to ptr), align 2
  %96 = and i8 %ld3982.i, 1
  %cmp3985.i.not = icmp eq i8 %96, 0
  br i1 %cmp3985.i.not, label %ifend4070.i, label %then3988.i

then3988.i:                                       ; preds = %ifend3929.i
  %ld3991.i = load i32, ptr inttoptr (i64 1864693252765 to ptr), align 1
  %cmp3999.i.not = icmp eq i64 %component_id_id750.i.7, 0
  %cmp4012.i.not = icmp eq i32 %vid750.i.7, %ld3991.i
  %or.cond2549 = select i1 %cmp3999.i.not, i1 true, i1 %cmp4012.i.not
  br i1 %or.cond2549, label %ifend4029.i, label %then4018.i

then4018.i:                                       ; preds = %then3988.i
  %z4008.i = zext i32 %ld3991.i to i64
  %z4005.i = zext i32 %vid750.i.7 to i64
  store i64 %component_id_id750.i.7, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 91, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.7, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z4005.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z4008.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend4029.i

ifend4029.i:                                      ; preds = %then3988.i, %then4018.i
  %op4038.i2478 = or i32 %ld3991.i, %vid750.i.7
  store i32 %ld3991.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3991.i, ptr inttoptr (i64 1864693252856 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252855 to ptr), align 1
  br label %ifend4070.i

ifend4070.i:                                      ; preds = %ifend3929.i, %ifend4029.i
  %vid750.i.8 = phi i32 [ %op4038.i2478, %ifend4029.i ], [ %vid750.i.7, %ifend3929.i ]
  %component_id_id750.i.8 = phi i64 [ 91, %ifend4029.i ], [ %component_id_id750.i.7, %ifend3929.i ]
  %component_top_id_id750.i.8 = phi i64 [ 7846444922247638524, %ifend4029.i ], [ %component_top_id_id750.i.7, %ifend3929.i ]
  %ld4072.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld4076.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %op4081.i2479 = xor i32 %ld4076.i, %ld4072.i
  store i32 %op4081.i2479, ptr inttoptr (i64 1864693252773 to ptr), align 1
  store i32 %op4081.i2479, ptr inttoptr (i64 1864693252777 to ptr), align 1
  %ld4100.i = load i8, ptr inttoptr (i64 1864693252470 to ptr), align 2
  %97 = and i8 %ld4100.i, 1
  %cmp4103.i.not = icmp eq i8 %97, 0
  br i1 %cmp4103.i.not, label %ifend4188.i, label %then4106.i

then4106.i:                                       ; preds = %ifend4070.i
  %ld4109.i = load i32, ptr inttoptr (i64 1864693252773 to ptr), align 1
  %cmp4117.i.not = icmp eq i64 %component_id_id750.i.8, 0
  %cmp4130.i.not = icmp eq i32 %vid750.i.8, %ld4109.i
  %or.cond2550 = select i1 %cmp4117.i.not, i1 true, i1 %cmp4130.i.not
  br i1 %or.cond2550, label %ifend4147.i, label %then4136.i

then4136.i:                                       ; preds = %then4106.i
  %z4126.i = zext i32 %ld4109.i to i64
  %z4123.i = zext i32 %vid750.i.8 to i64
  store i64 %component_id_id750.i.8, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 98, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.8, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z4123.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z4126.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend4147.i

ifend4147.i:                                      ; preds = %then4106.i, %then4136.i
  %op4156.i2480 = or i32 %ld4109.i, %vid750.i.8
  store i32 %ld4109.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld4109.i, ptr inttoptr (i64 1864693252876 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252875 to ptr), align 1
  br label %ifend4188.i

ifend4188.i:                                      ; preds = %ifend4070.i, %ifend4147.i
  %vid750.i.9 = phi i32 [ %op4156.i2480, %ifend4147.i ], [ %vid750.i.8, %ifend4070.i ]
  %component_id_id750.i.9 = phi i64 [ 98, %ifend4147.i ], [ %component_id_id750.i.8, %ifend4070.i ]
  %component_top_id_id750.i.9 = phi i64 [ 7846444922247638524, %ifend4147.i ], [ %component_top_id_id750.i.8, %ifend4070.i ]
  %ld4190.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %98 = xor i32 %ld4190.i, -1
  store i32 %98, ptr inttoptr (i64 1864693252781 to ptr), align 1
  store i32 %98, ptr inttoptr (i64 1864693252785 to ptr), align 1
  %ld4212.i = load i32, ptr inttoptr (i64 1864693252781 to ptr), align 1
  %ld4216.i = load i32, ptr inttoptr (i64 1864693252606 to ptr), align 2
  %op4221.i2481 = and i32 %ld4216.i, %ld4212.i
  %99 = xor i32 %op4221.i2481, -1
  store i32 %99, ptr inttoptr (i64 1864693252789 to ptr), align 1
  store i32 %99, ptr inttoptr (i64 1864693252793 to ptr), align 1
  %ld4242.i = load i32, ptr inttoptr (i64 1864693252789 to ptr), align 1
  %100 = xor i32 %ld4242.i, -1
  store i32 %100, ptr inttoptr (i64 1864693252797 to ptr), align 1
  store i32 %100, ptr inttoptr (i64 1864693252801 to ptr), align 1
  %ld4264.i = load i8, ptr inttoptr (i64 1864693252464 to ptr), align 16
  %101 = and i8 %ld4264.i, 1
  %cmp4267.i.not = icmp eq i8 %101, 0
  br i1 %cmp4267.i.not, label %ifend4352.i, label %then4270.i

then4270.i:                                       ; preds = %ifend4188.i
  %ld4273.i = load i32, ptr inttoptr (i64 1864693252797 to ptr), align 1
  %cmp4281.i.not = icmp eq i64 %component_id_id750.i.9, 0
  %cmp4294.i.not = icmp eq i32 %vid750.i.9, %ld4273.i
  %or.cond2551 = select i1 %cmp4281.i.not, i1 true, i1 %cmp4294.i.not
  br i1 %or.cond2551, label %ifend4311.i, label %then4300.i

then4300.i:                                       ; preds = %then4270.i
  %z4290.i = zext i32 %ld4273.i to i64
  %z4287.i = zext i32 %vid750.i.9 to i64
  store i64 %component_id_id750.i.9, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 87, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.9, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z4287.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z4290.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend4311.i

ifend4311.i:                                      ; preds = %then4270.i, %then4300.i
  %op4320.i2482 = or i32 %ld4273.i, %vid750.i.9
  store i32 %ld4273.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld4273.i, ptr inttoptr (i64 1864693252851 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252850 to ptr), align 2
  br label %ifend4352.i

ifend4352.i:                                      ; preds = %ifend4188.i, %ifend4311.i
  %vid750.i.10 = phi i32 [ %op4320.i2482, %ifend4311.i ], [ %vid750.i.9, %ifend4188.i ]
  %component_id_id750.i.10 = phi i64 [ 87, %ifend4311.i ], [ %component_id_id750.i.9, %ifend4188.i ]
  %component_top_id_id750.i.10 = phi i64 [ 7846444922247638524, %ifend4311.i ], [ %component_top_id_id750.i.9, %ifend4188.i ]
  %ld4354.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld4358.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %op4363.i2483 = and i32 %ld4358.i, %ld4354.i
  %102 = xor i32 %op4363.i2483, -1
  store i32 %102, ptr inttoptr (i64 1864693252805 to ptr), align 1
  store i32 %102, ptr inttoptr (i64 1864693252809 to ptr), align 1
  %ld4384.i = load i32, ptr inttoptr (i64 1864693252805 to ptr), align 1
  %103 = xor i32 %ld4384.i, -1
  store i32 %103, ptr inttoptr (i64 1864693252813 to ptr), align 1
  store i32 %103, ptr inttoptr (i64 1864693252817 to ptr), align 1
  %ld4406.i = load i8, ptr inttoptr (i64 1864693252462 to ptr), align 2
  %104 = and i8 %ld4406.i, 1
  %cmp4409.i.not = icmp eq i8 %104, 0
  br i1 %cmp4409.i.not, label %ifend4494.i, label %then4412.i

then4412.i:                                       ; preds = %ifend4352.i
  %ld4415.i = load i32, ptr inttoptr (i64 1864693252813 to ptr), align 1
  %cmp4423.i.not = icmp eq i64 %component_id_id750.i.10, 0
  %cmp4436.i.not = icmp eq i32 %vid750.i.10, %ld4415.i
  %or.cond2552 = select i1 %cmp4423.i.not, i1 true, i1 %cmp4436.i.not
  br i1 %or.cond2552, label %ifend4453.i, label %then4442.i

then4442.i:                                       ; preds = %then4412.i
  %z4432.i = zext i32 %ld4415.i to i64
  %z4429.i = zext i32 %vid750.i.10 to i64
  store i64 %component_id_id750.i.10, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 86, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.10, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z4429.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z4432.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend4453.i

ifend4453.i:                                      ; preds = %then4412.i, %then4442.i
  %op4462.i2484 = or i32 %ld4415.i, %vid750.i.10
  store i32 %ld4415.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld4415.i, ptr inttoptr (i64 1864693252861 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252860 to ptr), align 4
  br label %ifend4494.i

ifend4494.i:                                      ; preds = %ifend4352.i, %ifend4453.i
  %vid750.i.11 = phi i32 [ %op4462.i2484, %ifend4453.i ], [ %vid750.i.10, %ifend4352.i ]
  %component_id_id750.i.11 = phi i64 [ 86, %ifend4453.i ], [ %component_id_id750.i.10, %ifend4352.i ]
  %component_top_id_id750.i.11 = phi i64 [ 7846444922247638524, %ifend4453.i ], [ %component_top_id_id750.i.10, %ifend4352.i ]
  %ld4496.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %105 = xor i32 %ld4496.i, -1
  store i32 %105, ptr inttoptr (i64 1864693252821 to ptr), align 1
  store i32 %105, ptr inttoptr (i64 1864693252825 to ptr), align 1
  %ld4518.i = load i32, ptr inttoptr (i64 1864693252821 to ptr), align 1
  %ld4522.i = load i32, ptr inttoptr (i64 1864693252614 to ptr), align 2
  %op4527.i2485 = and i32 %ld4522.i, %ld4518.i
  %106 = xor i32 %op4527.i2485, -1
  store i32 %106, ptr inttoptr (i64 1864693252829 to ptr), align 1
  store i32 %106, ptr inttoptr (i64 1864693252833 to ptr), align 1
  %ld4548.i = load i8, ptr inttoptr (i64 1864693252460 to ptr), align 4
  %107 = and i8 %ld4548.i, 1
  %cmp4551.i.not = icmp eq i8 %107, 0
  br i1 %cmp4551.i.not, label %ifend4636.i, label %then4554.i

then4554.i:                                       ; preds = %ifend4494.i
  %ld4557.i = load i32, ptr inttoptr (i64 1864693252829 to ptr), align 1
  %cmp4565.i.not = icmp eq i64 %component_id_id750.i.11, 0
  %cmp4578.i.not = icmp eq i32 %vid750.i.11, %ld4557.i
  %or.cond2553 = select i1 %cmp4565.i.not, i1 true, i1 %cmp4578.i.not
  br i1 %or.cond2553, label %ifend4595.i, label %then4584.i

then4584.i:                                       ; preds = %then4554.i
  %z4574.i = zext i32 %ld4557.i to i64
  %z4571.i = zext i32 %vid750.i.11 to i64
  store i64 %component_id_id750.i.11, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 85, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.11, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z4571.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z4574.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend4595.i

ifend4595.i:                                      ; preds = %then4554.i, %then4584.i
  %op4604.i2486 = or i32 %ld4557.i, %vid750.i.11
  store i32 %ld4557.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld4557.i, ptr inttoptr (i64 1864693252871 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252870 to ptr), align 2
  br label %ifend4636.i

ifend4636.i:                                      ; preds = %ifend4494.i, %ifend4595.i
  %vid750.i.12 = phi i32 [ %op4604.i2486, %ifend4595.i ], [ %vid750.i.11, %ifend4494.i ]
  %component_id_id750.i.12 = phi i64 [ 85, %ifend4595.i ], [ %component_id_id750.i.11, %ifend4494.i ]
  %component_top_id_id750.i.12 = phi i64 [ 7846444922247638524, %ifend4595.i ], [ %component_top_id_id750.i.11, %ifend4494.i ]
  %ld4638.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld4642.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %op4647.i2487 = and i32 %ld4642.i, %ld4638.i
  %108 = xor i32 %op4647.i2487, -1
  store i32 %108, ptr inttoptr (i64 1864693252837 to ptr), align 1
  store i32 %108, ptr inttoptr (i64 1864693252841 to ptr), align 1
  %ld4668.i = load i8, ptr inttoptr (i64 1864693252458 to ptr), align 2
  %109 = and i8 %ld4668.i, 1
  %cmp4671.i.not = icmp eq i8 %109, 0
  br i1 %cmp4671.i.not, label %ifend4756.i, label %then4674.i

then4674.i:                                       ; preds = %ifend4636.i
  %ld4677.i = load i32, ptr inttoptr (i64 1864693252837 to ptr), align 1
  %cmp4685.i.not = icmp eq i64 %component_id_id750.i.12, 0
  %cmp4698.i.not = icmp eq i32 %vid750.i.12, %ld4677.i
  %or.cond2554 = select i1 %cmp4685.i.not, i1 true, i1 %cmp4698.i.not
  br i1 %or.cond2554, label %ifend4715.i, label %then4704.i

then4704.i:                                       ; preds = %then4674.i
  %z4694.i = zext i32 %ld4677.i to i64
  %z4691.i = zext i32 %vid750.i.12 to i64
  store i64 %component_id_id750.i.12, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 93, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.12, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z4691.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z4694.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend4715.i

ifend4715.i:                                      ; preds = %then4674.i, %then4704.i
  store i32 %ld4677.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld4677.i, ptr inttoptr (i64 1864693252881 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252880 to ptr), align 16
  br label %ifend4756.i

ifend4756.i:                                      ; preds = %ifend4636.i, %ifend4715.i
  %ld4758.i = load i8, ptr inttoptr (i64 1864693252514 to ptr), align 2
  %110 = and i8 %ld4758.i, 1
  %cmp4761.i.not = icmp eq i8 %110, 0
  br i1 %cmp4761.i.not, label %ifend4846.i, label %then4764.i

then4764.i:                                       ; preds = %ifend4756.i
  %ld4767.i = load i32, ptr inttoptr (i64 1864693252846 to ptr), align 2
  %cmp4775.i.not = icmp eq i64 %component_id_id877.i.3, 0
  %cmp4788.i.not = icmp eq i32 %vid877.i.3, %ld4767.i
  %or.cond2555 = select i1 %cmp4775.i.not, i1 true, i1 %cmp4788.i.not
  br i1 %or.cond2555, label %ifend4805.i, label %then4794.i

then4794.i:                                       ; preds = %then4764.i
  %z4784.i = zext i32 %ld4767.i to i64
  %z4781.i = zext i32 %vid877.i.3 to i64
  store i64 %component_id_id877.i.3, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 12, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 111, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z4781.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z4784.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend4805.i

ifend4805.i:                                      ; preds = %then4764.i, %then4794.i
  %op4814.i2488 = or i32 %ld4767.i, %vid877.i.3
  store i32 %ld4767.i, ptr inttoptr (i64 1864693252973 to ptr), align 1
  store i32 %ld4767.i, ptr inttoptr (i64 1864693252998 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252997 to ptr), align 1
  br label %ifend4846.i

ifend4846.i:                                      ; preds = %ifend4756.i, %ifend4805.i
  %vid877.i.4 = phi i32 [ %op4814.i2488, %ifend4805.i ], [ %vid877.i.3, %ifend4756.i ]
  %component_id_id877.i.4 = phi i64 [ 12, %ifend4805.i ], [ %component_id_id877.i.3, %ifend4756.i ]
  %ld4848.i = load i8, ptr inttoptr (i64 1864693252670 to ptr), align 2
  %111 = and i8 %ld4848.i, 7
  store i8 %111, ptr inttoptr (i64 1864693252920 to ptr), align 8
  store i8 %111, ptr inttoptr (i64 1864693252921 to ptr), align 1
  %ld4869.i = load i8, ptr inttoptr (i64 1864693252920 to ptr), align 8
  %112 = and i8 %ld4869.i, 7
  %ld4873.i = load i8, ptr inttoptr (i64 1864693252494 to ptr), align 2
  %op4878.i2489 = and i8 %112, %ld4873.i
  %t4881.i = zext nneg i8 %op4878.i2489 to i32
  store i32 %t4881.i, ptr inttoptr (i64 1864693252922 to ptr), align 2
  store i32 %t4881.i, ptr inttoptr (i64 1864693252926 to ptr), align 2
  %ld4897.i = load i8, ptr inttoptr (i64 1864693252922 to ptr), align 2
  %113 = and i8 %ld4897.i, 1
  store i8 %113, ptr inttoptr (i64 1864693252930 to ptr), align 2
  store i8 %113, ptr inttoptr (i64 1864693252931 to ptr), align 1
  %shr4926.i = lshr i8 %ld4897.i, 1
  %op4929.i = and i8 %shr4926.i, 1
  store i8 %op4929.i, ptr inttoptr (i64 1864693252932 to ptr), align 4
  store i8 %op4929.i, ptr inttoptr (i64 1864693252933 to ptr), align 1
  %shr4951.i = lshr i8 %ld4897.i, 2
  %op4954.i = and i8 %shr4951.i, 1
  store i8 %op4954.i, ptr inttoptr (i64 1864693252934 to ptr), align 2
  store i8 %op4954.i, ptr inttoptr (i64 1864693252935 to ptr), align 1
  %114 = lshr i8 %ld4897.i, 3
  %115 = and i8 %114, 1
  store i8 %115, ptr inttoptr (i64 1864693253254 to ptr), align 2
  %ld4991.i = load i8, ptr inttoptr (i64 1864693252930 to ptr), align 2
  %ld4995.i = load i8, ptr inttoptr (i64 1864693252932 to ptr), align 4
  %116 = or i8 %ld4995.i, %ld4991.i
  %ld5003.i = load i8, ptr inttoptr (i64 1864693252934 to ptr), align 2
  %op5000.i24902492 = or i8 %116, %ld5003.i
  %op5008.i2491 = and i8 %op5000.i24902492, 1
  store i8 %op5008.i2491, ptr inttoptr (i64 1864693252936 to ptr), align 8
  store i8 %op5008.i2491, ptr inttoptr (i64 1864693252937 to ptr), align 1
  %ld5027.i = load i8, ptr inttoptr (i64 1864693252936 to ptr), align 8
  %117 = and i8 %ld5027.i, 1
  %118 = xor i8 %117, 1
  store i8 %118, ptr inttoptr (i64 1864693252938 to ptr), align 2
  store i8 %118, ptr inttoptr (i64 1864693252939 to ptr), align 1
  %ld5050.i = load i8, ptr inttoptr (i64 1864693252496 to ptr), align 16
  %119 = and i8 %ld5050.i, 1
  %cmp5056.i = icmp eq i8 %119, 0
  %.val = load i8, ptr inttoptr (i64 1864693252936 to ptr), align 8
  %.val2648 = load i8, ptr inttoptr (i64 1864693252938 to ptr), align 2
  %cnd5072.i.in.in = select i1 %cmp5056.i, i8 %.val, i8 %.val2648
  %cnd5072.i.in = and i8 %cnd5072.i.in.in, 1
  store i8 %cnd5072.i.in, ptr inttoptr (i64 1864693252940 to ptr), align 4
  store i8 %cnd5072.i.in, ptr inttoptr (i64 1864693252941 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252943 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252942 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252944 to ptr), align 16
  %ld5100.i = load i8, ptr inttoptr (i64 1864693252516 to ptr), align 4
  %120 = and i8 %ld5100.i, 1
  %cmp5103.i.not = icmp eq i8 %120, 0
  br i1 %cmp5103.i.not, label %ifend5188.i, label %ifend5147.i

ifend5147.i:                                      ; preds = %ifend4846.i
  %ld5109.i = load i8, ptr inttoptr (i64 1864693252940 to ptr), align 4
  %121 = and i8 %ld5109.i, 1
  store i8 %121, ptr inttoptr (i64 1864693252943 to ptr), align 1
  store i8 %121, ptr inttoptr (i64 1864693252945 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252942 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252944 to ptr), align 16
  br label %ifend5188.i

ifend5188.i:                                      ; preds = %ifend4846.i, %ifend5147.i
  %ld5190.i = load i8, ptr inttoptr (i64 1864693252943 to ptr), align 1
  %122 = and i8 %ld5190.i, 1
  store i8 %122, ptr inttoptr (i64 1864693252946 to ptr), align 2
  store i8 %122, ptr inttoptr (i64 1864693252947 to ptr), align 1
  %ld5210.i = load i8, ptr inttoptr (i64 1864693252946 to ptr), align 2
  %123 = and i8 %ld5210.i, 1
  %cmp5216.i = icmp eq i8 %123, 0
  %.2556 = select i1 %cmp5216.i, ptr inttoptr (i64 1864693252372 to ptr), ptr inttoptr (i64 1864693252622 to ptr)
  %cnd5232.i.in = load i32, ptr %.2556, align 2
  store i32 %cnd5232.i.in, ptr inttoptr (i64 1864693252948 to ptr), align 4
  store i32 %cnd5232.i.in, ptr inttoptr (i64 1864693252952 to ptr), align 8
  %ld5250.i = load i32, ptr inttoptr (i64 1864693253027 to ptr), align 1
  store i32 %ld5250.i, ptr inttoptr (i64 1864693252964 to ptr), align 4
  store i32 %ld5250.i, ptr inttoptr (i64 1864693252968 to ptr), align 8
  %ld5270.i = load i8, ptr inttoptr (i64 1864693252550 to ptr), align 2
  %124 = and i8 %ld5270.i, 1
  %cmp5273.i.not = icmp eq i8 %124, 0
  br i1 %cmp5273.i.not, label %ifend5358.i, label %then5276.i

then5276.i:                                       ; preds = %ifend5188.i
  %ld5279.i = load i32, ptr inttoptr (i64 1864693252964 to ptr), align 4
  %cmp5287.i.not = icmp eq i64 %component_id_id877.i.4, 0
  %cmp5300.i.not = icmp eq i32 %vid877.i.4, %ld5279.i
  %or.cond2557 = select i1 %cmp5287.i.not, i1 true, i1 %cmp5300.i.not
  br i1 %or.cond2557, label %ifend5317.i, label %then5306.i

then5306.i:                                       ; preds = %then5276.i
  %z5296.i = zext i32 %ld5279.i to i64
  %z5293.i = zext i32 %vid877.i.4 to i64
  store i64 %component_id_id877.i.4, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 18, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 111, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z5293.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z5296.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend5317.i

ifend5317.i:                                      ; preds = %then5276.i, %then5306.i
  store i32 %ld5279.i, ptr inttoptr (i64 1864693252973 to ptr), align 1
  store i32 %ld5279.i, ptr inttoptr (i64 1864693252993 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252992 to ptr), align 128
  br label %ifend5358.i

ifend5358.i:                                      ; preds = %ifend5188.i, %ifend5317.i
  %ld5360.i = load i8, ptr inttoptr (i64 1864693252518 to ptr), align 2
  %125 = and i8 %ld5360.i, 1
  %cmp5366.i = icmp eq i8 %125, 0
  %.2558 = select i1 %cmp5366.i, ptr inttoptr (i64 1864693252973 to ptr), ptr inttoptr (i64 1864693252635 to ptr)
  %cnd5382.i.in = load i32, ptr %.2558, align 1
  store i32 %cnd5382.i.in, ptr inttoptr (i64 1864693253007 to ptr), align 1
  store i32 %cnd5382.i.in, ptr inttoptr (i64 1864693253011 to ptr), align 1
  %ld5400.i = load i8, ptr inttoptr (i64 1864693252506 to ptr), align 2
  %126 = and i8 %ld5400.i, 1
  %cmp5406.i = icmp eq i8 %126, 0
  br i1 %cmp5406.i, label %t_then5409.i, label %mode_refresh.exit

t_then5409.i:                                     ; preds = %ifend5358.i
  %ld5413.i = load i32, ptr inttoptr (i64 1864693253007 to ptr), align 1
  br label %mode_refresh.exit

mode_refresh.exit:                                ; preds = %ifend5358.i, %t_then5409.i
  %cnd5417.i = phi i32 [ %ld5413.i, %t_then5409.i ], [ 0, %ifend5358.i ]
  store i32 %cnd5417.i, ptr inttoptr (i64 1864693253015 to ptr), align 1
  store i32 %cnd5417.i, ptr inttoptr (i64 1864693253019 to ptr), align 1
  %ld2.i972653 = load i64, ptr inttoptr (i64 1864638726152 to ptr), align 8
  %cmp2654 = icmp eq i64 %ld2.i972653, %g.last_command_id.1
  br i1 %cmp2654, label %body21, label %ifend

body21:                                           ; preds = %mode_refresh.exit, %body21
  call void @Sleep(i32 1)
  %ld2.i97 = load i64, ptr inttoptr (i64 1864638726152 to ptr), align 8
  %cmp = icmp eq i64 %ld2.i97, %g.last_command_id.1
  br i1 %cmp, label %body21, label %ifend

ifend:                                            ; preds = %body21, %mode_refresh.exit
  %ld2.i97.lcssa = phi i64 [ %ld2.i972653, %mode_refresh.exit ], [ %ld2.i97, %body21 ]
  store i64 %ld2.i97.lcssa, ptr inttoptr (i64 1864638791704 to ptr), align 8
  %ld2.i83 = load i64, ptr inttoptr (i64 1864638726144 to ptr), align 65536
  switch i64 %ld2.i83, label %loop17 [
    i64 0, label %case
    i64 3, label %case51
    i64 2, label %vector.body
  ]

vector.body:                                      ; preds = %ifend, %vector.body
  %index = phi i64 [ %index.next.1, %vector.body ], [ 0, %ifend ]
  %127 = shl nuw nsw i64 %index, 3
  %128 = getelementptr i8, ptr inttoptr (i64 1864638857216 to ptr), i64 %127
  %129 = getelementptr i8, ptr inttoptr (i64 1864642920448 to ptr), i64 %127
  %130 = getelementptr i8, ptr %129, i64 16
  %wide.load = load <2 x i64>, ptr %129, align 64
  %wide.load2694 = load <2 x i64>, ptr %130, align 16
  %131 = getelementptr i8, ptr %128, i64 16
  store <2 x i64> %wide.load, ptr %128, align 64
  store <2 x i64> %wide.load2694, ptr %131, align 16
  %index.next = shl i64 %index, 3
  %132 = or disjoint i64 %index.next, 32
  %133 = getelementptr i8, ptr inttoptr (i64 1864638857216 to ptr), i64 %132
  %134 = getelementptr i8, ptr inttoptr (i64 1864642920448 to ptr), i64 %132
  %135 = getelementptr i8, ptr %134, i64 16
  %wide.load.1 = load <2 x i64>, ptr %134, align 32
  %wide.load2694.1 = load <2 x i64>, ptr %135, align 16
  %136 = getelementptr i8, ptr %133, i64 16
  store <2 x i64> %wide.load.1, ptr %133, align 32
  store <2 x i64> %wide.load2694.1, ptr %136, align 16
  %index.next.1 = add nuw nsw i64 %index, 8
  %137 = icmp eq i64 %index.next.1, 1024
  br i1 %137, label %loop.loopexit, label %vector.body, !llvm.loop !0

case:                                             ; preds = %ifend
  %ld2.i208 = load i64, ptr inttoptr (i64 1864638791688 to ptr), align 8
  store i64 1, ptr inttoptr (i64 1864638791792 to ptr), align 16
  %ld2.i2922.i = load i64, ptr inttoptr (i64 1864638791696 to ptr), align 16
  switch i64 %ld2.i2922.i, label %next9.i [
    i64 1, label %mode_run.exit
    i64 2, label %rhs.i639
  ]

rhs.i639:                                         ; preds = %case
  %op.i641 = add i64 %g.cycle.0.ph, 1
  %cmp4.i = icmp sgt i64 %op.i641, -1
  br i1 %cmp4.i, label %mode_run.exit, label %next9.i

next9.i:                                          ; preds = %case, %rhs.i639
  %ld2.i2908.i = load i64, ptr inttoptr (i64 1864638791720 to ptr), align 8
  %cmp12.i.not = icmp eq i64 %ld2.i2908.i, 0
  br i1 %cmp12.i.not, label %loop.i263.preheader, label %mode_run.exit

loop.i263.preheader:                              ; preds = %next9.i
  %ld2.i2885.i2670 = load i64, ptr inttoptr (i64 1864638726152 to ptr), align 8
  %cmp22.i2671 = icmp eq i64 %ld2.i2885.i2670, %ld2.i97.lcssa
  %cmp36.i2672 = icmp sgt i64 %ld2.i208, %g.cycle.0.ph
  %or.cond25592673 = select i1 %cmp22.i2671, i1 %cmp36.i2672, i1 false
  br i1 %or.cond25592673, label %body.i265, label %mode_run.exit

loop.i263.loopexit:                               ; preds = %mode_refresh.exit.i, %rhs2852.i, %ifend2839.i
  %ld2.i2885.i = load i64, ptr inttoptr (i64 1864638726152 to ptr), align 8
  %cmp22.i = icmp eq i64 %ld2.i2885.i, %ld2.i97.lcssa
  %cmp36.i = icmp sgt i64 %ld2.i208, %g.cycle.2.lcssa
  %or.cond2559 = select i1 %cmp22.i, i1 %cmp36.i, i1 false
  br i1 %or.cond2559, label %body.i265, label %mode_run.exit

body.i265:                                        ; preds = %loop.i263.preheader, %loop.i263.loopexit
  %g.cycle.12683 = phi i64 [ %g.cycle.2.lcssa, %loop.i263.loopexit ], [ %g.cycle.0.ph, %loop.i263.preheader ]
  %g.time_component_last.12682 = phi i64 [ %g.time_component_last.2.lcssa, %loop.i263.loopexit ], [ %g.time_component_last.0.ph, %loop.i263.preheader ]
  %speed.i.02681 = phi i64 [ %speed.i.1, %loop.i263.loopexit ], [ 1, %loop.i263.preheader ]
  %last_target_speed.i.02680 = phi i64 [ %last_target_speed.i.1, %loop.i263.loopexit ], [ 0, %loop.i263.preheader ]
  %nanos_per_cycle.i.02678 = phi i64 [ %qz2826.i, %loop.i263.loopexit ], [ 0, %loop.i263.preheader ]
  %burst_cycles.i.02677 = phi i64 [ %burst_cycles.i.1, %loop.i263.loopexit ], [ 1, %loop.i263.preheader ]
  %last_time.i.02676 = phi i64 [ %op3.i660, %loop.i263.loopexit ], [ 0, %loop.i263.preheader ]
  %orig_start_cycle.i.02675 = phi i64 [ %orig_start_cycle.i.1, %loop.i263.loopexit ], [ %g.cycle.0.ph, %loop.i263.preheader ]
  %original_start_time.i.02674 = phi i64 [ %original_start_time.i.1, %loop.i263.loopexit ], [ 0, %loop.i263.preheader ]
  %ld2.i2878.i = load i64, ptr inttoptr (i64 1864638726160 to ptr), align 16
  %mmv.i = call i64 @llvm.smax.i64(i64 %ld2.i2878.i, i64 1)
  %cmp46.i.not = icmp eq i64 %mmv.i, %last_target_speed.i.02680
  br i1 %cmp46.i.not, label %ifend56.i, label %then49.i

then49.i:                                         ; preds = %body.i265
  call void @llvm.lifetime.start.p0(ptr nonnull %ft.i)
  call void @GetSystemTimePreciseAsFileTime(ptr nonnull %ft.i)
  %ld.i643 = load i64, ptr %ft.i, align 8
  %138 = mul i64 %ld.i643, 100
  %op3.i = add i64 %138, 6802270473709551616
  call void @llvm.lifetime.end.p0(ptr nonnull %ft.i)
  %ld2.i2871.i = load i64, ptr inttoptr (i64 1864638726160 to ptr), align 16
  %mmv54.i = call i64 @llvm.umin.i64(i64 %ld2.i2871.i, i64 10000000000000)
  br label %ifend56.i

ifend56.i:                                        ; preds = %body.i265, %then49.i
  %original_start_time.i.1 = phi i64 [ %op3.i, %then49.i ], [ %original_start_time.i.02674, %body.i265 ]
  %orig_start_cycle.i.1 = phi i64 [ %g.cycle.12683, %then49.i ], [ %orig_start_cycle.i.02675, %body.i265 ]
  %last_time.i.1 = phi i64 [ %op3.i, %then49.i ], [ %last_time.i.02676, %body.i265 ]
  %last_target_speed.i.1 = phi i64 [ %mmv.i, %then49.i ], [ %last_target_speed.i.02680, %body.i265 ]
  %speed.i.1 = phi i64 [ %mmv54.i, %then49.i ], [ %speed.i.02681, %body.i265 ]
  %op60.i = add i64 %g.cycle.12683, %burst_cycles.i.02677
  %mmv64.i = call i64 @llvm.smin.i64(i64 %ld2.i208, i64 %op60.i)
  %ld65.i268 = load i32, ptr inttoptr (i64 1864693253023 to ptr), align 1
  %ld70.i = load i32, ptr inttoptr (i64 1864693253245 to ptr), align 1
  %cmp80.i2655 = icmp slt i64 %g.cycle.12683, %mmv64.i, !annotation !3
  br i1 %cmp80.i2655, label %body76.i, label %exit77.i, !annotation !3

body76.i:                                         ; preds = %ifend56.i, %ifend2593.i
  %g.cycle.22659 = phi i64 [ %op2804.i, %ifend2593.i ], [ %g.cycle.12683, %ifend56.i ]
  %g.time_component_last.22658 = phi i64 [ %mmv147.i, %ifend2593.i ], [ %g.time_component_last.12682, %ifend56.i ]
  %__stv_1149.i.02657 = phi i32 [ %vid847.i212.0, %ifend2593.i ], [ %ld70.i, %ifend56.i ]
  %__stv_927.i.02656 = phi i32 [ %spec.select2562, %ifend2593.i ], [ %ld65.i268, %ifend56.i ]
  %z109.i = zext i32 %__stv_1149.i.02657 to i64, !annotation !3
  %op123.i = add i32 %__stv_1149.i.02657, 4
  %op142.i = sub i64 %g.cycle.22659, %g.cycle.12683, !annotation !3
  %op144.i = mul i64 %op142.i, %nanos_per_cycle.i.02678, !annotation !3
  %op145.i = add i64 %op144.i, %last_time.i.1, !annotation !3
  %mmv147.i = call i64 @llvm.umax.i64(i64 %g.time_component_last.22658, i64 %op145.i), !annotation !3
  %shr150.i = lshr i64 %mmv147.i, 32, !annotation !3
  %t155.i = trunc nuw i64 %shr150.i to i32, !annotation !3
  %cmp174.i = icmp ult i32 %__stv_1149.i.02657, -65536, !annotation !3
  br i1 %cmp174.i, label %t_then.i633, label %t_else.i626, !annotation !3

exit77.i:                                         ; preds = %ifend2593.i, %ifend56.i
  %__stv_927.i.0.lcssa = phi i32 [ %ld65.i268, %ifend56.i ], [ %spec.select2562, %ifend2593.i ]
  %__stv_1149.i.0.lcssa = phi i32 [ %ld70.i, %ifend56.i ], [ %vid847.i212.0, %ifend2593.i ]
  %g.time_component_last.2.lcssa = phi i64 [ %g.time_component_last.12682, %ifend56.i ], [ %mmv147.i, %ifend2593.i ]
  %g.cycle.2.lcssa = phi i64 [ %g.cycle.12683, %ifend56.i ], [ %mmv64.i, %ifend2593.i ]
  store i32 %__stv_927.i.0.lcssa, ptr inttoptr (i64 1864693253023 to ptr), align 1
  store i32 %__stv_1149.i.0.lcssa, ptr inttoptr (i64 1864693253245 to ptr), align 1
  store i64 %g.cycle.2.lcssa, ptr inttoptr (i64 1864638791680 to ptr), align 131072
  call void @llvm.lifetime.start.p0(ptr nonnull %ft.i655)
  call void @GetSystemTimePreciseAsFileTime(ptr nonnull %ft.i655)
  %ld.i656 = load i64, ptr %ft.i655, align 8
  %139 = mul i64 %ld.i656, 100
  %op3.i660 = add i64 %139, 6802270473709551616
  call void @llvm.lifetime.end.p0(ptr nonnull %ft.i655)
  %op2820.i = sub i64 %op3.i660, %last_time.i.1
  %bz2823.i = icmp eq i64 %burst_cycles.i.02677, 0
  %sb2824.i = call i64 @llvm.umax.i64(i64 %burst_cycles.i.02677, i64 1)
  %q2825.i = udiv i64 %op2820.i, %sb2824.i
  %qz2826.i = select i1 %bz2823.i, i64 0, i64 %q2825.i
  %cmp2830.i = icmp ugt i64 %op2820.i, 33000000
  br i1 %cmp2830.i, label %then2833.i, label %next2834.i

t_then.i633:                                      ; preds = %body76.i
  %op169.i = and i64 %z109.i, 33554431, !annotation !3
  %pa.i634 = sub nuw nsw i64 1871073511420, %op169.i, !annotation !3
  %p178.i = inttoptr i64 %pa.i634 to ptr, !annotation !3
  %ld179.i = load i32, ptr %p178.i, align 1, !annotation !3
  br label %ifend223.i, !annotation !3

t_else.i626:                                      ; preds = %body76.i
  %140 = call i64 @tc_mods_mmio_read(i64 1871039956992, i64 33554432, i64 %z109.i), !annotation !3
  %141 = trunc i64 %140 to i32, !annotation !3
  br label %ifend223.i, !annotation !3

ifend223.i:                                       ; preds = %t_then.i633, %t_else.i626
  %cnd.i628 = phi i32 [ %ld179.i, %t_then.i633 ], [ %141, %t_else.i626 ]
  %z231.i = zext i32 %cnd.i628 to i64, !annotation !3
  %shr243.i = lshr i64 %z231.i, 24, !annotation !3
  %z304.i = lshr i64 %z231.i, 27, !annotation !3
  %shr313.i = and i64 %z304.i, 1, !annotation !3
  %cmp326.i.not = icmp eq i64 %shr313.i, 0, !annotation !3
  %m335.i304 = and i64 %shr243.i, 7
  %cnd339.i = select i1 %cmp326.i.not, i64 %m335.i304, i64 8
  %cmp341.i = icmp eq i64 %cnd339.i, 0, !annotation !3
  %cmp347.i = icmp eq i64 %cnd339.i, 1, !annotation !3
  %cmp353.i = icmp eq i64 %cnd339.i, 2, !annotation !3
  %cmp359.i = icmp eq i64 %cnd339.i, 3, !annotation !3
  %cmp365.i = icmp eq i64 %cnd339.i, 4, !annotation !3
  %cmp371.i = icmp eq i64 %cnd339.i, 5, !annotation !3
  %cmp377.i = icmp eq i64 %cnd339.i, 6, !annotation !3
  %cmp383.i = icmp eq i64 %cnd339.i, 7, !annotation !3
  %spec.select2651 = select i1 %cmp326.i.not, i64 8, i64 %m335.i304
  %cmp483.i = icmp eq i64 %spec.select2651, 0, !annotation !3
  %cmp489.i = icmp eq i64 %spec.select2651, 1, !annotation !3
  %cmp501.i = icmp eq i64 %spec.select2651, 3, !annotation !3
  %shr583.i = lshr i64 %z231.i, 29, !annotation !3
  %t587.i = and i64 %shr583.i, 3
  %cmp597.i.not = icmp eq i64 %t587.i, 0, !annotation !3
  %cmp605.i346 = icmp eq i64 %t587.i, 1, !annotation !3
  %cmp613.i = icmp eq i64 %t587.i, 2, !annotation !3
  %cmp621.i.not = icmp eq i64 %t587.i, 3, !annotation !3
  %cnd654.i = select i1 %cmp621.i.not, i64 %m335.i304, i64 8
  %cnd731.i = select i1 %cmp597.i.not, i64 %m335.i304, i64 8
  %cmp745.i = icmp eq i64 %cnd731.i, 2, !annotation !3
  %cmp751.i = icmp ne i64 %cnd731.i, 3, !annotation !3
  %cmp757.i = icmp eq i64 %cnd731.i, 4, !annotation !3
  %cmp763.i = icmp eq i64 %cnd731.i, 5, !annotation !3
  %cmp769.i = icmp eq i64 %cnd731.i, 6, !annotation !3
  %cmp775.i = icmp eq i64 %cnd731.i, 7, !annotation !3
  %spec.select = select i1 %cmp775.i, i32 %__stv_1149.i.02657, i32 0
  %142 = trunc i64 %mmv147.i to i32, !annotation !3
  %vid877.i237.1 = select i1 %cmp763.i, i32 %142, i32 %spec.select
  %ld866.i = load i16, ptr inttoptr (i64 1864705642544 to ptr), align 16, !annotation !3
  %143 = and i16 %ld866.i, 4095, !annotation !3
  %ld875.i = load i16, ptr inttoptr (i64 1864705642546 to ptr), align 2, !annotation !3
  %144 = and i16 %ld875.i, 4095, !annotation !3
  %cmp891.i.not = icmp eq i16 %143, %144, !annotation !3
  %brmerge = or i1 %cmp891.i.not, %cmp751.i
  br i1 %brmerge, label %ifend957.i, label %then911.i, !annotation !3

then911.i:                                        ; preds = %ifend223.i
  %z884.i = zext nneg i16 %143 to i64, !annotation !3
  %pa916.i = add nuw nsw i64 %z884.i, 1864705638448, !annotation !3
  %p917.i = inttoptr i64 %pa916.i to ptr, !annotation !3
  %ld918.i = load i16, ptr %p917.i, align 1, !annotation !3
  %145 = lshr i16 %ld918.i, 8, !annotation !3
  %op952.i = add nuw nsw i16 %143, 8
  store i16 %op952.i, ptr inttoptr (i64 1864705642544 to ptr), align 16, !annotation !3
  %146 = shl i16 %ld918.i, 8, !annotation !3
  %147 = and i16 %146, 256, !annotation !3
  %148 = or disjoint i16 %147, %145, !annotation !3
  %149 = zext nneg i16 %148 to i32
  br label %ifend957.i, !annotation !3

ifend957.i:                                       ; preds = %ifend223.i, %then911.i
  %vid460.i.0 = phi i32 [ %149, %then911.i ], [ %vid877.i237.1, %ifend223.i ]
  %spec.select2560 = select i1 %cmp751.i, i32 %vid877.i237.1, i32 %vid460.i.0
  %150 = lshr i64 %z231.i, 6, !annotation !3
  %t1113.i = and i64 %150, 60
  %pa1121.i = sub nuw nsw i64 1864569391164, %t1113.i, !annotation !3
  %p1122.i = inttoptr i64 %pa1121.i to ptr, !annotation !3
  %ld1123.i = load i32, ptr %p1122.i, align 4, !annotation !3
  %151 = and i64 %z231.i, 268435456, !annotation !3
  %cmp1169.i = icmp eq i64 %151, 0, !annotation !3
  %152 = and i32 %cnd.i628, 65535, !annotation !3
  %cnd1184.i.v = select i1 %cmp1169.i, i32 %ld1123.i, i32 %152
  %z1188.i = zext i32 %cnd1184.i.v to i64, !annotation !3
  switch i64 %cnd654.i, label %ifend1532.i [
    i64 3, label %then1230.i
    i64 2, label %then1296.i
    i64 1, label %then1362.i
    i64 0, label %then1413.i
  ]

then1230.i:                                       ; preds = %ifend957.i
  %cmp1241.i = icmp ult i32 %cnd1184.i.v, -65536, !annotation !3
  br i1 %cmp1241.i, label %t_then1244.i, label %t_else1245.i, !annotation !3

t_then1244.i:                                     ; preds = %then1230.i
  %op1236.i = and i64 %z1188.i, 33554431, !annotation !3
  %pa1248.i = sub nuw nsw i64 1871006271484, %op1236.i, !annotation !3
  %p1249.i = inttoptr i64 %pa1248.i to ptr, !annotation !3
  %ld1250.i = load i32, ptr %p1249.i, align 1, !annotation !3
  br label %ifend1532.i, !annotation !3

t_else1245.i:                                     ; preds = %then1230.i
  %153 = call i64 @tc_mods_mmio_read(i64 1870972717056, i64 33554432, i64 %z1188.i), !annotation !3
  %154 = trunc i64 %153 to i32, !annotation !3
  br label %ifend1532.i, !annotation !3

then1296.i:                                       ; preds = %ifend957.i
  %cmp1307.i = icmp ult i32 %cnd1184.i.v, -65536, !annotation !3
  br i1 %cmp1307.i, label %t_then1310.i, label %t_else1311.i, !annotation !3

t_then1310.i:                                     ; preds = %then1296.i
  %op1302.i = and i64 %z1188.i, 33554431, !annotation !3
  %pa1314.i = sub nuw nsw i64 1871073511420, %op1302.i, !annotation !3
  %p1315.i = inttoptr i64 %pa1314.i to ptr, !annotation !3
  %ld1316.i = load i32, ptr %p1315.i, align 1, !annotation !3
  br label %ifend1532.i, !annotation !3

t_else1311.i:                                     ; preds = %then1296.i
  %155 = call i64 @tc_mods_mmio_read(i64 1871039956992, i64 33554432, i64 %z1188.i), !annotation !3
  %156 = trunc i64 %155 to i32, !annotation !3
  br label %ifend1532.i, !annotation !3

then1362.i:                                       ; preds = %ifend957.i
  %op1368.i = and i64 %z1188.i, 33554431, !annotation !3
  %pa1370.i = sub nuw nsw i64 1871073511422, %op1368.i, !annotation !3
  %p1371.i = inttoptr i64 %pa1370.i to ptr, !annotation !3
  %ld1372.i = load i16, ptr %p1371.i, align 1, !annotation !3
  %157 = zext i16 %ld1372.i to i32, !annotation !3
  br label %ifend1532.i, !annotation !3

then1413.i:                                       ; preds = %ifend957.i
  %op1419.i = and i64 %z1188.i, 33554431, !annotation !3
  %pa1421.i = sub nuw nsw i64 1871073511423, %op1419.i, !annotation !3
  %p1422.i = inttoptr i64 %pa1421.i to ptr, !annotation !3
  %ld1423.i = load i8, ptr %p1422.i, align 1, !annotation !3
  %158 = zext i8 %ld1423.i to i32, !annotation !3
  br label %ifend1532.i, !annotation !3

ifend1532.i:                                      ; preds = %t_then1310.i, %t_else1311.i, %ifend957.i, %t_else1245.i, %t_then1244.i, %then1362.i, %then1413.i
  %vid539.i230.3 = phi i32 [ %158, %then1413.i ], [ 0, %ifend957.i ], [ %157, %then1362.i ], [ %ld1250.i, %t_then1244.i ], [ %154, %t_else1245.i ], [ %ld1316.i, %t_then1310.i ], [ %156, %t_else1311.i ]
  %159 = lshr i64 %z231.i, 14, !annotation !3
  %t1484.i = and i64 %159, 60
  %pa1492.i = sub nuw nsw i64 1864569391164, %t1484.i, !annotation !3
  %p1493.i = inttoptr i64 %pa1492.i to ptr, !annotation !3
  %ld1494.i = load i32, ptr %p1493.i, align 4, !annotation !3
  %z1534.i = zext i32 %ld1494.i to i64, !annotation !3
  switch i64 %spec.select2651, label %ifend1741.i [
    i64 2, label %ifend1649.i.thread
    i64 5, label %then1657.i
    i64 4, label %then1702.i
  ]

ifend1649.i.thread:                               ; preds = %ifend1532.i
  %cmp1568.i = icmp ult i32 %ld1494.i, %cnd1184.i.v, !annotation !3
  %cmp1585.i = icmp slt i32 %ld1494.i, %cnd1184.i.v, !annotation !3
  %cmp1598.i = icmp eq i32 %ld1494.i, %cnd1184.i.v, !annotation !3
  %z1604.i544 = zext i1 %cmp1598.i to i32
  %shl1615.i = select i1 %cmp1568.i, i32 2, i32 0
  %op1619.i = or disjoint i32 %shl1615.i, %z1604.i544
  %shl1629.i = select i1 %cmp1585.i, i32 4, i32 0
  %op1633.i = or disjoint i32 %op1619.i, %shl1629.i
  br label %ifend1741.i

then1657.i:                                       ; preds = %ifend1532.i
  %bz.i525 = icmp eq i32 %cnd1184.i.v, 0, !annotation !3
  %narrow2533 = call i32 @llvm.umax.i32(i32 %cnd1184.i.v, i32 1), !annotation !3
  %160 = urem i32 %ld1494.i, %narrow2533, !annotation !3
  %rz.i528.v = select i1 %bz.i525, i32 %ld1494.i, i32 %160, !annotation !3
  br label %ifend1741.i, !annotation !3

then1702.i:                                       ; preds = %ifend1532.i
  %bz1724.i = icmp eq i32 %cnd1184.i.v, 0, !annotation !3
  %narrow2534 = call i32 @llvm.umax.i32(i32 %cnd1184.i.v, i32 1), !annotation !3
  %161 = udiv i32 %ld1494.i, %narrow2534, !annotation !3
  %narrow2535 = select i1 %bz1724.i, i32 0, i32 %161, !annotation !3
  br label %ifend1741.i, !annotation !3

ifend1741.i:                                      ; preds = %ifend1532.i, %then1657.i, %ifend1649.i.thread, %then1702.i
  %vid750.i226.2 = phi i32 [ %narrow2535, %then1702.i ], [ 0, %ifend1532.i ], [ %op1633.i, %ifend1649.i.thread ], [ %rz.i528.v, %then1657.i ]
  %op1750.i = mul i32 %ld1494.i, %cnd1184.i.v
  %spec.select2561 = select i1 %cmp501.i, i32 %op1750.i, i32 %vid750.i226.2
  %m1789.i = and i32 %cnd1184.i.v, 31
  %asr.i518 = ashr i32 %ld1494.i, %m1789.i
  %vid750.i226.4 = select i1 %cmp489.i, i32 %asr.i518, i32 %spec.select2561
  %shr1813.i = lshr i32 %ld1494.i, %m1789.i
  %vid750.i226.5 = select i1 %cmp483.i, i32 %shr1813.i, i32 %vid750.i226.4
  %shl1844.i = shl i32 %ld1494.i, %m1789.i
  %vid750.i226.6 = select i1 %cmp383.i, i32 %shl1844.i, i32 %vid750.i226.5
  %op1887.i.narrow = sub i32 %ld1494.i, %cnd1184.i.v, !annotation !3
  %vid750.i226.7 = select i1 %cmp371.i, i32 %op1887.i.narrow, i32 %vid750.i226.6
  %op1941.i = add i32 %ld1494.i, %cnd1184.i.v
  %vid750.i226.8 = select i1 %cmp365.i, i32 %op1941.i, i32 %vid750.i226.7
  %op1982.i = xor i32 %ld1494.i, %cnd1184.i.v
  %vid750.i226.9 = select i1 %cmp377.i, i32 %op1982.i, i32 %vid750.i226.8
  %162 = or i32 %ld1494.i, %cnd1184.i.v, !annotation !3
  %163 = xor i32 %162, -1, !annotation !3
  %vid750.i226.10 = select i1 %cmp359.i, i32 %163, i32 %vid750.i226.9
  %op2071.i = and i32 %ld1494.i, %cnd1184.i.v
  %bnot2073.i = xor i32 %op2071.i, -1
  %vid750.i226.11 = select i1 %cmp353.i, i32 %op2071.i, i32 %vid750.i226.10
  %vid750.i226.12 = select i1 %cmp347.i, i32 %162, i32 %vid750.i226.11
  %vid750.i226.13 = select i1 %cmp341.i, i32 %bnot2073.i, i32 %vid750.i226.12
  %op2194.i2538 = select i1 %cmp605.i346, i32 %vid750.i226.13, i32 0
  br i1 %cmp613.i, label %then2258.i, label %ifend2386.i, !annotation !3

then2258.i:                                       ; preds = %ifend1741.i
  %164 = and i32 %ld1494.i, 7
  %165 = zext nneg i32 %164 to i64
  %t2239.i = and i64 %shr243.i, %165
  %shr2281.i = lshr i64 %t2239.i, 2, !annotation !3
  %166 = and i64 %t2239.i, 3
  %167 = icmp ne i64 %166, 0
  %168 = zext i1 %167 to i64
  %op2303.i = or i64 %shr2281.i, %168, !annotation !3
  %169 = icmp eq i64 %op2303.i, %shr313.i, !annotation !3
  %170 = select i1 %169, i32 %op123.i, i32 %cnd1184.i.v, !annotation !3
  br label %ifend2386.i, !annotation !3

ifend2386.i:                                      ; preds = %ifend1741.i, %then2258.i
  %vid847.i212.0 = phi i32 [ %170, %then2258.i ], [ %op123.i, %ifend1741.i ]
  switch i64 %cnd654.i, label %ifend2570.i [
    i64 7, label %then2430.i
    i64 4, label %then2477.i
    i64 5, label %then2503.i
    i64 6, label %then2532.i
  ]

then2430.i:                                       ; preds = %ifend2386.i
  %cmp2436.i = icmp ult i32 %cnd1184.i.v, -65536, !annotation !3
  br i1 %cmp2436.i, label %then2439.i, label %next2440.i, !annotation !3

then2439.i:                                       ; preds = %then2430.i
  %op2445.i = and i64 %z1188.i, 33554431, !annotation !3
  %op2448.i = sub nsw i64 33554428, %op2445.i, !annotation !3
  %m2449.i = and i64 %op2448.i, 4294967295, !annotation !3
  %pa2450.i = add nuw nsw i64 %m2449.i, 1870972717056, !annotation !3
  %p2451.i = inttoptr i64 %pa2450.i to ptr, !annotation !3
  store i32 %ld1494.i, ptr %p2451.i, align 1, !annotation !3
  store i32 0, ptr inttoptr (i64 1870972717052 to ptr), align 4, !annotation !3
  br label %ifend2570.i, !annotation !3

next2440.i:                                       ; preds = %then2430.i
  call void @tc_mods_mmio_write(i64 1870972717056, i64 33554432, i64 %z1188.i, i64 %z1534.i), !annotation !3
  br label %ifend2570.i, !annotation !3

then2477.i:                                       ; preds = %ifend2386.i
  %op2483.i = and i64 %z1188.i, 33554431, !annotation !3
  %pa2488.i = sub nuw nsw i64 1871073511423, %op2483.i, !annotation !3
  %p2489.i = inttoptr i64 %pa2488.i to ptr, !annotation !3
  %t2495.i = trunc i32 %ld1494.i to i8, !annotation !3
  store i8 %t2495.i, ptr %p2489.i, align 1, !annotation !3
  br label %ifend2570.i

then2503.i:                                       ; preds = %ifend2386.i
  %op2509.i = and i64 %z1188.i, 33554431, !annotation !3
  %op2512.i = sub nsw i64 33554430, %op2509.i, !annotation !3
  %m2513.i = and i64 %op2512.i, 4294967295, !annotation !3
  %pa2514.i = add nuw nsw i64 %m2513.i, 1871039956992, !annotation !3
  %p2515.i = inttoptr i64 %pa2514.i to ptr, !annotation !3
  %t2521.i = trunc i32 %ld1494.i to i16, !annotation !3
  store i16 %t2521.i, ptr %p2515.i, align 1, !annotation !3
  store i16 0, ptr inttoptr (i64 1871039956990 to ptr), align 2, !annotation !3
  br label %ifend2570.i, !annotation !3

then2532.i:                                       ; preds = %ifend2386.i
  %cmp2538.i = icmp ult i32 %cnd1184.i.v, -65536, !annotation !3
  br i1 %cmp2538.i, label %then2541.i, label %next2542.i, !annotation !3

then2541.i:                                       ; preds = %then2532.i
  %op2547.i = and i64 %z1188.i, 33554431, !annotation !3
  %op2550.i = sub nsw i64 33554428, %op2547.i, !annotation !3
  %m2551.i = and i64 %op2550.i, 4294967295, !annotation !3
  %pa2552.i = add nuw nsw i64 %m2551.i, 1871039956992, !annotation !3
  %p2553.i = inttoptr i64 %pa2552.i to ptr, !annotation !3
  store i32 %ld1494.i, ptr %p2553.i, align 1, !annotation !3
  store i32 0, ptr inttoptr (i64 1871039956988 to ptr), align 4, !annotation !3
  br label %ifend2570.i, !annotation !3

next2542.i:                                       ; preds = %then2532.i
  call void @tc_mods_mmio_write(i64 1871039956992, i64 33554432, i64 %z1188.i, i64 %z1534.i), !annotation !3
  br label %ifend2570.i, !annotation !3

ifend2570.i:                                      ; preds = %then2503.i, %then2477.i, %next2440.i, %then2439.i, %ifend2386.i, %then2541.i, %next2542.i
  br i1 %cmp757.i, label %then2578.i, label %ifend2593.i, !annotation !3

then2578.i:                                       ; preds = %ifend2570.i
  %mmv2585.i = call i64 @llvm.umin.i64(i64 %z1534.i, i64 7), !annotation !3
  %op2586.i = shl nuw nsw i64 %mmv2585.i, 3
  %pa2587.i = add nuw nsw i64 %op2586.i, 1864693253032, !annotation !3
  %p2588.i = inttoptr i64 %pa2587.i to ptr, !annotation !3
  store i64 %z1188.i, ptr %p2588.i, align 8, !annotation !3
  br label %ifend2593.i, !annotation !3

ifend2593.i:                                      ; preds = %ifend2570.i, %then2578.i
  %spec.select2562 = select i1 %cmp763.i, i32 %t155.i, i32 %__stv_927.i.02656
  %op2639.i2540 = select i1 %cmp769.i, i32 %__stv_927.i.02656, i32 0
  %vid877.i237.4 = or i32 %spec.select2560, %op2639.i2540
  %vid877.i237.5 = or i32 %vid877.i237.4, %op2194.i2538
  %171 = lshr i64 %z231.i, 18, !annotation !3
  %t2684.i451 = and i64 %171, 60
  %cmp2689.i453.not = icmp eq i64 %t2684.i451, 0, !annotation !3
  %cnd2727.i.v = select i1 %cmp621.i.not, i32 %vid539.i230.3, i32 %vid877.i237.5
  %vid919.i.0 = select i1 %cmp2689.i453.not, i32 0, i32 %cnd2727.i.v
  %pa2748.i = sub nuw nsw i64 1864569391164, %t2684.i451, !annotation !3
  %p2749.i = inttoptr i64 %pa2748.i to ptr, !annotation !3
  store i32 %vid919.i.0, ptr %p2749.i, align 4, !annotation !3
  store i32 0, ptr inttoptr (i64 1864569391100 to ptr), align 4, !annotation !3
  %z2768.i442 = zext i1 %cmp745.i to i64, !annotation !3
  store i64 %z2768.i442, ptr inttoptr (i64 1864638857232 to ptr), align 16, !annotation !3
  %op2804.i = add i64 %g.cycle.22659, 1, !annotation !3
  %exitcond.not = icmp eq i64 %op2804.i, %mmv64.i
  br i1 %exitcond.not, label %exit77.i, label %body76.i, !annotation !3

then2833.i:                                       ; preds = %exit77.i
  %op2836.i = add i64 %burst_cycles.i.02677, -1
  %mmv2838.i = call i64 @llvm.smax.i64(i64 %op2836.i, i64 1)
  br label %ifend2839.i

next2834.i:                                       ; preds = %exit77.i
  %op2841.i = add i64 %burst_cycles.i.02677, 1
  br label %ifend2839.i

ifend2839.i:                                      ; preds = %next2834.i, %then2833.i
  %burst_cycles.i.1 = phi i64 [ %mmv2838.i, %then2833.i ], [ %op2841.i, %next2834.i ]
  %q.i678.pn.in2664 = sub i64 %op3.i660, %original_start_time.i.1
  %q.i678.pn2665 = udiv i64 %q.i678.pn.in2664, 1000000
  %q6.i682.pn.in2666 = mul i64 %q.i678.pn2665, %speed.i.1
  %q6.i682.pn2667 = udiv i64 %q6.i682.pn.in2666, 1000000
  %run_target_cycle.i.02668 = add i64 %q6.i682.pn2667, %orig_start_cycle.i.1
  %cmp2849.i2669 = icmp sgt i64 %g.cycle.2.lcssa, %run_target_cycle.i.02668
  br i1 %cmp2849.i2669, label %rhs2852.i.preheader, label %loop.i263.loopexit

rhs2852.i.preheader:                              ; preds = %ifend2839.i
  %invariant.op = sub i64 6802270473709551616, %original_start_time.i.1
  br label %rhs2852.i

body2845.i:                                       ; preds = %rhs2852.i
  call void @Sleep(i32 1)
  store i8 0, ptr inttoptr (i64 1864693252352 to ptr), align 256
  store i8 0, ptr inttoptr (i64 1864693252353 to ptr), align 1
  %ld.i2895.i = load i8, ptr inttoptr (i64 1864693252352 to ptr), align 256
  %172 = and i8 %ld.i2895.i, 1
  %173 = xor i8 %172, 1
  store i8 %173, ptr inttoptr (i64 1864693252354 to ptr), align 2
  store i8 %173, ptr inttoptr (i64 1864693252355 to ptr), align 1
  %ld21.i.i = load i32, ptr inttoptr (i64 1864693253249 to ptr), align 1
  store i32 %ld21.i.i, ptr inttoptr (i64 1864693252356 to ptr), align 4
  store i32 %ld21.i.i, ptr inttoptr (i64 1864693252360 to ptr), align 8
  store i32 4, ptr inttoptr (i64 1864693252364 to ptr), align 4
  store i32 4, ptr inttoptr (i64 1864693252368 to ptr), align 16
  %ld43.i.i = load i32, ptr inttoptr (i64 1864693252364 to ptr), align 4
  %ld49.i.i = load i32, ptr inttoptr (i64 1864693252356 to ptr), align 4
  %add.narrowed2493 = add i32 %ld49.i.i, %ld43.i.i
  %add.narrowed.overflow2494 = icmp ult i32 %add.narrowed2493, %ld43.i.i
  store i32 %add.narrowed2493, ptr inttoptr (i64 1864693252372 to ptr), align 4
  store i32 %add.narrowed2493, ptr inttoptr (i64 1864693252376 to ptr), align 8
  %t90.i.i = zext i1 %add.narrowed.overflow2494 to i8
  store i8 %t90.i.i, ptr inttoptr (i64 1864693253253 to ptr), align 1
  store i64 %g.time_component_last.2.lcssa, ptr inttoptr (i64 1864693252380 to ptr), align 4
  store i64 %g.time_component_last.2.lcssa, ptr inttoptr (i64 1864693252388 to ptr), align 4
  %ld97.i.i = load i64, ptr inttoptr (i64 1864693252380 to ptr), align 4
  %t100.i.i = trunc i64 %ld97.i.i to i32
  store i32 %t100.i.i, ptr inttoptr (i64 1864693252396 to ptr), align 4
  store i32 %t100.i.i, ptr inttoptr (i64 1864693252400 to ptr), align 16
  %ld116.i.i = load i64, ptr inttoptr (i64 1864693252380 to ptr), align 4
  %shr117.i.i = lshr i64 %ld116.i.i, 32
  %t122.i.i = trunc nuw i64 %shr117.i.i to i32
  store i32 %t122.i.i, ptr inttoptr (i64 1864693252404 to ptr), align 4
  store i32 %t122.i.i, ptr inttoptr (i64 1864693252408 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1864693252412 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252413 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693252415 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252414 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252419 to ptr), align 1
  %ld155.i.i = load i8, ptr inttoptr (i64 1864693252412 to ptr), align 4
  %174 = and i8 %ld155.i.i, 1
  %cmp.i.i.not = icmp eq i8 %174, 0
  br i1 %cmp.i.i.not, label %ifend232.i.i, label %ifend.i.i

ifend.i.i:                                        ; preds = %body2845.i
  %ld159.i.i = load i32, ptr inttoptr (i64 1864693253182 to ptr), align 2
  store i32 %ld159.i.i, ptr inttoptr (i64 1864693252415 to ptr), align 1
  store i32 %ld159.i.i, ptr inttoptr (i64 1864693252420 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252414 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252419 to ptr), align 1
  br label %ifend232.i.i

ifend232.i.i:                                     ; preds = %body2845.i, %ifend.i.i
  %ld234.i.i = load i32, ptr inttoptr (i64 1864693252415 to ptr), align 1
  store i32 %ld234.i.i, ptr inttoptr (i64 1864693252424 to ptr), align 8
  store i32 %ld234.i.i, ptr inttoptr (i64 1864693252428 to ptr), align 4
  %ld254.i.i = load i32, ptr inttoptr (i64 1864693252424 to ptr), align 8
  %t260.i.i = trunc i32 %ld254.i.i to i16
  store i16 %t260.i.i, ptr inttoptr (i64 1864693252432 to ptr), align 16
  store i16 %t260.i.i, ptr inttoptr (i64 1864693252434 to ptr), align 2
  %ld276.i.i = load i32, ptr inttoptr (i64 1864693252424 to ptr), align 8
  %175 = lshr i32 %ld276.i.i, 8
  %176 = trunc i32 %175 to i8
  %t284.i.i = and i8 %176, 15
  store i8 %t284.i.i, ptr inttoptr (i64 1864693252436 to ptr), align 4
  store i8 %t284.i.i, ptr inttoptr (i64 1864693252437 to ptr), align 1
  %ld300.i.i = load i8, ptr inttoptr (i64 1864693252436 to ptr), align 4
  %177 = shl i8 %ld300.i.i, 2
  %178 = and i8 %177, 60
  store i8 %178, ptr inttoptr (i64 1864693252438 to ptr), align 2
  store i8 %178, ptr inttoptr (i64 1864693252439 to ptr), align 1
  %ld323.i.i = load i32, ptr inttoptr (i64 1864693252424 to ptr), align 8
  %179 = lshr i32 %ld323.i.i, 24
  %180 = trunc nuw i32 %179 to i8
  %t331.i.i = and i8 %180, 15
  store i8 %t331.i.i, ptr inttoptr (i64 1864693252440 to ptr), align 8
  store i8 %t331.i.i, ptr inttoptr (i64 1864693252441 to ptr), align 1
  %ld347.i.i = load i8, ptr inttoptr (i64 1864693252440 to ptr), align 8
  %181 = and i8 %ld347.i.i, 15
  store i8 %181, ptr inttoptr (i64 1864693252442 to ptr), align 2
  store i8 %181, ptr inttoptr (i64 1864693252443 to ptr), align 1
  %ld367.i.i = load i8, ptr inttoptr (i64 1864693252442 to ptr), align 2
  %182 = and i8 %ld367.i.i, 15
  store i8 %182, ptr inttoptr (i64 1864693252444 to ptr), align 4
  store i8 %182, ptr inttoptr (i64 1864693252445 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252447 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252446 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252448 to ptr), align 32
  %ld397.i.i = load i8, ptr inttoptr (i64 1864693252354 to ptr), align 2
  %183 = and i8 %ld397.i.i, 1
  %cmp400.i.i.not = icmp eq i8 %183, 0
  br i1 %cmp400.i.i.not, label %ifend485.i.i, label %ifend444.i.i

ifend444.i.i:                                     ; preds = %ifend232.i.i
  %ld406.i.i = load i8, ptr inttoptr (i64 1864693252444 to ptr), align 4
  %184 = and i8 %ld406.i.i, 15
  store i8 %184, ptr inttoptr (i64 1864693252447 to ptr), align 1
  store i8 %184, ptr inttoptr (i64 1864693252449 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252446 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252448 to ptr), align 32
  br label %ifend485.i.i

ifend485.i.i:                                     ; preds = %ifend232.i.i, %ifend444.i.i
  %ld487.i.i = load i8, ptr inttoptr (i64 1864693252447 to ptr), align 1
  %185 = and i8 %ld487.i.i, 1
  store i8 %185, ptr inttoptr (i64 1864693252450 to ptr), align 2
  store i8 %185, ptr inttoptr (i64 1864693252451 to ptr), align 1
  %shr515.i.i = lshr i8 %ld487.i.i, 1
  %op518.i.i = and i8 %shr515.i.i, 1
  store i8 %op518.i.i, ptr inttoptr (i64 1864693252452 to ptr), align 4
  store i8 %op518.i.i, ptr inttoptr (i64 1864693252453 to ptr), align 1
  %shr540.i.i = lshr i8 %ld487.i.i, 2
  %op543.i.i = and i8 %shr540.i.i, 1
  store i8 %op543.i.i, ptr inttoptr (i64 1864693252454 to ptr), align 2
  store i8 %op543.i.i, ptr inttoptr (i64 1864693252455 to ptr), align 1
  %186 = lshr i8 %ld487.i.i, 3
  %187 = and i8 %186, 1
  store i8 %187, ptr inttoptr (i64 1864693252456 to ptr), align 8
  store i8 %187, ptr inttoptr (i64 1864693252457 to ptr), align 1
  %ld587.i.i = load i8, ptr inttoptr (i64 1864693252456 to ptr), align 8
  %188 = and i8 %ld587.i.i, 1
  %cmp593.i.i.not = icmp eq i8 %188, 0
  br i1 %cmp593.i.i.not, label %t_else.i.i, label %t_end.i.i

t_else.i.i:                                       ; preds = %ifend485.i.i
  %ld597.i.i = load i8, ptr inttoptr (i64 1864693252447 to ptr), align 1
  %189 = and i8 %ld597.i.i, 7
  %m599.i.i = zext nneg i8 %189 to i64
  br label %t_end.i.i

t_end.i.i:                                        ; preds = %ifend485.i.i, %t_else.i.i
  %cnd.i.i = phi i64 [ %m599.i.i, %t_else.i.i ], [ 8, %ifend485.i.i ]
  %cmp605.i.i = icmp eq i64 %cnd.i.i, 0
  %t611.i.i = zext i1 %cmp605.i.i to i8
  store i8 %t611.i.i, ptr inttoptr (i64 1864693252458 to ptr), align 2
  store i8 %t611.i.i, ptr inttoptr (i64 1864693252459 to ptr), align 1
  %cmp618.i.i = icmp eq i64 %cnd.i.i, 1
  %t624.i.i = zext i1 %cmp618.i.i to i8
  store i8 %t624.i.i, ptr inttoptr (i64 1864693252460 to ptr), align 4
  store i8 %t624.i.i, ptr inttoptr (i64 1864693252461 to ptr), align 1
  %cmp631.i.i = icmp eq i64 %cnd.i.i, 2
  %t637.i.i = zext i1 %cmp631.i.i to i8
  store i8 %t637.i.i, ptr inttoptr (i64 1864693252462 to ptr), align 2
  store i8 %t637.i.i, ptr inttoptr (i64 1864693252463 to ptr), align 1
  %cmp644.i.i = icmp eq i64 %cnd.i.i, 3
  %t650.i.i = zext i1 %cmp644.i.i to i8
  store i8 %t650.i.i, ptr inttoptr (i64 1864693252464 to ptr), align 16
  store i8 %t650.i.i, ptr inttoptr (i64 1864693252465 to ptr), align 1
  %cmp657.i.i = icmp eq i64 %cnd.i.i, 4
  %t663.i.i = zext i1 %cmp657.i.i to i8
  store i8 %t663.i.i, ptr inttoptr (i64 1864693252466 to ptr), align 2
  store i8 %t663.i.i, ptr inttoptr (i64 1864693252467 to ptr), align 1
  %cmp670.i.i = icmp eq i64 %cnd.i.i, 5
  %t676.i.i = zext i1 %cmp670.i.i to i8
  store i8 %t676.i.i, ptr inttoptr (i64 1864693252468 to ptr), align 4
  store i8 %t676.i.i, ptr inttoptr (i64 1864693252469 to ptr), align 1
  %cmp683.i.i = icmp eq i64 %cnd.i.i, 6
  %t689.i.i = zext i1 %cmp683.i.i to i8
  store i8 %t689.i.i, ptr inttoptr (i64 1864693252470 to ptr), align 2
  store i8 %t689.i.i, ptr inttoptr (i64 1864693252471 to ptr), align 1
  %cmp696.i.i = icmp eq i64 %cnd.i.i, 7
  %t702.i.i = zext i1 %cmp696.i.i to i8
  store i8 %t702.i.i, ptr inttoptr (i64 1864693252472 to ptr), align 8
  store i8 %t702.i.i, ptr inttoptr (i64 1864693252473 to ptr), align 1
  %ld709.i.i = load i8, ptr inttoptr (i64 1864693252456 to ptr), align 8
  %190 = and i8 %ld709.i.i, 1
  %191 = xor i8 %190, 1
  store i8 %191, ptr inttoptr (i64 1864693252474 to ptr), align 2
  store i8 %191, ptr inttoptr (i64 1864693252475 to ptr), align 1
  %ld732.i.i = load i8, ptr inttoptr (i64 1864693252450 to ptr), align 2
  %192 = and i8 %ld732.i.i, 1
  %ld736.i.i = load i8, ptr inttoptr (i64 1864693252452 to ptr), align 4
  %193 = shl i8 %ld736.i.i, 1
  %194 = and i8 %193, 2
  %op747.i.i2495 = or disjoint i8 %194, %192
  %ld750.i.i = load i8, ptr inttoptr (i64 1864693252454 to ptr), align 2
  %195 = shl i8 %ld750.i.i, 2
  %196 = and i8 %195, 4
  %op761.i.i2496 = or disjoint i8 %op747.i.i2495, %196
  store i8 %op761.i.i2496, ptr inttoptr (i64 1864693252476 to ptr), align 4
  store i8 %op761.i.i2496, ptr inttoptr (i64 1864693252477 to ptr), align 1
  %ld783.i.i = load i8, ptr inttoptr (i64 1864693252474 to ptr), align 2
  %197 = and i8 %ld783.i.i, 1
  %cmp789.i.i.not = icmp eq i8 %197, 0
  br i1 %cmp789.i.i.not, label %t_else793.i.i, label %t_end794.i.i

t_else793.i.i:                                    ; preds = %t_end.i.i
  %ld796.i.i = load i8, ptr inttoptr (i64 1864693252476 to ptr), align 4
  %198 = and i8 %ld796.i.i, 7
  %m798.i.i = zext nneg i8 %198 to i64
  br label %t_end794.i.i

t_end794.i.i:                                     ; preds = %t_end.i.i, %t_else793.i.i
  %cnd803.i.i = phi i64 [ %m798.i.i, %t_else793.i.i ], [ 8, %t_end.i.i ]
  %cmp805.i.i = icmp eq i64 %cnd803.i.i, 0
  %t811.i.i = zext i1 %cmp805.i.i to i8
  store i8 %t811.i.i, ptr inttoptr (i64 1864693252478 to ptr), align 2
  store i8 %t811.i.i, ptr inttoptr (i64 1864693252479 to ptr), align 1
  %cmp818.i.i = icmp eq i64 %cnd803.i.i, 1
  %t824.i.i = zext i1 %cmp818.i.i to i8
  store i8 %t824.i.i, ptr inttoptr (i64 1864693252480 to ptr), align 128
  store i8 %t824.i.i, ptr inttoptr (i64 1864693252481 to ptr), align 1
  %cmp831.i.i = icmp eq i64 %cnd803.i.i, 2
  %t837.i.i = zext i1 %cmp831.i.i to i8
  store i8 %t837.i.i, ptr inttoptr (i64 1864693252482 to ptr), align 2
  store i8 %t837.i.i, ptr inttoptr (i64 1864693252483 to ptr), align 1
  %cmp844.i.i = icmp eq i64 %cnd803.i.i, 3
  %t850.i.i = zext i1 %cmp844.i.i to i8
  store i8 %t850.i.i, ptr inttoptr (i64 1864693252484 to ptr), align 4
  store i8 %t850.i.i, ptr inttoptr (i64 1864693252485 to ptr), align 1
  %cmp857.i.i = icmp eq i64 %cnd803.i.i, 4
  %t863.i.i = zext i1 %cmp857.i.i to i8
  store i8 %t863.i.i, ptr inttoptr (i64 1864693252486 to ptr), align 2
  store i8 %t863.i.i, ptr inttoptr (i64 1864693252487 to ptr), align 1
  %cmp870.i.i = icmp eq i64 %cnd803.i.i, 5
  %t876.i.i = zext i1 %cmp870.i.i to i8
  store i8 %t876.i.i, ptr inttoptr (i64 1864693252488 to ptr), align 8
  store i8 %t876.i.i, ptr inttoptr (i64 1864693252489 to ptr), align 1
  %cmp883.i.i = icmp eq i64 %cnd803.i.i, 6
  %t889.i.i = zext i1 %cmp883.i.i to i8
  store i8 %t889.i.i, ptr inttoptr (i64 1864693252490 to ptr), align 2
  store i8 %t889.i.i, ptr inttoptr (i64 1864693252491 to ptr), align 1
  %cmp896.i.i = icmp eq i64 %cnd803.i.i, 7
  %t902.i.i = zext i1 %cmp896.i.i to i8
  store i8 %t902.i.i, ptr inttoptr (i64 1864693252492 to ptr), align 4
  store i8 %t902.i.i, ptr inttoptr (i64 1864693252493 to ptr), align 1
  %ld909.i.i = load i8, ptr inttoptr (i64 1864693252440 to ptr), align 8
  %199 = and i8 %ld909.i.i, 15
  store i8 %199, ptr inttoptr (i64 1864693252494 to ptr), align 2
  store i8 %199, ptr inttoptr (i64 1864693252495 to ptr), align 1
  %ld929.i.i = load i8, ptr inttoptr (i64 1864693252494 to ptr), align 2
  %200 = and i8 %ld929.i.i, 1
  store i8 %200, ptr inttoptr (i64 1864693253255 to ptr), align 1
  %shr950.i.i = lshr i8 %ld929.i.i, 1
  %op953.i.i = and i8 %shr950.i.i, 1
  store i8 %op953.i.i, ptr inttoptr (i64 1864693253256 to ptr), align 8
  %shr968.i.i = lshr i8 %ld929.i.i, 2
  %op971.i.i = and i8 %shr968.i.i, 1
  store i8 %op971.i.i, ptr inttoptr (i64 1864693253257 to ptr), align 1
  %201 = lshr i8 %ld929.i.i, 3
  %202 = and i8 %201, 1
  store i8 %202, ptr inttoptr (i64 1864693252496 to ptr), align 16
  store i8 %202, ptr inttoptr (i64 1864693252497 to ptr), align 1
  %ld1008.i.i = load i32, ptr inttoptr (i64 1864693252424 to ptr), align 8
  %203 = lshr i32 %ld1008.i.i, 16
  %204 = trunc i32 %203 to i8
  %t1016.i.i = and i8 %204, 15
  store i8 %t1016.i.i, ptr inttoptr (i64 1864693252498 to ptr), align 2
  store i8 %t1016.i.i, ptr inttoptr (i64 1864693252499 to ptr), align 1
  %ld1032.i.i = load i8, ptr inttoptr (i64 1864693252498 to ptr), align 2
  %205 = shl i8 %ld1032.i.i, 2
  %206 = and i8 %205, 60
  store i8 %206, ptr inttoptr (i64 1864693252500 to ptr), align 4
  store i8 %206, ptr inttoptr (i64 1864693252501 to ptr), align 1
  %ld1055.i.i = load i32, ptr inttoptr (i64 1864693252424 to ptr), align 8
  %207 = lshr i32 %ld1055.i.i, 20
  %208 = trunc i32 %207 to i8
  %t1063.i.i = and i8 %208, 15
  store i8 %t1063.i.i, ptr inttoptr (i64 1864693252502 to ptr), align 2
  store i8 %t1063.i.i, ptr inttoptr (i64 1864693252503 to ptr), align 1
  %ld1079.i.i = load i8, ptr inttoptr (i64 1864693252502 to ptr), align 2
  %209 = shl i8 %ld1079.i.i, 2
  %210 = and i8 %209, 60
  store i8 %210, ptr inttoptr (i64 1864693252504 to ptr), align 8
  store i8 %210, ptr inttoptr (i64 1864693252505 to ptr), align 1
  %ld1102.i.i = load i8, ptr inttoptr (i64 1864693252504 to ptr), align 8
  %cmp1106.i.i = icmp eq i8 %ld1102.i.i, 0
  %t1109.i.i = zext i1 %cmp1106.i.i to i8
  store i8 %t1109.i.i, ptr inttoptr (i64 1864693252506 to ptr), align 2
  store i8 %t1109.i.i, ptr inttoptr (i64 1864693252507 to ptr), align 1
  %ld1125.i.i = load i32, ptr inttoptr (i64 1864693252424 to ptr), align 8
  %211 = lshr i32 %ld1125.i.i, 28
  %212 = trunc nuw nsw i32 %211 to i8
  %t1133.i.i = and i8 %212, 1
  store i8 %t1133.i.i, ptr inttoptr (i64 1864693252508 to ptr), align 4
  store i8 %t1133.i.i, ptr inttoptr (i64 1864693252509 to ptr), align 1
  %ld1149.i.i = load i32, ptr inttoptr (i64 1864693252424 to ptr), align 8
  %213 = lshr i32 %ld1149.i.i, 29
  %214 = trunc nuw nsw i32 %213 to i8
  %t1157.i.i = and i8 %214, 3
  store i8 %t1157.i.i, ptr inttoptr (i64 1864693252510 to ptr), align 2
  store i8 %t1157.i.i, ptr inttoptr (i64 1864693252511 to ptr), align 1
  %ld1173.i.i = load i8, ptr inttoptr (i64 1864693252510 to ptr), align 2
  %215 = and i8 %ld1173.i.i, 3
  %cmp1181.i.i = icmp eq i8 %215, 0
  %t1187.i.i = zext i1 %cmp1181.i.i to i8
  store i8 %t1187.i.i, ptr inttoptr (i64 1864693252512 to ptr), align 32
  store i8 %t1187.i.i, ptr inttoptr (i64 1864693252513 to ptr), align 1
  %cmp1196.i.i = icmp eq i8 %215, 1
  %t1202.i.i = zext i1 %cmp1196.i.i to i8
  store i8 %t1202.i.i, ptr inttoptr (i64 1864693252514 to ptr), align 2
  store i8 %t1202.i.i, ptr inttoptr (i64 1864693252515 to ptr), align 1
  %cmp1211.i.i = icmp eq i8 %215, 2
  %t1217.i.i = zext i1 %cmp1211.i.i to i8
  store i8 %t1217.i.i, ptr inttoptr (i64 1864693252516 to ptr), align 4
  store i8 %t1217.i.i, ptr inttoptr (i64 1864693252517 to ptr), align 1
  %cmp1226.i.i = icmp eq i8 %215, 3
  %t1232.i.i = zext i1 %cmp1226.i.i to i8
  store i8 %t1232.i.i, ptr inttoptr (i64 1864693252518 to ptr), align 2
  store i8 %t1232.i.i, ptr inttoptr (i64 1864693252519 to ptr), align 1
  %ld1239.i.i = load i8, ptr inttoptr (i64 1864693252518 to ptr), align 2
  %216 = and i8 %ld1239.i.i, 1
  %217 = xor i8 %216, 1
  store i8 %217, ptr inttoptr (i64 1864693252520 to ptr), align 8
  store i8 %217, ptr inttoptr (i64 1864693252521 to ptr), align 1
  %ld1262.i.i = load i8, ptr inttoptr (i64 1864693252520 to ptr), align 8
  %218 = and i8 %ld1262.i.i, 1
  %cmp1268.i.i.not = icmp eq i8 %218, 0
  br i1 %cmp1268.i.i.not, label %t_else1272.i.i, label %t_end1273.i.i

t_else1272.i.i:                                   ; preds = %t_end794.i.i
  %ld1275.i.i = load i8, ptr inttoptr (i64 1864693252440 to ptr), align 8
  %219 = and i8 %ld1275.i.i, 7
  %m1277.i.i = zext nneg i8 %219 to i64
  br label %t_end1273.i.i

t_end1273.i.i:                                    ; preds = %t_end794.i.i, %t_else1272.i.i
  %cnd1282.i.i = phi i64 [ %m1277.i.i, %t_else1272.i.i ], [ 8, %t_end794.i.i ]
  %cmp1284.i.i = icmp eq i64 %cnd1282.i.i, 0
  %t1290.i.i = zext i1 %cmp1284.i.i to i8
  store i8 %t1290.i.i, ptr inttoptr (i64 1864693252522 to ptr), align 2
  store i8 %t1290.i.i, ptr inttoptr (i64 1864693252523 to ptr), align 1
  %cmp1297.i.i = icmp eq i64 %cnd1282.i.i, 1
  %t1303.i.i = zext i1 %cmp1297.i.i to i8
  store i8 %t1303.i.i, ptr inttoptr (i64 1864693252524 to ptr), align 4
  store i8 %t1303.i.i, ptr inttoptr (i64 1864693252525 to ptr), align 1
  %cmp1310.i.i = icmp eq i64 %cnd1282.i.i, 2
  %t1316.i.i = zext i1 %cmp1310.i.i to i8
  store i8 %t1316.i.i, ptr inttoptr (i64 1864693252526 to ptr), align 2
  store i8 %t1316.i.i, ptr inttoptr (i64 1864693252527 to ptr), align 1
  %cmp1323.i.i = icmp eq i64 %cnd1282.i.i, 3
  %t1329.i.i = zext i1 %cmp1323.i.i to i8
  store i8 %t1329.i.i, ptr inttoptr (i64 1864693252528 to ptr), align 16
  store i8 %t1329.i.i, ptr inttoptr (i64 1864693252529 to ptr), align 1
  %cmp1336.i.i = icmp eq i64 %cnd1282.i.i, 4
  %t1342.i.i = zext i1 %cmp1336.i.i to i8
  store i8 %t1342.i.i, ptr inttoptr (i64 1864693252530 to ptr), align 2
  store i8 %t1342.i.i, ptr inttoptr (i64 1864693252531 to ptr), align 1
  %cmp1349.i.i = icmp eq i64 %cnd1282.i.i, 5
  %t1355.i.i = zext i1 %cmp1349.i.i to i8
  store i8 %t1355.i.i, ptr inttoptr (i64 1864693252532 to ptr), align 4
  store i8 %t1355.i.i, ptr inttoptr (i64 1864693252533 to ptr), align 1
  %cmp1362.i.i = icmp eq i64 %cnd1282.i.i, 6
  %t1368.i.i = zext i1 %cmp1362.i.i to i8
  store i8 %t1368.i.i, ptr inttoptr (i64 1864693252534 to ptr), align 2
  store i8 %t1368.i.i, ptr inttoptr (i64 1864693252535 to ptr), align 1
  %cmp1375.i.i = icmp eq i64 %cnd1282.i.i, 7
  %t1381.i.i = zext i1 %cmp1375.i.i to i8
  store i8 %t1381.i.i, ptr inttoptr (i64 1864693252536 to ptr), align 8
  store i8 %t1381.i.i, ptr inttoptr (i64 1864693252537 to ptr), align 1
  %ld1388.i.i = load i8, ptr inttoptr (i64 1864693252512 to ptr), align 32
  %220 = and i8 %ld1388.i.i, 1
  %221 = xor i8 %220, 1
  store i8 %221, ptr inttoptr (i64 1864693252538 to ptr), align 2
  store i8 %221, ptr inttoptr (i64 1864693252539 to ptr), align 1
  %ld1411.i.i = load i8, ptr inttoptr (i64 1864693252538 to ptr), align 2
  %222 = and i8 %ld1411.i.i, 1
  %cmp1417.i.i.not = icmp eq i8 %222, 0
  br i1 %cmp1417.i.i.not, label %t_else1421.i.i, label %t_end1422.i.i

t_else1421.i.i:                                   ; preds = %t_end1273.i.i
  %ld1424.i.i = load i8, ptr inttoptr (i64 1864693252440 to ptr), align 8
  %223 = and i8 %ld1424.i.i, 7
  %m1426.i.i = zext nneg i8 %223 to i64
  br label %t_end1422.i.i

t_end1422.i.i:                                    ; preds = %t_end1273.i.i, %t_else1421.i.i
  %cnd1431.i.i = phi i64 [ %m1426.i.i, %t_else1421.i.i ], [ 8, %t_end1273.i.i ]
  %cmp1433.i.i = icmp eq i64 %cnd1431.i.i, 0
  %t1439.i.i = zext i1 %cmp1433.i.i to i8
  store i8 %t1439.i.i, ptr inttoptr (i64 1864693253031 to ptr), align 1
  %cmp1441.i.i = icmp eq i64 %cnd1431.i.i, 1
  %t1447.i.i = zext i1 %cmp1441.i.i to i8
  store i8 %t1447.i.i, ptr inttoptr (i64 1864693252540 to ptr), align 4
  store i8 %t1447.i.i, ptr inttoptr (i64 1864693252541 to ptr), align 1
  %cmp1454.i.i = icmp eq i64 %cnd1431.i.i, 2
  %t1460.i.i = zext i1 %cmp1454.i.i to i8
  store i8 %t1460.i.i, ptr inttoptr (i64 1864693252542 to ptr), align 2
  store i8 %t1460.i.i, ptr inttoptr (i64 1864693252543 to ptr), align 1
  %cmp1467.i.i = icmp eq i64 %cnd1431.i.i, 3
  %t1473.i.i = zext i1 %cmp1467.i.i to i8
  store i8 %t1473.i.i, ptr inttoptr (i64 1864693252544 to ptr), align 64
  store i8 %t1473.i.i, ptr inttoptr (i64 1864693252545 to ptr), align 1
  %cmp1480.i.i = icmp eq i64 %cnd1431.i.i, 4
  %t1486.i.i = zext i1 %cmp1480.i.i to i8
  store i8 %t1486.i.i, ptr inttoptr (i64 1864693252546 to ptr), align 2
  store i8 %t1486.i.i, ptr inttoptr (i64 1864693252547 to ptr), align 1
  %cmp1493.i.i = icmp eq i64 %cnd1431.i.i, 5
  %t1499.i.i = zext i1 %cmp1493.i.i to i8
  store i8 %t1499.i.i, ptr inttoptr (i64 1864693252548 to ptr), align 4
  store i8 %t1499.i.i, ptr inttoptr (i64 1864693252549 to ptr), align 1
  %cmp1506.i.i = icmp eq i64 %cnd1431.i.i, 6
  %t1512.i.i = zext i1 %cmp1506.i.i to i8
  store i8 %t1512.i.i, ptr inttoptr (i64 1864693252550 to ptr), align 2
  store i8 %t1512.i.i, ptr inttoptr (i64 1864693252551 to ptr), align 1
  %cmp1519.i.i = icmp eq i64 %cnd1431.i.i, 7
  %t1525.i.i = zext i1 %cmp1519.i.i to i8
  store i8 %t1525.i.i, ptr inttoptr (i64 1864693252552 to ptr), align 8
  store i8 %t1525.i.i, ptr inttoptr (i64 1864693252553 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693252973 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693252982 to ptr), align 2
  %ld1542.i.i = load i8, ptr inttoptr (i64 1864693252552 to ptr), align 8
  %224 = and i8 %ld1542.i.i, 1
  %cmp1545.i.i.not = icmp eq i8 %224, 0
  br i1 %cmp1545.i.i.not, label %ifend1630.i.i, label %ifend1589.i.i

ifend1589.i.i:                                    ; preds = %t_end1422.i.i
  %ld1551.i.i = load i32, ptr inttoptr (i64 1864693252356 to ptr), align 4
  store i32 %ld1551.i.i, ptr inttoptr (i64 1864693252973 to ptr), align 1
  store i32 %ld1551.i.i, ptr inttoptr (i64 1864693252983 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252982 to ptr), align 2
  br label %ifend1630.i.i

ifend1630.i.i:                                    ; preds = %t_end1422.i.i, %ifend1589.i.i
  %vid877.i.i.0 = phi i32 [ %ld1551.i.i, %ifend1589.i.i ], [ 0, %t_end1422.i.i ]
  %component_id_id877.i.i.0 = phi i64 [ 9, %ifend1589.i.i ], [ 0, %t_end1422.i.i ]
  %ld1632.i.i = load i8, ptr inttoptr (i64 1864693252548 to ptr), align 4
  %225 = and i8 %ld1632.i.i, 1
  %cmp1635.i.i.not = icmp eq i8 %225, 0
  br i1 %cmp1635.i.i.not, label %ifend1720.i.i, label %then1638.i.i

then1638.i.i:                                     ; preds = %ifend1630.i.i
  %ld1641.i.i = load i32, ptr inttoptr (i64 1864693252396 to ptr), align 4
  %cmp1662.i.i.not = icmp eq i32 %vid877.i.i.0, %ld1641.i.i
  %or.cond2563 = select i1 %cmp1545.i.i.not, i1 true, i1 %cmp1662.i.i.not
  br i1 %or.cond2563, label %ifend1679.i.i, label %then1668.i.i

then1668.i.i:                                     ; preds = %then1638.i.i
  %z1658.i.i = zext i32 %ld1641.i.i to i64
  %z1655.i.i = zext i32 %vid877.i.i.0 to i64
  store i64 %component_id_id877.i.i.0, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 11, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 111, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z1655.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z1658.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend1679.i.i

ifend1679.i.i:                                    ; preds = %then1638.i.i, %then1668.i.i
  %op1688.i.i2497 = or i32 %ld1641.i.i, %vid877.i.i.0
  store i32 %ld1641.i.i, ptr inttoptr (i64 1864693252973 to ptr), align 1
  store i32 %ld1641.i.i, ptr inttoptr (i64 1864693252988 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252987 to ptr), align 1
  br label %ifend1720.i.i

ifend1720.i.i:                                    ; preds = %ifend1630.i.i, %ifend1679.i.i
  %vid877.i.i.1 = phi i32 [ %op1688.i.i2497, %ifend1679.i.i ], [ %vid877.i.i.0, %ifend1630.i.i ]
  %component_id_id877.i.i.1 = phi i64 [ 11, %ifend1679.i.i ], [ %component_id_id877.i.i.0, %ifend1630.i.i ]
  %ld1722.i.i = load i32, ptr inttoptr (i64 1864693253220 to ptr), align 4
  %226 = lshr i32 %ld1722.i.i, 16
  %227 = trunc i32 %226 to i8
  %t1736.i.i = and i8 %227, 1
  store i8 %t1736.i.i, ptr inttoptr (i64 1864693253228 to ptr), align 4
  %ld1738.i.i = load i8, ptr inttoptr (i64 1864693253220 to ptr), align 4
  %228 = and i8 %ld1738.i.i, 1
  store i8 %228, ptr inttoptr (i64 1864693252554 to ptr), align 2
  store i8 %228, ptr inttoptr (i64 1864693252555 to ptr), align 1
  %ld1758.i.i = load i16, ptr inttoptr (i64 1864693253220 to ptr), align 4
  %229 = lshr i16 %ld1758.i.i, 8
  %t1772.i.i = trunc nuw i16 %229 to i8
  store i8 %t1772.i.i, ptr inttoptr (i64 1864693252556 to ptr), align 4
  store i8 %t1772.i.i, ptr inttoptr (i64 1864693252557 to ptr), align 1
  %ld1781.i.i = load i8, ptr inttoptr (i64 1864693252556 to ptr), align 4
  %z1782.i.i = zext i8 %ld1781.i.i to i16
  %ld1785.i.i = load i8, ptr inttoptr (i64 1864693252554 to ptr), align 2
  %230 = and i8 %ld1785.i.i, 1
  %m1787.i.i = zext nneg i8 %230 to i16
  %shl1790.i.i = shl nuw nsw i16 %m1787.i.i, 8
  %op1794.i.i = or disjoint i16 %shl1790.i.i, %z1782.i.i
  store i16 %op1794.i.i, ptr inttoptr (i64 1864693252558 to ptr), align 2
  store i16 %op1794.i.i, ptr inttoptr (i64 1864693252560 to ptr), align 16
  %ld1813.i.i = load i8, ptr inttoptr (i64 1864693252544 to ptr), align 64
  %231 = and i8 %ld1813.i.i, 1
  %cmp1816.i.i.not = icmp eq i8 %231, 0
  br i1 %cmp1816.i.i.not, label %ifend1901.i.i, label %then1819.i.i

then1819.i.i:                                     ; preds = %ifend1720.i.i
  %ld1822.i.i = load i16, ptr inttoptr (i64 1864693252558 to ptr), align 2
  %cmp1830.i.i.not = icmp eq i64 %component_id_id877.i.i.1, 0
  br i1 %cmp1830.i.i.not, label %ifend1901.i.i.thread, label %rhs1833.i.i

rhs1833.i.i:                                      ; preds = %then1819.i.i
  %z1836.i.i = zext i32 %vid877.i.i.1 to i64
  %z1839.i.i = zext i16 %ld1822.i.i to i64
  %cmp1843.i.i.not = icmp eq i64 %z1836.i.i, %z1839.i.i
  br i1 %cmp1843.i.i.not, label %ifend1901.i.i.thread, label %then1849.i.i

then1849.i.i:                                     ; preds = %rhs1833.i.i
  store i64 %component_id_id877.i.i.1, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 5, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 111, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z1836.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z1839.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend1901.i.i.thread

ifend1901.i.i:                                    ; preds = %ifend1720.i.i
  %ld1903.i.i = load i8, ptr inttoptr (i64 1864693252540 to ptr), align 4
  %232 = and i8 %ld1903.i.i, 1
  %cmp1918.i.i.not = icmp eq i8 %232, 0
  br i1 %cmp1918.i.i.not, label %ifend2003.i.i, label %then1921.i.i

ifend1901.i.i.thread:                             ; preds = %then1849.i.i, %then1819.i.i, %rhs1833.i.i
  %233 = zext i16 %ld1822.i.i to i32
  %t1873.i.i = or i32 %vid877.i.i.1, %233
  store i32 %233, ptr inttoptr (i64 1864693252973 to ptr), align 1
  store i32 %233, ptr inttoptr (i64 1864693252978 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252977 to ptr), align 1
  %ld1903.i.i2620 = load i8, ptr inttoptr (i64 1864693252540 to ptr), align 4
  %234 = and i8 %ld1903.i.i2620, 1
  %cmp1918.i.i.not2621 = icmp eq i8 %234, 0
  br i1 %cmp1918.i.i.not2621, label %ifend2003.i.i, label %then1921.i.i.thread

then1921.i.i.thread:                              ; preds = %ifend1901.i.i.thread
  %ld1909.i.i2626 = load i8, ptr inttoptr (i64 1864693253152 to ptr), align 32
  br label %rhs1935.i.i

then1921.i.i:                                     ; preds = %ifend1901.i.i
  %ld1909.i.i = load i8, ptr inttoptr (i64 1864693253152 to ptr), align 32
  %cmp1932.i.i.not = icmp eq i64 %component_id_id877.i.i.1, 0
  br i1 %cmp1932.i.i.not, label %ifend1962.i.i, label %rhs1935.i.i

rhs1935.i.i:                                      ; preds = %then1921.i.i.thread, %then1921.i.i
  %ld1909.i.i2631 = phi i8 [ %ld1909.i.i2626, %then1921.i.i.thread ], [ %ld1909.i.i, %then1921.i.i ]
  %vid877.i.i.226222629 = phi i32 [ %t1873.i.i, %then1921.i.i.thread ], [ %vid877.i.i.1, %then1921.i.i ]
  %component_id_id877.i.i.226232628 = phi i64 [ 5, %then1921.i.i.thread ], [ %component_id_id877.i.i.1, %then1921.i.i ]
  %z1938.i.i = zext i32 %vid877.i.i.226222629 to i64
  %z1941.i.i = zext i8 %ld1909.i.i2631 to i64
  %cmp1945.i.i.not = icmp eq i64 %z1938.i.i, %z1941.i.i
  br i1 %cmp1945.i.i.not, label %ifend1962.i.i, label %then1951.i.i

then1951.i.i:                                     ; preds = %rhs1935.i.i
  store i64 %component_id_id877.i.i.226232628, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 29, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 111, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z1938.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z1941.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend1962.i.i

ifend1962.i.i:                                    ; preds = %rhs1935.i.i, %then1921.i.i, %then1951.i.i
  %ld1909.i.i2632 = phi i8 [ %ld1909.i.i2631, %rhs1935.i.i ], [ %ld1909.i.i, %then1921.i.i ], [ %ld1909.i.i2631, %then1951.i.i ]
  %vid877.i.i.226222630 = phi i32 [ %vid877.i.i.226222629, %rhs1935.i.i ], [ %vid877.i.i.1, %then1921.i.i ], [ %vid877.i.i.226222629, %then1951.i.i ]
  %235 = zext i8 %ld1909.i.i2632 to i32
  %t1975.i.i = or i32 %vid877.i.i.226222630, %235
  store i32 %235, ptr inttoptr (i64 1864693252973 to ptr), align 1
  store i32 %235, ptr inttoptr (i64 1864693253003 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693253002 to ptr), align 2
  br label %ifend2003.i.i

ifend2003.i.i:                                    ; preds = %ifend1901.i.i.thread, %ifend1901.i.i, %ifend1962.i.i
  %vid877.i.i.3 = phi i32 [ %t1975.i.i, %ifend1962.i.i ], [ %vid877.i.i.1, %ifend1901.i.i ], [ %t1873.i.i, %ifend1901.i.i.thread ]
  %component_id_id877.i.i.3 = phi i64 [ 29, %ifend1962.i.i ], [ %component_id_id877.i.i.1, %ifend1901.i.i ], [ 5, %ifend1901.i.i.thread ]
  store i8 1, ptr inttoptr (i64 1864693252562 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252563 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1864693252565 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252564 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1864693252569 to ptr), align 1
  %ld2023.i.i = load i8, ptr inttoptr (i64 1864693252562 to ptr), align 2
  %236 = and i8 %ld2023.i.i, 1
  %cmp2026.i.i.not = icmp eq i8 %236, 0
  br i1 %cmp2026.i.i.not, label %ifend2111.i.i, label %ifend2070.i.i

ifend2070.i.i:                                    ; preds = %ifend2003.i.i
  %ld2032.i.i = load i32, ptr inttoptr (i64 1864693253174 to ptr), align 2
  store i32 %ld2032.i.i, ptr inttoptr (i64 1864693252565 to ptr), align 1
  store i32 %ld2032.i.i, ptr inttoptr (i64 1864693252570 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252564 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252569 to ptr), align 1
  br label %ifend2111.i.i

ifend2111.i.i:                                    ; preds = %ifend2003.i.i, %ifend2070.i.i
  %ld2113.i.i = load i8, ptr inttoptr (i64 1864693252508 to ptr), align 4
  %237 = and i8 %ld2113.i.i, 1
  %cmp2119.i.i = icmp eq i8 %237, 0
  br i1 %cmp2119.i.i, label %t_then2122.i.i, label %t_else2123.i.i

t_then2122.i.i:                                   ; preds = %ifend2111.i.i
  %ld2126.i.i = load i32, ptr inttoptr (i64 1864693252565 to ptr), align 1
  br label %t_end2124.i.i

t_else2123.i.i:                                   ; preds = %ifend2111.i.i
  %ld2130.i.i = load i16, ptr inttoptr (i64 1864693252432 to ptr), align 16
  %238 = zext i16 %ld2130.i.i to i32
  br label %t_end2124.i.i

t_end2124.i.i:                                    ; preds = %t_else2123.i.i, %t_then2122.i.i
  %cnd2135.i.i = phi i32 [ %ld2126.i.i, %t_then2122.i.i ], [ %238, %t_else2123.i.i ]
  store i32 %cnd2135.i.i, ptr inttoptr (i64 1864693252574 to ptr), align 2
  store i32 %cnd2135.i.i, ptr inttoptr (i64 1864693252578 to ptr), align 2
  %ld2153.i.i = load i32, ptr inttoptr (i64 1864693252574 to ptr), align 2
  store i32 %ld2153.i.i, ptr inttoptr (i64 1864693252582 to ptr), align 2
  store i32 %ld2153.i.i, ptr inttoptr (i64 1864693252586 to ptr), align 2
  %ld2173.i.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  store i32 %ld2173.i.i, ptr inttoptr (i64 1864693252590 to ptr), align 2
  store i32 %ld2173.i.i, ptr inttoptr (i64 1864693252594 to ptr), align 2
  %ld2193.i.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %239 = sub i32 0, %ld2193.i.i
  store i32 %239, ptr inttoptr (i64 1864693252598 to ptr), align 2
  store i32 %239, ptr inttoptr (i64 1864693252602 to ptr), align 2
  %ld2214.i.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %240 = xor i32 %ld2214.i.i, -1
  store i32 %240, ptr inttoptr (i64 1864693252606 to ptr), align 2
  store i32 %240, ptr inttoptr (i64 1864693252610 to ptr), align 2
  %ld2236.i.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %241 = xor i32 %ld2236.i.i, -1
  store i32 %241, ptr inttoptr (i64 1864693252614 to ptr), align 2
  store i32 %241, ptr inttoptr (i64 1864693252618 to ptr), align 2
  %ld2258.i.i = load i32, ptr inttoptr (i64 1864693252574 to ptr), align 2
  store i32 %ld2258.i.i, ptr inttoptr (i64 1864693252622 to ptr), align 2
  store i32 %ld2258.i.i, ptr inttoptr (i64 1864693252626 to ptr), align 2
  store i32 0, ptr inttoptr (i64 1864693252635 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252634 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252644 to ptr), align 4
  %ld2293.i.i = load i8, ptr inttoptr (i64 1864693252528 to ptr), align 16
  %242 = and i8 %ld2293.i.i, 1
  %cmp2296.i.i.not = icmp eq i8 %242, 0
  br i1 %cmp2296.i.i.not, label %ifend2381.i.i, label %ifend2340.i.i

ifend2340.i.i:                                    ; preds = %t_end2124.i.i
  %ld2302.i.i = load i32, ptr inttoptr (i64 1864693253206 to ptr), align 2
  store i32 %ld2302.i.i, ptr inttoptr (i64 1864693252635 to ptr), align 1
  store i32 %ld2302.i.i, ptr inttoptr (i64 1864693252645 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252634 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252644 to ptr), align 4
  br label %ifend2381.i.i

ifend2381.i.i:                                    ; preds = %t_end2124.i.i, %ifend2340.i.i
  %vid539.i.i.0 = phi i32 [ %ld2302.i.i, %ifend2340.i.i ], [ 0, %t_end2124.i.i ]
  %component_id_id539.i.i.0 = phi i64 [ 43, %ifend2340.i.i ], [ 0, %t_end2124.i.i ]
  %ld2388.i.i = load i8, ptr inttoptr (i64 1864693252526 to ptr), align 2
  %243 = and i8 %ld2388.i.i, 1
  %cmp2391.i.i.not = icmp eq i8 %243, 0
  br i1 %cmp2391.i.i.not, label %ifend2476.i.i, label %then2394.i.i

then2394.i.i:                                     ; preds = %ifend2381.i.i
  %ld2397.i.i = load i32, ptr inttoptr (i64 1864693253196 to ptr), align 4
  %cmp2418.i.i.not = icmp eq i32 %vid539.i.i.0, %ld2397.i.i
  %or.cond2564 = select i1 %cmp2296.i.i.not, i1 true, i1 %cmp2418.i.i.not
  br i1 %or.cond2564, label %ifend2476.i.i.thread, label %then2424.i.i

then2424.i.i:                                     ; preds = %then2394.i.i
  %z2414.i.i = zext i32 %ld2397.i.i to i64
  %z2411.i.i = zext i32 %vid539.i.i.0 to i64
  store i64 %component_id_id539.i.i.0, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 38, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 6, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z2411.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z2414.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend2476.i.i.thread

ifend2476.i.i:                                    ; preds = %ifend2381.i.i
  %ld2483.i.i = load i8, ptr inttoptr (i64 1864693252524 to ptr), align 4
  %244 = and i8 %ld2483.i.i, 1
  %cmp2486.i.i.not = icmp eq i8 %244, 0
  br i1 %cmp2486.i.i.not, label %ifend2572.i.i, label %then2489.i.i

ifend2476.i.i.thread:                             ; preds = %then2424.i.i, %then2394.i.i
  %op2444.i.i2498 = or i32 %ld2397.i.i, %vid539.i.i.0
  store i32 %ld2397.i.i, ptr inttoptr (i64 1864693252635 to ptr), align 1
  store i32 %ld2397.i.i, ptr inttoptr (i64 1864693252640 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1864693252634 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252639 to ptr), align 1
  %ld2483.i.i2635 = load i8, ptr inttoptr (i64 1864693252524 to ptr), align 4
  %245 = and i8 %ld2483.i.i2635, 1
  %cmp2486.i.i.not2636 = icmp eq i8 %245, 0
  br i1 %cmp2486.i.i.not2636, label %ifend2572.i.i, label %then2489.i.i.thread

then2489.i.i.thread:                              ; preds = %ifend2476.i.i.thread
  %ld2492.i.i2641 = load i16, ptr inttoptr (i64 1864693253190 to ptr), align 2
  br label %rhs2504.i.i

then2489.i.i:                                     ; preds = %ifend2476.i.i
  %ld2492.i.i = load i16, ptr inttoptr (i64 1864693253190 to ptr), align 2
  br i1 %cmp2296.i.i.not, label %ifend2531.i.i, label %rhs2504.i.i

rhs2504.i.i:                                      ; preds = %then2489.i.i.thread, %then2489.i.i
  %ld2492.i.i2646 = phi i16 [ %ld2492.i.i2641, %then2489.i.i.thread ], [ %ld2492.i.i, %then2489.i.i ]
  %vid539.i.i.126372644 = phi i32 [ %op2444.i.i2498, %then2489.i.i.thread ], [ %vid539.i.i.0, %then2489.i.i ]
  %component_id_id539.i.i.126382643 = phi i64 [ 38, %then2489.i.i.thread ], [ %component_id_id539.i.i.0, %then2489.i.i ]
  %z2507.i.i = zext i32 %vid539.i.i.126372644 to i64
  %z2510.i.i = zext i16 %ld2492.i.i2646 to i64
  %cmp2514.i.i.not = icmp eq i64 %z2507.i.i, %z2510.i.i
  br i1 %cmp2514.i.i.not, label %ifend2531.i.i, label %then2520.i.i

then2520.i.i:                                     ; preds = %rhs2504.i.i
  store i64 %component_id_id539.i.i.126382643, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 37, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 6, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z2507.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z2510.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend2531.i.i

ifend2531.i.i:                                    ; preds = %rhs2504.i.i, %then2489.i.i, %then2520.i.i
  %ld2492.i.i2647 = phi i16 [ %ld2492.i.i2646, %rhs2504.i.i ], [ %ld2492.i.i, %then2489.i.i ], [ %ld2492.i.i2646, %then2520.i.i ]
  %vid539.i.i.126372645 = phi i32 [ %vid539.i.i.126372644, %rhs2504.i.i ], [ %vid539.i.i.0, %then2489.i.i ], [ %vid539.i.i.126372644, %then2520.i.i ]
  %246 = zext i16 %ld2492.i.i2647 to i32
  %t2544.i.i = or i32 %vid539.i.i.126372645, %246
  store i32 %246, ptr inttoptr (i64 1864693252635 to ptr), align 1
  store i32 %246, ptr inttoptr (i64 1864693252650 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252634 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252649 to ptr), align 1
  br label %ifend2572.i.i

ifend2572.i.i:                                    ; preds = %ifend2476.i.i.thread, %ifend2476.i.i, %ifend2531.i.i
  %vid539.i.i.2 = phi i32 [ %t2544.i.i, %ifend2531.i.i ], [ %vid539.i.i.0, %ifend2476.i.i ], [ %op2444.i.i2498, %ifend2476.i.i.thread ]
  %component_id_id539.i.i.2 = phi i64 [ 37, %ifend2531.i.i ], [ %component_id_id539.i.i.0, %ifend2476.i.i ], [ 38, %ifend2476.i.i.thread ]
  %ld2579.i.i = load i8, ptr inttoptr (i64 1864693252522 to ptr), align 2
  %247 = and i8 %ld2579.i.i, 1
  %cmp2582.i.i.not = icmp eq i8 %247, 0
  br i1 %cmp2582.i.i.not, label %ifend2668.i.i, label %then2585.i.i

then2585.i.i:                                     ; preds = %ifend2572.i.i
  %ld2588.i.i = load i8, ptr inttoptr (i64 1864693253187 to ptr), align 1
  %t2595.i.i = zext i8 %ld2588.i.i to i32
  %cmp2597.i.i.not = icmp eq i64 %component_id_id539.i.i.2, 0
  br i1 %cmp2597.i.i.not, label %ifend2627.i.i, label %rhs2600.i.i

rhs2600.i.i:                                      ; preds = %then2585.i.i
  %z2603.i.i = zext i32 %vid539.i.i.2 to i64
  %z2606.i.i = zext i8 %ld2588.i.i to i64
  %cmp2610.i.i.not = icmp eq i64 %z2603.i.i, %z2606.i.i
  br i1 %cmp2610.i.i.not, label %ifend2627.i.i, label %then2616.i.i

then2616.i.i:                                     ; preds = %rhs2600.i.i
  store i64 %component_id_id539.i.i.2, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 36, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 6, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z2603.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z2606.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend2627.i.i

ifend2627.i.i:                                    ; preds = %rhs2600.i.i, %then2585.i.i, %then2616.i.i
  store i32 %t2595.i.i, ptr inttoptr (i64 1864693252635 to ptr), align 1
  store i32 %t2595.i.i, ptr inttoptr (i64 1864693252655 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252634 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252654 to ptr), align 2
  br label %ifend2668.i.i

ifend2668.i.i:                                    ; preds = %ifend2572.i.i, %ifend2627.i.i
  store i32 0, ptr inttoptr (i64 1864693252670 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252669 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252674 to ptr), align 2
  %ld2686.i.i = load i8, ptr inttoptr (i64 1864693252562 to ptr), align 2
  %248 = and i8 %ld2686.i.i, 1
  %cmp2689.i.i.not = icmp eq i8 %248, 0
  br i1 %cmp2689.i.i.not, label %ifend2774.i.i, label %ifend2733.i.i

ifend2733.i.i:                                    ; preds = %ifend2668.i.i
  %ld2695.i.i = load i32, ptr inttoptr (i64 1864693253166 to ptr), align 2
  store i32 %ld2695.i.i, ptr inttoptr (i64 1864693252670 to ptr), align 2
  store i32 %ld2695.i.i, ptr inttoptr (i64 1864693252675 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252669 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252674 to ptr), align 2
  br label %ifend2774.i.i

ifend2774.i.i:                                    ; preds = %ifend2668.i.i, %ifend2733.i.i
  %ld2776.i.i = load i32, ptr inttoptr (i64 1864693252670 to ptr), align 2
  store i32 %ld2776.i.i, ptr inttoptr (i64 1864693252685 to ptr), align 1
  store i32 %ld2776.i.i, ptr inttoptr (i64 1864693252689 to ptr), align 1
  %ld2796.i.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  store i32 %ld2796.i.i, ptr inttoptr (i64 1864693252693 to ptr), align 1
  store i32 %ld2796.i.i, ptr inttoptr (i64 1864693252697 to ptr), align 1
  %ld2816.i.i = load i32, ptr inttoptr (i64 1864693252693 to ptr), align 1
  %ld2820.i.i = load i32, ptr inttoptr (i64 1864693252590 to ptr), align 2
  %cmp2823.i.i = icmp ult i32 %ld2816.i.i, %ld2820.i.i
  %t2826.i.i = zext i1 %cmp2823.i.i to i8
  store i8 %t2826.i.i, ptr inttoptr (i64 1864693252701 to ptr), align 1
  store i8 %t2826.i.i, ptr inttoptr (i64 1864693252702 to ptr), align 2
  %ld2842.i.i = load i32, ptr inttoptr (i64 1864693252693 to ptr), align 1
  %ld2846.i.i = load i32, ptr inttoptr (i64 1864693252590 to ptr), align 2
  %cmp2853.i.i = icmp slt i32 %ld2842.i.i, %ld2846.i.i
  %t2856.i.i = zext i1 %cmp2853.i.i to i8
  store i8 %t2856.i.i, ptr inttoptr (i64 1864693252703 to ptr), align 1
  store i8 %t2856.i.i, ptr inttoptr (i64 1864693252704 to ptr), align 32
  %ld2872.i.i = load i32, ptr inttoptr (i64 1864693252693 to ptr), align 1
  %ld2876.i.i = load i32, ptr inttoptr (i64 1864693252590 to ptr), align 2
  %cmp2881.i.i = icmp eq i32 %ld2872.i.i, %ld2876.i.i
  %t2884.i.i = zext i1 %cmp2881.i.i to i8
  store i8 %t2884.i.i, ptr inttoptr (i64 1864693252705 to ptr), align 1
  store i8 %t2884.i.i, ptr inttoptr (i64 1864693252706 to ptr), align 2
  %ld2900.i.i = load i8, ptr inttoptr (i64 1864693252705 to ptr), align 1
  %249 = and i8 %ld2900.i.i, 1
  %ld2904.i.i = load i8, ptr inttoptr (i64 1864693252701 to ptr), align 1
  %250 = shl i8 %ld2904.i.i, 1
  %251 = and i8 %250, 2
  %op2915.i.i2499 = or disjoint i8 %251, %249
  %ld2918.i.i = load i8, ptr inttoptr (i64 1864693252703 to ptr), align 1
  %252 = shl i8 %ld2918.i.i, 2
  %253 = and i8 %252, 4
  %op2929.i.i2500 = or disjoint i8 %op2915.i.i2499, %253
  store i8 %op2929.i.i2500, ptr inttoptr (i64 1864693252707 to ptr), align 1
  store i8 %op2929.i.i2500, ptr inttoptr (i64 1864693252708 to ptr), align 4
  store i32 0, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252915 to ptr), align 1
  %ld2961.i.i = load i8, ptr inttoptr (i64 1864693252482 to ptr), align 2
  %254 = and i8 %ld2961.i.i, 1
  %cmp2964.i.i.not = icmp eq i8 %254, 0
  br i1 %cmp2964.i.i.not, label %ifend3049.i.i, label %ifend3008.i.i

ifend3008.i.i:                                    ; preds = %ifend2774.i.i
  %ld2970.i.i = load i8, ptr inttoptr (i64 1864693252707 to ptr), align 1
  %255 = and i8 %ld2970.i.i, 15
  %t2976.i.i = zext nneg i8 %255 to i32
  store i32 %t2976.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %t2976.i.i, ptr inttoptr (i64 1864693252916 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252915 to ptr), align 1
  br label %ifend3049.i.i

ifend3049.i.i:                                    ; preds = %ifend2774.i.i, %ifend3008.i.i
  %vid750.i.i.0 = phi i32 [ %t2976.i.i, %ifend3008.i.i ], [ 0, %ifend2774.i.i ]
  %component_id_id750.i.i.0 = phi i64 [ 104, %ifend3008.i.i ], [ 0, %ifend2774.i.i ]
  %component_top_id_id750.i.i.0 = phi i64 [ 7846444922247638524, %ifend3008.i.i ], [ 0, %ifend2774.i.i ]
  %ld3051.i.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3057.i.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %bz.i.i = icmp eq i32 %ld3057.i.i, 0
  %narrow2501 = call i32 @llvm.umax.i32(i32 %ld3057.i.i, i32 1)
  %256 = urem i32 %ld3051.i.i, %narrow2501
  %rz.i.i.v = select i1 %bz.i.i, i32 %ld3051.i.i, i32 %256
  store i32 %rz.i.i.v, ptr inttoptr (i64 1864693252709 to ptr), align 1
  store i32 %rz.i.i.v, ptr inttoptr (i64 1864693252713 to ptr), align 1
  %ld3092.i.i = load i8, ptr inttoptr (i64 1864693252488 to ptr), align 8
  %257 = and i8 %ld3092.i.i, 1
  %cmp3095.i.i.not = icmp eq i8 %257, 0
  br i1 %cmp3095.i.i.not, label %ifend3180.i.i, label %then3098.i.i

then3098.i.i:                                     ; preds = %ifend3049.i.i
  %ld3101.i.i = load i32, ptr inttoptr (i64 1864693252709 to ptr), align 1
  %cmp3122.i.i.not = icmp eq i32 %vid750.i.i.0, %ld3101.i.i
  %or.cond2565 = select i1 %cmp2964.i.i.not, i1 true, i1 %cmp3122.i.i.not
  br i1 %or.cond2565, label %ifend3139.i.i, label %then3128.i.i

then3128.i.i:                                     ; preds = %then3098.i.i
  %z3118.i.i = zext i32 %ld3101.i.i to i64
  %z3115.i.i = zext nneg i32 %vid750.i.i.0 to i64
  store i64 %component_id_id750.i.i.0, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 109, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.i.0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z3115.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z3118.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend3139.i.i

ifend3139.i.i:                                    ; preds = %then3098.i.i, %then3128.i.i
  %op3148.i.i2502 = or i32 %ld3101.i.i, %vid750.i.i.0
  store i32 %ld3101.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3101.i.i, ptr inttoptr (i64 1864693252891 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252890 to ptr), align 2
  br label %ifend3180.i.i

ifend3180.i.i:                                    ; preds = %ifend3049.i.i, %ifend3139.i.i
  %vid750.i.i.1 = phi i32 [ %op3148.i.i2502, %ifend3139.i.i ], [ %vid750.i.i.0, %ifend3049.i.i ]
  %component_id_id750.i.i.1 = phi i64 [ 109, %ifend3139.i.i ], [ %component_id_id750.i.i.0, %ifend3049.i.i ]
  %component_top_id_id750.i.i.1 = phi i64 [ 7846444922247638524, %ifend3139.i.i ], [ %component_top_id_id750.i.i.0, %ifend3049.i.i ]
  %ld3182.i.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3188.i.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %bz3201.i.i = icmp eq i32 %ld3188.i.i, 0
  %narrow2503 = call i32 @llvm.umax.i32(i32 %ld3188.i.i, i32 1)
  %258 = udiv i32 %ld3182.i.i, %narrow2503
  %narrow2504 = select i1 %bz3201.i.i, i32 0, i32 %258
  store i32 %narrow2504, ptr inttoptr (i64 1864693252717 to ptr), align 1
  store i32 %narrow2504, ptr inttoptr (i64 1864693252721 to ptr), align 1
  %ld3225.i.i = load i8, ptr inttoptr (i64 1864693252486 to ptr), align 2
  %259 = and i8 %ld3225.i.i, 1
  %cmp3228.i.i.not = icmp eq i8 %259, 0
  br i1 %cmp3228.i.i.not, label %ifend3313.i.i, label %then3231.i.i

then3231.i.i:                                     ; preds = %ifend3180.i.i
  %ld3234.i.i = load i32, ptr inttoptr (i64 1864693252717 to ptr), align 1
  %cmp3242.i.i.not = icmp eq i64 %component_id_id750.i.i.1, 0
  %cmp3255.i.i.not = icmp eq i32 %vid750.i.i.1, %ld3234.i.i
  %or.cond2566 = select i1 %cmp3242.i.i.not, i1 true, i1 %cmp3255.i.i.not
  br i1 %or.cond2566, label %ifend3272.i.i, label %then3261.i.i

then3261.i.i:                                     ; preds = %then3231.i.i
  %z3251.i.i = zext i32 %ld3234.i.i to i64
  %z3248.i.i = zext i32 %vid750.i.i.1 to i64
  store i64 %component_id_id750.i.i.1, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 108, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.i.1, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z3248.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z3251.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend3272.i.i

ifend3272.i.i:                                    ; preds = %then3231.i.i, %then3261.i.i
  %op3281.i.i2505 = or i32 %ld3234.i.i, %vid750.i.i.1
  store i32 %ld3234.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3234.i.i, ptr inttoptr (i64 1864693252901 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252900 to ptr), align 4
  br label %ifend3313.i.i

ifend3313.i.i:                                    ; preds = %ifend3180.i.i, %ifend3272.i.i
  %vid750.i.i.2 = phi i32 [ %op3281.i.i2505, %ifend3272.i.i ], [ %vid750.i.i.1, %ifend3180.i.i ]
  %component_id_id750.i.i.2 = phi i64 [ 108, %ifend3272.i.i ], [ %component_id_id750.i.i.1, %ifend3180.i.i ]
  %component_top_id_id750.i.i.2 = phi i64 [ 7846444922247638524, %ifend3272.i.i ], [ %component_top_id_id750.i.i.1, %ifend3180.i.i ]
  %ld3315.i.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3319.i.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %op3324.i.i.narrow = mul i32 %ld3319.i.i, %ld3315.i.i
  store i32 %op3324.i.i.narrow, ptr inttoptr (i64 1864693252725 to ptr), align 1
  store i32 %op3324.i.i.narrow, ptr inttoptr (i64 1864693252729 to ptr), align 1
  %ld3343.i.i = load i8, ptr inttoptr (i64 1864693252484 to ptr), align 4
  %260 = and i8 %ld3343.i.i, 1
  %cmp3346.i.i.not = icmp eq i8 %260, 0
  br i1 %cmp3346.i.i.not, label %ifend3431.i.i, label %then3349.i.i

then3349.i.i:                                     ; preds = %ifend3313.i.i
  %ld3352.i.i = load i32, ptr inttoptr (i64 1864693252725 to ptr), align 1
  %cmp3360.i.i.not = icmp eq i64 %component_id_id750.i.i.2, 0
  %cmp3373.i.i.not = icmp eq i32 %vid750.i.i.2, %ld3352.i.i
  %or.cond2567 = select i1 %cmp3360.i.i.not, i1 true, i1 %cmp3373.i.i.not
  br i1 %or.cond2567, label %ifend3390.i.i, label %then3379.i.i

then3379.i.i:                                     ; preds = %then3349.i.i
  %z3369.i.i = zext i32 %ld3352.i.i to i64
  %z3366.i.i = zext i32 %vid750.i.i.2 to i64
  store i64 %component_id_id750.i.i.2, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 107, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.i.2, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z3366.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z3369.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend3390.i.i

ifend3390.i.i:                                    ; preds = %then3349.i.i, %then3379.i.i
  %op3399.i.i2506 = or i32 %ld3352.i.i, %vid750.i.i.2
  store i32 %ld3352.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3352.i.i, ptr inttoptr (i64 1864693252911 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252910 to ptr), align 2
  br label %ifend3431.i.i

ifend3431.i.i:                                    ; preds = %ifend3313.i.i, %ifend3390.i.i
  %vid750.i.i.3 = phi i32 [ %op3399.i.i2506, %ifend3390.i.i ], [ %vid750.i.i.2, %ifend3313.i.i ]
  %component_id_id750.i.i.3 = phi i64 [ 107, %ifend3390.i.i ], [ %component_id_id750.i.i.2, %ifend3313.i.i ]
  %component_top_id_id750.i.i.3 = phi i64 [ 7846444922247638524, %ifend3390.i.i ], [ %component_top_id_id750.i.i.2, %ifend3313.i.i ]
  %ld3433.i.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3438.i.i = load i8, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %261 = and i8 %ld3438.i.i, 31
  %m3440.i.i = zext nneg i8 %261 to i32
  %asr.i.i = ashr i32 %ld3433.i.i, %m3440.i.i
  store i32 %asr.i.i, ptr inttoptr (i64 1864693252733 to ptr), align 1
  store i32 %asr.i.i, ptr inttoptr (i64 1864693252737 to ptr), align 1
  %ld3463.i.i = load i8, ptr inttoptr (i64 1864693252480 to ptr), align 128
  %262 = and i8 %ld3463.i.i, 1
  %cmp3466.i.i.not = icmp eq i8 %262, 0
  br i1 %cmp3466.i.i.not, label %ifend3551.i.i, label %then3469.i.i

then3469.i.i:                                     ; preds = %ifend3431.i.i
  %ld3472.i.i = load i32, ptr inttoptr (i64 1864693252733 to ptr), align 1
  %cmp3480.i.i.not = icmp eq i64 %component_id_id750.i.i.3, 0
  %cmp3493.i.i.not = icmp eq i32 %vid750.i.i.3, %ld3472.i.i
  %or.cond2568 = select i1 %cmp3480.i.i.not, i1 true, i1 %cmp3493.i.i.not
  br i1 %or.cond2568, label %ifend3510.i.i, label %then3499.i.i

then3499.i.i:                                     ; preds = %then3469.i.i
  %z3489.i.i = zext i32 %ld3472.i.i to i64
  %z3486.i.i = zext i32 %vid750.i.i.3 to i64
  store i64 %component_id_id750.i.i.3, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 102, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.i.3, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z3486.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z3489.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend3510.i.i

ifend3510.i.i:                                    ; preds = %then3469.i.i, %then3499.i.i
  %op3519.i.i2507 = or i32 %ld3472.i.i, %vid750.i.i.3
  store i32 %ld3472.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3472.i.i, ptr inttoptr (i64 1864693252906 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252905 to ptr), align 1
  br label %ifend3551.i.i

ifend3551.i.i:                                    ; preds = %ifend3431.i.i, %ifend3510.i.i
  %vid750.i.i.4 = phi i32 [ %op3519.i.i2507, %ifend3510.i.i ], [ %vid750.i.i.3, %ifend3431.i.i ]
  %component_id_id750.i.i.4 = phi i64 [ 102, %ifend3510.i.i ], [ %component_id_id750.i.i.3, %ifend3431.i.i ]
  %component_top_id_id750.i.i.4 = phi i64 [ 7846444922247638524, %ifend3510.i.i ], [ %component_top_id_id750.i.i.3, %ifend3431.i.i ]
  %ld3553.i.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3557.i.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %263 = and i32 %ld3557.i.i, 31
  %shr3562.i.i = lshr i32 %ld3553.i.i, %263
  store i32 %shr3562.i.i, ptr inttoptr (i64 1864693252741 to ptr), align 1
  store i32 %shr3562.i.i, ptr inttoptr (i64 1864693252745 to ptr), align 1
  %ld3581.i.i = load i8, ptr inttoptr (i64 1864693252478 to ptr), align 2
  %264 = and i8 %ld3581.i.i, 1
  %cmp3584.i.i.not = icmp eq i8 %264, 0
  br i1 %cmp3584.i.i.not, label %ifend3669.i.i, label %then3587.i.i

then3587.i.i:                                     ; preds = %ifend3551.i.i
  %ld3590.i.i = load i32, ptr inttoptr (i64 1864693252741 to ptr), align 1
  %cmp3598.i.i.not = icmp eq i64 %component_id_id750.i.i.4, 0
  %cmp3611.i.i.not = icmp eq i32 %vid750.i.i.4, %ld3590.i.i
  %or.cond2569 = select i1 %cmp3598.i.i.not, i1 true, i1 %cmp3611.i.i.not
  br i1 %or.cond2569, label %ifend3628.i.i, label %then3617.i.i

then3617.i.i:                                     ; preds = %then3587.i.i
  %z3607.i.i = zext i32 %ld3590.i.i to i64
  %z3604.i.i = zext i32 %vid750.i.i.4 to i64
  store i64 %component_id_id750.i.i.4, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 101, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.i.4, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z3604.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z3607.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend3628.i.i

ifend3628.i.i:                                    ; preds = %then3587.i.i, %then3617.i.i
  %op3637.i.i2508 = or i32 %ld3590.i.i, %vid750.i.i.4
  store i32 %ld3590.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3590.i.i, ptr inttoptr (i64 1864693252896 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252895 to ptr), align 1
  br label %ifend3669.i.i

ifend3669.i.i:                                    ; preds = %ifend3551.i.i, %ifend3628.i.i
  %vid750.i.i.5 = phi i32 [ %op3637.i.i2508, %ifend3628.i.i ], [ %vid750.i.i.4, %ifend3551.i.i ]
  %component_id_id750.i.i.5 = phi i64 [ 101, %ifend3628.i.i ], [ %component_id_id750.i.i.4, %ifend3551.i.i ]
  %component_top_id_id750.i.i.5 = phi i64 [ 7846444922247638524, %ifend3628.i.i ], [ %component_top_id_id750.i.i.4, %ifend3551.i.i ]
  %ld3671.i.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3675.i.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %265 = and i32 %ld3675.i.i, 31
  %shl3681.i.i = shl i32 %ld3671.i.i, %265
  store i32 %shl3681.i.i, ptr inttoptr (i64 1864693252749 to ptr), align 1
  store i32 %shl3681.i.i, ptr inttoptr (i64 1864693252753 to ptr), align 1
  %ld3700.i.i = load i8, ptr inttoptr (i64 1864693252472 to ptr), align 8
  %266 = and i8 %ld3700.i.i, 1
  %cmp3703.i.i.not = icmp eq i8 %266, 0
  br i1 %cmp3703.i.i.not, label %ifend3788.i.i, label %then3706.i.i

then3706.i.i:                                     ; preds = %ifend3669.i.i
  %ld3709.i.i = load i32, ptr inttoptr (i64 1864693252749 to ptr), align 1
  %cmp3717.i.i.not = icmp eq i64 %component_id_id750.i.i.5, 0
  %cmp3730.i.i.not = icmp eq i32 %vid750.i.i.5, %ld3709.i.i
  %or.cond2570 = select i1 %cmp3717.i.i.not, i1 true, i1 %cmp3730.i.i.not
  br i1 %or.cond2570, label %ifend3747.i.i, label %then3736.i.i

then3736.i.i:                                     ; preds = %then3706.i.i
  %z3726.i.i = zext i32 %ld3709.i.i to i64
  %z3723.i.i = zext i32 %vid750.i.i.5 to i64
  store i64 %component_id_id750.i.i.5, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 100, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.i.5, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z3723.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z3726.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend3747.i.i

ifend3747.i.i:                                    ; preds = %then3706.i.i, %then3736.i.i
  %op3756.i.i2509 = or i32 %ld3709.i.i, %vid750.i.i.5
  store i32 %ld3709.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3709.i.i, ptr inttoptr (i64 1864693252886 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252885 to ptr), align 1
  br label %ifend3788.i.i

ifend3788.i.i:                                    ; preds = %ifend3669.i.i, %ifend3747.i.i
  %vid750.i.i.6 = phi i32 [ %op3756.i.i2509, %ifend3747.i.i ], [ %vid750.i.i.5, %ifend3669.i.i ]
  %component_id_id750.i.i.6 = phi i64 [ 100, %ifend3747.i.i ], [ %component_id_id750.i.i.5, %ifend3669.i.i ]
  %component_top_id_id750.i.i.6 = phi i64 [ 7846444922247638524, %ifend3747.i.i ], [ %component_top_id_id750.i.i.5, %ifend3669.i.i ]
  %ld3790.i.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3796.i.i = load i32, ptr inttoptr (i64 1864693252598 to ptr), align 2
  %add.narrowed2510 = add i32 %ld3796.i.i, %ld3790.i.i
  %add.narrowed.overflow2511 = icmp ult i32 %add.narrowed2510, %ld3790.i.i
  store i32 %add.narrowed2510, ptr inttoptr (i64 1864693252757 to ptr), align 1
  store i32 %add.narrowed2510, ptr inttoptr (i64 1864693252761 to ptr), align 1
  %t3839.i.i = zext i1 %add.narrowed.overflow2511 to i8
  store i8 %t3839.i.i, ptr inttoptr (i64 1864693253259 to ptr), align 1
  %ld3841.i.i = load i8, ptr inttoptr (i64 1864693252468 to ptr), align 4
  %267 = and i8 %ld3841.i.i, 1
  %cmp3844.i.i.not = icmp eq i8 %267, 0
  br i1 %cmp3844.i.i.not, label %ifend3929.i.i, label %then3847.i.i

then3847.i.i:                                     ; preds = %ifend3788.i.i
  %ld3850.i.i = load i32, ptr inttoptr (i64 1864693252757 to ptr), align 1
  %cmp3858.i.i.not = icmp eq i64 %component_id_id750.i.i.6, 0
  %cmp3871.i.i.not = icmp eq i32 %vid750.i.i.6, %ld3850.i.i
  %or.cond2571 = select i1 %cmp3858.i.i.not, i1 true, i1 %cmp3871.i.i.not
  br i1 %or.cond2571, label %ifend3888.i.i, label %then3877.i.i

then3877.i.i:                                     ; preds = %then3847.i.i
  %z3867.i.i = zext i32 %ld3850.i.i to i64
  %z3864.i.i = zext i32 %vid750.i.i.6 to i64
  store i64 %component_id_id750.i.i.6, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 92, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.i.6, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z3864.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z3867.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend3888.i.i

ifend3888.i.i:                                    ; preds = %then3847.i.i, %then3877.i.i
  %op3897.i.i2512 = or i32 %ld3850.i.i, %vid750.i.i.6
  store i32 %ld3850.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3850.i.i, ptr inttoptr (i64 1864693252866 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252865 to ptr), align 1
  br label %ifend3929.i.i

ifend3929.i.i:                                    ; preds = %ifend3788.i.i, %ifend3888.i.i
  %vid750.i.i.7 = phi i32 [ %op3897.i.i2512, %ifend3888.i.i ], [ %vid750.i.i.6, %ifend3788.i.i ]
  %component_id_id750.i.i.7 = phi i64 [ 92, %ifend3888.i.i ], [ %component_id_id750.i.i.6, %ifend3788.i.i ]
  %component_top_id_id750.i.i.7 = phi i64 [ 7846444922247638524, %ifend3888.i.i ], [ %component_top_id_id750.i.i.6, %ifend3788.i.i ]
  %ld3931.i.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld3937.i.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %add.narrowed2513 = add i32 %ld3937.i.i, %ld3931.i.i
  %add.narrowed.overflow2514 = icmp ult i32 %add.narrowed2513, %ld3931.i.i
  store i32 %add.narrowed2513, ptr inttoptr (i64 1864693252765 to ptr), align 1
  store i32 %add.narrowed2513, ptr inttoptr (i64 1864693252769 to ptr), align 1
  %t3980.i.i = zext i1 %add.narrowed.overflow2514 to i8
  store i8 %t3980.i.i, ptr inttoptr (i64 1864693253258 to ptr), align 2
  %ld3982.i.i = load i8, ptr inttoptr (i64 1864693252466 to ptr), align 2
  %268 = and i8 %ld3982.i.i, 1
  %cmp3985.i.i.not = icmp eq i8 %268, 0
  br i1 %cmp3985.i.i.not, label %ifend4070.i.i, label %then3988.i.i

then3988.i.i:                                     ; preds = %ifend3929.i.i
  %ld3991.i.i = load i32, ptr inttoptr (i64 1864693252765 to ptr), align 1
  %cmp3999.i.i.not = icmp eq i64 %component_id_id750.i.i.7, 0
  %cmp4012.i.i.not = icmp eq i32 %vid750.i.i.7, %ld3991.i.i
  %or.cond2572 = select i1 %cmp3999.i.i.not, i1 true, i1 %cmp4012.i.i.not
  br i1 %or.cond2572, label %ifend4029.i.i, label %then4018.i.i

then4018.i.i:                                     ; preds = %then3988.i.i
  %z4008.i.i = zext i32 %ld3991.i.i to i64
  %z4005.i.i = zext i32 %vid750.i.i.7 to i64
  store i64 %component_id_id750.i.i.7, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 91, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.i.7, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z4005.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z4008.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend4029.i.i

ifend4029.i.i:                                    ; preds = %then3988.i.i, %then4018.i.i
  %op4038.i.i2515 = or i32 %ld3991.i.i, %vid750.i.i.7
  store i32 %ld3991.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld3991.i.i, ptr inttoptr (i64 1864693252856 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252855 to ptr), align 1
  br label %ifend4070.i.i

ifend4070.i.i:                                    ; preds = %ifend3929.i.i, %ifend4029.i.i
  %vid750.i.i.8 = phi i32 [ %op4038.i.i2515, %ifend4029.i.i ], [ %vid750.i.i.7, %ifend3929.i.i ]
  %component_id_id750.i.i.8 = phi i64 [ 91, %ifend4029.i.i ], [ %component_id_id750.i.i.7, %ifend3929.i.i ]
  %component_top_id_id750.i.i.8 = phi i64 [ 7846444922247638524, %ifend4029.i.i ], [ %component_top_id_id750.i.i.7, %ifend3929.i.i ]
  %ld4072.i.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld4076.i.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %op4081.i.i2516 = xor i32 %ld4076.i.i, %ld4072.i.i
  store i32 %op4081.i.i2516, ptr inttoptr (i64 1864693252773 to ptr), align 1
  store i32 %op4081.i.i2516, ptr inttoptr (i64 1864693252777 to ptr), align 1
  %ld4100.i.i = load i8, ptr inttoptr (i64 1864693252470 to ptr), align 2
  %269 = and i8 %ld4100.i.i, 1
  %cmp4103.i.i.not = icmp eq i8 %269, 0
  br i1 %cmp4103.i.i.not, label %ifend4188.i.i, label %then4106.i.i

then4106.i.i:                                     ; preds = %ifend4070.i.i
  %ld4109.i.i = load i32, ptr inttoptr (i64 1864693252773 to ptr), align 1
  %cmp4117.i.i.not = icmp eq i64 %component_id_id750.i.i.8, 0
  %cmp4130.i.i.not = icmp eq i32 %vid750.i.i.8, %ld4109.i.i
  %or.cond2573 = select i1 %cmp4117.i.i.not, i1 true, i1 %cmp4130.i.i.not
  br i1 %or.cond2573, label %ifend4147.i.i, label %then4136.i.i

then4136.i.i:                                     ; preds = %then4106.i.i
  %z4126.i.i = zext i32 %ld4109.i.i to i64
  %z4123.i.i = zext i32 %vid750.i.i.8 to i64
  store i64 %component_id_id750.i.i.8, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 98, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.i.8, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z4123.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z4126.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend4147.i.i

ifend4147.i.i:                                    ; preds = %then4106.i.i, %then4136.i.i
  %op4156.i.i2517 = or i32 %ld4109.i.i, %vid750.i.i.8
  store i32 %ld4109.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld4109.i.i, ptr inttoptr (i64 1864693252876 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252875 to ptr), align 1
  br label %ifend4188.i.i

ifend4188.i.i:                                    ; preds = %ifend4070.i.i, %ifend4147.i.i
  %vid750.i.i.9 = phi i32 [ %op4156.i.i2517, %ifend4147.i.i ], [ %vid750.i.i.8, %ifend4070.i.i ]
  %component_id_id750.i.i.9 = phi i64 [ 98, %ifend4147.i.i ], [ %component_id_id750.i.i.8, %ifend4070.i.i ]
  %component_top_id_id750.i.i.9 = phi i64 [ 7846444922247638524, %ifend4147.i.i ], [ %component_top_id_id750.i.i.8, %ifend4070.i.i ]
  %ld4190.i.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %270 = xor i32 %ld4190.i.i, -1
  store i32 %270, ptr inttoptr (i64 1864693252781 to ptr), align 1
  store i32 %270, ptr inttoptr (i64 1864693252785 to ptr), align 1
  %ld4212.i.i = load i32, ptr inttoptr (i64 1864693252781 to ptr), align 1
  %ld4216.i.i = load i32, ptr inttoptr (i64 1864693252606 to ptr), align 2
  %op4221.i.i2518 = and i32 %ld4216.i.i, %ld4212.i.i
  %271 = xor i32 %op4221.i.i2518, -1
  store i32 %271, ptr inttoptr (i64 1864693252789 to ptr), align 1
  store i32 %271, ptr inttoptr (i64 1864693252793 to ptr), align 1
  %ld4242.i.i = load i32, ptr inttoptr (i64 1864693252789 to ptr), align 1
  %272 = xor i32 %ld4242.i.i, -1
  store i32 %272, ptr inttoptr (i64 1864693252797 to ptr), align 1
  store i32 %272, ptr inttoptr (i64 1864693252801 to ptr), align 1
  %ld4264.i.i = load i8, ptr inttoptr (i64 1864693252464 to ptr), align 16
  %273 = and i8 %ld4264.i.i, 1
  %cmp4267.i.i.not = icmp eq i8 %273, 0
  br i1 %cmp4267.i.i.not, label %ifend4352.i.i, label %then4270.i.i

then4270.i.i:                                     ; preds = %ifend4188.i.i
  %ld4273.i.i = load i32, ptr inttoptr (i64 1864693252797 to ptr), align 1
  %cmp4281.i.i.not = icmp eq i64 %component_id_id750.i.i.9, 0
  %cmp4294.i.i.not = icmp eq i32 %vid750.i.i.9, %ld4273.i.i
  %or.cond2574 = select i1 %cmp4281.i.i.not, i1 true, i1 %cmp4294.i.i.not
  br i1 %or.cond2574, label %ifend4311.i.i, label %then4300.i.i

then4300.i.i:                                     ; preds = %then4270.i.i
  %z4290.i.i = zext i32 %ld4273.i.i to i64
  %z4287.i.i = zext i32 %vid750.i.i.9 to i64
  store i64 %component_id_id750.i.i.9, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 87, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.i.9, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z4287.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z4290.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend4311.i.i

ifend4311.i.i:                                    ; preds = %then4270.i.i, %then4300.i.i
  %op4320.i.i2519 = or i32 %ld4273.i.i, %vid750.i.i.9
  store i32 %ld4273.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld4273.i.i, ptr inttoptr (i64 1864693252851 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252850 to ptr), align 2
  br label %ifend4352.i.i

ifend4352.i.i:                                    ; preds = %ifend4188.i.i, %ifend4311.i.i
  %vid750.i.i.10 = phi i32 [ %op4320.i.i2519, %ifend4311.i.i ], [ %vid750.i.i.9, %ifend4188.i.i ]
  %component_id_id750.i.i.10 = phi i64 [ 87, %ifend4311.i.i ], [ %component_id_id750.i.i.9, %ifend4188.i.i ]
  %component_top_id_id750.i.i.10 = phi i64 [ 7846444922247638524, %ifend4311.i.i ], [ %component_top_id_id750.i.i.9, %ifend4188.i.i ]
  %ld4354.i.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld4358.i.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %op4363.i.i2520 = and i32 %ld4358.i.i, %ld4354.i.i
  %274 = xor i32 %op4363.i.i2520, -1
  store i32 %274, ptr inttoptr (i64 1864693252805 to ptr), align 1
  store i32 %274, ptr inttoptr (i64 1864693252809 to ptr), align 1
  %ld4384.i.i = load i32, ptr inttoptr (i64 1864693252805 to ptr), align 1
  %275 = xor i32 %ld4384.i.i, -1
  store i32 %275, ptr inttoptr (i64 1864693252813 to ptr), align 1
  store i32 %275, ptr inttoptr (i64 1864693252817 to ptr), align 1
  %ld4406.i.i = load i8, ptr inttoptr (i64 1864693252462 to ptr), align 2
  %276 = and i8 %ld4406.i.i, 1
  %cmp4409.i.i.not = icmp eq i8 %276, 0
  br i1 %cmp4409.i.i.not, label %ifend4494.i.i, label %then4412.i.i

then4412.i.i:                                     ; preds = %ifend4352.i.i
  %ld4415.i.i = load i32, ptr inttoptr (i64 1864693252813 to ptr), align 1
  %cmp4423.i.i.not = icmp eq i64 %component_id_id750.i.i.10, 0
  %cmp4436.i.i.not = icmp eq i32 %vid750.i.i.10, %ld4415.i.i
  %or.cond2575 = select i1 %cmp4423.i.i.not, i1 true, i1 %cmp4436.i.i.not
  br i1 %or.cond2575, label %ifend4453.i.i, label %then4442.i.i

then4442.i.i:                                     ; preds = %then4412.i.i
  %z4432.i.i = zext i32 %ld4415.i.i to i64
  %z4429.i.i = zext i32 %vid750.i.i.10 to i64
  store i64 %component_id_id750.i.i.10, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 86, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.i.10, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z4429.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z4432.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend4453.i.i

ifend4453.i.i:                                    ; preds = %then4412.i.i, %then4442.i.i
  %op4462.i.i2521 = or i32 %ld4415.i.i, %vid750.i.i.10
  store i32 %ld4415.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld4415.i.i, ptr inttoptr (i64 1864693252861 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252860 to ptr), align 4
  br label %ifend4494.i.i

ifend4494.i.i:                                    ; preds = %ifend4352.i.i, %ifend4453.i.i
  %vid750.i.i.11 = phi i32 [ %op4462.i.i2521, %ifend4453.i.i ], [ %vid750.i.i.10, %ifend4352.i.i ]
  %component_id_id750.i.i.11 = phi i64 [ 86, %ifend4453.i.i ], [ %component_id_id750.i.i.10, %ifend4352.i.i ]
  %component_top_id_id750.i.i.11 = phi i64 [ 7846444922247638524, %ifend4453.i.i ], [ %component_top_id_id750.i.i.10, %ifend4352.i.i ]
  %ld4496.i.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %277 = xor i32 %ld4496.i.i, -1
  store i32 %277, ptr inttoptr (i64 1864693252821 to ptr), align 1
  store i32 %277, ptr inttoptr (i64 1864693252825 to ptr), align 1
  %ld4518.i.i = load i32, ptr inttoptr (i64 1864693252821 to ptr), align 1
  %ld4522.i.i = load i32, ptr inttoptr (i64 1864693252614 to ptr), align 2
  %op4527.i.i2522 = and i32 %ld4522.i.i, %ld4518.i.i
  %278 = xor i32 %op4527.i.i2522, -1
  store i32 %278, ptr inttoptr (i64 1864693252829 to ptr), align 1
  store i32 %278, ptr inttoptr (i64 1864693252833 to ptr), align 1
  %ld4548.i.i = load i8, ptr inttoptr (i64 1864693252460 to ptr), align 4
  %279 = and i8 %ld4548.i.i, 1
  %cmp4551.i.i.not = icmp eq i8 %279, 0
  br i1 %cmp4551.i.i.not, label %ifend4636.i.i, label %then4554.i.i

then4554.i.i:                                     ; preds = %ifend4494.i.i
  %ld4557.i.i = load i32, ptr inttoptr (i64 1864693252829 to ptr), align 1
  %cmp4565.i.i.not = icmp eq i64 %component_id_id750.i.i.11, 0
  %cmp4578.i.i.not = icmp eq i32 %vid750.i.i.11, %ld4557.i.i
  %or.cond2576 = select i1 %cmp4565.i.i.not, i1 true, i1 %cmp4578.i.i.not
  br i1 %or.cond2576, label %ifend4595.i.i, label %then4584.i.i

then4584.i.i:                                     ; preds = %then4554.i.i
  %z4574.i.i = zext i32 %ld4557.i.i to i64
  %z4571.i.i = zext i32 %vid750.i.i.11 to i64
  store i64 %component_id_id750.i.i.11, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 85, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.i.11, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z4571.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z4574.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend4595.i.i

ifend4595.i.i:                                    ; preds = %then4554.i.i, %then4584.i.i
  %op4604.i.i2523 = or i32 %ld4557.i.i, %vid750.i.i.11
  store i32 %ld4557.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld4557.i.i, ptr inttoptr (i64 1864693252871 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252870 to ptr), align 2
  br label %ifend4636.i.i

ifend4636.i.i:                                    ; preds = %ifend4494.i.i, %ifend4595.i.i
  %vid750.i.i.12 = phi i32 [ %op4604.i.i2523, %ifend4595.i.i ], [ %vid750.i.i.11, %ifend4494.i.i ]
  %component_id_id750.i.i.12 = phi i64 [ 85, %ifend4595.i.i ], [ %component_id_id750.i.i.11, %ifend4494.i.i ]
  %component_top_id_id750.i.i.12 = phi i64 [ 7846444922247638524, %ifend4595.i.i ], [ %component_top_id_id750.i.i.11, %ifend4494.i.i ]
  %ld4638.i.i = load i32, ptr inttoptr (i64 1864693252685 to ptr), align 1
  %ld4642.i.i = load i32, ptr inttoptr (i64 1864693252582 to ptr), align 2
  %op4647.i.i2524 = and i32 %ld4642.i.i, %ld4638.i.i
  %280 = xor i32 %op4647.i.i2524, -1
  store i32 %280, ptr inttoptr (i64 1864693252837 to ptr), align 1
  store i32 %280, ptr inttoptr (i64 1864693252841 to ptr), align 1
  %ld4668.i.i = load i8, ptr inttoptr (i64 1864693252458 to ptr), align 2
  %281 = and i8 %ld4668.i.i, 1
  %cmp4671.i.i.not = icmp eq i8 %281, 0
  br i1 %cmp4671.i.i.not, label %ifend4756.i.i, label %then4674.i.i

then4674.i.i:                                     ; preds = %ifend4636.i.i
  %ld4677.i.i = load i32, ptr inttoptr (i64 1864693252837 to ptr), align 1
  %cmp4685.i.i.not = icmp eq i64 %component_id_id750.i.i.12, 0
  %cmp4698.i.i.not = icmp eq i32 %vid750.i.i.12, %ld4677.i.i
  %or.cond2577 = select i1 %cmp4685.i.i.not, i1 true, i1 %cmp4698.i.i.not
  br i1 %or.cond2577, label %ifend4715.i.i, label %then4704.i.i

then4704.i.i:                                     ; preds = %then4674.i.i
  %z4694.i.i = zext i32 %ld4677.i.i to i64
  %z4691.i.i = zext i32 %vid750.i.i.12 to i64
  store i64 %component_id_id750.i.i.12, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 93, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 %component_top_id_id750.i.i.12, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 7846444922247638524, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 42, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z4691.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z4694.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend4715.i.i

ifend4715.i.i:                                    ; preds = %then4674.i.i, %then4704.i.i
  store i32 %ld4677.i.i, ptr inttoptr (i64 1864693252846 to ptr), align 2
  store i32 %ld4677.i.i, ptr inttoptr (i64 1864693252881 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252845 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252880 to ptr), align 16
  br label %ifend4756.i.i

ifend4756.i.i:                                    ; preds = %ifend4636.i.i, %ifend4715.i.i
  %ld4758.i.i = load i8, ptr inttoptr (i64 1864693252514 to ptr), align 2
  %282 = and i8 %ld4758.i.i, 1
  %cmp4761.i.i.not = icmp eq i8 %282, 0
  br i1 %cmp4761.i.i.not, label %ifend4846.i.i, label %then4764.i.i

then4764.i.i:                                     ; preds = %ifend4756.i.i
  %ld4767.i.i = load i32, ptr inttoptr (i64 1864693252846 to ptr), align 2
  %cmp4775.i.i.not = icmp eq i64 %component_id_id877.i.i.3, 0
  %cmp4788.i.i.not = icmp eq i32 %vid877.i.i.3, %ld4767.i.i
  %or.cond2578 = select i1 %cmp4775.i.i.not, i1 true, i1 %cmp4788.i.i.not
  br i1 %or.cond2578, label %ifend4805.i.i, label %then4794.i.i

then4794.i.i:                                     ; preds = %then4764.i.i
  %z4784.i.i = zext i32 %ld4767.i.i to i64
  %z4781.i.i = zext i32 %vid877.i.i.3 to i64
  store i64 %component_id_id877.i.i.3, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 12, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 111, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z4781.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z4784.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend4805.i.i

ifend4805.i.i:                                    ; preds = %then4764.i.i, %then4794.i.i
  %op4814.i.i2525 = or i32 %ld4767.i.i, %vid877.i.i.3
  store i32 %ld4767.i.i, ptr inttoptr (i64 1864693252973 to ptr), align 1
  store i32 %ld4767.i.i, ptr inttoptr (i64 1864693252998 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252997 to ptr), align 1
  br label %ifend4846.i.i

ifend4846.i.i:                                    ; preds = %ifend4756.i.i, %ifend4805.i.i
  %vid877.i.i.4 = phi i32 [ %op4814.i.i2525, %ifend4805.i.i ], [ %vid877.i.i.3, %ifend4756.i.i ]
  %component_id_id877.i.i.4 = phi i64 [ 12, %ifend4805.i.i ], [ %component_id_id877.i.i.3, %ifend4756.i.i ]
  %ld4848.i.i = load i8, ptr inttoptr (i64 1864693252670 to ptr), align 2
  %283 = and i8 %ld4848.i.i, 7
  store i8 %283, ptr inttoptr (i64 1864693252920 to ptr), align 8
  store i8 %283, ptr inttoptr (i64 1864693252921 to ptr), align 1
  %ld4869.i.i = load i8, ptr inttoptr (i64 1864693252920 to ptr), align 8
  %284 = and i8 %ld4869.i.i, 7
  %ld4873.i.i = load i8, ptr inttoptr (i64 1864693252494 to ptr), align 2
  %op4878.i.i2526 = and i8 %284, %ld4873.i.i
  %t4881.i.i = zext nneg i8 %op4878.i.i2526 to i32
  store i32 %t4881.i.i, ptr inttoptr (i64 1864693252922 to ptr), align 2
  store i32 %t4881.i.i, ptr inttoptr (i64 1864693252926 to ptr), align 2
  %ld4897.i.i = load i8, ptr inttoptr (i64 1864693252922 to ptr), align 2
  %285 = and i8 %ld4897.i.i, 1
  store i8 %285, ptr inttoptr (i64 1864693252930 to ptr), align 2
  store i8 %285, ptr inttoptr (i64 1864693252931 to ptr), align 1
  %shr4926.i.i = lshr i8 %ld4897.i.i, 1
  %op4929.i.i = and i8 %shr4926.i.i, 1
  store i8 %op4929.i.i, ptr inttoptr (i64 1864693252932 to ptr), align 4
  store i8 %op4929.i.i, ptr inttoptr (i64 1864693252933 to ptr), align 1
  %shr4951.i.i = lshr i8 %ld4897.i.i, 2
  %op4954.i.i = and i8 %shr4951.i.i, 1
  store i8 %op4954.i.i, ptr inttoptr (i64 1864693252934 to ptr), align 2
  store i8 %op4954.i.i, ptr inttoptr (i64 1864693252935 to ptr), align 1
  %286 = lshr i8 %ld4897.i.i, 3
  %287 = and i8 %286, 1
  store i8 %287, ptr inttoptr (i64 1864693253254 to ptr), align 2
  %ld4991.i.i = load i8, ptr inttoptr (i64 1864693252930 to ptr), align 2
  %ld4995.i.i = load i8, ptr inttoptr (i64 1864693252932 to ptr), align 4
  %288 = or i8 %ld4995.i.i, %ld4991.i.i
  %ld5003.i.i = load i8, ptr inttoptr (i64 1864693252934 to ptr), align 2
  %op5000.i.i25272529 = or i8 %288, %ld5003.i.i
  %op5008.i.i2528 = and i8 %op5000.i.i25272529, 1
  store i8 %op5008.i.i2528, ptr inttoptr (i64 1864693252936 to ptr), align 8
  store i8 %op5008.i.i2528, ptr inttoptr (i64 1864693252937 to ptr), align 1
  %ld5027.i.i = load i8, ptr inttoptr (i64 1864693252936 to ptr), align 8
  %289 = and i8 %ld5027.i.i, 1
  %290 = xor i8 %289, 1
  store i8 %290, ptr inttoptr (i64 1864693252938 to ptr), align 2
  store i8 %290, ptr inttoptr (i64 1864693252939 to ptr), align 1
  %ld5050.i.i = load i8, ptr inttoptr (i64 1864693252496 to ptr), align 16
  %291 = and i8 %ld5050.i.i, 1
  %cmp5056.i.i = icmp eq i8 %291, 0
  %.val2649 = load i8, ptr inttoptr (i64 1864693252936 to ptr), align 8
  %.val2650 = load i8, ptr inttoptr (i64 1864693252938 to ptr), align 2
  %cnd5072.i.i.in.in = select i1 %cmp5056.i.i, i8 %.val2649, i8 %.val2650
  %cnd5072.i.i.in = and i8 %cnd5072.i.i.in.in, 1
  store i8 %cnd5072.i.i.in, ptr inttoptr (i64 1864693252940 to ptr), align 4
  store i8 %cnd5072.i.i.in, ptr inttoptr (i64 1864693252941 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252943 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1864693252942 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1864693252944 to ptr), align 16
  %ld5100.i.i = load i8, ptr inttoptr (i64 1864693252516 to ptr), align 4
  %292 = and i8 %ld5100.i.i, 1
  %cmp5103.i.i.not = icmp eq i8 %292, 0
  br i1 %cmp5103.i.i.not, label %ifend5188.i.i, label %ifend5147.i.i

ifend5147.i.i:                                    ; preds = %ifend4846.i.i
  %ld5109.i.i = load i8, ptr inttoptr (i64 1864693252940 to ptr), align 4
  %293 = and i8 %ld5109.i.i, 1
  store i8 %293, ptr inttoptr (i64 1864693252943 to ptr), align 1
  store i8 %293, ptr inttoptr (i64 1864693252945 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252942 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1864693252944 to ptr), align 16
  br label %ifend5188.i.i

ifend5188.i.i:                                    ; preds = %ifend4846.i.i, %ifend5147.i.i
  %ld5190.i.i = load i8, ptr inttoptr (i64 1864693252943 to ptr), align 1
  %294 = and i8 %ld5190.i.i, 1
  store i8 %294, ptr inttoptr (i64 1864693252946 to ptr), align 2
  store i8 %294, ptr inttoptr (i64 1864693252947 to ptr), align 1
  %ld5210.i.i = load i8, ptr inttoptr (i64 1864693252946 to ptr), align 2
  %295 = and i8 %ld5210.i.i, 1
  %cmp5216.i.i = icmp eq i8 %295, 0
  %.2580 = select i1 %cmp5216.i.i, ptr inttoptr (i64 1864693252372 to ptr), ptr inttoptr (i64 1864693252622 to ptr)
  %cnd5232.i.i.in = load i32, ptr %.2580, align 2
  store i32 %cnd5232.i.i.in, ptr inttoptr (i64 1864693252948 to ptr), align 4
  store i32 %cnd5232.i.i.in, ptr inttoptr (i64 1864693252952 to ptr), align 8
  %ld5250.i.i = load i32, ptr inttoptr (i64 1864693253027 to ptr), align 1
  store i32 %ld5250.i.i, ptr inttoptr (i64 1864693252964 to ptr), align 4
  store i32 %ld5250.i.i, ptr inttoptr (i64 1864693252968 to ptr), align 8
  %ld5270.i.i = load i8, ptr inttoptr (i64 1864693252550 to ptr), align 2
  %296 = and i8 %ld5270.i.i, 1
  %cmp5273.i.i.not = icmp eq i8 %296, 0
  br i1 %cmp5273.i.i.not, label %ifend5358.i.i, label %then5276.i.i

then5276.i.i:                                     ; preds = %ifend5188.i.i
  %ld5279.i.i = load i32, ptr inttoptr (i64 1864693252964 to ptr), align 4
  %cmp5287.i.i.not = icmp eq i64 %component_id_id877.i.i.4, 0
  %cmp5300.i.i.not = icmp eq i32 %vid877.i.i.4, %ld5279.i.i
  %or.cond2581 = select i1 %cmp5287.i.i.not, i1 true, i1 %cmp5300.i.i.not
  br i1 %or.cond2581, label %ifend5317.i.i, label %then5306.i.i

then5306.i.i:                                     ; preds = %then5276.i.i
  %z5296.i.i = zext i32 %ld5279.i.i to i64
  %z5293.i.i = zext i32 %vid877.i.i.4 to i64
  store i64 %component_id_id877.i.i.4, ptr inttoptr (i64 1864638791720 to ptr), align 8
  store i64 18, ptr inttoptr (i64 1864638791728 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1864638791736 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791744 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1864638791752 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1864638791760 to ptr), align 16
  store i64 111, ptr inttoptr (i64 1864638791784 to ptr), align 8
  store i64 %z5293.i.i, ptr inttoptr (i64 1864638791768 to ptr), align 8
  store i64 %z5296.i.i, ptr inttoptr (i64 1864638791776 to ptr), align 32
  br label %ifend5317.i.i

ifend5317.i.i:                                    ; preds = %then5276.i.i, %then5306.i.i
  store i32 %ld5279.i.i, ptr inttoptr (i64 1864693252973 to ptr), align 1
  store i32 %ld5279.i.i, ptr inttoptr (i64 1864693252993 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1864693252972 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1864693252992 to ptr), align 128
  br label %ifend5358.i.i

ifend5358.i.i:                                    ; preds = %ifend5188.i.i, %ifend5317.i.i
  %ld5360.i.i = load i8, ptr inttoptr (i64 1864693252518 to ptr), align 2
  %297 = and i8 %ld5360.i.i, 1
  %cmp5366.i.i = icmp eq i8 %297, 0
  %.2582 = select i1 %cmp5366.i.i, ptr inttoptr (i64 1864693252973 to ptr), ptr inttoptr (i64 1864693252635 to ptr)
  %cnd5382.i.i.in = load i32, ptr %.2582, align 1
  store i32 %cnd5382.i.i.in, ptr inttoptr (i64 1864693253007 to ptr), align 1
  store i32 %cnd5382.i.i.in, ptr inttoptr (i64 1864693253011 to ptr), align 1
  %ld5400.i.i = load i8, ptr inttoptr (i64 1864693252506 to ptr), align 2
  %298 = and i8 %ld5400.i.i, 1
  %cmp5406.i.i = icmp eq i8 %298, 0
  br i1 %cmp5406.i.i, label %t_then5409.i.i, label %mode_refresh.exit.i

t_then5409.i.i:                                   ; preds = %ifend5358.i.i
  %ld5413.i.i = load i32, ptr inttoptr (i64 1864693253007 to ptr), align 1
  br label %mode_refresh.exit.i

mode_refresh.exit.i:                              ; preds = %ifend5358.i.i, %t_then5409.i.i
  %cnd5417.i.i = phi i32 [ %ld5413.i.i, %t_then5409.i.i ], [ 0, %ifend5358.i.i ]
  store i32 %cnd5417.i.i, ptr inttoptr (i64 1864693253015 to ptr), align 1
  store i32 %cnd5417.i.i, ptr inttoptr (i64 1864693253019 to ptr), align 1
  call void @llvm.lifetime.start.p0(ptr nonnull %ft.i648)
  call void @GetSystemTimePreciseAsFileTime(ptr nonnull %ft.i648)
  %ld.i649 = load i64, ptr %ft.i648, align 8
  %299 = mul i64 %ld.i649, 100
  call void @llvm.lifetime.end.p0(ptr nonnull %ft.i648)
  %q.i678.pn.in.reass.reass.reass = add i64 %299, %invariant.op
  %q.i678.pn = udiv i64 %q.i678.pn.in.reass.reass.reass, 1000000
  %q6.i682.pn.in = mul i64 %q.i678.pn, %speed.i.1
  %q6.i682.pn = udiv i64 %q6.i682.pn.in, 1000000
  %run_target_cycle.i.0 = add i64 %q6.i682.pn, %orig_start_cycle.i.1
  %cmp2849.i = icmp sgt i64 %g.cycle.2.lcssa, %run_target_cycle.i.0
  br i1 %cmp2849.i, label %rhs2852.i, label %loop.i263.loopexit

rhs2852.i:                                        ; preds = %rhs2852.i.preheader, %mode_refresh.exit.i
  %ld2.i.i277 = load i64, ptr inttoptr (i64 1864638726152 to ptr), align 8
  %cmp2855.i = icmp eq i64 %ld2.i.i277, %ld2.i97.lcssa
  br i1 %cmp2855.i, label %body2845.i, label %loop.i263.loopexit

mode_run.exit:                                    ; preds = %loop.i263.loopexit, %loop.i263.preheader, %next9.i, %rhs.i639, %case
  %g.time_component_last.3 = phi i64 [ %g.time_component_last.0.ph, %next9.i ], [ %g.time_component_last.0.ph, %case ], [ %g.time_component_last.0.ph, %rhs.i639 ], [ %g.time_component_last.0.ph, %loop.i263.preheader ], [ %g.time_component_last.2.lcssa, %loop.i263.loopexit ]
  %g.cycle.4 = phi i64 [ %g.cycle.0.ph, %next9.i ], [ %g.cycle.0.ph, %case ], [ %g.cycle.0.ph, %rhs.i639 ], [ %g.cycle.0.ph, %loop.i263.preheader ], [ %g.cycle.2.lcssa, %loop.i263.loopexit ]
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
declare i32 @llvm.umax.i32(i32, i32) #2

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
