; ModuleID = 'simplex'
source_filename = "simplex"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-gnu"

@last_command_id = internal unnamed_addr global i64 0

; Function Attrs: nobuiltin
define void @tc_main() local_unnamed_addr #0 {
entry:
  %ft.i895 = alloca i64, align 8
  %ft.i888 = alloca i64, align 8
  %ft.i = alloca i64, align 8
  %g.init12 = load i64, ptr @last_command_id, align 8
  br label %loop

loop.loopexit:                                    ; preds = %vector.body
  br label %loop, !llvm.loop !0

loop:                                             ; preds = %loop.loopexit, %entry
  %g.last_command_id.0 = phi i64 [ %g.init12, %entry ], [ %ld2.i95.lcssa, %loop.loopexit ]
  store i16 0, ptr inttoptr (i64 1946994278400 to ptr), align 65536
  store i64 -1, ptr inttoptr (i64 1946994016256 to ptr), align 65536
  store i64 0, ptr inttoptr (i64 1946994016296 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1946994016304 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1946994016272 to ptr), align 16
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1947062239280, i64 8192) #3
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1947062251568, i64 8192) #3
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1947049852928, i64 2248) #3
  call void asm sideeffect inteldialect "mov rsi, $0\0Amov rdi, $1\0Amov rcx, $2\0A.byte 0xf3,0xa4", "r,r,r,~{rcx},~{rdi},~{rsi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1950311776256, i64 1949774839808, i64 536875008) #3
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1949773070336, i64 4352) #3
  call void asm sideeffect inteldialect "mov rsi, $0\0Amov rdi, $1\0Amov rcx, $2\0A.byte 0xf3,0xa4", "r,r,r,~{rcx},~{rdi},~{rsi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1950848712704, i64 1949773070336, i64 4352) #3
  store i64 16777200, ptr inttoptr (i64 1947049854930 to ptr), align 2
  store i64 16777200, ptr inttoptr (i64 1947049855042 to ptr), align 2
  br label %loop16.outer

loop16.outer:                                     ; preds = %mode_run.exit, %loop
  %g.time_component_last.0.ph = phi i64 [ %g.time_component_last.3, %mode_run.exit ], [ 0, %loop ]
  %g.last_command_id.1.ph = phi i64 [ %ld2.i95.lcssa, %mode_run.exit ], [ %g.last_command_id.0, %loop ]
  %g.cycle.0.ph = phi i64 [ %g.cycle.4, %mode_run.exit ], [ -1, %loop ]
  br label %loop16

loop16:                                           ; preds = %loop16.outer, %ifend
  %g.last_command_id.1 = phi i64 [ %ld2.i95.lcssa, %ifend ], [ %g.last_command_id.1.ph, %loop16.outer ]
  store i16 0, ptr inttoptr (i64 1947049853184 to ptr), align 256
  store i16 0, ptr inttoptr (i64 1947049853186 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1947049853188 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1947049853189 to ptr), align 1
  store i8 19, ptr inttoptr (i64 1947049853190 to ptr), align 2
  store i8 19, ptr inttoptr (i64 1947049853191 to ptr), align 1
  store i24 1048575, ptr inttoptr (i64 1947049853192 to ptr), align 8
  store i24 1048575, ptr inttoptr (i64 1947049853196 to ptr), align 4
  store i8 3, ptr inttoptr (i64 1947049853200 to ptr), align 16
  store i8 3, ptr inttoptr (i64 1947049853201 to ptr), align 1
  store i16 4095, ptr inttoptr (i64 1947049853202 to ptr), align 2
  store i16 4095, ptr inttoptr (i64 1947049853204 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1947049853206 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1947049853207 to ptr), align 1
  store i8 103, ptr inttoptr (i64 1947049853208 to ptr), align 8
  store i8 103, ptr inttoptr (i64 1947049853209 to ptr), align 1
  store i8 99, ptr inttoptr (i64 1947049853210 to ptr), align 2
  store i8 99, ptr inttoptr (i64 1947049853211 to ptr), align 1
  store i8 35, ptr inttoptr (i64 1947049853212 to ptr), align 4
  store i8 35, ptr inttoptr (i64 1947049853213 to ptr), align 1
  store i8 23, ptr inttoptr (i64 1947049853214 to ptr), align 2
  store i8 23, ptr inttoptr (i64 1947049853215 to ptr), align 1
  store i8 55, ptr inttoptr (i64 1947049853216 to ptr), align 32
  store i8 55, ptr inttoptr (i64 1947049853217 to ptr), align 1
  store i8 111, ptr inttoptr (i64 1947049853218 to ptr), align 2
  store i8 111, ptr inttoptr (i64 1947049853219 to ptr), align 1
  store i32 4, ptr inttoptr (i64 1947049853220 to ptr), align 4
  store i32 4, ptr inttoptr (i64 1947049853224 to ptr), align 8
  store i8 111, ptr inttoptr (i64 1947049853228 to ptr), align 4
  store i8 111, ptr inttoptr (i64 1947049853229 to ptr), align 1
  store i8 103, ptr inttoptr (i64 1947049853230 to ptr), align 2
  store i8 103, ptr inttoptr (i64 1947049853231 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1947049853232 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1947049853233 to ptr), align 1
  store i8 2, ptr inttoptr (i64 1947049853234 to ptr), align 2
  store i8 2, ptr inttoptr (i64 1947049853235 to ptr), align 1
  store i32 -1, ptr inttoptr (i64 1947049853236 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 1947049853240 to ptr), align 8
  store i32 -1, ptr inttoptr (i64 1947049853244 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 1947049853248 to ptr), align 64
  store i32 -1, ptr inttoptr (i64 1947049853252 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 1947049853256 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1947049853260 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1947049853261 to ptr), align 1
  store i8 51, ptr inttoptr (i64 1947049853262 to ptr), align 2
  store i8 51, ptr inttoptr (i64 1947049853263 to ptr), align 1
  store i32 4, ptr inttoptr (i64 1947049853264 to ptr), align 16
  store i32 4, ptr inttoptr (i64 1947049853268 to ptr), align 4
  %ld.i182 = load i32, ptr inttoptr (i64 1947049855165 to ptr), align 1
  store i32 %ld.i182, ptr inttoptr (i64 1947049853272 to ptr), align 8
  store i32 %ld.i182, ptr inttoptr (i64 1947049853276 to ptr), align 4
  %ld65.i = load i32, ptr inttoptr (i64 1947049853272 to ptr), align 8
  store i32 %ld65.i, ptr inttoptr (i64 1947049853280 to ptr), align 32
  store i32 %ld65.i, ptr inttoptr (i64 1947049853284 to ptr), align 4
  %ld85.i = load i32, ptr inttoptr (i64 1947049853280 to ptr), align 32
  %ld91.i = load i32, ptr inttoptr (i64 1947049853220 to ptr), align 4
  %add.narrowed = add i32 %ld91.i, %ld85.i
  %add.narrowed.overflow = icmp ult i32 %add.narrowed, %ld85.i
  store i32 %add.narrowed, ptr inttoptr (i64 1947049853288 to ptr), align 8
  store i32 %add.narrowed, ptr inttoptr (i64 1947049853292 to ptr), align 4
  %t132.i = zext i1 %add.narrowed.overflow to i8
  store i8 %t132.i, ptr inttoptr (i64 1947049855172 to ptr), align 4
  %ld134.i = load i32, ptr inttoptr (i64 1947049853272 to ptr), align 8
  store i32 %ld134.i, ptr inttoptr (i64 1947049853296 to ptr), align 16
  store i32 %ld134.i, ptr inttoptr (i64 1947049853300 to ptr), align 4
  store i32 12, ptr inttoptr (i64 1947049853304 to ptr), align 8
  store i32 12, ptr inttoptr (i64 1947049853308 to ptr), align 4
  store i32 8, ptr inttoptr (i64 1947049853312 to ptr), align 128
  store i32 8, ptr inttoptr (i64 1947049853316 to ptr), align 4
  store i32 -536870912, ptr inttoptr (i64 1947049853320 to ptr), align 8
  store i32 -536870912, ptr inttoptr (i64 1947049853324 to ptr), align 4
  %ld160.i = load i32, ptr inttoptr (i64 1947049853304 to ptr), align 8
  %ld164.i = load i32, ptr inttoptr (i64 1947049853320 to ptr), align 8
  %op169.i2165 = or i32 %ld164.i, %ld160.i
  store i32 %op169.i2165, ptr inttoptr (i64 1947049853328 to ptr), align 16
  store i32 %op169.i2165, ptr inttoptr (i64 1947049853332 to ptr), align 4
  %ld188.i = load i32, ptr inttoptr (i64 1947049853312 to ptr), align 128
  %ld192.i = load i32, ptr inttoptr (i64 1947049853320 to ptr), align 8
  %op197.i2166 = or i32 %ld192.i, %ld188.i
  store i32 %op197.i2166, ptr inttoptr (i64 1947049853336 to ptr), align 8
  store i32 %op197.i2166, ptr inttoptr (i64 1947049853340 to ptr), align 4
  store i16 -1, ptr inttoptr (i64 1947049853344 to ptr), align 32
  store i16 -1, ptr inttoptr (i64 1947049853346 to ptr), align 2
  store i24 -1, ptr inttoptr (i64 1947049853348 to ptr), align 4
  store i24 -1, ptr inttoptr (i64 1947049853352 to ptr), align 8
  store i8 3, ptr inttoptr (i64 1947049853356 to ptr), align 4
  store i8 3, ptr inttoptr (i64 1947049853357 to ptr), align 1
  store i8 35, ptr inttoptr (i64 1947049853358 to ptr), align 2
  store i8 35, ptr inttoptr (i64 1947049853359 to ptr), align 1
  store i8 99, ptr inttoptr (i64 1947049853360 to ptr), align 16
  store i8 99, ptr inttoptr (i64 1947049853361 to ptr), align 1
  store i8 55, ptr inttoptr (i64 1947049853362 to ptr), align 2
  store i8 55, ptr inttoptr (i64 1947049853363 to ptr), align 1
  store i8 23, ptr inttoptr (i64 1947049853364 to ptr), align 4
  store i8 23, ptr inttoptr (i64 1947049853365 to ptr), align 1
  store i8 51, ptr inttoptr (i64 1947049853366 to ptr), align 2
  store i8 51, ptr inttoptr (i64 1947049853367 to ptr), align 1
  store i8 19, ptr inttoptr (i64 1947049853368 to ptr), align 8
  store i8 19, ptr inttoptr (i64 1947049853369 to ptr), align 1
  store i32 51, ptr inttoptr (i64 1947049853370 to ptr), align 2
  store i32 51, ptr inttoptr (i64 1947049853374 to ptr), align 2
  store i8 115, ptr inttoptr (i64 1947049853378 to ptr), align 2
  store i8 115, ptr inttoptr (i64 1947049853379 to ptr), align 1
  store i8 15, ptr inttoptr (i64 1947049853380 to ptr), align 4
  store i8 15, ptr inttoptr (i64 1947049853381 to ptr), align 1
  store i64 %g.time_component_last.0.ph, ptr inttoptr (i64 1947049853382 to ptr), align 2
  store i64 %g.time_component_last.0.ph, ptr inttoptr (i64 1947049853390 to ptr), align 2
  %ld245.i = load i64, ptr inttoptr (i64 1947049853382 to ptr), align 2
  store i64 %ld245.i, ptr inttoptr (i64 1947049853398 to ptr), align 2
  store i64 %ld245.i, ptr inttoptr (i64 1947049853406 to ptr), align 2
  %ld251.i = load i64, ptr inttoptr (i64 1947049853398 to ptr), align 2
  %t254.i = trunc i64 %ld251.i to i32
  store i32 %t254.i, ptr inttoptr (i64 1947049853414 to ptr), align 2
  store i32 %t254.i, ptr inttoptr (i64 1947049853418 to ptr), align 2
  %ld270.i = load i64, ptr inttoptr (i64 1947049853398 to ptr), align 2
  %shr271.i = lshr i64 %ld270.i, 32
  %t276.i = trunc nuw i64 %shr271.i to i32
  store i32 %t276.i, ptr inttoptr (i64 1947049853422 to ptr), align 2
  store i32 %t276.i, ptr inttoptr (i64 1947049853426 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1947049853430 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1947049853431 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1947049853432 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1947049853433 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1947049853434 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1947049853435 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1947049853437 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049853436 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1947049853441 to ptr), align 1
  %ld312.i = load i8, ptr inttoptr (i64 1947049853434 to ptr), align 2
  %0 = and i8 %ld312.i, 1
  %cmp.i187.not = icmp eq i8 %0, 0
  br i1 %cmp.i187.not, label %ifend389.i, label %ifend.i

ifend.i:                                          ; preds = %loop16
  %ld316.i = load i32, ptr inttoptr (i64 1947049854852 to ptr), align 4
  store i32 %ld316.i, ptr inttoptr (i64 1947049853437 to ptr), align 1
  store i32 %ld316.i, ptr inttoptr (i64 1947049853442 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1947049853436 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1947049853441 to ptr), align 1
  br label %ifend389.i

ifend389.i:                                       ; preds = %loop16, %ifend.i
  %ld391.i = load i32, ptr inttoptr (i64 1947049853437 to ptr), align 1
  store i32 %ld391.i, ptr inttoptr (i64 1947049853446 to ptr), align 2
  store i32 %ld391.i, ptr inttoptr (i64 1947049853450 to ptr), align 2
  %ld411.i = load i8, ptr inttoptr (i64 1947049853446 to ptr), align 2
  %ld415.i = load i8, ptr inttoptr (i64 1947049853378 to ptr), align 2
  %1 = xor i8 %ld415.i, %ld411.i
  %2 = and i8 %1, 127
  %cmp420.i = icmp eq i8 %2, 0
  %t423.i = zext i1 %cmp420.i to i8
  store i8 %t423.i, ptr inttoptr (i64 1947049853454 to ptr), align 2
  store i8 %t423.i, ptr inttoptr (i64 1947049853455 to ptr), align 1
  %ld439.i = load i8, ptr inttoptr (i64 1947049853380 to ptr), align 4
  %ld443.i = load i8, ptr inttoptr (i64 1947049853446 to ptr), align 2
  %3 = xor i8 %ld443.i, %ld439.i
  %4 = and i8 %3, 127
  %cmp448.i = icmp eq i8 %4, 0
  %t451.i = zext i1 %cmp448.i to i8
  store i8 %t451.i, ptr inttoptr (i64 1947049853456 to ptr), align 16
  store i8 %t451.i, ptr inttoptr (i64 1947049853457 to ptr), align 1
  %ld467.i = load i8, ptr inttoptr (i64 1947049853456 to ptr), align 16
  %ld471.i = load i8, ptr inttoptr (i64 1947049853454 to ptr), align 2
  %5 = or i8 %ld471.i, %ld467.i
  %op476.i2167 = and i8 %5, 1
  store i8 %op476.i2167, ptr inttoptr (i64 1947049853458 to ptr), align 2
  store i8 %op476.i2167, ptr inttoptr (i64 1947049853459 to ptr), align 1
  %ld495.i = load i8, ptr inttoptr (i64 1947049853458 to ptr), align 2
  %6 = and i8 %ld495.i, 1
  %cmp501.i = icmp eq i8 %6, 0
  %. = select i1 %cmp501.i, ptr inttoptr (i64 1947049853446 to ptr), ptr inttoptr (i64 1947049853370 to ptr)
  %cnd.i.in = load i32, ptr %., align 2
  store i32 %cnd.i.in, ptr inttoptr (i64 1947049853460 to ptr), align 4
  store i32 %cnd.i.in, ptr inttoptr (i64 1947049853464 to ptr), align 8
  %ld531.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  store i32 %ld531.i, ptr inttoptr (i64 1947049853468 to ptr), align 4
  store i32 %ld531.i, ptr inttoptr (i64 1947049853472 to ptr), align 32
  %ld551.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %7 = lshr i32 %ld551.i, 20
  %t559.i = trunc nuw nsw i32 %7 to i16
  store i16 %t559.i, ptr inttoptr (i64 1947049853476 to ptr), align 4
  store i16 %t559.i, ptr inttoptr (i64 1947049853478 to ptr), align 2
  %ld575.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %8 = trunc i32 %ld575.i to i8
  %9 = lshr i8 %8, 7
  store i8 %9, ptr inttoptr (i64 1947049853480 to ptr), align 8
  store i8 %9, ptr inttoptr (i64 1947049853481 to ptr), align 1
  %ld599.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %10 = lshr i32 %ld599.i, 25
  %11 = trunc nuw nsw i32 %10 to i8
  %t607.i = and i8 %11, 63
  store i8 %t607.i, ptr inttoptr (i64 1947049853482 to ptr), align 2
  store i8 %t607.i, ptr inttoptr (i64 1947049853483 to ptr), align 1
  %ld623.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %12 = lshr i32 %ld623.i, 8
  %13 = trunc i32 %12 to i8
  %t631.i = and i8 %13, 15
  store i8 %t631.i, ptr inttoptr (i64 1947049853484 to ptr), align 4
  store i8 %t631.i, ptr inttoptr (i64 1947049853485 to ptr), align 1
  %ld647.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %14 = lshr i32 %ld647.i, 25
  %t655.i = trunc nuw nsw i32 %14 to i8
  store i8 %t655.i, ptr inttoptr (i64 1947049853486 to ptr), align 2
  store i8 %t655.i, ptr inttoptr (i64 1947049853487 to ptr), align 1
  %ld671.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %15 = lshr i32 %ld671.i, 7
  %16 = trunc i32 %15 to i8
  %t679.i = and i8 %16, 31
  store i8 %t679.i, ptr inttoptr (i64 1947049853488 to ptr), align 16
  store i8 %t679.i, ptr inttoptr (i64 1947049853489 to ptr), align 1
  %ld695.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %17 = lshr i32 %ld695.i, 12
  %t703.i = trunc nuw nsw i32 %17 to i24
  store i24 %t703.i, ptr inttoptr (i64 1947049853490 to ptr), align 2
  store i24 %t703.i, ptr inttoptr (i64 1947049853494 to ptr), align 2
  %ld719.i = load i16, ptr inttoptr (i64 1947049853184 to ptr), align 256
  %18 = and i16 %ld719.i, 4095
  %m721.i = zext nneg i16 %18 to i32
  %ld723.i = load i24, ptr inttoptr (i64 1947049853490 to ptr), align 2
  %m725.i = zext i24 %ld723.i to i32
  %shl.i = shl i32 %m725.i, 12
  %op730.i = or disjoint i32 %shl.i, %m721.i
  store i32 %op730.i, ptr inttoptr (i64 1947049853498 to ptr), align 2
  store i32 %op730.i, ptr inttoptr (i64 1947049853502 to ptr), align 2
  %ld749.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %19 = lshr i32 %ld749.i, 31
  %t757.i = trunc nuw nsw i32 %19 to i8
  store i8 %t757.i, ptr inttoptr (i64 1947049853506 to ptr), align 2
  store i8 %t757.i, ptr inttoptr (i64 1947049853507 to ptr), align 1
  %ld773.i = load i8, ptr inttoptr (i64 1947049853506 to ptr), align 2
  %20 = and i8 %ld773.i, 1
  %cmp779.i = icmp eq i8 %20, 0
  br i1 %cmp779.i, label %t_end784.i, label %t_else783.i

t_else783.i:                                      ; preds = %ifend389.i
  %ld786.i = load i24, ptr inttoptr (i64 1947049853192 to ptr), align 8
  %21 = and i24 %ld786.i, 1048575
  %m788.i = zext nneg i24 %21 to i64
  br label %t_end784.i

t_end784.i:                                       ; preds = %ifend389.i, %t_else783.i
  %cnd790.i = phi i64 [ %m788.i, %t_else783.i ], [ 0, %ifend389.i ]
  %t792.i = trunc nuw nsw i64 %cnd790.i to i24
  store i24 %t792.i, ptr inttoptr (i64 1947049853508 to ptr), align 4
  store i24 %t792.i, ptr inttoptr (i64 1947049853512 to ptr), align 8
  %ld808.i = load i16, ptr inttoptr (i64 1947049853476 to ptr), align 4
  %22 = and i16 %ld808.i, 4095
  %m810.i = zext nneg i16 %22 to i32
  %ld812.i = load i24, ptr inttoptr (i64 1947049853508 to ptr), align 4
  %m814.i = zext i24 %ld812.i to i32
  %shl816.i = shl i32 %m814.i, 12
  %op820.i = or disjoint i32 %shl816.i, %m810.i
  store i32 %op820.i, ptr inttoptr (i64 1947049853516 to ptr), align 4
  store i32 %op820.i, ptr inttoptr (i64 1947049853520 to ptr), align 16
  %ld839.i = load i8, ptr inttoptr (i64 1947049853206 to ptr), align 2
  %23 = and i8 %ld839.i, 1
  %ld843.i = load i8, ptr inttoptr (i64 1947049853484 to ptr), align 4
  %24 = shl i8 %ld843.i, 1
  %25 = and i8 %24, 30
  %op851.i2168 = or disjoint i8 %25, %23
  %op851.i = zext nneg i8 %op851.i2168 to i32
  %ld854.i = load i8, ptr inttoptr (i64 1947049853482 to ptr), align 2
  %26 = and i8 %ld854.i, 63
  %m856.i = zext nneg i8 %26 to i32
  %shl858.i = shl nuw nsw i32 %m856.i, 5
  %op862.i = or disjoint i32 %shl858.i, %op851.i
  %ld865.i = load i8, ptr inttoptr (i64 1947049853480 to ptr), align 8
  %27 = and i8 %ld865.i, 1
  %m867.i = zext nneg i8 %27 to i32
  %shl869.i = shl nuw nsw i32 %m867.i, 11
  %op873.i = or disjoint i32 %op862.i, %shl869.i
  %ld876.i = load i24, ptr inttoptr (i64 1947049853508 to ptr), align 4
  %m878.i = zext i24 %ld876.i to i32
  %shl880.i = shl i32 %m878.i, 12
  %op884.i = or disjoint i32 %op873.i, %shl880.i
  store i32 %op884.i, ptr inttoptr (i64 1947049853524 to ptr), align 4
  store i32 %op884.i, ptr inttoptr (i64 1947049853528 to ptr), align 8
  %ld912.i = load i8, ptr inttoptr (i64 1947049853488 to ptr), align 16
  %28 = and i8 %ld912.i, 31
  %m914.i = zext nneg i8 %28 to i32
  %ld916.i = load i8, ptr inttoptr (i64 1947049853486 to ptr), align 2
  %29 = and i8 %ld916.i, 127
  %m918.i = zext nneg i8 %29 to i32
  %shl920.i = shl nuw nsw i32 %m918.i, 5
  %op924.i = or disjoint i32 %shl920.i, %m914.i
  %ld930.i = load i24, ptr inttoptr (i64 1947049853508 to ptr), align 4
  %m932.i = zext i24 %ld930.i to i32
  %shl934.i = shl i32 %m932.i, 12
  %op938.i = or disjoint i32 %op924.i, %shl934.i
  store i32 %op938.i, ptr inttoptr (i64 1947049853532 to ptr), align 4
  store i32 %op938.i, ptr inttoptr (i64 1947049853536 to ptr), align 32
  %ld957.i = load i8, ptr inttoptr (i64 1947049853506 to ptr), align 2
  %30 = and i8 %ld957.i, 1
  %cmp963.i = icmp eq i8 %30, 0
  br i1 %cmp963.i, label %t_end968.i, label %t_else967.i

t_else967.i:                                      ; preds = %t_end784.i
  %ld970.i = load i16, ptr inttoptr (i64 1947049853202 to ptr), align 2
  %31 = and i16 %ld970.i, 4095
  br label %t_end968.i

t_end968.i:                                       ; preds = %t_end784.i, %t_else967.i
  %cnd974.i = phi i16 [ %31, %t_else967.i ], [ 0, %t_end784.i ]
  store i16 %cnd974.i, ptr inttoptr (i64 1947049853540 to ptr), align 4
  store i16 %cnd974.i, ptr inttoptr (i64 1947049853542 to ptr), align 2
  %ld992.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %32 = lshr i32 %ld992.i, 12
  %t1000.i = trunc i32 %32 to i8
  store i8 %t1000.i, ptr inttoptr (i64 1947049853544 to ptr), align 8
  store i8 %t1000.i, ptr inttoptr (i64 1947049853545 to ptr), align 1
  %ld1016.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %33 = lshr i32 %ld1016.i, 20
  %34 = trunc i32 %33 to i8
  %t1024.i = and i8 %34, 1
  store i8 %t1024.i, ptr inttoptr (i64 1947049853546 to ptr), align 2
  store i8 %t1024.i, ptr inttoptr (i64 1947049853547 to ptr), align 1
  %ld1040.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %35 = lshr i32 %ld1040.i, 21
  %36 = trunc nuw nsw i32 %35 to i16
  %t1048.i = and i16 %36, 1023
  store i16 %t1048.i, ptr inttoptr (i64 1947049853548 to ptr), align 4
  store i16 %t1048.i, ptr inttoptr (i64 1947049853550 to ptr), align 2
  %ld1064.i = load i8, ptr inttoptr (i64 1947049853188 to ptr), align 4
  %37 = and i8 %ld1064.i, 1
  %ld1068.i = load i16, ptr inttoptr (i64 1947049853548 to ptr), align 4
  %38 = shl i16 %ld1068.i, 1
  %39 = and i16 %38, 2046
  %40 = zext nneg i8 %37 to i16
  %op1076.i2169 = or disjoint i16 %39, %40
  %op1076.i = zext nneg i16 %op1076.i2169 to i32
  %ld1079.i = load i8, ptr inttoptr (i64 1947049853546 to ptr), align 2
  %41 = and i8 %ld1079.i, 1
  %m1081.i = zext nneg i8 %41 to i32
  %shl1083.i = shl nuw nsw i32 %m1081.i, 11
  %op1087.i = or disjoint i32 %shl1083.i, %op1076.i
  %ld1090.i = load i8, ptr inttoptr (i64 1947049853544 to ptr), align 8
  %z1091.i = zext i8 %ld1090.i to i32
  %shl1094.i = shl nuw nsw i32 %z1091.i, 12
  %op1098.i = or disjoint i32 %op1087.i, %shl1094.i
  %ld1104.i = load i16, ptr inttoptr (i64 1947049853540 to ptr), align 4
  %m1106.i = zext i16 %ld1104.i to i32
  %shl1108.i = shl i32 %m1106.i, 20
  %op1112.i = or disjoint i32 %op1098.i, %shl1108.i
  store i32 %op1112.i, ptr inttoptr (i64 1947049853552 to ptr), align 16
  store i32 %op1112.i, ptr inttoptr (i64 1947049853556 to ptr), align 4
  %ld1137.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %42 = trunc i32 %ld1137.i to i8
  %t1144.i = and i8 %42, 127
  store i8 %t1144.i, ptr inttoptr (i64 1947049853560 to ptr), align 8
  store i8 %t1144.i, ptr inttoptr (i64 1947049853561 to ptr), align 1
  %ld1160.i = load i8, ptr inttoptr (i64 1947049853190 to ptr), align 2
  %ld1164.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %43 = xor i8 %ld1164.i, %ld1160.i
  %44 = and i8 %43, 127
  %cmp1169.i = icmp eq i8 %44, 0
  %t1172.i = zext i1 %cmp1169.i to i8
  store i8 %t1172.i, ptr inttoptr (i64 1947049853562 to ptr), align 2
  store i8 %t1172.i, ptr inttoptr (i64 1947049853563 to ptr), align 1
  %ld1188.i = load i8, ptr inttoptr (i64 1947049853200 to ptr), align 16
  %ld1192.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %45 = xor i8 %ld1192.i, %ld1188.i
  %46 = and i8 %45, 127
  %cmp1197.i = icmp eq i8 %46, 0
  %t1200.i = zext i1 %cmp1197.i to i8
  store i8 %t1200.i, ptr inttoptr (i64 1947049853564 to ptr), align 4
  store i8 %t1200.i, ptr inttoptr (i64 1947049853565 to ptr), align 1
  %ld1216.i = load i8, ptr inttoptr (i64 1947049853208 to ptr), align 8
  %ld1220.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %47 = xor i8 %ld1220.i, %ld1216.i
  %48 = and i8 %47, 127
  %cmp1225.i = icmp eq i8 %48, 0
  %t1228.i = zext i1 %cmp1225.i to i8
  store i8 %t1228.i, ptr inttoptr (i64 1947049853566 to ptr), align 2
  store i8 %t1228.i, ptr inttoptr (i64 1947049853567 to ptr), align 1
  %ld1244.i = load i8, ptr inttoptr (i64 1947049853566 to ptr), align 2
  %ld1248.i = load i8, ptr inttoptr (i64 1947049853564 to ptr), align 4
  %49 = or i8 %ld1248.i, %ld1244.i
  %ld1256.i = load i8, ptr inttoptr (i64 1947049853562 to ptr), align 2
  %op1253.i21702172 = or i8 %49, %ld1256.i
  %op1261.i2171 = and i8 %op1253.i21702172, 1
  store i8 %op1261.i2171, ptr inttoptr (i64 1947049853568 to ptr), align 128
  store i8 %op1261.i2171, ptr inttoptr (i64 1947049853569 to ptr), align 1
  %ld1280.i = load i8, ptr inttoptr (i64 1947049853210 to ptr), align 2
  %ld1284.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %50 = xor i8 %ld1284.i, %ld1280.i
  %51 = and i8 %50, 127
  %cmp1289.i = icmp eq i8 %51, 0
  %t1292.i = zext i1 %cmp1289.i to i8
  store i8 %t1292.i, ptr inttoptr (i64 1947049853570 to ptr), align 2
  store i8 %t1292.i, ptr inttoptr (i64 1947049853571 to ptr), align 1
  %ld1308.i = load i8, ptr inttoptr (i64 1947049853212 to ptr), align 4
  %ld1312.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %52 = xor i8 %ld1312.i, %ld1308.i
  %53 = and i8 %52, 127
  %cmp1317.i = icmp eq i8 %53, 0
  %t1320.i = zext i1 %cmp1317.i to i8
  store i8 %t1320.i, ptr inttoptr (i64 1947049853572 to ptr), align 4
  store i8 %t1320.i, ptr inttoptr (i64 1947049853573 to ptr), align 1
  %ld1336.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %ld1340.i = load i8, ptr inttoptr (i64 1947049853214 to ptr), align 2
  %54 = xor i8 %ld1340.i, %ld1336.i
  %55 = and i8 %54, 127
  %cmp1345.i = icmp eq i8 %55, 0
  %t1348.i = zext i1 %cmp1345.i to i8
  store i8 %t1348.i, ptr inttoptr (i64 1947049853574 to ptr), align 2
  store i8 %t1348.i, ptr inttoptr (i64 1947049853575 to ptr), align 1
  %ld1364.i = load i8, ptr inttoptr (i64 1947049853216 to ptr), align 32
  %ld1368.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %56 = xor i8 %ld1368.i, %ld1364.i
  %57 = and i8 %56, 127
  %cmp1373.i = icmp eq i8 %57, 0
  %t1376.i = zext i1 %cmp1373.i to i8
  store i8 %t1376.i, ptr inttoptr (i64 1947049853576 to ptr), align 8
  store i8 %t1376.i, ptr inttoptr (i64 1947049853577 to ptr), align 1
  %ld1392.i = load i8, ptr inttoptr (i64 1947049853576 to ptr), align 8
  %ld1396.i = load i8, ptr inttoptr (i64 1947049853574 to ptr), align 2
  %58 = or i8 %ld1396.i, %ld1392.i
  %op1401.i2173 = and i8 %58, 1
  store i8 %op1401.i2173, ptr inttoptr (i64 1947049853578 to ptr), align 2
  store i8 %op1401.i2173, ptr inttoptr (i64 1947049853579 to ptr), align 1
  %ld1420.i = load i8, ptr inttoptr (i64 1947049853218 to ptr), align 2
  %ld1424.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %59 = xor i8 %ld1424.i, %ld1420.i
  %60 = and i8 %59, 127
  %cmp1429.i = icmp eq i8 %60, 0
  %t1432.i = zext i1 %cmp1429.i to i8
  store i8 %t1432.i, ptr inttoptr (i64 1947049853580 to ptr), align 4
  store i8 %t1432.i, ptr inttoptr (i64 1947049853581 to ptr), align 1
  %ld1448.i = load i8, ptr inttoptr (i64 1947049853580 to ptr), align 4
  %61 = and i8 %ld1448.i, 1
  %cmp1454.i = icmp eq i8 %61, 0
  br i1 %cmp1454.i, label %t_end1459.i, label %t_else1458.i

t_else1458.i:                                     ; preds = %t_end968.i
  %ld1461.i = load i32, ptr inttoptr (i64 1947049853552 to ptr), align 16
  br label %t_end1459.i

t_end1459.i:                                      ; preds = %t_end968.i, %t_else1458.i
  %cnd1465.i = phi i32 [ %ld1461.i, %t_else1458.i ], [ 0, %t_end968.i ]
  store i32 %cnd1465.i, ptr inttoptr (i64 1947049853582 to ptr), align 2
  store i32 %cnd1465.i, ptr inttoptr (i64 1947049853586 to ptr), align 2
  %ld1483.i = load i8, ptr inttoptr (i64 1947049853578 to ptr), align 2
  %62 = and i8 %ld1483.i, 1
  %cmp1489.i = icmp eq i8 %62, 0
  %.2288 = select i1 %cmp1489.i, ptr inttoptr (i64 1947049853582 to ptr), ptr inttoptr (i64 1947049853498 to ptr)
  %cnd1505.i.in = load i32, ptr %.2288, align 2
  store i32 %cnd1505.i.in, ptr inttoptr (i64 1947049853590 to ptr), align 2
  store i32 %cnd1505.i.in, ptr inttoptr (i64 1947049853594 to ptr), align 2
  %ld1523.i = load i8, ptr inttoptr (i64 1947049853572 to ptr), align 4
  %63 = and i8 %ld1523.i, 1
  %cmp1529.i = icmp eq i8 %63, 0
  %cnd1545.i.in.in = select i1 %cmp1529.i, ptr inttoptr (i64 1947049853590 to ptr), ptr inttoptr (i64 1947049853532 to ptr)
  %cnd1545.i.in = load i32, ptr %cnd1545.i.in.in, align 2
  store i32 %cnd1545.i.in, ptr inttoptr (i64 1947049853598 to ptr), align 2
  store i32 %cnd1545.i.in, ptr inttoptr (i64 1947049853602 to ptr), align 2
  %ld1563.i = load i8, ptr inttoptr (i64 1947049853570 to ptr), align 2
  %64 = and i8 %ld1563.i, 1
  %cmp1569.i = icmp eq i8 %64, 0
  %cnd1585.i.in.in = select i1 %cmp1569.i, ptr inttoptr (i64 1947049853598 to ptr), ptr inttoptr (i64 1947049853524 to ptr)
  %cnd1585.i.in = load i32, ptr %cnd1585.i.in.in, align 2
  store i32 %cnd1585.i.in, ptr inttoptr (i64 1947049853606 to ptr), align 2
  store i32 %cnd1585.i.in, ptr inttoptr (i64 1947049853610 to ptr), align 2
  %ld1603.i = load i8, ptr inttoptr (i64 1947049853568 to ptr), align 128
  %65 = and i8 %ld1603.i, 1
  %cmp1609.i = icmp eq i8 %65, 0
  %cnd1625.i.in.in = select i1 %cmp1609.i, ptr inttoptr (i64 1947049853606 to ptr), ptr inttoptr (i64 1947049853516 to ptr)
  %cnd1625.i.in = load i32, ptr %cnd1625.i.in.in, align 2
  store i32 %cnd1625.i.in, ptr inttoptr (i64 1947049853614 to ptr), align 2
  store i32 %cnd1625.i.in, ptr inttoptr (i64 1947049853618 to ptr), align 2
  %ld1643.i = load i32, ptr inttoptr (i64 1947049853614 to ptr), align 2
  store i32 %ld1643.i, ptr inttoptr (i64 1947049853622 to ptr), align 2
  store i32 %ld1643.i, ptr inttoptr (i64 1947049853626 to ptr), align 2
  %ld1663.i = load i32, ptr inttoptr (i64 1947049853614 to ptr), align 2
  store i32 %ld1663.i, ptr inttoptr (i64 1947049853630 to ptr), align 2
  store i32 %ld1663.i, ptr inttoptr (i64 1947049853634 to ptr), align 2
  %ld1683.i = load i32, ptr inttoptr (i64 1947049853614 to ptr), align 2
  store i32 %ld1683.i, ptr inttoptr (i64 1947049853638 to ptr), align 2
  store i32 %ld1683.i, ptr inttoptr (i64 1947049853642 to ptr), align 2
  %ld1703.i = load i32, ptr inttoptr (i64 1947049853296 to ptr), align 16
  %ld1709.i = load i32, ptr inttoptr (i64 1947049853638 to ptr), align 2
  %add.narrowed2174 = add i32 %ld1709.i, %ld1703.i
  %add.narrowed.overflow2175 = icmp ult i32 %add.narrowed2174, %ld1703.i
  store i32 %add.narrowed2174, ptr inttoptr (i64 1947049853646 to ptr), align 2
  store i32 %add.narrowed2174, ptr inttoptr (i64 1947049853650 to ptr), align 2
  %t1752.i = zext i1 %add.narrowed.overflow2175 to i8
  store i8 %t1752.i, ptr inttoptr (i64 1947049855157 to ptr), align 1
  %ld1754.i = load i32, ptr inttoptr (i64 1947049853614 to ptr), align 2
  store i32 %ld1754.i, ptr inttoptr (i64 1947049853654 to ptr), align 2
  store i32 %ld1754.i, ptr inttoptr (i64 1947049853658 to ptr), align 2
  %ld1774.i = load i32, ptr inttoptr (i64 1947049853654 to ptr), align 2
  %66 = trunc i32 %ld1774.i to i8
  %t1781.i = and i8 %66, 31
  store i8 %t1781.i, ptr inttoptr (i64 1947049853662 to ptr), align 2
  store i8 %t1781.i, ptr inttoptr (i64 1947049853663 to ptr), align 1
  %ld1797.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %t1802.i = trunc i32 %ld1797.i to i8
  store i8 %t1802.i, ptr inttoptr (i64 1947049853664 to ptr), align 32
  store i8 %t1802.i, ptr inttoptr (i64 1947049853665 to ptr), align 1
  %ld1818.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %67 = lshr i32 %ld1818.i, 8
  %t1828.i = trunc i32 %67 to i8
  store i8 %t1828.i, ptr inttoptr (i64 1947049853666 to ptr), align 2
  store i8 %t1828.i, ptr inttoptr (i64 1947049853667 to ptr), align 1
  %ld1844.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %68 = lshr i32 %ld1844.i, 16
  %t1854.i = trunc i32 %68 to i8
  store i8 %t1854.i, ptr inttoptr (i64 1947049853668 to ptr), align 4
  store i8 %t1854.i, ptr inttoptr (i64 1947049853669 to ptr), align 1
  %ld1870.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %69 = lshr i32 %ld1870.i, 24
  %t1880.i = trunc nuw i32 %69 to i8
  store i8 %t1880.i, ptr inttoptr (i64 1947049853670 to ptr), align 2
  store i8 %t1880.i, ptr inttoptr (i64 1947049853671 to ptr), align 1
  %ld1896.i = load i8, ptr inttoptr (i64 1947049853670 to ptr), align 2
  %z1897.i = zext i8 %ld1896.i to i32
  %ld1900.i = load i8, ptr inttoptr (i64 1947049853668 to ptr), align 4
  %z1901.i = zext i8 %ld1900.i to i32
  %shl1904.i = shl nuw nsw i32 %z1901.i, 8
  %op1908.i = or disjoint i32 %shl1904.i, %z1897.i
  %ld1911.i = load i8, ptr inttoptr (i64 1947049853666 to ptr), align 2
  %z1912.i = zext i8 %ld1911.i to i32
  %shl1915.i = shl nuw nsw i32 %z1912.i, 16
  %op1919.i = or disjoint i32 %op1908.i, %shl1915.i
  %ld1922.i = load i8, ptr inttoptr (i64 1947049853664 to ptr), align 32
  %z1923.i = zext i8 %ld1922.i to i32
  %shl1926.i = shl nuw i32 %z1923.i, 24
  %op1930.i = or disjoint i32 %op1919.i, %shl1926.i
  store i32 %op1930.i, ptr inttoptr (i64 1947049853672 to ptr), align 8
  store i32 %op1930.i, ptr inttoptr (i64 1947049853676 to ptr), align 4
  %ld1949.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %70 = lshr i32 %ld1949.i, 25
  %t1957.i = trunc nuw nsw i32 %70 to i8
  store i8 %t1957.i, ptr inttoptr (i64 1947049853680 to ptr), align 16
  store i8 %t1957.i, ptr inttoptr (i64 1947049853681 to ptr), align 1
  %ld1973.i = load i8, ptr inttoptr (i64 1947049853680 to ptr), align 16
  %71 = and i8 %ld1973.i, 127
  store i8 %71, ptr inttoptr (i64 1947049853682 to ptr), align 2
  store i8 %71, ptr inttoptr (i64 1947049853683 to ptr), align 1
  %ld1993.i = load i8, ptr inttoptr (i64 1947049853260 to ptr), align 4
  %ld1997.i = load i8, ptr inttoptr (i64 1947049853682 to ptr), align 2
  %72 = xor i8 %ld1997.i, %ld1993.i
  %73 = and i8 %72, 127
  %cmp2002.i = icmp eq i8 %73, 0
  %t2005.i = zext i1 %cmp2002.i to i8
  store i8 %t2005.i, ptr inttoptr (i64 1947049853684 to ptr), align 4
  store i8 %t2005.i, ptr inttoptr (i64 1947049853685 to ptr), align 1
  %ld2021.i = load i8, ptr inttoptr (i64 1947049853680 to ptr), align 16
  %74 = and i8 %ld2021.i, 127
  store i8 %74, ptr inttoptr (i64 1947049853686 to ptr), align 2
  store i8 %74, ptr inttoptr (i64 1947049853687 to ptr), align 1
  %ld2041.i = load i8, ptr inttoptr (i64 1947049853686 to ptr), align 2
  %75 = and i8 %ld2041.i, 31
  %cmp2045.i = icmp eq i8 %75, 0
  %t2048.i = zext i1 %cmp2045.i to i8
  store i8 %t2048.i, ptr inttoptr (i64 1947049853688 to ptr), align 8
  store i8 %t2048.i, ptr inttoptr (i64 1947049853689 to ptr), align 1
  %ld2064.i = load i8, ptr inttoptr (i64 1947049853686 to ptr), align 2
  %76 = lshr i8 %ld2064.i, 5
  %77 = and i8 %76, 1
  store i8 %77, ptr inttoptr (i64 1947049853690 to ptr), align 2
  store i8 %77, ptr inttoptr (i64 1947049853691 to ptr), align 1
  %ld2088.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %78 = lshr i32 %ld2088.i, 12
  %79 = trunc i32 %78 to i8
  %t2096.i = and i8 %79, 7
  store i8 %t2096.i, ptr inttoptr (i64 1947049853692 to ptr), align 4
  store i8 %t2096.i, ptr inttoptr (i64 1947049853693 to ptr), align 1
  %ld2112.i = load i8, ptr inttoptr (i64 1947049853692 to ptr), align 4
  %80 = and i8 %ld2112.i, 7
  store i8 %80, ptr inttoptr (i64 1947049853694 to ptr), align 2
  store i8 %80, ptr inttoptr (i64 1947049853695 to ptr), align 1
  %ld2132.i = load i8, ptr inttoptr (i64 1947049853694 to ptr), align 2
  %81 = and i8 %ld2132.i, 1
  store i8 %81, ptr inttoptr (i64 1947049853696 to ptr), align 256
  store i8 %81, ptr inttoptr (i64 1947049853697 to ptr), align 1
  %shr2161.i = lshr i8 %ld2132.i, 1
  %op2164.i = and i8 %shr2161.i, 1
  store i8 %op2164.i, ptr inttoptr (i64 1947049853698 to ptr), align 2
  store i8 %op2164.i, ptr inttoptr (i64 1947049853699 to ptr), align 1
  %82 = lshr i8 %ld2132.i, 2
  %83 = and i8 %82, 1
  store i8 %83, ptr inttoptr (i64 1947049853700 to ptr), align 4
  store i8 %83, ptr inttoptr (i64 1947049853701 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049855171 to ptr), align 1
  %ld2226.i = load i8, ptr inttoptr (i64 1947049853698 to ptr), align 2
  %84 = and i8 %ld2226.i, 1
  %85 = xor i8 %84, 1
  store i8 %85, ptr inttoptr (i64 1947049853702 to ptr), align 2
  store i8 %85, ptr inttoptr (i64 1947049853703 to ptr), align 1
  %ld2249.i = load i8, ptr inttoptr (i64 1947049853696 to ptr), align 256
  %ld2253.i = load i8, ptr inttoptr (i64 1947049853702 to ptr), align 2
  %86 = and i8 %ld2249.i, 1
  %op2258.i2176 = and i8 %86, %ld2253.i
  store i8 %op2258.i2176, ptr inttoptr (i64 1947049853704 to ptr), align 8
  store i8 %op2258.i2176, ptr inttoptr (i64 1947049853705 to ptr), align 1
  %ld2277.i = load i8, ptr inttoptr (i64 1947049853696 to ptr), align 256
  %ld2281.i = load i8, ptr inttoptr (i64 1947049853698 to ptr), align 2
  %87 = xor i8 %ld2281.i, %ld2277.i
  %op2286.i2177 = and i8 %87, 1
  store i8 %op2286.i2177, ptr inttoptr (i64 1947049853706 to ptr), align 2
  store i8 %op2286.i2177, ptr inttoptr (i64 1947049853707 to ptr), align 1
  %ld2305.i = load i8, ptr inttoptr (i64 1947049853696 to ptr), align 256
  %ld2309.i = load i8, ptr inttoptr (i64 1947049853698 to ptr), align 2
  %88 = or i8 %ld2309.i, %ld2305.i
  %op2314.i2178 = and i8 %88, 1
  store i8 %op2314.i2178, ptr inttoptr (i64 1947049853708 to ptr), align 4
  store i8 %op2314.i2178, ptr inttoptr (i64 1947049853709 to ptr), align 1
  %ld2333.i = load i8, ptr inttoptr (i64 1947049853696 to ptr), align 256
  %89 = and i8 %ld2333.i, 1
  %90 = xor i8 %89, 1
  store i8 %90, ptr inttoptr (i64 1947049853710 to ptr), align 2
  store i8 %90, ptr inttoptr (i64 1947049853711 to ptr), align 1
  %ld2356.i = load i8, ptr inttoptr (i64 1947049853692 to ptr), align 4
  %91 = and i8 %ld2356.i, 7
  store i8 %91, ptr inttoptr (i64 1947049853712 to ptr), align 16
  store i8 %91, ptr inttoptr (i64 1947049853713 to ptr), align 1
  %ld2376.i = load i8, ptr inttoptr (i64 1947049853712 to ptr), align 16
  %92 = and i8 %ld2376.i, 3
  store i8 %92, ptr inttoptr (i64 1947049853714 to ptr), align 2
  store i8 %92, ptr inttoptr (i64 1947049853715 to ptr), align 1
  %ld2399.i = load i8, ptr inttoptr (i64 1947049853712 to ptr), align 16
  %93 = and i8 %ld2399.i, 1
  store i8 %93, ptr inttoptr (i64 1947049853716 to ptr), align 4
  store i8 %93, ptr inttoptr (i64 1947049853717 to ptr), align 1
  %shr2428.i = lshr i8 %ld2399.i, 1
  %op2431.i = and i8 %shr2428.i, 1
  store i8 %op2431.i, ptr inttoptr (i64 1947049853718 to ptr), align 2
  store i8 %op2431.i, ptr inttoptr (i64 1947049853719 to ptr), align 1
  %94 = lshr i8 %ld2399.i, 2
  %95 = and i8 %94, 1
  store i8 %95, ptr inttoptr (i64 1947049853720 to ptr), align 8
  store i8 %95, ptr inttoptr (i64 1947049853721 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049855160 to ptr), align 8
  %ld2493.i = load i8, ptr inttoptr (i64 1947049853720 to ptr), align 8
  %96 = and i8 %ld2493.i, 1
  %97 = xor i8 %96, 1
  store i8 %97, ptr inttoptr (i64 1947049853722 to ptr), align 2
  store i8 %97, ptr inttoptr (i64 1947049853723 to ptr), align 1
  %ld2516.i = load i8, ptr inttoptr (i64 1947049853692 to ptr), align 4
  %98 = and i8 %ld2516.i, 7
  store i8 %98, ptr inttoptr (i64 1947049853724 to ptr), align 4
  store i8 %98, ptr inttoptr (i64 1947049853725 to ptr), align 1
  %ld2536.i = load i8, ptr inttoptr (i64 1947049853724 to ptr), align 4
  %99 = and i8 %ld2536.i, 1
  store i8 %99, ptr inttoptr (i64 1947049853726 to ptr), align 2
  store i8 %99, ptr inttoptr (i64 1947049853727 to ptr), align 1
  %shr2565.i = lshr i8 %ld2536.i, 1
  %op2568.i = and i8 %shr2565.i, 1
  store i8 %op2568.i, ptr inttoptr (i64 1947049853728 to ptr), align 32
  store i8 %op2568.i, ptr inttoptr (i64 1947049853729 to ptr), align 1
  %100 = lshr i8 %ld2536.i, 2
  %101 = and i8 %100, 1
  store i8 %101, ptr inttoptr (i64 1947049853730 to ptr), align 2
  store i8 %101, ptr inttoptr (i64 1947049853731 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049855158 to ptr), align 2
  %ld2630.i = load i8, ptr inttoptr (i64 1947049853692 to ptr), align 4
  %102 = and i8 %ld2630.i, 7
  store i8 %102, ptr inttoptr (i64 1947049853732 to ptr), align 4
  store i8 %102, ptr inttoptr (i64 1947049853733 to ptr), align 1
  %ld2650.i = load i8, ptr inttoptr (i64 1947049853732 to ptr), align 4
  %103 = and i8 %ld2650.i, 1
  store i8 %103, ptr inttoptr (i64 1947049853734 to ptr), align 2
  store i8 %103, ptr inttoptr (i64 1947049853735 to ptr), align 1
  %shr2679.i = lshr i8 %ld2650.i, 1
  %op2682.i = and i8 %shr2679.i, 1
  store i8 %op2682.i, ptr inttoptr (i64 1947049853736 to ptr), align 8
  store i8 %op2682.i, ptr inttoptr (i64 1947049853737 to ptr), align 1
  %104 = lshr i8 %ld2650.i, 2
  %105 = and i8 %104, 1
  store i8 %105, ptr inttoptr (i64 1947049853738 to ptr), align 2
  store i8 %105, ptr inttoptr (i64 1947049853739 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049855154 to ptr), align 2
  %ld2744.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %106 = trunc i32 %ld2744.i to i8
  %t2751.i = and i8 %106, 127
  store i8 %t2751.i, ptr inttoptr (i64 1947049853740 to ptr), align 4
  store i8 %t2751.i, ptr inttoptr (i64 1947049853741 to ptr), align 1
  %ld2767.i = load i8, ptr inttoptr (i64 1947049853740 to ptr), align 4
  %107 = and i8 %ld2767.i, 127
  store i8 %107, ptr inttoptr (i64 1947049853742 to ptr), align 2
  store i8 %107, ptr inttoptr (i64 1947049853743 to ptr), align 1
  %ld2787.i = load i8, ptr inttoptr (i64 1947049853742 to ptr), align 2
  %ld2791.i = load i8, ptr inttoptr (i64 1947049853228 to ptr), align 4
  %108 = xor i8 %ld2791.i, %ld2787.i
  %109 = and i8 %108, 127
  %cmp2796.i = icmp eq i8 %109, 0
  %t2799.i = zext i1 %cmp2796.i to i8
  store i8 %t2799.i, ptr inttoptr (i64 1947049853744 to ptr), align 16
  store i8 %t2799.i, ptr inttoptr (i64 1947049853745 to ptr), align 1
  %ld2815.i = load i8, ptr inttoptr (i64 1947049853744 to ptr), align 16
  %110 = and i8 %ld2815.i, 1
  %cmp2821.i = icmp eq i8 %110, 0
  %cnd2837.i.in.in.in = select i1 %cmp2821.i, ptr inttoptr (i64 1947049853234 to ptr), ptr inttoptr (i64 1947049853232 to ptr)
  %cnd2837.i.in.in = load i8, ptr %cnd2837.i.in.in.in, align 2
  %cnd2837.i.in = and i8 %cnd2837.i.in.in, 3
  store i8 %cnd2837.i.in, ptr inttoptr (i64 1947049853746 to ptr), align 2
  store i8 %cnd2837.i.in, ptr inttoptr (i64 1947049853747 to ptr), align 1
  %ld2855.i = load i8, ptr inttoptr (i64 1947049853230 to ptr), align 2
  %ld2859.i = load i8, ptr inttoptr (i64 1947049853742 to ptr), align 2
  %111 = xor i8 %ld2859.i, %ld2855.i
  %112 = and i8 %111, 127
  %cmp2864.i = icmp eq i8 %112, 0
  %t2867.i = zext i1 %cmp2864.i to i8
  store i8 %t2867.i, ptr inttoptr (i64 1947049853748 to ptr), align 4
  store i8 %t2867.i, ptr inttoptr (i64 1947049853749 to ptr), align 1
  %ld2883.i = load i8, ptr inttoptr (i64 1947049853748 to ptr), align 4
  %ld2887.i = load i8, ptr inttoptr (i64 1947049853744 to ptr), align 16
  %113 = or i8 %ld2887.i, %ld2883.i
  %op2892.i2179 = and i8 %113, 1
  store i8 %op2892.i2179, ptr inttoptr (i64 1947049853750 to ptr), align 2
  store i8 %op2892.i2179, ptr inttoptr (i64 1947049853751 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049854541 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049854540 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1947049854542 to ptr), align 2
  %ld2921.i = load i8, ptr inttoptr (i64 1947049853750 to ptr), align 2
  %114 = and i8 %ld2921.i, 1
  %cmp2924.i.not = icmp eq i8 %114, 0
  br i1 %cmp2924.i.not, label %ifend3009.i, label %ifend2968.i

ifend2968.i:                                      ; preds = %t_end1459.i
  %ld2930.i = load i8, ptr inttoptr (i64 1947049853746 to ptr), align 2
  %115 = and i8 %ld2930.i, 3
  store i8 %115, ptr inttoptr (i64 1947049854541 to ptr), align 1
  store i8 %115, ptr inttoptr (i64 1947049854543 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1947049854540 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1947049854542 to ptr), align 2
  %116 = zext nneg i8 %115 to i64
  br label %ifend3009.i

ifend3009.i:                                      ; preds = %t_end1459.i, %ifend2968.i
  %vid1613.i.0 = phi i64 [ %116, %ifend2968.i ], [ 0, %t_end1459.i ]
  %component_id_id1613.i.0 = phi i64 [ 285, %ifend2968.i ], [ 0, %t_end1459.i ]
  %component_top_id_id1613.i.0 = phi i64 [ 1253810302683986054, %ifend2968.i ], [ 0, %t_end1459.i ]
  %ld3011.i = load i8, ptr inttoptr (i64 1947049853740 to ptr), align 4
  %117 = and i8 %ld3011.i, 127
  store i8 %117, ptr inttoptr (i64 1947049853752 to ptr), align 8
  store i8 %117, ptr inttoptr (i64 1947049853753 to ptr), align 1
  %ld3031.i = load i8, ptr inttoptr (i64 1947049853262 to ptr), align 2
  %ld3035.i = load i8, ptr inttoptr (i64 1947049853752 to ptr), align 8
  %118 = xor i8 %ld3035.i, %ld3031.i
  %119 = and i8 %118, 127
  %cmp3040.i = icmp eq i8 %119, 0
  %t3043.i = zext i1 %cmp3040.i to i8
  store i8 %t3043.i, ptr inttoptr (i64 1947049853754 to ptr), align 2
  store i8 %t3043.i, ptr inttoptr (i64 1947049853755 to ptr), align 1
  %ld3059.i = load i8, ptr inttoptr (i64 1947049853754 to ptr), align 2
  %ld3063.i = load i8, ptr inttoptr (i64 1947049853684 to ptr), align 4
  %120 = and i8 %ld3059.i, 1
  %op3068.i2180 = and i8 %120, %ld3063.i
  store i8 %op3068.i2180, ptr inttoptr (i64 1947049853756 to ptr), align 4
  store i8 %op3068.i2180, ptr inttoptr (i64 1947049853757 to ptr), align 1
  %ld3087.i = load i8, ptr inttoptr (i64 1947049853740 to ptr), align 4
  %121 = and i8 %ld3087.i, 127
  store i8 %121, ptr inttoptr (i64 1947049853758 to ptr), align 2
  store i8 %121, ptr inttoptr (i64 1947049853759 to ptr), align 1
  %ld3107.i = load i8, ptr inttoptr (i64 1947049853758 to ptr), align 2
  %ld3111.i = load i8, ptr inttoptr (i64 1947049853356 to ptr), align 4
  %122 = xor i8 %ld3111.i, %ld3107.i
  %123 = and i8 %122, 127
  %cmp3116.i = icmp eq i8 %123, 0
  %t3119.i = zext i1 %cmp3116.i to i8
  store i8 %t3119.i, ptr inttoptr (i64 1947049853760 to ptr), align 64
  store i8 %t3119.i, ptr inttoptr (i64 1947049853761 to ptr), align 1
  %ld3135.i = load i8, ptr inttoptr (i64 1947049853750 to ptr), align 2
  %ld3139.i = load i8, ptr inttoptr (i64 1947049853760 to ptr), align 64
  %124 = or i8 %ld3139.i, %ld3135.i
  %op3144.i2181 = and i8 %124, 1
  store i8 %op3144.i2181, ptr inttoptr (i64 1947049853762 to ptr), align 2
  store i8 %op3144.i2181, ptr inttoptr (i64 1947049853763 to ptr), align 1
  %ld3163.i = load i8, ptr inttoptr (i64 1947049853756 to ptr), align 4
  %ld3167.i = load i8, ptr inttoptr (i64 1947049853762 to ptr), align 2
  %125 = or i8 %ld3167.i, %ld3163.i
  %op3172.i2182 = and i8 %125, 1
  store i8 %op3172.i2182, ptr inttoptr (i64 1947049853764 to ptr), align 4
  store i8 %op3172.i2182, ptr inttoptr (i64 1947049853765 to ptr), align 1
  %ld3191.i = load i8, ptr inttoptr (i64 1947049853358 to ptr), align 2
  %ld3195.i = load i8, ptr inttoptr (i64 1947049853758 to ptr), align 2
  %126 = xor i8 %ld3195.i, %ld3191.i
  %127 = and i8 %126, 127
  %cmp3200.i = icmp eq i8 %127, 0
  %t3203.i = zext i1 %cmp3200.i to i8
  store i8 %t3203.i, ptr inttoptr (i64 1947049853766 to ptr), align 2
  store i8 %t3203.i, ptr inttoptr (i64 1947049853767 to ptr), align 1
  %ld3219.i = load i8, ptr inttoptr (i64 1947049853714 to ptr), align 2
  %128 = and i8 %ld3219.i, 3
  %ld3223.i = load i8, ptr inttoptr (i64 1947049853766 to ptr), align 2
  %129 = shl i8 %ld3223.i, 2
  %130 = and i8 %129, 4
  %op3231.i2183 = or disjoint i8 %130, %128
  store i8 %op3231.i2183, ptr inttoptr (i64 1947049853768 to ptr), align 8
  store i8 %op3231.i2183, ptr inttoptr (i64 1947049853769 to ptr), align 1
  %ld3250.i = load i8, ptr inttoptr (i64 1947049853766 to ptr), align 2
  %ld3254.i = load i8, ptr inttoptr (i64 1947049853760 to ptr), align 64
  %131 = or i8 %ld3254.i, %ld3250.i
  %op3259.i2184 = and i8 %131, 1
  store i8 %op3259.i2184, ptr inttoptr (i64 1947049853770 to ptr), align 2
  store i8 %op3259.i2184, ptr inttoptr (i64 1947049853771 to ptr), align 1
  %ld3278.i = load i8, ptr inttoptr (i64 1947049853770 to ptr), align 2
  %132 = and i8 %ld3278.i, 1
  %ld3282.i = load i8, ptr inttoptr (i64 1947049853768 to ptr), align 8
  %133 = and i8 %ld3282.i, 7
  %shl3287.i = shl nuw i8 %132, %133
  store i8 %shl3287.i, ptr inttoptr (i64 1947049853772 to ptr), align 4
  store i8 %shl3287.i, ptr inttoptr (i64 1947049853773 to ptr), align 1
  %ld3306.i = load i8, ptr inttoptr (i64 1947049853772 to ptr), align 4
  store i8 %ld3306.i, ptr inttoptr (i64 1947049853774 to ptr), align 2
  store i8 %ld3306.i, ptr inttoptr (i64 1947049853775 to ptr), align 1
  %ld3326.i = load i8, ptr inttoptr (i64 1947049853740 to ptr), align 4
  %134 = and i8 %ld3326.i, 127
  store i8 %134, ptr inttoptr (i64 1947049853776 to ptr), align 16
  store i8 %134, ptr inttoptr (i64 1947049853777 to ptr), align 1
  %ld3346.i = load i8, ptr inttoptr (i64 1947049853360 to ptr), align 16
  %ld3350.i = load i8, ptr inttoptr (i64 1947049853776 to ptr), align 16
  %135 = xor i8 %ld3350.i, %ld3346.i
  %136 = and i8 %135, 127
  %cmp3355.i = icmp eq i8 %136, 0
  %t3358.i = zext i1 %cmp3355.i to i8
  store i8 %t3358.i, ptr inttoptr (i64 1947049853778 to ptr), align 2
  store i8 %t3358.i, ptr inttoptr (i64 1947049853779 to ptr), align 1
  %ld3374.i = load i8, ptr inttoptr (i64 1947049853740 to ptr), align 4
  %137 = and i8 %ld3374.i, 127
  store i8 %137, ptr inttoptr (i64 1947049853780 to ptr), align 4
  store i8 %137, ptr inttoptr (i64 1947049853781 to ptr), align 1
  %ld3394.i = load i8, ptr inttoptr (i64 1947049853362 to ptr), align 2
  %ld3398.i = load i8, ptr inttoptr (i64 1947049853780 to ptr), align 4
  %138 = xor i8 %ld3398.i, %ld3394.i
  %139 = and i8 %138, 127
  %cmp3403.i = icmp eq i8 %139, 0
  %t3406.i = zext i1 %cmp3403.i to i8
  store i8 %t3406.i, ptr inttoptr (i64 1947049853782 to ptr), align 2
  store i8 %t3406.i, ptr inttoptr (i64 1947049853783 to ptr), align 1
  %ld3422.i = load i8, ptr inttoptr (i64 1947049853780 to ptr), align 4
  %ld3426.i = load i8, ptr inttoptr (i64 1947049853364 to ptr), align 4
  %140 = xor i8 %ld3426.i, %ld3422.i
  %141 = and i8 %140, 127
  %cmp3431.i = icmp eq i8 %141, 0
  %t3434.i = zext i1 %cmp3431.i to i8
  store i8 %t3434.i, ptr inttoptr (i64 1947049853784 to ptr), align 8
  store i8 %t3434.i, ptr inttoptr (i64 1947049853785 to ptr), align 1
  %ld3450.i = load i8, ptr inttoptr (i64 1947049853782 to ptr), align 2
  %ld3454.i = load i8, ptr inttoptr (i64 1947049853784 to ptr), align 8
  %142 = or i8 %ld3454.i, %ld3450.i
  %op3459.i2185 = and i8 %142, 1
  store i8 %op3459.i2185, ptr inttoptr (i64 1947049853786 to ptr), align 2
  store i8 %op3459.i2185, ptr inttoptr (i64 1947049853787 to ptr), align 1
  %ld3478.i = load i8, ptr inttoptr (i64 1947049853786 to ptr), align 2
  %ld3482.i = load i8, ptr inttoptr (i64 1947049853764 to ptr), align 4
  %143 = or i8 %ld3482.i, %ld3478.i
  %op3487.i2186 = and i8 %143, 1
  store i8 %op3487.i2186, ptr inttoptr (i64 1947049853788 to ptr), align 4
  store i8 %op3487.i2186, ptr inttoptr (i64 1947049853789 to ptr), align 1
  %ld3506.i = load i8, ptr inttoptr (i64 1947049853780 to ptr), align 4
  %144 = lshr i8 %ld3506.i, 5
  %145 = and i8 %144, 1
  store i8 %145, ptr inttoptr (i64 1947049853790 to ptr), align 2
  store i8 %145, ptr inttoptr (i64 1947049853791 to ptr), align 1
  %ld3530.i = load i8, ptr inttoptr (i64 1947049853790 to ptr), align 2
  %146 = and i8 %ld3530.i, 1
  %cmp3536.i = icmp eq i8 %146, 0
  %.2289 = select i1 %cmp3536.i, ptr inttoptr (i64 1947049853646 to ptr), ptr inttoptr (i64 1947049853638 to ptr)
  %cnd3552.i.in = load i32, ptr %.2289, align 2
  store i32 %cnd3552.i.in, ptr inttoptr (i64 1947049853792 to ptr), align 32
  store i32 %cnd3552.i.in, ptr inttoptr (i64 1947049853796 to ptr), align 4
  %ld3570.i = load i8, ptr inttoptr (i64 1947049853740 to ptr), align 4
  %147 = and i8 %ld3570.i, 127
  store i8 %147, ptr inttoptr (i64 1947049853800 to ptr), align 8
  store i8 %147, ptr inttoptr (i64 1947049853801 to ptr), align 1
  %ld3590.i = load i8, ptr inttoptr (i64 1947049853366 to ptr), align 2
  %ld3594.i = load i8, ptr inttoptr (i64 1947049853800 to ptr), align 8
  %148 = xor i8 %ld3594.i, %ld3590.i
  %149 = and i8 %148, 127
  %cmp3599.i = icmp eq i8 %149, 0
  %t3602.i = zext i1 %cmp3599.i to i8
  store i8 %t3602.i, ptr inttoptr (i64 1947049853802 to ptr), align 2
  store i8 %t3602.i, ptr inttoptr (i64 1947049853803 to ptr), align 1
  %ld3618.i = load i8, ptr inttoptr (i64 1947049853802 to ptr), align 2
  %ld3622.i = load i8, ptr inttoptr (i64 1947049853688 to ptr), align 8
  %150 = and i8 %ld3618.i, 1
  %op3627.i2187 = and i8 %150, %ld3622.i
  store i8 %op3627.i2187, ptr inttoptr (i64 1947049853804 to ptr), align 4
  store i8 %op3627.i2187, ptr inttoptr (i64 1947049853805 to ptr), align 1
  %ld3646.i = load i8, ptr inttoptr (i64 1947049853800 to ptr), align 8
  %ld3650.i = load i8, ptr inttoptr (i64 1947049853368 to ptr), align 8
  %151 = xor i8 %ld3650.i, %ld3646.i
  %152 = and i8 %151, 127
  %cmp3655.i = icmp eq i8 %152, 0
  %t3658.i = zext i1 %cmp3655.i to i8
  store i8 %t3658.i, ptr inttoptr (i64 1947049853806 to ptr), align 2
  store i8 %t3658.i, ptr inttoptr (i64 1947049853807 to ptr), align 1
  %ld3674.i = load i8, ptr inttoptr (i64 1947049853804 to ptr), align 4
  %ld3678.i = load i8, ptr inttoptr (i64 1947049853806 to ptr), align 2
  %153 = or i8 %ld3678.i, %ld3674.i
  %op3683.i2188 = and i8 %153, 1
  store i8 %op3683.i2188, ptr inttoptr (i64 1947049853808 to ptr), align 16
  store i8 %op3683.i2188, ptr inttoptr (i64 1947049853809 to ptr), align 1
  %ld3702.i = load i8, ptr inttoptr (i64 1947049853808 to ptr), align 16
  %ld3706.i = load i8, ptr inttoptr (i64 1947049853788 to ptr), align 4
  %154 = or i8 %ld3706.i, %ld3702.i
  %op3711.i2189 = and i8 %154, 1
  store i8 %op3711.i2189, ptr inttoptr (i64 1947049853810 to ptr), align 2
  store i8 %op3711.i2189, ptr inttoptr (i64 1947049853811 to ptr), align 1
  %ld3730.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %155 = lshr i32 %ld3730.i, 7
  %156 = trunc i32 %155 to i8
  %t3738.i = and i8 %156, 31
  store i8 %t3738.i, ptr inttoptr (i64 1947049853812 to ptr), align 4
  store i8 %t3738.i, ptr inttoptr (i64 1947049853813 to ptr), align 1
  %ld3754.i = load i8, ptr inttoptr (i64 1947049853812 to ptr), align 4
  %157 = shl i8 %ld3754.i, 2
  %158 = and i8 %157, 124
  store i8 %158, ptr inttoptr (i64 1947049853814 to ptr), align 2
  store i8 %158, ptr inttoptr (i64 1947049853815 to ptr), align 1
  %ld3777.i = load i8, ptr inttoptr (i64 1947049853814 to ptr), align 2
  %159 = and i8 %ld3777.i, 127
  %cmp3781.i = icmp eq i8 %159, 0
  %t3784.i = zext i1 %cmp3781.i to i8
  store i8 %t3784.i, ptr inttoptr (i64 1947049853816 to ptr), align 8
  store i8 %t3784.i, ptr inttoptr (i64 1947049853817 to ptr), align 1
  %ld3800.i = load i8, ptr inttoptr (i64 1947049853816 to ptr), align 8
  %160 = and i8 %ld3800.i, 1
  %161 = xor i8 %160, 1
  store i8 %161, ptr inttoptr (i64 1947049853818 to ptr), align 2
  store i8 %161, ptr inttoptr (i64 1947049853819 to ptr), align 1
  %ld3823.i = load i8, ptr inttoptr (i64 1947049853810 to ptr), align 2
  %ld3827.i = load i8, ptr inttoptr (i64 1947049853818 to ptr), align 2
  %162 = and i8 %ld3823.i, 1
  %op3832.i2190 = and i8 %162, %ld3827.i
  store i8 %op3832.i2190, ptr inttoptr (i64 1947049853820 to ptr), align 4
  store i8 %op3832.i2190, ptr inttoptr (i64 1947049853821 to ptr), align 1
  %ld3851.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %163 = lshr i32 %ld3851.i, 20
  %164 = trunc i32 %163 to i8
  %t3859.i = and i8 %164, 31
  store i8 %t3859.i, ptr inttoptr (i64 1947049853822 to ptr), align 2
  store i8 %t3859.i, ptr inttoptr (i64 1947049853823 to ptr), align 1
  %ld3875.i = load i8, ptr inttoptr (i64 1947049853822 to ptr), align 2
  %165 = shl i8 %ld3875.i, 2
  %166 = and i8 %165, 124
  store i8 %166, ptr inttoptr (i64 1947049853824 to ptr), align 128
  store i8 %166, ptr inttoptr (i64 1947049853825 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1947049853827 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049853826 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1947049853831 to ptr), align 1
  %ld3914.i = load i8, ptr inttoptr (i64 1947049853430 to ptr), align 2
  %167 = and i8 %ld3914.i, 1
  %cmp3917.i.not = icmp eq i8 %167, 0
  br i1 %cmp3917.i.not, label %ifend4002.i, label %ifend3961.i

ifend3961.i:                                      ; preds = %ifend3009.i
  %ld3923.i = load i32, ptr inttoptr (i64 1947049854878 to ptr), align 2
  store i32 %ld3923.i, ptr inttoptr (i64 1947049853827 to ptr), align 1
  store i32 %ld3923.i, ptr inttoptr (i64 1947049853832 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1947049853826 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1947049853831 to ptr), align 1
  br label %ifend4002.i

ifend4002.i:                                      ; preds = %ifend3009.i, %ifend3961.i
  %ld4004.i = load i32, ptr inttoptr (i64 1947049853827 to ptr), align 1
  store i32 %ld4004.i, ptr inttoptr (i64 1947049853836 to ptr), align 4
  store i32 %ld4004.i, ptr inttoptr (i64 1947049853840 to ptr), align 16
  %ld4024.i = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %168 = lshr i32 %ld4024.i, 31
  %t4032.i = trunc nuw nsw i32 %168 to i8
  store i8 %t4032.i, ptr inttoptr (i64 1947049853844 to ptr), align 4
  store i8 %t4032.i, ptr inttoptr (i64 1947049853845 to ptr), align 1
  %ld4048.i = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %169 = lshr i32 %ld4048.i, 31
  %t4056.i = trunc nuw nsw i32 %169 to i8
  store i8 %t4056.i, ptr inttoptr (i64 1947049853846 to ptr), align 2
  store i8 %t4056.i, ptr inttoptr (i64 1947049853847 to ptr), align 1
  %ld4072.i = load i8, ptr inttoptr (i64 1947049853846 to ptr), align 2
  %170 = and i8 %ld4072.i, 1
  %cmp4078.i = icmp eq i8 %170, 0
  br i1 %cmp4078.i, label %t_end4083.i, label %t_else4082.i

t_else4082.i:                                     ; preds = %ifend4002.i
  %ld4085.i = load i32, ptr inttoptr (i64 1947049853236 to ptr), align 4
  br label %t_end4083.i

t_end4083.i:                                      ; preds = %ifend4002.i, %t_else4082.i
  %cnd4089.i = phi i32 [ %ld4085.i, %t_else4082.i ], [ 0, %ifend4002.i ]
  store i32 %cnd4089.i, ptr inttoptr (i64 1947049853848 to ptr), align 8
  store i32 %cnd4089.i, ptr inttoptr (i64 1947049853852 to ptr), align 4
  %ld4107.i = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %z4108.i = zext i32 %ld4107.i to i64
  %ld4111.i = load i32, ptr inttoptr (i64 1947049853848 to ptr), align 8
  %z4112.i = zext i32 %ld4111.i to i64
  %shl4114.i = shl nuw i64 %z4112.i, 32
  %op4115.i = or disjoint i64 %shl4114.i, %z4108.i
  store i64 %op4115.i, ptr inttoptr (i64 1947049853856 to ptr), align 32
  store i64 %op4115.i, ptr inttoptr (i64 1947049853864 to ptr), align 8
  %ld4121.i = load i8, ptr inttoptr (i64 1947049853704 to ptr), align 8
  %171 = and i8 %ld4121.i, 1
  %cmp4127.i = icmp eq i8 %171, 0
  br i1 %cmp4127.i, label %t_then4130.i, label %t_else4131.i

t_then4130.i:                                     ; preds = %t_end4083.i
  %ld4134.i = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %z4135.i = zext i32 %ld4134.i to i64
  br label %t_end4132.i

t_else4131.i:                                     ; preds = %t_end4083.i
  %ld4138.i = load i64, ptr inttoptr (i64 1947049853856 to ptr), align 32
  br label %t_end4132.i

t_end4132.i:                                      ; preds = %t_else4131.i, %t_then4130.i
  %cnd4139.i = phi i64 [ %z4135.i, %t_then4130.i ], [ %ld4138.i, %t_else4131.i ]
  store i64 %cnd4139.i, ptr inttoptr (i64 1947049853872 to ptr), align 16
  store i64 %cnd4139.i, ptr inttoptr (i64 1947049853880 to ptr), align 8
  %ld4145.i = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %172 = sub i32 0, %ld4145.i
  store i32 %172, ptr inttoptr (i64 1947049853888 to ptr), align 64
  store i32 %172, ptr inttoptr (i64 1947049853892 to ptr), align 4
  %ld4166.i = load i8, ptr inttoptr (i64 1947049853844 to ptr), align 4
  %173 = and i8 %ld4166.i, 1
  %cmp4172.i = icmp eq i8 %173, 0
  %.val = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %.val2307 = load i32, ptr inttoptr (i64 1947049853888 to ptr), align 64
  %cnd4188.i.in = select i1 %cmp4172.i, i32 %.val, i32 %.val2307
  store i32 %cnd4188.i.in, ptr inttoptr (i64 1947049853896 to ptr), align 8
  store i32 %cnd4188.i.in, ptr inttoptr (i64 1947049853900 to ptr), align 4
  %ld4206.i = load i8, ptr inttoptr (i64 1947049853696 to ptr), align 256
  %174 = and i8 %ld4206.i, 1
  %cmp4212.i = icmp eq i8 %174, 0
  %.val2308 = load i32, ptr inttoptr (i64 1947049853896 to ptr), align 8
  %.val2309 = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %cnd4228.i.in = select i1 %cmp4212.i, i32 %.val2308, i32 %.val2309
  store i32 %cnd4228.i.in, ptr inttoptr (i64 1947049853904 to ptr), align 16
  store i32 %cnd4228.i.in, ptr inttoptr (i64 1947049853908 to ptr), align 4
  %ld4246.i = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %cmp4250.i = icmp eq i32 %ld4246.i, 0
  %t4253.i = zext i1 %cmp4250.i to i8
  store i8 %t4253.i, ptr inttoptr (i64 1947049853912 to ptr), align 8
  store i8 %t4253.i, ptr inttoptr (i64 1947049853913 to ptr), align 1
  %ld4269.i = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %175 = lshr i32 %ld4269.i, 31
  %t4277.i = trunc nuw nsw i32 %175 to i8
  store i8 %t4277.i, ptr inttoptr (i64 1947049853914 to ptr), align 2
  store i8 %t4277.i, ptr inttoptr (i64 1947049853915 to ptr), align 1
  %ld4293.i = load i32, ptr inttoptr (i64 1947049853827 to ptr), align 1
  store i32 %ld4293.i, ptr inttoptr (i64 1947049853916 to ptr), align 4
  store i32 %ld4293.i, ptr inttoptr (i64 1947049853920 to ptr), align 32
  %ld4313.i = load i32, ptr inttoptr (i64 1947049853916 to ptr), align 4
  %t4320.i = trunc i32 %ld4313.i to i8
  store i8 %t4320.i, ptr inttoptr (i64 1947049853924 to ptr), align 4
  store i8 %t4320.i, ptr inttoptr (i64 1947049853925 to ptr), align 1
  %ld4336.i = load i32, ptr inttoptr (i64 1947049853916 to ptr), align 4
  %t4343.i = trunc i32 %ld4336.i to i16
  store i16 %t4343.i, ptr inttoptr (i64 1947049853926 to ptr), align 2
  store i16 %t4343.i, ptr inttoptr (i64 1947049853928 to ptr), align 8
  %ld4359.i = load i8, ptr inttoptr (i64 1947049853716 to ptr), align 4
  %176 = and i8 %ld4359.i, 1
  %cmp4365.i = icmp eq i8 %176, 0
  br i1 %cmp4365.i, label %t_then4368.i, label %t_else4369.i

t_then4368.i:                                     ; preds = %t_end4132.i
  %ld4372.i = load i8, ptr inttoptr (i64 1947049853924 to ptr), align 4
  %z4373.i = zext i8 %ld4372.i to i32
  br label %t_end4370.i

t_else4369.i:                                     ; preds = %t_end4132.i
  %ld4376.i = load i16, ptr inttoptr (i64 1947049853926 to ptr), align 2
  %z4377.i = zext i16 %ld4376.i to i32
  br label %t_end4370.i

t_end4370.i:                                      ; preds = %t_else4369.i, %t_then4368.i
  %cnd4381.i = phi i32 [ %z4373.i, %t_then4368.i ], [ %z4377.i, %t_else4369.i ]
  store i32 %cnd4381.i, ptr inttoptr (i64 1947049853930 to ptr), align 2
  store i32 %cnd4381.i, ptr inttoptr (i64 1947049853934 to ptr), align 2
  %ld4399.i = load i8, ptr inttoptr (i64 1947049853718 to ptr), align 2
  %177 = and i8 %ld4399.i, 1
  %cmp4405.i = icmp eq i8 %177, 0
  %.2291 = select i1 %cmp4405.i, ptr inttoptr (i64 1947049853930 to ptr), ptr inttoptr (i64 1947049853916 to ptr)
  %cnd4421.i.in = load i32, ptr %.2291, align 2
  store i32 %cnd4421.i.in, ptr inttoptr (i64 1947049853938 to ptr), align 2
  store i32 %cnd4421.i.in, ptr inttoptr (i64 1947049853942 to ptr), align 2
  %ld4439.i = load i32, ptr inttoptr (i64 1947049853938 to ptr), align 2
  store i32 %ld4439.i, ptr inttoptr (i64 1947049853946 to ptr), align 2
  store i32 %ld4439.i, ptr inttoptr (i64 1947049853950 to ptr), align 2
  %ld4459.i = load i32, ptr inttoptr (i64 1947049853827 to ptr), align 1
  store i32 %ld4459.i, ptr inttoptr (i64 1947049853954 to ptr), align 2
  store i32 %ld4459.i, ptr inttoptr (i64 1947049853958 to ptr), align 2
  %ld4479.i = load i32, ptr inttoptr (i64 1947049853827 to ptr), align 1
  store i32 %ld4479.i, ptr inttoptr (i64 1947049853962 to ptr), align 2
  store i32 %ld4479.i, ptr inttoptr (i64 1947049853966 to ptr), align 2
  %ld4499.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %178 = trunc i32 %ld4499.i to i8
  %t4506.i = and i8 %178, 31
  store i8 %t4506.i, ptr inttoptr (i64 1947049853970 to ptr), align 2
  store i8 %t4506.i, ptr inttoptr (i64 1947049853971 to ptr), align 1
  %ld4522.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %179 = trunc i32 %ld4522.i to i8
  %t4529.i = and i8 %179, 31
  store i8 %t4529.i, ptr inttoptr (i64 1947049853972 to ptr), align 4
  store i8 %t4529.i, ptr inttoptr (i64 1947049853973 to ptr), align 1
  %ld4545.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %180 = sub i32 0, %ld4545.i
  store i32 %180, ptr inttoptr (i64 1947049853974 to ptr), align 2
  store i32 %180, ptr inttoptr (i64 1947049853978 to ptr), align 2
  %ld4567.i = load i8, ptr inttoptr (i64 1947049853690 to ptr), align 2
  %181 = and i8 %ld4567.i, 1
  %cmp4573.i = icmp eq i8 %181, 0
  %.val2310 = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %.val2311 = load i32, ptr inttoptr (i64 1947049853974 to ptr), align 2
  %cnd4589.i.in = select i1 %cmp4573.i, i32 %.val2310, i32 %.val2311
  store i32 %cnd4589.i.in, ptr inttoptr (i64 1947049853982 to ptr), align 2
  store i32 %cnd4589.i.in, ptr inttoptr (i64 1947049853986 to ptr), align 2
  %ld4607.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %182 = lshr i32 %ld4607.i, 15
  %183 = trunc i32 %182 to i8
  %t4615.i = and i8 %183, 31
  store i8 %t4615.i, ptr inttoptr (i64 1947049853990 to ptr), align 2
  store i8 %t4615.i, ptr inttoptr (i64 1947049853991 to ptr), align 1
  %ld4631.i = load i8, ptr inttoptr (i64 1947049853990 to ptr), align 2
  %184 = shl i8 %ld4631.i, 2
  %185 = and i8 %184, 124
  store i8 %185, ptr inttoptr (i64 1947049853992 to ptr), align 8
  store i8 %185, ptr inttoptr (i64 1947049853993 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1947049853995 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049853994 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1947049853999 to ptr), align 1
  %ld4670.i = load i8, ptr inttoptr (i64 1947049853432 to ptr), align 8
  %186 = and i8 %ld4670.i, 1
  %cmp4673.i.not = icmp eq i8 %186, 0
  br i1 %cmp4673.i.not, label %ifend4758.i, label %ifend4717.i

ifend4717.i:                                      ; preds = %t_end4370.i
  %ld4679.i = load i32, ptr inttoptr (i64 1947049854886 to ptr), align 2
  store i32 %ld4679.i, ptr inttoptr (i64 1947049853995 to ptr), align 1
  store i32 %ld4679.i, ptr inttoptr (i64 1947049854000 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1947049853994 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1947049853999 to ptr), align 1
  br label %ifend4758.i

ifend4758.i:                                      ; preds = %t_end4370.i, %ifend4717.i
  %ld4760.i = load i32, ptr inttoptr (i64 1947049853995 to ptr), align 1
  store i32 %ld4760.i, ptr inttoptr (i64 1947049854010 to ptr), align 2
  store i32 %ld4760.i, ptr inttoptr (i64 1947049854014 to ptr), align 2
  %ld4780.i = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %187 = lshr i32 %ld4780.i, 31
  %t4788.i = trunc nuw nsw i32 %187 to i8
  store i8 %t4788.i, ptr inttoptr (i64 1947049854018 to ptr), align 2
  store i8 %t4788.i, ptr inttoptr (i64 1947049854019 to ptr), align 1
  %ld4804.i = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %188 = lshr i32 %ld4804.i, 31
  %t4812.i = trunc nuw nsw i32 %188 to i8
  store i8 %t4812.i, ptr inttoptr (i64 1947049854020 to ptr), align 4
  store i8 %t4812.i, ptr inttoptr (i64 1947049854021 to ptr), align 1
  %ld4828.i = load i8, ptr inttoptr (i64 1947049854020 to ptr), align 4
  %189 = and i8 %ld4828.i, 1
  %cmp4834.i = icmp eq i8 %189, 0
  br i1 %cmp4834.i, label %t_end4839.i, label %t_else4838.i

t_else4838.i:                                     ; preds = %ifend4758.i
  %ld4841.i = load i32, ptr inttoptr (i64 1947049853252 to ptr), align 4
  br label %t_end4839.i

t_end4839.i:                                      ; preds = %ifend4758.i, %t_else4838.i
  %cnd4845.i = phi i32 [ %ld4841.i, %t_else4838.i ], [ 0, %ifend4758.i ]
  store i32 %cnd4845.i, ptr inttoptr (i64 1947049854022 to ptr), align 2
  store i32 %cnd4845.i, ptr inttoptr (i64 1947049854026 to ptr), align 2
  %ld4863.i = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %z4864.i = zext i32 %ld4863.i to i64
  %ld4867.i = load i32, ptr inttoptr (i64 1947049854022 to ptr), align 2
  %z4868.i = zext i32 %ld4867.i to i64
  %shl4870.i = shl nuw i64 %z4868.i, 32
  %op4871.i = or disjoint i64 %shl4870.i, %z4864.i
  store i64 %op4871.i, ptr inttoptr (i64 1947049854030 to ptr), align 2
  store i64 %op4871.i, ptr inttoptr (i64 1947049854038 to ptr), align 2
  %ld4877.i = load i8, ptr inttoptr (i64 1947049853706 to ptr), align 2
  %190 = and i8 %ld4877.i, 1
  %cmp4883.i = icmp eq i8 %190, 0
  br i1 %cmp4883.i, label %t_then4886.i, label %t_else4887.i

t_then4886.i:                                     ; preds = %t_end4839.i
  %ld4890.i = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %z4891.i = zext i32 %ld4890.i to i64
  br label %t_end4888.i

t_else4887.i:                                     ; preds = %t_end4839.i
  %ld4894.i = load i64, ptr inttoptr (i64 1947049854030 to ptr), align 2
  br label %t_end4888.i

t_end4888.i:                                      ; preds = %t_else4887.i, %t_then4886.i
  %cnd4895.i = phi i64 [ %z4891.i, %t_then4886.i ], [ %ld4894.i, %t_else4887.i ]
  store i64 %cnd4895.i, ptr inttoptr (i64 1947049854046 to ptr), align 2
  store i64 %cnd4895.i, ptr inttoptr (i64 1947049854054 to ptr), align 2
  %ld4901.i = load i64, ptr inttoptr (i64 1947049854046 to ptr), align 2
  %ld4903.i = load i64, ptr inttoptr (i64 1947049853872 to ptr), align 16
  %op4904.i = mul i64 %ld4903.i, %ld4901.i
  store i64 %op4904.i, ptr inttoptr (i64 1947049854062 to ptr), align 2
  store i64 %op4904.i, ptr inttoptr (i64 1947049854070 to ptr), align 2
  %ld4910.i = load i64, ptr inttoptr (i64 1947049854062 to ptr), align 2
  %t4913.i = trunc i64 %ld4910.i to i32
  store i32 %t4913.i, ptr inttoptr (i64 1947049854078 to ptr), align 2
  store i32 %t4913.i, ptr inttoptr (i64 1947049854082 to ptr), align 2
  %ld4929.i = load i64, ptr inttoptr (i64 1947049854062 to ptr), align 2
  %shr4930.i = lshr i64 %ld4929.i, 32
  %t4935.i = trunc nuw i64 %shr4930.i to i32
  store i32 %t4935.i, ptr inttoptr (i64 1947049854086 to ptr), align 2
  store i32 %t4935.i, ptr inttoptr (i64 1947049854090 to ptr), align 2
  %ld4951.i = load i8, ptr inttoptr (i64 1947049853708 to ptr), align 4
  %191 = and i8 %ld4951.i, 1
  %cmp4957.i = icmp eq i8 %191, 0
  %.val2312 = load i32, ptr inttoptr (i64 1947049854078 to ptr), align 2
  %.val2313 = load i32, ptr inttoptr (i64 1947049854086 to ptr), align 2
  %cnd4973.i.in = select i1 %cmp4957.i, i32 %.val2312, i32 %.val2313
  store i32 %cnd4973.i.in, ptr inttoptr (i64 1947049854094 to ptr), align 2
  store i32 %cnd4973.i.in, ptr inttoptr (i64 1947049854098 to ptr), align 2
  %ld4991.i = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %192 = sub i32 0, %ld4991.i
  store i32 %192, ptr inttoptr (i64 1947049854102 to ptr), align 2
  store i32 %192, ptr inttoptr (i64 1947049854106 to ptr), align 2
  %ld5013.i = load i8, ptr inttoptr (i64 1947049854018 to ptr), align 2
  %193 = and i8 %ld5013.i, 1
  %cmp5019.i = icmp eq i8 %193, 0
  %.val2314 = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %.val2315 = load i32, ptr inttoptr (i64 1947049854102 to ptr), align 2
  %cnd5035.i.in = select i1 %cmp5019.i, i32 %.val2314, i32 %.val2315
  store i32 %cnd5035.i.in, ptr inttoptr (i64 1947049854110 to ptr), align 2
  store i32 %cnd5035.i.in, ptr inttoptr (i64 1947049854114 to ptr), align 2
  %ld5053.i = load i8, ptr inttoptr (i64 1947049853696 to ptr), align 256
  %194 = and i8 %ld5053.i, 1
  %cmp5059.i = icmp eq i8 %194, 0
  %.val2316 = load i32, ptr inttoptr (i64 1947049854110 to ptr), align 2
  %.val2317 = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %cnd5075.i.in = select i1 %cmp5059.i, i32 %.val2316, i32 %.val2317
  store i32 %cnd5075.i.in, ptr inttoptr (i64 1947049854118 to ptr), align 2
  store i32 %cnd5075.i.in, ptr inttoptr (i64 1947049854122 to ptr), align 2
  %ld5093.i = load i32, ptr inttoptr (i64 1947049854118 to ptr), align 2
  %ld5099.i = load i32, ptr inttoptr (i64 1947049853904 to ptr), align 16
  %bz.i = icmp eq i32 %ld5099.i, 0
  %narrow = call i32 @llvm.umax.i32(i32 %ld5099.i, i32 1)
  %195 = udiv i32 %ld5093.i, %narrow
  %narrow2191 = select i1 %bz.i, i32 0, i32 %195
  store i32 %narrow2191, ptr inttoptr (i64 1947049854126 to ptr), align 2
  store i32 %narrow2191, ptr inttoptr (i64 1947049854130 to ptr), align 2
  %ld5134.i = load i32, ptr inttoptr (i64 1947049854126 to ptr), align 2
  %196 = sub i32 0, %ld5134.i
  store i32 %196, ptr inttoptr (i64 1947049854134 to ptr), align 2
  store i32 %196, ptr inttoptr (i64 1947049854138 to ptr), align 2
  %ld5156.i = load i32, ptr inttoptr (i64 1947049854118 to ptr), align 2
  %ld5162.i = load i32, ptr inttoptr (i64 1947049853904 to ptr), align 16
  %bz5175.i = icmp eq i32 %ld5162.i, 0
  %narrow2192 = call i32 @llvm.umax.i32(i32 %ld5162.i, i32 1)
  %197 = urem i32 %ld5156.i, %narrow2192
  %rz.i.v = select i1 %bz5175.i, i32 %ld5156.i, i32 %197
  store i32 %rz.i.v, ptr inttoptr (i64 1947049854142 to ptr), align 2
  store i32 %rz.i.v, ptr inttoptr (i64 1947049854146 to ptr), align 2
  %ld5199.i = load i32, ptr inttoptr (i64 1947049854142 to ptr), align 2
  %198 = sub i32 0, %ld5199.i
  store i32 %198, ptr inttoptr (i64 1947049854150 to ptr), align 2
  store i32 %198, ptr inttoptr (i64 1947049854154 to ptr), align 2
  %ld5221.i = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %199 = lshr i32 %ld5221.i, 31
  %t5229.i = trunc nuw nsw i32 %199 to i8
  store i8 %t5229.i, ptr inttoptr (i64 1947049854158 to ptr), align 2
  store i8 %t5229.i, ptr inttoptr (i64 1947049854159 to ptr), align 1
  %ld5245.i = load i8, ptr inttoptr (i64 1947049854158 to ptr), align 2
  %ld5249.i = load i8, ptr inttoptr (i64 1947049853710 to ptr), align 2
  %200 = and i8 %ld5245.i, 1
  %op5254.i2193 = and i8 %200, %ld5249.i
  store i8 %op5254.i2193, ptr inttoptr (i64 1947049854160 to ptr), align 16
  store i8 %op5254.i2193, ptr inttoptr (i64 1947049854161 to ptr), align 1
  %ld5273.i = load i8, ptr inttoptr (i64 1947049854160 to ptr), align 16
  %201 = and i8 %ld5273.i, 1
  %cmp5279.i = icmp eq i8 %201, 0
  %.val2318 = load i32, ptr inttoptr (i64 1947049854142 to ptr), align 2
  %.val2319 = load i32, ptr inttoptr (i64 1947049854150 to ptr), align 2
  %cnd5295.i.in = select i1 %cmp5279.i, i32 %.val2318, i32 %.val2319
  store i32 %cnd5295.i.in, ptr inttoptr (i64 1947049854162 to ptr), align 2
  store i32 %cnd5295.i.in, ptr inttoptr (i64 1947049854166 to ptr), align 2
  %ld5313.i = load i8, ptr inttoptr (i64 1947049853914 to ptr), align 2
  %ld5317.i = load i8, ptr inttoptr (i64 1947049854158 to ptr), align 2
  %202 = xor i8 %ld5317.i, %ld5313.i
  %op5322.i2194 = and i8 %202, 1
  store i8 %op5322.i2194, ptr inttoptr (i64 1947049854170 to ptr), align 2
  store i8 %op5322.i2194, ptr inttoptr (i64 1947049854171 to ptr), align 1
  %ld5341.i = load i8, ptr inttoptr (i64 1947049853710 to ptr), align 2
  %ld5345.i = load i8, ptr inttoptr (i64 1947049854170 to ptr), align 2
  %203 = and i8 %ld5341.i, 1
  %op5350.i2195 = and i8 %203, %ld5345.i
  store i8 %op5350.i2195, ptr inttoptr (i64 1947049854172 to ptr), align 4
  store i8 %op5350.i2195, ptr inttoptr (i64 1947049854173 to ptr), align 1
  %ld5369.i = load i8, ptr inttoptr (i64 1947049854172 to ptr), align 4
  %204 = and i8 %ld5369.i, 1
  %cmp5375.i = icmp eq i8 %204, 0
  %.val2320 = load i32, ptr inttoptr (i64 1947049854126 to ptr), align 2
  %.val2321 = load i32, ptr inttoptr (i64 1947049854134 to ptr), align 2
  %cnd5391.i.in = select i1 %cmp5375.i, i32 %.val2320, i32 %.val2321
  store i32 %cnd5391.i.in, ptr inttoptr (i64 1947049854174 to ptr), align 2
  store i32 %cnd5391.i.in, ptr inttoptr (i64 1947049854178 to ptr), align 2
  %ld5409.i = load i8, ptr inttoptr (i64 1947049853912 to ptr), align 8
  %205 = and i8 %ld5409.i, 1
  %cmp5415.i = icmp eq i8 %205, 0
  %cnd5431.i.in.in = select i1 %cmp5415.i, ptr inttoptr (i64 1947049854174 to ptr), ptr inttoptr (i64 1947049853244 to ptr)
  %cnd5431.i.in = load i32, ptr %cnd5431.i.in.in, align 2
  store i32 %cnd5431.i.in, ptr inttoptr (i64 1947049854182 to ptr), align 2
  store i32 %cnd5431.i.in, ptr inttoptr (i64 1947049854186 to ptr), align 2
  %ld5449.i = load i8, ptr inttoptr (i64 1947049853698 to ptr), align 2
  %206 = and i8 %ld5449.i, 1
  %cmp5455.i = icmp eq i8 %206, 0
  %.val2322 = load i32, ptr inttoptr (i64 1947049854182 to ptr), align 2
  %.val2323 = load i32, ptr inttoptr (i64 1947049854162 to ptr), align 2
  %cnd5471.i.in = select i1 %cmp5455.i, i32 %.val2322, i32 %.val2323
  store i32 %cnd5471.i.in, ptr inttoptr (i64 1947049854190 to ptr), align 2
  store i32 %cnd5471.i.in, ptr inttoptr (i64 1947049854194 to ptr), align 2
  %ld5489.i = load i8, ptr inttoptr (i64 1947049853700 to ptr), align 4
  %207 = and i8 %ld5489.i, 1
  %cmp5495.i = icmp eq i8 %207, 0
  %.val2324 = load i32, ptr inttoptr (i64 1947049854094 to ptr), align 2
  %.val2325 = load i32, ptr inttoptr (i64 1947049854190 to ptr), align 2
  %cnd5511.i.in = select i1 %cmp5495.i, i32 %.val2324, i32 %.val2325
  store i32 %cnd5511.i.in, ptr inttoptr (i64 1947049854198 to ptr), align 2
  store i32 %cnd5511.i.in, ptr inttoptr (i64 1947049854202 to ptr), align 2
  %ld5529.i = load i32, ptr inttoptr (i64 1947049853995 to ptr), align 1
  store i32 %ld5529.i, ptr inttoptr (i64 1947049854206 to ptr), align 2
  store i32 %ld5529.i, ptr inttoptr (i64 1947049854210 to ptr), align 2
  %ld5549.i = load i32, ptr inttoptr (i64 1947049854206 to ptr), align 2
  %ld5555.i = load i32, ptr inttoptr (i64 1947049853622 to ptr), align 2
  %add.narrowed2196 = add i32 %ld5555.i, %ld5549.i
  %add.narrowed.overflow2197 = icmp ult i32 %add.narrowed2196, %ld5549.i
  store i32 %add.narrowed2196, ptr inttoptr (i64 1947049854214 to ptr), align 2
  store i32 %add.narrowed2196, ptr inttoptr (i64 1947049854218 to ptr), align 2
  %t5598.i = zext i1 %add.narrowed.overflow2197 to i8
  store i8 %t5598.i, ptr inttoptr (i64 1947049855170 to ptr), align 2
  %ld5600.i = load i32, ptr inttoptr (i64 1947049853995 to ptr), align 1
  store i32 %ld5600.i, ptr inttoptr (i64 1947049854222 to ptr), align 2
  store i32 %ld5600.i, ptr inttoptr (i64 1947049854226 to ptr), align 2
  %ld5620.i = load i32, ptr inttoptr (i64 1947049854222 to ptr), align 2
  %ld5626.i = load i32, ptr inttoptr (i64 1947049853630 to ptr), align 2
  %add.narrowed2198 = add i32 %ld5626.i, %ld5620.i
  %add.narrowed.overflow2199 = icmp ult i32 %add.narrowed2198, %ld5620.i
  store i32 %add.narrowed2198, ptr inttoptr (i64 1947049854230 to ptr), align 2
  store i32 %add.narrowed2198, ptr inttoptr (i64 1947049854234 to ptr), align 2
  %t5669.i = zext i1 %add.narrowed.overflow2199 to i8
  store i8 %t5669.i, ptr inttoptr (i64 1947049855159 to ptr), align 1
  %ld5671.i = load i8, ptr inttoptr (i64 1947049853770 to ptr), align 2
  %208 = and i8 %ld5671.i, 1
  %cmp5677.i = icmp eq i8 %208, 0
  br i1 %cmp5677.i, label %t_end5682.i, label %t_else5681.i

t_else5681.i:                                     ; preds = %t_end4888.i
  %ld5684.i = load i32, ptr inttoptr (i64 1947049854230 to ptr), align 2
  br label %t_end5682.i

t_end5682.i:                                      ; preds = %t_end4888.i, %t_else5681.i
  %cnd5688.i = phi i32 [ %ld5684.i, %t_else5681.i ], [ 0, %t_end4888.i ]
  store i32 %cnd5688.i, ptr inttoptr (i64 1947049854238 to ptr), align 2
  store i32 %cnd5688.i, ptr inttoptr (i64 1947049854242 to ptr), align 2
  %ld5706.i = load i32, ptr inttoptr (i64 1947049854238 to ptr), align 2
  store i32 %ld5706.i, ptr inttoptr (i64 1947049854246 to ptr), align 2
  store i32 %ld5706.i, ptr inttoptr (i64 1947049854250 to ptr), align 2
  %ld5726.i = load i32, ptr inttoptr (i64 1947049853328 to ptr), align 16
  %ld5730.i = load i32, ptr inttoptr (i64 1947049854246 to ptr), align 2
  %cmp5735.i = icmp eq i32 %ld5726.i, %ld5730.i
  %t5738.i = zext i1 %cmp5735.i to i8
  store i8 %t5738.i, ptr inttoptr (i64 1947049854254 to ptr), align 2
  store i8 %t5738.i, ptr inttoptr (i64 1947049854255 to ptr), align 1
  %ld5754.i = load i32, ptr inttoptr (i64 1947049853946 to ptr), align 2
  %z5755.i = zext i32 %ld5754.i to i64
  %ld5758.i = load i8, ptr inttoptr (i64 1947049854254 to ptr), align 2
  %209 = and i8 %ld5758.i, 1
  %m5760.i = zext nneg i8 %209 to i64
  %shl5762.i = shl nuw nsw i64 %m5760.i, 32
  %op5766.i = or disjoint i64 %shl5762.i, %z5755.i
  store i64 %op5766.i, ptr inttoptr (i64 1947049854256 to ptr), align 16
  store i64 %op5766.i, ptr inttoptr (i64 1947049854264 to ptr), align 8
  %ld5780.i = load i64, ptr inttoptr (i64 1947049854256 to ptr), align 16
  %m5781.i = and i64 %ld5780.i, 8589934591
  store i64 %m5781.i, ptr inttoptr (i64 1947049854272 to ptr), align 64
  store i64 %m5781.i, ptr inttoptr (i64 1947049854280 to ptr), align 8
  %ld5794.i = load i64, ptr inttoptr (i64 1947049854272 to ptr), align 64
  %m5795.i = lshr i64 %ld5794.i, 31
  %210 = trunc i64 %m5795.i to i8
  %t5801.i = and i8 %210, 3
  store i8 %t5801.i, ptr inttoptr (i64 1947049854288 to ptr), align 16
  store i8 %t5801.i, ptr inttoptr (i64 1947049854289 to ptr), align 1
  %ld5817.i = load i8, ptr inttoptr (i64 1947049854288 to ptr), align 16
  %211 = and i8 %ld5817.i, 3
  %cmp5825.i = icmp eq i8 %211, 0
  %t5831.i = zext i1 %cmp5825.i to i8
  store i8 %t5831.i, ptr inttoptr (i64 1947049855173 to ptr), align 1
  %cmp5835.i = icmp eq i8 %211, 1
  %t5841.i = zext i1 %cmp5835.i to i8
  store i8 %t5841.i, ptr inttoptr (i64 1947049855174 to ptr), align 2
  %cmp5845.i = icmp eq i8 %211, 2
  %t5851.i = zext i1 %cmp5845.i to i8
  store i8 %t5851.i, ptr inttoptr (i64 1947049854290 to ptr), align 2
  store i8 %t5851.i, ptr inttoptr (i64 1947049854291 to ptr), align 1
  %cmp5860.i = icmp eq i8 %211, 3
  %t5866.i = zext i1 %cmp5860.i to i8
  store i8 %t5866.i, ptr inttoptr (i64 1947049854292 to ptr), align 4
  store i8 %t5866.i, ptr inttoptr (i64 1947049854293 to ptr), align 1
  %ld5873.i = load i64, ptr inttoptr (i64 1947049854272 to ptr), align 64
  %m5874.i = lshr i64 %ld5873.i, 29
  %212 = trunc i64 %m5874.i to i8
  %t5880.i = and i8 %212, 3
  store i8 %t5880.i, ptr inttoptr (i64 1947049854294 to ptr), align 2
  store i8 %t5880.i, ptr inttoptr (i64 1947049854295 to ptr), align 1
  %ld5896.i = load i64, ptr inttoptr (i64 1947049854272 to ptr), align 64
  %213 = trunc i64 %ld5896.i to i32
  %t5902.i = and i32 %213, 536870911
  store i32 %t5902.i, ptr inttoptr (i64 1947049854296 to ptr), align 8
  store i32 %t5902.i, ptr inttoptr (i64 1947049854300 to ptr), align 4
  %ld5918.i = load i32, ptr inttoptr (i64 1947049854246 to ptr), align 2
  %214 = trunc i32 %ld5918.i to i8
  %215 = lshr i8 %214, 3
  %t5926.i = and i8 %215, 1
  store i8 %t5926.i, ptr inttoptr (i64 1947049854304 to ptr), align 32
  store i8 %t5926.i, ptr inttoptr (i64 1947049854305 to ptr), align 1
  %ld5942.i = load i32, ptr inttoptr (i64 1947049853336 to ptr), align 8
  %ld5946.i = load i32, ptr inttoptr (i64 1947049854246 to ptr), align 2
  %cmp5951.i = icmp eq i32 %ld5942.i, %ld5946.i
  %t5954.i = zext i1 %cmp5951.i to i8
  store i8 %t5954.i, ptr inttoptr (i64 1947049854306 to ptr), align 2
  store i8 %t5954.i, ptr inttoptr (i64 1947049854307 to ptr), align 1
  %ld5970.i = load i32, ptr inttoptr (i64 1947049855146 to ptr), align 2
  %216 = lshr i32 %ld5970.i, 16
  %217 = trunc i32 %216 to i8
  %t5984.i = and i8 %217, 1
  store i8 %t5984.i, ptr inttoptr (i64 1947049854308 to ptr), align 4
  store i8 %t5984.i, ptr inttoptr (i64 1947049854309 to ptr), align 1
  %ld5993.i = load i8, ptr inttoptr (i64 1947049855146 to ptr), align 2
  %218 = and i8 %ld5993.i, 1
  store i8 %218, ptr inttoptr (i64 1947049854310 to ptr), align 2
  store i8 %218, ptr inttoptr (i64 1947049854311 to ptr), align 1
  %ld6013.i = load i16, ptr inttoptr (i64 1947049855146 to ptr), align 2
  %219 = lshr i16 %ld6013.i, 8
  %t6027.i = trunc nuw i16 %219 to i8
  store i8 %t6027.i, ptr inttoptr (i64 1947049854312 to ptr), align 8
  store i8 %t6027.i, ptr inttoptr (i64 1947049854313 to ptr), align 1
  %ld6036.i = load i8, ptr inttoptr (i64 1947049854312 to ptr), align 8
  %z6037.i = zext i8 %ld6036.i to i16
  %ld6040.i = load i8, ptr inttoptr (i64 1947049854310 to ptr), align 2
  %220 = and i8 %ld6040.i, 1
  %m6042.i = zext nneg i8 %220 to i16
  %shl6044.i = shl nuw nsw i16 %m6042.i, 8
  %op6048.i = or disjoint i16 %shl6044.i, %z6037.i
  store i16 %op6048.i, ptr inttoptr (i64 1947049854314 to ptr), align 2
  store i16 %op6048.i, ptr inttoptr (i64 1947049854316 to ptr), align 4
  %ld6067.i = load i8, ptr inttoptr (i64 1947049854306 to ptr), align 2
  %221 = and i8 %ld6067.i, 1
  %cmp6073.i = icmp eq i8 %221, 0
  br i1 %cmp6073.i, label %t_then6076.i, label %t_else6077.i

t_then6076.i:                                     ; preds = %t_end5682.i
  %ld6080.i = load i8, ptr inttoptr (i64 1947049854308 to ptr), align 4
  %222 = and i8 %ld6080.i, 1
  %m6082.i = zext nneg i8 %222 to i32
  br label %t_end6078.i

t_else6077.i:                                     ; preds = %t_end5682.i
  %ld6084.i = load i16, ptr inttoptr (i64 1947049854314 to ptr), align 2
  %223 = and i16 %ld6084.i, 511
  %m6086.i = zext nneg i16 %223 to i32
  br label %t_end6078.i

t_end6078.i:                                      ; preds = %t_else6077.i, %t_then6076.i
  %cnd6089.i = phi i32 [ %m6082.i, %t_then6076.i ], [ %m6086.i, %t_else6077.i ]
  store i32 %cnd6089.i, ptr inttoptr (i64 1947049854318 to ptr), align 2
  store i32 %cnd6089.i, ptr inttoptr (i64 1947049854322 to ptr), align 2
  %ld6107.i = load i32, ptr inttoptr (i64 1947049854318 to ptr), align 2
  store i32 %ld6107.i, ptr inttoptr (i64 1947049854326 to ptr), align 2
  store i32 %ld6107.i, ptr inttoptr (i64 1947049854330 to ptr), align 2
  %ld6127.i = load i32, ptr inttoptr (i64 1947049854246 to ptr), align 2
  %224 = trunc i32 %ld6127.i to i8
  %225 = lshr i8 %224, 2
  %t6135.i = and i8 %225, 1
  store i8 %t6135.i, ptr inttoptr (i64 1947049854334 to ptr), align 2
  store i8 %t6135.i, ptr inttoptr (i64 1947049854335 to ptr), align 1
  %ld6151.i = load i8, ptr inttoptr (i64 1947049854334 to ptr), align 2
  %226 = and i8 %ld6151.i, 1
  %cmp6157.i = icmp eq i8 %226, 0
  %.2293 = select i1 %cmp6157.i, ptr inttoptr (i64 1947049853414 to ptr), ptr inttoptr (i64 1947049853422 to ptr)
  %cnd6173.i.in = load i32, ptr %.2293, align 2
  store i32 %cnd6173.i.in, ptr inttoptr (i64 1947049854336 to ptr), align 128
  store i32 %cnd6173.i.in, ptr inttoptr (i64 1947049854340 to ptr), align 4
  %ld6191.i = load i8, ptr inttoptr (i64 1947049854304 to ptr), align 32
  %227 = and i8 %ld6191.i, 1
  %cmp6197.i = icmp eq i8 %227, 0
  %.val2326 = load i32, ptr inttoptr (i64 1947049854336 to ptr), align 128
  %.val2327 = load i32, ptr inttoptr (i64 1947049854326 to ptr), align 2
  %cnd6213.i.in = select i1 %cmp6197.i, i32 %.val2326, i32 %.val2327
  store i32 %cnd6213.i.in, ptr inttoptr (i64 1947049854344 to ptr), align 8
  store i32 %cnd6213.i.in, ptr inttoptr (i64 1947049854348 to ptr), align 4
  %ld6231.i = load i32, ptr inttoptr (i64 1947049854246 to ptr), align 2
  %ld6235.i = load i32, ptr inttoptr (i64 1947049853320 to ptr), align 8
  %cmp6238.i = icmp ult i32 %ld6231.i, %ld6235.i
  %t6241.i = zext i1 %cmp6238.i to i8
  store i8 %t6241.i, ptr inttoptr (i64 1947049854352 to ptr), align 16
  store i8 %t6241.i, ptr inttoptr (i64 1947049854353 to ptr), align 1
  %ld6257.i = load i8, ptr inttoptr (i64 1947049854352 to ptr), align 16
  %228 = and i8 %ld6257.i, 1
  %cmp6263.i = icmp eq i8 %228, 0
  br i1 %cmp6263.i, label %t_end6268.i, label %t_else6267.i

t_else6267.i:                                     ; preds = %t_end6078.i
  %ld6270.i = load i8, ptr inttoptr (i64 1947049853774 to ptr), align 2
  br label %t_end6268.i

t_end6268.i:                                      ; preds = %t_end6078.i, %t_else6267.i
  %cnd6274.i = phi i8 [ %ld6270.i, %t_else6267.i ], [ 0, %t_end6078.i ]
  store i8 %cnd6274.i, ptr inttoptr (i64 1947049854354 to ptr), align 2
  store i8 %cnd6274.i, ptr inttoptr (i64 1947049854355 to ptr), align 1
  %ld6292.i = load i8, ptr inttoptr (i64 1947049854354 to ptr), align 2
  %229 = lshr i8 %ld6292.i, 2
  %230 = and i8 %229, 1
  store i8 %230, ptr inttoptr (i64 1947049854356 to ptr), align 4
  store i8 %230, ptr inttoptr (i64 1947049854357 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1947049854369 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049854368 to ptr), align 32
  store i8 0, ptr inttoptr (i64 1947049854383 to ptr), align 1
  %ld6331.i = load i8, ptr inttoptr (i64 1947049854356 to ptr), align 4
  %231 = and i8 %ld6331.i, 1
  %cmp6334.i.not = icmp eq i8 %231, 0
  br i1 %cmp6334.i.not, label %ifend6419.i, label %ifend6378.i

ifend6378.i:                                      ; preds = %t_end6268.i
  %ld6340.i = load i32, ptr inttoptr (i64 1947049854866 to ptr), align 2
  store i32 %ld6340.i, ptr inttoptr (i64 1947049854369 to ptr), align 1
  store i32 %ld6340.i, ptr inttoptr (i64 1947049854384 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1947049854368 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1947049854383 to ptr), align 1
  br label %ifend6419.i

ifend6419.i:                                      ; preds = %t_end6268.i, %ifend6378.i
  %vid1441.i.0 = phi i32 [ %ld6340.i, %ifend6378.i ], [ 0, %t_end6268.i ]
  %component_id_id1441.i.0 = phi i64 [ 6, %ifend6378.i ], [ 0, %t_end6268.i ]
  %ld6421.i = load i8, ptr inttoptr (i64 1947049854354 to ptr), align 2
  %232 = and i8 %ld6421.i, 1
  store i8 %232, ptr inttoptr (i64 1947049854358 to ptr), align 2
  store i8 %232, ptr inttoptr (i64 1947049854359 to ptr), align 1
  %ld6449.i = load i8, ptr inttoptr (i64 1947049854358 to ptr), align 2
  %233 = and i8 %ld6449.i, 1
  %cmp6452.i.not = icmp eq i8 %233, 0
  br i1 %cmp6452.i.not, label %ifend6538.i, label %then6455.i

then6455.i:                                       ; preds = %ifend6419.i
  %ld6458.i = load i8, ptr inttoptr (i64 1947049854857 to ptr), align 1
  br i1 %cmp6334.i.not, label %ifend6497.i, label %rhs6470.i

rhs6470.i:                                        ; preds = %then6455.i
  %z6473.i = zext i32 %vid1441.i.0 to i64
  %z6476.i = zext i8 %ld6458.i to i64
  %cmp6480.i.not = icmp eq i64 %z6473.i, %z6476.i
  br i1 %cmp6480.i.not, label %ifend6497.i, label %then6486.i

then6486.i:                                       ; preds = %rhs6470.i
  store i64 %component_id_id1441.i.0, ptr inttoptr (i64 1946994016296 to ptr), align 8
  store i64 4, ptr inttoptr (i64 1946994016304 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1946994016312 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1946994016320 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1946994016328 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1946994016336 to ptr), align 16
  store i64 123, ptr inttoptr (i64 1946994016360 to ptr), align 8
  store i64 %z6473.i, ptr inttoptr (i64 1946994016344 to ptr), align 8
  store i64 %z6476.i, ptr inttoptr (i64 1946994016352 to ptr), align 32
  br label %ifend6497.i

ifend6497.i:                                      ; preds = %rhs6470.i, %then6455.i, %then6486.i
  %234 = zext i8 %ld6458.i to i32
  %t6510.i = or i32 %vid1441.i.0, %234
  store i32 %234, ptr inttoptr (i64 1947049854369 to ptr), align 1
  store i32 %234, ptr inttoptr (i64 1947049854374 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1947049854368 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1947049854373 to ptr), align 1
  br label %ifend6538.i

ifend6538.i:                                      ; preds = %ifend6419.i, %ifend6497.i
  %vid1441.i.1 = phi i32 [ %t6510.i, %ifend6497.i ], [ %vid1441.i.0, %ifend6419.i ]
  %component_id_id1441.i.1 = phi i64 [ 4, %ifend6497.i ], [ %component_id_id1441.i.0, %ifend6419.i ]
  %ld6540.i = load i8, ptr inttoptr (i64 1947049854354 to ptr), align 2
  %235 = lshr i8 %ld6540.i, 6
  %236 = and i8 %235, 1
  store i8 %236, ptr inttoptr (i64 1947049854360 to ptr), align 8
  store i8 %236, ptr inttoptr (i64 1947049854361 to ptr), align 1
  %ld6564.i = load i8, ptr inttoptr (i64 1947049854354 to ptr), align 2
  %237 = lshr i8 %ld6564.i, 5
  %238 = and i8 %237, 1
  store i8 %238, ptr inttoptr (i64 1947049854362 to ptr), align 2
  store i8 %238, ptr inttoptr (i64 1947049854363 to ptr), align 1
  %ld6588.i = load i8, ptr inttoptr (i64 1947049854354 to ptr), align 2
  %239 = lshr i8 %ld6588.i, 4
  %240 = and i8 %239, 1
  store i8 %240, ptr inttoptr (i64 1947049854364 to ptr), align 4
  store i8 %240, ptr inttoptr (i64 1947049854365 to ptr), align 1
  %ld6612.i = load i8, ptr inttoptr (i64 1947049854354 to ptr), align 2
  %241 = lshr i8 %ld6612.i, 1
  %242 = and i8 %241, 1
  store i8 %242, ptr inttoptr (i64 1947049854366 to ptr), align 2
  store i8 %242, ptr inttoptr (i64 1947049854367 to ptr), align 1
  %ld6641.i = load i8, ptr inttoptr (i64 1947049854366 to ptr), align 2
  %243 = and i8 %ld6641.i, 1
  %cmp6644.i.not = icmp eq i8 %243, 0
  br i1 %cmp6644.i.not, label %ifend6730.i, label %then6647.i

then6647.i:                                       ; preds = %ifend6538.i
  %ld6650.i = load i16, ptr inttoptr (i64 1947049854860 to ptr), align 4
  %t6657.i = zext i16 %ld6650.i to i32
  %cmp6659.i.not = icmp eq i64 %component_id_id1441.i.1, 0
  br i1 %cmp6659.i.not, label %ifend6689.i, label %rhs6662.i

rhs6662.i:                                        ; preds = %then6647.i
  %z6665.i = zext i32 %vid1441.i.1 to i64
  %z6668.i = zext i16 %ld6650.i to i64
  %cmp6672.i.not = icmp eq i64 %z6665.i, %z6668.i
  br i1 %cmp6672.i.not, label %ifend6689.i, label %then6678.i

then6678.i:                                       ; preds = %rhs6662.i
  store i64 %component_id_id1441.i.1, ptr inttoptr (i64 1946994016296 to ptr), align 8
  store i64 5, ptr inttoptr (i64 1946994016304 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1946994016312 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1946994016320 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1946994016328 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1946994016336 to ptr), align 16
  store i64 123, ptr inttoptr (i64 1946994016360 to ptr), align 8
  store i64 %z6665.i, ptr inttoptr (i64 1946994016344 to ptr), align 8
  store i64 %z6668.i, ptr inttoptr (i64 1946994016352 to ptr), align 32
  br label %ifend6689.i

ifend6689.i:                                      ; preds = %rhs6662.i, %then6647.i, %then6678.i
  store i32 %t6657.i, ptr inttoptr (i64 1947049854369 to ptr), align 1
  store i32 %t6657.i, ptr inttoptr (i64 1947049854379 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1947049854368 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1947049854378 to ptr), align 2
  br label %ifend6730.i

ifend6730.i:                                      ; preds = %ifend6538.i, %ifend6689.i
  %ld6732.i = load i32, ptr inttoptr (i64 1947049854369 to ptr), align 1
  store i32 %ld6732.i, ptr inttoptr (i64 1947049854398 to ptr), align 2
  store i32 %ld6732.i, ptr inttoptr (i64 1947049854402 to ptr), align 2
  %ld6752.i = load i32, ptr inttoptr (i64 1947049854398 to ptr), align 2
  %244 = lshr i32 %ld6752.i, 15
  %245 = trunc i32 %244 to i8
  %t6760.i = and i8 %245, 1
  store i8 %t6760.i, ptr inttoptr (i64 1947049854406 to ptr), align 2
  store i8 %t6760.i, ptr inttoptr (i64 1947049854407 to ptr), align 1
  %ld6776.i = load i8, ptr inttoptr (i64 1947049853722 to ptr), align 2
  %ld6780.i = load i8, ptr inttoptr (i64 1947049854406 to ptr), align 2
  %246 = and i8 %ld6776.i, 1
  %op6785.i2200 = and i8 %246, %ld6780.i
  store i8 %op6785.i2200, ptr inttoptr (i64 1947049854408 to ptr), align 8
  store i8 %op6785.i2200, ptr inttoptr (i64 1947049854409 to ptr), align 1
  %ld6804.i = load i8, ptr inttoptr (i64 1947049854408 to ptr), align 8
  %247 = and i8 %ld6804.i, 1
  %cmp6810.i = icmp eq i8 %247, 0
  br i1 %cmp6810.i, label %t_end6815.i, label %t_else6814.i

t_else6814.i:                                     ; preds = %ifend6730.i
  %ld6817.i = load i16, ptr inttoptr (i64 1947049853344 to ptr), align 32
  br label %t_end6815.i

t_end6815.i:                                      ; preds = %ifend6730.i, %t_else6814.i
  %cnd6821.i = phi i16 [ %ld6817.i, %t_else6814.i ], [ 0, %ifend6730.i ]
  store i16 %cnd6821.i, ptr inttoptr (i64 1947049854410 to ptr), align 2
  store i16 %cnd6821.i, ptr inttoptr (i64 1947049854412 to ptr), align 4
  %ld6839.i = load i32, ptr inttoptr (i64 1947049854398 to ptr), align 2
  %248 = trunc i32 %ld6839.i to i8
  %249 = lshr i8 %248, 7
  store i8 %249, ptr inttoptr (i64 1947049854414 to ptr), align 2
  store i8 %249, ptr inttoptr (i64 1947049854415 to ptr), align 1
  %ld6863.i = load i8, ptr inttoptr (i64 1947049854414 to ptr), align 2
  %ld6867.i = load i8, ptr inttoptr (i64 1947049853722 to ptr), align 2
  %250 = and i8 %ld6863.i, 1
  %op6872.i2201 = and i8 %250, %ld6867.i
  store i8 %op6872.i2201, ptr inttoptr (i64 1947049854416 to ptr), align 16
  store i8 %op6872.i2201, ptr inttoptr (i64 1947049854417 to ptr), align 1
  %ld6891.i = load i8, ptr inttoptr (i64 1947049854416 to ptr), align 16
  %251 = and i8 %ld6891.i, 1
  %cmp6897.i = icmp eq i8 %251, 0
  br i1 %cmp6897.i, label %t_end6902.i, label %t_else6901.i

t_else6901.i:                                     ; preds = %t_end6815.i
  %ld6904.i = load i24, ptr inttoptr (i64 1947049853348 to ptr), align 4
  %z6905.i = zext i24 %ld6904.i to i64
  br label %t_end6902.i

t_end6902.i:                                      ; preds = %t_end6815.i, %t_else6901.i
  %cnd6908.i = phi i64 [ %z6905.i, %t_else6901.i ], [ 0, %t_end6815.i ]
  %t6910.i = trunc nuw i64 %cnd6908.i to i24
  store i24 %t6910.i, ptr inttoptr (i64 1947049854418 to ptr), align 2
  store i24 %t6910.i, ptr inttoptr (i64 1947049854422 to ptr), align 2
  %ld6926.i = load i32, ptr inttoptr (i64 1947049854398 to ptr), align 2
  %t6933.i = trunc i32 %ld6926.i to i8
  store i8 %t6933.i, ptr inttoptr (i64 1947049854426 to ptr), align 2
  store i8 %t6933.i, ptr inttoptr (i64 1947049854427 to ptr), align 1
  %ld6949.i = load i8, ptr inttoptr (i64 1947049854426 to ptr), align 2
  %z6950.i = zext i8 %ld6949.i to i32
  %ld6953.i = load i24, ptr inttoptr (i64 1947049854418 to ptr), align 2
  %z6954.i = zext i24 %ld6953.i to i32
  %shl6957.i = shl nuw i32 %z6954.i, 8
  %op6961.i = or disjoint i32 %shl6957.i, %z6950.i
  store i32 %op6961.i, ptr inttoptr (i64 1947049854428 to ptr), align 4
  store i32 %op6961.i, ptr inttoptr (i64 1947049854432 to ptr), align 32
  %ld6980.i = load i32, ptr inttoptr (i64 1947049854398 to ptr), align 2
  %t6987.i = trunc i32 %ld6980.i to i16
  store i16 %t6987.i, ptr inttoptr (i64 1947049854436 to ptr), align 4
  store i16 %t6987.i, ptr inttoptr (i64 1947049854438 to ptr), align 2
  %ld7003.i = load i16, ptr inttoptr (i64 1947049854436 to ptr), align 4
  %z7004.i = zext i16 %ld7003.i to i32
  %ld7007.i = load i16, ptr inttoptr (i64 1947049854410 to ptr), align 2
  %z7008.i = zext i16 %ld7007.i to i32
  %shl7011.i = shl nuw i32 %z7008.i, 16
  %op7015.i = or disjoint i32 %shl7011.i, %z7004.i
  store i32 %op7015.i, ptr inttoptr (i64 1947049854440 to ptr), align 8
  store i32 %op7015.i, ptr inttoptr (i64 1947049854444 to ptr), align 4
  %ld7034.i = load i8, ptr inttoptr (i64 1947049853716 to ptr), align 4
  %252 = and i8 %ld7034.i, 1
  %cmp7040.i = icmp eq i8 %252, 0
  %.val2328 = load i32, ptr inttoptr (i64 1947049854428 to ptr), align 4
  %.val2329 = load i32, ptr inttoptr (i64 1947049854440 to ptr), align 8
  %cnd7056.i.in = select i1 %cmp7040.i, i32 %.val2328, i32 %.val2329
  store i32 %cnd7056.i.in, ptr inttoptr (i64 1947049854448 to ptr), align 16
  store i32 %cnd7056.i.in, ptr inttoptr (i64 1947049854452 to ptr), align 4
  %ld7074.i = load i8, ptr inttoptr (i64 1947049853718 to ptr), align 2
  %253 = and i8 %ld7074.i, 1
  %cmp7080.i = icmp eq i8 %253, 0
  %.val2330 = load i32, ptr inttoptr (i64 1947049854448 to ptr), align 16
  %.val2331 = load i32, ptr inttoptr (i64 1947049854398 to ptr), align 2
  %cnd7096.i.in = select i1 %cmp7080.i, i32 %.val2330, i32 %.val2331
  store i32 %cnd7096.i.in, ptr inttoptr (i64 1947049854456 to ptr), align 8
  store i32 %cnd7096.i.in, ptr inttoptr (i64 1947049854460 to ptr), align 4
  %ld7114.i = load i32, ptr inttoptr (i64 1947049854456 to ptr), align 8
  store i32 %ld7114.i, ptr inttoptr (i64 1947049854464 to ptr), align 512
  store i32 %ld7114.i, ptr inttoptr (i64 1947049854468 to ptr), align 4
  %ld7134.i = load i8, ptr inttoptr (i64 1947049854352 to ptr), align 16
  %254 = and i8 %ld7134.i, 1
  %cmp7140.i = icmp eq i8 %254, 0
  %cnd7156.i.in.in = select i1 %cmp7140.i, ptr inttoptr (i64 1947049854344 to ptr), ptr inttoptr (i64 1947049854464 to ptr)
  %cnd7156.i.in = load i32, ptr %cnd7156.i.in.in, align 8
  store i32 %cnd7156.i.in, ptr inttoptr (i64 1947049854472 to ptr), align 8
  store i32 %cnd7156.i.in, ptr inttoptr (i64 1947049854476 to ptr), align 4
  %ld7174.i = load i8, ptr inttoptr (i64 1947049853750 to ptr), align 2
  %255 = and i8 %ld7174.i, 1
  %cmp7180.i = icmp eq i8 %255, 0
  %cnd7196.i.in.in = select i1 %cmp7180.i, ptr inttoptr (i64 1947049854472 to ptr), ptr inttoptr (i64 1947049853288 to ptr)
  %cnd7196.i.in = load i32, ptr %cnd7196.i.in.in, align 8
  store i32 %cnd7196.i.in, ptr inttoptr (i64 1947049854480 to ptr), align 16
  store i32 %cnd7196.i.in, ptr inttoptr (i64 1947049854484 to ptr), align 4
  %ld7214.i = load i8, ptr inttoptr (i64 1947049853756 to ptr), align 4
  %256 = and i8 %ld7214.i, 1
  %cmp7220.i = icmp eq i8 %256, 0
  %cnd7236.i.in.in = select i1 %cmp7220.i, ptr inttoptr (i64 1947049854480 to ptr), ptr inttoptr (i64 1947049854198 to ptr)
  %cnd7236.i.in = load i32, ptr %cnd7236.i.in.in, align 2
  store i32 %cnd7236.i.in, ptr inttoptr (i64 1947049854488 to ptr), align 8
  store i32 %cnd7236.i.in, ptr inttoptr (i64 1947049854492 to ptr), align 4
  %ld7254.i = load i8, ptr inttoptr (i64 1947049853786 to ptr), align 2
  %257 = and i8 %ld7254.i, 1
  %cmp7260.i = icmp eq i8 %257, 0
  %cnd7276.i.in.in = select i1 %cmp7260.i, ptr inttoptr (i64 1947049854488 to ptr), ptr inttoptr (i64 1947049853792 to ptr)
  %cnd7276.i.in = load i32, ptr %cnd7276.i.in.in, align 8
  store i32 %cnd7276.i.in, ptr inttoptr (i64 1947049854496 to ptr), align 32
  store i32 %cnd7276.i.in, ptr inttoptr (i64 1947049854500 to ptr), align 4
  %ld7294.i = load i8, ptr inttoptr (i64 1947049854352 to ptr), align 16
  %258 = and i8 %ld7294.i, 1
  %cmp7300.i = icmp eq i8 %258, 0
  br i1 %cmp7300.i, label %t_end7305.i, label %t_else7304.i

t_else7304.i:                                     ; preds = %t_end6902.i
  %ld7307.i = load i32, ptr inttoptr (i64 1947049853946 to ptr), align 2
  br label %t_end7305.i

t_end7305.i:                                      ; preds = %t_end6902.i, %t_else7304.i
  %cnd7311.i = phi i32 [ %ld7307.i, %t_else7304.i ], [ 0, %t_end6902.i ]
  store i32 %cnd7311.i, ptr inttoptr (i64 1947049854504 to ptr), align 8
  store i32 %cnd7311.i, ptr inttoptr (i64 1947049854508 to ptr), align 4
  %ld7329.i = load i32, ptr inttoptr (i64 1947049853995 to ptr), align 1
  store i32 %ld7329.i, ptr inttoptr (i64 1947049854520 to ptr), align 8
  store i32 %ld7329.i, ptr inttoptr (i64 1947049854524 to ptr), align 4
  %ld7349.i = load i32, ptr inttoptr (i64 1947049854520 to ptr), align 8
  %ld7353.i = load i32, ptr inttoptr (i64 1947049853954 to ptr), align 2
  %cmp7356.i = icmp ult i32 %ld7349.i, %ld7353.i
  %t7359.i = zext i1 %cmp7356.i to i8
  store i8 %t7359.i, ptr inttoptr (i64 1947049854528 to ptr), align 64
  store i8 %t7359.i, ptr inttoptr (i64 1947049854529 to ptr), align 1
  %ld7375.i = load i32, ptr inttoptr (i64 1947049854520 to ptr), align 8
  %ld7379.i = load i32, ptr inttoptr (i64 1947049853954 to ptr), align 2
  %cmp7386.i = icmp slt i32 %ld7375.i, %ld7379.i
  %t7389.i = zext i1 %cmp7386.i to i8
  store i8 %t7389.i, ptr inttoptr (i64 1947049854530 to ptr), align 2
  store i8 %t7389.i, ptr inttoptr (i64 1947049854531 to ptr), align 1
  %ld7405.i = load i8, ptr inttoptr (i64 1947049853728 to ptr), align 32
  %259 = and i8 %ld7405.i, 1
  %cmp7411.i = icmp eq i8 %259, 0
  %.val2332 = load i8, ptr inttoptr (i64 1947049854530 to ptr), align 2
  %.val2333 = load i8, ptr inttoptr (i64 1947049854528 to ptr), align 64
  %cnd7427.i.in.in = select i1 %cmp7411.i, i8 %.val2332, i8 %.val2333
  %cnd7427.i.in = and i8 %cnd7427.i.in.in, 1
  store i8 %cnd7427.i.in, ptr inttoptr (i64 1947049854532 to ptr), align 4
  store i8 %cnd7427.i.in, ptr inttoptr (i64 1947049854533 to ptr), align 1
  %ld7445.i = load i32, ptr inttoptr (i64 1947049854520 to ptr), align 8
  %ld7449.i = load i32, ptr inttoptr (i64 1947049853954 to ptr), align 2
  %cmp7454.i = icmp eq i32 %ld7445.i, %ld7449.i
  %t7457.i = zext i1 %cmp7454.i to i8
  store i8 %t7457.i, ptr inttoptr (i64 1947049854534 to ptr), align 2
  store i8 %t7457.i, ptr inttoptr (i64 1947049854535 to ptr), align 1
  %ld7473.i = load i8, ptr inttoptr (i64 1947049853730 to ptr), align 2
  %260 = and i8 %ld7473.i, 1
  %cmp7479.i = icmp eq i8 %260, 0
  %.2472 = select i1 %cmp7479.i, i8 1, i8 3
  %.val2475 = load i8, ptr inttoptr (i64 1947049854534 to ptr), align 2
  %.val2476 = load i8, ptr inttoptr (i64 1947049854532 to ptr), align 4
  %ld7490.i = select i1 %cmp7479.i, i8 %.val2475, i8 %.val2476
  %261 = and i8 %ld7490.i, %.2472
  store i8 %261, ptr inttoptr (i64 1947049854536 to ptr), align 8
  store i8 %261, ptr inttoptr (i64 1947049854537 to ptr), align 1
  %ld7513.i = load i8, ptr inttoptr (i64 1947049853726 to ptr), align 2
  %ld7517.i = load i8, ptr inttoptr (i64 1947049854536 to ptr), align 8
  %262 = xor i8 %ld7517.i, %ld7513.i
  %op7522.i2202 = and i8 %262, 1
  store i8 %op7522.i2202, ptr inttoptr (i64 1947049854538 to ptr), align 2
  store i8 %op7522.i2202, ptr inttoptr (i64 1947049854539 to ptr), align 1
  %ld7541.i = load i8, ptr inttoptr (i64 1947049853778 to ptr), align 2
  %263 = and i8 %ld7541.i, 1
  %cmp7544.i.not = icmp eq i8 %263, 0
  br i1 %cmp7544.i.not, label %ifend7630.i, label %then7547.i

then7547.i:                                       ; preds = %t_end7305.i
  %ld7550.i = load i8, ptr inttoptr (i64 1947049854538 to ptr), align 2
  %264 = and i8 %ld7550.i, 1
  br i1 %cmp2924.i.not, label %ifend7589.i, label %rhs7562.i

rhs7562.i:                                        ; preds = %then7547.i
  %z7568.i = zext nneg i8 %264 to i64
  %cmp7572.i.not = icmp eq i64 %vid1613.i.0, %z7568.i
  br i1 %cmp7572.i.not, label %ifend7589.i, label %then7578.i

then7578.i:                                       ; preds = %rhs7562.i
  store i64 %component_id_id1613.i.0, ptr inttoptr (i64 1946994016296 to ptr), align 8
  store i64 140, ptr inttoptr (i64 1946994016304 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1946994016312 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1946994016320 to ptr), align 64
  store i64 %component_top_id_id1613.i.0, ptr inttoptr (i64 1946994016328 to ptr), align 8
  store i64 5934396218661075136, ptr inttoptr (i64 1946994016336 to ptr), align 16
  store i64 185, ptr inttoptr (i64 1946994016360 to ptr), align 8
  store i64 %vid1613.i.0, ptr inttoptr (i64 1946994016344 to ptr), align 8
  store i64 %z7568.i, ptr inttoptr (i64 1946994016352 to ptr), align 32
  br label %ifend7589.i

ifend7589.i:                                      ; preds = %rhs7562.i, %then7547.i, %then7578.i
  store i8 %264, ptr inttoptr (i64 1947049854541 to ptr), align 1
  store i8 %264, ptr inttoptr (i64 1947049854545 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1947049854540 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1947049854544 to ptr), align 16
  br label %ifend7630.i

ifend7630.i:                                      ; preds = %t_end7305.i, %ifend7589.i
  %ld7632.i = load i8, ptr inttoptr (i64 1947049854541 to ptr), align 1
  %265 = and i8 %ld7632.i, 3
  store i8 %265, ptr inttoptr (i64 1947049854546 to ptr), align 2
  store i8 %265, ptr inttoptr (i64 1947049854547 to ptr), align 1
  %ld7652.i = load i8, ptr inttoptr (i64 1947049854546 to ptr), align 2
  %266 = and i8 %ld7652.i, 1
  store i8 %266, ptr inttoptr (i64 1947049854548 to ptr), align 4
  store i8 %266, ptr inttoptr (i64 1947049854549 to ptr), align 1
  %267 = lshr i8 %ld7652.i, 1
  %268 = and i8 %267, 1
  store i8 %268, ptr inttoptr (i64 1947049854550 to ptr), align 2
  store i8 %268, ptr inttoptr (i64 1947049854551 to ptr), align 1
  %ld7702.i = load i8, ptr inttoptr (i64 1947049854548 to ptr), align 4
  %269 = and i8 %ld7702.i, 1
  %cmp7708.i = icmp eq i8 %269, 0
  %.2296 = select i1 %cmp7708.i, ptr inttoptr (i64 1947049853264 to ptr), ptr inttoptr (i64 1947049853622 to ptr)
  %cnd7724.i.in = load i32, ptr %.2296, align 2
  store i32 %cnd7724.i.in, ptr inttoptr (i64 1947049854552 to ptr), align 8
  store i32 %cnd7724.i.in, ptr inttoptr (i64 1947049854556 to ptr), align 4
  %ld7742.i = load i32, ptr inttoptr (i64 1947049854552 to ptr), align 8
  %ld7748.i = load i32, ptr inttoptr (i64 1947049853272 to ptr), align 8
  %add.narrowed2203 = add i32 %ld7748.i, %ld7742.i
  %add.narrowed.overflow2204 = icmp ult i32 %add.narrowed2203, %ld7742.i
  store i32 %add.narrowed2203, ptr inttoptr (i64 1947049854560 to ptr), align 32
  store i32 %add.narrowed2203, ptr inttoptr (i64 1947049854564 to ptr), align 4
  %t7791.i = zext i1 %add.narrowed.overflow2204 to i8
  store i8 %t7791.i, ptr inttoptr (i64 1947049855169 to ptr), align 1
  %ld7793.i = load i8, ptr inttoptr (i64 1947049854550 to ptr), align 2
  %270 = and i8 %ld7793.i, 1
  %cmp7799.i = icmp eq i8 %270, 0
  %cnd7815.i.in.in = select i1 %cmp7799.i, ptr inttoptr (i64 1947049854560 to ptr), ptr inttoptr (i64 1947049854214 to ptr)
  %cnd7815.i.in = load i32, ptr %cnd7815.i.in.in, align 2
  store i32 %cnd7815.i.in, ptr inttoptr (i64 1947049854568 to ptr), align 8
  store i32 %cnd7815.i.in, ptr inttoptr (i64 1947049854572 to ptr), align 4
  %ld7833.i = load i32, ptr inttoptr (i64 1947049853995 to ptr), align 1
  store i32 %ld7833.i, ptr inttoptr (i64 1947049854576 to ptr), align 16
  store i32 %ld7833.i, ptr inttoptr (i64 1947049854580 to ptr), align 4
  %ld7853.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld7858.i = load i8, ptr inttoptr (i64 1947049853662 to ptr), align 2
  %271 = and i8 %ld7858.i, 31
  %m7860.i = zext nneg i8 %271 to i32
  %asr.i = ashr i32 %ld7853.i, %m7860.i
  store i32 %asr.i, ptr inttoptr (i64 1947049854584 to ptr), align 8
  store i32 %asr.i, ptr inttoptr (i64 1947049854588 to ptr), align 4
  %ld7882.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld7886.i = load i8, ptr inttoptr (i64 1947049853662 to ptr), align 2
  %272 = and i8 %ld7886.i, 31
  %m7888.i = zext nneg i8 %272 to i32
  %shr7892.i = lshr i32 %ld7882.i, %m7888.i
  store i32 %shr7892.i, ptr inttoptr (i64 1947049854592 to ptr), align 128
  store i32 %shr7892.i, ptr inttoptr (i64 1947049854596 to ptr), align 4
  %ld7911.i = load i8, ptr inttoptr (i64 1947049853690 to ptr), align 2
  %273 = and i8 %ld7911.i, 1
  %cmp7917.i = icmp eq i8 %273, 0
  %.val2334 = load i32, ptr inttoptr (i64 1947049854592 to ptr), align 128
  %.val2335 = load i32, ptr inttoptr (i64 1947049854584 to ptr), align 8
  %cnd7933.i.in = select i1 %cmp7917.i, i32 %.val2334, i32 %.val2335
  store i32 %cnd7933.i.in, ptr inttoptr (i64 1947049854600 to ptr), align 8
  store i32 %cnd7933.i.in, ptr inttoptr (i64 1947049854604 to ptr), align 4
  %ld7951.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld7955.i = load i8, ptr inttoptr (i64 1947049853662 to ptr), align 2
  %274 = and i8 %ld7955.i, 31
  %m7957.i = zext nneg i8 %274 to i32
  %shl7961.i = shl i32 %ld7951.i, %m7957.i
  store i32 %shl7961.i, ptr inttoptr (i64 1947049854608 to ptr), align 16
  store i32 %shl7961.i, ptr inttoptr (i64 1947049854612 to ptr), align 4
  %ld7980.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld7984.i = load i32, ptr inttoptr (i64 1947049853654 to ptr), align 2
  %op7989.i2205 = and i32 %ld7984.i, %ld7980.i
  store i32 %op7989.i2205, ptr inttoptr (i64 1947049854616 to ptr), align 8
  store i32 %op7989.i2205, ptr inttoptr (i64 1947049854620 to ptr), align 4
  %ld8008.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8012.i = load i32, ptr inttoptr (i64 1947049853654 to ptr), align 2
  %op8017.i2206 = or i32 %ld8012.i, %ld8008.i
  store i32 %op8017.i2206, ptr inttoptr (i64 1947049854624 to ptr), align 32
  store i32 %op8017.i2206, ptr inttoptr (i64 1947049854628 to ptr), align 4
  %ld8036.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %275 = and i8 %ld8036.i, 1
  %cmp8042.i = icmp eq i8 %275, 0
  %.val2336 = load i32, ptr inttoptr (i64 1947049854624 to ptr), align 32
  %.val2337 = load i32, ptr inttoptr (i64 1947049854616 to ptr), align 8
  %cnd8058.i.in = select i1 %cmp8042.i, i32 %.val2336, i32 %.val2337
  store i32 %cnd8058.i.in, ptr inttoptr (i64 1947049854632 to ptr), align 8
  store i32 %cnd8058.i.in, ptr inttoptr (i64 1947049854636 to ptr), align 4
  %ld8076.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8080.i = load i32, ptr inttoptr (i64 1947049853654 to ptr), align 2
  %op8085.i2207 = xor i32 %ld8080.i, %ld8076.i
  store i32 %op8085.i2207, ptr inttoptr (i64 1947049854640 to ptr), align 16
  store i32 %op8085.i2207, ptr inttoptr (i64 1947049854644 to ptr), align 4
  %ld8104.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %276 = and i8 %ld8104.i, 1
  %cmp8110.i = icmp eq i8 %276, 0
  %.val2338 = load i32, ptr inttoptr (i64 1947049854640 to ptr), align 16
  %.val2339 = load i32, ptr inttoptr (i64 1947049854600 to ptr), align 8
  %cnd8126.i.in = select i1 %cmp8110.i, i32 %.val2338, i32 %.val2339
  store i32 %cnd8126.i.in, ptr inttoptr (i64 1947049854648 to ptr), align 8
  store i32 %cnd8126.i.in, ptr inttoptr (i64 1947049854652 to ptr), align 4
  %ld8144.i = load i8, ptr inttoptr (i64 1947049853736 to ptr), align 8
  %277 = and i8 %ld8144.i, 1
  %cmp8150.i = icmp eq i8 %277, 0
  %.val2340 = load i32, ptr inttoptr (i64 1947049854648 to ptr), align 8
  %.val2341 = load i32, ptr inttoptr (i64 1947049854632 to ptr), align 8
  %cnd8166.i.in = select i1 %cmp8150.i, i32 %.val2340, i32 %.val2341
  store i32 %cnd8166.i.in, ptr inttoptr (i64 1947049854656 to ptr), align 64
  store i32 %cnd8166.i.in, ptr inttoptr (i64 1947049854660 to ptr), align 4
  %ld8184.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8188.i = load i32, ptr inttoptr (i64 1947049853654 to ptr), align 2
  %cmp8191.i = icmp ult i32 %ld8184.i, %ld8188.i
  %t8194.i = zext i1 %cmp8191.i to i8
  store i8 %t8194.i, ptr inttoptr (i64 1947049854664 to ptr), align 8
  store i8 %t8194.i, ptr inttoptr (i64 1947049854665 to ptr), align 1
  %ld8210.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8214.i = load i32, ptr inttoptr (i64 1947049853654 to ptr), align 2
  %cmp8223.i = icmp slt i32 %ld8210.i, %ld8214.i
  %t8226.i = zext i1 %cmp8223.i to i8
  store i8 %t8226.i, ptr inttoptr (i64 1947049854666 to ptr), align 2
  store i8 %t8226.i, ptr inttoptr (i64 1947049854667 to ptr), align 1
  %ld8242.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %278 = and i8 %ld8242.i, 1
  %cmp8248.i = icmp eq i8 %278, 0
  %.val2342 = load i8, ptr inttoptr (i64 1947049854666 to ptr), align 2
  %.val2343 = load i8, ptr inttoptr (i64 1947049854664 to ptr), align 8
  %cnd8264.i.in.in = select i1 %cmp8248.i, i8 %.val2342, i8 %.val2343
  %cnd8264.i.in = and i8 %cnd8264.i.in.in, 1
  %t8266.i = zext nneg i8 %cnd8264.i.in to i32
  store i32 %t8266.i, ptr inttoptr (i64 1947049854668 to ptr), align 4
  store i32 %t8266.i, ptr inttoptr (i64 1947049854672 to ptr), align 16
  %ld8282.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8288.i = load i32, ptr inttoptr (i64 1947049853654 to ptr), align 2
  %add.narrowed2208 = add i32 %ld8288.i, %ld8282.i
  %add.narrowed.overflow2209 = icmp ult i32 %add.narrowed2208, %ld8282.i
  store i32 %add.narrowed2208, ptr inttoptr (i64 1947049854676 to ptr), align 4
  store i32 %add.narrowed2208, ptr inttoptr (i64 1947049854680 to ptr), align 8
  %t8331.i = zext i1 %add.narrowed.overflow2209 to i8
  store i8 %t8331.i, ptr inttoptr (i64 1947049855156 to ptr), align 4
  %ld8333.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %279 = and i8 %ld8333.i, 1
  %cmp8339.i = icmp eq i8 %279, 0
  %.val2344 = load i32, ptr inttoptr (i64 1947049854676 to ptr), align 4
  %.val2345 = load i32, ptr inttoptr (i64 1947049854608 to ptr), align 16
  %cnd8355.i.in = select i1 %cmp8339.i, i32 %.val2344, i32 %.val2345
  store i32 %cnd8355.i.in, ptr inttoptr (i64 1947049854684 to ptr), align 4
  store i32 %cnd8355.i.in, ptr inttoptr (i64 1947049854688 to ptr), align 32
  %ld8373.i = load i8, ptr inttoptr (i64 1947049853736 to ptr), align 8
  %280 = and i8 %ld8373.i, 1
  %cmp8379.i = icmp eq i8 %280, 0
  %.val2346 = load i32, ptr inttoptr (i64 1947049854684 to ptr), align 4
  %.val2347 = load i32, ptr inttoptr (i64 1947049854668 to ptr), align 4
  %cnd8395.i.in = select i1 %cmp8379.i, i32 %.val2346, i32 %.val2347
  store i32 %cnd8395.i.in, ptr inttoptr (i64 1947049854692 to ptr), align 4
  store i32 %cnd8395.i.in, ptr inttoptr (i64 1947049854696 to ptr), align 8
  %ld8413.i = load i8, ptr inttoptr (i64 1947049853738 to ptr), align 2
  %281 = and i8 %ld8413.i, 1
  %cmp8419.i = icmp eq i8 %281, 0
  %.val2348 = load i32, ptr inttoptr (i64 1947049854692 to ptr), align 4
  %.val2349 = load i32, ptr inttoptr (i64 1947049854656 to ptr), align 64
  %cnd8435.i.in = select i1 %cmp8419.i, i32 %.val2348, i32 %.val2349
  store i32 %cnd8435.i.in, ptr inttoptr (i64 1947049854700 to ptr), align 4
  store i32 %cnd8435.i.in, ptr inttoptr (i64 1947049854704 to ptr), align 16
  %ld8453.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8457.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %op8462.i2210 = and i32 %ld8457.i, %ld8453.i
  store i32 %op8462.i2210, ptr inttoptr (i64 1947049854708 to ptr), align 4
  store i32 %op8462.i2210, ptr inttoptr (i64 1947049854712 to ptr), align 8
  %ld8481.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8485.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %op8490.i2211 = or i32 %ld8485.i, %ld8481.i
  store i32 %op8490.i2211, ptr inttoptr (i64 1947049854716 to ptr), align 4
  store i32 %op8490.i2211, ptr inttoptr (i64 1947049854720 to ptr), align 256
  %ld8509.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %282 = and i8 %ld8509.i, 1
  %cmp8515.i = icmp eq i8 %282, 0
  %.val2350 = load i32, ptr inttoptr (i64 1947049854716 to ptr), align 4
  %.val2351 = load i32, ptr inttoptr (i64 1947049854708 to ptr), align 4
  %cnd8531.i.in = select i1 %cmp8515.i, i32 %.val2350, i32 %.val2351
  store i32 %cnd8531.i.in, ptr inttoptr (i64 1947049854724 to ptr), align 4
  store i32 %cnd8531.i.in, ptr inttoptr (i64 1947049854728 to ptr), align 8
  %ld8549.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8554.i = load i8, ptr inttoptr (i64 1947049853970 to ptr), align 2
  %283 = and i8 %ld8554.i, 31
  %m8556.i = zext nneg i8 %283 to i32
  %asr8562.i = ashr i32 %ld8549.i, %m8556.i
  store i32 %asr8562.i, ptr inttoptr (i64 1947049854732 to ptr), align 4
  store i32 %asr8562.i, ptr inttoptr (i64 1947049854736 to ptr), align 16
  %ld8581.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8585.i = load i8, ptr inttoptr (i64 1947049853970 to ptr), align 2
  %284 = and i8 %ld8585.i, 31
  %m8587.i = zext nneg i8 %284 to i32
  %shr8591.i = lshr i32 %ld8581.i, %m8587.i
  store i32 %shr8591.i, ptr inttoptr (i64 1947049854740 to ptr), align 4
  store i32 %shr8591.i, ptr inttoptr (i64 1947049854744 to ptr), align 8
  %ld8610.i = load i8, ptr inttoptr (i64 1947049853690 to ptr), align 2
  %285 = and i8 %ld8610.i, 1
  %cmp8616.i = icmp eq i8 %285, 0
  %.val2352 = load i32, ptr inttoptr (i64 1947049854740 to ptr), align 4
  %.val2353 = load i32, ptr inttoptr (i64 1947049854732 to ptr), align 4
  %cnd8632.i.in = select i1 %cmp8616.i, i32 %.val2352, i32 %.val2353
  store i32 %cnd8632.i.in, ptr inttoptr (i64 1947049854748 to ptr), align 4
  store i32 %cnd8632.i.in, ptr inttoptr (i64 1947049854752 to ptr), align 32
  %ld8650.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8654.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %op8659.i2212 = xor i32 %ld8654.i, %ld8650.i
  store i32 %op8659.i2212, ptr inttoptr (i64 1947049854756 to ptr), align 4
  store i32 %op8659.i2212, ptr inttoptr (i64 1947049854760 to ptr), align 8
  %ld8678.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %286 = and i8 %ld8678.i, 1
  %cmp8684.i = icmp eq i8 %286, 0
  %.val2354 = load i32, ptr inttoptr (i64 1947049854756 to ptr), align 4
  %.val2355 = load i32, ptr inttoptr (i64 1947049854748 to ptr), align 4
  %cnd8700.i.in = select i1 %cmp8684.i, i32 %.val2354, i32 %.val2355
  store i32 %cnd8700.i.in, ptr inttoptr (i64 1947049854764 to ptr), align 4
  store i32 %cnd8700.i.in, ptr inttoptr (i64 1947049854768 to ptr), align 16
  %ld8718.i = load i8, ptr inttoptr (i64 1947049853736 to ptr), align 8
  %287 = and i8 %ld8718.i, 1
  %cmp8724.i = icmp eq i8 %287, 0
  %.val2356 = load i32, ptr inttoptr (i64 1947049854764 to ptr), align 4
  %.val2357 = load i32, ptr inttoptr (i64 1947049854724 to ptr), align 4
  %cnd8740.i.in = select i1 %cmp8724.i, i32 %.val2356, i32 %.val2357
  store i32 %cnd8740.i.in, ptr inttoptr (i64 1947049854772 to ptr), align 4
  store i32 %cnd8740.i.in, ptr inttoptr (i64 1947049854776 to ptr), align 8
  %ld8758.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8762.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %cmp8765.i = icmp ult i32 %ld8758.i, %ld8762.i
  %t8768.i = zext i1 %cmp8765.i to i8
  store i8 %t8768.i, ptr inttoptr (i64 1947049854780 to ptr), align 4
  store i8 %t8768.i, ptr inttoptr (i64 1947049854781 to ptr), align 1
  %ld8784.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8788.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %cmp8797.i = icmp slt i32 %ld8784.i, %ld8788.i
  %t8800.i = zext i1 %cmp8797.i to i8
  store i8 %t8800.i, ptr inttoptr (i64 1947049854782 to ptr), align 2
  store i8 %t8800.i, ptr inttoptr (i64 1947049854783 to ptr), align 1
  %ld8816.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %288 = and i8 %ld8816.i, 1
  %cmp8822.i = icmp eq i8 %288, 0
  %.val2358 = load i8, ptr inttoptr (i64 1947049854782 to ptr), align 2
  %.val2359 = load i8, ptr inttoptr (i64 1947049854780 to ptr), align 4
  %cnd8838.i.in.in = select i1 %cmp8822.i, i8 %.val2358, i8 %.val2359
  %cnd8838.i.in = and i8 %cnd8838.i.in.in, 1
  %t8840.i = zext nneg i8 %cnd8838.i.in to i32
  store i32 %t8840.i, ptr inttoptr (i64 1947049854784 to ptr), align 64
  store i32 %t8840.i, ptr inttoptr (i64 1947049854788 to ptr), align 4
  %ld8856.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8860.i = load i8, ptr inttoptr (i64 1947049853972 to ptr), align 4
  %289 = and i8 %ld8860.i, 31
  %m8862.i = zext nneg i8 %289 to i32
  %shl8866.i = shl i32 %ld8856.i, %m8862.i
  store i32 %shl8866.i, ptr inttoptr (i64 1947049854792 to ptr), align 8
  store i32 %shl8866.i, ptr inttoptr (i64 1947049854796 to ptr), align 4
  %ld8885.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8891.i = load i32, ptr inttoptr (i64 1947049853982 to ptr), align 2
  %add.narrowed2213 = add i32 %ld8891.i, %ld8885.i
  %add.narrowed.overflow2214 = icmp ult i32 %add.narrowed2213, %ld8885.i
  store i32 %add.narrowed2213, ptr inttoptr (i64 1947049854800 to ptr), align 16
  store i32 %add.narrowed2213, ptr inttoptr (i64 1947049854804 to ptr), align 4
  %t8934.i = zext i1 %add.narrowed.overflow2214 to i8
  store i8 %t8934.i, ptr inttoptr (i64 1947049855155 to ptr), align 1
  %ld8936.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %290 = and i8 %ld8936.i, 1
  %cmp8942.i = icmp eq i8 %290, 0
  %.val2360 = load i32, ptr inttoptr (i64 1947049854800 to ptr), align 16
  %.val2361 = load i32, ptr inttoptr (i64 1947049854792 to ptr), align 8
  %cnd8958.i.in = select i1 %cmp8942.i, i32 %.val2360, i32 %.val2361
  store i32 %cnd8958.i.in, ptr inttoptr (i64 1947049854808 to ptr), align 8
  store i32 %cnd8958.i.in, ptr inttoptr (i64 1947049854812 to ptr), align 4
  %ld8976.i = load i8, ptr inttoptr (i64 1947049853736 to ptr), align 8
  %291 = and i8 %ld8976.i, 1
  %cmp8982.i = icmp eq i8 %291, 0
  %.val2362 = load i32, ptr inttoptr (i64 1947049854808 to ptr), align 8
  %.val2363 = load i32, ptr inttoptr (i64 1947049854784 to ptr), align 64
  %cnd8998.i.in = select i1 %cmp8982.i, i32 %.val2362, i32 %.val2363
  store i32 %cnd8998.i.in, ptr inttoptr (i64 1947049854816 to ptr), align 32
  store i32 %cnd8998.i.in, ptr inttoptr (i64 1947049854820 to ptr), align 4
  %ld9016.i = load i8, ptr inttoptr (i64 1947049853738 to ptr), align 2
  %292 = and i8 %ld9016.i, 1
  %cmp9022.i = icmp eq i8 %292, 0
  %.val2364 = load i32, ptr inttoptr (i64 1947049854816 to ptr), align 32
  %.val2365 = load i32, ptr inttoptr (i64 1947049854772 to ptr), align 4
  %cnd9038.i.in = select i1 %cmp9022.i, i32 %.val2364, i32 %.val2365
  store i32 %cnd9038.i.in, ptr inttoptr (i64 1947049854824 to ptr), align 8
  store i32 %cnd9038.i.in, ptr inttoptr (i64 1947049854828 to ptr), align 4
  %ld9056.i = load i8, ptr inttoptr (i64 1947049853806 to ptr), align 2
  %293 = and i8 %ld9056.i, 1
  %cmp9062.i = icmp eq i8 %293, 0
  %.val2366 = load i32, ptr inttoptr (i64 1947049854824 to ptr), align 8
  %.val2367 = load i32, ptr inttoptr (i64 1947049854700 to ptr), align 4
  %cnd9078.i.in = select i1 %cmp9062.i, i32 %.val2366, i32 %.val2367
  store i32 %cnd9078.i.in, ptr inttoptr (i64 1947049854832 to ptr), align 16
  store i32 %cnd9078.i.in, ptr inttoptr (i64 1947049854836 to ptr), align 4
  %ld9096.i = load i8, ptr inttoptr (i64 1947049853808 to ptr), align 16
  %294 = and i8 %ld9096.i, 1
  %cmp9102.i = icmp eq i8 %294, 0
  %cnd9118.i.in.in = select i1 %cmp9102.i, ptr inttoptr (i64 1947049854496 to ptr), ptr inttoptr (i64 1947049854832 to ptr)
  %cnd9118.i.in = load i32, ptr %cnd9118.i.in.in, align 16
  store i32 %cnd9118.i.in, ptr inttoptr (i64 1947049854840 to ptr), align 8
  store i32 %cnd9118.i.in, ptr inttoptr (i64 1947049854844 to ptr), align 4
  %ld2.i952431 = load i64, ptr inttoptr (i64 1946993950728 to ptr), align 8
  %cmp2432 = icmp eq i64 %ld2.i952431, %g.last_command_id.1
  br i1 %cmp2432, label %body20, label %ifend

body20:                                           ; preds = %ifend7630.i, %body20
  call void @Sleep(i32 1)
  %ld2.i95 = load i64, ptr inttoptr (i64 1946993950728 to ptr), align 8
  %cmp = icmp eq i64 %ld2.i95, %g.last_command_id.1
  br i1 %cmp, label %body20, label %ifend

ifend:                                            ; preds = %body20, %ifend7630.i
  %ld2.i95.lcssa = phi i64 [ %ld2.i952431, %ifend7630.i ], [ %ld2.i95, %body20 ]
  store i64 %ld2.i95.lcssa, ptr inttoptr (i64 1946994016280 to ptr), align 8
  %ld2.i81 = load i64, ptr inttoptr (i64 1946993950720 to ptr), align 131072
  switch i64 %ld2.i81, label %loop16 [
    i64 0, label %case
    i64 3, label %case50
    i64 2, label %vector.body
  ]

vector.body:                                      ; preds = %ifend, %vector.body
  %index = phi i64 [ %index.next.1, %vector.body ], [ 0, %ifend ]
  %295 = shl nuw nsw i64 %index, 3
  %296 = getelementptr i8, ptr inttoptr (i64 1946994147328 to ptr), i64 %295
  %297 = getelementptr i8, ptr inttoptr (i64 1947062763520 to ptr), i64 %295
  %298 = getelementptr i8, ptr %297, i64 16
  %wide.load = load <2 x i64>, ptr %297, align 64
  %wide.load2481 = load <2 x i64>, ptr %298, align 16
  %299 = getelementptr i8, ptr %296, i64 16
  store <2 x i64> %wide.load, ptr %296, align 64
  store <2 x i64> %wide.load2481, ptr %299, align 16
  %index.next = shl i64 %index, 3
  %300 = or disjoint i64 %index.next, 32
  %301 = getelementptr i8, ptr inttoptr (i64 1946994147328 to ptr), i64 %300
  %302 = getelementptr i8, ptr inttoptr (i64 1947062763520 to ptr), i64 %300
  %303 = getelementptr i8, ptr %302, i64 16
  %wide.load.1 = load <2 x i64>, ptr %302, align 32
  %wide.load2481.1 = load <2 x i64>, ptr %303, align 16
  %304 = getelementptr i8, ptr %301, i64 16
  store <2 x i64> %wide.load.1, ptr %301, align 32
  store <2 x i64> %wide.load2481.1, ptr %304, align 16
  %index.next.1 = add nuw nsw i64 %index, 8
  %305 = icmp eq i64 %index.next.1, 1024
  br i1 %305, label %loop.loopexit, label %vector.body, !llvm.loop !0

case:                                             ; preds = %ifend
  %ld2.i200 = load i64, ptr inttoptr (i64 1946994016264 to ptr), align 8
  store i64 1, ptr inttoptr (i64 1946994016368 to ptr), align 16
  %ld2.i4973.i = load i64, ptr inttoptr (i64 1946994016272 to ptr), align 16
  switch i64 %ld2.i4973.i, label %next9.i [
    i64 1, label %mode_run.exit
    i64 2, label %rhs.i879
  ]

rhs.i879:                                         ; preds = %case
  %op.i881 = add i64 %g.cycle.0.ph, 1
  %cmp4.i = icmp sgt i64 %op.i881, -1
  br i1 %cmp4.i, label %mode_run.exit, label %next9.i

next9.i:                                          ; preds = %case, %rhs.i879
  %ld2.i4959.i = load i64, ptr inttoptr (i64 1946994016296 to ptr), align 8
  %cmp12.i.not = icmp eq i64 %ld2.i4959.i, 0
  br i1 %cmp12.i.not, label %loop.i257.preheader, label %mode_run.exit

loop.i257.preheader:                              ; preds = %next9.i
  %ld2.i4936.i2446 = load i64, ptr inttoptr (i64 1946993950728 to ptr), align 8
  %cmp22.i2447 = icmp eq i64 %ld2.i4936.i2446, %ld2.i95.lcssa
  %cmp36.i2448 = icmp sgt i64 %ld2.i200, %g.cycle.0.ph
  %or.cond2449 = select i1 %cmp22.i2447, i1 %cmp36.i2448, i1 false
  br i1 %or.cond2449, label %body.i258, label %mode_run.exit

loop.i257.loopexit:                               ; preds = %ifend7630.i.i, %rhs4903.i, %ifend4890.i
  %ld2.i4936.i = load i64, ptr inttoptr (i64 1946993950728 to ptr), align 8
  %cmp22.i = icmp eq i64 %ld2.i4936.i, %ld2.i95.lcssa
  %cmp36.i = icmp sgt i64 %ld2.i200, %g.cycle.2.lcssa
  %or.cond = select i1 %cmp22.i, i1 %cmp36.i, i1 false
  br i1 %or.cond, label %body.i258, label %mode_run.exit

body.i258:                                        ; preds = %loop.i257.preheader, %loop.i257.loopexit
  %g.cycle.12459 = phi i64 [ %g.cycle.2.lcssa, %loop.i257.loopexit ], [ %g.cycle.0.ph, %loop.i257.preheader ]
  %g.time_component_last.12458 = phi i64 [ %g.time_component_last.2.lcssa, %loop.i257.loopexit ], [ %g.time_component_last.0.ph, %loop.i257.preheader ]
  %speed.i.02457 = phi i64 [ %speed.i.1, %loop.i257.loopexit ], [ 1, %loop.i257.preheader ]
  %last_target_speed.i.02456 = phi i64 [ %last_target_speed.i.1, %loop.i257.loopexit ], [ 0, %loop.i257.preheader ]
  %nanos_per_cycle.i.02454 = phi i64 [ %qz4877.i, %loop.i257.loopexit ], [ 0, %loop.i257.preheader ]
  %burst_cycles.i.02453 = phi i64 [ %burst_cycles.i.1, %loop.i257.loopexit ], [ 1, %loop.i257.preheader ]
  %last_time.i.02452 = phi i64 [ %op3.i900, %loop.i257.loopexit ], [ 0, %loop.i257.preheader ]
  %orig_start_cycle.i.02451 = phi i64 [ %orig_start_cycle.i.1, %loop.i257.loopexit ], [ %g.cycle.0.ph, %loop.i257.preheader ]
  %original_start_time.i.02450 = phi i64 [ %original_start_time.i.1, %loop.i257.loopexit ], [ 0, %loop.i257.preheader ]
  %ld2.i4929.i = load i64, ptr inttoptr (i64 1946993950736 to ptr), align 16
  %mmv.i = call i64 @llvm.smax.i64(i64 %ld2.i4929.i, i64 1)
  %cmp46.i.not = icmp eq i64 %mmv.i, %last_target_speed.i.02456
  br i1 %cmp46.i.not, label %ifend56.i, label %then49.i

then49.i:                                         ; preds = %body.i258
  call void @llvm.lifetime.start.p0(ptr nonnull %ft.i)
  call void @GetSystemTimePreciseAsFileTime(ptr nonnull %ft.i)
  %ld.i883 = load i64, ptr %ft.i, align 8
  %306 = mul i64 %ld.i883, 100
  %op3.i = add i64 %306, 6802270473709551616
  call void @llvm.lifetime.end.p0(ptr nonnull %ft.i)
  %ld2.i4922.i = load i64, ptr inttoptr (i64 1946993950736 to ptr), align 16
  %mmv54.i = call i64 @llvm.umin.i64(i64 %ld2.i4922.i, i64 10000000000000)
  br label %ifend56.i

ifend56.i:                                        ; preds = %body.i258, %then49.i
  %original_start_time.i.1 = phi i64 [ %op3.i, %then49.i ], [ %original_start_time.i.02450, %body.i258 ]
  %orig_start_cycle.i.1 = phi i64 [ %g.cycle.12459, %then49.i ], [ %orig_start_cycle.i.02451, %body.i258 ]
  %last_time.i.1 = phi i64 [ %op3.i, %then49.i ], [ %last_time.i.02452, %body.i258 ]
  %last_target_speed.i.1 = phi i64 [ %mmv.i, %then49.i ], [ %last_target_speed.i.02456, %body.i258 ]
  %speed.i.1 = phi i64 [ %mmv54.i, %then49.i ], [ %speed.i.02457, %body.i258 ]
  %op60.i = add i64 %g.cycle.12459, %burst_cycles.i.02453
  %mmv64.i = call i64 @llvm.smin.i64(i64 %ld2.i200, i64 %op60.i)
  %ld65.i261 = load i32, ptr inttoptr (i64 1947049855161 to ptr), align 1
  %cmp74.i2433 = icmp slt i64 %g.cycle.12459, %mmv64.i, !annotation !3
  br i1 %cmp74.i2433, label %body70.i, label %exit71.i, !annotation !3

body70.i:                                         ; preds = %ifend56.i, %ifend4859.i
  %g.cycle.22436 = phi i64 [ %op4861.i, %ifend4859.i ], [ %g.cycle.12459, %ifend56.i ]
  %g.time_component_last.22435 = phi i64 [ %mmv171.i, %ifend4859.i ], [ %g.time_component_last.12458, %ifend56.i ]
  %__stv_2233.i.02434 = phi i32 [ %t4069.i, %ifend4859.i ], [ %ld65.i261, %ifend56.i ]
  %op115.i = add i32 %__stv_2233.i.02434, 4
  %op166.i = sub i64 %g.cycle.22436, %g.cycle.12459, !annotation !3
  %op168.i = mul i64 %op166.i, %nanos_per_cycle.i.02454, !annotation !3
  %op169.i291 = add i64 %op168.i, %last_time.i.1, !annotation !3
  %mmv171.i = call i64 @llvm.umax.i64(i64 %g.time_component_last.22435, i64 %op169.i291), !annotation !3
  %307 = and i32 %__stv_2233.i.02434, 536870911, !annotation !3
  %op189.i = zext nneg i32 %307 to i64, !annotation !3
  %pa.i295 = add nuw nsw i64 %op189.i, 1949774841856, !annotation !3
  %p191.i296 = inttoptr i64 %pa.i295 to ptr, !annotation !3
  %ld192.i297 = load i32, ptr %p191.i296, align 1, !annotation !3
  %308 = and i32 %ld192.i297, 127, !annotation !3
  %cmp253.i = icmp ne i32 %308, 115, !annotation !3
  %cmp266.i = icmp ne i32 %308, 15, !annotation !3
  %op279.i2268.not = and i1 %cmp266.i, %cmp253.i, !annotation !3
  %309 = zext i32 %ld192.i297 to i64, !annotation !3
  %z304.i = select i1 %op279.i2268.not, i64 %309, i64 51, !annotation !3
  %shr313.i = lshr i64 %z304.i, 20
  %shr322.i = lshr i64 %z304.i, 7, !annotation !3
  %t362.i = and i64 %shr322.i, 31
  %t388.i = and i64 %z304.i, 4294963200
  %cmp405.i = icmp samesign ult i64 %z304.i, 2147483648, !annotation !3
  %z423.i = select i1 %cmp405.i, i64 0, i64 4294963200, !annotation !3
  %op431.i = or disjoint i64 %z423.i, %shr313.i, !annotation !3
  %shl445.i = and i64 %shr322.i, 30, !annotation !3
  %t335.i = and i64 %shr313.i, 4064, !annotation !3
  %shl456.i = and i64 %shr313.i, 2016, !annotation !3
  %op460.i = or disjoint i64 %shl445.i, %shl456.i, !annotation !3
  %t326.i = shl nuw nsw i64 %shr322.i, 11, !annotation !3
  %shl467.i = and i64 %t326.i, 2048, !annotation !3
  %310 = or disjoint i64 %op460.i, %shl467.i, !annotation !3
  %op482.i = or disjoint i64 %310, %z423.i, !annotation !3
  %op509.i = or disjoint i64 %t362.i, %t335.i, !annotation !3
  %op523.i = or disjoint i64 %op509.i, %z423.i, !annotation !3
  %shl584.i = and i64 %shr313.i, 2046, !annotation !3
  %t565.i = shl nuw nsw i64 %shr313.i, 11, !annotation !3
  %shl595.i = and i64 %t565.i, 2048, !annotation !3
  %z602.i = and i64 %z304.i, 1044480, !annotation !3
  %z616.i = select i1 %cmp405.i, i64 0, i64 4293918720, !annotation !3
  %op599.i = or disjoint i64 %shl584.i, %z602.i, !annotation !3
  %op610.i = or disjoint i64 %op599.i, %z616.i, !annotation !3
  %op624.i = or disjoint i64 %op610.i, %shl595.i, !annotation !3
  %t644.i = and i64 %z304.i, 127
  %cmp679.i = icmp ne i64 %t644.i, 103, !annotation !3
  %311 = and i64 %z304.i, 111, !annotation !3
  %312 = icmp ne i64 %311, 3, !annotation !3
  %op699.i2271.not = and i1 %cmp679.i, %312, !annotation !3
  %cmp711.i.not = icmp eq i64 %t644.i, 99, !annotation !3
  %cmp724.i.not = icmp eq i64 %t644.i, 35, !annotation !3
  %313 = and i64 %z304.i, 95, !annotation !3
  %op763.i2272.not = icmp eq i64 %313, 23, !annotation !3
  %cmp775.i.not = icmp eq i64 %t644.i, 111, !annotation !3
  %z814.i = select i1 %cmp775.i.not, i64 %op624.i, i64 0, !annotation !3
  %cnd821.i = select i1 %op763.i2272.not, i64 %t388.i, i64 %z814.i
  %cnd845.i = select i1 %cmp724.i.not, i64 %op523.i, i64 %cnd821.i
  %cnd869.i = select i1 %cmp711.i.not, i64 %op482.i, i64 %cnd845.i
  %cnd893.i = select i1 %op699.i2271.not, i64 %cnd869.i, i64 %op431.i
  %cnd893.i.tr = trunc nuw i64 %cnd893.i to i32, !annotation !3
  %t966.i = and i64 %cnd893.i, 31
  %shr1103.i = lshr i64 %z304.i, 12, !annotation !3
  %t1126.i = and i64 %shr1103.i, 1
  %shr1131.i = lshr i64 %z304.i, 13, !annotation !3
  %t1137.i = and i64 %shr1131.i, 1
  %t1107.i = lshr i64 %z304.i, 14, !annotation !3
  %t1148.i = and i64 %t1107.i, 1
  %t1168.i = xor i64 %t1137.i, 1
  %op1177.i = and i64 %t1168.i, %shr1103.i, !annotation !3
  %op1201.i = or i64 %t1126.i, %t1137.i, !annotation !3
  %t1213.i = xor i64 %t1126.i, 1
  %t1229.i = and i64 %shr1103.i, 3
  %t1284.i = xor i64 %t1148.i, 1
  %cmp1450.i = icmp eq i64 %t644.i, 103, !annotation !3
  %op1463.i2273 = or i1 %cmp1450.i, %cmp775.i.not, !annotation !3
  %t1441.i = select i1 %cmp1450.i, i64 2, i64 0
  %vid1613.i233.0 = select i1 %cmp775.i.not, i64 1, i64 %t1441.i
  %314 = and i64 %z304.i, 4261412991, !annotation !3
  %op1511.i2274 = icmp eq i64 %314, 33554483, !annotation !3
  %cmp1529.i465 = icmp eq i64 %t644.i, 3, !annotation !3
  %op1542.i2276 = or i1 %cmp1529.i465, %op1463.i2273, !annotation !3
  %op1554.i2277 = or i1 %op1511.i2274, %op1542.i2276, !annotation !3
  %shl1580.i = select i1 %cmp724.i.not, i64 4, i64 0, !annotation !3
  %op1584.i = or disjoint i64 %shl1580.i, %t1229.i
  %op1597.i2275 = or i1 %cmp724.i.not, %cmp1529.i465, !annotation !3
  %z1602.i = zext i1 %op1597.i2275 to i64, !annotation !3
  %shl1611.i = shl nuw nsw i64 %z1602.i, %op1584.i, !annotation !3
  %op1693.i2279 = or i1 %op763.i2272.not, %op1554.i2277, !annotation !3
  %315 = and i64 %z304.i, 32, !annotation !3
  %cmp1713.i = icmp eq i64 %315, 0, !annotation !3
  %316 = and i64 %z304.i, 1040187519, !annotation !3
  %op1757.i2280 = icmp eq i64 %316, 51, !annotation !3
  %cmp1769.i = icmp eq i64 %t644.i, 19, !annotation !3
  %317 = or i1 %cmp1769.i, %op1693.i2279, !annotation !3
  %op1794.i2282 = or i1 %op1757.i2280, %317, !annotation !3
  %318 = lshr i64 %z304.i, 5, !annotation !3
  %t1816.i507 = and i64 %318, 124
  %cmp1822.i = icmp ne i64 %t1816.i507, 0, !annotation !3
  %op1844.i2283 = and i1 %cmp1822.i, %op1794.i2282, !annotation !3
  %319 = lshr i64 %z304.i, 18, !annotation !3
  %t1866.i = and i64 %319, 124
  %pa1874.i = sub nuw nsw i64 1949773072636, %t1866.i, !annotation !3
  %p1875.i = inttoptr i64 %pa1874.i to ptr, !annotation !3
  %ld1876.i = load i32, ptr %p1875.i, align 4, !annotation !3
  %z1931.i = zext i32 %ld1876.i to i64, !annotation !3
  %shr1934.i = lshr i64 %z1931.i, 31, !annotation !3
  %cmp1955.i.not = icmp eq i64 %shr1934.i, 0, !annotation !3
  %cmp1983.i = icmp eq i64 %op1177.i, 0, !annotation !3
  %320 = select i1 %cmp1983.i, i1 true, i1 %cmp1955.i.not
  %op1977.i = select i1 %320, i64 0, i64 -4294967296
  %cnd1994.i = or disjoint i64 %op1977.i, %z1931.i
  %neg.i527 = sub i32 0, %ld1876.i
  %cmp2034.i = trunc i64 %shr1103.i to i1, !annotation !3
  %.not = select i1 %cmp2034.i, i1 true, i1 %cmp1955.i.not, !annotation !3
  %t2050.i = select i1 %.not, i32 %ld1876.i, i32 %neg.i527, !annotation !3
  %cmp2055.i.not = icmp eq i32 %ld1876.i, 0, !annotation !3
  %cnd2118.i.v.v = select i1 %cmp2034.i, i32 65535, i32 255
  %cmp2128.i = icmp eq i64 %t1137.i, 0, !annotation !3
  %cnd2118.i.v = select i1 %cmp2128.i, i32 %cnd2118.i.v.v, i32 -1, !annotation !3
  %t2144.i = and i32 %cnd2118.i.v, %ld1876.i, !annotation !3
  %321 = and i32 %ld1876.i, 31
  %322 = and i64 %z304.i, 1073741824, !annotation !3
  %cmp2199.i = icmp eq i64 %322, 0, !annotation !3
  %t2215.i = select i1 %cmp2199.i, i32 %ld1876.i, i32 %neg.i527, !annotation !3
  %t2234.i = and i64 %shr1131.i, 124
  %pa2242.i = sub nuw nsw i64 1949773072636, %t2234.i, !annotation !3
  %p2243.i = inttoptr i64 %pa2242.i to ptr, !annotation !3
  %ld2244.i = load i32, ptr %p2243.i, align 4, !annotation !3
  %z2299.i566 = zext i32 %ld2244.i to i64, !annotation !3
  %shr2302.i = lshr i64 %z2299.i566, 31, !annotation !3
  %cmp2323.i.not = icmp eq i64 %shr2302.i, 0, !annotation !3
  %cmp2351.i = icmp eq i64 %t1126.i, %t1137.i, !annotation !3
  %323 = select i1 %cmp2351.i, i1 true, i1 %cmp2323.i.not
  %op2345.i = select i1 %323, i64 0, i64 -4294967296
  %cnd2362.i = or disjoint i64 %op2345.i, %z2299.i566
  %op2365.i = mul i64 %cnd1994.i, %cnd2362.i, !annotation !3
  %shr2371.i = lshr i64 %op2365.i, 32, !annotation !3
  %cmp2384.i = icmp eq i64 %op1201.i, 0, !annotation !3
  %neg2405.i = sub i32 0, %ld2244.i
  %324 = select i1 %cmp2034.i, i1 true, i1 %cmp2323.i.not, !annotation !3
  %t2457.i = select i1 %324, i32 %ld2244.i, i32 %neg2405.i, !annotation !3
  %bz.i576 = icmp eq i32 %t2050.i, 0, !annotation !3
  %narrow2284 = call i32 @llvm.umax.i32(i32 %t2050.i, i32 1), !annotation !3
  %q.i578 = udiv i32 %t2457.i, %narrow2284
  %t2479.i = select i1 %bz.i576, i32 0, i32 %q.i578, !annotation !3
  %neg2490.i = sub i32 0, %t2479.i
  %325 = urem i32 %t2457.i, %narrow2284, !annotation !3
  %rz.i587.v = select i1 %bz.i576, i32 %t2457.i, i32 %325, !annotation !3
  %neg2529.i = sub i32 0, %rz.i587.v
  %op2551.i = and i64 %t1213.i, %shr2302.i, !annotation !3
  %cmp2562.i = icmp eq i64 %op2551.i, 0, !annotation !3
  %cnd2576.i.v = select i1 %cmp2562.i, i32 %rz.i587.v, i32 %neg2529.i
  %op2587.i = xor i64 %shr2302.i, %shr1934.i, !annotation !3
  %op2599.i = and i64 %t1213.i, %op2587.i, !annotation !3
  %cmp2610.i = icmp eq i64 %op2599.i, 0, !annotation !3
  %cnd2624.i.v = select i1 %cmp2610.i, i32 %t2479.i, i32 %neg2490.i
  %narrow2285 = select i1 %cmp2055.i.not, i32 -1, i32 %cnd2624.i.v
  %cnd2672.i.v = select i1 %cmp2128.i, i32 %narrow2285, i32 %cnd2576.i.v
  %cmp2682.i = icmp eq i64 %t1148.i, 0, !annotation !3
  %z2689.i = select i1 %cmp2384.i, i64 %op2365.i, i64 %shr2371.i, !annotation !3
  %326 = trunc i64 %z2689.i to i32, !annotation !3
  %t2698.i = select i1 %cmp2682.i, i32 %326, i32 %cnd2672.i.v, !annotation !3
  %t2733.i = add i32 %ld2244.i, %cnd893.i.tr, !annotation !3
  %327 = zext i32 %t2733.i to i64, !annotation !3
  %z2815.i = select i1 %op1597.i2275, i64 %327, i64 0, !annotation !3
  %cmp2819.i = icmp eq i64 %z2815.i, 3758096396, !annotation !3
  %z2825.i = zext i32 %t2144.i to i64, !annotation !3
  %shl2833.i = select i1 %cmp2819.i, i64 4294967296, i64 0, !annotation !3
  %op2837.i = or disjoint i64 %shl2833.i, %z2825.i, !annotation !3
  %shr2848.i = lshr i64 %op2837.i, 31, !annotation !3
  %shr2894.i = lshr i64 %z2825.i, 29, !annotation !3
  %m2902.i = and i32 %t2144.i, 536870911
  switch i64 %shr2848.i, label %ifend2953.i [
    i64 3, label %then2915.i
    i64 2, label %then2938.i
  ]

exit71.i:                                         ; preds = %ifend4859.i, %ifend56.i
  %__stv_2233.i.0.lcssa = phi i32 [ %ld65.i261, %ifend56.i ], [ %t4069.i, %ifend4859.i ]
  %g.time_component_last.2.lcssa = phi i64 [ %g.time_component_last.12458, %ifend56.i ], [ %mmv171.i, %ifend4859.i ]
  %g.cycle.2.lcssa = phi i64 [ %g.cycle.12459, %ifend56.i ], [ %mmv64.i, %ifend4859.i ]
  store i32 %__stv_2233.i.0.lcssa, ptr inttoptr (i64 1947049855161 to ptr), align 1
  store i64 %g.cycle.2.lcssa, ptr inttoptr (i64 1946994016256 to ptr), align 65536
  call void @llvm.lifetime.start.p0(ptr nonnull %ft.i895)
  call void @GetSystemTimePreciseAsFileTime(ptr nonnull %ft.i895)
  %ld.i896 = load i64, ptr %ft.i895, align 8
  %328 = mul i64 %ld.i896, 100
  %op3.i900 = add i64 %328, 6802270473709551616
  call void @llvm.lifetime.end.p0(ptr nonnull %ft.i895)
  %op4871.i269 = sub i64 %op3.i900, %last_time.i.1
  %bz4874.i = icmp eq i64 %burst_cycles.i.02453, 0
  %sb4875.i = call i64 @llvm.umax.i64(i64 %burst_cycles.i.02453, i64 1)
  %q4876.i = udiv i64 %op4871.i269, %sb4875.i
  %qz4877.i = select i1 %bz4874.i, i64 0, i64 %q4876.i
  %cmp4881.i = icmp ugt i64 %op4871.i269, 33000000
  br i1 %cmp4881.i, label %then4884.i, label %next4885.i

then2915.i:                                       ; preds = %body70.i
  %z2918.i = shl nuw nsw i64 %shr2894.i, 3, !annotation !3
  %op2923.i = and i64 %z2918.i, 24, !annotation !3
  %pa2924.i = add nuw nsw i64 %op2923.i, 1947049855026, !annotation !3
  br label %ifend2953.i.sink.split

then2938.i:                                       ; preds = %body70.i
  %t2898.i = shl nuw nsw i64 %shr2894.i, 3, !annotation !3
  %op2946.i = and i64 %t2898.i, 24, !annotation !3
  %pa2947.i = or disjoint i64 %op2946.i, 1947049854914, !annotation !3
  br label %ifend2953.i.sink.split, !annotation !3

ifend2953.i.sink.split:                           ; preds = %then2938.i, %then2915.i
  %pa2924.i.sink = phi i64 [ %pa2924.i, %then2915.i ], [ %pa2947.i, %then2938.i ]
  %p2925.i = inttoptr i64 %pa2924.i.sink to ptr
  %z2927.i = zext nneg i32 %m2902.i to i64
  store i64 %z2927.i, ptr %p2925.i, align 1
  br label %ifend2953.i

ifend2953.i:                                      ; preds = %ifend2953.i.sink.split, %body70.i
  %cmp2971.i.not = icmp ne i64 %z2815.i, 3758096392, !annotation !3
  %ld2979.i = load i16, ptr inttoptr (i64 1947062243376 to ptr), align 16, !annotation !3
  %329 = and i16 %ld2979.i, 4095, !annotation !3
  %ld2988.i = load i16, ptr inttoptr (i64 1947062243378 to ptr), align 2
  %330 = and i16 %ld2988.i, 4095, !annotation !3
  %cmp3004.i.not = icmp eq i16 %329, %330, !annotation !3
  %brmerge = or i1 %cmp2971.i.not, %cmp3004.i.not
  br i1 %brmerge, label %next3025.i, label %then3024.i, !annotation !3

then3024.i:                                       ; preds = %ifend2953.i
  %z2997.i647 = zext nneg i16 %329 to i64, !annotation !3
  %pa3029.i = add nuw nsw i64 %z2997.i647, 1947062239280, !annotation !3
  %p3030.i853 = inttoptr i64 %pa3029.i to ptr, !annotation !3
  %ld3031.i854 = load i16, ptr %p3030.i853, align 1, !annotation !3
  %331 = lshr i16 %ld3031.i854, 8, !annotation !3
  %op3065.i = add nuw nsw i16 %329, 8
  store i16 %op3065.i, ptr inttoptr (i64 1947062243376 to ptr), align 16, !annotation !3
  %332 = shl i16 %ld3031.i854, 8, !annotation !3
  %333 = and i16 %332, 256, !annotation !3
  %334 = or disjoint i16 %333, %331, !annotation !3
  %335 = zext nneg i16 %334 to i64
  br label %ifend3070.i, !annotation !3

next3025.i:                                       ; preds = %ifend2953.i
  %cmp3080.i = icmp ne i16 %329, %ld2988.i, !annotation !3
  %336 = zext i1 %cmp3080.i to i64
  br label %ifend3070.i, !annotation !3

ifend3070.i:                                      ; preds = %next3025.i, %then3024.i
  %vid1380.i.0 = phi i64 [ 1, %then3024.i ], [ %336, %next3025.i ]
  %op3099.i = phi i64 [ %335, %then3024.i ], [ 0, %next3025.i ]
  %cnd3127.i = select i1 %cmp2971.i.not, i64 %vid1380.i.0, i64 %op3099.i
  %337 = shl nuw nsw i64 %z2815.i, 3
  %338 = and i64 %337, 32
  %cnd3166.i = lshr i64 %mmv171.i, %338
  %339 = and i64 %z2815.i, 8, !annotation !3
  %cmp3176.i = icmp eq i64 %339, 0, !annotation !3
  %cnd3190.i = select i1 %cmp3176.i, i64 %cnd3166.i, i64 %cnd3127.i
  %cmp3201.i = icmp samesign ugt i64 %z2815.i, 3758096383, !annotation !3
  %z3227.i = select i1 %cmp3201.i, i64 0, i64 %shl1611.i, !annotation !3
  %op3239.i = and i64 %z2815.i, 536870911, !annotation !3
  %pa3241.i = add nuw nsw i64 %op3239.i, 1949774841856, !annotation !3
  %p3242.i665 = inttoptr i64 %pa3241.i to ptr, !annotation !3
  %340 = and i64 %z3227.i, 4, !annotation !3
  %cmp3259.i.not = icmp eq i64 %340, 0, !annotation !3
  br i1 %cmp3259.i.not, label %ifend3290.i, label %then3262.i, !annotation !3

then3262.i:                                       ; preds = %ifend3070.i
  %ld3243.i666 = load i32, ptr %p3242.i665, align 1, !annotation !3
  br label %ifend3290.i, !annotation !3

ifend3290.i:                                      ; preds = %ifend3070.i, %then3262.i
  %vid1441.i214.0 = phi i32 [ %ld3243.i666, %then3262.i ], [ 0, %ifend3070.i ]
  %t3300.i = and i64 %z3227.i, 1
  %cmp3318.i.not = icmp eq i64 %t3300.i, 0, !annotation !3
  br i1 %cmp3318.i.not, label %ifend3351.i, label %then3321.i, !annotation !3

then3321.i:                                       ; preds = %ifend3290.i
  %ld3309.i = load i8, ptr %p3242.i665, align 1, !annotation !3
  %341 = zext i8 %ld3309.i to i32, !annotation !3
  %op3332.i2286 = or i32 %vid1441.i214.0, %341, !annotation !3
  br label %ifend3351.i, !annotation !3

ifend3351.i:                                      ; preds = %ifend3290.i, %then3321.i
  %vid1441.i214.1 = phi i32 [ %op3332.i2286, %then3321.i ], [ %vid1441.i214.0, %ifend3290.i ]
  %342 = and i64 %z3227.i, 2, !annotation !3
  %cmp3405.i.not = icmp eq i64 %342, 0, !annotation !3
  br i1 %cmp3405.i.not, label %ifend3438.i, label %then3408.i, !annotation !3

then3408.i:                                       ; preds = %ifend3351.i
  %ld3396.i = load i16, ptr %p3242.i665, align 1, !annotation !3
  %343 = zext i16 %ld3396.i to i32, !annotation !3
  %op3419.i2287 = or i32 %vid1441.i214.1, %343, !annotation !3
  br label %ifend3438.i, !annotation !3

ifend3438.i:                                      ; preds = %ifend3351.i, %then3408.i
  %vid1441.i214.2 = phi i32 [ %op3419.i2287, %then3408.i ], [ %vid1441.i214.1, %ifend3351.i ]
  %344 = lshr i32 %vid1441.i214.2, 15, !annotation !3
  %345 = lshr i32 %vid1441.i214.2, 7
  %346 = and i32 %345, 1, !annotation !3
  %z3496.i = zext nneg i32 %346 to i64, !annotation !3
  %op3503.i = and i64 %t1284.i, %z3496.i, !annotation !3
  %cmp3514.i = icmp eq i64 %op3503.i, 0, !annotation !3
  %cnd3524.i = select i1 %cmp3514.i, i32 0, i32 -256
  %347 = and i32 %vid1441.i214.2, 255, !annotation !3
  %op3550.i = or disjoint i32 %cnd3524.i, %347
  %348 = and i32 %vid1441.i214.2, 65535, !annotation !3
  %349 = trunc nuw nsw i64 %t1284.i to i32, !annotation !3
  %350 = and i32 %344, %349, !annotation !3
  %351 = mul nuw nsw i32 %350, -65536, !annotation !3
  %t3582.i = or disjoint i32 %351, %348
  %cnd3604.i.v = select i1 %cmp2034.i, i32 %t3582.i, i32 %op3550.i
  %t3630.i695 = select i1 %cmp2128.i, i32 %cnd3604.i.v, i32 %vid1441.i214.2, !annotation !3
  %352 = trunc i64 %cnd3190.i to i32, !annotation !3
  %t3660.i = select i1 %cmp3201.i, i32 %352, i32 %t3630.i695, !annotation !3
  %cnd3682.i.v = select i1 %op1463.i2273, i32 %op115.i, i32 %t3660.i
  %cnd3706.i.v = select i1 %op1511.i2274, i32 %t2698.i, i32 %cnd3682.i.v
  %op935.i.narrow = select i1 %cmp1713.i, i32 %__stv_2233.i.02434, i32 0, !annotation !3
  %353 = add i32 %op935.i.narrow, %cnd893.i.tr, !annotation !3
  %t3732.i = select i1 %op763.i2272.not, i32 %353, i32 %cnd3706.i.v, !annotation !3
  %t3752.i702 = select i1 %cmp3201.i, i32 0, i32 %t2144.i, !annotation !3
  %354 = and i64 %z3227.i, 16, !annotation !3
  %c3758.i.not = icmp eq i64 %354, 0, !annotation !3
  br i1 %c3758.i.not, label %ifend3775.i, label %then3759.i, !annotation !3

then3759.i:                                       ; preds = %ifend3438.i
  %t3774.i = trunc i32 %t3752.i702 to i8, !annotation !3
  store i8 %t3774.i, ptr %p3242.i665, align 1, !annotation !3
  br label %ifend3775.i, !annotation !3

ifend3775.i:                                      ; preds = %ifend3438.i, %then3759.i
  %355 = and i64 %z3227.i, 32, !annotation !3
  %c3781.i.not = icmp eq i64 %355, 0, !annotation !3
  br i1 %c3781.i.not, label %ifend3801.i, label %then3782.i, !annotation !3

then3782.i:                                       ; preds = %ifend3775.i
  %t3797.i = trunc i32 %t3752.i702 to i16, !annotation !3
  store i16 %t3797.i, ptr %p3242.i665, align 1, !annotation !3
  store i16 0, ptr inttoptr (i64 1950311712768 to ptr), align 2048, !annotation !3
  br label %ifend3801.i, !annotation !3

ifend3801.i:                                      ; preds = %ifend3775.i, %then3782.i
  %356 = and i64 %z3227.i, 64, !annotation !3
  %c3807.i.not = icmp eq i64 %356, 0, !annotation !3
  br i1 %c3807.i.not, label %ifend3825.i, label %then3808.i, !annotation !3

then3808.i:                                       ; preds = %ifend3801.i
  store i32 %t3752.i702, ptr %p3242.i665, align 1, !annotation !3
  store i32 0, ptr inttoptr (i64 1950311712768 to ptr), align 2048, !annotation !3
  br label %ifend3825.i, !annotation !3

ifend3825.i:                                      ; preds = %ifend3801.i, %then3808.i
  %cmp3840.i = icmp ult i32 %ld2244.i, %ld1876.i, !annotation !3
  %sa.i709 = sext i32 %ld2244.i to i64, !annotation !3
  %cmp3857.i = icmp slt i32 %ld2244.i, %ld1876.i, !annotation !3
  %z3876.i828 = zext i1 %cmp3857.i to i64, !annotation !3
  %z3880.i = zext i1 %cmp3840.i to i64, !annotation !3
  br i1 %cmp711.i.not, label %then3945.i, label %ifend3955.i, !annotation !3

then3945.i:                                       ; preds = %ifend3825.i
  %cmp3896.i = icmp eq i32 %ld2244.i, %ld1876.i, !annotation !3
  %z3915.i825 = zext i1 %cmp3896.i to i64, !annotation !3
  %cnd3885.i = select i1 %cmp2128.i, i64 %z3876.i828, i64 %z3880.i
  %cnd3923.i = select i1 %cmp2682.i, i64 %z3915.i825, i64 %cnd3885.i
  %op3934.i = xor i64 %cnd3923.i, %t1126.i, !annotation !3
  br label %ifend3955.i, !annotation !3

ifend3955.i:                                      ; preds = %ifend3825.i, %then3945.i
  %vid1613.i233.1 = phi i64 [ %op3934.i, %then3945.i ], [ %vid1613.i233.0, %ifend3825.i ]
  %t3973.i = and i64 %vid1613.i233.1, 1
  %cmp3992.i = icmp eq i64 %t3973.i, 0, !annotation !3
  %357 = select i1 %cmp3992.i, i32 4, i32 %cnd893.i.tr, !annotation !3
  %t4037.i = add i32 %357, %__stv_2233.i.02434, !annotation !3
  %358 = and i64 %vid1613.i233.1, 254, !annotation !3
  %cmp4053.i = icmp eq i64 %358, 0, !annotation !3
  %t4069.i = select i1 %cmp4053.i, i32 %t4037.i, i32 %t2733.i, !annotation !3
  br i1 %op1844.i2283, label %then4836.i, label %ifend4859.i, !annotation !3

then4836.i:                                       ; preds = %ifend3955.i
  %shl4148.i = shl nuw nsw i64 %z2299.i566, %t966.i, !annotation !3
  %359 = trunc i64 %shl4148.i to i32, !annotation !3
  %t4382.i = select i1 %cmp2034.i, i32 %359, i32 %t2733.i, !annotation !3
  %cmp4272.i = icmp samesign ugt i64 %cnd893.i, %z2299.i566, !annotation !3
  %sh4289.i = shl nuw i64 %cnd893.i, 32, !annotation !3
  %sa4290.i = ashr exact i64 %sh4289.i, 32, !annotation !3
  %cmp4291.i = icmp sgt i64 %sa4290.i, %sa.i709, !annotation !3
  %cnd4319.i.v = select i1 %cmp2034.i, i1 %cmp4272.i, i1 %cmp4291.i
  %360 = zext i1 %cnd4319.i.v to i32, !annotation !3
  %t4406.i = select i1 %cmp2128.i, i32 %t4382.i, i32 %360, !annotation !3
  %shr4109.i = lshr i64 %z2299.i566, %t966.i, !annotation !3
  %asr.i732 = ashr i64 %sa.i709, %t966.i, !annotation !3
  %cnd4135.i = select i1 %cmp2199.i, i64 %shr4109.i, i64 %asr.i732
  %361 = trunc i64 %cnd4135.i to i32, !annotation !3
  %t4215.i = xor i32 %ld2244.i, %cnd893.i.tr, !annotation !3
  %t4239.i = select i1 %cmp2034.i, i32 %361, i32 %t4215.i, !annotation !3
  %t4165.i = and i32 %ld2244.i, %cnd893.i.tr, !annotation !3
  %t4178.i = or i32 %ld2244.i, %cnd893.i.tr, !annotation !3
  %cnd4200.i.v = select i1 %cmp2034.i, i32 %t4165.i, i32 %t4178.i
  %cnd4261.i.v = select i1 %cmp2128.i, i32 %t4239.i, i32 %cnd4200.i.v
  %cnd4428.i.v = select i1 %cmp2682.i, i32 %t4406.i, i32 %cnd4261.i.v
  %shl4668.i = shl i32 %ld2244.i, %321
  %op4694.i.narrow = add i32 %t2215.i, %ld2244.i, !annotation !3
  %cnd4731.i.v = select i1 %cmp2034.i, i32 %shl4668.i, i32 %op4694.i.narrow
  %cnd4655.i = select i1 %cmp2034.i, i64 %z3880.i, i64 %z3876.i828
  %362 = trunc nuw nsw i64 %cnd4655.i to i32, !annotation !3
  %363 = select i1 %cmp2128.i, i32 %cnd4731.i.v, i32 %362, !annotation !3
  %shr4510.i = lshr i32 %ld2244.i, %321
  %asr4495.i = ashr i32 %ld2244.i, %321
  %cnd4536.i.v = select i1 %cmp2199.i, i32 %shr4510.i, i32 %asr4495.i
  %op4547.i = xor i32 %ld2244.i, %ld1876.i
  %cnd4573.i.v = select i1 %cmp2034.i, i32 %cnd4536.i.v, i32 %op4547.i
  %op4439.i = and i32 %ld2244.i, %ld1876.i
  %op4452.i = or i32 %ld2244.i, %ld1876.i
  %cnd4478.i.v = select i1 %cmp2034.i, i32 %op4439.i, i32 %op4452.i
  %cnd4597.i.v = select i1 %cmp2128.i, i32 %cnd4573.i.v, i32 %cnd4478.i.v
  %t4781.i = select i1 %cmp2682.i, i32 %363, i32 %cnd4597.i.v, !annotation !3
  %cnd4803.i.v = select i1 %op1757.i2280, i32 %t4781.i, i32 %t3732.i
  %cnd4827.i.v = select i1 %cmp1769.i, i32 %cnd4428.i.v, i32 %cnd4803.i.v
  %pa4848.i = sub nuw nsw i64 1949773072636, %t1816.i507, !annotation !3
  %p4849.i = inttoptr i64 %pa4848.i to ptr, !annotation !3
  store i32 %cnd4827.i.v, ptr %p4849.i, align 4, !annotation !3
  store i32 0, ptr inttoptr (i64 1949773072380 to ptr), align 4, !annotation !3
  br label %ifend4859.i, !annotation !3

ifend4859.i:                                      ; preds = %ifend3955.i, %then4836.i
  %op4861.i = add nsw i64 %g.cycle.22436, 1, !annotation !3
  %exitcond.not = icmp eq i64 %op4861.i, %mmv64.i
  br i1 %exitcond.not, label %exit71.i, label %body70.i, !annotation !3

then4884.i:                                       ; preds = %exit71.i
  %op4887.i = add i64 %burst_cycles.i.02453, -1
  %mmv4889.i = call i64 @llvm.smax.i64(i64 %op4887.i, i64 1)
  br label %ifend4890.i

next4885.i:                                       ; preds = %exit71.i
  %op4892.i = add i64 %burst_cycles.i.02453, 1
  br label %ifend4890.i

ifend4890.i:                                      ; preds = %next4885.i, %then4884.i
  %burst_cycles.i.1 = phi i64 [ %mmv4889.i, %then4884.i ], [ %op4892.i, %next4885.i ]
  %q.i918.pn.in2440 = sub i64 %op3.i900, %original_start_time.i.1
  %q.i918.pn2441 = udiv i64 %q.i918.pn.in2440, 1000000
  %q6.i922.pn.in2442 = mul i64 %q.i918.pn2441, %speed.i.1
  %q6.i922.pn2443 = udiv i64 %q6.i922.pn.in2442, 1000000
  %run_target_cycle.i.02444 = add i64 %q6.i922.pn2443, %orig_start_cycle.i.1
  %cmp4900.i2445 = icmp sgt i64 %g.cycle.2.lcssa, %run_target_cycle.i.02444
  br i1 %cmp4900.i2445, label %rhs4903.i.preheader, label %loop.i257.loopexit

rhs4903.i.preheader:                              ; preds = %ifend4890.i
  %invariant.op = sub i64 6802270473709551616, %original_start_time.i.1
  br label %rhs4903.i

body4896.i:                                       ; preds = %rhs4903.i
  call void @Sleep(i32 1)
  store i16 0, ptr inttoptr (i64 1947049853184 to ptr), align 256
  store i16 0, ptr inttoptr (i64 1947049853186 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1947049853188 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1947049853189 to ptr), align 1
  store i8 19, ptr inttoptr (i64 1947049853190 to ptr), align 2
  store i8 19, ptr inttoptr (i64 1947049853191 to ptr), align 1
  store i24 1048575, ptr inttoptr (i64 1947049853192 to ptr), align 8
  store i24 1048575, ptr inttoptr (i64 1947049853196 to ptr), align 4
  store i8 3, ptr inttoptr (i64 1947049853200 to ptr), align 16
  store i8 3, ptr inttoptr (i64 1947049853201 to ptr), align 1
  store i16 4095, ptr inttoptr (i64 1947049853202 to ptr), align 2
  store i16 4095, ptr inttoptr (i64 1947049853204 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1947049853206 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1947049853207 to ptr), align 1
  store i8 103, ptr inttoptr (i64 1947049853208 to ptr), align 8
  store i8 103, ptr inttoptr (i64 1947049853209 to ptr), align 1
  store i8 99, ptr inttoptr (i64 1947049853210 to ptr), align 2
  store i8 99, ptr inttoptr (i64 1947049853211 to ptr), align 1
  store i8 35, ptr inttoptr (i64 1947049853212 to ptr), align 4
  store i8 35, ptr inttoptr (i64 1947049853213 to ptr), align 1
  store i8 23, ptr inttoptr (i64 1947049853214 to ptr), align 2
  store i8 23, ptr inttoptr (i64 1947049853215 to ptr), align 1
  store i8 55, ptr inttoptr (i64 1947049853216 to ptr), align 32
  store i8 55, ptr inttoptr (i64 1947049853217 to ptr), align 1
  store i8 111, ptr inttoptr (i64 1947049853218 to ptr), align 2
  store i8 111, ptr inttoptr (i64 1947049853219 to ptr), align 1
  store i32 4, ptr inttoptr (i64 1947049853220 to ptr), align 4
  store i32 4, ptr inttoptr (i64 1947049853224 to ptr), align 8
  store i8 111, ptr inttoptr (i64 1947049853228 to ptr), align 4
  store i8 111, ptr inttoptr (i64 1947049853229 to ptr), align 1
  store i8 103, ptr inttoptr (i64 1947049853230 to ptr), align 2
  store i8 103, ptr inttoptr (i64 1947049853231 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1947049853232 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1947049853233 to ptr), align 1
  store i8 2, ptr inttoptr (i64 1947049853234 to ptr), align 2
  store i8 2, ptr inttoptr (i64 1947049853235 to ptr), align 1
  store i32 -1, ptr inttoptr (i64 1947049853236 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 1947049853240 to ptr), align 8
  store i32 -1, ptr inttoptr (i64 1947049853244 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 1947049853248 to ptr), align 64
  store i32 -1, ptr inttoptr (i64 1947049853252 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 1947049853256 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1947049853260 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1947049853261 to ptr), align 1
  store i8 51, ptr inttoptr (i64 1947049853262 to ptr), align 2
  store i8 51, ptr inttoptr (i64 1947049853263 to ptr), align 1
  store i32 4, ptr inttoptr (i64 1947049853264 to ptr), align 16
  store i32 4, ptr inttoptr (i64 1947049853268 to ptr), align 4
  %ld.i4946.i = load i32, ptr inttoptr (i64 1947049855165 to ptr), align 1
  store i32 %ld.i4946.i, ptr inttoptr (i64 1947049853272 to ptr), align 8
  store i32 %ld.i4946.i, ptr inttoptr (i64 1947049853276 to ptr), align 4
  %ld65.i.i = load i32, ptr inttoptr (i64 1947049853272 to ptr), align 8
  store i32 %ld65.i.i, ptr inttoptr (i64 1947049853280 to ptr), align 32
  store i32 %ld65.i.i, ptr inttoptr (i64 1947049853284 to ptr), align 4
  %ld85.i.i = load i32, ptr inttoptr (i64 1947049853280 to ptr), align 32
  %ld91.i.i = load i32, ptr inttoptr (i64 1947049853220 to ptr), align 4
  %add.narrowed2215 = add i32 %ld91.i.i, %ld85.i.i
  %add.narrowed.overflow2216 = icmp ult i32 %add.narrowed2215, %ld85.i.i
  store i32 %add.narrowed2215, ptr inttoptr (i64 1947049853288 to ptr), align 8
  store i32 %add.narrowed2215, ptr inttoptr (i64 1947049853292 to ptr), align 4
  %t132.i.i = zext i1 %add.narrowed.overflow2216 to i8
  store i8 %t132.i.i, ptr inttoptr (i64 1947049855172 to ptr), align 4
  %ld134.i.i = load i32, ptr inttoptr (i64 1947049853272 to ptr), align 8
  store i32 %ld134.i.i, ptr inttoptr (i64 1947049853296 to ptr), align 16
  store i32 %ld134.i.i, ptr inttoptr (i64 1947049853300 to ptr), align 4
  store i32 12, ptr inttoptr (i64 1947049853304 to ptr), align 8
  store i32 12, ptr inttoptr (i64 1947049853308 to ptr), align 4
  store i32 8, ptr inttoptr (i64 1947049853312 to ptr), align 128
  store i32 8, ptr inttoptr (i64 1947049853316 to ptr), align 4
  store i32 -536870912, ptr inttoptr (i64 1947049853320 to ptr), align 8
  store i32 -536870912, ptr inttoptr (i64 1947049853324 to ptr), align 4
  %ld160.i.i = load i32, ptr inttoptr (i64 1947049853304 to ptr), align 8
  %ld164.i.i = load i32, ptr inttoptr (i64 1947049853320 to ptr), align 8
  %op169.i.i2217 = or i32 %ld164.i.i, %ld160.i.i
  store i32 %op169.i.i2217, ptr inttoptr (i64 1947049853328 to ptr), align 16
  store i32 %op169.i.i2217, ptr inttoptr (i64 1947049853332 to ptr), align 4
  %ld188.i.i = load i32, ptr inttoptr (i64 1947049853312 to ptr), align 128
  %ld192.i.i = load i32, ptr inttoptr (i64 1947049853320 to ptr), align 8
  %op197.i.i2218 = or i32 %ld192.i.i, %ld188.i.i
  store i32 %op197.i.i2218, ptr inttoptr (i64 1947049853336 to ptr), align 8
  store i32 %op197.i.i2218, ptr inttoptr (i64 1947049853340 to ptr), align 4
  store i16 -1, ptr inttoptr (i64 1947049853344 to ptr), align 32
  store i16 -1, ptr inttoptr (i64 1947049853346 to ptr), align 2
  store i24 -1, ptr inttoptr (i64 1947049853348 to ptr), align 4
  store i24 -1, ptr inttoptr (i64 1947049853352 to ptr), align 8
  store i8 3, ptr inttoptr (i64 1947049853356 to ptr), align 4
  store i8 3, ptr inttoptr (i64 1947049853357 to ptr), align 1
  store i8 35, ptr inttoptr (i64 1947049853358 to ptr), align 2
  store i8 35, ptr inttoptr (i64 1947049853359 to ptr), align 1
  store i8 99, ptr inttoptr (i64 1947049853360 to ptr), align 16
  store i8 99, ptr inttoptr (i64 1947049853361 to ptr), align 1
  store i8 55, ptr inttoptr (i64 1947049853362 to ptr), align 2
  store i8 55, ptr inttoptr (i64 1947049853363 to ptr), align 1
  store i8 23, ptr inttoptr (i64 1947049853364 to ptr), align 4
  store i8 23, ptr inttoptr (i64 1947049853365 to ptr), align 1
  store i8 51, ptr inttoptr (i64 1947049853366 to ptr), align 2
  store i8 51, ptr inttoptr (i64 1947049853367 to ptr), align 1
  store i8 19, ptr inttoptr (i64 1947049853368 to ptr), align 8
  store i8 19, ptr inttoptr (i64 1947049853369 to ptr), align 1
  store i32 51, ptr inttoptr (i64 1947049853370 to ptr), align 2
  store i32 51, ptr inttoptr (i64 1947049853374 to ptr), align 2
  store i8 115, ptr inttoptr (i64 1947049853378 to ptr), align 2
  store i8 115, ptr inttoptr (i64 1947049853379 to ptr), align 1
  store i8 15, ptr inttoptr (i64 1947049853380 to ptr), align 4
  store i8 15, ptr inttoptr (i64 1947049853381 to ptr), align 1
  store i64 %g.time_component_last.2.lcssa, ptr inttoptr (i64 1947049853382 to ptr), align 2
  store i64 %g.time_component_last.2.lcssa, ptr inttoptr (i64 1947049853390 to ptr), align 2
  %ld245.i.i = load i64, ptr inttoptr (i64 1947049853382 to ptr), align 2
  store i64 %ld245.i.i, ptr inttoptr (i64 1947049853398 to ptr), align 2
  store i64 %ld245.i.i, ptr inttoptr (i64 1947049853406 to ptr), align 2
  %ld251.i.i = load i64, ptr inttoptr (i64 1947049853398 to ptr), align 2
  %t254.i.i = trunc i64 %ld251.i.i to i32
  store i32 %t254.i.i, ptr inttoptr (i64 1947049853414 to ptr), align 2
  store i32 %t254.i.i, ptr inttoptr (i64 1947049853418 to ptr), align 2
  %ld270.i.i = load i64, ptr inttoptr (i64 1947049853398 to ptr), align 2
  %shr271.i.i = lshr i64 %ld270.i.i, 32
  %t276.i.i = trunc nuw i64 %shr271.i.i to i32
  store i32 %t276.i.i, ptr inttoptr (i64 1947049853422 to ptr), align 2
  store i32 %t276.i.i, ptr inttoptr (i64 1947049853426 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1947049853430 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1947049853431 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1947049853432 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1947049853433 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1947049853434 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1947049853435 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1947049853437 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049853436 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1947049853441 to ptr), align 1
  %ld312.i.i = load i8, ptr inttoptr (i64 1947049853434 to ptr), align 2
  %364 = and i8 %ld312.i.i, 1
  %cmp.i.i.not = icmp eq i8 %364, 0
  br i1 %cmp.i.i.not, label %ifend389.i.i, label %ifend.i.i

ifend.i.i:                                        ; preds = %body4896.i
  %ld316.i.i = load i32, ptr inttoptr (i64 1947049854852 to ptr), align 4
  store i32 %ld316.i.i, ptr inttoptr (i64 1947049853437 to ptr), align 1
  store i32 %ld316.i.i, ptr inttoptr (i64 1947049853442 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1947049853436 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1947049853441 to ptr), align 1
  br label %ifend389.i.i

ifend389.i.i:                                     ; preds = %body4896.i, %ifend.i.i
  %ld391.i.i = load i32, ptr inttoptr (i64 1947049853437 to ptr), align 1
  store i32 %ld391.i.i, ptr inttoptr (i64 1947049853446 to ptr), align 2
  store i32 %ld391.i.i, ptr inttoptr (i64 1947049853450 to ptr), align 2
  %ld411.i.i = load i8, ptr inttoptr (i64 1947049853446 to ptr), align 2
  %ld415.i.i = load i8, ptr inttoptr (i64 1947049853378 to ptr), align 2
  %365 = xor i8 %ld415.i.i, %ld411.i.i
  %366 = and i8 %365, 127
  %cmp420.i.i = icmp eq i8 %366, 0
  %t423.i.i = zext i1 %cmp420.i.i to i8
  store i8 %t423.i.i, ptr inttoptr (i64 1947049853454 to ptr), align 2
  store i8 %t423.i.i, ptr inttoptr (i64 1947049853455 to ptr), align 1
  %ld439.i.i = load i8, ptr inttoptr (i64 1947049853380 to ptr), align 4
  %ld443.i.i = load i8, ptr inttoptr (i64 1947049853446 to ptr), align 2
  %367 = xor i8 %ld443.i.i, %ld439.i.i
  %368 = and i8 %367, 127
  %cmp448.i.i = icmp eq i8 %368, 0
  %t451.i.i = zext i1 %cmp448.i.i to i8
  store i8 %t451.i.i, ptr inttoptr (i64 1947049853456 to ptr), align 16
  store i8 %t451.i.i, ptr inttoptr (i64 1947049853457 to ptr), align 1
  %ld467.i.i = load i8, ptr inttoptr (i64 1947049853456 to ptr), align 16
  %ld471.i.i = load i8, ptr inttoptr (i64 1947049853454 to ptr), align 2
  %369 = or i8 %ld471.i.i, %ld467.i.i
  %op476.i.i2219 = and i8 %369, 1
  store i8 %op476.i.i2219, ptr inttoptr (i64 1947049853458 to ptr), align 2
  store i8 %op476.i.i2219, ptr inttoptr (i64 1947049853459 to ptr), align 1
  %ld495.i.i = load i8, ptr inttoptr (i64 1947049853458 to ptr), align 2
  %370 = and i8 %ld495.i.i, 1
  %cmp501.i.i = icmp eq i8 %370, 0
  %.2297 = select i1 %cmp501.i.i, ptr inttoptr (i64 1947049853446 to ptr), ptr inttoptr (i64 1947049853370 to ptr)
  %cnd.i.i.in = load i32, ptr %.2297, align 2
  store i32 %cnd.i.i.in, ptr inttoptr (i64 1947049853460 to ptr), align 4
  store i32 %cnd.i.i.in, ptr inttoptr (i64 1947049853464 to ptr), align 8
  %ld531.i.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  store i32 %ld531.i.i, ptr inttoptr (i64 1947049853468 to ptr), align 4
  store i32 %ld531.i.i, ptr inttoptr (i64 1947049853472 to ptr), align 32
  %ld551.i.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %371 = lshr i32 %ld551.i.i, 20
  %t559.i.i = trunc nuw nsw i32 %371 to i16
  store i16 %t559.i.i, ptr inttoptr (i64 1947049853476 to ptr), align 4
  store i16 %t559.i.i, ptr inttoptr (i64 1947049853478 to ptr), align 2
  %ld575.i.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %372 = trunc i32 %ld575.i.i to i8
  %373 = lshr i8 %372, 7
  store i8 %373, ptr inttoptr (i64 1947049853480 to ptr), align 8
  store i8 %373, ptr inttoptr (i64 1947049853481 to ptr), align 1
  %ld599.i.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %374 = lshr i32 %ld599.i.i, 25
  %375 = trunc nuw nsw i32 %374 to i8
  %t607.i.i = and i8 %375, 63
  store i8 %t607.i.i, ptr inttoptr (i64 1947049853482 to ptr), align 2
  store i8 %t607.i.i, ptr inttoptr (i64 1947049853483 to ptr), align 1
  %ld623.i.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %376 = lshr i32 %ld623.i.i, 8
  %377 = trunc i32 %376 to i8
  %t631.i.i = and i8 %377, 15
  store i8 %t631.i.i, ptr inttoptr (i64 1947049853484 to ptr), align 4
  store i8 %t631.i.i, ptr inttoptr (i64 1947049853485 to ptr), align 1
  %ld647.i.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %378 = lshr i32 %ld647.i.i, 25
  %t655.i.i = trunc nuw nsw i32 %378 to i8
  store i8 %t655.i.i, ptr inttoptr (i64 1947049853486 to ptr), align 2
  store i8 %t655.i.i, ptr inttoptr (i64 1947049853487 to ptr), align 1
  %ld671.i.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %379 = lshr i32 %ld671.i.i, 7
  %380 = trunc i32 %379 to i8
  %t679.i.i = and i8 %380, 31
  store i8 %t679.i.i, ptr inttoptr (i64 1947049853488 to ptr), align 16
  store i8 %t679.i.i, ptr inttoptr (i64 1947049853489 to ptr), align 1
  %ld695.i.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %381 = lshr i32 %ld695.i.i, 12
  %t703.i.i = trunc nuw nsw i32 %381 to i24
  store i24 %t703.i.i, ptr inttoptr (i64 1947049853490 to ptr), align 2
  store i24 %t703.i.i, ptr inttoptr (i64 1947049853494 to ptr), align 2
  %ld719.i.i = load i16, ptr inttoptr (i64 1947049853184 to ptr), align 256
  %382 = and i16 %ld719.i.i, 4095
  %m721.i.i = zext nneg i16 %382 to i32
  %ld723.i.i = load i24, ptr inttoptr (i64 1947049853490 to ptr), align 2
  %m725.i.i = zext i24 %ld723.i.i to i32
  %shl.i.i = shl i32 %m725.i.i, 12
  %op730.i.i = or disjoint i32 %shl.i.i, %m721.i.i
  store i32 %op730.i.i, ptr inttoptr (i64 1947049853498 to ptr), align 2
  store i32 %op730.i.i, ptr inttoptr (i64 1947049853502 to ptr), align 2
  %ld749.i.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %383 = lshr i32 %ld749.i.i, 31
  %t757.i.i = trunc nuw nsw i32 %383 to i8
  store i8 %t757.i.i, ptr inttoptr (i64 1947049853506 to ptr), align 2
  store i8 %t757.i.i, ptr inttoptr (i64 1947049853507 to ptr), align 1
  %ld773.i.i = load i8, ptr inttoptr (i64 1947049853506 to ptr), align 2
  %384 = and i8 %ld773.i.i, 1
  %cmp779.i.i = icmp eq i8 %384, 0
  br i1 %cmp779.i.i, label %t_end784.i.i, label %t_else783.i.i

t_else783.i.i:                                    ; preds = %ifend389.i.i
  %ld786.i.i = load i24, ptr inttoptr (i64 1947049853192 to ptr), align 8
  %385 = and i24 %ld786.i.i, 1048575
  %m788.i.i = zext nneg i24 %385 to i64
  br label %t_end784.i.i

t_end784.i.i:                                     ; preds = %ifend389.i.i, %t_else783.i.i
  %cnd790.i.i = phi i64 [ %m788.i.i, %t_else783.i.i ], [ 0, %ifend389.i.i ]
  %t792.i.i = trunc nuw nsw i64 %cnd790.i.i to i24
  store i24 %t792.i.i, ptr inttoptr (i64 1947049853508 to ptr), align 4
  store i24 %t792.i.i, ptr inttoptr (i64 1947049853512 to ptr), align 8
  %ld808.i.i = load i16, ptr inttoptr (i64 1947049853476 to ptr), align 4
  %386 = and i16 %ld808.i.i, 4095
  %m810.i.i = zext nneg i16 %386 to i32
  %ld812.i.i = load i24, ptr inttoptr (i64 1947049853508 to ptr), align 4
  %m814.i.i = zext i24 %ld812.i.i to i32
  %shl816.i.i = shl i32 %m814.i.i, 12
  %op820.i.i = or disjoint i32 %shl816.i.i, %m810.i.i
  store i32 %op820.i.i, ptr inttoptr (i64 1947049853516 to ptr), align 4
  store i32 %op820.i.i, ptr inttoptr (i64 1947049853520 to ptr), align 16
  %ld839.i.i = load i8, ptr inttoptr (i64 1947049853206 to ptr), align 2
  %387 = and i8 %ld839.i.i, 1
  %ld843.i.i = load i8, ptr inttoptr (i64 1947049853484 to ptr), align 4
  %388 = shl i8 %ld843.i.i, 1
  %389 = and i8 %388, 30
  %op851.i.i2220 = or disjoint i8 %389, %387
  %op851.i.i = zext nneg i8 %op851.i.i2220 to i32
  %ld854.i.i = load i8, ptr inttoptr (i64 1947049853482 to ptr), align 2
  %390 = and i8 %ld854.i.i, 63
  %m856.i.i = zext nneg i8 %390 to i32
  %shl858.i.i = shl nuw nsw i32 %m856.i.i, 5
  %op862.i.i = or disjoint i32 %shl858.i.i, %op851.i.i
  %ld865.i.i = load i8, ptr inttoptr (i64 1947049853480 to ptr), align 8
  %391 = and i8 %ld865.i.i, 1
  %m867.i.i = zext nneg i8 %391 to i32
  %shl869.i.i = shl nuw nsw i32 %m867.i.i, 11
  %op873.i.i = or disjoint i32 %op862.i.i, %shl869.i.i
  %ld876.i.i = load i24, ptr inttoptr (i64 1947049853508 to ptr), align 4
  %m878.i.i = zext i24 %ld876.i.i to i32
  %shl880.i.i = shl i32 %m878.i.i, 12
  %op884.i.i = or disjoint i32 %op873.i.i, %shl880.i.i
  store i32 %op884.i.i, ptr inttoptr (i64 1947049853524 to ptr), align 4
  store i32 %op884.i.i, ptr inttoptr (i64 1947049853528 to ptr), align 8
  %ld912.i.i = load i8, ptr inttoptr (i64 1947049853488 to ptr), align 16
  %392 = and i8 %ld912.i.i, 31
  %m914.i.i = zext nneg i8 %392 to i32
  %ld916.i.i = load i8, ptr inttoptr (i64 1947049853486 to ptr), align 2
  %393 = and i8 %ld916.i.i, 127
  %m918.i.i = zext nneg i8 %393 to i32
  %shl920.i.i = shl nuw nsw i32 %m918.i.i, 5
  %op924.i.i = or disjoint i32 %shl920.i.i, %m914.i.i
  %ld930.i.i = load i24, ptr inttoptr (i64 1947049853508 to ptr), align 4
  %m932.i.i = zext i24 %ld930.i.i to i32
  %shl934.i.i = shl i32 %m932.i.i, 12
  %op938.i.i = or disjoint i32 %op924.i.i, %shl934.i.i
  store i32 %op938.i.i, ptr inttoptr (i64 1947049853532 to ptr), align 4
  store i32 %op938.i.i, ptr inttoptr (i64 1947049853536 to ptr), align 32
  %ld957.i.i = load i8, ptr inttoptr (i64 1947049853506 to ptr), align 2
  %394 = and i8 %ld957.i.i, 1
  %cmp963.i.i = icmp eq i8 %394, 0
  br i1 %cmp963.i.i, label %t_end968.i.i, label %t_else967.i.i

t_else967.i.i:                                    ; preds = %t_end784.i.i
  %ld970.i.i = load i16, ptr inttoptr (i64 1947049853202 to ptr), align 2
  %395 = and i16 %ld970.i.i, 4095
  br label %t_end968.i.i

t_end968.i.i:                                     ; preds = %t_end784.i.i, %t_else967.i.i
  %cnd974.i.i = phi i16 [ %395, %t_else967.i.i ], [ 0, %t_end784.i.i ]
  store i16 %cnd974.i.i, ptr inttoptr (i64 1947049853540 to ptr), align 4
  store i16 %cnd974.i.i, ptr inttoptr (i64 1947049853542 to ptr), align 2
  %ld992.i.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %396 = lshr i32 %ld992.i.i, 12
  %t1000.i.i = trunc i32 %396 to i8
  store i8 %t1000.i.i, ptr inttoptr (i64 1947049853544 to ptr), align 8
  store i8 %t1000.i.i, ptr inttoptr (i64 1947049853545 to ptr), align 1
  %ld1016.i.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %397 = lshr i32 %ld1016.i.i, 20
  %398 = trunc i32 %397 to i8
  %t1024.i.i = and i8 %398, 1
  store i8 %t1024.i.i, ptr inttoptr (i64 1947049853546 to ptr), align 2
  store i8 %t1024.i.i, ptr inttoptr (i64 1947049853547 to ptr), align 1
  %ld1040.i.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %399 = lshr i32 %ld1040.i.i, 21
  %400 = trunc nuw nsw i32 %399 to i16
  %t1048.i.i = and i16 %400, 1023
  store i16 %t1048.i.i, ptr inttoptr (i64 1947049853548 to ptr), align 4
  store i16 %t1048.i.i, ptr inttoptr (i64 1947049853550 to ptr), align 2
  %ld1064.i.i = load i8, ptr inttoptr (i64 1947049853188 to ptr), align 4
  %401 = and i8 %ld1064.i.i, 1
  %ld1068.i.i = load i16, ptr inttoptr (i64 1947049853548 to ptr), align 4
  %402 = shl i16 %ld1068.i.i, 1
  %403 = and i16 %402, 2046
  %404 = zext nneg i8 %401 to i16
  %op1076.i.i2221 = or disjoint i16 %403, %404
  %op1076.i.i = zext nneg i16 %op1076.i.i2221 to i32
  %ld1079.i.i = load i8, ptr inttoptr (i64 1947049853546 to ptr), align 2
  %405 = and i8 %ld1079.i.i, 1
  %m1081.i.i = zext nneg i8 %405 to i32
  %shl1083.i.i = shl nuw nsw i32 %m1081.i.i, 11
  %op1087.i.i = or disjoint i32 %shl1083.i.i, %op1076.i.i
  %ld1090.i.i = load i8, ptr inttoptr (i64 1947049853544 to ptr), align 8
  %z1091.i.i = zext i8 %ld1090.i.i to i32
  %shl1094.i.i = shl nuw nsw i32 %z1091.i.i, 12
  %op1098.i.i = or disjoint i32 %op1087.i.i, %shl1094.i.i
  %ld1104.i.i = load i16, ptr inttoptr (i64 1947049853540 to ptr), align 4
  %m1106.i.i = zext i16 %ld1104.i.i to i32
  %shl1108.i.i = shl i32 %m1106.i.i, 20
  %op1112.i.i = or disjoint i32 %op1098.i.i, %shl1108.i.i
  store i32 %op1112.i.i, ptr inttoptr (i64 1947049853552 to ptr), align 16
  store i32 %op1112.i.i, ptr inttoptr (i64 1947049853556 to ptr), align 4
  %ld1137.i.i = load i32, ptr inttoptr (i64 1947049853468 to ptr), align 4
  %406 = trunc i32 %ld1137.i.i to i8
  %t1144.i.i = and i8 %406, 127
  store i8 %t1144.i.i, ptr inttoptr (i64 1947049853560 to ptr), align 8
  store i8 %t1144.i.i, ptr inttoptr (i64 1947049853561 to ptr), align 1
  %ld1160.i.i = load i8, ptr inttoptr (i64 1947049853190 to ptr), align 2
  %ld1164.i.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %407 = xor i8 %ld1164.i.i, %ld1160.i.i
  %408 = and i8 %407, 127
  %cmp1169.i.i = icmp eq i8 %408, 0
  %t1172.i.i = zext i1 %cmp1169.i.i to i8
  store i8 %t1172.i.i, ptr inttoptr (i64 1947049853562 to ptr), align 2
  store i8 %t1172.i.i, ptr inttoptr (i64 1947049853563 to ptr), align 1
  %ld1188.i.i = load i8, ptr inttoptr (i64 1947049853200 to ptr), align 16
  %ld1192.i.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %409 = xor i8 %ld1192.i.i, %ld1188.i.i
  %410 = and i8 %409, 127
  %cmp1197.i.i = icmp eq i8 %410, 0
  %t1200.i.i = zext i1 %cmp1197.i.i to i8
  store i8 %t1200.i.i, ptr inttoptr (i64 1947049853564 to ptr), align 4
  store i8 %t1200.i.i, ptr inttoptr (i64 1947049853565 to ptr), align 1
  %ld1216.i.i = load i8, ptr inttoptr (i64 1947049853208 to ptr), align 8
  %ld1220.i.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %411 = xor i8 %ld1220.i.i, %ld1216.i.i
  %412 = and i8 %411, 127
  %cmp1225.i.i = icmp eq i8 %412, 0
  %t1228.i.i = zext i1 %cmp1225.i.i to i8
  store i8 %t1228.i.i, ptr inttoptr (i64 1947049853566 to ptr), align 2
  store i8 %t1228.i.i, ptr inttoptr (i64 1947049853567 to ptr), align 1
  %ld1244.i.i = load i8, ptr inttoptr (i64 1947049853566 to ptr), align 2
  %ld1248.i.i = load i8, ptr inttoptr (i64 1947049853564 to ptr), align 4
  %413 = or i8 %ld1248.i.i, %ld1244.i.i
  %ld1256.i.i = load i8, ptr inttoptr (i64 1947049853562 to ptr), align 2
  %op1253.i.i22222224 = or i8 %413, %ld1256.i.i
  %op1261.i.i2223 = and i8 %op1253.i.i22222224, 1
  store i8 %op1261.i.i2223, ptr inttoptr (i64 1947049853568 to ptr), align 128
  store i8 %op1261.i.i2223, ptr inttoptr (i64 1947049853569 to ptr), align 1
  %ld1280.i.i = load i8, ptr inttoptr (i64 1947049853210 to ptr), align 2
  %ld1284.i.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %414 = xor i8 %ld1284.i.i, %ld1280.i.i
  %415 = and i8 %414, 127
  %cmp1289.i.i = icmp eq i8 %415, 0
  %t1292.i.i = zext i1 %cmp1289.i.i to i8
  store i8 %t1292.i.i, ptr inttoptr (i64 1947049853570 to ptr), align 2
  store i8 %t1292.i.i, ptr inttoptr (i64 1947049853571 to ptr), align 1
  %ld1308.i.i = load i8, ptr inttoptr (i64 1947049853212 to ptr), align 4
  %ld1312.i.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %416 = xor i8 %ld1312.i.i, %ld1308.i.i
  %417 = and i8 %416, 127
  %cmp1317.i.i = icmp eq i8 %417, 0
  %t1320.i.i = zext i1 %cmp1317.i.i to i8
  store i8 %t1320.i.i, ptr inttoptr (i64 1947049853572 to ptr), align 4
  store i8 %t1320.i.i, ptr inttoptr (i64 1947049853573 to ptr), align 1
  %ld1336.i.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %ld1340.i.i = load i8, ptr inttoptr (i64 1947049853214 to ptr), align 2
  %418 = xor i8 %ld1340.i.i, %ld1336.i.i
  %419 = and i8 %418, 127
  %cmp1345.i.i = icmp eq i8 %419, 0
  %t1348.i.i = zext i1 %cmp1345.i.i to i8
  store i8 %t1348.i.i, ptr inttoptr (i64 1947049853574 to ptr), align 2
  store i8 %t1348.i.i, ptr inttoptr (i64 1947049853575 to ptr), align 1
  %ld1364.i.i = load i8, ptr inttoptr (i64 1947049853216 to ptr), align 32
  %ld1368.i.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %420 = xor i8 %ld1368.i.i, %ld1364.i.i
  %421 = and i8 %420, 127
  %cmp1373.i.i = icmp eq i8 %421, 0
  %t1376.i.i = zext i1 %cmp1373.i.i to i8
  store i8 %t1376.i.i, ptr inttoptr (i64 1947049853576 to ptr), align 8
  store i8 %t1376.i.i, ptr inttoptr (i64 1947049853577 to ptr), align 1
  %ld1392.i.i = load i8, ptr inttoptr (i64 1947049853576 to ptr), align 8
  %ld1396.i.i = load i8, ptr inttoptr (i64 1947049853574 to ptr), align 2
  %422 = or i8 %ld1396.i.i, %ld1392.i.i
  %op1401.i.i2225 = and i8 %422, 1
  store i8 %op1401.i.i2225, ptr inttoptr (i64 1947049853578 to ptr), align 2
  store i8 %op1401.i.i2225, ptr inttoptr (i64 1947049853579 to ptr), align 1
  %ld1420.i.i = load i8, ptr inttoptr (i64 1947049853218 to ptr), align 2
  %ld1424.i.i = load i8, ptr inttoptr (i64 1947049853560 to ptr), align 8
  %423 = xor i8 %ld1424.i.i, %ld1420.i.i
  %424 = and i8 %423, 127
  %cmp1429.i.i = icmp eq i8 %424, 0
  %t1432.i.i = zext i1 %cmp1429.i.i to i8
  store i8 %t1432.i.i, ptr inttoptr (i64 1947049853580 to ptr), align 4
  store i8 %t1432.i.i, ptr inttoptr (i64 1947049853581 to ptr), align 1
  %ld1448.i.i = load i8, ptr inttoptr (i64 1947049853580 to ptr), align 4
  %425 = and i8 %ld1448.i.i, 1
  %cmp1454.i.i = icmp eq i8 %425, 0
  br i1 %cmp1454.i.i, label %t_end1459.i.i, label %t_else1458.i.i

t_else1458.i.i:                                   ; preds = %t_end968.i.i
  %ld1461.i.i = load i32, ptr inttoptr (i64 1947049853552 to ptr), align 16
  br label %t_end1459.i.i

t_end1459.i.i:                                    ; preds = %t_end968.i.i, %t_else1458.i.i
  %cnd1465.i.i = phi i32 [ %ld1461.i.i, %t_else1458.i.i ], [ 0, %t_end968.i.i ]
  store i32 %cnd1465.i.i, ptr inttoptr (i64 1947049853582 to ptr), align 2
  store i32 %cnd1465.i.i, ptr inttoptr (i64 1947049853586 to ptr), align 2
  %ld1483.i.i = load i8, ptr inttoptr (i64 1947049853578 to ptr), align 2
  %426 = and i8 %ld1483.i.i, 1
  %cmp1489.i.i = icmp eq i8 %426, 0
  %.2298 = select i1 %cmp1489.i.i, ptr inttoptr (i64 1947049853582 to ptr), ptr inttoptr (i64 1947049853498 to ptr)
  %cnd1505.i.i.in = load i32, ptr %.2298, align 2
  store i32 %cnd1505.i.i.in, ptr inttoptr (i64 1947049853590 to ptr), align 2
  store i32 %cnd1505.i.i.in, ptr inttoptr (i64 1947049853594 to ptr), align 2
  %ld1523.i.i = load i8, ptr inttoptr (i64 1947049853572 to ptr), align 4
  %427 = and i8 %ld1523.i.i, 1
  %cmp1529.i.i = icmp eq i8 %427, 0
  %cnd1545.i.i.in.in = select i1 %cmp1529.i.i, ptr inttoptr (i64 1947049853590 to ptr), ptr inttoptr (i64 1947049853532 to ptr)
  %cnd1545.i.i.in = load i32, ptr %cnd1545.i.i.in.in, align 2
  store i32 %cnd1545.i.i.in, ptr inttoptr (i64 1947049853598 to ptr), align 2
  store i32 %cnd1545.i.i.in, ptr inttoptr (i64 1947049853602 to ptr), align 2
  %ld1563.i.i = load i8, ptr inttoptr (i64 1947049853570 to ptr), align 2
  %428 = and i8 %ld1563.i.i, 1
  %cmp1569.i.i = icmp eq i8 %428, 0
  %cnd1585.i.i.in.in = select i1 %cmp1569.i.i, ptr inttoptr (i64 1947049853598 to ptr), ptr inttoptr (i64 1947049853524 to ptr)
  %cnd1585.i.i.in = load i32, ptr %cnd1585.i.i.in.in, align 2
  store i32 %cnd1585.i.i.in, ptr inttoptr (i64 1947049853606 to ptr), align 2
  store i32 %cnd1585.i.i.in, ptr inttoptr (i64 1947049853610 to ptr), align 2
  %ld1603.i.i = load i8, ptr inttoptr (i64 1947049853568 to ptr), align 128
  %429 = and i8 %ld1603.i.i, 1
  %cmp1609.i.i = icmp eq i8 %429, 0
  %cnd1625.i.i.in.in = select i1 %cmp1609.i.i, ptr inttoptr (i64 1947049853606 to ptr), ptr inttoptr (i64 1947049853516 to ptr)
  %cnd1625.i.i.in = load i32, ptr %cnd1625.i.i.in.in, align 2
  store i32 %cnd1625.i.i.in, ptr inttoptr (i64 1947049853614 to ptr), align 2
  store i32 %cnd1625.i.i.in, ptr inttoptr (i64 1947049853618 to ptr), align 2
  %ld1643.i.i = load i32, ptr inttoptr (i64 1947049853614 to ptr), align 2
  store i32 %ld1643.i.i, ptr inttoptr (i64 1947049853622 to ptr), align 2
  store i32 %ld1643.i.i, ptr inttoptr (i64 1947049853626 to ptr), align 2
  %ld1663.i.i = load i32, ptr inttoptr (i64 1947049853614 to ptr), align 2
  store i32 %ld1663.i.i, ptr inttoptr (i64 1947049853630 to ptr), align 2
  store i32 %ld1663.i.i, ptr inttoptr (i64 1947049853634 to ptr), align 2
  %ld1683.i.i = load i32, ptr inttoptr (i64 1947049853614 to ptr), align 2
  store i32 %ld1683.i.i, ptr inttoptr (i64 1947049853638 to ptr), align 2
  store i32 %ld1683.i.i, ptr inttoptr (i64 1947049853642 to ptr), align 2
  %ld1703.i.i = load i32, ptr inttoptr (i64 1947049853296 to ptr), align 16
  %ld1709.i.i = load i32, ptr inttoptr (i64 1947049853638 to ptr), align 2
  %add.narrowed2226 = add i32 %ld1709.i.i, %ld1703.i.i
  %add.narrowed.overflow2227 = icmp ult i32 %add.narrowed2226, %ld1703.i.i
  store i32 %add.narrowed2226, ptr inttoptr (i64 1947049853646 to ptr), align 2
  store i32 %add.narrowed2226, ptr inttoptr (i64 1947049853650 to ptr), align 2
  %t1752.i.i = zext i1 %add.narrowed.overflow2227 to i8
  store i8 %t1752.i.i, ptr inttoptr (i64 1947049855157 to ptr), align 1
  %ld1754.i.i = load i32, ptr inttoptr (i64 1947049853614 to ptr), align 2
  store i32 %ld1754.i.i, ptr inttoptr (i64 1947049853654 to ptr), align 2
  store i32 %ld1754.i.i, ptr inttoptr (i64 1947049853658 to ptr), align 2
  %ld1774.i.i = load i32, ptr inttoptr (i64 1947049853654 to ptr), align 2
  %430 = trunc i32 %ld1774.i.i to i8
  %t1781.i.i = and i8 %430, 31
  store i8 %t1781.i.i, ptr inttoptr (i64 1947049853662 to ptr), align 2
  store i8 %t1781.i.i, ptr inttoptr (i64 1947049853663 to ptr), align 1
  %ld1797.i.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %t1802.i.i = trunc i32 %ld1797.i.i to i8
  store i8 %t1802.i.i, ptr inttoptr (i64 1947049853664 to ptr), align 32
  store i8 %t1802.i.i, ptr inttoptr (i64 1947049853665 to ptr), align 1
  %ld1818.i.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %431 = lshr i32 %ld1818.i.i, 8
  %t1828.i.i = trunc i32 %431 to i8
  store i8 %t1828.i.i, ptr inttoptr (i64 1947049853666 to ptr), align 2
  store i8 %t1828.i.i, ptr inttoptr (i64 1947049853667 to ptr), align 1
  %ld1844.i.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %432 = lshr i32 %ld1844.i.i, 16
  %t1854.i.i = trunc i32 %432 to i8
  store i8 %t1854.i.i, ptr inttoptr (i64 1947049853668 to ptr), align 4
  store i8 %t1854.i.i, ptr inttoptr (i64 1947049853669 to ptr), align 1
  %ld1870.i.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %433 = lshr i32 %ld1870.i.i, 24
  %t1880.i.i = trunc nuw i32 %433 to i8
  store i8 %t1880.i.i, ptr inttoptr (i64 1947049853670 to ptr), align 2
  store i8 %t1880.i.i, ptr inttoptr (i64 1947049853671 to ptr), align 1
  %ld1896.i.i = load i8, ptr inttoptr (i64 1947049853670 to ptr), align 2
  %z1897.i.i = zext i8 %ld1896.i.i to i32
  %ld1900.i.i = load i8, ptr inttoptr (i64 1947049853668 to ptr), align 4
  %z1901.i.i = zext i8 %ld1900.i.i to i32
  %shl1904.i.i = shl nuw nsw i32 %z1901.i.i, 8
  %op1908.i.i = or disjoint i32 %shl1904.i.i, %z1897.i.i
  %ld1911.i.i = load i8, ptr inttoptr (i64 1947049853666 to ptr), align 2
  %z1912.i.i = zext i8 %ld1911.i.i to i32
  %shl1915.i.i = shl nuw nsw i32 %z1912.i.i, 16
  %op1919.i.i = or disjoint i32 %op1908.i.i, %shl1915.i.i
  %ld1922.i.i = load i8, ptr inttoptr (i64 1947049853664 to ptr), align 32
  %z1923.i.i = zext i8 %ld1922.i.i to i32
  %shl1926.i.i = shl nuw i32 %z1923.i.i, 24
  %op1930.i.i = or disjoint i32 %op1919.i.i, %shl1926.i.i
  store i32 %op1930.i.i, ptr inttoptr (i64 1947049853672 to ptr), align 8
  store i32 %op1930.i.i, ptr inttoptr (i64 1947049853676 to ptr), align 4
  %ld1949.i.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %434 = lshr i32 %ld1949.i.i, 25
  %t1957.i.i = trunc nuw nsw i32 %434 to i8
  store i8 %t1957.i.i, ptr inttoptr (i64 1947049853680 to ptr), align 16
  store i8 %t1957.i.i, ptr inttoptr (i64 1947049853681 to ptr), align 1
  %ld1973.i.i = load i8, ptr inttoptr (i64 1947049853680 to ptr), align 16
  %435 = and i8 %ld1973.i.i, 127
  store i8 %435, ptr inttoptr (i64 1947049853682 to ptr), align 2
  store i8 %435, ptr inttoptr (i64 1947049853683 to ptr), align 1
  %ld1993.i.i = load i8, ptr inttoptr (i64 1947049853260 to ptr), align 4
  %ld1997.i.i = load i8, ptr inttoptr (i64 1947049853682 to ptr), align 2
  %436 = xor i8 %ld1997.i.i, %ld1993.i.i
  %437 = and i8 %436, 127
  %cmp2002.i.i = icmp eq i8 %437, 0
  %t2005.i.i = zext i1 %cmp2002.i.i to i8
  store i8 %t2005.i.i, ptr inttoptr (i64 1947049853684 to ptr), align 4
  store i8 %t2005.i.i, ptr inttoptr (i64 1947049853685 to ptr), align 1
  %ld2021.i.i = load i8, ptr inttoptr (i64 1947049853680 to ptr), align 16
  %438 = and i8 %ld2021.i.i, 127
  store i8 %438, ptr inttoptr (i64 1947049853686 to ptr), align 2
  store i8 %438, ptr inttoptr (i64 1947049853687 to ptr), align 1
  %ld2041.i.i = load i8, ptr inttoptr (i64 1947049853686 to ptr), align 2
  %439 = and i8 %ld2041.i.i, 31
  %cmp2045.i.i = icmp eq i8 %439, 0
  %t2048.i.i = zext i1 %cmp2045.i.i to i8
  store i8 %t2048.i.i, ptr inttoptr (i64 1947049853688 to ptr), align 8
  store i8 %t2048.i.i, ptr inttoptr (i64 1947049853689 to ptr), align 1
  %ld2064.i.i = load i8, ptr inttoptr (i64 1947049853686 to ptr), align 2
  %440 = lshr i8 %ld2064.i.i, 5
  %441 = and i8 %440, 1
  store i8 %441, ptr inttoptr (i64 1947049853690 to ptr), align 2
  store i8 %441, ptr inttoptr (i64 1947049853691 to ptr), align 1
  %ld2088.i.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %442 = lshr i32 %ld2088.i.i, 12
  %443 = trunc i32 %442 to i8
  %t2096.i.i = and i8 %443, 7
  store i8 %t2096.i.i, ptr inttoptr (i64 1947049853692 to ptr), align 4
  store i8 %t2096.i.i, ptr inttoptr (i64 1947049853693 to ptr), align 1
  %ld2112.i.i = load i8, ptr inttoptr (i64 1947049853692 to ptr), align 4
  %444 = and i8 %ld2112.i.i, 7
  store i8 %444, ptr inttoptr (i64 1947049853694 to ptr), align 2
  store i8 %444, ptr inttoptr (i64 1947049853695 to ptr), align 1
  %ld2132.i.i = load i8, ptr inttoptr (i64 1947049853694 to ptr), align 2
  %445 = and i8 %ld2132.i.i, 1
  store i8 %445, ptr inttoptr (i64 1947049853696 to ptr), align 256
  store i8 %445, ptr inttoptr (i64 1947049853697 to ptr), align 1
  %shr2161.i.i = lshr i8 %ld2132.i.i, 1
  %op2164.i.i = and i8 %shr2161.i.i, 1
  store i8 %op2164.i.i, ptr inttoptr (i64 1947049853698 to ptr), align 2
  store i8 %op2164.i.i, ptr inttoptr (i64 1947049853699 to ptr), align 1
  %446 = lshr i8 %ld2132.i.i, 2
  %447 = and i8 %446, 1
  store i8 %447, ptr inttoptr (i64 1947049853700 to ptr), align 4
  store i8 %447, ptr inttoptr (i64 1947049853701 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049855171 to ptr), align 1
  %ld2226.i.i = load i8, ptr inttoptr (i64 1947049853698 to ptr), align 2
  %448 = and i8 %ld2226.i.i, 1
  %449 = xor i8 %448, 1
  store i8 %449, ptr inttoptr (i64 1947049853702 to ptr), align 2
  store i8 %449, ptr inttoptr (i64 1947049853703 to ptr), align 1
  %ld2249.i.i = load i8, ptr inttoptr (i64 1947049853696 to ptr), align 256
  %ld2253.i.i = load i8, ptr inttoptr (i64 1947049853702 to ptr), align 2
  %450 = and i8 %ld2249.i.i, 1
  %op2258.i.i2228 = and i8 %450, %ld2253.i.i
  store i8 %op2258.i.i2228, ptr inttoptr (i64 1947049853704 to ptr), align 8
  store i8 %op2258.i.i2228, ptr inttoptr (i64 1947049853705 to ptr), align 1
  %ld2277.i.i = load i8, ptr inttoptr (i64 1947049853696 to ptr), align 256
  %ld2281.i.i = load i8, ptr inttoptr (i64 1947049853698 to ptr), align 2
  %451 = xor i8 %ld2281.i.i, %ld2277.i.i
  %op2286.i.i2229 = and i8 %451, 1
  store i8 %op2286.i.i2229, ptr inttoptr (i64 1947049853706 to ptr), align 2
  store i8 %op2286.i.i2229, ptr inttoptr (i64 1947049853707 to ptr), align 1
  %ld2305.i.i = load i8, ptr inttoptr (i64 1947049853696 to ptr), align 256
  %ld2309.i.i = load i8, ptr inttoptr (i64 1947049853698 to ptr), align 2
  %452 = or i8 %ld2309.i.i, %ld2305.i.i
  %op2314.i.i2230 = and i8 %452, 1
  store i8 %op2314.i.i2230, ptr inttoptr (i64 1947049853708 to ptr), align 4
  store i8 %op2314.i.i2230, ptr inttoptr (i64 1947049853709 to ptr), align 1
  %ld2333.i.i = load i8, ptr inttoptr (i64 1947049853696 to ptr), align 256
  %453 = and i8 %ld2333.i.i, 1
  %454 = xor i8 %453, 1
  store i8 %454, ptr inttoptr (i64 1947049853710 to ptr), align 2
  store i8 %454, ptr inttoptr (i64 1947049853711 to ptr), align 1
  %ld2356.i.i = load i8, ptr inttoptr (i64 1947049853692 to ptr), align 4
  %455 = and i8 %ld2356.i.i, 7
  store i8 %455, ptr inttoptr (i64 1947049853712 to ptr), align 16
  store i8 %455, ptr inttoptr (i64 1947049853713 to ptr), align 1
  %ld2376.i.i = load i8, ptr inttoptr (i64 1947049853712 to ptr), align 16
  %456 = and i8 %ld2376.i.i, 3
  store i8 %456, ptr inttoptr (i64 1947049853714 to ptr), align 2
  store i8 %456, ptr inttoptr (i64 1947049853715 to ptr), align 1
  %ld2399.i.i = load i8, ptr inttoptr (i64 1947049853712 to ptr), align 16
  %457 = and i8 %ld2399.i.i, 1
  store i8 %457, ptr inttoptr (i64 1947049853716 to ptr), align 4
  store i8 %457, ptr inttoptr (i64 1947049853717 to ptr), align 1
  %shr2428.i.i = lshr i8 %ld2399.i.i, 1
  %op2431.i.i = and i8 %shr2428.i.i, 1
  store i8 %op2431.i.i, ptr inttoptr (i64 1947049853718 to ptr), align 2
  store i8 %op2431.i.i, ptr inttoptr (i64 1947049853719 to ptr), align 1
  %458 = lshr i8 %ld2399.i.i, 2
  %459 = and i8 %458, 1
  store i8 %459, ptr inttoptr (i64 1947049853720 to ptr), align 8
  store i8 %459, ptr inttoptr (i64 1947049853721 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049855160 to ptr), align 8
  %ld2493.i.i = load i8, ptr inttoptr (i64 1947049853720 to ptr), align 8
  %460 = and i8 %ld2493.i.i, 1
  %461 = xor i8 %460, 1
  store i8 %461, ptr inttoptr (i64 1947049853722 to ptr), align 2
  store i8 %461, ptr inttoptr (i64 1947049853723 to ptr), align 1
  %ld2516.i.i = load i8, ptr inttoptr (i64 1947049853692 to ptr), align 4
  %462 = and i8 %ld2516.i.i, 7
  store i8 %462, ptr inttoptr (i64 1947049853724 to ptr), align 4
  store i8 %462, ptr inttoptr (i64 1947049853725 to ptr), align 1
  %ld2536.i.i = load i8, ptr inttoptr (i64 1947049853724 to ptr), align 4
  %463 = and i8 %ld2536.i.i, 1
  store i8 %463, ptr inttoptr (i64 1947049853726 to ptr), align 2
  store i8 %463, ptr inttoptr (i64 1947049853727 to ptr), align 1
  %shr2565.i.i = lshr i8 %ld2536.i.i, 1
  %op2568.i.i = and i8 %shr2565.i.i, 1
  store i8 %op2568.i.i, ptr inttoptr (i64 1947049853728 to ptr), align 32
  store i8 %op2568.i.i, ptr inttoptr (i64 1947049853729 to ptr), align 1
  %464 = lshr i8 %ld2536.i.i, 2
  %465 = and i8 %464, 1
  store i8 %465, ptr inttoptr (i64 1947049853730 to ptr), align 2
  store i8 %465, ptr inttoptr (i64 1947049853731 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049855158 to ptr), align 2
  %ld2630.i.i = load i8, ptr inttoptr (i64 1947049853692 to ptr), align 4
  %466 = and i8 %ld2630.i.i, 7
  store i8 %466, ptr inttoptr (i64 1947049853732 to ptr), align 4
  store i8 %466, ptr inttoptr (i64 1947049853733 to ptr), align 1
  %ld2650.i.i = load i8, ptr inttoptr (i64 1947049853732 to ptr), align 4
  %467 = and i8 %ld2650.i.i, 1
  store i8 %467, ptr inttoptr (i64 1947049853734 to ptr), align 2
  store i8 %467, ptr inttoptr (i64 1947049853735 to ptr), align 1
  %shr2679.i.i = lshr i8 %ld2650.i.i, 1
  %op2682.i.i = and i8 %shr2679.i.i, 1
  store i8 %op2682.i.i, ptr inttoptr (i64 1947049853736 to ptr), align 8
  store i8 %op2682.i.i, ptr inttoptr (i64 1947049853737 to ptr), align 1
  %468 = lshr i8 %ld2650.i.i, 2
  %469 = and i8 %468, 1
  store i8 %469, ptr inttoptr (i64 1947049853738 to ptr), align 2
  store i8 %469, ptr inttoptr (i64 1947049853739 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049855154 to ptr), align 2
  %ld2744.i.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %470 = trunc i32 %ld2744.i.i to i8
  %t2751.i.i = and i8 %470, 127
  store i8 %t2751.i.i, ptr inttoptr (i64 1947049853740 to ptr), align 4
  store i8 %t2751.i.i, ptr inttoptr (i64 1947049853741 to ptr), align 1
  %ld2767.i.i = load i8, ptr inttoptr (i64 1947049853740 to ptr), align 4
  %471 = and i8 %ld2767.i.i, 127
  store i8 %471, ptr inttoptr (i64 1947049853742 to ptr), align 2
  store i8 %471, ptr inttoptr (i64 1947049853743 to ptr), align 1
  %ld2787.i.i = load i8, ptr inttoptr (i64 1947049853742 to ptr), align 2
  %ld2791.i.i = load i8, ptr inttoptr (i64 1947049853228 to ptr), align 4
  %472 = xor i8 %ld2791.i.i, %ld2787.i.i
  %473 = and i8 %472, 127
  %cmp2796.i.i = icmp eq i8 %473, 0
  %t2799.i.i = zext i1 %cmp2796.i.i to i8
  store i8 %t2799.i.i, ptr inttoptr (i64 1947049853744 to ptr), align 16
  store i8 %t2799.i.i, ptr inttoptr (i64 1947049853745 to ptr), align 1
  %ld2815.i.i = load i8, ptr inttoptr (i64 1947049853744 to ptr), align 16
  %474 = and i8 %ld2815.i.i, 1
  %cmp2821.i.i = icmp eq i8 %474, 0
  %cnd2837.i.i.in.in.in = select i1 %cmp2821.i.i, ptr inttoptr (i64 1947049853234 to ptr), ptr inttoptr (i64 1947049853232 to ptr)
  %cnd2837.i.i.in.in = load i8, ptr %cnd2837.i.i.in.in.in, align 2
  %cnd2837.i.i.in = and i8 %cnd2837.i.i.in.in, 3
  store i8 %cnd2837.i.i.in, ptr inttoptr (i64 1947049853746 to ptr), align 2
  store i8 %cnd2837.i.i.in, ptr inttoptr (i64 1947049853747 to ptr), align 1
  %ld2855.i.i = load i8, ptr inttoptr (i64 1947049853230 to ptr), align 2
  %ld2859.i.i = load i8, ptr inttoptr (i64 1947049853742 to ptr), align 2
  %475 = xor i8 %ld2859.i.i, %ld2855.i.i
  %476 = and i8 %475, 127
  %cmp2864.i.i = icmp eq i8 %476, 0
  %t2867.i.i = zext i1 %cmp2864.i.i to i8
  store i8 %t2867.i.i, ptr inttoptr (i64 1947049853748 to ptr), align 4
  store i8 %t2867.i.i, ptr inttoptr (i64 1947049853749 to ptr), align 1
  %ld2883.i.i = load i8, ptr inttoptr (i64 1947049853748 to ptr), align 4
  %ld2887.i.i = load i8, ptr inttoptr (i64 1947049853744 to ptr), align 16
  %477 = or i8 %ld2887.i.i, %ld2883.i.i
  %op2892.i.i2231 = and i8 %477, 1
  store i8 %op2892.i.i2231, ptr inttoptr (i64 1947049853750 to ptr), align 2
  store i8 %op2892.i.i2231, ptr inttoptr (i64 1947049853751 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049854541 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049854540 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1947049854542 to ptr), align 2
  %ld2921.i.i = load i8, ptr inttoptr (i64 1947049853750 to ptr), align 2
  %478 = and i8 %ld2921.i.i, 1
  %cmp2924.i.i.not = icmp eq i8 %478, 0
  br i1 %cmp2924.i.i.not, label %ifend3009.i.i, label %ifend2968.i.i

ifend2968.i.i:                                    ; preds = %t_end1459.i.i
  %ld2930.i.i = load i8, ptr inttoptr (i64 1947049853746 to ptr), align 2
  %479 = and i8 %ld2930.i.i, 3
  store i8 %479, ptr inttoptr (i64 1947049854541 to ptr), align 1
  store i8 %479, ptr inttoptr (i64 1947049854543 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1947049854540 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1947049854542 to ptr), align 2
  %480 = zext nneg i8 %479 to i64
  br label %ifend3009.i.i

ifend3009.i.i:                                    ; preds = %t_end1459.i.i, %ifend2968.i.i
  %vid1613.i.i.0 = phi i64 [ %480, %ifend2968.i.i ], [ 0, %t_end1459.i.i ]
  %component_id_id1613.i.i.0 = phi i64 [ 285, %ifend2968.i.i ], [ 0, %t_end1459.i.i ]
  %component_top_id_id1613.i.i.0 = phi i64 [ 1253810302683986054, %ifend2968.i.i ], [ 0, %t_end1459.i.i ]
  %ld3011.i.i = load i8, ptr inttoptr (i64 1947049853740 to ptr), align 4
  %481 = and i8 %ld3011.i.i, 127
  store i8 %481, ptr inttoptr (i64 1947049853752 to ptr), align 8
  store i8 %481, ptr inttoptr (i64 1947049853753 to ptr), align 1
  %ld3031.i.i = load i8, ptr inttoptr (i64 1947049853262 to ptr), align 2
  %ld3035.i.i = load i8, ptr inttoptr (i64 1947049853752 to ptr), align 8
  %482 = xor i8 %ld3035.i.i, %ld3031.i.i
  %483 = and i8 %482, 127
  %cmp3040.i.i = icmp eq i8 %483, 0
  %t3043.i.i = zext i1 %cmp3040.i.i to i8
  store i8 %t3043.i.i, ptr inttoptr (i64 1947049853754 to ptr), align 2
  store i8 %t3043.i.i, ptr inttoptr (i64 1947049853755 to ptr), align 1
  %ld3059.i.i = load i8, ptr inttoptr (i64 1947049853754 to ptr), align 2
  %ld3063.i.i = load i8, ptr inttoptr (i64 1947049853684 to ptr), align 4
  %484 = and i8 %ld3059.i.i, 1
  %op3068.i.i2232 = and i8 %484, %ld3063.i.i
  store i8 %op3068.i.i2232, ptr inttoptr (i64 1947049853756 to ptr), align 4
  store i8 %op3068.i.i2232, ptr inttoptr (i64 1947049853757 to ptr), align 1
  %ld3087.i.i = load i8, ptr inttoptr (i64 1947049853740 to ptr), align 4
  %485 = and i8 %ld3087.i.i, 127
  store i8 %485, ptr inttoptr (i64 1947049853758 to ptr), align 2
  store i8 %485, ptr inttoptr (i64 1947049853759 to ptr), align 1
  %ld3107.i.i = load i8, ptr inttoptr (i64 1947049853758 to ptr), align 2
  %ld3111.i.i = load i8, ptr inttoptr (i64 1947049853356 to ptr), align 4
  %486 = xor i8 %ld3111.i.i, %ld3107.i.i
  %487 = and i8 %486, 127
  %cmp3116.i.i = icmp eq i8 %487, 0
  %t3119.i.i = zext i1 %cmp3116.i.i to i8
  store i8 %t3119.i.i, ptr inttoptr (i64 1947049853760 to ptr), align 64
  store i8 %t3119.i.i, ptr inttoptr (i64 1947049853761 to ptr), align 1
  %ld3135.i.i = load i8, ptr inttoptr (i64 1947049853750 to ptr), align 2
  %ld3139.i.i = load i8, ptr inttoptr (i64 1947049853760 to ptr), align 64
  %488 = or i8 %ld3139.i.i, %ld3135.i.i
  %op3144.i.i2233 = and i8 %488, 1
  store i8 %op3144.i.i2233, ptr inttoptr (i64 1947049853762 to ptr), align 2
  store i8 %op3144.i.i2233, ptr inttoptr (i64 1947049853763 to ptr), align 1
  %ld3163.i.i = load i8, ptr inttoptr (i64 1947049853756 to ptr), align 4
  %ld3167.i.i = load i8, ptr inttoptr (i64 1947049853762 to ptr), align 2
  %489 = or i8 %ld3167.i.i, %ld3163.i.i
  %op3172.i.i2234 = and i8 %489, 1
  store i8 %op3172.i.i2234, ptr inttoptr (i64 1947049853764 to ptr), align 4
  store i8 %op3172.i.i2234, ptr inttoptr (i64 1947049853765 to ptr), align 1
  %ld3191.i.i = load i8, ptr inttoptr (i64 1947049853358 to ptr), align 2
  %ld3195.i.i = load i8, ptr inttoptr (i64 1947049853758 to ptr), align 2
  %490 = xor i8 %ld3195.i.i, %ld3191.i.i
  %491 = and i8 %490, 127
  %cmp3200.i.i = icmp eq i8 %491, 0
  %t3203.i.i = zext i1 %cmp3200.i.i to i8
  store i8 %t3203.i.i, ptr inttoptr (i64 1947049853766 to ptr), align 2
  store i8 %t3203.i.i, ptr inttoptr (i64 1947049853767 to ptr), align 1
  %ld3219.i.i = load i8, ptr inttoptr (i64 1947049853714 to ptr), align 2
  %492 = and i8 %ld3219.i.i, 3
  %ld3223.i.i = load i8, ptr inttoptr (i64 1947049853766 to ptr), align 2
  %493 = shl i8 %ld3223.i.i, 2
  %494 = and i8 %493, 4
  %op3231.i.i2235 = or disjoint i8 %494, %492
  store i8 %op3231.i.i2235, ptr inttoptr (i64 1947049853768 to ptr), align 8
  store i8 %op3231.i.i2235, ptr inttoptr (i64 1947049853769 to ptr), align 1
  %ld3250.i.i = load i8, ptr inttoptr (i64 1947049853766 to ptr), align 2
  %ld3254.i.i = load i8, ptr inttoptr (i64 1947049853760 to ptr), align 64
  %495 = or i8 %ld3254.i.i, %ld3250.i.i
  %op3259.i.i2236 = and i8 %495, 1
  store i8 %op3259.i.i2236, ptr inttoptr (i64 1947049853770 to ptr), align 2
  store i8 %op3259.i.i2236, ptr inttoptr (i64 1947049853771 to ptr), align 1
  %ld3278.i.i = load i8, ptr inttoptr (i64 1947049853770 to ptr), align 2
  %496 = and i8 %ld3278.i.i, 1
  %ld3282.i.i = load i8, ptr inttoptr (i64 1947049853768 to ptr), align 8
  %497 = and i8 %ld3282.i.i, 7
  %shl3287.i.i = shl nuw i8 %496, %497
  store i8 %shl3287.i.i, ptr inttoptr (i64 1947049853772 to ptr), align 4
  store i8 %shl3287.i.i, ptr inttoptr (i64 1947049853773 to ptr), align 1
  %ld3306.i.i = load i8, ptr inttoptr (i64 1947049853772 to ptr), align 4
  store i8 %ld3306.i.i, ptr inttoptr (i64 1947049853774 to ptr), align 2
  store i8 %ld3306.i.i, ptr inttoptr (i64 1947049853775 to ptr), align 1
  %ld3326.i.i = load i8, ptr inttoptr (i64 1947049853740 to ptr), align 4
  %498 = and i8 %ld3326.i.i, 127
  store i8 %498, ptr inttoptr (i64 1947049853776 to ptr), align 16
  store i8 %498, ptr inttoptr (i64 1947049853777 to ptr), align 1
  %ld3346.i.i = load i8, ptr inttoptr (i64 1947049853360 to ptr), align 16
  %ld3350.i.i = load i8, ptr inttoptr (i64 1947049853776 to ptr), align 16
  %499 = xor i8 %ld3350.i.i, %ld3346.i.i
  %500 = and i8 %499, 127
  %cmp3355.i.i = icmp eq i8 %500, 0
  %t3358.i.i = zext i1 %cmp3355.i.i to i8
  store i8 %t3358.i.i, ptr inttoptr (i64 1947049853778 to ptr), align 2
  store i8 %t3358.i.i, ptr inttoptr (i64 1947049853779 to ptr), align 1
  %ld3374.i.i = load i8, ptr inttoptr (i64 1947049853740 to ptr), align 4
  %501 = and i8 %ld3374.i.i, 127
  store i8 %501, ptr inttoptr (i64 1947049853780 to ptr), align 4
  store i8 %501, ptr inttoptr (i64 1947049853781 to ptr), align 1
  %ld3394.i.i = load i8, ptr inttoptr (i64 1947049853362 to ptr), align 2
  %ld3398.i.i = load i8, ptr inttoptr (i64 1947049853780 to ptr), align 4
  %502 = xor i8 %ld3398.i.i, %ld3394.i.i
  %503 = and i8 %502, 127
  %cmp3403.i.i = icmp eq i8 %503, 0
  %t3406.i.i = zext i1 %cmp3403.i.i to i8
  store i8 %t3406.i.i, ptr inttoptr (i64 1947049853782 to ptr), align 2
  store i8 %t3406.i.i, ptr inttoptr (i64 1947049853783 to ptr), align 1
  %ld3422.i.i = load i8, ptr inttoptr (i64 1947049853780 to ptr), align 4
  %ld3426.i.i = load i8, ptr inttoptr (i64 1947049853364 to ptr), align 4
  %504 = xor i8 %ld3426.i.i, %ld3422.i.i
  %505 = and i8 %504, 127
  %cmp3431.i.i = icmp eq i8 %505, 0
  %t3434.i.i = zext i1 %cmp3431.i.i to i8
  store i8 %t3434.i.i, ptr inttoptr (i64 1947049853784 to ptr), align 8
  store i8 %t3434.i.i, ptr inttoptr (i64 1947049853785 to ptr), align 1
  %ld3450.i.i = load i8, ptr inttoptr (i64 1947049853782 to ptr), align 2
  %ld3454.i.i = load i8, ptr inttoptr (i64 1947049853784 to ptr), align 8
  %506 = or i8 %ld3454.i.i, %ld3450.i.i
  %op3459.i.i2237 = and i8 %506, 1
  store i8 %op3459.i.i2237, ptr inttoptr (i64 1947049853786 to ptr), align 2
  store i8 %op3459.i.i2237, ptr inttoptr (i64 1947049853787 to ptr), align 1
  %ld3478.i.i = load i8, ptr inttoptr (i64 1947049853786 to ptr), align 2
  %ld3482.i.i = load i8, ptr inttoptr (i64 1947049853764 to ptr), align 4
  %507 = or i8 %ld3482.i.i, %ld3478.i.i
  %op3487.i.i2238 = and i8 %507, 1
  store i8 %op3487.i.i2238, ptr inttoptr (i64 1947049853788 to ptr), align 4
  store i8 %op3487.i.i2238, ptr inttoptr (i64 1947049853789 to ptr), align 1
  %ld3506.i.i = load i8, ptr inttoptr (i64 1947049853780 to ptr), align 4
  %508 = lshr i8 %ld3506.i.i, 5
  %509 = and i8 %508, 1
  store i8 %509, ptr inttoptr (i64 1947049853790 to ptr), align 2
  store i8 %509, ptr inttoptr (i64 1947049853791 to ptr), align 1
  %ld3530.i.i = load i8, ptr inttoptr (i64 1947049853790 to ptr), align 2
  %510 = and i8 %ld3530.i.i, 1
  %cmp3536.i.i = icmp eq i8 %510, 0
  %.2299 = select i1 %cmp3536.i.i, ptr inttoptr (i64 1947049853646 to ptr), ptr inttoptr (i64 1947049853638 to ptr)
  %cnd3552.i.i.in = load i32, ptr %.2299, align 2
  store i32 %cnd3552.i.i.in, ptr inttoptr (i64 1947049853792 to ptr), align 32
  store i32 %cnd3552.i.i.in, ptr inttoptr (i64 1947049853796 to ptr), align 4
  %ld3570.i.i = load i8, ptr inttoptr (i64 1947049853740 to ptr), align 4
  %511 = and i8 %ld3570.i.i, 127
  store i8 %511, ptr inttoptr (i64 1947049853800 to ptr), align 8
  store i8 %511, ptr inttoptr (i64 1947049853801 to ptr), align 1
  %ld3590.i.i = load i8, ptr inttoptr (i64 1947049853366 to ptr), align 2
  %ld3594.i.i = load i8, ptr inttoptr (i64 1947049853800 to ptr), align 8
  %512 = xor i8 %ld3594.i.i, %ld3590.i.i
  %513 = and i8 %512, 127
  %cmp3599.i.i = icmp eq i8 %513, 0
  %t3602.i.i = zext i1 %cmp3599.i.i to i8
  store i8 %t3602.i.i, ptr inttoptr (i64 1947049853802 to ptr), align 2
  store i8 %t3602.i.i, ptr inttoptr (i64 1947049853803 to ptr), align 1
  %ld3618.i.i = load i8, ptr inttoptr (i64 1947049853802 to ptr), align 2
  %ld3622.i.i = load i8, ptr inttoptr (i64 1947049853688 to ptr), align 8
  %514 = and i8 %ld3618.i.i, 1
  %op3627.i.i2239 = and i8 %514, %ld3622.i.i
  store i8 %op3627.i.i2239, ptr inttoptr (i64 1947049853804 to ptr), align 4
  store i8 %op3627.i.i2239, ptr inttoptr (i64 1947049853805 to ptr), align 1
  %ld3646.i.i = load i8, ptr inttoptr (i64 1947049853800 to ptr), align 8
  %ld3650.i.i = load i8, ptr inttoptr (i64 1947049853368 to ptr), align 8
  %515 = xor i8 %ld3650.i.i, %ld3646.i.i
  %516 = and i8 %515, 127
  %cmp3655.i.i = icmp eq i8 %516, 0
  %t3658.i.i = zext i1 %cmp3655.i.i to i8
  store i8 %t3658.i.i, ptr inttoptr (i64 1947049853806 to ptr), align 2
  store i8 %t3658.i.i, ptr inttoptr (i64 1947049853807 to ptr), align 1
  %ld3674.i.i = load i8, ptr inttoptr (i64 1947049853804 to ptr), align 4
  %ld3678.i.i = load i8, ptr inttoptr (i64 1947049853806 to ptr), align 2
  %517 = or i8 %ld3678.i.i, %ld3674.i.i
  %op3683.i.i2240 = and i8 %517, 1
  store i8 %op3683.i.i2240, ptr inttoptr (i64 1947049853808 to ptr), align 16
  store i8 %op3683.i.i2240, ptr inttoptr (i64 1947049853809 to ptr), align 1
  %ld3702.i.i = load i8, ptr inttoptr (i64 1947049853808 to ptr), align 16
  %ld3706.i.i = load i8, ptr inttoptr (i64 1947049853788 to ptr), align 4
  %518 = or i8 %ld3706.i.i, %ld3702.i.i
  %op3711.i.i2241 = and i8 %518, 1
  store i8 %op3711.i.i2241, ptr inttoptr (i64 1947049853810 to ptr), align 2
  store i8 %op3711.i.i2241, ptr inttoptr (i64 1947049853811 to ptr), align 1
  %ld3730.i.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %519 = lshr i32 %ld3730.i.i, 7
  %520 = trunc i32 %519 to i8
  %t3738.i.i = and i8 %520, 31
  store i8 %t3738.i.i, ptr inttoptr (i64 1947049853812 to ptr), align 4
  store i8 %t3738.i.i, ptr inttoptr (i64 1947049853813 to ptr), align 1
  %ld3754.i.i = load i8, ptr inttoptr (i64 1947049853812 to ptr), align 4
  %521 = shl i8 %ld3754.i.i, 2
  %522 = and i8 %521, 124
  store i8 %522, ptr inttoptr (i64 1947049853814 to ptr), align 2
  store i8 %522, ptr inttoptr (i64 1947049853815 to ptr), align 1
  %ld3777.i.i = load i8, ptr inttoptr (i64 1947049853814 to ptr), align 2
  %523 = and i8 %ld3777.i.i, 127
  %cmp3781.i.i = icmp eq i8 %523, 0
  %t3784.i.i = zext i1 %cmp3781.i.i to i8
  store i8 %t3784.i.i, ptr inttoptr (i64 1947049853816 to ptr), align 8
  store i8 %t3784.i.i, ptr inttoptr (i64 1947049853817 to ptr), align 1
  %ld3800.i.i = load i8, ptr inttoptr (i64 1947049853816 to ptr), align 8
  %524 = and i8 %ld3800.i.i, 1
  %525 = xor i8 %524, 1
  store i8 %525, ptr inttoptr (i64 1947049853818 to ptr), align 2
  store i8 %525, ptr inttoptr (i64 1947049853819 to ptr), align 1
  %ld3823.i.i = load i8, ptr inttoptr (i64 1947049853810 to ptr), align 2
  %ld3827.i.i = load i8, ptr inttoptr (i64 1947049853818 to ptr), align 2
  %526 = and i8 %ld3823.i.i, 1
  %op3832.i.i2242 = and i8 %526, %ld3827.i.i
  store i8 %op3832.i.i2242, ptr inttoptr (i64 1947049853820 to ptr), align 4
  store i8 %op3832.i.i2242, ptr inttoptr (i64 1947049853821 to ptr), align 1
  %ld3851.i.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %527 = lshr i32 %ld3851.i.i, 20
  %528 = trunc i32 %527 to i8
  %t3859.i.i = and i8 %528, 31
  store i8 %t3859.i.i, ptr inttoptr (i64 1947049853822 to ptr), align 2
  store i8 %t3859.i.i, ptr inttoptr (i64 1947049853823 to ptr), align 1
  %ld3875.i.i = load i8, ptr inttoptr (i64 1947049853822 to ptr), align 2
  %529 = shl i8 %ld3875.i.i, 2
  %530 = and i8 %529, 124
  store i8 %530, ptr inttoptr (i64 1947049853824 to ptr), align 128
  store i8 %530, ptr inttoptr (i64 1947049853825 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1947049853827 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049853826 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1947049853831 to ptr), align 1
  %ld3914.i.i = load i8, ptr inttoptr (i64 1947049853430 to ptr), align 2
  %531 = and i8 %ld3914.i.i, 1
  %cmp3917.i.i.not = icmp eq i8 %531, 0
  br i1 %cmp3917.i.i.not, label %ifend4002.i.i, label %ifend3961.i.i

ifend3961.i.i:                                    ; preds = %ifend3009.i.i
  %ld3923.i.i = load i32, ptr inttoptr (i64 1947049854878 to ptr), align 2
  store i32 %ld3923.i.i, ptr inttoptr (i64 1947049853827 to ptr), align 1
  store i32 %ld3923.i.i, ptr inttoptr (i64 1947049853832 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1947049853826 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1947049853831 to ptr), align 1
  br label %ifend4002.i.i

ifend4002.i.i:                                    ; preds = %ifend3009.i.i, %ifend3961.i.i
  %ld4004.i.i = load i32, ptr inttoptr (i64 1947049853827 to ptr), align 1
  store i32 %ld4004.i.i, ptr inttoptr (i64 1947049853836 to ptr), align 4
  store i32 %ld4004.i.i, ptr inttoptr (i64 1947049853840 to ptr), align 16
  %ld4024.i.i = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %532 = lshr i32 %ld4024.i.i, 31
  %t4032.i.i = trunc nuw nsw i32 %532 to i8
  store i8 %t4032.i.i, ptr inttoptr (i64 1947049853844 to ptr), align 4
  store i8 %t4032.i.i, ptr inttoptr (i64 1947049853845 to ptr), align 1
  %ld4048.i.i = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %533 = lshr i32 %ld4048.i.i, 31
  %t4056.i.i = trunc nuw nsw i32 %533 to i8
  store i8 %t4056.i.i, ptr inttoptr (i64 1947049853846 to ptr), align 2
  store i8 %t4056.i.i, ptr inttoptr (i64 1947049853847 to ptr), align 1
  %ld4072.i.i = load i8, ptr inttoptr (i64 1947049853846 to ptr), align 2
  %534 = and i8 %ld4072.i.i, 1
  %cmp4078.i.i = icmp eq i8 %534, 0
  br i1 %cmp4078.i.i, label %t_end4083.i.i, label %t_else4082.i.i

t_else4082.i.i:                                   ; preds = %ifend4002.i.i
  %ld4085.i.i = load i32, ptr inttoptr (i64 1947049853236 to ptr), align 4
  br label %t_end4083.i.i

t_end4083.i.i:                                    ; preds = %ifend4002.i.i, %t_else4082.i.i
  %cnd4089.i.i = phi i32 [ %ld4085.i.i, %t_else4082.i.i ], [ 0, %ifend4002.i.i ]
  store i32 %cnd4089.i.i, ptr inttoptr (i64 1947049853848 to ptr), align 8
  store i32 %cnd4089.i.i, ptr inttoptr (i64 1947049853852 to ptr), align 4
  %ld4107.i.i = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %z4108.i.i = zext i32 %ld4107.i.i to i64
  %ld4111.i.i = load i32, ptr inttoptr (i64 1947049853848 to ptr), align 8
  %z4112.i.i = zext i32 %ld4111.i.i to i64
  %shl4114.i.i = shl nuw i64 %z4112.i.i, 32
  %op4115.i.i = or disjoint i64 %shl4114.i.i, %z4108.i.i
  store i64 %op4115.i.i, ptr inttoptr (i64 1947049853856 to ptr), align 32
  store i64 %op4115.i.i, ptr inttoptr (i64 1947049853864 to ptr), align 8
  %ld4121.i.i = load i8, ptr inttoptr (i64 1947049853704 to ptr), align 8
  %535 = and i8 %ld4121.i.i, 1
  %cmp4127.i.i = icmp eq i8 %535, 0
  br i1 %cmp4127.i.i, label %t_then4130.i.i, label %t_else4131.i.i

t_then4130.i.i:                                   ; preds = %t_end4083.i.i
  %ld4134.i.i = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %z4135.i.i = zext i32 %ld4134.i.i to i64
  br label %t_end4132.i.i

t_else4131.i.i:                                   ; preds = %t_end4083.i.i
  %ld4138.i.i = load i64, ptr inttoptr (i64 1947049853856 to ptr), align 32
  br label %t_end4132.i.i

t_end4132.i.i:                                    ; preds = %t_else4131.i.i, %t_then4130.i.i
  %cnd4139.i.i = phi i64 [ %z4135.i.i, %t_then4130.i.i ], [ %ld4138.i.i, %t_else4131.i.i ]
  store i64 %cnd4139.i.i, ptr inttoptr (i64 1947049853872 to ptr), align 16
  store i64 %cnd4139.i.i, ptr inttoptr (i64 1947049853880 to ptr), align 8
  %ld4145.i.i = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %536 = sub i32 0, %ld4145.i.i
  store i32 %536, ptr inttoptr (i64 1947049853888 to ptr), align 64
  store i32 %536, ptr inttoptr (i64 1947049853892 to ptr), align 4
  %ld4166.i.i = load i8, ptr inttoptr (i64 1947049853844 to ptr), align 4
  %537 = and i8 %ld4166.i.i, 1
  %cmp4172.i.i = icmp eq i8 %537, 0
  %.val2368 = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %.val2369 = load i32, ptr inttoptr (i64 1947049853888 to ptr), align 64
  %cnd4188.i.i.in = select i1 %cmp4172.i.i, i32 %.val2368, i32 %.val2369
  store i32 %cnd4188.i.i.in, ptr inttoptr (i64 1947049853896 to ptr), align 8
  store i32 %cnd4188.i.i.in, ptr inttoptr (i64 1947049853900 to ptr), align 4
  %ld4206.i.i = load i8, ptr inttoptr (i64 1947049853696 to ptr), align 256
  %538 = and i8 %ld4206.i.i, 1
  %cmp4212.i.i = icmp eq i8 %538, 0
  %.val2370 = load i32, ptr inttoptr (i64 1947049853896 to ptr), align 8
  %.val2371 = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %cnd4228.i.i.in = select i1 %cmp4212.i.i, i32 %.val2370, i32 %.val2371
  store i32 %cnd4228.i.i.in, ptr inttoptr (i64 1947049853904 to ptr), align 16
  store i32 %cnd4228.i.i.in, ptr inttoptr (i64 1947049853908 to ptr), align 4
  %ld4246.i.i = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %cmp4250.i.i = icmp eq i32 %ld4246.i.i, 0
  %t4253.i.i = zext i1 %cmp4250.i.i to i8
  store i8 %t4253.i.i, ptr inttoptr (i64 1947049853912 to ptr), align 8
  store i8 %t4253.i.i, ptr inttoptr (i64 1947049853913 to ptr), align 1
  %ld4269.i.i = load i32, ptr inttoptr (i64 1947049853836 to ptr), align 4
  %539 = lshr i32 %ld4269.i.i, 31
  %t4277.i.i = trunc nuw nsw i32 %539 to i8
  store i8 %t4277.i.i, ptr inttoptr (i64 1947049853914 to ptr), align 2
  store i8 %t4277.i.i, ptr inttoptr (i64 1947049853915 to ptr), align 1
  %ld4293.i.i = load i32, ptr inttoptr (i64 1947049853827 to ptr), align 1
  store i32 %ld4293.i.i, ptr inttoptr (i64 1947049853916 to ptr), align 4
  store i32 %ld4293.i.i, ptr inttoptr (i64 1947049853920 to ptr), align 32
  %ld4313.i.i = load i32, ptr inttoptr (i64 1947049853916 to ptr), align 4
  %t4320.i.i = trunc i32 %ld4313.i.i to i8
  store i8 %t4320.i.i, ptr inttoptr (i64 1947049853924 to ptr), align 4
  store i8 %t4320.i.i, ptr inttoptr (i64 1947049853925 to ptr), align 1
  %ld4336.i.i = load i32, ptr inttoptr (i64 1947049853916 to ptr), align 4
  %t4343.i.i = trunc i32 %ld4336.i.i to i16
  store i16 %t4343.i.i, ptr inttoptr (i64 1947049853926 to ptr), align 2
  store i16 %t4343.i.i, ptr inttoptr (i64 1947049853928 to ptr), align 8
  %ld4359.i.i = load i8, ptr inttoptr (i64 1947049853716 to ptr), align 4
  %540 = and i8 %ld4359.i.i, 1
  %cmp4365.i.i = icmp eq i8 %540, 0
  br i1 %cmp4365.i.i, label %t_then4368.i.i, label %t_else4369.i.i

t_then4368.i.i:                                   ; preds = %t_end4132.i.i
  %ld4372.i.i = load i8, ptr inttoptr (i64 1947049853924 to ptr), align 4
  %z4373.i.i = zext i8 %ld4372.i.i to i32
  br label %t_end4370.i.i

t_else4369.i.i:                                   ; preds = %t_end4132.i.i
  %ld4376.i.i = load i16, ptr inttoptr (i64 1947049853926 to ptr), align 2
  %z4377.i.i = zext i16 %ld4376.i.i to i32
  br label %t_end4370.i.i

t_end4370.i.i:                                    ; preds = %t_else4369.i.i, %t_then4368.i.i
  %cnd4381.i.i = phi i32 [ %z4373.i.i, %t_then4368.i.i ], [ %z4377.i.i, %t_else4369.i.i ]
  store i32 %cnd4381.i.i, ptr inttoptr (i64 1947049853930 to ptr), align 2
  store i32 %cnd4381.i.i, ptr inttoptr (i64 1947049853934 to ptr), align 2
  %ld4399.i.i = load i8, ptr inttoptr (i64 1947049853718 to ptr), align 2
  %541 = and i8 %ld4399.i.i, 1
  %cmp4405.i.i = icmp eq i8 %541, 0
  %.2301 = select i1 %cmp4405.i.i, ptr inttoptr (i64 1947049853930 to ptr), ptr inttoptr (i64 1947049853916 to ptr)
  %cnd4421.i.i.in = load i32, ptr %.2301, align 2
  store i32 %cnd4421.i.i.in, ptr inttoptr (i64 1947049853938 to ptr), align 2
  store i32 %cnd4421.i.i.in, ptr inttoptr (i64 1947049853942 to ptr), align 2
  %ld4439.i.i = load i32, ptr inttoptr (i64 1947049853938 to ptr), align 2
  store i32 %ld4439.i.i, ptr inttoptr (i64 1947049853946 to ptr), align 2
  store i32 %ld4439.i.i, ptr inttoptr (i64 1947049853950 to ptr), align 2
  %ld4459.i.i = load i32, ptr inttoptr (i64 1947049853827 to ptr), align 1
  store i32 %ld4459.i.i, ptr inttoptr (i64 1947049853954 to ptr), align 2
  store i32 %ld4459.i.i, ptr inttoptr (i64 1947049853958 to ptr), align 2
  %ld4479.i.i = load i32, ptr inttoptr (i64 1947049853827 to ptr), align 1
  store i32 %ld4479.i.i, ptr inttoptr (i64 1947049853962 to ptr), align 2
  store i32 %ld4479.i.i, ptr inttoptr (i64 1947049853966 to ptr), align 2
  %ld4499.i.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %542 = trunc i32 %ld4499.i.i to i8
  %t4506.i.i = and i8 %542, 31
  store i8 %t4506.i.i, ptr inttoptr (i64 1947049853970 to ptr), align 2
  store i8 %t4506.i.i, ptr inttoptr (i64 1947049853971 to ptr), align 1
  %ld4522.i.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %543 = trunc i32 %ld4522.i.i to i8
  %t4529.i.i = and i8 %543, 31
  store i8 %t4529.i.i, ptr inttoptr (i64 1947049853972 to ptr), align 4
  store i8 %t4529.i.i, ptr inttoptr (i64 1947049853973 to ptr), align 1
  %ld4545.i.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %544 = sub i32 0, %ld4545.i.i
  store i32 %544, ptr inttoptr (i64 1947049853974 to ptr), align 2
  store i32 %544, ptr inttoptr (i64 1947049853978 to ptr), align 2
  %ld4567.i.i = load i8, ptr inttoptr (i64 1947049853690 to ptr), align 2
  %545 = and i8 %ld4567.i.i, 1
  %cmp4573.i.i = icmp eq i8 %545, 0
  %.val2372 = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %.val2373 = load i32, ptr inttoptr (i64 1947049853974 to ptr), align 2
  %cnd4589.i.i.in = select i1 %cmp4573.i.i, i32 %.val2372, i32 %.val2373
  store i32 %cnd4589.i.i.in, ptr inttoptr (i64 1947049853982 to ptr), align 2
  store i32 %cnd4589.i.i.in, ptr inttoptr (i64 1947049853986 to ptr), align 2
  %ld4607.i.i = load i32, ptr inttoptr (i64 1947049853460 to ptr), align 4
  %546 = lshr i32 %ld4607.i.i, 15
  %547 = trunc i32 %546 to i8
  %t4615.i.i = and i8 %547, 31
  store i8 %t4615.i.i, ptr inttoptr (i64 1947049853990 to ptr), align 2
  store i8 %t4615.i.i, ptr inttoptr (i64 1947049853991 to ptr), align 1
  %ld4631.i.i = load i8, ptr inttoptr (i64 1947049853990 to ptr), align 2
  %548 = shl i8 %ld4631.i.i, 2
  %549 = and i8 %548, 124
  store i8 %549, ptr inttoptr (i64 1947049853992 to ptr), align 8
  store i8 %549, ptr inttoptr (i64 1947049853993 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1947049853995 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049853994 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1947049853999 to ptr), align 1
  %ld4670.i.i = load i8, ptr inttoptr (i64 1947049853432 to ptr), align 8
  %550 = and i8 %ld4670.i.i, 1
  %cmp4673.i.i.not = icmp eq i8 %550, 0
  br i1 %cmp4673.i.i.not, label %ifend4758.i.i, label %ifend4717.i.i

ifend4717.i.i:                                    ; preds = %t_end4370.i.i
  %ld4679.i.i = load i32, ptr inttoptr (i64 1947049854886 to ptr), align 2
  store i32 %ld4679.i.i, ptr inttoptr (i64 1947049853995 to ptr), align 1
  store i32 %ld4679.i.i, ptr inttoptr (i64 1947049854000 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1947049853994 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1947049853999 to ptr), align 1
  br label %ifend4758.i.i

ifend4758.i.i:                                    ; preds = %t_end4370.i.i, %ifend4717.i.i
  %ld4760.i.i = load i32, ptr inttoptr (i64 1947049853995 to ptr), align 1
  store i32 %ld4760.i.i, ptr inttoptr (i64 1947049854010 to ptr), align 2
  store i32 %ld4760.i.i, ptr inttoptr (i64 1947049854014 to ptr), align 2
  %ld4780.i.i = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %551 = lshr i32 %ld4780.i.i, 31
  %t4788.i.i = trunc nuw nsw i32 %551 to i8
  store i8 %t4788.i.i, ptr inttoptr (i64 1947049854018 to ptr), align 2
  store i8 %t4788.i.i, ptr inttoptr (i64 1947049854019 to ptr), align 1
  %ld4804.i.i = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %552 = lshr i32 %ld4804.i.i, 31
  %t4812.i.i = trunc nuw nsw i32 %552 to i8
  store i8 %t4812.i.i, ptr inttoptr (i64 1947049854020 to ptr), align 4
  store i8 %t4812.i.i, ptr inttoptr (i64 1947049854021 to ptr), align 1
  %ld4828.i.i = load i8, ptr inttoptr (i64 1947049854020 to ptr), align 4
  %553 = and i8 %ld4828.i.i, 1
  %cmp4834.i.i = icmp eq i8 %553, 0
  br i1 %cmp4834.i.i, label %t_end4839.i.i, label %t_else4838.i.i

t_else4838.i.i:                                   ; preds = %ifend4758.i.i
  %ld4841.i.i = load i32, ptr inttoptr (i64 1947049853252 to ptr), align 4
  br label %t_end4839.i.i

t_end4839.i.i:                                    ; preds = %ifend4758.i.i, %t_else4838.i.i
  %cnd4845.i.i = phi i32 [ %ld4841.i.i, %t_else4838.i.i ], [ 0, %ifend4758.i.i ]
  store i32 %cnd4845.i.i, ptr inttoptr (i64 1947049854022 to ptr), align 2
  store i32 %cnd4845.i.i, ptr inttoptr (i64 1947049854026 to ptr), align 2
  %ld4863.i.i = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %z4864.i.i = zext i32 %ld4863.i.i to i64
  %ld4867.i.i = load i32, ptr inttoptr (i64 1947049854022 to ptr), align 2
  %z4868.i.i = zext i32 %ld4867.i.i to i64
  %shl4870.i.i = shl nuw i64 %z4868.i.i, 32
  %op4871.i.i = or disjoint i64 %shl4870.i.i, %z4864.i.i
  store i64 %op4871.i.i, ptr inttoptr (i64 1947049854030 to ptr), align 2
  store i64 %op4871.i.i, ptr inttoptr (i64 1947049854038 to ptr), align 2
  %ld4877.i.i = load i8, ptr inttoptr (i64 1947049853706 to ptr), align 2
  %554 = and i8 %ld4877.i.i, 1
  %cmp4883.i.i = icmp eq i8 %554, 0
  br i1 %cmp4883.i.i, label %t_then4886.i.i, label %t_else4887.i.i

t_then4886.i.i:                                   ; preds = %t_end4839.i.i
  %ld4890.i.i = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %z4891.i.i = zext i32 %ld4890.i.i to i64
  br label %t_end4888.i.i

t_else4887.i.i:                                   ; preds = %t_end4839.i.i
  %ld4894.i.i = load i64, ptr inttoptr (i64 1947049854030 to ptr), align 2
  br label %t_end4888.i.i

t_end4888.i.i:                                    ; preds = %t_else4887.i.i, %t_then4886.i.i
  %cnd4895.i.i = phi i64 [ %z4891.i.i, %t_then4886.i.i ], [ %ld4894.i.i, %t_else4887.i.i ]
  store i64 %cnd4895.i.i, ptr inttoptr (i64 1947049854046 to ptr), align 2
  store i64 %cnd4895.i.i, ptr inttoptr (i64 1947049854054 to ptr), align 2
  %ld4901.i.i = load i64, ptr inttoptr (i64 1947049854046 to ptr), align 2
  %ld4903.i.i = load i64, ptr inttoptr (i64 1947049853872 to ptr), align 16
  %op4904.i.i = mul i64 %ld4903.i.i, %ld4901.i.i
  store i64 %op4904.i.i, ptr inttoptr (i64 1947049854062 to ptr), align 2
  store i64 %op4904.i.i, ptr inttoptr (i64 1947049854070 to ptr), align 2
  %ld4910.i.i = load i64, ptr inttoptr (i64 1947049854062 to ptr), align 2
  %t4913.i.i = trunc i64 %ld4910.i.i to i32
  store i32 %t4913.i.i, ptr inttoptr (i64 1947049854078 to ptr), align 2
  store i32 %t4913.i.i, ptr inttoptr (i64 1947049854082 to ptr), align 2
  %ld4929.i.i = load i64, ptr inttoptr (i64 1947049854062 to ptr), align 2
  %shr4930.i.i = lshr i64 %ld4929.i.i, 32
  %t4935.i.i = trunc nuw i64 %shr4930.i.i to i32
  store i32 %t4935.i.i, ptr inttoptr (i64 1947049854086 to ptr), align 2
  store i32 %t4935.i.i, ptr inttoptr (i64 1947049854090 to ptr), align 2
  %ld4951.i.i = load i8, ptr inttoptr (i64 1947049853708 to ptr), align 4
  %555 = and i8 %ld4951.i.i, 1
  %cmp4957.i.i = icmp eq i8 %555, 0
  %.val2374 = load i32, ptr inttoptr (i64 1947049854078 to ptr), align 2
  %.val2375 = load i32, ptr inttoptr (i64 1947049854086 to ptr), align 2
  %cnd4973.i.i.in = select i1 %cmp4957.i.i, i32 %.val2374, i32 %.val2375
  store i32 %cnd4973.i.i.in, ptr inttoptr (i64 1947049854094 to ptr), align 2
  store i32 %cnd4973.i.i.in, ptr inttoptr (i64 1947049854098 to ptr), align 2
  %ld4991.i.i = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %556 = sub i32 0, %ld4991.i.i
  store i32 %556, ptr inttoptr (i64 1947049854102 to ptr), align 2
  store i32 %556, ptr inttoptr (i64 1947049854106 to ptr), align 2
  %ld5013.i.i = load i8, ptr inttoptr (i64 1947049854018 to ptr), align 2
  %557 = and i8 %ld5013.i.i, 1
  %cmp5019.i.i = icmp eq i8 %557, 0
  %.val2376 = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %.val2377 = load i32, ptr inttoptr (i64 1947049854102 to ptr), align 2
  %cnd5035.i.i.in = select i1 %cmp5019.i.i, i32 %.val2376, i32 %.val2377
  store i32 %cnd5035.i.i.in, ptr inttoptr (i64 1947049854110 to ptr), align 2
  store i32 %cnd5035.i.i.in, ptr inttoptr (i64 1947049854114 to ptr), align 2
  %ld5053.i.i = load i8, ptr inttoptr (i64 1947049853696 to ptr), align 256
  %558 = and i8 %ld5053.i.i, 1
  %cmp5059.i.i = icmp eq i8 %558, 0
  %.val2378 = load i32, ptr inttoptr (i64 1947049854110 to ptr), align 2
  %.val2379 = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %cnd5075.i.i.in = select i1 %cmp5059.i.i, i32 %.val2378, i32 %.val2379
  store i32 %cnd5075.i.i.in, ptr inttoptr (i64 1947049854118 to ptr), align 2
  store i32 %cnd5075.i.i.in, ptr inttoptr (i64 1947049854122 to ptr), align 2
  %ld5093.i.i = load i32, ptr inttoptr (i64 1947049854118 to ptr), align 2
  %ld5099.i.i = load i32, ptr inttoptr (i64 1947049853904 to ptr), align 16
  %bz.i.i = icmp eq i32 %ld5099.i.i, 0
  %narrow2243 = call i32 @llvm.umax.i32(i32 %ld5099.i.i, i32 1)
  %559 = udiv i32 %ld5093.i.i, %narrow2243
  %narrow2244 = select i1 %bz.i.i, i32 0, i32 %559
  store i32 %narrow2244, ptr inttoptr (i64 1947049854126 to ptr), align 2
  store i32 %narrow2244, ptr inttoptr (i64 1947049854130 to ptr), align 2
  %ld5134.i.i = load i32, ptr inttoptr (i64 1947049854126 to ptr), align 2
  %560 = sub i32 0, %ld5134.i.i
  store i32 %560, ptr inttoptr (i64 1947049854134 to ptr), align 2
  store i32 %560, ptr inttoptr (i64 1947049854138 to ptr), align 2
  %ld5156.i.i = load i32, ptr inttoptr (i64 1947049854118 to ptr), align 2
  %ld5162.i.i = load i32, ptr inttoptr (i64 1947049853904 to ptr), align 16
  %bz5175.i.i = icmp eq i32 %ld5162.i.i, 0
  %narrow2245 = call i32 @llvm.umax.i32(i32 %ld5162.i.i, i32 1)
  %561 = urem i32 %ld5156.i.i, %narrow2245
  %rz.i.i.v = select i1 %bz5175.i.i, i32 %ld5156.i.i, i32 %561
  store i32 %rz.i.i.v, ptr inttoptr (i64 1947049854142 to ptr), align 2
  store i32 %rz.i.i.v, ptr inttoptr (i64 1947049854146 to ptr), align 2
  %ld5199.i.i = load i32, ptr inttoptr (i64 1947049854142 to ptr), align 2
  %562 = sub i32 0, %ld5199.i.i
  store i32 %562, ptr inttoptr (i64 1947049854150 to ptr), align 2
  store i32 %562, ptr inttoptr (i64 1947049854154 to ptr), align 2
  %ld5221.i.i = load i32, ptr inttoptr (i64 1947049854010 to ptr), align 2
  %563 = lshr i32 %ld5221.i.i, 31
  %t5229.i.i = trunc nuw nsw i32 %563 to i8
  store i8 %t5229.i.i, ptr inttoptr (i64 1947049854158 to ptr), align 2
  store i8 %t5229.i.i, ptr inttoptr (i64 1947049854159 to ptr), align 1
  %ld5245.i.i = load i8, ptr inttoptr (i64 1947049854158 to ptr), align 2
  %ld5249.i.i = load i8, ptr inttoptr (i64 1947049853710 to ptr), align 2
  %564 = and i8 %ld5245.i.i, 1
  %op5254.i.i2246 = and i8 %564, %ld5249.i.i
  store i8 %op5254.i.i2246, ptr inttoptr (i64 1947049854160 to ptr), align 16
  store i8 %op5254.i.i2246, ptr inttoptr (i64 1947049854161 to ptr), align 1
  %ld5273.i.i = load i8, ptr inttoptr (i64 1947049854160 to ptr), align 16
  %565 = and i8 %ld5273.i.i, 1
  %cmp5279.i.i = icmp eq i8 %565, 0
  %.val2380 = load i32, ptr inttoptr (i64 1947049854142 to ptr), align 2
  %.val2381 = load i32, ptr inttoptr (i64 1947049854150 to ptr), align 2
  %cnd5295.i.i.in = select i1 %cmp5279.i.i, i32 %.val2380, i32 %.val2381
  store i32 %cnd5295.i.i.in, ptr inttoptr (i64 1947049854162 to ptr), align 2
  store i32 %cnd5295.i.i.in, ptr inttoptr (i64 1947049854166 to ptr), align 2
  %ld5313.i.i = load i8, ptr inttoptr (i64 1947049853914 to ptr), align 2
  %ld5317.i.i = load i8, ptr inttoptr (i64 1947049854158 to ptr), align 2
  %566 = xor i8 %ld5317.i.i, %ld5313.i.i
  %op5322.i.i2247 = and i8 %566, 1
  store i8 %op5322.i.i2247, ptr inttoptr (i64 1947049854170 to ptr), align 2
  store i8 %op5322.i.i2247, ptr inttoptr (i64 1947049854171 to ptr), align 1
  %ld5341.i.i = load i8, ptr inttoptr (i64 1947049853710 to ptr), align 2
  %ld5345.i.i = load i8, ptr inttoptr (i64 1947049854170 to ptr), align 2
  %567 = and i8 %ld5341.i.i, 1
  %op5350.i.i2248 = and i8 %567, %ld5345.i.i
  store i8 %op5350.i.i2248, ptr inttoptr (i64 1947049854172 to ptr), align 4
  store i8 %op5350.i.i2248, ptr inttoptr (i64 1947049854173 to ptr), align 1
  %ld5369.i.i = load i8, ptr inttoptr (i64 1947049854172 to ptr), align 4
  %568 = and i8 %ld5369.i.i, 1
  %cmp5375.i.i = icmp eq i8 %568, 0
  %.val2382 = load i32, ptr inttoptr (i64 1947049854126 to ptr), align 2
  %.val2383 = load i32, ptr inttoptr (i64 1947049854134 to ptr), align 2
  %cnd5391.i.i.in = select i1 %cmp5375.i.i, i32 %.val2382, i32 %.val2383
  store i32 %cnd5391.i.i.in, ptr inttoptr (i64 1947049854174 to ptr), align 2
  store i32 %cnd5391.i.i.in, ptr inttoptr (i64 1947049854178 to ptr), align 2
  %ld5409.i.i = load i8, ptr inttoptr (i64 1947049853912 to ptr), align 8
  %569 = and i8 %ld5409.i.i, 1
  %cmp5415.i.i = icmp eq i8 %569, 0
  %cnd5431.i.i.in.in = select i1 %cmp5415.i.i, ptr inttoptr (i64 1947049854174 to ptr), ptr inttoptr (i64 1947049853244 to ptr)
  %cnd5431.i.i.in = load i32, ptr %cnd5431.i.i.in.in, align 2
  store i32 %cnd5431.i.i.in, ptr inttoptr (i64 1947049854182 to ptr), align 2
  store i32 %cnd5431.i.i.in, ptr inttoptr (i64 1947049854186 to ptr), align 2
  %ld5449.i.i = load i8, ptr inttoptr (i64 1947049853698 to ptr), align 2
  %570 = and i8 %ld5449.i.i, 1
  %cmp5455.i.i = icmp eq i8 %570, 0
  %.val2384 = load i32, ptr inttoptr (i64 1947049854182 to ptr), align 2
  %.val2385 = load i32, ptr inttoptr (i64 1947049854162 to ptr), align 2
  %cnd5471.i.i.in = select i1 %cmp5455.i.i, i32 %.val2384, i32 %.val2385
  store i32 %cnd5471.i.i.in, ptr inttoptr (i64 1947049854190 to ptr), align 2
  store i32 %cnd5471.i.i.in, ptr inttoptr (i64 1947049854194 to ptr), align 2
  %ld5489.i.i = load i8, ptr inttoptr (i64 1947049853700 to ptr), align 4
  %571 = and i8 %ld5489.i.i, 1
  %cmp5495.i.i = icmp eq i8 %571, 0
  %.val2386 = load i32, ptr inttoptr (i64 1947049854094 to ptr), align 2
  %.val2387 = load i32, ptr inttoptr (i64 1947049854190 to ptr), align 2
  %cnd5511.i.i.in = select i1 %cmp5495.i.i, i32 %.val2386, i32 %.val2387
  store i32 %cnd5511.i.i.in, ptr inttoptr (i64 1947049854198 to ptr), align 2
  store i32 %cnd5511.i.i.in, ptr inttoptr (i64 1947049854202 to ptr), align 2
  %ld5529.i.i = load i32, ptr inttoptr (i64 1947049853995 to ptr), align 1
  store i32 %ld5529.i.i, ptr inttoptr (i64 1947049854206 to ptr), align 2
  store i32 %ld5529.i.i, ptr inttoptr (i64 1947049854210 to ptr), align 2
  %ld5549.i.i = load i32, ptr inttoptr (i64 1947049854206 to ptr), align 2
  %ld5555.i.i = load i32, ptr inttoptr (i64 1947049853622 to ptr), align 2
  %add.narrowed2249 = add i32 %ld5555.i.i, %ld5549.i.i
  %add.narrowed.overflow2250 = icmp ult i32 %add.narrowed2249, %ld5549.i.i
  store i32 %add.narrowed2249, ptr inttoptr (i64 1947049854214 to ptr), align 2
  store i32 %add.narrowed2249, ptr inttoptr (i64 1947049854218 to ptr), align 2
  %t5598.i.i = zext i1 %add.narrowed.overflow2250 to i8
  store i8 %t5598.i.i, ptr inttoptr (i64 1947049855170 to ptr), align 2
  %ld5600.i.i = load i32, ptr inttoptr (i64 1947049853995 to ptr), align 1
  store i32 %ld5600.i.i, ptr inttoptr (i64 1947049854222 to ptr), align 2
  store i32 %ld5600.i.i, ptr inttoptr (i64 1947049854226 to ptr), align 2
  %ld5620.i.i = load i32, ptr inttoptr (i64 1947049854222 to ptr), align 2
  %ld5626.i.i = load i32, ptr inttoptr (i64 1947049853630 to ptr), align 2
  %add.narrowed2251 = add i32 %ld5626.i.i, %ld5620.i.i
  %add.narrowed.overflow2252 = icmp ult i32 %add.narrowed2251, %ld5620.i.i
  store i32 %add.narrowed2251, ptr inttoptr (i64 1947049854230 to ptr), align 2
  store i32 %add.narrowed2251, ptr inttoptr (i64 1947049854234 to ptr), align 2
  %t5669.i.i = zext i1 %add.narrowed.overflow2252 to i8
  store i8 %t5669.i.i, ptr inttoptr (i64 1947049855159 to ptr), align 1
  %ld5671.i.i = load i8, ptr inttoptr (i64 1947049853770 to ptr), align 2
  %572 = and i8 %ld5671.i.i, 1
  %cmp5677.i.i = icmp eq i8 %572, 0
  br i1 %cmp5677.i.i, label %t_end5682.i.i, label %t_else5681.i.i

t_else5681.i.i:                                   ; preds = %t_end4888.i.i
  %ld5684.i.i = load i32, ptr inttoptr (i64 1947049854230 to ptr), align 2
  br label %t_end5682.i.i

t_end5682.i.i:                                    ; preds = %t_end4888.i.i, %t_else5681.i.i
  %cnd5688.i.i = phi i32 [ %ld5684.i.i, %t_else5681.i.i ], [ 0, %t_end4888.i.i ]
  store i32 %cnd5688.i.i, ptr inttoptr (i64 1947049854238 to ptr), align 2
  store i32 %cnd5688.i.i, ptr inttoptr (i64 1947049854242 to ptr), align 2
  %ld5706.i.i = load i32, ptr inttoptr (i64 1947049854238 to ptr), align 2
  store i32 %ld5706.i.i, ptr inttoptr (i64 1947049854246 to ptr), align 2
  store i32 %ld5706.i.i, ptr inttoptr (i64 1947049854250 to ptr), align 2
  %ld5726.i.i = load i32, ptr inttoptr (i64 1947049853328 to ptr), align 16
  %ld5730.i.i = load i32, ptr inttoptr (i64 1947049854246 to ptr), align 2
  %cmp5735.i.i = icmp eq i32 %ld5726.i.i, %ld5730.i.i
  %t5738.i.i = zext i1 %cmp5735.i.i to i8
  store i8 %t5738.i.i, ptr inttoptr (i64 1947049854254 to ptr), align 2
  store i8 %t5738.i.i, ptr inttoptr (i64 1947049854255 to ptr), align 1
  %ld5754.i.i = load i32, ptr inttoptr (i64 1947049853946 to ptr), align 2
  %z5755.i.i = zext i32 %ld5754.i.i to i64
  %ld5758.i.i = load i8, ptr inttoptr (i64 1947049854254 to ptr), align 2
  %573 = and i8 %ld5758.i.i, 1
  %m5760.i.i = zext nneg i8 %573 to i64
  %shl5762.i.i = shl nuw nsw i64 %m5760.i.i, 32
  %op5766.i.i = or disjoint i64 %shl5762.i.i, %z5755.i.i
  store i64 %op5766.i.i, ptr inttoptr (i64 1947049854256 to ptr), align 16
  store i64 %op5766.i.i, ptr inttoptr (i64 1947049854264 to ptr), align 8
  %ld5780.i.i = load i64, ptr inttoptr (i64 1947049854256 to ptr), align 16
  %m5781.i.i = and i64 %ld5780.i.i, 8589934591
  store i64 %m5781.i.i, ptr inttoptr (i64 1947049854272 to ptr), align 64
  store i64 %m5781.i.i, ptr inttoptr (i64 1947049854280 to ptr), align 8
  %ld5794.i.i = load i64, ptr inttoptr (i64 1947049854272 to ptr), align 64
  %m5795.i.i = lshr i64 %ld5794.i.i, 31
  %574 = trunc i64 %m5795.i.i to i8
  %t5801.i.i = and i8 %574, 3
  store i8 %t5801.i.i, ptr inttoptr (i64 1947049854288 to ptr), align 16
  store i8 %t5801.i.i, ptr inttoptr (i64 1947049854289 to ptr), align 1
  %ld5817.i.i = load i8, ptr inttoptr (i64 1947049854288 to ptr), align 16
  %575 = and i8 %ld5817.i.i, 3
  %cmp5825.i.i = icmp eq i8 %575, 0
  %t5831.i.i = zext i1 %cmp5825.i.i to i8
  store i8 %t5831.i.i, ptr inttoptr (i64 1947049855173 to ptr), align 1
  %cmp5835.i.i = icmp eq i8 %575, 1
  %t5841.i.i = zext i1 %cmp5835.i.i to i8
  store i8 %t5841.i.i, ptr inttoptr (i64 1947049855174 to ptr), align 2
  %cmp5845.i.i = icmp eq i8 %575, 2
  %t5851.i.i = zext i1 %cmp5845.i.i to i8
  store i8 %t5851.i.i, ptr inttoptr (i64 1947049854290 to ptr), align 2
  store i8 %t5851.i.i, ptr inttoptr (i64 1947049854291 to ptr), align 1
  %cmp5860.i.i = icmp eq i8 %575, 3
  %t5866.i.i = zext i1 %cmp5860.i.i to i8
  store i8 %t5866.i.i, ptr inttoptr (i64 1947049854292 to ptr), align 4
  store i8 %t5866.i.i, ptr inttoptr (i64 1947049854293 to ptr), align 1
  %ld5873.i.i = load i64, ptr inttoptr (i64 1947049854272 to ptr), align 64
  %m5874.i.i = lshr i64 %ld5873.i.i, 29
  %576 = trunc i64 %m5874.i.i to i8
  %t5880.i.i = and i8 %576, 3
  store i8 %t5880.i.i, ptr inttoptr (i64 1947049854294 to ptr), align 2
  store i8 %t5880.i.i, ptr inttoptr (i64 1947049854295 to ptr), align 1
  %ld5896.i.i = load i64, ptr inttoptr (i64 1947049854272 to ptr), align 64
  %577 = trunc i64 %ld5896.i.i to i32
  %t5902.i.i = and i32 %577, 536870911
  store i32 %t5902.i.i, ptr inttoptr (i64 1947049854296 to ptr), align 8
  store i32 %t5902.i.i, ptr inttoptr (i64 1947049854300 to ptr), align 4
  %ld5918.i.i = load i32, ptr inttoptr (i64 1947049854246 to ptr), align 2
  %578 = trunc i32 %ld5918.i.i to i8
  %579 = lshr i8 %578, 3
  %t5926.i.i = and i8 %579, 1
  store i8 %t5926.i.i, ptr inttoptr (i64 1947049854304 to ptr), align 32
  store i8 %t5926.i.i, ptr inttoptr (i64 1947049854305 to ptr), align 1
  %ld5942.i.i = load i32, ptr inttoptr (i64 1947049853336 to ptr), align 8
  %ld5946.i.i = load i32, ptr inttoptr (i64 1947049854246 to ptr), align 2
  %cmp5951.i.i = icmp eq i32 %ld5942.i.i, %ld5946.i.i
  %t5954.i.i = zext i1 %cmp5951.i.i to i8
  store i8 %t5954.i.i, ptr inttoptr (i64 1947049854306 to ptr), align 2
  store i8 %t5954.i.i, ptr inttoptr (i64 1947049854307 to ptr), align 1
  %ld5970.i.i = load i32, ptr inttoptr (i64 1947049855146 to ptr), align 2
  %580 = lshr i32 %ld5970.i.i, 16
  %581 = trunc i32 %580 to i8
  %t5984.i.i = and i8 %581, 1
  store i8 %t5984.i.i, ptr inttoptr (i64 1947049854308 to ptr), align 4
  store i8 %t5984.i.i, ptr inttoptr (i64 1947049854309 to ptr), align 1
  %ld5993.i.i = load i8, ptr inttoptr (i64 1947049855146 to ptr), align 2
  %582 = and i8 %ld5993.i.i, 1
  store i8 %582, ptr inttoptr (i64 1947049854310 to ptr), align 2
  store i8 %582, ptr inttoptr (i64 1947049854311 to ptr), align 1
  %ld6013.i.i = load i16, ptr inttoptr (i64 1947049855146 to ptr), align 2
  %583 = lshr i16 %ld6013.i.i, 8
  %t6027.i.i = trunc nuw i16 %583 to i8
  store i8 %t6027.i.i, ptr inttoptr (i64 1947049854312 to ptr), align 8
  store i8 %t6027.i.i, ptr inttoptr (i64 1947049854313 to ptr), align 1
  %ld6036.i.i = load i8, ptr inttoptr (i64 1947049854312 to ptr), align 8
  %z6037.i.i = zext i8 %ld6036.i.i to i16
  %ld6040.i.i = load i8, ptr inttoptr (i64 1947049854310 to ptr), align 2
  %584 = and i8 %ld6040.i.i, 1
  %m6042.i.i = zext nneg i8 %584 to i16
  %shl6044.i.i = shl nuw nsw i16 %m6042.i.i, 8
  %op6048.i.i = or disjoint i16 %shl6044.i.i, %z6037.i.i
  store i16 %op6048.i.i, ptr inttoptr (i64 1947049854314 to ptr), align 2
  store i16 %op6048.i.i, ptr inttoptr (i64 1947049854316 to ptr), align 4
  %ld6067.i.i = load i8, ptr inttoptr (i64 1947049854306 to ptr), align 2
  %585 = and i8 %ld6067.i.i, 1
  %cmp6073.i.i = icmp eq i8 %585, 0
  br i1 %cmp6073.i.i, label %t_then6076.i.i, label %t_else6077.i.i

t_then6076.i.i:                                   ; preds = %t_end5682.i.i
  %ld6080.i.i = load i8, ptr inttoptr (i64 1947049854308 to ptr), align 4
  %586 = and i8 %ld6080.i.i, 1
  %m6082.i.i = zext nneg i8 %586 to i32
  br label %t_end6078.i.i

t_else6077.i.i:                                   ; preds = %t_end5682.i.i
  %ld6084.i.i = load i16, ptr inttoptr (i64 1947049854314 to ptr), align 2
  %587 = and i16 %ld6084.i.i, 511
  %m6086.i.i = zext nneg i16 %587 to i32
  br label %t_end6078.i.i

t_end6078.i.i:                                    ; preds = %t_else6077.i.i, %t_then6076.i.i
  %cnd6089.i.i = phi i32 [ %m6082.i.i, %t_then6076.i.i ], [ %m6086.i.i, %t_else6077.i.i ]
  store i32 %cnd6089.i.i, ptr inttoptr (i64 1947049854318 to ptr), align 2
  store i32 %cnd6089.i.i, ptr inttoptr (i64 1947049854322 to ptr), align 2
  %ld6107.i.i = load i32, ptr inttoptr (i64 1947049854318 to ptr), align 2
  store i32 %ld6107.i.i, ptr inttoptr (i64 1947049854326 to ptr), align 2
  store i32 %ld6107.i.i, ptr inttoptr (i64 1947049854330 to ptr), align 2
  %ld6127.i.i = load i32, ptr inttoptr (i64 1947049854246 to ptr), align 2
  %588 = trunc i32 %ld6127.i.i to i8
  %589 = lshr i8 %588, 2
  %t6135.i.i = and i8 %589, 1
  store i8 %t6135.i.i, ptr inttoptr (i64 1947049854334 to ptr), align 2
  store i8 %t6135.i.i, ptr inttoptr (i64 1947049854335 to ptr), align 1
  %ld6151.i.i = load i8, ptr inttoptr (i64 1947049854334 to ptr), align 2
  %590 = and i8 %ld6151.i.i, 1
  %cmp6157.i.i = icmp eq i8 %590, 0
  %.2303 = select i1 %cmp6157.i.i, ptr inttoptr (i64 1947049853414 to ptr), ptr inttoptr (i64 1947049853422 to ptr)
  %cnd6173.i.i.in = load i32, ptr %.2303, align 2
  store i32 %cnd6173.i.i.in, ptr inttoptr (i64 1947049854336 to ptr), align 128
  store i32 %cnd6173.i.i.in, ptr inttoptr (i64 1947049854340 to ptr), align 4
  %ld6191.i.i = load i8, ptr inttoptr (i64 1947049854304 to ptr), align 32
  %591 = and i8 %ld6191.i.i, 1
  %cmp6197.i.i = icmp eq i8 %591, 0
  %.val2388 = load i32, ptr inttoptr (i64 1947049854336 to ptr), align 128
  %.val2389 = load i32, ptr inttoptr (i64 1947049854326 to ptr), align 2
  %cnd6213.i.i.in = select i1 %cmp6197.i.i, i32 %.val2388, i32 %.val2389
  store i32 %cnd6213.i.i.in, ptr inttoptr (i64 1947049854344 to ptr), align 8
  store i32 %cnd6213.i.i.in, ptr inttoptr (i64 1947049854348 to ptr), align 4
  %ld6231.i.i = load i32, ptr inttoptr (i64 1947049854246 to ptr), align 2
  %ld6235.i.i = load i32, ptr inttoptr (i64 1947049853320 to ptr), align 8
  %cmp6238.i.i = icmp ult i32 %ld6231.i.i, %ld6235.i.i
  %t6241.i.i = zext i1 %cmp6238.i.i to i8
  store i8 %t6241.i.i, ptr inttoptr (i64 1947049854352 to ptr), align 16
  store i8 %t6241.i.i, ptr inttoptr (i64 1947049854353 to ptr), align 1
  %ld6257.i.i = load i8, ptr inttoptr (i64 1947049854352 to ptr), align 16
  %592 = and i8 %ld6257.i.i, 1
  %cmp6263.i.i = icmp eq i8 %592, 0
  br i1 %cmp6263.i.i, label %t_end6268.i.i, label %t_else6267.i.i

t_else6267.i.i:                                   ; preds = %t_end6078.i.i
  %ld6270.i.i = load i8, ptr inttoptr (i64 1947049853774 to ptr), align 2
  br label %t_end6268.i.i

t_end6268.i.i:                                    ; preds = %t_end6078.i.i, %t_else6267.i.i
  %cnd6274.i.i = phi i8 [ %ld6270.i.i, %t_else6267.i.i ], [ 0, %t_end6078.i.i ]
  store i8 %cnd6274.i.i, ptr inttoptr (i64 1947049854354 to ptr), align 2
  store i8 %cnd6274.i.i, ptr inttoptr (i64 1947049854355 to ptr), align 1
  %ld6292.i.i = load i8, ptr inttoptr (i64 1947049854354 to ptr), align 2
  %593 = lshr i8 %ld6292.i.i, 2
  %594 = and i8 %593, 1
  store i8 %594, ptr inttoptr (i64 1947049854356 to ptr), align 4
  store i8 %594, ptr inttoptr (i64 1947049854357 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1947049854369 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1947049854368 to ptr), align 32
  store i8 0, ptr inttoptr (i64 1947049854383 to ptr), align 1
  %ld6331.i.i = load i8, ptr inttoptr (i64 1947049854356 to ptr), align 4
  %595 = and i8 %ld6331.i.i, 1
  %cmp6334.i.i.not = icmp eq i8 %595, 0
  br i1 %cmp6334.i.i.not, label %ifend6419.i.i, label %ifend6378.i.i

ifend6378.i.i:                                    ; preds = %t_end6268.i.i
  %ld6340.i.i = load i32, ptr inttoptr (i64 1947049854866 to ptr), align 2
  store i32 %ld6340.i.i, ptr inttoptr (i64 1947049854369 to ptr), align 1
  store i32 %ld6340.i.i, ptr inttoptr (i64 1947049854384 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1947049854368 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1947049854383 to ptr), align 1
  br label %ifend6419.i.i

ifend6419.i.i:                                    ; preds = %t_end6268.i.i, %ifend6378.i.i
  %vid1441.i.i.0 = phi i32 [ %ld6340.i.i, %ifend6378.i.i ], [ 0, %t_end6268.i.i ]
  %component_id_id1441.i.i.0 = phi i64 [ 6, %ifend6378.i.i ], [ 0, %t_end6268.i.i ]
  %ld6421.i.i = load i8, ptr inttoptr (i64 1947049854354 to ptr), align 2
  %596 = and i8 %ld6421.i.i, 1
  store i8 %596, ptr inttoptr (i64 1947049854358 to ptr), align 2
  store i8 %596, ptr inttoptr (i64 1947049854359 to ptr), align 1
  %ld6449.i.i = load i8, ptr inttoptr (i64 1947049854358 to ptr), align 2
  %597 = and i8 %ld6449.i.i, 1
  %cmp6452.i.i.not = icmp eq i8 %597, 0
  br i1 %cmp6452.i.i.not, label %ifend6538.i.i, label %then6455.i.i

then6455.i.i:                                     ; preds = %ifend6419.i.i
  %ld6458.i.i = load i8, ptr inttoptr (i64 1947049854857 to ptr), align 1
  br i1 %cmp6334.i.i.not, label %ifend6497.i.i, label %rhs6470.i.i

rhs6470.i.i:                                      ; preds = %then6455.i.i
  %z6473.i.i = zext i32 %vid1441.i.i.0 to i64
  %z6476.i.i = zext i8 %ld6458.i.i to i64
  %cmp6480.i.i.not = icmp eq i64 %z6473.i.i, %z6476.i.i
  br i1 %cmp6480.i.i.not, label %ifend6497.i.i, label %then6486.i.i

then6486.i.i:                                     ; preds = %rhs6470.i.i
  store i64 %component_id_id1441.i.i.0, ptr inttoptr (i64 1946994016296 to ptr), align 8
  store i64 4, ptr inttoptr (i64 1946994016304 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1946994016312 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1946994016320 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1946994016328 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1946994016336 to ptr), align 16
  store i64 123, ptr inttoptr (i64 1946994016360 to ptr), align 8
  store i64 %z6473.i.i, ptr inttoptr (i64 1946994016344 to ptr), align 8
  store i64 %z6476.i.i, ptr inttoptr (i64 1946994016352 to ptr), align 32
  br label %ifend6497.i.i

ifend6497.i.i:                                    ; preds = %rhs6470.i.i, %then6455.i.i, %then6486.i.i
  %598 = zext i8 %ld6458.i.i to i32
  %t6510.i.i = or i32 %vid1441.i.i.0, %598
  store i32 %598, ptr inttoptr (i64 1947049854369 to ptr), align 1
  store i32 %598, ptr inttoptr (i64 1947049854374 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1947049854368 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1947049854373 to ptr), align 1
  br label %ifend6538.i.i

ifend6538.i.i:                                    ; preds = %ifend6419.i.i, %ifend6497.i.i
  %vid1441.i.i.1 = phi i32 [ %t6510.i.i, %ifend6497.i.i ], [ %vid1441.i.i.0, %ifend6419.i.i ]
  %component_id_id1441.i.i.1 = phi i64 [ 4, %ifend6497.i.i ], [ %component_id_id1441.i.i.0, %ifend6419.i.i ]
  %ld6540.i.i = load i8, ptr inttoptr (i64 1947049854354 to ptr), align 2
  %599 = lshr i8 %ld6540.i.i, 6
  %600 = and i8 %599, 1
  store i8 %600, ptr inttoptr (i64 1947049854360 to ptr), align 8
  store i8 %600, ptr inttoptr (i64 1947049854361 to ptr), align 1
  %ld6564.i.i = load i8, ptr inttoptr (i64 1947049854354 to ptr), align 2
  %601 = lshr i8 %ld6564.i.i, 5
  %602 = and i8 %601, 1
  store i8 %602, ptr inttoptr (i64 1947049854362 to ptr), align 2
  store i8 %602, ptr inttoptr (i64 1947049854363 to ptr), align 1
  %ld6588.i.i = load i8, ptr inttoptr (i64 1947049854354 to ptr), align 2
  %603 = lshr i8 %ld6588.i.i, 4
  %604 = and i8 %603, 1
  store i8 %604, ptr inttoptr (i64 1947049854364 to ptr), align 4
  store i8 %604, ptr inttoptr (i64 1947049854365 to ptr), align 1
  %ld6612.i.i = load i8, ptr inttoptr (i64 1947049854354 to ptr), align 2
  %605 = lshr i8 %ld6612.i.i, 1
  %606 = and i8 %605, 1
  store i8 %606, ptr inttoptr (i64 1947049854366 to ptr), align 2
  store i8 %606, ptr inttoptr (i64 1947049854367 to ptr), align 1
  %ld6641.i.i = load i8, ptr inttoptr (i64 1947049854366 to ptr), align 2
  %607 = and i8 %ld6641.i.i, 1
  %cmp6644.i.i.not = icmp eq i8 %607, 0
  br i1 %cmp6644.i.i.not, label %ifend6730.i.i, label %then6647.i.i

then6647.i.i:                                     ; preds = %ifend6538.i.i
  %ld6650.i.i = load i16, ptr inttoptr (i64 1947049854860 to ptr), align 4
  %t6657.i.i = zext i16 %ld6650.i.i to i32
  %cmp6659.i.i.not = icmp eq i64 %component_id_id1441.i.i.1, 0
  br i1 %cmp6659.i.i.not, label %ifend6689.i.i, label %rhs6662.i.i

rhs6662.i.i:                                      ; preds = %then6647.i.i
  %z6665.i.i = zext i32 %vid1441.i.i.1 to i64
  %z6668.i.i = zext i16 %ld6650.i.i to i64
  %cmp6672.i.i.not = icmp eq i64 %z6665.i.i, %z6668.i.i
  br i1 %cmp6672.i.i.not, label %ifend6689.i.i, label %then6678.i.i

then6678.i.i:                                     ; preds = %rhs6662.i.i
  store i64 %component_id_id1441.i.i.1, ptr inttoptr (i64 1946994016296 to ptr), align 8
  store i64 5, ptr inttoptr (i64 1946994016304 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1946994016312 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1946994016320 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1946994016328 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1946994016336 to ptr), align 16
  store i64 123, ptr inttoptr (i64 1946994016360 to ptr), align 8
  store i64 %z6665.i.i, ptr inttoptr (i64 1946994016344 to ptr), align 8
  store i64 %z6668.i.i, ptr inttoptr (i64 1946994016352 to ptr), align 32
  br label %ifend6689.i.i

ifend6689.i.i:                                    ; preds = %rhs6662.i.i, %then6647.i.i, %then6678.i.i
  store i32 %t6657.i.i, ptr inttoptr (i64 1947049854369 to ptr), align 1
  store i32 %t6657.i.i, ptr inttoptr (i64 1947049854379 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1947049854368 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1947049854378 to ptr), align 2
  br label %ifend6730.i.i

ifend6730.i.i:                                    ; preds = %ifend6538.i.i, %ifend6689.i.i
  %ld6732.i.i = load i32, ptr inttoptr (i64 1947049854369 to ptr), align 1
  store i32 %ld6732.i.i, ptr inttoptr (i64 1947049854398 to ptr), align 2
  store i32 %ld6732.i.i, ptr inttoptr (i64 1947049854402 to ptr), align 2
  %ld6752.i.i = load i32, ptr inttoptr (i64 1947049854398 to ptr), align 2
  %608 = lshr i32 %ld6752.i.i, 15
  %609 = trunc i32 %608 to i8
  %t6760.i.i = and i8 %609, 1
  store i8 %t6760.i.i, ptr inttoptr (i64 1947049854406 to ptr), align 2
  store i8 %t6760.i.i, ptr inttoptr (i64 1947049854407 to ptr), align 1
  %ld6776.i.i = load i8, ptr inttoptr (i64 1947049853722 to ptr), align 2
  %ld6780.i.i = load i8, ptr inttoptr (i64 1947049854406 to ptr), align 2
  %610 = and i8 %ld6776.i.i, 1
  %op6785.i.i2253 = and i8 %610, %ld6780.i.i
  store i8 %op6785.i.i2253, ptr inttoptr (i64 1947049854408 to ptr), align 8
  store i8 %op6785.i.i2253, ptr inttoptr (i64 1947049854409 to ptr), align 1
  %ld6804.i.i = load i8, ptr inttoptr (i64 1947049854408 to ptr), align 8
  %611 = and i8 %ld6804.i.i, 1
  %cmp6810.i.i = icmp eq i8 %611, 0
  br i1 %cmp6810.i.i, label %t_end6815.i.i, label %t_else6814.i.i

t_else6814.i.i:                                   ; preds = %ifend6730.i.i
  %ld6817.i.i = load i16, ptr inttoptr (i64 1947049853344 to ptr), align 32
  br label %t_end6815.i.i

t_end6815.i.i:                                    ; preds = %ifend6730.i.i, %t_else6814.i.i
  %cnd6821.i.i = phi i16 [ %ld6817.i.i, %t_else6814.i.i ], [ 0, %ifend6730.i.i ]
  store i16 %cnd6821.i.i, ptr inttoptr (i64 1947049854410 to ptr), align 2
  store i16 %cnd6821.i.i, ptr inttoptr (i64 1947049854412 to ptr), align 4
  %ld6839.i.i = load i32, ptr inttoptr (i64 1947049854398 to ptr), align 2
  %612 = trunc i32 %ld6839.i.i to i8
  %613 = lshr i8 %612, 7
  store i8 %613, ptr inttoptr (i64 1947049854414 to ptr), align 2
  store i8 %613, ptr inttoptr (i64 1947049854415 to ptr), align 1
  %ld6863.i.i = load i8, ptr inttoptr (i64 1947049854414 to ptr), align 2
  %ld6867.i.i = load i8, ptr inttoptr (i64 1947049853722 to ptr), align 2
  %614 = and i8 %ld6863.i.i, 1
  %op6872.i.i2254 = and i8 %614, %ld6867.i.i
  store i8 %op6872.i.i2254, ptr inttoptr (i64 1947049854416 to ptr), align 16
  store i8 %op6872.i.i2254, ptr inttoptr (i64 1947049854417 to ptr), align 1
  %ld6891.i.i = load i8, ptr inttoptr (i64 1947049854416 to ptr), align 16
  %615 = and i8 %ld6891.i.i, 1
  %cmp6897.i.i = icmp eq i8 %615, 0
  br i1 %cmp6897.i.i, label %t_end6902.i.i, label %t_else6901.i.i

t_else6901.i.i:                                   ; preds = %t_end6815.i.i
  %ld6904.i.i = load i24, ptr inttoptr (i64 1947049853348 to ptr), align 4
  %z6905.i.i = zext i24 %ld6904.i.i to i64
  br label %t_end6902.i.i

t_end6902.i.i:                                    ; preds = %t_end6815.i.i, %t_else6901.i.i
  %cnd6908.i.i = phi i64 [ %z6905.i.i, %t_else6901.i.i ], [ 0, %t_end6815.i.i ]
  %t6910.i.i = trunc nuw i64 %cnd6908.i.i to i24
  store i24 %t6910.i.i, ptr inttoptr (i64 1947049854418 to ptr), align 2
  store i24 %t6910.i.i, ptr inttoptr (i64 1947049854422 to ptr), align 2
  %ld6926.i.i = load i32, ptr inttoptr (i64 1947049854398 to ptr), align 2
  %t6933.i.i = trunc i32 %ld6926.i.i to i8
  store i8 %t6933.i.i, ptr inttoptr (i64 1947049854426 to ptr), align 2
  store i8 %t6933.i.i, ptr inttoptr (i64 1947049854427 to ptr), align 1
  %ld6949.i.i = load i8, ptr inttoptr (i64 1947049854426 to ptr), align 2
  %z6950.i.i = zext i8 %ld6949.i.i to i32
  %ld6953.i.i = load i24, ptr inttoptr (i64 1947049854418 to ptr), align 2
  %z6954.i.i = zext i24 %ld6953.i.i to i32
  %shl6957.i.i = shl nuw i32 %z6954.i.i, 8
  %op6961.i.i = or disjoint i32 %shl6957.i.i, %z6950.i.i
  store i32 %op6961.i.i, ptr inttoptr (i64 1947049854428 to ptr), align 4
  store i32 %op6961.i.i, ptr inttoptr (i64 1947049854432 to ptr), align 32
  %ld6980.i.i = load i32, ptr inttoptr (i64 1947049854398 to ptr), align 2
  %t6987.i.i = trunc i32 %ld6980.i.i to i16
  store i16 %t6987.i.i, ptr inttoptr (i64 1947049854436 to ptr), align 4
  store i16 %t6987.i.i, ptr inttoptr (i64 1947049854438 to ptr), align 2
  %ld7003.i.i = load i16, ptr inttoptr (i64 1947049854436 to ptr), align 4
  %z7004.i.i = zext i16 %ld7003.i.i to i32
  %ld7007.i.i = load i16, ptr inttoptr (i64 1947049854410 to ptr), align 2
  %z7008.i.i = zext i16 %ld7007.i.i to i32
  %shl7011.i.i = shl nuw i32 %z7008.i.i, 16
  %op7015.i.i = or disjoint i32 %shl7011.i.i, %z7004.i.i
  store i32 %op7015.i.i, ptr inttoptr (i64 1947049854440 to ptr), align 8
  store i32 %op7015.i.i, ptr inttoptr (i64 1947049854444 to ptr), align 4
  %ld7034.i.i = load i8, ptr inttoptr (i64 1947049853716 to ptr), align 4
  %616 = and i8 %ld7034.i.i, 1
  %cmp7040.i.i = icmp eq i8 %616, 0
  %.val2390 = load i32, ptr inttoptr (i64 1947049854428 to ptr), align 4
  %.val2391 = load i32, ptr inttoptr (i64 1947049854440 to ptr), align 8
  %cnd7056.i.i.in = select i1 %cmp7040.i.i, i32 %.val2390, i32 %.val2391
  store i32 %cnd7056.i.i.in, ptr inttoptr (i64 1947049854448 to ptr), align 16
  store i32 %cnd7056.i.i.in, ptr inttoptr (i64 1947049854452 to ptr), align 4
  %ld7074.i.i = load i8, ptr inttoptr (i64 1947049853718 to ptr), align 2
  %617 = and i8 %ld7074.i.i, 1
  %cmp7080.i.i = icmp eq i8 %617, 0
  %.val2392 = load i32, ptr inttoptr (i64 1947049854448 to ptr), align 16
  %.val2393 = load i32, ptr inttoptr (i64 1947049854398 to ptr), align 2
  %cnd7096.i.i.in = select i1 %cmp7080.i.i, i32 %.val2392, i32 %.val2393
  store i32 %cnd7096.i.i.in, ptr inttoptr (i64 1947049854456 to ptr), align 8
  store i32 %cnd7096.i.i.in, ptr inttoptr (i64 1947049854460 to ptr), align 4
  %ld7114.i.i = load i32, ptr inttoptr (i64 1947049854456 to ptr), align 8
  store i32 %ld7114.i.i, ptr inttoptr (i64 1947049854464 to ptr), align 512
  store i32 %ld7114.i.i, ptr inttoptr (i64 1947049854468 to ptr), align 4
  %ld7134.i.i = load i8, ptr inttoptr (i64 1947049854352 to ptr), align 16
  %618 = and i8 %ld7134.i.i, 1
  %cmp7140.i.i = icmp eq i8 %618, 0
  %cnd7156.i.i.in.in = select i1 %cmp7140.i.i, ptr inttoptr (i64 1947049854344 to ptr), ptr inttoptr (i64 1947049854464 to ptr)
  %cnd7156.i.i.in = load i32, ptr %cnd7156.i.i.in.in, align 8
  store i32 %cnd7156.i.i.in, ptr inttoptr (i64 1947049854472 to ptr), align 8
  store i32 %cnd7156.i.i.in, ptr inttoptr (i64 1947049854476 to ptr), align 4
  %ld7174.i.i = load i8, ptr inttoptr (i64 1947049853750 to ptr), align 2
  %619 = and i8 %ld7174.i.i, 1
  %cmp7180.i.i = icmp eq i8 %619, 0
  %cnd7196.i.i.in.in = select i1 %cmp7180.i.i, ptr inttoptr (i64 1947049854472 to ptr), ptr inttoptr (i64 1947049853288 to ptr)
  %cnd7196.i.i.in = load i32, ptr %cnd7196.i.i.in.in, align 8
  store i32 %cnd7196.i.i.in, ptr inttoptr (i64 1947049854480 to ptr), align 16
  store i32 %cnd7196.i.i.in, ptr inttoptr (i64 1947049854484 to ptr), align 4
  %ld7214.i.i = load i8, ptr inttoptr (i64 1947049853756 to ptr), align 4
  %620 = and i8 %ld7214.i.i, 1
  %cmp7220.i.i = icmp eq i8 %620, 0
  %cnd7236.i.i.in.in = select i1 %cmp7220.i.i, ptr inttoptr (i64 1947049854480 to ptr), ptr inttoptr (i64 1947049854198 to ptr)
  %cnd7236.i.i.in = load i32, ptr %cnd7236.i.i.in.in, align 2
  store i32 %cnd7236.i.i.in, ptr inttoptr (i64 1947049854488 to ptr), align 8
  store i32 %cnd7236.i.i.in, ptr inttoptr (i64 1947049854492 to ptr), align 4
  %ld7254.i.i = load i8, ptr inttoptr (i64 1947049853786 to ptr), align 2
  %621 = and i8 %ld7254.i.i, 1
  %cmp7260.i.i = icmp eq i8 %621, 0
  %cnd7276.i.i.in.in = select i1 %cmp7260.i.i, ptr inttoptr (i64 1947049854488 to ptr), ptr inttoptr (i64 1947049853792 to ptr)
  %cnd7276.i.i.in = load i32, ptr %cnd7276.i.i.in.in, align 8
  store i32 %cnd7276.i.i.in, ptr inttoptr (i64 1947049854496 to ptr), align 32
  store i32 %cnd7276.i.i.in, ptr inttoptr (i64 1947049854500 to ptr), align 4
  %ld7294.i.i = load i8, ptr inttoptr (i64 1947049854352 to ptr), align 16
  %622 = and i8 %ld7294.i.i, 1
  %cmp7300.i.i = icmp eq i8 %622, 0
  br i1 %cmp7300.i.i, label %t_end7305.i.i, label %t_else7304.i.i

t_else7304.i.i:                                   ; preds = %t_end6902.i.i
  %ld7307.i.i = load i32, ptr inttoptr (i64 1947049853946 to ptr), align 2
  br label %t_end7305.i.i

t_end7305.i.i:                                    ; preds = %t_end6902.i.i, %t_else7304.i.i
  %cnd7311.i.i = phi i32 [ %ld7307.i.i, %t_else7304.i.i ], [ 0, %t_end6902.i.i ]
  store i32 %cnd7311.i.i, ptr inttoptr (i64 1947049854504 to ptr), align 8
  store i32 %cnd7311.i.i, ptr inttoptr (i64 1947049854508 to ptr), align 4
  %ld7329.i.i = load i32, ptr inttoptr (i64 1947049853995 to ptr), align 1
  store i32 %ld7329.i.i, ptr inttoptr (i64 1947049854520 to ptr), align 8
  store i32 %ld7329.i.i, ptr inttoptr (i64 1947049854524 to ptr), align 4
  %ld7349.i.i = load i32, ptr inttoptr (i64 1947049854520 to ptr), align 8
  %ld7353.i.i = load i32, ptr inttoptr (i64 1947049853954 to ptr), align 2
  %cmp7356.i.i = icmp ult i32 %ld7349.i.i, %ld7353.i.i
  %t7359.i.i = zext i1 %cmp7356.i.i to i8
  store i8 %t7359.i.i, ptr inttoptr (i64 1947049854528 to ptr), align 64
  store i8 %t7359.i.i, ptr inttoptr (i64 1947049854529 to ptr), align 1
  %ld7375.i.i = load i32, ptr inttoptr (i64 1947049854520 to ptr), align 8
  %ld7379.i.i = load i32, ptr inttoptr (i64 1947049853954 to ptr), align 2
  %cmp7386.i.i = icmp slt i32 %ld7375.i.i, %ld7379.i.i
  %t7389.i.i = zext i1 %cmp7386.i.i to i8
  store i8 %t7389.i.i, ptr inttoptr (i64 1947049854530 to ptr), align 2
  store i8 %t7389.i.i, ptr inttoptr (i64 1947049854531 to ptr), align 1
  %ld7405.i.i = load i8, ptr inttoptr (i64 1947049853728 to ptr), align 32
  %623 = and i8 %ld7405.i.i, 1
  %cmp7411.i.i = icmp eq i8 %623, 0
  %.val2394 = load i8, ptr inttoptr (i64 1947049854530 to ptr), align 2
  %.val2395 = load i8, ptr inttoptr (i64 1947049854528 to ptr), align 64
  %cnd7427.i.i.in.in = select i1 %cmp7411.i.i, i8 %.val2394, i8 %.val2395
  %cnd7427.i.i.in = and i8 %cnd7427.i.i.in.in, 1
  store i8 %cnd7427.i.i.in, ptr inttoptr (i64 1947049854532 to ptr), align 4
  store i8 %cnd7427.i.i.in, ptr inttoptr (i64 1947049854533 to ptr), align 1
  %ld7445.i.i = load i32, ptr inttoptr (i64 1947049854520 to ptr), align 8
  %ld7449.i.i = load i32, ptr inttoptr (i64 1947049853954 to ptr), align 2
  %cmp7454.i.i = icmp eq i32 %ld7445.i.i, %ld7449.i.i
  %t7457.i.i = zext i1 %cmp7454.i.i to i8
  store i8 %t7457.i.i, ptr inttoptr (i64 1947049854534 to ptr), align 2
  store i8 %t7457.i.i, ptr inttoptr (i64 1947049854535 to ptr), align 1
  %ld7473.i.i = load i8, ptr inttoptr (i64 1947049853730 to ptr), align 2
  %624 = and i8 %ld7473.i.i, 1
  %cmp7479.i.i = icmp eq i8 %624, 0
  %.2474 = select i1 %cmp7479.i.i, i8 1, i8 3
  %.val2477 = load i8, ptr inttoptr (i64 1947049854534 to ptr), align 2
  %.val2478 = load i8, ptr inttoptr (i64 1947049854532 to ptr), align 4
  %ld7490.i.i = select i1 %cmp7479.i.i, i8 %.val2477, i8 %.val2478
  %625 = and i8 %ld7490.i.i, %.2474
  store i8 %625, ptr inttoptr (i64 1947049854536 to ptr), align 8
  store i8 %625, ptr inttoptr (i64 1947049854537 to ptr), align 1
  %ld7513.i.i = load i8, ptr inttoptr (i64 1947049853726 to ptr), align 2
  %ld7517.i.i = load i8, ptr inttoptr (i64 1947049854536 to ptr), align 8
  %626 = xor i8 %ld7517.i.i, %ld7513.i.i
  %op7522.i.i2255 = and i8 %626, 1
  store i8 %op7522.i.i2255, ptr inttoptr (i64 1947049854538 to ptr), align 2
  store i8 %op7522.i.i2255, ptr inttoptr (i64 1947049854539 to ptr), align 1
  %ld7541.i.i = load i8, ptr inttoptr (i64 1947049853778 to ptr), align 2
  %627 = and i8 %ld7541.i.i, 1
  %cmp7544.i.i.not = icmp eq i8 %627, 0
  br i1 %cmp7544.i.i.not, label %ifend7630.i.i, label %then7547.i.i

then7547.i.i:                                     ; preds = %t_end7305.i.i
  %ld7550.i.i = load i8, ptr inttoptr (i64 1947049854538 to ptr), align 2
  %628 = and i8 %ld7550.i.i, 1
  br i1 %cmp2924.i.i.not, label %ifend7589.i.i, label %rhs7562.i.i

rhs7562.i.i:                                      ; preds = %then7547.i.i
  %z7568.i.i = zext nneg i8 %628 to i64
  %cmp7572.i.i.not = icmp eq i64 %vid1613.i.i.0, %z7568.i.i
  br i1 %cmp7572.i.i.not, label %ifend7589.i.i, label %then7578.i.i

then7578.i.i:                                     ; preds = %rhs7562.i.i
  store i64 %component_id_id1613.i.i.0, ptr inttoptr (i64 1946994016296 to ptr), align 8
  store i64 140, ptr inttoptr (i64 1946994016304 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1946994016312 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1946994016320 to ptr), align 64
  store i64 %component_top_id_id1613.i.i.0, ptr inttoptr (i64 1946994016328 to ptr), align 8
  store i64 5934396218661075136, ptr inttoptr (i64 1946994016336 to ptr), align 16
  store i64 185, ptr inttoptr (i64 1946994016360 to ptr), align 8
  store i64 %vid1613.i.i.0, ptr inttoptr (i64 1946994016344 to ptr), align 8
  store i64 %z7568.i.i, ptr inttoptr (i64 1946994016352 to ptr), align 32
  br label %ifend7589.i.i

ifend7589.i.i:                                    ; preds = %rhs7562.i.i, %then7547.i.i, %then7578.i.i
  store i8 %628, ptr inttoptr (i64 1947049854541 to ptr), align 1
  store i8 %628, ptr inttoptr (i64 1947049854545 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1947049854540 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1947049854544 to ptr), align 16
  br label %ifend7630.i.i

ifend7630.i.i:                                    ; preds = %t_end7305.i.i, %ifend7589.i.i
  %ld7632.i.i = load i8, ptr inttoptr (i64 1947049854541 to ptr), align 1
  %629 = and i8 %ld7632.i.i, 3
  store i8 %629, ptr inttoptr (i64 1947049854546 to ptr), align 2
  store i8 %629, ptr inttoptr (i64 1947049854547 to ptr), align 1
  %ld7652.i.i = load i8, ptr inttoptr (i64 1947049854546 to ptr), align 2
  %630 = and i8 %ld7652.i.i, 1
  store i8 %630, ptr inttoptr (i64 1947049854548 to ptr), align 4
  store i8 %630, ptr inttoptr (i64 1947049854549 to ptr), align 1
  %631 = lshr i8 %ld7652.i.i, 1
  %632 = and i8 %631, 1
  store i8 %632, ptr inttoptr (i64 1947049854550 to ptr), align 2
  store i8 %632, ptr inttoptr (i64 1947049854551 to ptr), align 1
  %ld7702.i.i = load i8, ptr inttoptr (i64 1947049854548 to ptr), align 4
  %633 = and i8 %ld7702.i.i, 1
  %cmp7708.i.i = icmp eq i8 %633, 0
  %.2306 = select i1 %cmp7708.i.i, ptr inttoptr (i64 1947049853264 to ptr), ptr inttoptr (i64 1947049853622 to ptr)
  %cnd7724.i.i.in = load i32, ptr %.2306, align 2
  store i32 %cnd7724.i.i.in, ptr inttoptr (i64 1947049854552 to ptr), align 8
  store i32 %cnd7724.i.i.in, ptr inttoptr (i64 1947049854556 to ptr), align 4
  %ld7742.i.i = load i32, ptr inttoptr (i64 1947049854552 to ptr), align 8
  %ld7748.i.i = load i32, ptr inttoptr (i64 1947049853272 to ptr), align 8
  %add.narrowed2256 = add i32 %ld7748.i.i, %ld7742.i.i
  %add.narrowed.overflow2257 = icmp ult i32 %add.narrowed2256, %ld7742.i.i
  store i32 %add.narrowed2256, ptr inttoptr (i64 1947049854560 to ptr), align 32
  store i32 %add.narrowed2256, ptr inttoptr (i64 1947049854564 to ptr), align 4
  %t7791.i.i = zext i1 %add.narrowed.overflow2257 to i8
  store i8 %t7791.i.i, ptr inttoptr (i64 1947049855169 to ptr), align 1
  %ld7793.i.i = load i8, ptr inttoptr (i64 1947049854550 to ptr), align 2
  %634 = and i8 %ld7793.i.i, 1
  %cmp7799.i.i = icmp eq i8 %634, 0
  %cnd7815.i.i.in.in = select i1 %cmp7799.i.i, ptr inttoptr (i64 1947049854560 to ptr), ptr inttoptr (i64 1947049854214 to ptr)
  %cnd7815.i.i.in = load i32, ptr %cnd7815.i.i.in.in, align 2
  store i32 %cnd7815.i.i.in, ptr inttoptr (i64 1947049854568 to ptr), align 8
  store i32 %cnd7815.i.i.in, ptr inttoptr (i64 1947049854572 to ptr), align 4
  %ld7833.i.i = load i32, ptr inttoptr (i64 1947049853995 to ptr), align 1
  store i32 %ld7833.i.i, ptr inttoptr (i64 1947049854576 to ptr), align 16
  store i32 %ld7833.i.i, ptr inttoptr (i64 1947049854580 to ptr), align 4
  %ld7853.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld7858.i.i = load i8, ptr inttoptr (i64 1947049853662 to ptr), align 2
  %635 = and i8 %ld7858.i.i, 31
  %m7860.i.i = zext nneg i8 %635 to i32
  %asr.i.i = ashr i32 %ld7853.i.i, %m7860.i.i
  store i32 %asr.i.i, ptr inttoptr (i64 1947049854584 to ptr), align 8
  store i32 %asr.i.i, ptr inttoptr (i64 1947049854588 to ptr), align 4
  %ld7882.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld7886.i.i = load i8, ptr inttoptr (i64 1947049853662 to ptr), align 2
  %636 = and i8 %ld7886.i.i, 31
  %m7888.i.i = zext nneg i8 %636 to i32
  %shr7892.i.i = lshr i32 %ld7882.i.i, %m7888.i.i
  store i32 %shr7892.i.i, ptr inttoptr (i64 1947049854592 to ptr), align 128
  store i32 %shr7892.i.i, ptr inttoptr (i64 1947049854596 to ptr), align 4
  %ld7911.i.i = load i8, ptr inttoptr (i64 1947049853690 to ptr), align 2
  %637 = and i8 %ld7911.i.i, 1
  %cmp7917.i.i = icmp eq i8 %637, 0
  %.val2396 = load i32, ptr inttoptr (i64 1947049854592 to ptr), align 128
  %.val2397 = load i32, ptr inttoptr (i64 1947049854584 to ptr), align 8
  %cnd7933.i.i.in = select i1 %cmp7917.i.i, i32 %.val2396, i32 %.val2397
  store i32 %cnd7933.i.i.in, ptr inttoptr (i64 1947049854600 to ptr), align 8
  store i32 %cnd7933.i.i.in, ptr inttoptr (i64 1947049854604 to ptr), align 4
  %ld7951.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld7955.i.i = load i8, ptr inttoptr (i64 1947049853662 to ptr), align 2
  %638 = and i8 %ld7955.i.i, 31
  %m7957.i.i = zext nneg i8 %638 to i32
  %shl7961.i.i = shl i32 %ld7951.i.i, %m7957.i.i
  store i32 %shl7961.i.i, ptr inttoptr (i64 1947049854608 to ptr), align 16
  store i32 %shl7961.i.i, ptr inttoptr (i64 1947049854612 to ptr), align 4
  %ld7980.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld7984.i.i = load i32, ptr inttoptr (i64 1947049853654 to ptr), align 2
  %op7989.i.i2258 = and i32 %ld7984.i.i, %ld7980.i.i
  store i32 %op7989.i.i2258, ptr inttoptr (i64 1947049854616 to ptr), align 8
  store i32 %op7989.i.i2258, ptr inttoptr (i64 1947049854620 to ptr), align 4
  %ld8008.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8012.i.i = load i32, ptr inttoptr (i64 1947049853654 to ptr), align 2
  %op8017.i.i2259 = or i32 %ld8012.i.i, %ld8008.i.i
  store i32 %op8017.i.i2259, ptr inttoptr (i64 1947049854624 to ptr), align 32
  store i32 %op8017.i.i2259, ptr inttoptr (i64 1947049854628 to ptr), align 4
  %ld8036.i.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %639 = and i8 %ld8036.i.i, 1
  %cmp8042.i.i = icmp eq i8 %639, 0
  %.val2398 = load i32, ptr inttoptr (i64 1947049854624 to ptr), align 32
  %.val2399 = load i32, ptr inttoptr (i64 1947049854616 to ptr), align 8
  %cnd8058.i.i.in = select i1 %cmp8042.i.i, i32 %.val2398, i32 %.val2399
  store i32 %cnd8058.i.i.in, ptr inttoptr (i64 1947049854632 to ptr), align 8
  store i32 %cnd8058.i.i.in, ptr inttoptr (i64 1947049854636 to ptr), align 4
  %ld8076.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8080.i.i = load i32, ptr inttoptr (i64 1947049853654 to ptr), align 2
  %op8085.i.i2260 = xor i32 %ld8080.i.i, %ld8076.i.i
  store i32 %op8085.i.i2260, ptr inttoptr (i64 1947049854640 to ptr), align 16
  store i32 %op8085.i.i2260, ptr inttoptr (i64 1947049854644 to ptr), align 4
  %ld8104.i.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %640 = and i8 %ld8104.i.i, 1
  %cmp8110.i.i = icmp eq i8 %640, 0
  %.val2400 = load i32, ptr inttoptr (i64 1947049854640 to ptr), align 16
  %.val2401 = load i32, ptr inttoptr (i64 1947049854600 to ptr), align 8
  %cnd8126.i.i.in = select i1 %cmp8110.i.i, i32 %.val2400, i32 %.val2401
  store i32 %cnd8126.i.i.in, ptr inttoptr (i64 1947049854648 to ptr), align 8
  store i32 %cnd8126.i.i.in, ptr inttoptr (i64 1947049854652 to ptr), align 4
  %ld8144.i.i = load i8, ptr inttoptr (i64 1947049853736 to ptr), align 8
  %641 = and i8 %ld8144.i.i, 1
  %cmp8150.i.i = icmp eq i8 %641, 0
  %.val2402 = load i32, ptr inttoptr (i64 1947049854648 to ptr), align 8
  %.val2403 = load i32, ptr inttoptr (i64 1947049854632 to ptr), align 8
  %cnd8166.i.i.in = select i1 %cmp8150.i.i, i32 %.val2402, i32 %.val2403
  store i32 %cnd8166.i.i.in, ptr inttoptr (i64 1947049854656 to ptr), align 64
  store i32 %cnd8166.i.i.in, ptr inttoptr (i64 1947049854660 to ptr), align 4
  %ld8184.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8188.i.i = load i32, ptr inttoptr (i64 1947049853654 to ptr), align 2
  %cmp8191.i.i = icmp ult i32 %ld8184.i.i, %ld8188.i.i
  %t8194.i.i = zext i1 %cmp8191.i.i to i8
  store i8 %t8194.i.i, ptr inttoptr (i64 1947049854664 to ptr), align 8
  store i8 %t8194.i.i, ptr inttoptr (i64 1947049854665 to ptr), align 1
  %ld8210.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8214.i.i = load i32, ptr inttoptr (i64 1947049853654 to ptr), align 2
  %cmp8223.i.i = icmp slt i32 %ld8210.i.i, %ld8214.i.i
  %t8226.i.i = zext i1 %cmp8223.i.i to i8
  store i8 %t8226.i.i, ptr inttoptr (i64 1947049854666 to ptr), align 2
  store i8 %t8226.i.i, ptr inttoptr (i64 1947049854667 to ptr), align 1
  %ld8242.i.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %642 = and i8 %ld8242.i.i, 1
  %cmp8248.i.i = icmp eq i8 %642, 0
  %.val2404 = load i8, ptr inttoptr (i64 1947049854666 to ptr), align 2
  %.val2405 = load i8, ptr inttoptr (i64 1947049854664 to ptr), align 8
  %cnd8264.i.i.in.in = select i1 %cmp8248.i.i, i8 %.val2404, i8 %.val2405
  %cnd8264.i.i.in = and i8 %cnd8264.i.i.in.in, 1
  %t8266.i.i = zext nneg i8 %cnd8264.i.i.in to i32
  store i32 %t8266.i.i, ptr inttoptr (i64 1947049854668 to ptr), align 4
  store i32 %t8266.i.i, ptr inttoptr (i64 1947049854672 to ptr), align 16
  %ld8282.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8288.i.i = load i32, ptr inttoptr (i64 1947049853654 to ptr), align 2
  %add.narrowed2261 = add i32 %ld8288.i.i, %ld8282.i.i
  %add.narrowed.overflow2262 = icmp ult i32 %add.narrowed2261, %ld8282.i.i
  store i32 %add.narrowed2261, ptr inttoptr (i64 1947049854676 to ptr), align 4
  store i32 %add.narrowed2261, ptr inttoptr (i64 1947049854680 to ptr), align 8
  %t8331.i.i = zext i1 %add.narrowed.overflow2262 to i8
  store i8 %t8331.i.i, ptr inttoptr (i64 1947049855156 to ptr), align 4
  %ld8333.i.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %643 = and i8 %ld8333.i.i, 1
  %cmp8339.i.i = icmp eq i8 %643, 0
  %.val2406 = load i32, ptr inttoptr (i64 1947049854676 to ptr), align 4
  %.val2407 = load i32, ptr inttoptr (i64 1947049854608 to ptr), align 16
  %cnd8355.i.i.in = select i1 %cmp8339.i.i, i32 %.val2406, i32 %.val2407
  store i32 %cnd8355.i.i.in, ptr inttoptr (i64 1947049854684 to ptr), align 4
  store i32 %cnd8355.i.i.in, ptr inttoptr (i64 1947049854688 to ptr), align 32
  %ld8373.i.i = load i8, ptr inttoptr (i64 1947049853736 to ptr), align 8
  %644 = and i8 %ld8373.i.i, 1
  %cmp8379.i.i = icmp eq i8 %644, 0
  %.val2408 = load i32, ptr inttoptr (i64 1947049854684 to ptr), align 4
  %.val2409 = load i32, ptr inttoptr (i64 1947049854668 to ptr), align 4
  %cnd8395.i.i.in = select i1 %cmp8379.i.i, i32 %.val2408, i32 %.val2409
  store i32 %cnd8395.i.i.in, ptr inttoptr (i64 1947049854692 to ptr), align 4
  store i32 %cnd8395.i.i.in, ptr inttoptr (i64 1947049854696 to ptr), align 8
  %ld8413.i.i = load i8, ptr inttoptr (i64 1947049853738 to ptr), align 2
  %645 = and i8 %ld8413.i.i, 1
  %cmp8419.i.i = icmp eq i8 %645, 0
  %.val2410 = load i32, ptr inttoptr (i64 1947049854692 to ptr), align 4
  %.val2411 = load i32, ptr inttoptr (i64 1947049854656 to ptr), align 64
  %cnd8435.i.i.in = select i1 %cmp8419.i.i, i32 %.val2410, i32 %.val2411
  store i32 %cnd8435.i.i.in, ptr inttoptr (i64 1947049854700 to ptr), align 4
  store i32 %cnd8435.i.i.in, ptr inttoptr (i64 1947049854704 to ptr), align 16
  %ld8453.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8457.i.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %op8462.i.i2263 = and i32 %ld8457.i.i, %ld8453.i.i
  store i32 %op8462.i.i2263, ptr inttoptr (i64 1947049854708 to ptr), align 4
  store i32 %op8462.i.i2263, ptr inttoptr (i64 1947049854712 to ptr), align 8
  %ld8481.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8485.i.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %op8490.i.i2264 = or i32 %ld8485.i.i, %ld8481.i.i
  store i32 %op8490.i.i2264, ptr inttoptr (i64 1947049854716 to ptr), align 4
  store i32 %op8490.i.i2264, ptr inttoptr (i64 1947049854720 to ptr), align 256
  %ld8509.i.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %646 = and i8 %ld8509.i.i, 1
  %cmp8515.i.i = icmp eq i8 %646, 0
  %.val2412 = load i32, ptr inttoptr (i64 1947049854716 to ptr), align 4
  %.val2413 = load i32, ptr inttoptr (i64 1947049854708 to ptr), align 4
  %cnd8531.i.i.in = select i1 %cmp8515.i.i, i32 %.val2412, i32 %.val2413
  store i32 %cnd8531.i.i.in, ptr inttoptr (i64 1947049854724 to ptr), align 4
  store i32 %cnd8531.i.i.in, ptr inttoptr (i64 1947049854728 to ptr), align 8
  %ld8549.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8554.i.i = load i8, ptr inttoptr (i64 1947049853970 to ptr), align 2
  %647 = and i8 %ld8554.i.i, 31
  %m8556.i.i = zext nneg i8 %647 to i32
  %asr8562.i.i = ashr i32 %ld8549.i.i, %m8556.i.i
  store i32 %asr8562.i.i, ptr inttoptr (i64 1947049854732 to ptr), align 4
  store i32 %asr8562.i.i, ptr inttoptr (i64 1947049854736 to ptr), align 16
  %ld8581.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8585.i.i = load i8, ptr inttoptr (i64 1947049853970 to ptr), align 2
  %648 = and i8 %ld8585.i.i, 31
  %m8587.i.i = zext nneg i8 %648 to i32
  %shr8591.i.i = lshr i32 %ld8581.i.i, %m8587.i.i
  store i32 %shr8591.i.i, ptr inttoptr (i64 1947049854740 to ptr), align 4
  store i32 %shr8591.i.i, ptr inttoptr (i64 1947049854744 to ptr), align 8
  %ld8610.i.i = load i8, ptr inttoptr (i64 1947049853690 to ptr), align 2
  %649 = and i8 %ld8610.i.i, 1
  %cmp8616.i.i = icmp eq i8 %649, 0
  %.val2414 = load i32, ptr inttoptr (i64 1947049854740 to ptr), align 4
  %.val2415 = load i32, ptr inttoptr (i64 1947049854732 to ptr), align 4
  %cnd8632.i.i.in = select i1 %cmp8616.i.i, i32 %.val2414, i32 %.val2415
  store i32 %cnd8632.i.i.in, ptr inttoptr (i64 1947049854748 to ptr), align 4
  store i32 %cnd8632.i.i.in, ptr inttoptr (i64 1947049854752 to ptr), align 32
  %ld8650.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8654.i.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %op8659.i.i2265 = xor i32 %ld8654.i.i, %ld8650.i.i
  store i32 %op8659.i.i2265, ptr inttoptr (i64 1947049854756 to ptr), align 4
  store i32 %op8659.i.i2265, ptr inttoptr (i64 1947049854760 to ptr), align 8
  %ld8678.i.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %650 = and i8 %ld8678.i.i, 1
  %cmp8684.i.i = icmp eq i8 %650, 0
  %.val2416 = load i32, ptr inttoptr (i64 1947049854756 to ptr), align 4
  %.val2417 = load i32, ptr inttoptr (i64 1947049854748 to ptr), align 4
  %cnd8700.i.i.in = select i1 %cmp8684.i.i, i32 %.val2416, i32 %.val2417
  store i32 %cnd8700.i.i.in, ptr inttoptr (i64 1947049854764 to ptr), align 4
  store i32 %cnd8700.i.i.in, ptr inttoptr (i64 1947049854768 to ptr), align 16
  %ld8718.i.i = load i8, ptr inttoptr (i64 1947049853736 to ptr), align 8
  %651 = and i8 %ld8718.i.i, 1
  %cmp8724.i.i = icmp eq i8 %651, 0
  %.val2418 = load i32, ptr inttoptr (i64 1947049854764 to ptr), align 4
  %.val2419 = load i32, ptr inttoptr (i64 1947049854724 to ptr), align 4
  %cnd8740.i.i.in = select i1 %cmp8724.i.i, i32 %.val2418, i32 %.val2419
  store i32 %cnd8740.i.i.in, ptr inttoptr (i64 1947049854772 to ptr), align 4
  store i32 %cnd8740.i.i.in, ptr inttoptr (i64 1947049854776 to ptr), align 8
  %ld8758.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8762.i.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %cmp8765.i.i = icmp ult i32 %ld8758.i.i, %ld8762.i.i
  %t8768.i.i = zext i1 %cmp8765.i.i to i8
  store i8 %t8768.i.i, ptr inttoptr (i64 1947049854780 to ptr), align 4
  store i8 %t8768.i.i, ptr inttoptr (i64 1947049854781 to ptr), align 1
  %ld8784.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8788.i.i = load i32, ptr inttoptr (i64 1947049853962 to ptr), align 2
  %cmp8797.i.i = icmp slt i32 %ld8784.i.i, %ld8788.i.i
  %t8800.i.i = zext i1 %cmp8797.i.i to i8
  store i8 %t8800.i.i, ptr inttoptr (i64 1947049854782 to ptr), align 2
  store i8 %t8800.i.i, ptr inttoptr (i64 1947049854783 to ptr), align 1
  %ld8816.i.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %652 = and i8 %ld8816.i.i, 1
  %cmp8822.i.i = icmp eq i8 %652, 0
  %.val2420 = load i8, ptr inttoptr (i64 1947049854782 to ptr), align 2
  %.val2421 = load i8, ptr inttoptr (i64 1947049854780 to ptr), align 4
  %cnd8838.i.i.in.in = select i1 %cmp8822.i.i, i8 %.val2420, i8 %.val2421
  %cnd8838.i.i.in = and i8 %cnd8838.i.i.in.in, 1
  %t8840.i.i = zext nneg i8 %cnd8838.i.i.in to i32
  store i32 %t8840.i.i, ptr inttoptr (i64 1947049854784 to ptr), align 64
  store i32 %t8840.i.i, ptr inttoptr (i64 1947049854788 to ptr), align 4
  %ld8856.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8860.i.i = load i8, ptr inttoptr (i64 1947049853972 to ptr), align 4
  %653 = and i8 %ld8860.i.i, 31
  %m8862.i.i = zext nneg i8 %653 to i32
  %shl8866.i.i = shl i32 %ld8856.i.i, %m8862.i.i
  store i32 %shl8866.i.i, ptr inttoptr (i64 1947049854792 to ptr), align 8
  store i32 %shl8866.i.i, ptr inttoptr (i64 1947049854796 to ptr), align 4
  %ld8885.i.i = load i32, ptr inttoptr (i64 1947049854576 to ptr), align 16
  %ld8891.i.i = load i32, ptr inttoptr (i64 1947049853982 to ptr), align 2
  %add.narrowed2266 = add i32 %ld8891.i.i, %ld8885.i.i
  %add.narrowed.overflow2267 = icmp ult i32 %add.narrowed2266, %ld8885.i.i
  store i32 %add.narrowed2266, ptr inttoptr (i64 1947049854800 to ptr), align 16
  store i32 %add.narrowed2266, ptr inttoptr (i64 1947049854804 to ptr), align 4
  %t8934.i.i = zext i1 %add.narrowed.overflow2267 to i8
  store i8 %t8934.i.i, ptr inttoptr (i64 1947049855155 to ptr), align 1
  %ld8936.i.i = load i8, ptr inttoptr (i64 1947049853734 to ptr), align 2
  %654 = and i8 %ld8936.i.i, 1
  %cmp8942.i.i = icmp eq i8 %654, 0
  %.val2422 = load i32, ptr inttoptr (i64 1947049854800 to ptr), align 16
  %.val2423 = load i32, ptr inttoptr (i64 1947049854792 to ptr), align 8
  %cnd8958.i.i.in = select i1 %cmp8942.i.i, i32 %.val2422, i32 %.val2423
  store i32 %cnd8958.i.i.in, ptr inttoptr (i64 1947049854808 to ptr), align 8
  store i32 %cnd8958.i.i.in, ptr inttoptr (i64 1947049854812 to ptr), align 4
  %ld8976.i.i = load i8, ptr inttoptr (i64 1947049853736 to ptr), align 8
  %655 = and i8 %ld8976.i.i, 1
  %cmp8982.i.i = icmp eq i8 %655, 0
  %.val2424 = load i32, ptr inttoptr (i64 1947049854808 to ptr), align 8
  %.val2425 = load i32, ptr inttoptr (i64 1947049854784 to ptr), align 64
  %cnd8998.i.i.in = select i1 %cmp8982.i.i, i32 %.val2424, i32 %.val2425
  store i32 %cnd8998.i.i.in, ptr inttoptr (i64 1947049854816 to ptr), align 32
  store i32 %cnd8998.i.i.in, ptr inttoptr (i64 1947049854820 to ptr), align 4
  %ld9016.i.i = load i8, ptr inttoptr (i64 1947049853738 to ptr), align 2
  %656 = and i8 %ld9016.i.i, 1
  %cmp9022.i.i = icmp eq i8 %656, 0
  %.val2426 = load i32, ptr inttoptr (i64 1947049854816 to ptr), align 32
  %.val2427 = load i32, ptr inttoptr (i64 1947049854772 to ptr), align 4
  %cnd9038.i.i.in = select i1 %cmp9022.i.i, i32 %.val2426, i32 %.val2427
  store i32 %cnd9038.i.i.in, ptr inttoptr (i64 1947049854824 to ptr), align 8
  store i32 %cnd9038.i.i.in, ptr inttoptr (i64 1947049854828 to ptr), align 4
  %ld9056.i.i = load i8, ptr inttoptr (i64 1947049853806 to ptr), align 2
  %657 = and i8 %ld9056.i.i, 1
  %cmp9062.i.i = icmp eq i8 %657, 0
  %.val2428 = load i32, ptr inttoptr (i64 1947049854824 to ptr), align 8
  %.val2429 = load i32, ptr inttoptr (i64 1947049854700 to ptr), align 4
  %cnd9078.i.i.in = select i1 %cmp9062.i.i, i32 %.val2428, i32 %.val2429
  store i32 %cnd9078.i.i.in, ptr inttoptr (i64 1947049854832 to ptr), align 16
  store i32 %cnd9078.i.i.in, ptr inttoptr (i64 1947049854836 to ptr), align 4
  %ld9096.i.i = load i8, ptr inttoptr (i64 1947049853808 to ptr), align 16
  %658 = and i8 %ld9096.i.i, 1
  %cmp9102.i.i = icmp eq i8 %658, 0
  %cnd9118.i.i.in.in = select i1 %cmp9102.i.i, ptr inttoptr (i64 1947049854496 to ptr), ptr inttoptr (i64 1947049854832 to ptr)
  %cnd9118.i.i.in = load i32, ptr %cnd9118.i.i.in.in, align 16
  store i32 %cnd9118.i.i.in, ptr inttoptr (i64 1947049854840 to ptr), align 8
  store i32 %cnd9118.i.i.in, ptr inttoptr (i64 1947049854844 to ptr), align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %ft.i888)
  call void @GetSystemTimePreciseAsFileTime(ptr nonnull %ft.i888)
  %ld.i889 = load i64, ptr %ft.i888, align 8
  %659 = mul i64 %ld.i889, 100
  call void @llvm.lifetime.end.p0(ptr nonnull %ft.i888)
  %q.i918.pn.in.reass.reass.reass = add i64 %659, %invariant.op
  %q.i918.pn = udiv i64 %q.i918.pn.in.reass.reass.reass, 1000000
  %q6.i922.pn.in = mul i64 %q.i918.pn, %speed.i.1
  %q6.i922.pn = udiv i64 %q6.i922.pn.in, 1000000
  %run_target_cycle.i.0 = add i64 %q6.i922.pn, %orig_start_cycle.i.1
  %cmp4900.i = icmp sgt i64 %g.cycle.2.lcssa, %run_target_cycle.i.0
  br i1 %cmp4900.i, label %rhs4903.i, label %loop.i257.loopexit

rhs4903.i:                                        ; preds = %rhs4903.i.preheader, %ifend7630.i.i
  %ld2.i.i278 = load i64, ptr inttoptr (i64 1946993950728 to ptr), align 8
  %cmp4906.i = icmp eq i64 %ld2.i.i278, %ld2.i95.lcssa
  br i1 %cmp4906.i, label %body4896.i, label %loop.i257.loopexit

mode_run.exit:                                    ; preds = %loop.i257.loopexit, %loop.i257.preheader, %next9.i, %rhs.i879, %case
  %g.time_component_last.3 = phi i64 [ %g.time_component_last.0.ph, %next9.i ], [ %g.time_component_last.0.ph, %case ], [ %g.time_component_last.0.ph, %rhs.i879 ], [ %g.time_component_last.0.ph, %loop.i257.preheader ], [ %g.time_component_last.2.lcssa, %loop.i257.loopexit ]
  %g.cycle.4 = phi i64 [ %g.cycle.0.ph, %next9.i ], [ %g.cycle.0.ph, %case ], [ %g.cycle.0.ph, %rhs.i879 ], [ %g.cycle.0.ph, %loop.i257.preheader ], [ %g.cycle.2.lcssa, %loop.i257.loopexit ]
  store i64 0, ptr inttoptr (i64 1946994016368 to ptr), align 16
  br label %loop16.outer

case50:                                           ; preds = %ifend
  store i64 %ld2.i95.lcssa, ptr @last_command_id, align 8
  call void @thread_exit()
  ret void
}

declare void @Sleep(i32) local_unnamed_addr

declare void @GetSystemTimePreciseAsFileTime(ptr) local_unnamed_addr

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
