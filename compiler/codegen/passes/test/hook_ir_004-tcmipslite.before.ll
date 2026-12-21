; ModuleID = 'simplex'
source_filename = "simplex"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-gnu"

@last_command_id = internal unnamed_addr global i64 0

; Function Attrs: nobuiltin
define void @tc_main() local_unnamed_addr #0 {
entry:
  %ft.i1201 = alloca i64, align 8
  %ft.i1194 = alloca i64, align 8
  %ft.i = alloca i64, align 8
  %g.init12 = load i64, ptr @last_command_id, align 8
  br label %loop

loop.loopexit:                                    ; preds = %vector.body
  br label %loop, !llvm.loop !0

loop:                                             ; preds = %loop.loopexit, %entry
  %g.last_command_id.0 = phi i64 [ %g.init12, %entry ], [ %ld2.i95.lcssa, %loop.loopexit ]
  store i16 0, ptr inttoptr (i64 1415669809152 to ptr), align 65536
  store i64 -1, ptr inttoptr (i64 1415603814400 to ptr), align 1048576
  store i64 0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814416 to ptr), align 16
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1415671971888, i64 8192) #3
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1415671984176, i64 8192) #3
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1415659454464, i64 2905) #3
  store i64 16777200, ptr inttoptr (i64 1415659456983 to ptr), align 1
  call void asm sideeffect inteldialect "mov rsi, $0\0Amov rdi, $1\0Amov rcx, $2\0A.byte 0xf3,0xa4", "r,r,r,~{rcx},~{rdi},~{rsi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1415258898432, i64 1415191724032, i64 67112960) #3
  call void asm sideeffect inteldialect ".byte 0xb8,0x00,0x00,0x00,0x00\0Amov rdi, $0\0Amov rcx, $1\0A.byte 0xf3,0xaa", "r,r,~{rax},~{rcx},~{rdi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1419327635456, i64 4352) #3
  call void asm sideeffect inteldialect "mov rsi, $0\0Amov rdi, $1\0Amov rcx, $2\0A.byte 0xf3,0xa4", "r,r,r,~{rcx},~{rdi},~{rsi},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 1419469520896, i64 1419327635456, i64 4352) #3
  store i64 16777200, ptr inttoptr (i64 1415659457159 to ptr), align 1
  br label %loop16.outer

loop16.outer:                                     ; preds = %mode_run.exit, %loop
  %g.time_component_last.0.ph = phi i64 [ %g.time_component_last.3, %mode_run.exit ], [ 0, %loop ]
  %g.last_command_id.1.ph = phi i64 [ %ld2.i95.lcssa, %mode_run.exit ], [ %g.last_command_id.0, %loop ]
  %g.cycle.0.ph = phi i64 [ %g.cycle.4, %mode_run.exit ], [ -1, %loop ]
  br label %loop16

loop16:                                           ; preds = %loop16.outer, %ifend
  %g.last_command_id.1 = phi i64 [ %ld2.i95.lcssa, %ifend ], [ %g.last_command_id.1.ph, %loop16.outer ]
  store i32 -1, ptr inttoptr (i64 1415659454720 to ptr), align 256
  store i32 -1, ptr inttoptr (i64 1415659454724 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 1415659454728 to ptr), align 8
  store i32 -1, ptr inttoptr (i64 1415659454732 to ptr), align 4
  store i16 -1, ptr inttoptr (i64 1415659454736 to ptr), align 16
  store i16 -1, ptr inttoptr (i64 1415659454738 to ptr), align 2
  store i24 -1, ptr inttoptr (i64 1415659454740 to ptr), align 4
  store i24 -1, ptr inttoptr (i64 1415659454744 to ptr), align 8
  store i16 -1, ptr inttoptr (i64 1415659454748 to ptr), align 4
  store i16 -1, ptr inttoptr (i64 1415659454750 to ptr), align 2
  store i16 -1, ptr inttoptr (i64 1415659454752 to ptr), align 32
  store i16 -1, ptr inttoptr (i64 1415659454754 to ptr), align 2
  store i16 -1, ptr inttoptr (i64 1415659454756 to ptr), align 4
  store i16 -1, ptr inttoptr (i64 1415659454758 to ptr), align 2
  store i24 -1, ptr inttoptr (i64 1415659454760 to ptr), align 8
  store i24 -1, ptr inttoptr (i64 1415659454764 to ptr), align 4
  store i16 -1, ptr inttoptr (i64 1415659454768 to ptr), align 16
  store i16 -1, ptr inttoptr (i64 1415659454770 to ptr), align 2
  store i16 -1, ptr inttoptr (i64 1415659454772 to ptr), align 4
  store i16 -1, ptr inttoptr (i64 1415659454774 to ptr), align 2
  store i64 1000000, ptr inttoptr (i64 1415659454776 to ptr), align 8
  store i64 1000000, ptr inttoptr (i64 1415659454784 to ptr), align 64
  store i64 1000, ptr inttoptr (i64 1415659454792 to ptr), align 8
  store i64 1000, ptr inttoptr (i64 1415659454800 to ptr), align 16
  store i64 1000000000, ptr inttoptr (i64 1415659454808 to ptr), align 8
  store i64 1000000000, ptr inttoptr (i64 1415659454816 to ptr), align 32
  store i64 1000, ptr inttoptr (i64 1415659454824 to ptr), align 8
  store i64 1000, ptr inttoptr (i64 1415659454832 to ptr), align 16
  store i64 1000000, ptr inttoptr (i64 1415659454840 to ptr), align 8
  store i64 1000000, ptr inttoptr (i64 1415659454848 to ptr), align 128
  store i64 1000000000, ptr inttoptr (i64 1415659454856 to ptr), align 8
  store i64 1000000000, ptr inttoptr (i64 1415659454864 to ptr), align 16
  store i64 %g.time_component_last.0.ph, ptr inttoptr (i64 1415659454872 to ptr), align 8
  store i64 %g.time_component_last.0.ph, ptr inttoptr (i64 1415659454880 to ptr), align 32
  %ld37.i = load i64, ptr inttoptr (i64 1415659454872 to ptr), align 8
  %ld39.i = load i64, ptr inttoptr (i64 1415659454824 to ptr), align 8
  %bz.i = icmp eq i64 %ld39.i, 0
  %sb.i = call i64 @llvm.umax.i64(i64 %ld39.i, i64 1)
  %q.i = udiv i64 %ld37.i, %sb.i
  %qz.i = select i1 %bz.i, i64 0, i64 %q.i
  store i64 %qz.i, ptr inttoptr (i64 1415659454888 to ptr), align 8
  store i64 %qz.i, ptr inttoptr (i64 1415659454896 to ptr), align 16
  %ld48.i = load i64, ptr inttoptr (i64 1415659454888 to ptr), align 8
  %ld50.i = load i64, ptr inttoptr (i64 1415659454776 to ptr), align 8
  %bz53.i = icmp eq i64 %ld50.i, 0
  %sb54.i = call i64 @llvm.umax.i64(i64 %ld50.i, i64 1)
  %r.i = urem i64 %ld48.i, %sb54.i
  %rz.i = select i1 %bz53.i, i64 %ld48.i, i64 %r.i
  store i64 %rz.i, ptr inttoptr (i64 1415659454904 to ptr), align 8
  store i64 %rz.i, ptr inttoptr (i64 1415659454912 to ptr), align 64
  %ld61.i = load i64, ptr inttoptr (i64 1415659454872 to ptr), align 8
  %ld63.i = load i64, ptr inttoptr (i64 1415659454808 to ptr), align 8
  %bz66.i = icmp eq i64 %ld63.i, 0
  %sb67.i = call i64 @llvm.umax.i64(i64 %ld63.i, i64 1)
  %r68.i = urem i64 %ld61.i, %sb67.i
  %rz69.i = select i1 %bz66.i, i64 %ld61.i, i64 %r68.i
  store i64 %rz69.i, ptr inttoptr (i64 1415659454920 to ptr), align 8
  store i64 %rz69.i, ptr inttoptr (i64 1415659454928 to ptr), align 16
  %ld76.i = load i64, ptr inttoptr (i64 1415659454872 to ptr), align 8
  %ld78.i = load i64, ptr inttoptr (i64 1415659454840 to ptr), align 8
  %bz81.i = icmp eq i64 %ld78.i, 0
  %sb82.i = call i64 @llvm.umax.i64(i64 %ld78.i, i64 1)
  %q83.i = udiv i64 %ld76.i, %sb82.i
  %qz84.i = select i1 %bz81.i, i64 0, i64 %q83.i
  store i64 %qz84.i, ptr inttoptr (i64 1415659454936 to ptr), align 8
  store i64 %qz84.i, ptr inttoptr (i64 1415659454944 to ptr), align 32
  %ld91.i = load i64, ptr inttoptr (i64 1415659454936 to ptr), align 8
  %ld93.i = load i64, ptr inttoptr (i64 1415659454792 to ptr), align 8
  %bz96.i = icmp eq i64 %ld93.i, 0
  %sb97.i = call i64 @llvm.umax.i64(i64 %ld93.i, i64 1)
  %r98.i = urem i64 %ld91.i, %sb97.i
  %rz99.i = select i1 %bz96.i, i64 %ld91.i, i64 %r98.i
  store i64 %rz99.i, ptr inttoptr (i64 1415659454952 to ptr), align 8
  store i64 %rz99.i, ptr inttoptr (i64 1415659454960 to ptr), align 16
  %ld106.i = load i64, ptr inttoptr (i64 1415659454872 to ptr), align 8
  %ld108.i = load i64, ptr inttoptr (i64 1415659454856 to ptr), align 8
  %bz111.i = icmp eq i64 %ld108.i, 0
  %sb112.i = call i64 @llvm.umax.i64(i64 %ld108.i, i64 1)
  %q113.i = udiv i64 %ld106.i, %sb112.i
  %qz114.i = select i1 %bz111.i, i64 0, i64 %q113.i
  store i64 %qz114.i, ptr inttoptr (i64 1415659454968 to ptr), align 8
  store i64 %qz114.i, ptr inttoptr (i64 1415659454976 to ptr), align 512
  store i8 2, ptr inttoptr (i64 1415659454984 to ptr), align 8
  store i8 2, ptr inttoptr (i64 1415659454985 to ptr), align 1
  %ld123.i = load i32, ptr inttoptr (i64 1415659457343 to ptr), align 1
  store i32 %ld123.i, ptr inttoptr (i64 1415659454986 to ptr), align 2
  store i32 %ld123.i, ptr inttoptr (i64 1415659454990 to ptr), align 2
  %ld140.i = load i32, ptr inttoptr (i64 1415659457335 to ptr), align 1
  store i32 %ld140.i, ptr inttoptr (i64 1415659454994 to ptr), align 2
  store i32 %ld140.i, ptr inttoptr (i64 1415659454998 to ptr), align 2
  store i32 4, ptr inttoptr (i64 1415659455002 to ptr), align 2
  store i32 4, ptr inttoptr (i64 1415659455006 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455010 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455011 to ptr), align 1
  store i8 31, ptr inttoptr (i64 1415659455012 to ptr), align 4
  store i8 31, ptr inttoptr (i64 1415659455013 to ptr), align 1
  store i32 4, ptr inttoptr (i64 1415659455014 to ptr), align 2
  store i32 4, ptr inttoptr (i64 1415659455018 to ptr), align 2
  store i8 8, ptr inttoptr (i64 1415659455022 to ptr), align 2
  store i8 8, ptr inttoptr (i64 1415659455023 to ptr), align 1
  store i8 4, ptr inttoptr (i64 1415659455024 to ptr), align 16
  store i8 4, ptr inttoptr (i64 1415659455025 to ptr), align 1
  store i8 16, ptr inttoptr (i64 1415659455026 to ptr), align 2
  store i8 16, ptr inttoptr (i64 1415659455027 to ptr), align 1
  store i8 8, ptr inttoptr (i64 1415659455028 to ptr), align 4
  store i8 8, ptr inttoptr (i64 1415659455029 to ptr), align 1
  store i8 32, ptr inttoptr (i64 1415659455030 to ptr), align 2
  store i8 32, ptr inttoptr (i64 1415659455031 to ptr), align 1
  store i8 47, ptr inttoptr (i64 1415659455032 to ptr), align 8
  store i8 47, ptr inttoptr (i64 1415659455033 to ptr), align 1
  store i8 31, ptr inttoptr (i64 1415659455034 to ptr), align 2
  store i8 31, ptr inttoptr (i64 1415659455035 to ptr), align 1
  store i8 28, ptr inttoptr (i64 1415659455036 to ptr), align 4
  store i8 28, ptr inttoptr (i64 1415659455037 to ptr), align 1
  store i8 3, ptr inttoptr (i64 1415659455038 to ptr), align 2
  store i8 3, ptr inttoptr (i64 1415659455039 to ptr), align 1
  store i8 2, ptr inttoptr (i64 1415659455040 to ptr), align 64
  store i8 2, ptr inttoptr (i64 1415659455041 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455042 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455043 to ptr), align 1
  %ld190.i = load i32, ptr inttoptr (i64 1415659457139 to ptr), align 1
  store i32 %ld190.i, ptr inttoptr (i64 1415659455044 to ptr), align 4
  store i32 %ld190.i, ptr inttoptr (i64 1415659455048 to ptr), align 8
  %ld210.i = load i32, ptr inttoptr (i64 1415659455044 to ptr), align 4
  store i32 %ld210.i, ptr inttoptr (i64 1415659455052 to ptr), align 4
  store i32 %ld210.i, ptr inttoptr (i64 1415659455056 to ptr), align 16
  %ld230.i = load i32, ptr inttoptr (i64 1415659455052 to ptr), align 4
  %0 = lshr i32 %ld230.i, 26
  %t237.i = trunc nuw nsw i32 %0 to i8
  store i8 %t237.i, ptr inttoptr (i64 1415659455060 to ptr), align 4
  store i8 %t237.i, ptr inttoptr (i64 1415659455061 to ptr), align 1
  %ld253.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %1 = and i8 %ld253.i, 63
  store i8 %1, ptr inttoptr (i64 1415659455062 to ptr), align 2
  store i8 %1, ptr inttoptr (i64 1415659455063 to ptr), align 1
  %ld273.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %2 = and i8 %ld273.i, 63
  store i8 %2, ptr inttoptr (i64 1415659455064 to ptr), align 8
  store i8 %2, ptr inttoptr (i64 1415659455065 to ptr), align 1
  %ld293.i = load i8, ptr inttoptr (i64 1415659455064 to ptr), align 8
  %3 = and i8 %ld293.i, 1
  store i8 %3, ptr inttoptr (i64 1415659455066 to ptr), align 2
  store i8 %3, ptr inttoptr (i64 1415659455067 to ptr), align 1
  %ld315.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %4 = and i8 %ld315.i, 63
  store i8 %4, ptr inttoptr (i64 1415659455068 to ptr), align 4
  store i8 %4, ptr inttoptr (i64 1415659455069 to ptr), align 1
  %ld335.i = load i8, ptr inttoptr (i64 1415659455068 to ptr), align 4
  %5 = and i8 %ld335.i, 7
  store i8 %5, ptr inttoptr (i64 1415659455070 to ptr), align 2
  store i8 %5, ptr inttoptr (i64 1415659455071 to ptr), align 1
  %ld356.i = load i8, ptr inttoptr (i64 1415659455068 to ptr), align 4
  %6 = lshr i8 %ld356.i, 3
  %7 = and i8 %6, 7
  store i8 %7, ptr inttoptr (i64 1415659455072 to ptr), align 32
  store i8 %7, ptr inttoptr (i64 1415659455073 to ptr), align 1
  %ld381.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %8 = and i8 %ld381.i, 63
  store i8 %8, ptr inttoptr (i64 1415659455074 to ptr), align 2
  store i8 %8, ptr inttoptr (i64 1415659455075 to ptr), align 1
  %ld401.i = load i8, ptr inttoptr (i64 1415659455074 to ptr), align 2
  %9 = and i8 %ld401.i, 7
  store i8 %9, ptr inttoptr (i64 1415659455076 to ptr), align 4
  store i8 %9, ptr inttoptr (i64 1415659455077 to ptr), align 1
  %ld422.i = load i8, ptr inttoptr (i64 1415659455074 to ptr), align 2
  %10 = lshr i8 %ld422.i, 3
  %11 = and i8 %10, 7
  store i8 %11, ptr inttoptr (i64 1415659455078 to ptr), align 2
  store i8 %11, ptr inttoptr (i64 1415659455079 to ptr), align 1
  %ld448.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %12 = and i8 %ld448.i, 63
  store i8 %12, ptr inttoptr (i64 1415659455080 to ptr), align 8
  store i8 %12, ptr inttoptr (i64 1415659455081 to ptr), align 1
  %ld468.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %13 = and i8 %ld468.i, 63
  %ld472.i = load i8, ptr inttoptr (i64 1415659455024 to ptr), align 16
  %14 = and i8 %ld472.i, 63
  %cmp.i187 = icmp samesign ult i8 %13, %14
  %t476.i = zext i1 %cmp.i187 to i8
  store i8 %t476.i, ptr inttoptr (i64 1415659455082 to ptr), align 2
  store i8 %t476.i, ptr inttoptr (i64 1415659455083 to ptr), align 1
  %ld492.i = load i8, ptr inttoptr (i64 1415659455082 to ptr), align 2
  %15 = and i8 %ld492.i, 1
  %16 = xor i8 %15, 1
  store i8 %16, ptr inttoptr (i64 1415659455084 to ptr), align 4
  store i8 %16, ptr inttoptr (i64 1415659455085 to ptr), align 1
  %ld514.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %17 = and i8 %ld514.i, 63
  %ld518.i = load i8, ptr inttoptr (i64 1415659455022 to ptr), align 2
  %18 = and i8 %ld518.i, 63
  %cmp521.i = icmp samesign ult i8 %17, %18
  %t524.i = zext i1 %cmp521.i to i8
  store i8 %t524.i, ptr inttoptr (i64 1415659455086 to ptr), align 2
  store i8 %t524.i, ptr inttoptr (i64 1415659455087 to ptr), align 1
  %ld540.i = load i8, ptr inttoptr (i64 1415659455086 to ptr), align 2
  %ld544.i = load i8, ptr inttoptr (i64 1415659455084 to ptr), align 4
  %19 = and i8 %ld540.i, 1
  %op549.i6694 = and i8 %19, %ld544.i
  store i8 %op549.i6694, ptr inttoptr (i64 1415659455088 to ptr), align 16
  store i8 %op549.i6694, ptr inttoptr (i64 1415659455089 to ptr), align 1
  %ld568.i = load i8, ptr inttoptr (i64 1415659455088 to ptr), align 16
  %20 = and i8 %ld568.i, 1
  store i8 %20, ptr inttoptr (i64 1415659455090 to ptr), align 2
  store i8 %20, ptr inttoptr (i64 1415659455091 to ptr), align 1
  %ld588.i = load i8, ptr inttoptr (i64 1415659455090 to ptr), align 2
  %21 = and i8 %ld588.i, 1
  %22 = xor i8 %21, 1
  store i8 %22, ptr inttoptr (i64 1415659455092 to ptr), align 4
  store i8 %22, ptr inttoptr (i64 1415659455093 to ptr), align 1
  %ld611.i = load i8, ptr inttoptr (i64 1415659455092 to ptr), align 4
  %23 = and i8 %ld611.i, 1
  %cmp617.i.not = icmp eq i8 %23, 0
  br i1 %cmp617.i.not, label %t_else.i, label %t_end.i

t_else.i:                                         ; preds = %loop16
  %ld620.i = load i8, ptr inttoptr (i64 1415659455062 to ptr), align 2
  %24 = and i8 %ld620.i, 7
  %m622.i = zext nneg i8 %24 to i64
  br label %t_end.i

t_end.i:                                          ; preds = %loop16, %t_else.i
  %cnd.i = phi i64 [ %m622.i, %t_else.i ], [ 8, %loop16 ]
  %cmp628.i = icmp eq i64 %cnd.i, 0
  %t634.i = zext i1 %cmp628.i to i8
  store i8 %t634.i, ptr inttoptr (i64 1415659457297 to ptr), align 1
  %cmp636.i = icmp eq i64 %cnd.i, 1
  %t642.i = zext i1 %cmp636.i to i8
  store i8 %t642.i, ptr inttoptr (i64 1415659457298 to ptr), align 2
  %cmp644.i = icmp eq i64 %cnd.i, 2
  %t650.i = zext i1 %cmp644.i to i8
  store i8 %t650.i, ptr inttoptr (i64 1415659457299 to ptr), align 1
  %cmp652.i = icmp eq i64 %cnd.i, 3
  %t658.i = zext i1 %cmp652.i to i8
  store i8 %t658.i, ptr inttoptr (i64 1415659457300 to ptr), align 4
  %cmp660.i = icmp eq i64 %cnd.i, 4
  %t666.i = zext i1 %cmp660.i to i8
  store i8 %t666.i, ptr inttoptr (i64 1415659455094 to ptr), align 2
  store i8 %t666.i, ptr inttoptr (i64 1415659455095 to ptr), align 1
  %cmp673.i = icmp eq i64 %cnd.i, 5
  %t679.i = zext i1 %cmp673.i to i8
  store i8 %t679.i, ptr inttoptr (i64 1415659455096 to ptr), align 8
  store i8 %t679.i, ptr inttoptr (i64 1415659455097 to ptr), align 1
  %cmp686.i = icmp eq i64 %cnd.i, 6
  %t692.i = zext i1 %cmp686.i to i8
  store i8 %t692.i, ptr inttoptr (i64 1415659455098 to ptr), align 2
  store i8 %t692.i, ptr inttoptr (i64 1415659455099 to ptr), align 1
  %cmp699.i = icmp eq i64 %cnd.i, 7
  %t705.i = zext i1 %cmp699.i to i8
  store i8 %t705.i, ptr inttoptr (i64 1415659455100 to ptr), align 4
  store i8 %t705.i, ptr inttoptr (i64 1415659455101 to ptr), align 1
  %ld712.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %25 = and i8 %ld712.i, 63
  %ld716.i = load i8, ptr inttoptr (i64 1415659455026 to ptr), align 2
  %26 = and i8 %ld716.i, 63
  %cmp719.i = icmp samesign ult i8 %25, %26
  %t722.i = zext i1 %cmp719.i to i8
  store i8 %t722.i, ptr inttoptr (i64 1415659455102 to ptr), align 2
  store i8 %t722.i, ptr inttoptr (i64 1415659455103 to ptr), align 1
  %ld738.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %27 = and i8 %ld738.i, 63
  %ld742.i = load i8, ptr inttoptr (i64 1415659455028 to ptr), align 4
  %28 = and i8 %ld742.i, 63
  %cmp745.i = icmp samesign ult i8 %27, %28
  %t748.i = zext i1 %cmp745.i to i8
  store i8 %t748.i, ptr inttoptr (i64 1415659455104 to ptr), align 128
  store i8 %t748.i, ptr inttoptr (i64 1415659455105 to ptr), align 1
  %ld764.i = load i8, ptr inttoptr (i64 1415659455104 to ptr), align 128
  %29 = and i8 %ld764.i, 1
  %30 = xor i8 %29, 1
  store i8 %30, ptr inttoptr (i64 1415659455106 to ptr), align 2
  store i8 %30, ptr inttoptr (i64 1415659455107 to ptr), align 1
  %ld787.i = load i8, ptr inttoptr (i64 1415659455102 to ptr), align 2
  %ld791.i = load i8, ptr inttoptr (i64 1415659455106 to ptr), align 2
  %31 = and i8 %ld787.i, 1
  %op796.i6695 = and i8 %31, %ld791.i
  store i8 %op796.i6695, ptr inttoptr (i64 1415659455108 to ptr), align 4
  store i8 %op796.i6695, ptr inttoptr (i64 1415659455109 to ptr), align 1
  %ld815.i = load i8, ptr inttoptr (i64 1415659455108 to ptr), align 4
  %32 = and i8 %ld815.i, 1
  store i8 %32, ptr inttoptr (i64 1415659455110 to ptr), align 2
  store i8 %32, ptr inttoptr (i64 1415659455111 to ptr), align 1
  %ld835.i = load i8, ptr inttoptr (i64 1415659455110 to ptr), align 2
  %33 = and i8 %ld835.i, 1
  %34 = xor i8 %33, 1
  store i8 %34, ptr inttoptr (i64 1415659455112 to ptr), align 8
  store i8 %34, ptr inttoptr (i64 1415659455113 to ptr), align 1
  %ld858.i = load i8, ptr inttoptr (i64 1415659455112 to ptr), align 8
  %35 = and i8 %ld858.i, 1
  %cmp864.i.not = icmp eq i8 %35, 0
  br i1 %cmp864.i.not, label %t_else868.i, label %t_end869.i

t_else868.i:                                      ; preds = %t_end.i
  %ld871.i = load i8, ptr inttoptr (i64 1415659455080 to ptr), align 8
  %36 = and i8 %ld871.i, 7
  %m873.i = zext nneg i8 %36 to i64
  br label %t_end869.i

t_end869.i:                                       ; preds = %t_end.i, %t_else868.i
  %cnd878.i = phi i64 [ %m873.i, %t_else868.i ], [ 8, %t_end.i ]
  %cmp880.i = icmp eq i64 %cnd878.i, 0
  %t886.i = zext i1 %cmp880.i to i8
  store i8 %t886.i, ptr inttoptr (i64 1415659457271 to ptr), align 1
  %cmp888.i = icmp eq i64 %cnd878.i, 1
  %t894.i = zext i1 %cmp888.i to i8
  store i8 %t894.i, ptr inttoptr (i64 1415659455114 to ptr), align 2
  store i8 %t894.i, ptr inttoptr (i64 1415659455115 to ptr), align 1
  %cmp901.i = icmp eq i64 %cnd878.i, 2
  %t907.i = zext i1 %cmp901.i to i8
  store i8 %t907.i, ptr inttoptr (i64 1415659455116 to ptr), align 4
  store i8 %t907.i, ptr inttoptr (i64 1415659455117 to ptr), align 1
  %cmp914.i = icmp eq i64 %cnd878.i, 3
  %t920.i = zext i1 %cmp914.i to i8
  store i8 %t920.i, ptr inttoptr (i64 1415659455118 to ptr), align 2
  store i8 %t920.i, ptr inttoptr (i64 1415659455119 to ptr), align 1
  %cmp927.i = icmp eq i64 %cnd878.i, 4
  %t933.i = zext i1 %cmp927.i to i8
  store i8 %t933.i, ptr inttoptr (i64 1415659455120 to ptr), align 16
  store i8 %t933.i, ptr inttoptr (i64 1415659455121 to ptr), align 1
  %cmp940.i = icmp eq i64 %cnd878.i, 5
  %t946.i = zext i1 %cmp940.i to i8
  store i8 %t946.i, ptr inttoptr (i64 1415659455122 to ptr), align 2
  store i8 %t946.i, ptr inttoptr (i64 1415659455123 to ptr), align 1
  %cmp953.i = icmp eq i64 %cnd878.i, 6
  %t959.i = zext i1 %cmp953.i to i8
  store i8 %t959.i, ptr inttoptr (i64 1415659455124 to ptr), align 4
  store i8 %t959.i, ptr inttoptr (i64 1415659455125 to ptr), align 1
  %cmp966.i = icmp eq i64 %cnd878.i, 7
  %t972.i = zext i1 %cmp966.i to i8
  store i8 %t972.i, ptr inttoptr (i64 1415659455126 to ptr), align 2
  store i8 %t972.i, ptr inttoptr (i64 1415659455127 to ptr), align 1
  %ld979.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %37 = and i8 %ld979.i, 63
  %ld983.i = load i8, ptr inttoptr (i64 1415659455030 to ptr), align 2
  %38 = and i8 %ld983.i, 63
  %cmp986.i = icmp samesign ult i8 %37, %38
  %t989.i = zext i1 %cmp986.i to i8
  store i8 %t989.i, ptr inttoptr (i64 1415659455128 to ptr), align 8
  store i8 %t989.i, ptr inttoptr (i64 1415659455129 to ptr), align 1
  %ld1005.i = load i8, ptr inttoptr (i64 1415659455128 to ptr), align 8
  %39 = and i8 %ld1005.i, 1
  %40 = xor i8 %39, 1
  store i8 %40, ptr inttoptr (i64 1415659455130 to ptr), align 2
  store i8 %40, ptr inttoptr (i64 1415659455131 to ptr), align 1
  %ld1028.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %41 = and i8 %ld1028.i, 63
  %ld1032.i = load i8, ptr inttoptr (i64 1415659455032 to ptr), align 8
  %42 = and i8 %ld1032.i, 63
  %cmp1035.i = icmp samesign ult i8 %41, %42
  %t1038.i = zext i1 %cmp1035.i to i8
  store i8 %t1038.i, ptr inttoptr (i64 1415659455132 to ptr), align 4
  store i8 %t1038.i, ptr inttoptr (i64 1415659455133 to ptr), align 1
  %ld1054.i = load i8, ptr inttoptr (i64 1415659455132 to ptr), align 4
  %ld1058.i = load i8, ptr inttoptr (i64 1415659455130 to ptr), align 2
  %43 = and i8 %ld1054.i, 1
  %op1063.i6696 = and i8 %43, %ld1058.i
  store i8 %op1063.i6696, ptr inttoptr (i64 1415659455134 to ptr), align 2
  store i8 %op1063.i6696, ptr inttoptr (i64 1415659455135 to ptr), align 1
  %ld1082.i = load i8, ptr inttoptr (i64 1415659455134 to ptr), align 2
  %44 = and i8 %ld1082.i, 1
  store i8 %44, ptr inttoptr (i64 1415659455136 to ptr), align 32
  store i8 %44, ptr inttoptr (i64 1415659455137 to ptr), align 1
  %ld1102.i = load i8, ptr inttoptr (i64 1415659455136 to ptr), align 32
  %45 = and i8 %ld1102.i, 1
  %46 = xor i8 %45, 1
  store i8 %46, ptr inttoptr (i64 1415659455138 to ptr), align 2
  store i8 %46, ptr inttoptr (i64 1415659455139 to ptr), align 1
  %ld1125.i = load i8, ptr inttoptr (i64 1415659455138 to ptr), align 2
  %47 = and i8 %ld1125.i, 1
  %cmp1131.i.not = icmp eq i8 %47, 0
  br i1 %cmp1131.i.not, label %t_else1135.i, label %t_end1136.i

t_else1135.i:                                     ; preds = %t_end869.i
  %ld1138.i = load i8, ptr inttoptr (i64 1415659455072 to ptr), align 32
  %48 = and i8 %ld1138.i, 7
  %m1140.i = zext nneg i8 %48 to i64
  br label %t_end1136.i

t_end1136.i:                                      ; preds = %t_end869.i, %t_else1135.i
  %cnd1145.i = phi i64 [ %m1140.i, %t_else1135.i ], [ 8, %t_end869.i ]
  %cmp1147.i = icmp eq i64 %cnd1145.i, 0
  %t1153.i = zext i1 %cmp1147.i to i8
  store i8 %t1153.i, ptr inttoptr (i64 1415659457289 to ptr), align 1
  %cmp1155.i = icmp eq i64 %cnd1145.i, 1
  %t1161.i = zext i1 %cmp1155.i to i8
  store i8 %t1161.i, ptr inttoptr (i64 1415659457290 to ptr), align 2
  %cmp1163.i = icmp eq i64 %cnd1145.i, 2
  %t1169.i = zext i1 %cmp1163.i to i8
  store i8 %t1169.i, ptr inttoptr (i64 1415659457291 to ptr), align 1
  %cmp1171.i = icmp eq i64 %cnd1145.i, 3
  %t1177.i = zext i1 %cmp1171.i to i8
  store i8 %t1177.i, ptr inttoptr (i64 1415659457292 to ptr), align 4
  %cmp1179.i = icmp eq i64 %cnd1145.i, 4
  %t1185.i = zext i1 %cmp1179.i to i8
  store i8 %t1185.i, ptr inttoptr (i64 1415659457293 to ptr), align 1
  %cmp1187.i = icmp eq i64 %cnd1145.i, 5
  %t1193.i = zext i1 %cmp1187.i to i8
  store i8 %t1193.i, ptr inttoptr (i64 1415659455140 to ptr), align 4
  store i8 %t1193.i, ptr inttoptr (i64 1415659455141 to ptr), align 1
  %cmp1200.i = icmp eq i64 %cnd1145.i, 6
  %t1206.i = zext i1 %cmp1200.i to i8
  store i8 %t1206.i, ptr inttoptr (i64 1415659457294 to ptr), align 2
  %cmp1208.i = icmp eq i64 %cnd1145.i, 7
  %t1214.i = zext i1 %cmp1208.i to i8
  store i8 %t1214.i, ptr inttoptr (i64 1415659457295 to ptr), align 1
  %ld1216.i = load i8, ptr inttoptr (i64 1415659455138 to ptr), align 2
  %49 = and i8 %ld1216.i, 1
  %cmp1222.i.not = icmp eq i8 %49, 0
  br i1 %cmp1222.i.not, label %t_else1226.i, label %t_end1227.i

t_else1226.i:                                     ; preds = %t_end1136.i
  %ld1229.i = load i8, ptr inttoptr (i64 1415659455070 to ptr), align 2
  %50 = and i8 %ld1229.i, 7
  %m1231.i = zext nneg i8 %50 to i64
  br label %t_end1227.i

t_end1227.i:                                      ; preds = %t_end1136.i, %t_else1226.i
  %cnd1236.i = phi i64 [ %m1231.i, %t_else1226.i ], [ 8, %t_end1136.i ]
  %cmp1238.i = icmp eq i64 %cnd1236.i, 0
  %t1244.i = zext i1 %cmp1238.i to i8
  store i8 %t1244.i, ptr inttoptr (i64 1415659455142 to ptr), align 2
  store i8 %t1244.i, ptr inttoptr (i64 1415659455143 to ptr), align 1
  %cmp1251.i = icmp eq i64 %cnd1236.i, 1
  %t1257.i = zext i1 %cmp1251.i to i8
  store i8 %t1257.i, ptr inttoptr (i64 1415659455144 to ptr), align 8
  store i8 %t1257.i, ptr inttoptr (i64 1415659455145 to ptr), align 1
  %cmp1264.i = icmp eq i64 %cnd1236.i, 2
  %t1270.i = zext i1 %cmp1264.i to i8
  store i8 %t1270.i, ptr inttoptr (i64 1415659457284 to ptr), align 4
  %cmp1272.i = icmp eq i64 %cnd1236.i, 3
  %t1278.i = zext i1 %cmp1272.i to i8
  store i8 %t1278.i, ptr inttoptr (i64 1415659455146 to ptr), align 2
  store i8 %t1278.i, ptr inttoptr (i64 1415659455147 to ptr), align 1
  %cmp1285.i = icmp eq i64 %cnd1236.i, 4
  %t1291.i = zext i1 %cmp1285.i to i8
  store i8 %t1291.i, ptr inttoptr (i64 1415659457285 to ptr), align 1
  %cmp1293.i = icmp eq i64 %cnd1236.i, 5
  %t1299.i = zext i1 %cmp1293.i to i8
  store i8 %t1299.i, ptr inttoptr (i64 1415659457286 to ptr), align 2
  %cmp1301.i = icmp eq i64 %cnd1236.i, 6
  %t1307.i = zext i1 %cmp1301.i to i8
  store i8 %t1307.i, ptr inttoptr (i64 1415659457287 to ptr), align 1
  %cmp1309.i = icmp eq i64 %cnd1236.i, 7
  %t1315.i = zext i1 %cmp1309.i to i8
  store i8 %t1315.i, ptr inttoptr (i64 1415659457288 to ptr), align 8
  %ld1317.i = load i8, ptr inttoptr (i64 1415659455146 to ptr), align 2
  %ld1321.i = load i8, ptr inttoptr (i64 1415659455140 to ptr), align 4
  %51 = and i8 %ld1317.i, 1
  %op1326.i6697 = and i8 %51, %ld1321.i
  store i8 %op1326.i6697, ptr inttoptr (i64 1415659455148 to ptr), align 4
  store i8 %op1326.i6697, ptr inttoptr (i64 1415659455149 to ptr), align 1
  %ld1345.i = load i8, ptr inttoptr (i64 1415659455144 to ptr), align 8
  %ld1349.i = load i8, ptr inttoptr (i64 1415659455140 to ptr), align 4
  %52 = and i8 %ld1345.i, 1
  %op1354.i6698 = and i8 %52, %ld1349.i
  store i8 %op1354.i6698, ptr inttoptr (i64 1415659455150 to ptr), align 2
  store i8 %op1354.i6698, ptr inttoptr (i64 1415659455151 to ptr), align 1
  %ld1373.i = load i8, ptr inttoptr (i64 1415659455142 to ptr), align 2
  %ld1377.i = load i8, ptr inttoptr (i64 1415659455140 to ptr), align 4
  %53 = and i8 %ld1373.i, 1
  %op1382.i6699 = and i8 %53, %ld1377.i
  store i8 %op1382.i6699, ptr inttoptr (i64 1415659455152 to ptr), align 16
  store i8 %op1382.i6699, ptr inttoptr (i64 1415659455153 to ptr), align 1
  %ld1401.i = load i8, ptr inttoptr (i64 1415659455134 to ptr), align 2
  %54 = and i8 %ld1401.i, 1
  store i8 %54, ptr inttoptr (i64 1415659455154 to ptr), align 2
  store i8 %54, ptr inttoptr (i64 1415659455155 to ptr), align 1
  %ld1421.i = load i8, ptr inttoptr (i64 1415659455154 to ptr), align 2
  %55 = and i8 %ld1421.i, 1
  %56 = xor i8 %55, 1
  store i8 %56, ptr inttoptr (i64 1415659455156 to ptr), align 4
  store i8 %56, ptr inttoptr (i64 1415659455157 to ptr), align 1
  %ld1444.i = load i8, ptr inttoptr (i64 1415659455156 to ptr), align 4
  %57 = and i8 %ld1444.i, 1
  %cmp1450.i.not = icmp eq i8 %57, 0
  br i1 %cmp1450.i.not, label %t_else1454.i, label %t_end1455.i

t_else1454.i:                                     ; preds = %t_end1227.i
  %ld1457.i = load i8, ptr inttoptr (i64 1415659455078 to ptr), align 2
  %58 = and i8 %ld1457.i, 7
  %m1459.i = zext nneg i8 %58 to i64
  br label %t_end1455.i

t_end1455.i:                                      ; preds = %t_end1227.i, %t_else1454.i
  %cnd1464.i = phi i64 [ %m1459.i, %t_else1454.i ], [ 8, %t_end1227.i ]
  %cmp1466.i = icmp eq i64 %cnd1464.i, 0
  %t1472.i = zext i1 %cmp1466.i to i8
  store i8 %t1472.i, ptr inttoptr (i64 1415659457277 to ptr), align 1
  %cmp1474.i = icmp eq i64 %cnd1464.i, 1
  %t1480.i = zext i1 %cmp1474.i to i8
  store i8 %t1480.i, ptr inttoptr (i64 1415659457278 to ptr), align 2
  %cmp1482.i = icmp eq i64 %cnd1464.i, 2
  %t1488.i = zext i1 %cmp1482.i to i8
  store i8 %t1488.i, ptr inttoptr (i64 1415659457279 to ptr), align 1
  %cmp1490.i = icmp eq i64 %cnd1464.i, 3
  %t1496.i = zext i1 %cmp1490.i to i8
  store i8 %t1496.i, ptr inttoptr (i64 1415659457280 to ptr), align 256
  %cmp1498.i = icmp eq i64 %cnd1464.i, 4
  %t1504.i = zext i1 %cmp1498.i to i8
  store i8 %t1504.i, ptr inttoptr (i64 1415659455158 to ptr), align 2
  store i8 %t1504.i, ptr inttoptr (i64 1415659455159 to ptr), align 1
  %cmp1511.i = icmp eq i64 %cnd1464.i, 5
  %t1517.i = zext i1 %cmp1511.i to i8
  store i8 %t1517.i, ptr inttoptr (i64 1415659457281 to ptr), align 1
  %cmp1519.i = icmp eq i64 %cnd1464.i, 6
  %t1525.i = zext i1 %cmp1519.i to i8
  store i8 %t1525.i, ptr inttoptr (i64 1415659457282 to ptr), align 2
  %cmp1527.i = icmp eq i64 %cnd1464.i, 7
  %t1533.i = zext i1 %cmp1527.i to i8
  store i8 %t1533.i, ptr inttoptr (i64 1415659457283 to ptr), align 1
  %ld1535.i = load i8, ptr inttoptr (i64 1415659455156 to ptr), align 4
  %59 = and i8 %ld1535.i, 1
  %cmp1541.i.not = icmp eq i8 %59, 0
  br i1 %cmp1541.i.not, label %t_else1545.i, label %t_end1546.i

t_else1545.i:                                     ; preds = %t_end1455.i
  %ld1548.i = load i8, ptr inttoptr (i64 1415659455076 to ptr), align 4
  %60 = and i8 %ld1548.i, 7
  %m1550.i = zext nneg i8 %60 to i64
  br label %t_end1546.i

t_end1546.i:                                      ; preds = %t_end1455.i, %t_else1545.i
  %cnd1555.i = phi i64 [ %m1550.i, %t_else1545.i ], [ 8, %t_end1455.i ]
  %cmp1557.i = icmp eq i64 %cnd1555.i, 0
  %t1563.i = zext i1 %cmp1557.i to i8
  store i8 %t1563.i, ptr inttoptr (i64 1415659455160 to ptr), align 8
  store i8 %t1563.i, ptr inttoptr (i64 1415659455161 to ptr), align 1
  %cmp1570.i = icmp eq i64 %cnd1555.i, 1
  %t1576.i = zext i1 %cmp1570.i to i8
  store i8 %t1576.i, ptr inttoptr (i64 1415659455162 to ptr), align 2
  store i8 %t1576.i, ptr inttoptr (i64 1415659455163 to ptr), align 1
  %cmp1583.i = icmp eq i64 %cnd1555.i, 2
  %t1589.i = zext i1 %cmp1583.i to i8
  store i8 %t1589.i, ptr inttoptr (i64 1415659457274 to ptr), align 2
  %cmp1591.i = icmp eq i64 %cnd1555.i, 3
  %t1597.i = zext i1 %cmp1591.i to i8
  store i8 %t1597.i, ptr inttoptr (i64 1415659455164 to ptr), align 4
  store i8 %t1597.i, ptr inttoptr (i64 1415659455165 to ptr), align 1
  %cmp1604.i = icmp eq i64 %cnd1555.i, 4
  %t1610.i = zext i1 %cmp1604.i to i8
  store i8 %t1610.i, ptr inttoptr (i64 1415659455166 to ptr), align 2
  store i8 %t1610.i, ptr inttoptr (i64 1415659455167 to ptr), align 1
  %cmp1617.i = icmp eq i64 %cnd1555.i, 5
  %t1623.i = zext i1 %cmp1617.i to i8
  store i8 %t1623.i, ptr inttoptr (i64 1415659455168 to ptr), align 64
  store i8 %t1623.i, ptr inttoptr (i64 1415659455169 to ptr), align 1
  %cmp1630.i = icmp eq i64 %cnd1555.i, 6
  %t1636.i = zext i1 %cmp1630.i to i8
  store i8 %t1636.i, ptr inttoptr (i64 1415659457275 to ptr), align 1
  %cmp1638.i = icmp eq i64 %cnd1555.i, 7
  %t1644.i = zext i1 %cmp1638.i to i8
  store i8 %t1644.i, ptr inttoptr (i64 1415659457276 to ptr), align 4
  %ld1646.i = load i8, ptr inttoptr (i64 1415659455168 to ptr), align 64
  %ld1650.i = load i8, ptr inttoptr (i64 1415659455158 to ptr), align 2
  %61 = and i8 %ld1646.i, 1
  %op1655.i6700 = and i8 %61, %ld1650.i
  store i8 %op1655.i6700, ptr inttoptr (i64 1415659455170 to ptr), align 2
  store i8 %op1655.i6700, ptr inttoptr (i64 1415659455171 to ptr), align 1
  %ld1674.i = load i8, ptr inttoptr (i64 1415659455166 to ptr), align 2
  %ld1678.i = load i8, ptr inttoptr (i64 1415659455158 to ptr), align 2
  %62 = and i8 %ld1674.i, 1
  %op1683.i6701 = and i8 %62, %ld1678.i
  store i8 %op1683.i6701, ptr inttoptr (i64 1415659455172 to ptr), align 4
  store i8 %op1683.i6701, ptr inttoptr (i64 1415659455173 to ptr), align 1
  %ld1702.i = load i8, ptr inttoptr (i64 1415659455164 to ptr), align 4
  %ld1706.i = load i8, ptr inttoptr (i64 1415659455158 to ptr), align 2
  %63 = and i8 %ld1702.i, 1
  %op1711.i6702 = and i8 %63, %ld1706.i
  store i8 %op1711.i6702, ptr inttoptr (i64 1415659455174 to ptr), align 2
  store i8 %op1711.i6702, ptr inttoptr (i64 1415659455175 to ptr), align 1
  %ld1730.i = load i8, ptr inttoptr (i64 1415659455162 to ptr), align 2
  %ld1734.i = load i8, ptr inttoptr (i64 1415659455158 to ptr), align 2
  %64 = and i8 %ld1730.i, 1
  %op1739.i6703 = and i8 %64, %ld1734.i
  store i8 %op1739.i6703, ptr inttoptr (i64 1415659455176 to ptr), align 8
  store i8 %op1739.i6703, ptr inttoptr (i64 1415659455177 to ptr), align 1
  %ld1758.i = load i8, ptr inttoptr (i64 1415659455170 to ptr), align 2
  %ld1762.i = load i8, ptr inttoptr (i64 1415659455176 to ptr), align 8
  %65 = or i8 %ld1762.i, %ld1758.i
  %op1767.i6704 = and i8 %65, 1
  store i8 %op1767.i6704, ptr inttoptr (i64 1415659455178 to ptr), align 2
  store i8 %op1767.i6704, ptr inttoptr (i64 1415659455179 to ptr), align 1
  %ld1786.i = load i8, ptr inttoptr (i64 1415659455160 to ptr), align 8
  %ld1790.i = load i8, ptr inttoptr (i64 1415659455158 to ptr), align 2
  %66 = and i8 %ld1786.i, 1
  %op1795.i6705 = and i8 %66, %ld1790.i
  store i8 %op1795.i6705, ptr inttoptr (i64 1415659455180 to ptr), align 4
  store i8 %op1795.i6705, ptr inttoptr (i64 1415659455181 to ptr), align 1
  %ld1814.i = load i8, ptr inttoptr (i64 1415659455172 to ptr), align 4
  %ld1818.i = load i8, ptr inttoptr (i64 1415659455180 to ptr), align 4
  %67 = or i8 %ld1818.i, %ld1814.i
  %op1823.i6706 = and i8 %67, 1
  store i8 %op1823.i6706, ptr inttoptr (i64 1415659455182 to ptr), align 2
  store i8 %op1823.i6706, ptr inttoptr (i64 1415659455183 to ptr), align 1
  %ld1842.i = load i8, ptr inttoptr (i64 1415659455182 to ptr), align 2
  %ld1846.i = load i8, ptr inttoptr (i64 1415659455178 to ptr), align 2
  %68 = or i8 %ld1846.i, %ld1842.i
  %ld1854.i = load i8, ptr inttoptr (i64 1415659455174 to ptr), align 2
  %op1851.i67076709 = or i8 %68, %ld1854.i
  %op1859.i6708 = and i8 %op1851.i67076709, 1
  store i8 %op1859.i6708, ptr inttoptr (i64 1415659455184 to ptr), align 16
  store i8 %op1859.i6708, ptr inttoptr (i64 1415659455185 to ptr), align 1
  %ld1878.i = load i8, ptr inttoptr (i64 1415659455134 to ptr), align 2
  %69 = and i8 %ld1878.i, 1
  store i8 %69, ptr inttoptr (i64 1415659455186 to ptr), align 2
  store i8 %69, ptr inttoptr (i64 1415659455187 to ptr), align 1
  %ld1898.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %ld1902.i = load i8, ptr inttoptr (i64 1415659455034 to ptr), align 2
  %70 = xor i8 %ld1902.i, %ld1898.i
  %71 = and i8 %70, 63
  %cmp1907.i = icmp eq i8 %71, 0
  %t1910.i = zext i1 %cmp1907.i to i8
  store i8 %t1910.i, ptr inttoptr (i64 1415659455188 to ptr), align 4
  store i8 %t1910.i, ptr inttoptr (i64 1415659455189 to ptr), align 1
  %ld1926.i = load i8, ptr inttoptr (i64 1415659455188 to ptr), align 4
  %72 = and i8 %ld1926.i, 1
  store i8 %72, ptr inttoptr (i64 1415659455190 to ptr), align 2
  store i8 %72, ptr inttoptr (i64 1415659455191 to ptr), align 1
  %ld1946.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %ld1950.i = load i8, ptr inttoptr (i64 1415659455036 to ptr), align 4
  %73 = xor i8 %ld1950.i, %ld1946.i
  %74 = and i8 %73, 63
  %cmp1955.i = icmp eq i8 %74, 0
  %t1958.i = zext i1 %cmp1955.i to i8
  store i8 %t1958.i, ptr inttoptr (i64 1415659455192 to ptr), align 8
  store i8 %t1958.i, ptr inttoptr (i64 1415659455193 to ptr), align 1
  %ld1974.i = load i8, ptr inttoptr (i64 1415659455192 to ptr), align 8
  %75 = and i8 %ld1974.i, 1
  store i8 %75, ptr inttoptr (i64 1415659455194 to ptr), align 2
  store i8 %75, ptr inttoptr (i64 1415659455195 to ptr), align 1
  %ld1994.i = load i8, ptr inttoptr (i64 1415659455194 to ptr), align 2
  %76 = and i8 %ld1994.i, 1
  %77 = xor i8 %76, 1
  store i8 %77, ptr inttoptr (i64 1415659455196 to ptr), align 4
  store i8 %77, ptr inttoptr (i64 1415659455197 to ptr), align 1
  %ld2017.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %ld2021.i = load i8, ptr inttoptr (i64 1415659455040 to ptr), align 64
  %78 = xor i8 %ld2021.i, %ld2017.i
  %79 = and i8 %78, 63
  %cmp2026.i = icmp eq i8 %79, 0
  %t2029.i = zext i1 %cmp2026.i to i8
  store i8 %t2029.i, ptr inttoptr (i64 1415659455198 to ptr), align 2
  store i8 %t2029.i, ptr inttoptr (i64 1415659455199 to ptr), align 1
  %ld2045.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %ld2049.i = load i8, ptr inttoptr (i64 1415659455038 to ptr), align 2
  %80 = xor i8 %ld2049.i, %ld2045.i
  %81 = and i8 %80, 63
  %cmp2054.i = icmp eq i8 %81, 0
  %t2057.i = zext i1 %cmp2054.i to i8
  store i8 %t2057.i, ptr inttoptr (i64 1415659455200 to ptr), align 32
  store i8 %t2057.i, ptr inttoptr (i64 1415659455201 to ptr), align 1
  %ld2073.i = load i8, ptr inttoptr (i64 1415659455200 to ptr), align 32
  %ld2077.i = load i8, ptr inttoptr (i64 1415659455198 to ptr), align 2
  %82 = or i8 %ld2077.i, %ld2073.i
  %op2082.i6710 = and i8 %82, 1
  store i8 %op2082.i6710, ptr inttoptr (i64 1415659455202 to ptr), align 2
  store i8 %op2082.i6710, ptr inttoptr (i64 1415659455203 to ptr), align 1
  %ld2101.i = load i8, ptr inttoptr (i64 1415659455202 to ptr), align 2
  %83 = and i8 %ld2101.i, 1
  store i8 %83, ptr inttoptr (i64 1415659455204 to ptr), align 4
  store i8 %83, ptr inttoptr (i64 1415659455205 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456637 to ptr), align 1
  %ld2131.i = load i8, ptr inttoptr (i64 1415659455204 to ptr), align 4
  %cmp2134.i.not = trunc i8 %ld2131.i to i1
  br i1 %cmp2134.i.not, label %ifend.i, label %ifend2211.i

ifend.i:                                          ; preds = %t_end1546.i
  %ld2138.i = load i8, ptr inttoptr (i64 1415659455010 to ptr), align 2
  %84 = and i8 %ld2138.i, 1
  store i8 %84, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 %84, ptr inttoptr (i64 1415659456638 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456637 to ptr), align 1
  %ld2213.i.pre = load i8, ptr inttoptr (i64 1415659455204 to ptr), align 4
  br label %ifend2211.i

ifend2211.i:                                      ; preds = %t_end1546.i, %ifend.i
  %ld2213.i = phi i8 [ %ld2213.i.pre, %ifend.i ], [ %ld2131.i, %t_end1546.i ]
  %component_top_id_id2164.i.0 = phi i64 [ 3356952633707275056, %ifend.i ], [ 0, %t_end1546.i ]
  %component_id_id2164.i.0 = phi i64 [ 163, %ifend.i ], [ 0, %t_end1546.i ]
  %vid2164.i.0 = phi i8 [ %84, %ifend.i ], [ 0, %t_end1546.i ]
  %ld2217.i = load i8, ptr inttoptr (i64 1415659455066 to ptr), align 2
  %85 = and i8 %ld2213.i, 1
  %op2222.i6711 = and i8 %85, %ld2217.i
  store i8 %op2222.i6711, ptr inttoptr (i64 1415659455206 to ptr), align 2
  store i8 %op2222.i6711, ptr inttoptr (i64 1415659455207 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456435 to ptr), align 1
  %ld2251.i = load i8, ptr inttoptr (i64 1415659455206 to ptr), align 2
  %86 = and i8 %ld2251.i, 1
  %cmp2254.i.not = icmp eq i8 %86, 0
  br i1 %cmp2254.i.not, label %ifend2339.i, label %ifend2298.i

ifend2298.i:                                      ; preds = %ifend2211.i
  %ld2260.i = load i8, ptr inttoptr (i64 1415659455012 to ptr), align 4
  %87 = and i8 %ld2260.i, 31
  store i8 %87, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 %87, ptr inttoptr (i64 1415659456436 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456435 to ptr), align 1
  br label %ifend2339.i

ifend2339.i:                                      ; preds = %ifend2211.i, %ifend2298.i
  %component_top_id_id1966.i.0 = phi i64 [ 3356952633707275056, %ifend2298.i ], [ 0, %ifend2211.i ]
  %component_id_id1966.i.0 = phi i64 [ 160, %ifend2298.i ], [ 0, %ifend2211.i ]
  %vid1966.i.0 = phi i8 [ %87, %ifend2298.i ], [ 0, %ifend2211.i ]
  %ld2341.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %88 = and i8 %ld2341.i, 63
  %ld2345.i = load i8, ptr inttoptr (i64 1415659455042 to ptr), align 2
  %89 = and i8 %ld2345.i, 1
  %cmp2350.i = icmp eq i8 %88, %89
  %t2353.i = zext i1 %cmp2350.i to i8
  store i8 %t2353.i, ptr inttoptr (i64 1415659455208 to ptr), align 8
  store i8 %t2353.i, ptr inttoptr (i64 1415659455209 to ptr), align 1
  %ld2369.i = load i8, ptr inttoptr (i64 1415659455208 to ptr), align 8
  %90 = and i8 %ld2369.i, 1
  store i8 %90, ptr inttoptr (i64 1415659455210 to ptr), align 2
  store i8 %90, ptr inttoptr (i64 1415659455211 to ptr), align 1
  %ld2389.i = load i8, ptr inttoptr (i64 1415659455210 to ptr), align 2
  %91 = and i8 %ld2389.i, 1
  %92 = xor i8 %91, 1
  store i8 %92, ptr inttoptr (i64 1415659455212 to ptr), align 4
  store i8 %92, ptr inttoptr (i64 1415659455213 to ptr), align 1
  %ld2412.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %93 = and i8 %ld2412.i, 63
  %cmp2416.i = icmp eq i8 %93, 0
  %t2419.i = zext i1 %cmp2416.i to i8
  store i8 %t2419.i, ptr inttoptr (i64 1415659455214 to ptr), align 2
  store i8 %t2419.i, ptr inttoptr (i64 1415659455215 to ptr), align 1
  %ld2435.i = load i8, ptr inttoptr (i64 1415659455214 to ptr), align 2
  %94 = and i8 %ld2435.i, 1
  store i8 %94, ptr inttoptr (i64 1415659455216 to ptr), align 16
  store i8 %94, ptr inttoptr (i64 1415659455217 to ptr), align 1
  %ld2455.i = load i8, ptr inttoptr (i64 1415659455216 to ptr), align 16
  %95 = and i8 %ld2455.i, 1
  %96 = xor i8 %95, 1
  store i8 %96, ptr inttoptr (i64 1415659455218 to ptr), align 2
  store i8 %96, ptr inttoptr (i64 1415659455219 to ptr), align 1
  %ld2478.i = load i32, ptr inttoptr (i64 1415659455044 to ptr), align 4
  store i32 %ld2478.i, ptr inttoptr (i64 1415659455220 to ptr), align 4
  store i32 %ld2478.i, ptr inttoptr (i64 1415659455224 to ptr), align 8
  %ld2498.i = load i32, ptr inttoptr (i64 1415659455220 to ptr), align 4
  %97 = lshr i32 %ld2498.i, 21
  %98 = trunc i32 %97 to i8
  %t2506.i = and i8 %98, 31
  store i8 %t2506.i, ptr inttoptr (i64 1415659455228 to ptr), align 4
  store i8 %t2506.i, ptr inttoptr (i64 1415659455229 to ptr), align 1
  %ld2522.i = load i8, ptr inttoptr (i64 1415659455228 to ptr), align 4
  %99 = and i8 %ld2522.i, 1
  store i8 %99, ptr inttoptr (i64 1415659455230 to ptr), align 2
  store i8 %99, ptr inttoptr (i64 1415659455231 to ptr), align 1
  %ld2543.i = load i8, ptr inttoptr (i64 1415659455228 to ptr), align 4
  %100 = shl i8 %ld2543.i, 2
  %101 = and i8 %100, 124
  %t2550.i = zext nneg i8 %101 to i32
  store i32 %t2550.i, ptr inttoptr (i64 1415659455232 to ptr), align 256
  store i32 %t2550.i, ptr inttoptr (i64 1415659455236 to ptr), align 4
  %ld2566.i = load i32, ptr inttoptr (i64 1415659455220 to ptr), align 4
  %102 = lshr i32 %ld2566.i, 16
  %103 = trunc i32 %102 to i8
  %t2574.i = and i8 %103, 31
  store i8 %t2574.i, ptr inttoptr (i64 1415659455240 to ptr), align 8
  store i8 %t2574.i, ptr inttoptr (i64 1415659455241 to ptr), align 1
  %ld2590.i = load i8, ptr inttoptr (i64 1415659455240 to ptr), align 8
  %104 = and i8 %ld2590.i, 31
  store i8 %104, ptr inttoptr (i64 1415659455242 to ptr), align 2
  store i8 %104, ptr inttoptr (i64 1415659455243 to ptr), align 1
  %ld2610.i = load i8, ptr inttoptr (i64 1415659455212 to ptr), align 4
  %105 = and i8 %ld2610.i, 1
  %cmp2616.i.not = icmp eq i8 %105, 0
  br i1 %cmp2616.i.not, label %t_else2620.i, label %t_end2621.i

t_else2620.i:                                     ; preds = %ifend2339.i
  %ld2623.i = load i8, ptr inttoptr (i64 1415659455242 to ptr), align 2
  %106 = and i8 %ld2623.i, 7
  %m2625.i = zext nneg i8 %106 to i64
  br label %t_end2621.i

t_end2621.i:                                      ; preds = %ifend2339.i, %t_else2620.i
  %cnd2630.i = phi i64 [ %m2625.i, %t_else2620.i ], [ 8, %ifend2339.i ]
  %cmp2632.i = icmp eq i64 %cnd2630.i, 0
  %t2638.i = zext i1 %cmp2632.i to i8
  store i8 %t2638.i, ptr inttoptr (i64 1415659455244 to ptr), align 4
  store i8 %t2638.i, ptr inttoptr (i64 1415659455245 to ptr), align 1
  %cmp2645.i = icmp eq i64 %cnd2630.i, 1
  %t2651.i = zext i1 %cmp2645.i to i8
  store i8 %t2651.i, ptr inttoptr (i64 1415659455246 to ptr), align 2
  store i8 %t2651.i, ptr inttoptr (i64 1415659455247 to ptr), align 1
  %cmp2658.i = icmp eq i64 %cnd2630.i, 2
  %t2664.i = zext i1 %cmp2658.i to i8
  store i8 %t2664.i, ptr inttoptr (i64 1415659457302 to ptr), align 2
  %cmp2666.i = icmp eq i64 %cnd2630.i, 3
  %t2672.i = zext i1 %cmp2666.i to i8
  store i8 %t2672.i, ptr inttoptr (i64 1415659457303 to ptr), align 1
  %cmp2674.i = icmp eq i64 %cnd2630.i, 4
  %t2680.i = zext i1 %cmp2674.i to i8
  store i8 %t2680.i, ptr inttoptr (i64 1415659457304 to ptr), align 8
  %cmp2682.i = icmp eq i64 %cnd2630.i, 5
  %t2688.i = zext i1 %cmp2682.i to i8
  store i8 %t2688.i, ptr inttoptr (i64 1415659457305 to ptr), align 1
  %cmp2690.i = icmp eq i64 %cnd2630.i, 6
  %t2696.i = zext i1 %cmp2690.i to i8
  store i8 %t2696.i, ptr inttoptr (i64 1415659457306 to ptr), align 2
  %cmp2698.i = icmp eq i64 %cnd2630.i, 7
  %t2704.i = zext i1 %cmp2698.i to i8
  store i8 %t2704.i, ptr inttoptr (i64 1415659457307 to ptr), align 1
  %ld2706.i = load i8, ptr inttoptr (i64 1415659455240 to ptr), align 8
  %107 = and i8 %ld2706.i, 31
  store i8 %107, ptr inttoptr (i64 1415659455248 to ptr), align 16
  store i8 %107, ptr inttoptr (i64 1415659455249 to ptr), align 1
  %ld2726.i = load i8, ptr inttoptr (i64 1415659455184 to ptr), align 16
  %108 = and i8 %ld2726.i, 1
  %cmp2729.i.not = icmp eq i8 %108, 0
  br i1 %cmp2729.i.not, label %ifend2814.i, label %then2732.i

then2732.i:                                       ; preds = %t_end2621.i
  %ld2735.i = load i8, ptr inttoptr (i64 1415659455248 to ptr), align 16
  %109 = and i8 %ld2735.i, 31
  %cmp2756.i.not = icmp eq i8 %vid1966.i.0, %109
  %or.cond = select i1 %cmp2254.i.not, i1 true, i1 %cmp2756.i.not
  br i1 %or.cond, label %ifend2773.i, label %then2762.i

then2762.i:                                       ; preds = %then2732.i
  %z2752.i = zext nneg i8 %109 to i64
  %z2749.i = zext nneg i8 %vid1966.i.0 to i64
  store i64 %component_id_id1966.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 125, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1966.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 8646075408652802908, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 217, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z2749.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z2752.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend2773.i

ifend2773.i:                                      ; preds = %then2732.i, %then2762.i
  %op2782.i6712 = or i8 %109, %vid1966.i.0
  store i8 %109, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 %109, ptr inttoptr (i64 1415659456432 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456431 to ptr), align 1
  br label %ifend2814.i

ifend2814.i:                                      ; preds = %t_end2621.i, %ifend2773.i
  %component_top_id_id1966.i.1 = phi i64 [ 8646075408652802908, %ifend2773.i ], [ %component_top_id_id1966.i.0, %t_end2621.i ]
  %component_id_id1966.i.1 = phi i64 [ 125, %ifend2773.i ], [ %component_id_id1966.i.0, %t_end2621.i ]
  %vid1966.i.1 = phi i8 [ %op2782.i6712, %ifend2773.i ], [ %vid1966.i.0, %t_end2621.i ]
  %ld2816.i = load i8, ptr inttoptr (i64 1415659455240 to ptr), align 8
  %110 = and i8 %ld2816.i, 31
  store i8 %110, ptr inttoptr (i64 1415659455250 to ptr), align 2
  store i8 %110, ptr inttoptr (i64 1415659455251 to ptr), align 1
  %ld2836.i = load i8, ptr inttoptr (i64 1415659455110 to ptr), align 2
  %111 = and i8 %ld2836.i, 1
  %cmp2839.i.not = icmp eq i8 %111, 0
  br i1 %cmp2839.i.not, label %ifend2924.i, label %then2842.i

then2842.i:                                       ; preds = %ifend2814.i
  %ld2845.i = load i8, ptr inttoptr (i64 1415659455250 to ptr), align 2
  %112 = and i8 %ld2845.i, 31
  %cmp2853.i.not = icmp eq i64 %component_id_id1966.i.1, 0
  %cmp2866.i.not = icmp eq i8 %vid1966.i.1, %112
  %or.cond7007 = select i1 %cmp2853.i.not, i1 true, i1 %cmp2866.i.not
  br i1 %or.cond7007, label %ifend2883.i, label %then2872.i

then2872.i:                                       ; preds = %then2842.i
  %z2862.i = zext nneg i8 %112 to i64
  %z2859.i = zext nneg i8 %vid1966.i.1 to i64
  store i64 %component_id_id1966.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 90, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1966.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4400738755849479578, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 217, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z2859.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z2862.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend2883.i

ifend2883.i:                                      ; preds = %then2842.i, %then2872.i
  %op2892.i6713 = or i8 %112, %vid1966.i.1
  store i8 %112, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 %112, ptr inttoptr (i64 1415659456434 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456433 to ptr), align 1
  br label %ifend2924.i

ifend2924.i:                                      ; preds = %ifend2814.i, %ifend2883.i
  %component_top_id_id1966.i.2 = phi i64 [ 4400738755849479578, %ifend2883.i ], [ %component_top_id_id1966.i.1, %ifend2814.i ]
  %component_id_id1966.i.2 = phi i64 [ 90, %ifend2883.i ], [ %component_id_id1966.i.1, %ifend2814.i ]
  %vid1966.i.2 = phi i8 [ %op2892.i6713, %ifend2883.i ], [ %vid1966.i.1, %ifend2814.i ]
  %ld2926.i = load i8, ptr inttoptr (i64 1415659455240 to ptr), align 8
  %113 = shl i8 %ld2926.i, 2
  %114 = and i8 %113, 124
  %t2933.i = zext nneg i8 %114 to i32
  store i32 %t2933.i, ptr inttoptr (i64 1415659455252 to ptr), align 4
  store i32 %t2933.i, ptr inttoptr (i64 1415659455256 to ptr), align 8
  %ld2949.i = load i32, ptr inttoptr (i64 1415659455220 to ptr), align 4
  %115 = lshr i32 %ld2949.i, 11
  %116 = trunc i32 %115 to i8
  %t2957.i = and i8 %116, 31
  store i8 %t2957.i, ptr inttoptr (i64 1415659455260 to ptr), align 4
  store i8 %t2957.i, ptr inttoptr (i64 1415659455261 to ptr), align 1
  %ld2973.i = load i8, ptr inttoptr (i64 1415659455260 to ptr), align 4
  %117 = and i8 %ld2973.i, 31
  store i8 %117, ptr inttoptr (i64 1415659455262 to ptr), align 2
  store i8 %117, ptr inttoptr (i64 1415659455263 to ptr), align 1
  %ld2993.i = load i8, ptr inttoptr (i64 1415659455262 to ptr), align 2
  %118 = and i8 %ld2993.i, 1
  store i8 %118, ptr inttoptr (i64 1415659455264 to ptr), align 32
  store i8 %118, ptr inttoptr (i64 1415659455265 to ptr), align 1
  %ld3016.i = load i8, ptr inttoptr (i64 1415659455264 to ptr), align 32
  %119 = and i8 %ld3016.i, 1
  %t3030.i = xor i8 %119, 1
  store i8 %t3030.i, ptr inttoptr (i64 1415659455266 to ptr), align 2
  store i8 %t3030.i, ptr inttoptr (i64 1415659455267 to ptr), align 1
  store i8 %119, ptr inttoptr (i64 1415659455268 to ptr), align 4
  store i8 %119, ptr inttoptr (i64 1415659455269 to ptr), align 1
  %ld3052.i = load i8, ptr inttoptr (i64 1415659455260 to ptr), align 4
  %120 = and i8 %ld3052.i, 31
  store i8 %120, ptr inttoptr (i64 1415659455270 to ptr), align 2
  store i8 %120, ptr inttoptr (i64 1415659455271 to ptr), align 1
  %ld3072.i = load i8, ptr inttoptr (i64 1415659455260 to ptr), align 4
  %121 = and i8 %ld3072.i, 31
  store i8 %121, ptr inttoptr (i64 1415659455272 to ptr), align 8
  store i8 %121, ptr inttoptr (i64 1415659455273 to ptr), align 1
  %ld3092.i = load i8, ptr inttoptr (i64 1415659455260 to ptr), align 4
  %122 = and i8 %ld3092.i, 31
  store i8 %122, ptr inttoptr (i64 1415659455274 to ptr), align 2
  store i8 %122, ptr inttoptr (i64 1415659455275 to ptr), align 1
  %ld3112.i = load i8, ptr inttoptr (i64 1415659455260 to ptr), align 4
  %123 = and i8 %ld3112.i, 31
  store i8 %123, ptr inttoptr (i64 1415659455276 to ptr), align 4
  store i8 %123, ptr inttoptr (i64 1415659455277 to ptr), align 1
  %ld3132.i = load i8, ptr inttoptr (i64 1415659455194 to ptr), align 2
  %124 = and i8 %ld3132.i, 1
  %cmp3135.i.not = icmp eq i8 %124, 0
  br i1 %cmp3135.i.not, label %ifend3220.i, label %then3138.i

then3138.i:                                       ; preds = %ifend2924.i
  %ld3141.i = load i8, ptr inttoptr (i64 1415659455276 to ptr), align 4
  %125 = and i8 %ld3141.i, 31
  %cmp3149.i.not = icmp eq i64 %component_id_id1966.i.2, 0
  %cmp3162.i.not = icmp eq i8 %vid1966.i.2, %125
  %or.cond7008 = select i1 %cmp3149.i.not, i1 true, i1 %cmp3162.i.not
  br i1 %or.cond7008, label %ifend3179.i, label %then3168.i

then3168.i:                                       ; preds = %then3138.i
  %z3158.i = zext nneg i8 %125 to i64
  %z3155.i = zext nneg i8 %vid1966.i.2 to i64
  store i64 %component_id_id1966.i.2, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 211, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1966.i.2, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 904516735847590490, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 217, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z3155.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z3158.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend3179.i

ifend3179.i:                                      ; preds = %then3138.i, %then3168.i
  %op3188.i6714 = or i8 %125, %vid1966.i.2
  store i8 %125, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 %125, ptr inttoptr (i64 1415659456438 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456437 to ptr), align 1
  br label %ifend3220.i

ifend3220.i:                                      ; preds = %ifend2924.i, %ifend3179.i
  %component_top_id_id1966.i.3 = phi i64 [ 904516735847590490, %ifend3179.i ], [ %component_top_id_id1966.i.2, %ifend2924.i ]
  %component_id_id1966.i.3 = phi i64 [ 211, %ifend3179.i ], [ %component_id_id1966.i.2, %ifend2924.i ]
  %vid1966.i.3 = phi i8 [ %op3188.i6714, %ifend3179.i ], [ %vid1966.i.2, %ifend2924.i ]
  %ld3222.i = load i32, ptr inttoptr (i64 1415659455220 to ptr), align 4
  %126 = lshr i32 %ld3222.i, 6
  %127 = trunc i32 %126 to i8
  %t3230.i = and i8 %127, 31
  store i8 %t3230.i, ptr inttoptr (i64 1415659455278 to ptr), align 2
  store i8 %t3230.i, ptr inttoptr (i64 1415659455279 to ptr), align 1
  %ld3246.i = load i8, ptr inttoptr (i64 1415659455278 to ptr), align 2
  %128 = and i8 %ld3246.i, 31
  store i8 %128, ptr inttoptr (i64 1415659455280 to ptr), align 16
  store i8 %128, ptr inttoptr (i64 1415659455281 to ptr), align 1
  %ld3266.i = load i8, ptr inttoptr (i64 1415659455278 to ptr), align 2
  %129 = and i8 %ld3266.i, 31
  store i8 %129, ptr inttoptr (i64 1415659455282 to ptr), align 2
  store i8 %129, ptr inttoptr (i64 1415659455283 to ptr), align 1
  %ld3286.i = load i8, ptr inttoptr (i64 1415659455282 to ptr), align 2
  %130 = and i8 %ld3286.i, 1
  store i8 %130, ptr inttoptr (i64 1415659455284 to ptr), align 4
  store i8 %130, ptr inttoptr (i64 1415659455285 to ptr), align 1
  %ld3309.i = load i8, ptr inttoptr (i64 1415659455278 to ptr), align 2
  %131 = and i8 %ld3309.i, 31
  store i8 %131, ptr inttoptr (i64 1415659455286 to ptr), align 2
  store i8 %131, ptr inttoptr (i64 1415659455287 to ptr), align 1
  %ld3329.i = load i8, ptr inttoptr (i64 1415659455286 to ptr), align 2
  %132 = lshr i8 %ld3329.i, 3
  %133 = and i8 %132, 3
  store i8 %133, ptr inttoptr (i64 1415659455288 to ptr), align 8
  store i8 %133, ptr inttoptr (i64 1415659455289 to ptr), align 1
  %ld3353.i = load i32, ptr inttoptr (i64 1415659455220 to ptr), align 4
  %134 = and i32 %ld3353.i, 67108863
  store i32 %134, ptr inttoptr (i64 1415659455290 to ptr), align 2
  store i32 %134, ptr inttoptr (i64 1415659455294 to ptr), align 2
  %ld3376.i = load i32, ptr inttoptr (i64 1415659455290 to ptr), align 2
  %135 = and i32 %ld3376.i, 67108863
  store i32 %135, ptr inttoptr (i64 1415659455298 to ptr), align 2
  store i32 %135, ptr inttoptr (i64 1415659455302 to ptr), align 2
  %ld3396.i = load i32, ptr inttoptr (i64 1415659455298 to ptr), align 2
  %136 = shl i32 %ld3396.i, 2
  %137 = and i32 %136, 268435452
  store i32 %137, ptr inttoptr (i64 1415659455306 to ptr), align 2
  store i32 %137, ptr inttoptr (i64 1415659455310 to ptr), align 2
  store i32 0, ptr inttoptr (i64 1415659455891 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455890 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659455895 to ptr), align 1
  %ld3429.i = load i8, ptr inttoptr (i64 1415659455204 to ptr), align 4
  %138 = and i8 %ld3429.i, 1
  %cmp3432.i.not = icmp eq i8 %138, 0
  br i1 %cmp3432.i.not, label %ifend3517.i, label %ifend3476.i

ifend3476.i:                                      ; preds = %ifend3220.i
  %ld3438.i = load i32, ptr inttoptr (i64 1415659455306 to ptr), align 2
  store i32 %ld3438.i, ptr inttoptr (i64 1415659455891 to ptr), align 1
  store i32 %ld3438.i, ptr inttoptr (i64 1415659455896 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659455890 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455895 to ptr), align 1
  br label %ifend3517.i

ifend3517.i:                                      ; preds = %ifend3220.i, %ifend3476.i
  %component_top_id_id1427.i.0 = phi i64 [ 3356952633707275056, %ifend3476.i ], [ 0, %ifend3220.i ]
  %component_id_id1427.i.0 = phi i64 [ 164, %ifend3476.i ], [ 0, %ifend3220.i ]
  %vid1427.i.0 = phi i32 [ %ld3438.i, %ifend3476.i ], [ 0, %ifend3220.i ]
  %ld3519.i = load i32, ptr inttoptr (i64 1415659455220 to ptr), align 4
  %t3526.i = trunc i32 %ld3519.i to i16
  store i16 %t3526.i, ptr inttoptr (i64 1415659455314 to ptr), align 2
  store i16 %t3526.i, ptr inttoptr (i64 1415659455316 to ptr), align 4
  %ld3542.i = load i16, ptr inttoptr (i64 1415659455314 to ptr), align 2
  store i16 %ld3542.i, ptr inttoptr (i64 1415659455318 to ptr), align 2
  store i16 %ld3542.i, ptr inttoptr (i64 1415659455320 to ptr), align 8
  %ld3562.i = load i16, ptr inttoptr (i64 1415659455318 to ptr), align 2
  store i16 %ld3562.i, ptr inttoptr (i64 1415659455322 to ptr), align 2
  store i16 %ld3562.i, ptr inttoptr (i64 1415659455324 to ptr), align 4
  %ld3582.i = load i16, ptr inttoptr (i64 1415659455322 to ptr), align 2
  %z3583.i = zext i16 %ld3582.i to i32
  %ld3586.i = load i16, ptr inttoptr (i64 1415659454748 to ptr), align 4
  %z3587.i = zext i16 %ld3586.i to i32
  %shl3590.i = shl nuw i32 %z3587.i, 16
  %op3594.i = or disjoint i32 %shl3590.i, %z3583.i
  store i32 %op3594.i, ptr inttoptr (i64 1415659455326 to ptr), align 2
  store i32 %op3594.i, ptr inttoptr (i64 1415659455330 to ptr), align 2
  %ld3613.i = load i16, ptr inttoptr (i64 1415659455322 to ptr), align 2
  %139 = lshr i16 %ld3613.i, 15
  %t3621.i = trunc nuw nsw i16 %139 to i8
  store i8 %t3621.i, ptr inttoptr (i64 1415659455334 to ptr), align 2
  store i8 %t3621.i, ptr inttoptr (i64 1415659455335 to ptr), align 1
  %ld3637.i = load i8, ptr inttoptr (i64 1415659455334 to ptr), align 2
  %140 = and i8 %ld3637.i, 1
  %cmp3643.i = icmp eq i8 %140, 0
  br i1 %cmp3643.i, label %t_then3646.i, label %t_else3647.i

t_then3646.i:                                     ; preds = %ifend3517.i
  %ld3650.i = load i16, ptr inttoptr (i64 1415659455322 to ptr), align 2
  %141 = zext i16 %ld3650.i to i32
  br label %t_end3648.i

t_else3647.i:                                     ; preds = %ifend3517.i
  %ld3654.i = load i32, ptr inttoptr (i64 1415659455326 to ptr), align 2
  br label %t_end3648.i

t_end3648.i:                                      ; preds = %t_else3647.i, %t_then3646.i
  %cnd3659.i = phi i32 [ %141, %t_then3646.i ], [ %ld3654.i, %t_else3647.i ]
  store i32 %cnd3659.i, ptr inttoptr (i64 1415659455336 to ptr), align 8
  store i32 %cnd3659.i, ptr inttoptr (i64 1415659455340 to ptr), align 4
  %ld3677.i = load i32, ptr inttoptr (i64 1415659455336 to ptr), align 8
  %shl3681.i = shl i32 %ld3677.i, 2
  store i32 %shl3681.i, ptr inttoptr (i64 1415659455344 to ptr), align 16
  store i32 %shl3681.i, ptr inttoptr (i64 1415659455348 to ptr), align 4
  %ld3700.i = load i16, ptr inttoptr (i64 1415659455314 to ptr), align 2
  store i16 %ld3700.i, ptr inttoptr (i64 1415659455352 to ptr), align 8
  store i16 %ld3700.i, ptr inttoptr (i64 1415659455354 to ptr), align 2
  %ld3720.i = load i16, ptr inttoptr (i64 1415659455352 to ptr), align 8
  store i16 %ld3720.i, ptr inttoptr (i64 1415659455356 to ptr), align 4
  store i16 %ld3720.i, ptr inttoptr (i64 1415659455358 to ptr), align 2
  %ld3740.i = load i16, ptr inttoptr (i64 1415659455356 to ptr), align 4
  %z3741.i = zext i16 %ld3740.i to i32
  %ld3744.i = load i16, ptr inttoptr (i64 1415659454752 to ptr), align 32
  %z3745.i = zext i16 %ld3744.i to i32
  %shl3748.i = shl nuw i32 %z3745.i, 16
  %op3752.i = or disjoint i32 %shl3748.i, %z3741.i
  store i32 %op3752.i, ptr inttoptr (i64 1415659455360 to ptr), align 128
  store i32 %op3752.i, ptr inttoptr (i64 1415659455364 to ptr), align 4
  %ld3771.i = load i16, ptr inttoptr (i64 1415659455356 to ptr), align 4
  %142 = lshr i16 %ld3771.i, 15
  %t3779.i = trunc nuw nsw i16 %142 to i8
  store i8 %t3779.i, ptr inttoptr (i64 1415659455368 to ptr), align 8
  store i8 %t3779.i, ptr inttoptr (i64 1415659455369 to ptr), align 1
  %ld3795.i = load i8, ptr inttoptr (i64 1415659455368 to ptr), align 8
  %143 = and i8 %ld3795.i, 1
  %cmp3801.i = icmp eq i8 %143, 0
  br i1 %cmp3801.i, label %t_then3804.i, label %t_else3805.i

t_then3804.i:                                     ; preds = %t_end3648.i
  %ld3808.i = load i16, ptr inttoptr (i64 1415659455356 to ptr), align 4
  %144 = zext i16 %ld3808.i to i32
  br label %t_end3806.i

t_else3805.i:                                     ; preds = %t_end3648.i
  %ld3812.i = load i32, ptr inttoptr (i64 1415659455360 to ptr), align 128
  br label %t_end3806.i

t_end3806.i:                                      ; preds = %t_else3805.i, %t_then3804.i
  %cnd3817.i = phi i32 [ %144, %t_then3804.i ], [ %ld3812.i, %t_else3805.i ]
  store i32 %cnd3817.i, ptr inttoptr (i64 1415659455370 to ptr), align 2
  store i32 %cnd3817.i, ptr inttoptr (i64 1415659455374 to ptr), align 2
  %ld3835.i = load i32, ptr inttoptr (i64 1415659455370 to ptr), align 2
  %shl3839.i = shl i32 %ld3835.i, 2
  store i32 %shl3839.i, ptr inttoptr (i64 1415659455378 to ptr), align 2
  store i32 %shl3839.i, ptr inttoptr (i64 1415659455382 to ptr), align 2
  %ld3858.i = load i16, ptr inttoptr (i64 1415659455314 to ptr), align 2
  store i16 %ld3858.i, ptr inttoptr (i64 1415659455386 to ptr), align 2
  store i16 %ld3858.i, ptr inttoptr (i64 1415659455388 to ptr), align 4
  %ld3878.i = load i16, ptr inttoptr (i64 1415659455386 to ptr), align 2
  store i16 %ld3878.i, ptr inttoptr (i64 1415659455390 to ptr), align 2
  store i16 %ld3878.i, ptr inttoptr (i64 1415659455392 to ptr), align 32
  %ld3898.i = load i16, ptr inttoptr (i64 1415659455390 to ptr), align 2
  %z3899.i = zext i16 %ld3898.i to i32
  %ld3902.i = load i16, ptr inttoptr (i64 1415659454768 to ptr), align 16
  %z3903.i = zext i16 %ld3902.i to i32
  %shl3906.i = shl nuw i32 %z3903.i, 16
  %op3910.i = or disjoint i32 %shl3906.i, %z3899.i
  store i32 %op3910.i, ptr inttoptr (i64 1415659455394 to ptr), align 2
  store i32 %op3910.i, ptr inttoptr (i64 1415659455398 to ptr), align 2
  %ld3929.i = load i16, ptr inttoptr (i64 1415659455390 to ptr), align 2
  %145 = lshr i16 %ld3929.i, 15
  %t3937.i = trunc nuw nsw i16 %145 to i8
  store i8 %t3937.i, ptr inttoptr (i64 1415659455402 to ptr), align 2
  store i8 %t3937.i, ptr inttoptr (i64 1415659455403 to ptr), align 1
  %ld3953.i = load i8, ptr inttoptr (i64 1415659455402 to ptr), align 2
  %146 = and i8 %ld3953.i, 1
  %cmp3959.i = icmp eq i8 %146, 0
  br i1 %cmp3959.i, label %t_then3962.i, label %t_else3963.i

t_then3962.i:                                     ; preds = %t_end3806.i
  %ld3966.i = load i16, ptr inttoptr (i64 1415659455390 to ptr), align 2
  %147 = zext i16 %ld3966.i to i32
  br label %t_end3964.i

t_else3963.i:                                     ; preds = %t_end3806.i
  %ld3970.i = load i32, ptr inttoptr (i64 1415659455394 to ptr), align 2
  br label %t_end3964.i

t_end3964.i:                                      ; preds = %t_else3963.i, %t_then3962.i
  %cnd3975.i = phi i32 [ %147, %t_then3962.i ], [ %ld3970.i, %t_else3963.i ]
  store i32 %cnd3975.i, ptr inttoptr (i64 1415659455404 to ptr), align 4
  store i32 %cnd3975.i, ptr inttoptr (i64 1415659455408 to ptr), align 16
  %ld3993.i = load i16, ptr inttoptr (i64 1415659455314 to ptr), align 2
  store i16 %ld3993.i, ptr inttoptr (i64 1415659455412 to ptr), align 4
  store i16 %ld3993.i, ptr inttoptr (i64 1415659455414 to ptr), align 2
  %ld4013.i = load i16, ptr inttoptr (i64 1415659455412 to ptr), align 4
  store i16 %ld4013.i, ptr inttoptr (i64 1415659455416 to ptr), align 8
  store i16 %ld4013.i, ptr inttoptr (i64 1415659455418 to ptr), align 2
  %ld4033.i = load i16, ptr inttoptr (i64 1415659455416 to ptr), align 8
  %z4034.i = zext i16 %ld4033.i to i32
  %ld4037.i = load i16, ptr inttoptr (i64 1415659454772 to ptr), align 4
  %z4038.i = zext i16 %ld4037.i to i32
  %shl4041.i = shl nuw i32 %z4038.i, 16
  %op4045.i = or disjoint i32 %shl4041.i, %z4034.i
  store i32 %op4045.i, ptr inttoptr (i64 1415659455420 to ptr), align 4
  store i32 %op4045.i, ptr inttoptr (i64 1415659455424 to ptr), align 64
  %ld4064.i = load i16, ptr inttoptr (i64 1415659455416 to ptr), align 8
  %148 = lshr i16 %ld4064.i, 15
  %t4072.i = trunc nuw nsw i16 %148 to i8
  store i8 %t4072.i, ptr inttoptr (i64 1415659455428 to ptr), align 4
  store i8 %t4072.i, ptr inttoptr (i64 1415659455429 to ptr), align 1
  %ld4088.i = load i8, ptr inttoptr (i64 1415659455428 to ptr), align 4
  %149 = and i8 %ld4088.i, 1
  %cmp4094.i = icmp eq i8 %149, 0
  br i1 %cmp4094.i, label %t_then4097.i, label %t_else4098.i

t_then4097.i:                                     ; preds = %t_end3964.i
  %ld4101.i = load i16, ptr inttoptr (i64 1415659455416 to ptr), align 8
  %150 = zext i16 %ld4101.i to i32
  br label %t_end4099.i

t_else4098.i:                                     ; preds = %t_end3964.i
  %ld4105.i = load i32, ptr inttoptr (i64 1415659455420 to ptr), align 4
  br label %t_end4099.i

t_end4099.i:                                      ; preds = %t_else4098.i, %t_then4097.i
  %cnd4110.i = phi i32 [ %150, %t_then4097.i ], [ %ld4105.i, %t_else4098.i ]
  store i32 %cnd4110.i, ptr inttoptr (i64 1415659455430 to ptr), align 2
  store i32 %cnd4110.i, ptr inttoptr (i64 1415659455434 to ptr), align 2
  %ld4128.i = load i16, ptr inttoptr (i64 1415659455412 to ptr), align 4
  %z4129.i = zext i16 %ld4128.i to i32
  %shl4132.i = shl nuw i32 %z4129.i, 16
  store i32 %shl4132.i, ptr inttoptr (i64 1415659455438 to ptr), align 2
  store i32 %shl4132.i, ptr inttoptr (i64 1415659455442 to ptr), align 2
  store i32 0, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456907 to ptr), align 1
  %ld4161.i = load i8, ptr inttoptr (i64 1415659455126 to ptr), align 2
  %151 = and i8 %ld4161.i, 1
  %cmp4164.i.not = icmp eq i8 %151, 0
  br i1 %cmp4164.i.not, label %ifend4249.i, label %ifend4208.i

ifend4208.i:                                      ; preds = %t_end4099.i
  %ld4170.i = load i32, ptr inttoptr (i64 1415659455438 to ptr), align 2
  store i32 %ld4170.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld4170.i, ptr inttoptr (i64 1415659456908 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456907 to ptr), align 1
  br label %ifend4249.i

ifend4249.i:                                      ; preds = %t_end4099.i, %ifend4208.i
  %component_top_id_id2314.i.0 = phi i64 [ 4400738755849479578, %ifend4208.i ], [ 0, %t_end4099.i ]
  %component_id_id2314.i.0 = phi i64 [ 97, %ifend4208.i ], [ 0, %t_end4099.i ]
  %vid2314.i.0 = phi i32 [ %ld4170.i, %ifend4208.i ], [ 0, %t_end4099.i ]
  %ld4251.i = load i32, ptr inttoptr (i64 1415659455220 to ptr), align 4
  %152 = trunc i32 %ld4251.i to i8
  %t4258.i = and i8 %152, 63
  store i8 %t4258.i, ptr inttoptr (i64 1415659455446 to ptr), align 2
  store i8 %t4258.i, ptr inttoptr (i64 1415659455447 to ptr), align 1
  %ld4274.i = load i8, ptr inttoptr (i64 1415659455446 to ptr), align 2
  %153 = and i8 %ld4274.i, 63
  store i8 %153, ptr inttoptr (i64 1415659455448 to ptr), align 8
  store i8 %153, ptr inttoptr (i64 1415659455449 to ptr), align 1
  %ld4294.i = load i8, ptr inttoptr (i64 1415659455448 to ptr), align 8
  %154 = and i8 %ld4294.i, 7
  store i8 %154, ptr inttoptr (i64 1415659455450 to ptr), align 2
  store i8 %154, ptr inttoptr (i64 1415659455451 to ptr), align 1
  %ld4315.i = load i8, ptr inttoptr (i64 1415659455448 to ptr), align 8
  %155 = lshr i8 %ld4315.i, 3
  %156 = and i8 %155, 7
  store i8 %156, ptr inttoptr (i64 1415659455452 to ptr), align 4
  store i8 %156, ptr inttoptr (i64 1415659455453 to ptr), align 1
  %ld4341.i = load i8, ptr inttoptr (i64 1415659455218 to ptr), align 2
  %157 = and i8 %ld4341.i, 1
  %cmp4347.i.not = icmp eq i8 %157, 0
  br i1 %cmp4347.i.not, label %t_else4351.i, label %t_end4352.i

t_else4351.i:                                     ; preds = %ifend4249.i
  %ld4354.i = load i8, ptr inttoptr (i64 1415659455452 to ptr), align 4
  %158 = and i8 %ld4354.i, 7
  %m4356.i = zext nneg i8 %158 to i64
  br label %t_end4352.i

t_end4352.i:                                      ; preds = %ifend4249.i, %t_else4351.i
  %cnd4361.i = phi i64 [ %m4356.i, %t_else4351.i ], [ 8, %ifend4249.i ]
  %cmp4363.i = icmp eq i64 %cnd4361.i, 0
  %t4369.i = zext i1 %cmp4363.i to i8
  store i8 %t4369.i, ptr inttoptr (i64 1415659455454 to ptr), align 2
  store i8 %t4369.i, ptr inttoptr (i64 1415659455455 to ptr), align 1
  %cmp4376.i = icmp eq i64 %cnd4361.i, 1
  %t4382.i = zext i1 %cmp4376.i to i8
  store i8 %t4382.i, ptr inttoptr (i64 1415659455456 to ptr), align 32
  store i8 %t4382.i, ptr inttoptr (i64 1415659455457 to ptr), align 1
  %cmp4389.i = icmp eq i64 %cnd4361.i, 2
  %t4395.i = zext i1 %cmp4389.i to i8
  store i8 %t4395.i, ptr inttoptr (i64 1415659455458 to ptr), align 2
  store i8 %t4395.i, ptr inttoptr (i64 1415659455459 to ptr), align 1
  %cmp4402.i = icmp eq i64 %cnd4361.i, 3
  %t4408.i = zext i1 %cmp4402.i to i8
  store i8 %t4408.i, ptr inttoptr (i64 1415659455460 to ptr), align 4
  store i8 %t4408.i, ptr inttoptr (i64 1415659455461 to ptr), align 1
  %cmp4415.i = icmp eq i64 %cnd4361.i, 4
  %t4421.i = zext i1 %cmp4415.i to i8
  store i8 %t4421.i, ptr inttoptr (i64 1415659455462 to ptr), align 2
  store i8 %t4421.i, ptr inttoptr (i64 1415659455463 to ptr), align 1
  %cmp4428.i = icmp eq i64 %cnd4361.i, 5
  %t4434.i = zext i1 %cmp4428.i to i8
  store i8 %t4434.i, ptr inttoptr (i64 1415659455464 to ptr), align 8
  store i8 %t4434.i, ptr inttoptr (i64 1415659455465 to ptr), align 1
  %cmp4441.i = icmp eq i64 %cnd4361.i, 6
  %t4447.i = zext i1 %cmp4441.i to i8
  store i8 %t4447.i, ptr inttoptr (i64 1415659455466 to ptr), align 2
  store i8 %t4447.i, ptr inttoptr (i64 1415659455467 to ptr), align 1
  %cmp4454.i = icmp eq i64 %cnd4361.i, 7
  %t4460.i = zext i1 %cmp4454.i to i8
  store i8 %t4460.i, ptr inttoptr (i64 1415659455468 to ptr), align 4
  store i8 %t4460.i, ptr inttoptr (i64 1415659455469 to ptr), align 1
  %ld4467.i = load i8, ptr inttoptr (i64 1415659455218 to ptr), align 2
  %159 = and i8 %ld4467.i, 1
  %cmp4473.i.not = icmp eq i8 %159, 0
  br i1 %cmp4473.i.not, label %t_else4477.i, label %t_end4478.i

t_else4477.i:                                     ; preds = %t_end4352.i
  %ld4480.i = load i8, ptr inttoptr (i64 1415659455450 to ptr), align 2
  %160 = and i8 %ld4480.i, 7
  %m4482.i = zext nneg i8 %160 to i64
  br label %t_end4478.i

t_end4478.i:                                      ; preds = %t_end4352.i, %t_else4477.i
  %cnd4487.i = phi i64 [ %m4482.i, %t_else4477.i ], [ 8, %t_end4352.i ]
  %cmp4489.i = icmp eq i64 %cnd4487.i, 0
  %t4495.i = zext i1 %cmp4489.i to i8
  store i8 %t4495.i, ptr inttoptr (i64 1415659455470 to ptr), align 2
  store i8 %t4495.i, ptr inttoptr (i64 1415659455471 to ptr), align 1
  %cmp4502.i = icmp eq i64 %cnd4487.i, 1
  %t4508.i = zext i1 %cmp4502.i to i8
  store i8 %t4508.i, ptr inttoptr (i64 1415659455472 to ptr), align 16
  store i8 %t4508.i, ptr inttoptr (i64 1415659455473 to ptr), align 1
  %cmp4515.i = icmp eq i64 %cnd4487.i, 2
  %t4521.i = zext i1 %cmp4515.i to i8
  store i8 %t4521.i, ptr inttoptr (i64 1415659455474 to ptr), align 2
  store i8 %t4521.i, ptr inttoptr (i64 1415659455475 to ptr), align 1
  %cmp4528.i = icmp eq i64 %cnd4487.i, 3
  %t4534.i = zext i1 %cmp4528.i to i8
  store i8 %t4534.i, ptr inttoptr (i64 1415659455476 to ptr), align 4
  store i8 %t4534.i, ptr inttoptr (i64 1415659455477 to ptr), align 1
  %cmp4541.i = icmp eq i64 %cnd4487.i, 4
  %t4547.i = zext i1 %cmp4541.i to i8
  store i8 %t4547.i, ptr inttoptr (i64 1415659455478 to ptr), align 2
  store i8 %t4547.i, ptr inttoptr (i64 1415659455479 to ptr), align 1
  %cmp4554.i = icmp eq i64 %cnd4487.i, 5
  %t4560.i = zext i1 %cmp4554.i to i8
  store i8 %t4560.i, ptr inttoptr (i64 1415659455480 to ptr), align 8
  store i8 %t4560.i, ptr inttoptr (i64 1415659455481 to ptr), align 1
  %cmp4567.i = icmp eq i64 %cnd4487.i, 6
  %t4573.i = zext i1 %cmp4567.i to i8
  store i8 %t4573.i, ptr inttoptr (i64 1415659455482 to ptr), align 2
  store i8 %t4573.i, ptr inttoptr (i64 1415659455483 to ptr), align 1
  %cmp4580.i = icmp eq i64 %cnd4487.i, 7
  %t4586.i = zext i1 %cmp4580.i to i8
  store i8 %t4586.i, ptr inttoptr (i64 1415659455484 to ptr), align 4
  store i8 %t4586.i, ptr inttoptr (i64 1415659455485 to ptr), align 1
  %ld4593.i = load i8, ptr inttoptr (i64 1415659455484 to ptr), align 4
  %ld4597.i = load i8, ptr inttoptr (i64 1415659455462 to ptr), align 2
  %161 = and i8 %ld4593.i, 1
  %op4602.i6715 = and i8 %161, %ld4597.i
  store i8 %op4602.i6715, ptr inttoptr (i64 1415659455486 to ptr), align 2
  store i8 %op4602.i6715, ptr inttoptr (i64 1415659455487 to ptr), align 1
  %ld4621.i = load i8, ptr inttoptr (i64 1415659455484 to ptr), align 4
  %ld4625.i = load i8, ptr inttoptr (i64 1415659455454 to ptr), align 2
  %162 = and i8 %ld4621.i, 1
  %op4630.i6716 = and i8 %162, %ld4625.i
  store i8 %op4630.i6716, ptr inttoptr (i64 1415659455488 to ptr), align 1024
  store i8 %op4630.i6716, ptr inttoptr (i64 1415659455489 to ptr), align 1
  %ld4649.i = load i8, ptr inttoptr (i64 1415659455482 to ptr), align 2
  %ld4653.i = load i8, ptr inttoptr (i64 1415659455462 to ptr), align 2
  %163 = and i8 %ld4649.i, 1
  %op4658.i6717 = and i8 %163, %ld4653.i
  store i8 %op4658.i6717, ptr inttoptr (i64 1415659455490 to ptr), align 2
  store i8 %op4658.i6717, ptr inttoptr (i64 1415659455491 to ptr), align 1
  %ld4677.i = load i8, ptr inttoptr (i64 1415659455482 to ptr), align 2
  %ld4681.i = load i8, ptr inttoptr (i64 1415659455454 to ptr), align 2
  %164 = and i8 %ld4677.i, 1
  %op4686.i6718 = and i8 %164, %ld4681.i
  store i8 %op4686.i6718, ptr inttoptr (i64 1415659455492 to ptr), align 4
  store i8 %op4686.i6718, ptr inttoptr (i64 1415659455493 to ptr), align 1
  %ld4705.i = load i8, ptr inttoptr (i64 1415659455480 to ptr), align 8
  %ld4709.i = load i8, ptr inttoptr (i64 1415659455462 to ptr), align 2
  %165 = and i8 %ld4705.i, 1
  %op4714.i6719 = and i8 %165, %ld4709.i
  store i8 %op4714.i6719, ptr inttoptr (i64 1415659455494 to ptr), align 2
  store i8 %op4714.i6719, ptr inttoptr (i64 1415659455495 to ptr), align 1
  %ld4733.i = load i8, ptr inttoptr (i64 1415659455480 to ptr), align 8
  %ld4737.i = load i8, ptr inttoptr (i64 1415659455456 to ptr), align 32
  %166 = and i8 %ld4733.i, 1
  %op4742.i6720 = and i8 %166, %ld4737.i
  store i8 %op4742.i6720, ptr inttoptr (i64 1415659455496 to ptr), align 8
  store i8 %op4742.i6720, ptr inttoptr (i64 1415659455497 to ptr), align 1
  %ld4761.i = load i8, ptr inttoptr (i64 1415659455478 to ptr), align 2
  %ld4765.i = load i8, ptr inttoptr (i64 1415659455462 to ptr), align 2
  %167 = and i8 %ld4761.i, 1
  %op4770.i6721 = and i8 %167, %ld4765.i
  store i8 %op4770.i6721, ptr inttoptr (i64 1415659455498 to ptr), align 2
  store i8 %op4770.i6721, ptr inttoptr (i64 1415659455499 to ptr), align 1
  %ld4789.i = load i8, ptr inttoptr (i64 1415659455478 to ptr), align 2
  %ld4793.i = load i8, ptr inttoptr (i64 1415659455456 to ptr), align 32
  %168 = and i8 %ld4789.i, 1
  %op4798.i6722 = and i8 %168, %ld4793.i
  store i8 %op4798.i6722, ptr inttoptr (i64 1415659455500 to ptr), align 4
  store i8 %op4798.i6722, ptr inttoptr (i64 1415659455501 to ptr), align 1
  %ld4817.i = load i8, ptr inttoptr (i64 1415659455500 to ptr), align 4
  %169 = and i8 %ld4817.i, 1
  store i8 %169, ptr inttoptr (i64 1415659455502 to ptr), align 2
  store i8 %169, ptr inttoptr (i64 1415659455503 to ptr), align 1
  %ld4837.i = load i8, ptr inttoptr (i64 1415659455502 to ptr), align 2
  %170 = and i8 %ld4837.i, 1
  %cmp4840.i.not = icmp eq i8 %170, 0
  br i1 %cmp4840.i.not, label %ifend4925.i, label %then4843.i

then4843.i:                                       ; preds = %t_end4478.i
  %ld4846.i = load i8, ptr inttoptr (i64 1415659454984 to ptr), align 8
  %171 = and i8 %ld4846.i, 31
  %cmp4854.i.not = icmp eq i64 %component_id_id1966.i.3, 0
  %cmp4867.i.not = icmp eq i8 %vid1966.i.3, %171
  %or.cond7009 = select i1 %cmp4854.i.not, i1 true, i1 %cmp4867.i.not
  br i1 %or.cond7009, label %ifend4884.i, label %then4873.i

then4873.i:                                       ; preds = %then4843.i
  %z4863.i = zext nneg i8 %171 to i64
  %z4860.i = zext nneg i8 %vid1966.i.3 to i64
  store i64 %component_id_id1966.i.3, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 368, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1966.i.3, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 369701042740800430, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 217, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z4860.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z4863.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend4884.i

ifend4884.i:                                      ; preds = %then4843.i, %then4873.i
  %op4893.i6723 = or i8 %171, %vid1966.i.3
  store i8 %171, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 %171, ptr inttoptr (i64 1415659456442 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456441 to ptr), align 1
  %ld4927.i.pre = load i8, ptr inttoptr (i64 1415659455502 to ptr), align 2
  %.pre = and i8 %ld4927.i.pre, 1
  %172 = xor i8 %.pre, 1
  br label %ifend4925.i

ifend4925.i:                                      ; preds = %t_end4478.i, %ifend4884.i
  %.pre-phi = phi i8 [ 1, %t_end4478.i ], [ %172, %ifend4884.i ]
  %component_top_id_id1966.i.4 = phi i64 [ %component_top_id_id1966.i.3, %t_end4478.i ], [ 369701042740800430, %ifend4884.i ]
  %component_id_id1966.i.4 = phi i64 [ %component_id_id1966.i.3, %t_end4478.i ], [ 368, %ifend4884.i ]
  %vid1966.i.4 = phi i8 [ %vid1966.i.3, %t_end4478.i ], [ %op4893.i6723, %ifend4884.i ]
  store i8 %.pre-phi, ptr inttoptr (i64 1415659455504 to ptr), align 16
  store i8 %.pre-phi, ptr inttoptr (i64 1415659455505 to ptr), align 1
  %ld4950.i = load i8, ptr inttoptr (i64 1415659455504 to ptr), align 16
  %173 = and i8 %ld4950.i, 1
  %cmp4956.i.not = icmp eq i8 %173, 0
  br i1 %cmp4956.i.not, label %t_else4960.i, label %t_end4961.i

t_else4960.i:                                     ; preds = %ifend4925.i
  %ld4963.i = load i8, ptr inttoptr (i64 1415659455280 to ptr), align 16
  %174 = and i8 %ld4963.i, 7
  %m4965.i = zext nneg i8 %174 to i64
  br label %t_end4961.i

t_end4961.i:                                      ; preds = %ifend4925.i, %t_else4960.i
  %cnd4970.i = phi i64 [ %m4965.i, %t_else4960.i ], [ 8, %ifend4925.i ]
  %cmp4972.i = icmp eq i64 %cnd4970.i, 0
  %t4978.i = zext i1 %cmp4972.i to i8
  store i8 %t4978.i, ptr inttoptr (i64 1415659455506 to ptr), align 2
  store i8 %t4978.i, ptr inttoptr (i64 1415659455507 to ptr), align 1
  %cmp4985.i = icmp eq i64 %cnd4970.i, 1
  %t4991.i = zext i1 %cmp4985.i to i8
  store i8 %t4991.i, ptr inttoptr (i64 1415659455508 to ptr), align 4
  store i8 %t4991.i, ptr inttoptr (i64 1415659455509 to ptr), align 1
  %cmp4998.i = icmp eq i64 %cnd4970.i, 2
  %t5004.i = zext i1 %cmp4998.i to i8
  store i8 %t5004.i, ptr inttoptr (i64 1415659455510 to ptr), align 2
  store i8 %t5004.i, ptr inttoptr (i64 1415659455511 to ptr), align 1
  %cmp5011.i = icmp eq i64 %cnd4970.i, 3
  %t5017.i = zext i1 %cmp5011.i to i8
  store i8 %t5017.i, ptr inttoptr (i64 1415659455512 to ptr), align 8
  store i8 %t5017.i, ptr inttoptr (i64 1415659455513 to ptr), align 1
  %cmp5024.i = icmp eq i64 %cnd4970.i, 4
  %t5030.i = zext i1 %cmp5024.i to i8
  store i8 %t5030.i, ptr inttoptr (i64 1415659455514 to ptr), align 2
  store i8 %t5030.i, ptr inttoptr (i64 1415659455515 to ptr), align 1
  %cmp5037.i = icmp eq i64 %cnd4970.i, 5
  %t5043.i = zext i1 %cmp5037.i to i8
  store i8 %t5043.i, ptr inttoptr (i64 1415659455516 to ptr), align 4
  store i8 %t5043.i, ptr inttoptr (i64 1415659455517 to ptr), align 1
  %cmp5050.i = icmp eq i64 %cnd4970.i, 6
  %t5056.i = zext i1 %cmp5050.i to i8
  store i8 %t5056.i, ptr inttoptr (i64 1415659455518 to ptr), align 2
  store i8 %t5056.i, ptr inttoptr (i64 1415659455519 to ptr), align 1
  %cmp5063.i = icmp eq i64 %cnd4970.i, 7
  %t5069.i = zext i1 %cmp5063.i to i8
  store i8 %t5069.i, ptr inttoptr (i64 1415659455520 to ptr), align 32
  store i8 %t5069.i, ptr inttoptr (i64 1415659455521 to ptr), align 1
  %ld5076.i = load i32, ptr inttoptr (i64 1415659457263 to ptr), align 1
  %175 = lshr i32 %ld5076.i, 16
  %176 = trunc i32 %175 to i8
  %t5090.i = and i8 %176, 1
  store i8 %t5090.i, ptr inttoptr (i64 1415659455522 to ptr), align 2
  store i8 %t5090.i, ptr inttoptr (i64 1415659455523 to ptr), align 1
  %ld5099.i = load i8, ptr inttoptr (i64 1415659457263 to ptr), align 1
  %177 = and i8 %ld5099.i, 1
  store i8 %177, ptr inttoptr (i64 1415659455524 to ptr), align 4
  store i8 %177, ptr inttoptr (i64 1415659455525 to ptr), align 1
  %ld5119.i = load i16, ptr inttoptr (i64 1415659457263 to ptr), align 1
  %178 = lshr i16 %ld5119.i, 8
  %t5133.i = trunc nuw i16 %178 to i8
  store i8 %t5133.i, ptr inttoptr (i64 1415659455526 to ptr), align 2
  store i8 %t5133.i, ptr inttoptr (i64 1415659455527 to ptr), align 1
  %ld5142.i = load i8, ptr inttoptr (i64 1415659455522 to ptr), align 2
  %179 = and i8 %ld5142.i, 1
  %m5144.i = zext nneg i8 %179 to i16
  %ld5147.i = load i8, ptr inttoptr (i64 1415659455524 to ptr), align 4
  %180 = and i8 %ld5147.i, 1
  %m5149.i = zext nneg i8 %180 to i16
  %shl5152.i = shl nuw nsw i16 %m5149.i, 8
  %op5156.i = or disjoint i16 %shl5152.i, %m5144.i
  store i16 %op5156.i, ptr inttoptr (i64 1415659455528 to ptr), align 8
  store i16 %op5156.i, ptr inttoptr (i64 1415659455530 to ptr), align 2
  %ld5175.i = load i16, ptr inttoptr (i64 1415659455528 to ptr), align 8
  %z5176.i = zext i16 %ld5175.i to i32
  %ld5179.i = load i8, ptr inttoptr (i64 1415659455526 to ptr), align 2
  %z5180.i = zext i8 %ld5179.i to i32
  %shl5184.i = shl nuw nsw i32 %z5180.i, 16
  %op5188.i = or disjoint i32 %shl5184.i, %z5176.i
  store i32 %op5188.i, ptr inttoptr (i64 1415659455532 to ptr), align 4
  store i32 %op5188.i, ptr inttoptr (i64 1415659455536 to ptr), align 16
  %ld5207.i = load i32, ptr inttoptr (i64 1415659455532 to ptr), align 4
  store i32 %ld5207.i, ptr inttoptr (i64 1415659455540 to ptr), align 4
  store i32 %ld5207.i, ptr inttoptr (i64 1415659455544 to ptr), align 8
  store i32 0, ptr inttoptr (i64 1415659455569 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455568 to ptr), align 16
  store i8 0, ptr inttoptr (i64 1415659455593 to ptr), align 1
  %ld5237.i = load i8, ptr inttoptr (i64 1415659455514 to ptr), align 2
  %181 = and i8 %ld5237.i, 1
  %cmp5240.i.not = icmp eq i8 %181, 0
  br i1 %cmp5240.i.not, label %ifend5325.i, label %ifend5284.i

ifend5284.i:                                      ; preds = %t_end4961.i
  %ld5246.i = load i32, ptr inttoptr (i64 1415659455540 to ptr), align 4
  store i32 %ld5246.i, ptr inttoptr (i64 1415659455569 to ptr), align 1
  store i32 %ld5246.i, ptr inttoptr (i64 1415659455594 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455568 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659455593 to ptr), align 1
  br label %ifend5325.i

ifend5325.i:                                      ; preds = %t_end4961.i, %ifend5284.i
  %vid1105.i.0 = phi i32 [ %ld5246.i, %ifend5284.i ], [ 0, %t_end4961.i ]
  %component_id_id1105.i.0 = phi i64 [ 384, %ifend5284.i ], [ 0, %t_end4961.i ]
  %component_top_id_id1105.i.0 = phi i64 [ 369701042740800430, %ifend5284.i ], [ 0, %t_end4961.i ]
  %ld5327.i = load i8, ptr inttoptr (i64 1415659455512 to ptr), align 8
  %182 = and i8 %ld5327.i, 1
  store i8 %182, ptr inttoptr (i64 1415659455548 to ptr), align 4
  store i8 %182, ptr inttoptr (i64 1415659455549 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455551 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455550 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659455552 to ptr), align 64
  %ld5357.i = load i8, ptr inttoptr (i64 1415659455268 to ptr), align 4
  %183 = and i8 %ld5357.i, 1
  %cmp5360.i.not = icmp eq i8 %183, 0
  br i1 %cmp5360.i.not, label %ifend5445.i, label %ifend5404.i

ifend5404.i:                                      ; preds = %ifend5325.i
  %ld5366.i = load i8, ptr inttoptr (i64 1415659455548 to ptr), align 4
  %184 = and i8 %ld5366.i, 1
  store i8 %184, ptr inttoptr (i64 1415659455551 to ptr), align 1
  store i8 %184, ptr inttoptr (i64 1415659455553 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455550 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455552 to ptr), align 64
  br label %ifend5445.i

ifend5445.i:                                      ; preds = %ifend5325.i, %ifend5404.i
  store i8 0, ptr inttoptr (i64 1415659455555 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455554 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659455556 to ptr), align 4
  %ld5457.i = load i8, ptr inttoptr (i64 1415659455266 to ptr), align 2
  %185 = and i8 %ld5457.i, 1
  %cmp5460.i.not = icmp eq i8 %185, 0
  br i1 %cmp5460.i.not, label %ifend5545.i, label %ifend5504.i

ifend5504.i:                                      ; preds = %ifend5445.i
  %ld5466.i = load i8, ptr inttoptr (i64 1415659455548 to ptr), align 4
  %186 = and i8 %ld5466.i, 1
  store i8 %186, ptr inttoptr (i64 1415659455555 to ptr), align 1
  store i8 %186, ptr inttoptr (i64 1415659455557 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455554 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455556 to ptr), align 4
  br label %ifend5545.i

ifend5545.i:                                      ; preds = %ifend5445.i, %ifend5504.i
  %ld5547.i = load i8, ptr inttoptr (i64 1415659455508 to ptr), align 4
  %187 = and i8 %ld5547.i, 1
  %188 = xor i8 %187, 1
  store i8 %188, ptr inttoptr (i64 1415659455558 to ptr), align 2
  store i8 %188, ptr inttoptr (i64 1415659455559 to ptr), align 1
  %ld5570.i = load i8, ptr inttoptr (i64 1415659455558 to ptr), align 2
  %189 = and i8 %ld5570.i, 1
  %cmp5576.i.not = icmp eq i8 %189, 0
  br i1 %cmp5576.i.not, label %t_else5580.i, label %t_end5581.i

t_else5580.i:                                     ; preds = %ifend5545.i
  %ld5583.i = load i8, ptr inttoptr (i64 1415659455270 to ptr), align 2
  %190 = and i8 %ld5583.i, 7
  %m5585.i = zext nneg i8 %190 to i64
  br label %t_end5581.i

t_end5581.i:                                      ; preds = %ifend5545.i, %t_else5580.i
  %cnd5590.i = phi i64 [ %m5585.i, %t_else5580.i ], [ 8, %ifend5545.i ]
  %cmp5592.i = icmp eq i64 %cnd5590.i, 0
  %t5598.i = zext i1 %cmp5592.i to i8
  store i8 %t5598.i, ptr inttoptr (i64 1415659455560 to ptr), align 8
  store i8 %t5598.i, ptr inttoptr (i64 1415659455561 to ptr), align 1
  %cmp5605.i = icmp eq i64 %cnd5590.i, 1
  %t5611.i = zext i1 %cmp5605.i to i8
  store i8 %t5611.i, ptr inttoptr (i64 1415659455562 to ptr), align 2
  store i8 %t5611.i, ptr inttoptr (i64 1415659455563 to ptr), align 1
  %cmp5618.i = icmp eq i64 %cnd5590.i, 2
  %t5624.i = zext i1 %cmp5618.i to i8
  store i8 %t5624.i, ptr inttoptr (i64 1415659455564 to ptr), align 4
  store i8 %t5624.i, ptr inttoptr (i64 1415659455565 to ptr), align 1
  %cmp5631.i = icmp eq i64 %cnd5590.i, 3
  %t5637.i = zext i1 %cmp5631.i to i8
  store i8 %t5637.i, ptr inttoptr (i64 1415659455566 to ptr), align 2
  store i8 %t5637.i, ptr inttoptr (i64 1415659455567 to ptr), align 1
  %cmp5644.i = icmp eq i64 %cnd5590.i, 4
  %t5650.i = zext i1 %cmp5644.i to i8
  store i8 %t5650.i, ptr inttoptr (i64 1415659457364 to ptr), align 4
  %cmp5652.i = icmp eq i64 %cnd5590.i, 5
  %t5658.i = zext i1 %cmp5652.i to i8
  store i8 %t5658.i, ptr inttoptr (i64 1415659457365 to ptr), align 1
  %cmp5660.i = icmp eq i64 %cnd5590.i, 6
  %t5666.i = zext i1 %cmp5660.i to i8
  store i8 %t5666.i, ptr inttoptr (i64 1415659457366 to ptr), align 2
  %cmp5668.i = icmp eq i64 %cnd5590.i, 7
  %t5674.i = zext i1 %cmp5668.i to i8
  store i8 %t5674.i, ptr inttoptr (i64 1415659457367 to ptr), align 1
  %ld5676.i = load i8, ptr inttoptr (i64 1415659455566 to ptr), align 2
  %191 = and i8 %ld5676.i, 1
  %cmp5679.i.not = icmp eq i8 %191, 0
  br i1 %cmp5679.i.not, label %ifend5764.i, label %then5682.i

then5682.i:                                       ; preds = %t_end5581.i
  %ld5685.i = load i32, ptr inttoptr (i64 1415659454920 to ptr), align 8
  %cmp5706.i.not = icmp eq i32 %vid1105.i.0, %ld5685.i
  %or.cond7010 = select i1 %cmp5240.i.not, i1 true, i1 %cmp5706.i.not
  br i1 %or.cond7010, label %ifend5723.i, label %then5712.i

then5712.i:                                       ; preds = %then5682.i
  %z5702.i = zext i32 %ld5685.i to i64
  %z5699.i = zext i32 %vid1105.i.0 to i64
  store i64 %component_id_id1105.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 382, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1105.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 369701042740800430, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z5699.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z5702.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend5723.i

ifend5723.i:                                      ; preds = %then5682.i, %then5712.i
  %op5732.i6724 = or i32 %ld5685.i, %vid1105.i.0
  store i32 %ld5685.i, ptr inttoptr (i64 1415659455569 to ptr), align 1
  store i32 %ld5685.i, ptr inttoptr (i64 1415659455589 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455568 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659455588 to ptr), align 4
  br label %ifend5764.i

ifend5764.i:                                      ; preds = %t_end5581.i, %ifend5723.i
  %vid1105.i.1 = phi i32 [ %op5732.i6724, %ifend5723.i ], [ %vid1105.i.0, %t_end5581.i ]
  %component_id_id1105.i.1 = phi i64 [ 382, %ifend5723.i ], [ %component_id_id1105.i.0, %t_end5581.i ]
  %component_top_id_id1105.i.1 = phi i64 [ 369701042740800430, %ifend5723.i ], [ %component_top_id_id1105.i.0, %t_end5581.i ]
  %ld5766.i = load i8, ptr inttoptr (i64 1415659455564 to ptr), align 4
  %192 = and i8 %ld5766.i, 1
  %cmp5769.i.not = icmp eq i8 %192, 0
  br i1 %cmp5769.i.not, label %ifend5854.i, label %then5772.i

then5772.i:                                       ; preds = %ifend5764.i
  %ld5775.i = load i32, ptr inttoptr (i64 1415659454904 to ptr), align 8
  %cmp5783.i.not = icmp eq i64 %component_id_id1105.i.1, 0
  %cmp5796.i.not = icmp eq i32 %vid1105.i.1, %ld5775.i
  %or.cond7011 = select i1 %cmp5783.i.not, i1 true, i1 %cmp5796.i.not
  br i1 %or.cond7011, label %ifend5813.i, label %then5802.i

then5802.i:                                       ; preds = %then5772.i
  %z5792.i = zext i32 %ld5775.i to i64
  %z5789.i = zext i32 %vid1105.i.1 to i64
  store i64 %component_id_id1105.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 380, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1105.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 369701042740800430, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z5789.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z5792.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend5813.i

ifend5813.i:                                      ; preds = %then5772.i, %then5802.i
  %op5822.i6725 = or i32 %ld5775.i, %vid1105.i.1
  store i32 %ld5775.i, ptr inttoptr (i64 1415659455569 to ptr), align 1
  store i32 %ld5775.i, ptr inttoptr (i64 1415659455584 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1415659455568 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659455583 to ptr), align 1
  br label %ifend5854.i

ifend5854.i:                                      ; preds = %ifend5764.i, %ifend5813.i
  %vid1105.i.2 = phi i32 [ %op5822.i6725, %ifend5813.i ], [ %vid1105.i.1, %ifend5764.i ]
  %component_id_id1105.i.2 = phi i64 [ 380, %ifend5813.i ], [ %component_id_id1105.i.1, %ifend5764.i ]
  %component_top_id_id1105.i.2 = phi i64 [ 369701042740800430, %ifend5813.i ], [ %component_top_id_id1105.i.1, %ifend5764.i ]
  %ld5856.i = load i8, ptr inttoptr (i64 1415659455562 to ptr), align 2
  %193 = and i8 %ld5856.i, 1
  %cmp5859.i.not = icmp eq i8 %193, 0
  br i1 %cmp5859.i.not, label %ifend5944.i, label %then5862.i

then5862.i:                                       ; preds = %ifend5854.i
  %ld5865.i = load i32, ptr inttoptr (i64 1415659454952 to ptr), align 8
  %cmp5873.i.not = icmp eq i64 %component_id_id1105.i.2, 0
  %cmp5886.i.not = icmp eq i32 %vid1105.i.2, %ld5865.i
  %or.cond7012 = select i1 %cmp5873.i.not, i1 true, i1 %cmp5886.i.not
  br i1 %or.cond7012, label %ifend5903.i, label %then5892.i

then5892.i:                                       ; preds = %then5862.i
  %z5882.i = zext i32 %ld5865.i to i64
  %z5879.i = zext i32 %vid1105.i.2 to i64
  store i64 %component_id_id1105.i.2, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 377, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1105.i.2, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 369701042740800430, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z5879.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z5882.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend5903.i

ifend5903.i:                                      ; preds = %then5862.i, %then5892.i
  %op5912.i6726 = or i32 %ld5865.i, %vid1105.i.2
  store i32 %ld5865.i, ptr inttoptr (i64 1415659455569 to ptr), align 1
  store i32 %ld5865.i, ptr inttoptr (i64 1415659455579 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455568 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659455578 to ptr), align 2
  br label %ifend5944.i

ifend5944.i:                                      ; preds = %ifend5854.i, %ifend5903.i
  %vid1105.i.3 = phi i32 [ %op5912.i6726, %ifend5903.i ], [ %vid1105.i.2, %ifend5854.i ]
  %component_id_id1105.i.3 = phi i64 [ 377, %ifend5903.i ], [ %component_id_id1105.i.2, %ifend5854.i ]
  %component_top_id_id1105.i.3 = phi i64 [ 369701042740800430, %ifend5903.i ], [ %component_top_id_id1105.i.2, %ifend5854.i ]
  %ld5946.i = load i8, ptr inttoptr (i64 1415659455560 to ptr), align 8
  %194 = and i8 %ld5946.i, 1
  %cmp5949.i.not = icmp eq i8 %194, 0
  br i1 %cmp5949.i.not, label %ifend6034.i, label %then5952.i

then5952.i:                                       ; preds = %ifend5944.i
  %ld5955.i = load i32, ptr inttoptr (i64 1415659454968 to ptr), align 8
  %cmp5963.i.not = icmp eq i64 %component_id_id1105.i.3, 0
  %cmp5976.i.not = icmp eq i32 %vid1105.i.3, %ld5955.i
  %or.cond7013 = select i1 %cmp5963.i.not, i1 true, i1 %cmp5976.i.not
  br i1 %or.cond7013, label %ifend5993.i, label %then5982.i

then5982.i:                                       ; preds = %then5952.i
  %z5972.i = zext i32 %ld5955.i to i64
  %z5969.i = zext i32 %vid1105.i.3 to i64
  store i64 %component_id_id1105.i.3, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 374, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1105.i.3, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 369701042740800430, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z5969.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z5972.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend5993.i

ifend5993.i:                                      ; preds = %then5952.i, %then5982.i
  store i32 %ld5955.i, ptr inttoptr (i64 1415659455569 to ptr), align 1
  store i32 %ld5955.i, ptr inttoptr (i64 1415659455574 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455568 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659455573 to ptr), align 1
  br label %ifend6034.i

ifend6034.i:                                      ; preds = %ifend5944.i, %ifend5993.i
  %ld6036.i = load i8, ptr inttoptr (i64 1415659455502 to ptr), align 2
  %195 = and i8 %ld6036.i, 1
  %cmp6039.i.not = icmp eq i8 %195, 0
  br i1 %cmp6039.i.not, label %ifend6124.i, label %then6042.i

then6042.i:                                       ; preds = %ifend6034.i
  %ld6045.i = load i32, ptr inttoptr (i64 1415659455569 to ptr), align 1
  %cmp6066.i.not = icmp eq i32 %vid2314.i.0, %ld6045.i
  %or.cond7014 = select i1 %cmp4164.i.not, i1 true, i1 %cmp6066.i.not
  br i1 %or.cond7014, label %ifend6083.i, label %then6072.i

then6072.i:                                       ; preds = %then6042.i
  %z6062.i = zext i32 %ld6045.i to i64
  %z6059.i = zext i32 %vid2314.i.0 to i64
  store i64 %component_id_id2314.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 369, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 369701042740800430, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z6059.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z6062.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend6083.i

ifend6083.i:                                      ; preds = %then6042.i, %then6072.i
  %op6092.i6727 = or i32 %ld6045.i, %vid2314.i.0
  store i32 %ld6045.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld6045.i, ptr inttoptr (i64 1415659456878 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456877 to ptr), align 1
  br label %ifend6124.i

ifend6124.i:                                      ; preds = %ifend6034.i, %ifend6083.i
  %component_top_id_id2314.i.1 = phi i64 [ 369701042740800430, %ifend6083.i ], [ %component_top_id_id2314.i.0, %ifend6034.i ]
  %component_id_id2314.i.1 = phi i64 [ 369, %ifend6083.i ], [ %component_id_id2314.i.0, %ifend6034.i ]
  %vid2314.i.1 = phi i32 [ %op6092.i6727, %ifend6083.i ], [ %vid2314.i.0, %ifend6034.i ]
  %ld6126.i = load i8, ptr inttoptr (i64 1415659455500 to ptr), align 4
  %196 = and i8 %ld6126.i, 1
  %197 = xor i8 %196, 1
  store i8 %197, ptr inttoptr (i64 1415659455598 to ptr), align 2
  store i8 %197, ptr inttoptr (i64 1415659455599 to ptr), align 1
  %ld6149.i = load i8, ptr inttoptr (i64 1415659455478 to ptr), align 2
  %ld6153.i = load i8, ptr inttoptr (i64 1415659455454 to ptr), align 2
  %198 = and i8 %ld6149.i, 1
  %op6158.i6728 = and i8 %198, %ld6153.i
  store i8 %op6158.i6728, ptr inttoptr (i64 1415659455600 to ptr), align 16
  store i8 %op6158.i6728, ptr inttoptr (i64 1415659455601 to ptr), align 1
  %ld6177.i = load i8, ptr inttoptr (i64 1415659455476 to ptr), align 4
  %ld6181.i = load i8, ptr inttoptr (i64 1415659455464 to ptr), align 8
  %199 = and i8 %ld6177.i, 1
  %op6186.i6729 = and i8 %199, %ld6181.i
  store i8 %op6186.i6729, ptr inttoptr (i64 1415659455602 to ptr), align 2
  store i8 %op6186.i6729, ptr inttoptr (i64 1415659455603 to ptr), align 1
  %ld6205.i = load i8, ptr inttoptr (i64 1415659455476 to ptr), align 4
  %ld6209.i = load i8, ptr inttoptr (i64 1415659455462 to ptr), align 2
  %200 = and i8 %ld6205.i, 1
  %op6214.i6730 = and i8 %200, %ld6209.i
  store i8 %op6214.i6730, ptr inttoptr (i64 1415659455604 to ptr), align 4
  store i8 %op6214.i6730, ptr inttoptr (i64 1415659455605 to ptr), align 1
  %ld6233.i = load i8, ptr inttoptr (i64 1415659455476 to ptr), align 4
  %ld6237.i = load i8, ptr inttoptr (i64 1415659455460 to ptr), align 4
  %201 = and i8 %ld6233.i, 1
  %op6242.i6731 = and i8 %201, %ld6237.i
  store i8 %op6242.i6731, ptr inttoptr (i64 1415659455606 to ptr), align 2
  store i8 %op6242.i6731, ptr inttoptr (i64 1415659455607 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455639 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455638 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659455644 to ptr), align 4
  %ld6271.i = load i8, ptr inttoptr (i64 1415659455606 to ptr), align 2
  %202 = and i8 %ld6271.i, 1
  %cmp6274.i.not = icmp eq i8 %202, 0
  br i1 %cmp6274.i.not, label %ifend6359.i, label %ifend6318.i

ifend6318.i:                                      ; preds = %ifend6124.i
  store i8 1, ptr inttoptr (i64 1415659455639 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455645 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455638 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455644 to ptr), align 4
  br label %ifend6359.i

ifend6359.i:                                      ; preds = %ifend6124.i, %ifend6318.i
  %vid1175.i.0 = phi i8 [ 1, %ifend6318.i ], [ 0, %ifend6124.i ]
  %component_id_id1175.i.0 = phi i64 [ 358, %ifend6318.i ], [ 0, %ifend6124.i ]
  %component_top_id_id1175.i.0 = phi i64 [ 6677576169528730736, %ifend6318.i ], [ 0, %ifend6124.i ]
  %ld6361.i = load i8, ptr inttoptr (i64 1415659455476 to ptr), align 4
  %ld6365.i = load i8, ptr inttoptr (i64 1415659455458 to ptr), align 2
  %203 = and i8 %ld6361.i, 1
  %op6370.i6732 = and i8 %203, %ld6365.i
  store i8 %op6370.i6732, ptr inttoptr (i64 1415659455608 to ptr), align 8
  store i8 %op6370.i6732, ptr inttoptr (i64 1415659455609 to ptr), align 1
  %ld6389.i = load i8, ptr inttoptr (i64 1415659455608 to ptr), align 8
  %204 = and i8 %ld6389.i, 1
  %cmp6392.i.not = icmp eq i8 %204, 0
  br i1 %cmp6392.i.not, label %ifend6477.i, label %then6395.i

then6395.i:                                       ; preds = %ifend6359.i
  store i8 1, ptr inttoptr (i64 1415659455639 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455649 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455638 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455648 to ptr), align 32
  br label %ifend6477.i

ifend6477.i:                                      ; preds = %ifend6359.i, %then6395.i
  %vid1175.i.1 = phi i8 [ 1, %then6395.i ], [ %vid1175.i.0, %ifend6359.i ]
  %component_id_id1175.i.1 = phi i64 [ 313, %then6395.i ], [ %component_id_id1175.i.0, %ifend6359.i ]
  %component_top_id_id1175.i.1 = phi i64 [ 6677576169528730736, %then6395.i ], [ %component_top_id_id1175.i.0, %ifend6359.i ]
  %ld6479.i = load i8, ptr inttoptr (i64 1415659455476 to ptr), align 4
  %ld6483.i = load i8, ptr inttoptr (i64 1415659455456 to ptr), align 32
  %205 = and i8 %ld6479.i, 1
  %op6488.i6733 = and i8 %205, %ld6483.i
  store i8 %op6488.i6733, ptr inttoptr (i64 1415659455610 to ptr), align 2
  store i8 %op6488.i6733, ptr inttoptr (i64 1415659455611 to ptr), align 1
  %ld6507.i = load i8, ptr inttoptr (i64 1415659455476 to ptr), align 4
  %ld6511.i = load i8, ptr inttoptr (i64 1415659455454 to ptr), align 2
  %206 = and i8 %ld6507.i, 1
  %op6516.i6734 = and i8 %206, %ld6511.i
  store i8 %op6516.i6734, ptr inttoptr (i64 1415659455612 to ptr), align 4
  store i8 %op6516.i6734, ptr inttoptr (i64 1415659455613 to ptr), align 1
  %ld6535.i = load i8, ptr inttoptr (i64 1415659455474 to ptr), align 2
  %ld6539.i = load i8, ptr inttoptr (i64 1415659455464 to ptr), align 8
  %207 = and i8 %ld6535.i, 1
  %op6544.i6735 = and i8 %207, %ld6539.i
  store i8 %op6544.i6735, ptr inttoptr (i64 1415659455614 to ptr), align 2
  store i8 %op6544.i6735, ptr inttoptr (i64 1415659455615 to ptr), align 1
  %ld6563.i = load i8, ptr inttoptr (i64 1415659455474 to ptr), align 2
  %ld6567.i = load i8, ptr inttoptr (i64 1415659455460 to ptr), align 4
  %208 = and i8 %ld6563.i, 1
  %op6572.i6736 = and i8 %208, %ld6567.i
  store i8 %op6572.i6736, ptr inttoptr (i64 1415659455616 to ptr), align 128
  store i8 %op6572.i6736, ptr inttoptr (i64 1415659455617 to ptr), align 1
  %ld6591.i = load i8, ptr inttoptr (i64 1415659455616 to ptr), align 128
  %209 = and i8 %ld6591.i, 1
  %cmp6594.i.not = icmp eq i8 %209, 0
  br i1 %cmp6594.i.not, label %ifend6679.i, label %then6597.i

then6597.i:                                       ; preds = %ifend6477.i
  %cmp6608.i.not = icmp eq i64 %component_id_id1175.i.1, 0
  %cmp6621.i.not = icmp eq i8 %vid1175.i.1, 1
  %or.cond7015 = or i1 %cmp6621.i.not, %cmp6608.i.not
  br i1 %or.cond7015, label %ifend6638.i, label %then6627.i

then6627.i:                                       ; preds = %then6597.i
  store i64 %component_id_id1175.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 357, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1175.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 1, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend6638.i

ifend6638.i:                                      ; preds = %then6597.i, %then6627.i
  store i8 1, ptr inttoptr (i64 1415659455639 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455641 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455638 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455640 to ptr), align 8
  br label %ifend6679.i

ifend6679.i:                                      ; preds = %ifend6477.i, %ifend6638.i
  %vid1175.i.2 = phi i8 [ 1, %ifend6638.i ], [ %vid1175.i.1, %ifend6477.i ]
  %component_id_id1175.i.2 = phi i64 [ 357, %ifend6638.i ], [ %component_id_id1175.i.1, %ifend6477.i ]
  %component_top_id_id1175.i.2 = phi i64 [ 6677576169528730736, %ifend6638.i ], [ %component_top_id_id1175.i.1, %ifend6477.i ]
  %ld6681.i = load i8, ptr inttoptr (i64 1415659455474 to ptr), align 2
  %ld6685.i = load i8, ptr inttoptr (i64 1415659455458 to ptr), align 2
  %210 = and i8 %ld6681.i, 1
  %op6690.i6737 = and i8 %210, %ld6685.i
  store i8 %op6690.i6737, ptr inttoptr (i64 1415659455618 to ptr), align 2
  store i8 %op6690.i6737, ptr inttoptr (i64 1415659455619 to ptr), align 1
  %ld6709.i = load i8, ptr inttoptr (i64 1415659455618 to ptr), align 2
  %211 = and i8 %ld6709.i, 1
  %cmp6712.i.not = icmp eq i8 %211, 0
  br i1 %cmp6712.i.not, label %ifend6797.i, label %then6715.i

then6715.i:                                       ; preds = %ifend6679.i
  %ld6718.i = load i32, ptr inttoptr (i64 1415659454986 to ptr), align 2
  %cmp6726.i.not = icmp eq i64 %component_id_id2314.i.1, 0
  %cmp6739.i.not = icmp eq i32 %vid2314.i.1, %ld6718.i
  %or.cond7016 = select i1 %cmp6726.i.not, i1 true, i1 %cmp6739.i.not
  br i1 %or.cond7016, label %ifend6756.i, label %then6745.i

then6745.i:                                       ; preds = %then6715.i
  %z6735.i = zext i32 %ld6718.i to i64
  %z6732.i = zext i32 %vid2314.i.1 to i64
  store i64 %component_id_id2314.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 303, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z6732.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z6735.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend6756.i

ifend6756.i:                                      ; preds = %then6715.i, %then6745.i
  %op6765.i6738 = or i32 %ld6718.i, %vid2314.i.1
  store i32 %ld6718.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld6718.i, ptr inttoptr (i64 1415659456783 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456782 to ptr), align 2
  br label %ifend6797.i

ifend6797.i:                                      ; preds = %ifend6679.i, %ifend6756.i
  %component_top_id_id2314.i.2 = phi i64 [ 6677576169528730736, %ifend6756.i ], [ %component_top_id_id2314.i.1, %ifend6679.i ]
  %component_id_id2314.i.2 = phi i64 [ 303, %ifend6756.i ], [ %component_id_id2314.i.1, %ifend6679.i ]
  %vid2314.i.2 = phi i32 [ %op6765.i6738, %ifend6756.i ], [ %vid2314.i.1, %ifend6679.i ]
  %ld6799.i = load i8, ptr inttoptr (i64 1415659455474 to ptr), align 2
  %ld6803.i = load i8, ptr inttoptr (i64 1415659455456 to ptr), align 32
  %212 = and i8 %ld6799.i, 1
  %op6808.i6739 = and i8 %212, %ld6803.i
  store i8 %op6808.i6739, ptr inttoptr (i64 1415659455620 to ptr), align 4
  store i8 %op6808.i6739, ptr inttoptr (i64 1415659455621 to ptr), align 1
  %ld6827.i = load i8, ptr inttoptr (i64 1415659455474 to ptr), align 2
  %ld6831.i = load i8, ptr inttoptr (i64 1415659455454 to ptr), align 2
  %213 = and i8 %ld6827.i, 1
  %op6836.i6740 = and i8 %213, %ld6831.i
  store i8 %op6836.i6740, ptr inttoptr (i64 1415659455622 to ptr), align 2
  store i8 %op6836.i6740, ptr inttoptr (i64 1415659455623 to ptr), align 1
  %ld6855.i = load i8, ptr inttoptr (i64 1415659455472 to ptr), align 16
  %ld6859.i = load i8, ptr inttoptr (i64 1415659455462 to ptr), align 2
  %214 = and i8 %ld6855.i, 1
  %op6864.i6741 = and i8 %214, %ld6859.i
  store i8 %op6864.i6741, ptr inttoptr (i64 1415659455624 to ptr), align 8
  store i8 %op6864.i6741, ptr inttoptr (i64 1415659455625 to ptr), align 1
  %ld6883.i = load i8, ptr inttoptr (i64 1415659455472 to ptr), align 16
  %ld6887.i = load i8, ptr inttoptr (i64 1415659455460 to ptr), align 4
  %215 = and i8 %ld6883.i, 1
  %op6892.i6742 = and i8 %215, %ld6887.i
  store i8 %op6892.i6742, ptr inttoptr (i64 1415659455626 to ptr), align 2
  store i8 %op6892.i6742, ptr inttoptr (i64 1415659455627 to ptr), align 1
  %ld6911.i = load i8, ptr inttoptr (i64 1415659455626 to ptr), align 2
  %216 = and i8 %ld6911.i, 1
  %cmp6914.i.not = icmp eq i8 %216, 0
  br i1 %cmp6914.i.not, label %ifend6999.i, label %then6917.i

then6917.i:                                       ; preds = %ifend6797.i
  %cmp6928.i.not = icmp eq i64 %component_id_id1175.i.2, 0
  %cmp6941.i.not = icmp eq i8 %vid1175.i.2, 1
  %or.cond7017 = or i1 %cmp6941.i.not, %cmp6928.i.not
  br i1 %or.cond7017, label %ifend6958.i, label %then6947.i

then6947.i:                                       ; preds = %then6917.i
  store i64 %component_id_id1175.i.2, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 356, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1175.i.2, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 1, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend6958.i

ifend6958.i:                                      ; preds = %then6917.i, %then6947.i
  store i8 1, ptr inttoptr (i64 1415659455639 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455643 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455638 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455642 to ptr), align 2
  br label %ifend6999.i

ifend6999.i:                                      ; preds = %ifend6797.i, %ifend6958.i
  %vid1175.i.3 = phi i8 [ 1, %ifend6958.i ], [ %vid1175.i.2, %ifend6797.i ]
  %component_id_id1175.i.3 = phi i64 [ 356, %ifend6958.i ], [ %component_id_id1175.i.2, %ifend6797.i ]
  %component_top_id_id1175.i.3 = phi i64 [ 6677576169528730736, %ifend6958.i ], [ %component_top_id_id1175.i.2, %ifend6797.i ]
  %ld7001.i = load i8, ptr inttoptr (i64 1415659455472 to ptr), align 16
  %ld7005.i = load i8, ptr inttoptr (i64 1415659455458 to ptr), align 2
  %217 = and i8 %ld7001.i, 1
  %op7010.i6743 = and i8 %217, %ld7005.i
  store i8 %op7010.i6743, ptr inttoptr (i64 1415659455628 to ptr), align 4
  store i8 %op7010.i6743, ptr inttoptr (i64 1415659455629 to ptr), align 1
  %ld7029.i = load i8, ptr inttoptr (i64 1415659455628 to ptr), align 4
  %218 = and i8 %ld7029.i, 1
  %cmp7032.i.not = icmp eq i8 %218, 0
  br i1 %cmp7032.i.not, label %ifend7117.i, label %then7035.i

then7035.i:                                       ; preds = %ifend6999.i
  %cmp7046.i.not = icmp eq i64 %component_id_id1175.i.3, 0
  %cmp7059.i.not = icmp eq i8 %vid1175.i.3, 1
  %or.cond7018 = or i1 %cmp7059.i.not, %cmp7046.i.not
  br i1 %or.cond7018, label %ifend7076.i, label %then7065.i

then7065.i:                                       ; preds = %then7035.i
  store i64 %component_id_id1175.i.3, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 314, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1175.i.3, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 1, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend7076.i

ifend7076.i:                                      ; preds = %then7035.i, %then7065.i
  store i8 1, ptr inttoptr (i64 1415659455639 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455651 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455638 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455650 to ptr), align 2
  br label %ifend7117.i

ifend7117.i:                                      ; preds = %ifend6999.i, %ifend7076.i
  %vid1175.i.4 = phi i8 [ 1, %ifend7076.i ], [ %vid1175.i.3, %ifend6999.i ]
  %component_id_id1175.i.4 = phi i64 [ 314, %ifend7076.i ], [ %component_id_id1175.i.3, %ifend6999.i ]
  %component_top_id_id1175.i.4 = phi i64 [ 6677576169528730736, %ifend7076.i ], [ %component_top_id_id1175.i.3, %ifend6999.i ]
  %ld7119.i = load i8, ptr inttoptr (i64 1415659455472 to ptr), align 16
  %ld7123.i = load i8, ptr inttoptr (i64 1415659455456 to ptr), align 32
  %219 = and i8 %ld7119.i, 1
  %op7128.i6744 = and i8 %219, %ld7123.i
  store i8 %op7128.i6744, ptr inttoptr (i64 1415659455630 to ptr), align 2
  store i8 %op7128.i6744, ptr inttoptr (i64 1415659455631 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455633 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455632 to ptr), align 16
  store i8 0, ptr inttoptr (i64 1415659455634 to ptr), align 2
  %ld7157.i = load i8, ptr inttoptr (i64 1415659455630 to ptr), align 2
  %220 = and i8 %ld7157.i, 1
  %cmp7160.i.not = icmp eq i8 %220, 0
  br i1 %cmp7160.i.not, label %ifend7245.i, label %ifend7204.i

ifend7204.i:                                      ; preds = %ifend7117.i
  store i8 1, ptr inttoptr (i64 1415659455633 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455635 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455632 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659455634 to ptr), align 2
  br label %ifend7245.i

ifend7245.i:                                      ; preds = %ifend7117.i, %ifend7204.i
  %ld7247.i = load i8, ptr inttoptr (i64 1415659455470 to ptr), align 2
  %ld7251.i = load i8, ptr inttoptr (i64 1415659455460 to ptr), align 4
  %221 = and i8 %ld7247.i, 1
  %op7256.i6745 = and i8 %221, %ld7251.i
  store i8 %op7256.i6745, ptr inttoptr (i64 1415659455636 to ptr), align 4
  store i8 %op7256.i6745, ptr inttoptr (i64 1415659455637 to ptr), align 1
  %ld7275.i = load i8, ptr inttoptr (i64 1415659455636 to ptr), align 4
  %222 = and i8 %ld7275.i, 1
  %cmp7278.i.not = icmp eq i8 %222, 0
  br i1 %cmp7278.i.not, label %ifend7363.i, label %then7281.i

then7281.i:                                       ; preds = %ifend7245.i
  %cmp7292.i.not = icmp eq i64 %component_id_id1175.i.4, 0
  %cmp7305.i.not = icmp eq i8 %vid1175.i.4, 1
  %or.cond7019 = or i1 %cmp7305.i.not, %cmp7292.i.not
  br i1 %or.cond7019, label %ifend7322.i, label %then7311.i

then7311.i:                                       ; preds = %then7281.i
  store i64 %component_id_id1175.i.4, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 355, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1175.i.4, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 1, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend7322.i

ifend7322.i:                                      ; preds = %then7281.i, %then7311.i
  store i8 1, ptr inttoptr (i64 1415659455639 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455647 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455638 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455646 to ptr), align 2
  br label %ifend7363.i

ifend7363.i:                                      ; preds = %ifend7245.i, %ifend7322.i
  %ld7365.i = load i8, ptr inttoptr (i64 1415659455470 to ptr), align 2
  %ld7369.i = load i8, ptr inttoptr (i64 1415659455458 to ptr), align 2
  %223 = and i8 %ld7365.i, 1
  %op7374.i6746 = and i8 %223, %ld7369.i
  store i8 %op7374.i6746, ptr inttoptr (i64 1415659455652 to ptr), align 4
  store i8 %op7374.i6746, ptr inttoptr (i64 1415659455653 to ptr), align 1
  %ld7393.i = load i8, ptr inttoptr (i64 1415659455652 to ptr), align 4
  %224 = and i8 %ld7393.i, 1
  %cmp7396.i.not = icmp eq i8 %224, 0
  br i1 %cmp7396.i.not, label %ifend7481.i, label %then7399.i

then7399.i:                                       ; preds = %ifend7363.i
  %ld7402.i = load i32, ptr inttoptr (i64 1415659454994 to ptr), align 2
  %cmp7410.i.not = icmp eq i64 %component_id_id2314.i.2, 0
  %cmp7423.i.not = icmp eq i32 %vid2314.i.2, %ld7402.i
  %or.cond7020 = select i1 %cmp7410.i.not, i1 true, i1 %cmp7423.i.not
  br i1 %or.cond7020, label %ifend7440.i, label %then7429.i

then7429.i:                                       ; preds = %then7399.i
  %z7419.i = zext i32 %ld7402.i to i64
  %z7416.i = zext i32 %vid2314.i.2 to i64
  store i64 %component_id_id2314.i.2, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 300, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.2, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z7416.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z7419.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend7440.i

ifend7440.i:                                      ; preds = %then7399.i, %then7429.i
  %op7449.i6747 = or i32 %ld7402.i, %vid2314.i.2
  store i32 %ld7402.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld7402.i, ptr inttoptr (i64 1415659456788 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456787 to ptr), align 1
  br label %ifend7481.i

ifend7481.i:                                      ; preds = %ifend7363.i, %ifend7440.i
  %component_top_id_id2314.i.3 = phi i64 [ 6677576169528730736, %ifend7440.i ], [ %component_top_id_id2314.i.2, %ifend7363.i ]
  %component_id_id2314.i.3 = phi i64 [ 300, %ifend7440.i ], [ %component_id_id2314.i.2, %ifend7363.i ]
  %vid2314.i.3 = phi i32 [ %op7449.i6747, %ifend7440.i ], [ %vid2314.i.2, %ifend7363.i ]
  %ld7483.i = load i8, ptr inttoptr (i64 1415659455470 to ptr), align 2
  %ld7487.i = load i8, ptr inttoptr (i64 1415659455456 to ptr), align 32
  %225 = and i8 %ld7483.i, 1
  %op7492.i6748 = and i8 %225, %ld7487.i
  store i8 %op7492.i6748, ptr inttoptr (i64 1415659455654 to ptr), align 2
  store i8 %op7492.i6748, ptr inttoptr (i64 1415659455655 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455657 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455656 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1415659455658 to ptr), align 2
  %ld7521.i = load i8, ptr inttoptr (i64 1415659455654 to ptr), align 2
  %226 = and i8 %ld7521.i, 1
  %cmp7524.i.not = icmp eq i8 %226, 0
  br i1 %cmp7524.i.not, label %ifend7609.i, label %ifend7568.i

ifend7568.i:                                      ; preds = %ifend7481.i
  store i8 1, ptr inttoptr (i64 1415659455657 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455659 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455656 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659455658 to ptr), align 2
  br label %ifend7609.i

ifend7609.i:                                      ; preds = %ifend7481.i, %ifend7568.i
  %ld7611.i = load i8, ptr inttoptr (i64 1415659455633 to ptr), align 1
  %ld7615.i = load i8, ptr inttoptr (i64 1415659455657 to ptr), align 1
  %227 = or i8 %ld7615.i, %ld7611.i
  %op7620.i6749 = and i8 %227, 1
  store i8 %op7620.i6749, ptr inttoptr (i64 1415659455660 to ptr), align 4
  store i8 %op7620.i6749, ptr inttoptr (i64 1415659455661 to ptr), align 1
  %ld7639.i = load i8, ptr inttoptr (i64 1415659455660 to ptr), align 4
  %228 = and i8 %ld7639.i, 1
  %cmp7642.i.not = icmp eq i8 %228, 0
  br i1 %cmp7642.i.not, label %ifend7727.i, label %then7645.i

then7645.i:                                       ; preds = %ifend7609.i
  %cmp7669.i.not.not = icmp eq i8 %vid2164.i.0, 0
  %or.cond7021 = select i1 %cmp2134.i.not, i1 %cmp7669.i.not.not, i1 false
  br i1 %or.cond7021, label %then7675.i, label %ifend7686.i

then7675.i:                                       ; preds = %then7645.i
  store i64 %component_id_id2164.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 354, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2164.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 108, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 1, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend7686.i

ifend7686.i:                                      ; preds = %then7645.i, %then7675.i
  store i8 1, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456634 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456633 to ptr), align 1
  br label %ifend7727.i

ifend7727.i:                                      ; preds = %ifend7609.i, %ifend7686.i
  %component_top_id_id2164.i.1 = phi i64 [ 6677576169528730736, %ifend7686.i ], [ %component_top_id_id2164.i.0, %ifend7609.i ]
  %component_id_id2164.i.1 = phi i64 [ 354, %ifend7686.i ], [ %component_id_id2164.i.0, %ifend7609.i ]
  %vid2164.i.1 = phi i8 [ 1, %ifend7686.i ], [ %vid2164.i.0, %ifend7609.i ]
  %ld7729.i = load i8, ptr inttoptr (i64 1415659455470 to ptr), align 2
  %ld7733.i = load i8, ptr inttoptr (i64 1415659455454 to ptr), align 2
  %229 = and i8 %ld7729.i, 1
  %op7738.i6750 = and i8 %229, %ld7733.i
  store i8 %op7738.i6750, ptr inttoptr (i64 1415659455662 to ptr), align 2
  store i8 %op7738.i6750, ptr inttoptr (i64 1415659455663 to ptr), align 1
  %ld7757.i = load i8, ptr inttoptr (i64 1415659455446 to ptr), align 2
  %230 = and i8 %ld7757.i, 63
  store i8 %230, ptr inttoptr (i64 1415659455664 to ptr), align 16
  store i8 %230, ptr inttoptr (i64 1415659455665 to ptr), align 1
  %ld7777.i = load i8, ptr inttoptr (i64 1415659455664 to ptr), align 16
  %231 = lshr i8 %ld7777.i, 5
  %232 = and i8 %231, 1
  store i8 %232, ptr inttoptr (i64 1415659455666 to ptr), align 2
  store i8 %232, ptr inttoptr (i64 1415659455667 to ptr), align 1
  %ld7801.i = load i8, ptr inttoptr (i64 1415659455190 to ptr), align 2
  %ld7805.i = load i8, ptr inttoptr (i64 1415659455666 to ptr), align 2
  %233 = and i8 %ld7801.i, 1
  %op7810.i6751 = and i8 %233, %ld7805.i
  store i8 %op7810.i6751, ptr inttoptr (i64 1415659455668 to ptr), align 4
  store i8 %op7810.i6751, ptr inttoptr (i64 1415659455669 to ptr), align 1
  %ld7829.i = load i8, ptr inttoptr (i64 1415659455668 to ptr), align 4
  %234 = and i8 %ld7829.i, 1
  %235 = xor i8 %234, 1
  store i8 %235, ptr inttoptr (i64 1415659455670 to ptr), align 2
  store i8 %235, ptr inttoptr (i64 1415659455671 to ptr), align 1
  %ld7852.i = load i8, ptr inttoptr (i64 1415659455670 to ptr), align 2
  %236 = and i8 %ld7852.i, 1
  %cmp7858.i.not = icmp eq i8 %236, 0
  br i1 %cmp7858.i.not, label %t_else7862.i, label %t_end7863.i

t_else7862.i:                                     ; preds = %ifend7727.i
  %ld7865.i = load i8, ptr inttoptr (i64 1415659455288 to ptr), align 8
  %237 = and i8 %ld7865.i, 3
  %m7867.i = zext nneg i8 %237 to i64
  br label %t_end7863.i

t_end7863.i:                                      ; preds = %ifend7727.i, %t_else7862.i
  %cnd7872.i = phi i64 [ %m7867.i, %t_else7862.i ], [ 8, %ifend7727.i ]
  %cmp7874.i = icmp eq i64 %cnd7872.i, 0
  %t7880.i = zext i1 %cmp7874.i to i8
  store i8 %t7880.i, ptr inttoptr (i64 1415659457323 to ptr), align 1
  %cmp7882.i = icmp eq i64 %cnd7872.i, 1
  %t7888.i = zext i1 %cmp7882.i to i8
  store i8 %t7888.i, ptr inttoptr (i64 1415659457324 to ptr), align 4
  %cmp7890.i = icmp eq i64 %cnd7872.i, 2
  %t7896.i = zext i1 %cmp7890.i to i8
  store i8 %t7896.i, ptr inttoptr (i64 1415659455672 to ptr), align 8
  store i8 %t7896.i, ptr inttoptr (i64 1415659455673 to ptr), align 1
  %cmp7903.i = icmp eq i64 %cnd7872.i, 3
  %t7909.i = zext i1 %cmp7903.i to i8
  store i8 %t7909.i, ptr inttoptr (i64 1415659455674 to ptr), align 2
  store i8 %t7909.i, ptr inttoptr (i64 1415659455675 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659457325 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659457326 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659457327 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659457328 to ptr), align 16
  %ld7948.i = load i8, ptr inttoptr (i64 1415659455670 to ptr), align 2
  %238 = and i8 %ld7948.i, 1
  %cmp7954.i.not = icmp eq i8 %238, 0
  br i1 %cmp7954.i.not, label %t_else7958.i, label %t_end7959.i

t_else7958.i:                                     ; preds = %t_end7863.i
  %ld7961.i = load i8, ptr inttoptr (i64 1415659455286 to ptr), align 2
  %239 = and i8 %ld7961.i, 7
  %m7963.i = zext nneg i8 %239 to i64
  br label %t_end7959.i

t_end7959.i:                                      ; preds = %t_end7863.i, %t_else7958.i
  %cnd7968.i = phi i64 [ %m7963.i, %t_else7958.i ], [ 8, %t_end7863.i ]
  %cmp7970.i = icmp eq i64 %cnd7968.i, 0
  %t7976.i = zext i1 %cmp7970.i to i8
  store i8 %t7976.i, ptr inttoptr (i64 1415659457316 to ptr), align 4
  %cmp7978.i = icmp eq i64 %cnd7968.i, 1
  %t7984.i = zext i1 %cmp7978.i to i8
  store i8 %t7984.i, ptr inttoptr (i64 1415659457317 to ptr), align 1
  %cmp7986.i = icmp eq i64 %cnd7968.i, 2
  %t7992.i = zext i1 %cmp7986.i to i8
  store i8 %t7992.i, ptr inttoptr (i64 1415659455676 to ptr), align 4
  store i8 %t7992.i, ptr inttoptr (i64 1415659455677 to ptr), align 1
  %cmp7999.i = icmp eq i64 %cnd7968.i, 3
  %t8005.i = zext i1 %cmp7999.i to i8
  store i8 %t8005.i, ptr inttoptr (i64 1415659457318 to ptr), align 2
  %cmp8007.i = icmp eq i64 %cnd7968.i, 4
  %t8013.i = zext i1 %cmp8007.i to i8
  store i8 %t8013.i, ptr inttoptr (i64 1415659457319 to ptr), align 1
  %cmp8015.i = icmp eq i64 %cnd7968.i, 5
  %t8021.i = zext i1 %cmp8015.i to i8
  store i8 %t8021.i, ptr inttoptr (i64 1415659457320 to ptr), align 8
  %cmp8023.i = icmp eq i64 %cnd7968.i, 6
  %t8029.i = zext i1 %cmp8023.i to i8
  store i8 %t8029.i, ptr inttoptr (i64 1415659457321 to ptr), align 1
  %cmp8031.i = icmp eq i64 %cnd7968.i, 7
  %t8037.i = zext i1 %cmp8031.i to i8
  store i8 %t8037.i, ptr inttoptr (i64 1415659457322 to ptr), align 2
  %ld8039.i = load i8, ptr inttoptr (i64 1415659455676 to ptr), align 4
  %ld8043.i = load i8, ptr inttoptr (i64 1415659455672 to ptr), align 8
  %240 = or i8 %ld8043.i, %ld8039.i
  %ld8051.i = load i8, ptr inttoptr (i64 1415659455674 to ptr), align 2
  %op8048.i67526754 = or i8 %240, %ld8051.i
  %op8056.i6753 = and i8 %op8048.i67526754, 1
  store i8 %op8056.i6753, ptr inttoptr (i64 1415659455678 to ptr), align 2
  store i8 %op8056.i6753, ptr inttoptr (i64 1415659455679 to ptr), align 1
  %ld8075.i = load i8, ptr inttoptr (i64 1415659455678 to ptr), align 2
  %241 = and i8 %ld8075.i, 1
  %cmp8078.i.not = icmp eq i8 %241, 0
  br i1 %cmp8078.i.not, label %ifend8163.i, label %then8081.i

then8081.i:                                       ; preds = %t_end7959.i
  %ld8084.i = load i8, ptr inttoptr (i64 1415659455274 to ptr), align 2
  %242 = and i8 %ld8084.i, 31
  %cmp8092.i.not = icmp eq i64 %component_id_id1966.i.4, 0
  %cmp8105.i.not = icmp eq i8 %vid1966.i.4, %242
  %or.cond7022 = select i1 %cmp8092.i.not, i1 true, i1 %cmp8105.i.not
  br i1 %or.cond7022, label %ifend8122.i, label %then8111.i

then8111.i:                                       ; preds = %then8081.i
  %z8101.i = zext nneg i8 %242 to i64
  %z8098.i = zext nneg i8 %vid1966.i.4 to i64
  store i64 %component_id_id1966.i.4, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 230, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1966.i.4, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 7705693335316120971, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 217, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z8098.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z8101.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend8122.i

ifend8122.i:                                      ; preds = %then8081.i, %then8111.i
  %op8131.i6755 = or i8 %242, %vid1966.i.4
  store i8 %242, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 %242, ptr inttoptr (i64 1415659456440 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456439 to ptr), align 1
  br label %ifend8163.i

ifend8163.i:                                      ; preds = %t_end7959.i, %ifend8122.i
  %component_top_id_id1966.i.5 = phi i64 [ 7705693335316120971, %ifend8122.i ], [ %component_top_id_id1966.i.4, %t_end7959.i ]
  %component_id_id1966.i.5 = phi i64 [ 230, %ifend8122.i ], [ %component_id_id1966.i.4, %t_end7959.i ]
  %vid1966.i.5 = phi i8 [ %op8131.i6755, %ifend8122.i ], [ %vid1966.i.4, %t_end7959.i ]
  %ld8165.i = load i8, ptr inttoptr (i64 1415659455446 to ptr), align 2
  %243 = and i8 %ld8165.i, 63
  store i8 %243, ptr inttoptr (i64 1415659455680 to ptr), align 64
  store i8 %243, ptr inttoptr (i64 1415659455681 to ptr), align 1
  %ld8185.i = load i8, ptr inttoptr (i64 1415659455196 to ptr), align 4
  %244 = and i8 %ld8185.i, 1
  %cmp8191.i.not = icmp eq i8 %244, 0
  br i1 %cmp8191.i.not, label %t_else8195.i, label %t_end8196.i

t_else8195.i:                                     ; preds = %ifend8163.i
  %ld8198.i = load i8, ptr inttoptr (i64 1415659455680 to ptr), align 64
  %245 = and i8 %ld8198.i, 7
  %m8200.i = zext nneg i8 %245 to i64
  br label %t_end8196.i

t_end8196.i:                                      ; preds = %ifend8163.i, %t_else8195.i
  %cnd8205.i = phi i64 [ %m8200.i, %t_else8195.i ], [ 8, %ifend8163.i ]
  %cmp8207.i = icmp eq i64 %cnd8205.i, 0
  %t8213.i = zext i1 %cmp8207.i to i8
  store i8 %t8213.i, ptr inttoptr (i64 1415659457309 to ptr), align 1
  %cmp8215.i = icmp eq i64 %cnd8205.i, 1
  %t8221.i = zext i1 %cmp8215.i to i8
  store i8 %t8221.i, ptr inttoptr (i64 1415659457310 to ptr), align 2
  %cmp8223.i = icmp eq i64 %cnd8205.i, 2
  %t8229.i = zext i1 %cmp8223.i to i8
  store i8 %t8229.i, ptr inttoptr (i64 1415659455682 to ptr), align 2
  store i8 %t8229.i, ptr inttoptr (i64 1415659455683 to ptr), align 1
  %cmp8236.i = icmp eq i64 %cnd8205.i, 3
  %t8242.i = zext i1 %cmp8236.i to i8
  store i8 %t8242.i, ptr inttoptr (i64 1415659457311 to ptr), align 1
  %cmp8244.i = icmp eq i64 %cnd8205.i, 4
  %t8250.i = zext i1 %cmp8244.i to i8
  store i8 %t8250.i, ptr inttoptr (i64 1415659457312 to ptr), align 32
  %cmp8252.i = icmp eq i64 %cnd8205.i, 5
  %t8258.i = zext i1 %cmp8252.i to i8
  store i8 %t8258.i, ptr inttoptr (i64 1415659457313 to ptr), align 1
  %cmp8260.i = icmp eq i64 %cnd8205.i, 6
  %t8266.i = zext i1 %cmp8260.i to i8
  store i8 %t8266.i, ptr inttoptr (i64 1415659457314 to ptr), align 2
  %cmp8268.i = icmp eq i64 %cnd8205.i, 7
  %t8274.i = zext i1 %cmp8268.i to i8
  store i8 %t8274.i, ptr inttoptr (i64 1415659457315 to ptr), align 1
  %ld8276.i = load i32, ptr inttoptr (i64 1415659457131 to ptr), align 1
  store i32 %ld8276.i, ptr inttoptr (i64 1415659455684 to ptr), align 4
  store i32 %ld8276.i, ptr inttoptr (i64 1415659455688 to ptr), align 8
  %ld8296.i = load i32, ptr inttoptr (i64 1415659455684 to ptr), align 4
  %shl8300.i = shl i32 %ld8296.i, 2
  store i32 %shl8300.i, ptr inttoptr (i64 1415659455692 to ptr), align 4
  store i32 %shl8300.i, ptr inttoptr (i64 1415659455696 to ptr), align 16
  %ld8319.i = load i32, ptr inttoptr (i64 1415659455692 to ptr), align 4
  store i32 %ld8319.i, ptr inttoptr (i64 1415659455700 to ptr), align 4
  store i32 %ld8319.i, ptr inttoptr (i64 1415659455704 to ptr), align 8
  %ld8339.i = load i32, ptr inttoptr (i64 1415659455002 to ptr), align 2
  %ld8345.i = load i32, ptr inttoptr (i64 1415659455700 to ptr), align 4
  %add.narrowed = add i32 %ld8345.i, %ld8339.i
  %add.narrowed.overflow = icmp ult i32 %add.narrowed, %ld8339.i
  store i32 %add.narrowed, ptr inttoptr (i64 1415659455708 to ptr), align 4
  store i32 %add.narrowed, ptr inttoptr (i64 1415659455712 to ptr), align 32
  %t8388.i = zext i1 %add.narrowed.overflow to i8
  store i8 %t8388.i, ptr inttoptr (i64 1415659457329 to ptr), align 1
  %ld8390.i = load i8, ptr inttoptr (i64 1415659455630 to ptr), align 2
  %246 = and i8 %ld8390.i, 1
  %cmp8393.i.not = icmp eq i8 %246, 0
  br i1 %cmp8393.i.not, label %ifend8478.i, label %then8396.i

then8396.i:                                       ; preds = %t_end8196.i
  %ld8399.i = load i32, ptr inttoptr (i64 1415659455708 to ptr), align 4
  %cmp8407.i.not = icmp eq i64 %component_id_id2314.i.3, 0
  %cmp8420.i.not = icmp eq i32 %vid2314.i.3, %ld8399.i
  %or.cond7023 = select i1 %cmp8407.i.not, i1 true, i1 %cmp8420.i.not
  br i1 %or.cond7023, label %ifend8437.i, label %then8426.i

then8426.i:                                       ; preds = %then8396.i
  %z8416.i = zext i32 %ld8399.i to i64
  %z8413.i = zext i32 %vid2314.i.3 to i64
  store i64 %component_id_id2314.i.3, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 284, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.3, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z8413.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z8416.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend8437.i

ifend8437.i:                                      ; preds = %then8396.i, %then8426.i
  %op8446.i6756 = or i32 %ld8399.i, %vid2314.i.3
  store i32 %ld8399.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld8399.i, ptr inttoptr (i64 1415659456818 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456817 to ptr), align 1
  br label %ifend8478.i

ifend8478.i:                                      ; preds = %t_end8196.i, %ifend8437.i
  %component_top_id_id2314.i.4 = phi i64 [ 6677576169528730736, %ifend8437.i ], [ %component_top_id_id2314.i.3, %t_end8196.i ]
  %component_id_id2314.i.4 = phi i64 [ 284, %ifend8437.i ], [ %component_id_id2314.i.3, %t_end8196.i ]
  %vid2314.i.4 = phi i32 [ %op8446.i6756, %ifend8437.i ], [ %vid2314.i.3, %t_end8196.i ]
  %ld8480.i = load i32, ptr inttoptr (i64 1415659455692 to ptr), align 4
  store i32 %ld8480.i, ptr inttoptr (i64 1415659455716 to ptr), align 4
  store i32 %ld8480.i, ptr inttoptr (i64 1415659455720 to ptr), align 8
  %ld8500.i = load i32, ptr inttoptr (i64 1415659455344 to ptr), align 16
  %ld8506.i = load i32, ptr inttoptr (i64 1415659455716 to ptr), align 4
  %add.narrowed6757 = add i32 %ld8506.i, %ld8500.i
  %add.narrowed.overflow6758 = icmp ult i32 %add.narrowed6757, %ld8500.i
  store i32 %add.narrowed6757, ptr inttoptr (i64 1415659455724 to ptr), align 4
  store i32 %add.narrowed6757, ptr inttoptr (i64 1415659455728 to ptr), align 16
  %t8549.i = zext i1 %add.narrowed.overflow6758 to i8
  store i8 %t8549.i, ptr inttoptr (i64 1415659457308 to ptr), align 4
  %ld8551.i = load i8, ptr inttoptr (i64 1415659455210 to ptr), align 2
  %247 = and i8 %ld8551.i, 1
  %cmp8554.i.not = icmp eq i8 %247, 0
  br i1 %cmp8554.i.not, label %ifend8639.i, label %then8557.i

then8557.i:                                       ; preds = %ifend8478.i
  %ld8560.i = load i32, ptr inttoptr (i64 1415659455724 to ptr), align 4
  %cmp8581.i.not = icmp eq i32 %vid1427.i.0, %ld8560.i
  %or.cond7024 = select i1 %cmp3432.i.not, i1 true, i1 %cmp8581.i.not
  br i1 %or.cond7024, label %ifend8598.i, label %then8587.i

then8587.i:                                       ; preds = %then8557.i
  %z8577.i = zext i32 %ld8560.i to i64
  %z8574.i = zext i32 %vid1427.i.0 to i64
  store i64 %component_id_id1427.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 202, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1427.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6275358078157056721, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 209, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z8574.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z8577.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend8598.i

ifend8598.i:                                      ; preds = %then8557.i, %then8587.i
  %op8607.i6759 = or i32 %ld8560.i, %vid1427.i.0
  store i32 %ld8560.i, ptr inttoptr (i64 1415659455891 to ptr), align 1
  store i32 %ld8560.i, ptr inttoptr (i64 1415659455906 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455890 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455905 to ptr), align 1
  br label %ifend8639.i

ifend8639.i:                                      ; preds = %ifend8478.i, %ifend8598.i
  %component_top_id_id1427.i.1 = phi i64 [ 6275358078157056721, %ifend8598.i ], [ %component_top_id_id1427.i.0, %ifend8478.i ]
  %component_id_id1427.i.1 = phi i64 [ 202, %ifend8598.i ], [ %component_id_id1427.i.0, %ifend8478.i ]
  %vid1427.i.1 = phi i32 [ %op8607.i6759, %ifend8598.i ], [ %vid1427.i.0, %ifend8478.i ]
  %ld8641.i = load i32, ptr inttoptr (i64 1415659455692 to ptr), align 4
  store i32 %ld8641.i, ptr inttoptr (i64 1415659455732 to ptr), align 4
  store i32 %ld8641.i, ptr inttoptr (i64 1415659455736 to ptr), align 8
  %ld8661.i = load i32, ptr inttoptr (i64 1415659455378 to ptr), align 2
  %ld8667.i = load i32, ptr inttoptr (i64 1415659455732 to ptr), align 4
  %add.narrowed6760 = add i32 %ld8667.i, %ld8661.i
  %add.narrowed.overflow6761 = icmp ult i32 %add.narrowed6760, %ld8661.i
  store i32 %add.narrowed6760, ptr inttoptr (i64 1415659455740 to ptr), align 4
  store i32 %add.narrowed6760, ptr inttoptr (i64 1415659455744 to ptr), align 256
  %t8710.i = zext i1 %add.narrowed.overflow6761 to i8
  store i8 %t8710.i, ptr inttoptr (i64 1415659457301 to ptr), align 1
  %ld8712.i = load i8, ptr inttoptr (i64 1415659455090 to ptr), align 2
  %248 = and i8 %ld8712.i, 1
  %cmp8715.i.not = icmp eq i8 %248, 0
  br i1 %cmp8715.i.not, label %ifend8800.i, label %then8718.i

then8718.i:                                       ; preds = %ifend8639.i
  %ld8721.i = load i32, ptr inttoptr (i64 1415659455740 to ptr), align 4
  %cmp8729.i.not = icmp eq i64 %component_id_id1427.i.1, 0
  %cmp8742.i.not = icmp eq i32 %vid1427.i.1, %ld8721.i
  %or.cond7025 = select i1 %cmp8729.i.not, i1 true, i1 %cmp8742.i.not
  br i1 %or.cond7025, label %ifend8759.i, label %then8748.i

then8748.i:                                       ; preds = %then8718.i
  %z8738.i = zext i32 %ld8721.i to i64
  %z8735.i = zext i32 %vid1427.i.1 to i64
  store i64 %component_id_id1427.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 187, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1427.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4708516301177758638, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 209, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z8735.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z8738.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend8759.i

ifend8759.i:                                      ; preds = %then8718.i, %then8748.i
  %op8768.i6762 = or i32 %ld8721.i, %vid1427.i.1
  store i32 %ld8721.i, ptr inttoptr (i64 1415659455891 to ptr), align 1
  store i32 %ld8721.i, ptr inttoptr (i64 1415659455901 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455890 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455900 to ptr), align 4
  br label %ifend8800.i

ifend8800.i:                                      ; preds = %ifend8639.i, %ifend8759.i
  %component_top_id_id1427.i.2 = phi i64 [ 4708516301177758638, %ifend8759.i ], [ %component_top_id_id1427.i.1, %ifend8639.i ]
  %component_id_id1427.i.2 = phi i64 [ 187, %ifend8759.i ], [ %component_id_id1427.i.1, %ifend8639.i ]
  %vid1427.i.2 = phi i32 [ %op8768.i6762, %ifend8759.i ], [ %vid1427.i.1, %ifend8639.i ]
  %ld8802.i = load i32, ptr inttoptr (i64 1415659455692 to ptr), align 4
  store i32 %ld8802.i, ptr inttoptr (i64 1415659455748 to ptr), align 4
  store i32 %ld8802.i, ptr inttoptr (i64 1415659455752 to ptr), align 8
  %ld8822.i = load i32, ptr inttoptr (i64 1415659455014 to ptr), align 2
  %ld8828.i = load i32, ptr inttoptr (i64 1415659455748 to ptr), align 4
  %add.narrowed6763 = add i32 %ld8828.i, %ld8822.i
  %add.narrowed.overflow6764 = icmp ult i32 %add.narrowed6763, %ld8822.i
  store i32 %add.narrowed6763, ptr inttoptr (i64 1415659455756 to ptr), align 4
  store i32 %add.narrowed6763, ptr inttoptr (i64 1415659455760 to ptr), align 16
  %t8871.i = zext i1 %add.narrowed.overflow6764 to i8
  store i8 %t8871.i, ptr inttoptr (i64 1415659457296 to ptr), align 16
  %ld8873.i = load i8, ptr inttoptr (i64 1415659455206 to ptr), align 2
  %249 = and i8 %ld8873.i, 1
  %cmp8876.i.not = icmp eq i8 %249, 0
  br i1 %cmp8876.i.not, label %ifend8961.i, label %then8879.i

then8879.i:                                       ; preds = %ifend8800.i
  %ld8882.i = load i32, ptr inttoptr (i64 1415659455756 to ptr), align 4
  %cmp8890.i.not = icmp eq i64 %component_id_id2314.i.4, 0
  %cmp8903.i.not = icmp eq i32 %vid2314.i.4, %ld8882.i
  %or.cond7026 = select i1 %cmp8890.i.not, i1 true, i1 %cmp8903.i.not
  br i1 %or.cond7026, label %ifend8920.i, label %then8909.i

then8909.i:                                       ; preds = %then8879.i
  %z8899.i = zext i32 %ld8882.i to i64
  %z8896.i = zext i32 %vid2314.i.4 to i64
  store i64 %component_id_id2314.i.4, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 159, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.4, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 3356952633707275056, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z8896.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z8899.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend8920.i

ifend8920.i:                                      ; preds = %then8879.i, %then8909.i
  %op8929.i6765 = or i32 %ld8882.i, %vid2314.i.4
  store i32 %ld8882.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld8882.i, ptr inttoptr (i64 1415659456903 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456902 to ptr), align 2
  br label %ifend8961.i

ifend8961.i:                                      ; preds = %ifend8800.i, %ifend8920.i
  %component_top_id_id2314.i.5 = phi i64 [ 3356952633707275056, %ifend8920.i ], [ %component_top_id_id2314.i.4, %ifend8800.i ]
  %component_id_id2314.i.5 = phi i64 [ 159, %ifend8920.i ], [ %component_id_id2314.i.4, %ifend8800.i ]
  %vid2314.i.5 = phi i32 [ %op8929.i6765, %ifend8920.i ], [ %vid2314.i.4, %ifend8800.i ]
  store i8 1, ptr inttoptr (i64 1415659455764 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659455765 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455766 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455767 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455768 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1415659455773 to ptr), align 1
  %ld8982.i = load i8, ptr inttoptr (i64 1415659455766 to ptr), align 2
  %250 = and i8 %ld8982.i, 1
  %cmp8985.i.not = icmp eq i8 %250, 0
  br i1 %cmp8985.i.not, label %ifend9070.i, label %ifend9029.i

ifend9029.i:                                      ; preds = %ifend8961.i
  %ld8991.i = load i32, ptr inttoptr (i64 1415659457111 to ptr), align 1
  store i32 %ld8991.i, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld8991.i, ptr inttoptr (i64 1415659455774 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455768 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659455773 to ptr), align 1
  br label %ifend9070.i

ifend9070.i:                                      ; preds = %ifend8961.i, %ifend9029.i
  %ld9072.i = load i32, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld9072.i, ptr inttoptr (i64 1415659455778 to ptr), align 2
  store i32 %ld9072.i, ptr inttoptr (i64 1415659455782 to ptr), align 2
  %ld9092.i = load i32, ptr inttoptr (i64 1415659455778 to ptr), align 2
  store i32 %ld9092.i, ptr inttoptr (i64 1415659455786 to ptr), align 2
  store i32 %ld9092.i, ptr inttoptr (i64 1415659455790 to ptr), align 2
  store i32 0, ptr inttoptr (i64 1415659455795 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455794 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659455799 to ptr), align 1
  %ld9122.i = load i8, ptr inttoptr (i64 1415659455268 to ptr), align 4
  %251 = and i8 %ld9122.i, 1
  %cmp9125.i.not = icmp eq i8 %251, 0
  br i1 %cmp9125.i.not, label %ifend9210.i, label %ifend9169.i

ifend9169.i:                                      ; preds = %ifend9070.i
  %ld9131.i = load i32, ptr inttoptr (i64 1415659455786 to ptr), align 2
  store i32 %ld9131.i, ptr inttoptr (i64 1415659455795 to ptr), align 1
  store i32 %ld9131.i, ptr inttoptr (i64 1415659455800 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659455794 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455799 to ptr), align 1
  br label %ifend9210.i

ifend9210.i:                                      ; preds = %ifend9070.i, %ifend9169.i
  store i32 0, ptr inttoptr (i64 1415659455805 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455804 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1415659455809 to ptr), align 1
  %ld9222.i = load i8, ptr inttoptr (i64 1415659455266 to ptr), align 2
  %252 = and i8 %ld9222.i, 1
  %cmp9225.i.not = icmp eq i8 %252, 0
  br i1 %cmp9225.i.not, label %ifend9310.i, label %ifend9269.i

ifend9269.i:                                      ; preds = %ifend9210.i
  %ld9231.i = load i32, ptr inttoptr (i64 1415659455786 to ptr), align 2
  store i32 %ld9231.i, ptr inttoptr (i64 1415659455805 to ptr), align 1
  store i32 %ld9231.i, ptr inttoptr (i64 1415659455810 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455804 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659455809 to ptr), align 1
  br label %ifend9310.i

ifend9310.i:                                      ; preds = %ifend9210.i, %ifend9269.i
  %ld9312.i = load i32, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld9312.i, ptr inttoptr (i64 1415659455814 to ptr), align 2
  store i32 %ld9312.i, ptr inttoptr (i64 1415659455818 to ptr), align 2
  %ld9332.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  store i32 %ld9332.i, ptr inttoptr (i64 1415659455822 to ptr), align 2
  store i32 %ld9332.i, ptr inttoptr (i64 1415659455826 to ptr), align 2
  %ld9352.i = load i32, ptr inttoptr (i64 1415659455822 to ptr), align 2
  %253 = sub i32 0, %ld9352.i
  store i32 %253, ptr inttoptr (i64 1415659455830 to ptr), align 2
  store i32 %253, ptr inttoptr (i64 1415659455834 to ptr), align 2
  %ld9373.i = load i32, ptr inttoptr (i64 1415659455822 to ptr), align 2
  %254 = lshr i32 %ld9373.i, 31
  %t9381.i = trunc nuw nsw i32 %254 to i8
  store i8 %t9381.i, ptr inttoptr (i64 1415659455838 to ptr), align 2
  store i8 %t9381.i, ptr inttoptr (i64 1415659455839 to ptr), align 1
  %ld9397.i = load i8, ptr inttoptr (i64 1415659455838 to ptr), align 2
  %255 = and i8 %ld9397.i, 1
  %cmp9403.i = icmp eq i8 %255, 0
  %.val = load i32, ptr inttoptr (i64 1415659455822 to ptr), align 2
  %.val7209 = load i32, ptr inttoptr (i64 1415659455830 to ptr), align 2
  %cnd9419.i.in = select i1 %cmp9403.i, i32 %.val, i32 %.val7209
  store i32 %cnd9419.i.in, ptr inttoptr (i64 1415659455840 to ptr), align 32
  store i32 %cnd9419.i.in, ptr inttoptr (i64 1415659455844 to ptr), align 4
  %ld9437.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  store i32 %ld9437.i, ptr inttoptr (i64 1415659455848 to ptr), align 8
  store i32 %ld9437.i, ptr inttoptr (i64 1415659455852 to ptr), align 4
  %ld9457.i = load i32, ptr inttoptr (i64 1415659455848 to ptr), align 8
  %z9458.i = zext i32 %ld9457.i to i64
  %ld9461.i = load i32, ptr inttoptr (i64 1415659454728 to ptr), align 8
  %z9462.i = zext i32 %ld9461.i to i64
  %shl9464.i = shl nuw i64 %z9462.i, 32
  %op9465.i = or disjoint i64 %shl9464.i, %z9458.i
  store i64 %op9465.i, ptr inttoptr (i64 1415659455856 to ptr), align 16
  store i64 %op9465.i, ptr inttoptr (i64 1415659455864 to ptr), align 8
  %ld9471.i = load i32, ptr inttoptr (i64 1415659455848 to ptr), align 8
  %256 = lshr i32 %ld9471.i, 31
  %t9479.i = trunc nuw nsw i32 %256 to i8
  store i8 %t9479.i, ptr inttoptr (i64 1415659455872 to ptr), align 128
  store i8 %t9479.i, ptr inttoptr (i64 1415659455873 to ptr), align 1
  %ld9495.i = load i8, ptr inttoptr (i64 1415659455872 to ptr), align 128
  %257 = and i8 %ld9495.i, 1
  %cmp9501.i = icmp eq i8 %257, 0
  br i1 %cmp9501.i, label %t_then9504.i, label %t_else9505.i

t_then9504.i:                                     ; preds = %ifend9310.i
  %ld9508.i = load i32, ptr inttoptr (i64 1415659455848 to ptr), align 8
  %z9509.i = zext i32 %ld9508.i to i64
  br label %t_end9506.i

t_else9505.i:                                     ; preds = %ifend9310.i
  %ld9512.i = load i64, ptr inttoptr (i64 1415659455856 to ptr), align 16
  br label %t_end9506.i

t_end9506.i:                                      ; preds = %t_else9505.i, %t_then9504.i
  %cnd9513.i = phi i64 [ %z9509.i, %t_then9504.i ], [ %ld9512.i, %t_else9505.i ]
  store i64 %cnd9513.i, ptr inttoptr (i64 1415659455874 to ptr), align 2
  store i64 %cnd9513.i, ptr inttoptr (i64 1415659455882 to ptr), align 2
  store i32 0, ptr inttoptr (i64 1415659456372 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1415659456371 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456391 to ptr), align 1
  %ld9529.i = load i8, ptr inttoptr (i64 1415659455608 to ptr), align 8
  %258 = and i8 %ld9529.i, 1
  %cmp9532.i.not = icmp eq i8 %258, 0
  br i1 %cmp9532.i.not, label %ifend9617.i, label %ifend9576.i

ifend9576.i:                                      ; preds = %t_end9506.i
  %ld9538.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  store i32 %ld9538.i, ptr inttoptr (i64 1415659456372 to ptr), align 4
  store i32 %ld9538.i, ptr inttoptr (i64 1415659456392 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659456371 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456391 to ptr), align 1
  br label %ifend9617.i

ifend9617.i:                                      ; preds = %t_end9506.i, %ifend9576.i
  %vid1908.i.0 = phi i32 [ %ld9538.i, %ifend9576.i ], [ 0, %t_end9506.i ]
  %component_id_id1908.i.0 = phi i64 [ 302, %ifend9576.i ], [ 0, %t_end9506.i ]
  %component_top_id_id1908.i.0 = phi i64 [ 6677576169528730736, %ifend9576.i ], [ 0, %t_end9506.i ]
  store i32 0, ptr inttoptr (i64 1415659456342 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659456341 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456361 to ptr), align 1
  %ld9629.i = load i8, ptr inttoptr (i64 1415659455628 to ptr), align 4
  %259 = and i8 %ld9629.i, 1
  %cmp9632.i.not = icmp eq i8 %259, 0
  br i1 %cmp9632.i.not, label %ifend9717.i, label %ifend9676.i

ifend9676.i:                                      ; preds = %ifend9617.i
  %ld9638.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  store i32 %ld9638.i, ptr inttoptr (i64 1415659456342 to ptr), align 2
  store i32 %ld9638.i, ptr inttoptr (i64 1415659456362 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456341 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456361 to ptr), align 1
  br label %ifend9717.i

ifend9717.i:                                      ; preds = %ifend9617.i, %ifend9676.i
  %vid1878.i.0 = phi i32 [ %ld9638.i, %ifend9676.i ], [ 0, %ifend9617.i ]
  %component_id_id1878.i.0 = phi i64 [ 301, %ifend9676.i ], [ 0, %ifend9617.i ]
  %component_top_id_id1878.i.0 = phi i64 [ 6677576169528730736, %ifend9676.i ], [ 0, %ifend9617.i ]
  %ld9719.i = load i8, ptr inttoptr (i64 1415659455660 to ptr), align 4
  %260 = and i8 %ld9719.i, 1
  %cmp9722.i.not = icmp eq i8 %260, 0
  br i1 %cmp9722.i.not, label %ifend9807.i, label %then9725.i

then9725.i:                                       ; preds = %ifend9717.i
  %ld9728.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %cmp9736.i.not = icmp eq i64 %component_id_id1427.i.2, 0
  %cmp9749.i.not = icmp eq i32 %vid1427.i.2, %ld9728.i
  %or.cond7027 = select i1 %cmp9736.i.not, i1 true, i1 %cmp9749.i.not
  br i1 %or.cond7027, label %ifend9766.i, label %then9755.i

then9755.i:                                       ; preds = %then9725.i
  %z9745.i = zext i32 %ld9728.i to i64
  %z9742.i = zext i32 %vid1427.i.2 to i64
  store i64 %component_id_id1427.i.2, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 278, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1427.i.2, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 209, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z9742.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z9745.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend9766.i

ifend9766.i:                                      ; preds = %then9725.i, %then9755.i
  store i32 %ld9728.i, ptr inttoptr (i64 1415659455891 to ptr), align 1
  store i32 %ld9728.i, ptr inttoptr (i64 1415659455911 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455890 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455910 to ptr), align 2
  br label %ifend9807.i

ifend9807.i:                                      ; preds = %ifend9717.i, %ifend9766.i
  %ld9809.i = load i32, ptr inttoptr (i64 1415659455891 to ptr), align 1
  %261 = lshr i32 %ld9809.i, 2
  store i32 %261, ptr inttoptr (i64 1415659455915 to ptr), align 1
  store i32 %261, ptr inttoptr (i64 1415659455919 to ptr), align 1
  %ld9833.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %262 = trunc i32 %ld9833.i to i8
  %t9840.i = and i8 %262, 31
  store i8 %t9840.i, ptr inttoptr (i64 1415659455923 to ptr), align 1
  store i8 %t9840.i, ptr inttoptr (i64 1415659455924 to ptr), align 4
  %ld9856.i = load i32, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld9856.i, ptr inttoptr (i64 1415659455925 to ptr), align 1
  store i32 %ld9856.i, ptr inttoptr (i64 1415659455929 to ptr), align 1
  %ld9876.i = load i32, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld9876.i, ptr inttoptr (i64 1415659455933 to ptr), align 1
  store i32 %ld9876.i, ptr inttoptr (i64 1415659455937 to ptr), align 1
  %ld9896.i = load i32, ptr inttoptr (i64 1415659455933 to ptr), align 1
  %ld9896.i.lobit = lshr i32 %ld9896.i, 31
  %t9903.i = trunc nuw nsw i32 %ld9896.i.lobit to i8
  store i8 %t9903.i, ptr inttoptr (i64 1415659455941 to ptr), align 1
  store i8 %t9903.i, ptr inttoptr (i64 1415659455942 to ptr), align 2
  %ld9919.i = load i8, ptr inttoptr (i64 1415659455941 to ptr), align 1
  %263 = and i8 %ld9919.i, 1
  %264 = xor i8 %263, 1
  store i8 %264, ptr inttoptr (i64 1415659455943 to ptr), align 1
  store i8 %264, ptr inttoptr (i64 1415659455944 to ptr), align 8
  %ld9942.i = load i8, ptr inttoptr (i64 1415659455246 to ptr), align 2
  %265 = and i8 %ld9942.i, 1
  %cmp9945.i.not = icmp eq i8 %265, 0
  br i1 %cmp9945.i.not, label %ifend10030.i, label %then9948.i

then9948.i:                                       ; preds = %ifend9807.i
  %ld9951.i = load i8, ptr inttoptr (i64 1415659455943 to ptr), align 1
  %266 = and i8 %ld9951.i, 1
  %cmp9959.i.not = icmp eq i64 %component_id_id2164.i.1, 0
  %cmp9972.i.not = icmp eq i8 %vid2164.i.1, %266
  %or.cond7028 = select i1 %cmp9959.i.not, i1 true, i1 %cmp9972.i.not
  br i1 %or.cond7028, label %ifend9989.i, label %then9978.i

then9978.i:                                       ; preds = %then9948.i
  %z9968.i = zext nneg i8 %266 to i64
  %z9965.i = zext nneg i8 %vid2164.i.1 to i64
  store i64 %component_id_id2164.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 200, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2164.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6275358078157056721, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 108, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z9965.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z9968.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend9989.i

ifend9989.i:                                      ; preds = %then9948.i, %then9978.i
  %op9998.i6766 = or i8 %266, %vid2164.i.1
  store i8 %266, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 %266, ptr inttoptr (i64 1415659456630 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456629 to ptr), align 1
  br label %ifend10030.i

ifend10030.i:                                     ; preds = %ifend9807.i, %ifend9989.i
  %component_top_id_id2164.i.2 = phi i64 [ 6275358078157056721, %ifend9989.i ], [ %component_top_id_id2164.i.1, %ifend9807.i ]
  %component_id_id2164.i.2 = phi i64 [ 200, %ifend9989.i ], [ %component_id_id2164.i.1, %ifend9807.i ]
  %vid2164.i.2 = phi i8 [ %op9998.i6766, %ifend9989.i ], [ %vid2164.i.1, %ifend9807.i ]
  %ld10032.i = load i8, ptr inttoptr (i64 1415659455244 to ptr), align 4
  %267 = and i8 %ld10032.i, 1
  %cmp10035.i.not = icmp eq i8 %267, 0
  br i1 %cmp10035.i.not, label %ifend10120.i, label %then10038.i

then10038.i:                                      ; preds = %ifend10030.i
  %ld10041.i = load i8, ptr inttoptr (i64 1415659455941 to ptr), align 1
  %268 = and i8 %ld10041.i, 1
  %cmp10049.i.not = icmp eq i64 %component_id_id2164.i.2, 0
  %cmp10062.i.not = icmp eq i8 %vid2164.i.2, %268
  %or.cond7029 = select i1 %cmp10049.i.not, i1 true, i1 %cmp10062.i.not
  br i1 %or.cond7029, label %ifend10079.i, label %then10068.i

then10068.i:                                      ; preds = %then10038.i
  %z10058.i = zext nneg i8 %268 to i64
  %z10055.i = zext nneg i8 %vid2164.i.2 to i64
  store i64 %component_id_id2164.i.2, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 198, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2164.i.2, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6275358078157056721, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 108, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z10055.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z10058.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend10079.i

ifend10079.i:                                     ; preds = %then10038.i, %then10068.i
  %op10088.i6767 = or i8 %268, %vid2164.i.2
  store i8 %268, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 %268, ptr inttoptr (i64 1415659456632 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456631 to ptr), align 1
  br label %ifend10120.i

ifend10120.i:                                     ; preds = %ifend10030.i, %ifend10079.i
  %component_top_id_id2164.i.3 = phi i64 [ 6275358078157056721, %ifend10079.i ], [ %component_top_id_id2164.i.2, %ifend10030.i ]
  %component_id_id2164.i.3 = phi i64 [ 198, %ifend10079.i ], [ %component_id_id2164.i.2, %ifend10030.i ]
  %vid2164.i.3 = phi i8 [ %op10088.i6767, %ifend10079.i ], [ %vid2164.i.2, %ifend10030.i ]
  %ld10122.i = load i32, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld10122.i, ptr inttoptr (i64 1415659455945 to ptr), align 1
  store i32 %ld10122.i, ptr inttoptr (i64 1415659455949 to ptr), align 1
  %ld10142.i = load i32, ptr inttoptr (i64 1415659455945 to ptr), align 1
  %cmp10146.i = icmp eq i32 %ld10142.i, 0
  %t10149.i = zext i1 %cmp10146.i to i8
  store i8 %t10149.i, ptr inttoptr (i64 1415659455953 to ptr), align 1
  store i8 %t10149.i, ptr inttoptr (i64 1415659455954 to ptr), align 2
  %ld10165.i = load i32, ptr inttoptr (i64 1415659455945 to ptr), align 1
  %ld10165.i.lobit = lshr i32 %ld10165.i, 31
  %t10174.i = trunc nuw nsw i32 %ld10165.i.lobit to i8
  store i8 %t10174.i, ptr inttoptr (i64 1415659455955 to ptr), align 1
  store i8 %t10174.i, ptr inttoptr (i64 1415659455956 to ptr), align 4
  %ld10190.i = load i8, ptr inttoptr (i64 1415659455955 to ptr), align 1
  %ld10194.i = load i8, ptr inttoptr (i64 1415659455953 to ptr), align 1
  %269 = or i8 %ld10194.i, %ld10190.i
  %op10199.i6768 = and i8 %269, 1
  store i8 %op10199.i6768, ptr inttoptr (i64 1415659455957 to ptr), align 1
  store i8 %op10199.i6768, ptr inttoptr (i64 1415659455958 to ptr), align 2
  %ld10218.i = load i8, ptr inttoptr (i64 1415659455957 to ptr), align 1
  %270 = and i8 %ld10218.i, 1
  %271 = xor i8 %270, 1
  store i8 %271, ptr inttoptr (i64 1415659455959 to ptr), align 1
  store i8 %271, ptr inttoptr (i64 1415659455960 to ptr), align 8
  %ld10241.i = load i8, ptr inttoptr (i64 1415659455100 to ptr), align 4
  %272 = and i8 %ld10241.i, 1
  %cmp10244.i.not = icmp eq i8 %272, 0
  br i1 %cmp10244.i.not, label %ifend10329.i, label %then10247.i

then10247.i:                                      ; preds = %ifend10120.i
  %ld10250.i = load i8, ptr inttoptr (i64 1415659455959 to ptr), align 1
  %273 = and i8 %ld10250.i, 1
  %cmp10258.i.not = icmp eq i64 %component_id_id2164.i.3, 0
  %cmp10271.i.not = icmp eq i8 %vid2164.i.3, %273
  %or.cond7030 = select i1 %cmp10258.i.not, i1 true, i1 %cmp10271.i.not
  br i1 %or.cond7030, label %ifend10288.i, label %then10277.i

then10277.i:                                      ; preds = %then10247.i
  %z10267.i = zext nneg i8 %273 to i64
  %z10264.i = zext nneg i8 %vid2164.i.3 to i64
  store i64 %component_id_id2164.i.3, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 182, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2164.i.3, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4708516301177758638, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 108, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z10264.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z10267.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend10288.i

ifend10288.i:                                     ; preds = %then10247.i, %then10277.i
  %op10297.i6769 = or i8 %273, %vid2164.i.3
  store i8 %273, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 %273, ptr inttoptr (i64 1415659456636 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456635 to ptr), align 1
  br label %ifend10329.i

ifend10329.i:                                     ; preds = %ifend10120.i, %ifend10288.i
  %component_top_id_id2164.i.4 = phi i64 [ 4708516301177758638, %ifend10288.i ], [ %component_top_id_id2164.i.3, %ifend10120.i ]
  %component_id_id2164.i.4 = phi i64 [ 182, %ifend10288.i ], [ %component_id_id2164.i.3, %ifend10120.i ]
  %vid2164.i.4 = phi i8 [ %op10297.i6769, %ifend10288.i ], [ %vid2164.i.3, %ifend10120.i ]
  %ld10331.i = load i8, ptr inttoptr (i64 1415659455098 to ptr), align 2
  %274 = and i8 %ld10331.i, 1
  %cmp10334.i.not = icmp eq i8 %274, 0
  br i1 %cmp10334.i.not, label %ifend10419.i, label %then10337.i

then10337.i:                                      ; preds = %ifend10329.i
  %ld10340.i = load i8, ptr inttoptr (i64 1415659455957 to ptr), align 1
  %275 = and i8 %ld10340.i, 1
  %cmp10348.i.not = icmp eq i64 %component_id_id2164.i.4, 0
  %cmp10361.i.not = icmp eq i8 %vid2164.i.4, %275
  %or.cond7031 = select i1 %cmp10348.i.not, i1 true, i1 %cmp10361.i.not
  br i1 %or.cond7031, label %ifend10378.i, label %then10367.i

then10367.i:                                      ; preds = %then10337.i
  %z10357.i = zext nneg i8 %275 to i64
  %z10354.i = zext nneg i8 %vid2164.i.4 to i64
  store i64 %component_id_id2164.i.4, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 181, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2164.i.4, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4708516301177758638, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 108, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z10354.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z10357.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend10378.i

ifend10378.i:                                     ; preds = %then10337.i, %then10367.i
  %op10387.i6770 = or i8 %275, %vid2164.i.4
  store i8 %275, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 %275, ptr inttoptr (i64 1415659456640 to ptr), align 128
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456639 to ptr), align 1
  br label %ifend10419.i

ifend10419.i:                                     ; preds = %ifend10329.i, %ifend10378.i
  %component_top_id_id2164.i.5 = phi i64 [ 4708516301177758638, %ifend10378.i ], [ %component_top_id_id2164.i.4, %ifend10329.i ]
  %component_id_id2164.i.5 = phi i64 [ 181, %ifend10378.i ], [ %component_id_id2164.i.4, %ifend10329.i ]
  %vid2164.i.5 = phi i8 [ %op10387.i6770, %ifend10378.i ], [ %vid2164.i.4, %ifend10329.i ]
  %ld10421.i = load i32, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld10421.i, ptr inttoptr (i64 1415659455961 to ptr), align 1
  store i32 %ld10421.i, ptr inttoptr (i64 1415659455965 to ptr), align 1
  %ld10441.i = load i32, ptr inttoptr (i64 1415659455404 to ptr), align 4
  %ld10447.i = load i32, ptr inttoptr (i64 1415659455961 to ptr), align 1
  %add.narrowed6771 = add i32 %ld10447.i, %ld10441.i
  %add.narrowed.overflow6772 = icmp ult i32 %add.narrowed6771, %ld10441.i
  store i32 %add.narrowed6771, ptr inttoptr (i64 1415659455969 to ptr), align 1
  store i32 %add.narrowed6771, ptr inttoptr (i64 1415659455973 to ptr), align 1
  %t10490.i = zext i1 %add.narrowed.overflow6772 to i8
  store i8 %t10490.i, ptr inttoptr (i64 1415659457273 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1415659455978 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659455977 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455982 to ptr), align 2
  %ld10502.i = load i8, ptr inttoptr (i64 1415659455186 to ptr), align 2
  %276 = and i8 %ld10502.i, 1
  %cmp10505.i.not = icmp eq i8 %276, 0
  br i1 %cmp10505.i.not, label %ifend10590.i, label %ifend10549.i

ifend10549.i:                                     ; preds = %ifend10419.i
  %ld10511.i = load i32, ptr inttoptr (i64 1415659455969 to ptr), align 1
  store i32 %ld10511.i, ptr inttoptr (i64 1415659455978 to ptr), align 2
  store i32 %ld10511.i, ptr inttoptr (i64 1415659455983 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455977 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455982 to ptr), align 2
  br label %ifend10590.i

ifend10590.i:                                     ; preds = %ifend10419.i, %ifend10549.i
  %ld10592.i = load i32, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld10592.i, ptr inttoptr (i64 1415659455987 to ptr), align 1
  store i32 %ld10592.i, ptr inttoptr (i64 1415659455991 to ptr), align 1
  %ld10612.i = load i32, ptr inttoptr (i64 1415659455987 to ptr), align 1
  %ld10616.i = load i16, ptr inttoptr (i64 1415659455412 to ptr), align 4
  %277 = zext i16 %ld10616.i to i32
  %op10621.i6773 = xor i32 %ld10612.i, %277
  store i32 %op10621.i6773, ptr inttoptr (i64 1415659455995 to ptr), align 1
  store i32 %op10621.i6773, ptr inttoptr (i64 1415659455999 to ptr), align 1
  %ld10640.i = load i8, ptr inttoptr (i64 1415659455124 to ptr), align 4
  %278 = and i8 %ld10640.i, 1
  %cmp10643.i.not = icmp eq i8 %278, 0
  br i1 %cmp10643.i.not, label %ifend10728.i, label %then10646.i

then10646.i:                                      ; preds = %ifend10590.i
  %ld10649.i = load i32, ptr inttoptr (i64 1415659455995 to ptr), align 1
  %cmp10657.i.not = icmp eq i64 %component_id_id2314.i.5, 0
  %cmp10670.i.not = icmp eq i32 %vid2314.i.5, %ld10649.i
  %or.cond7032 = select i1 %cmp10657.i.not, i1 true, i1 %cmp10670.i.not
  br i1 %or.cond7032, label %ifend10687.i, label %then10676.i

then10676.i:                                      ; preds = %then10646.i
  %z10666.i = zext i32 %ld10649.i to i64
  %z10663.i = zext i32 %vid2314.i.5 to i64
  store i64 %component_id_id2314.i.5, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 98, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.5, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4400738755849479578, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z10663.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z10666.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend10687.i

ifend10687.i:                                     ; preds = %then10646.i, %then10676.i
  %op10696.i6774 = or i32 %ld10649.i, %vid2314.i.5
  store i32 %ld10649.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld10649.i, ptr inttoptr (i64 1415659456913 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456912 to ptr), align 16
  br label %ifend10728.i

ifend10728.i:                                     ; preds = %ifend10590.i, %ifend10687.i
  %component_top_id_id2314.i.6 = phi i64 [ 4400738755849479578, %ifend10687.i ], [ %component_top_id_id2314.i.5, %ifend10590.i ]
  %component_id_id2314.i.6 = phi i64 [ 98, %ifend10687.i ], [ %component_id_id2314.i.5, %ifend10590.i ]
  %vid2314.i.6 = phi i32 [ %op10696.i6774, %ifend10687.i ], [ %vid2314.i.5, %ifend10590.i ]
  %ld10730.i = load i32, ptr inttoptr (i64 1415659455987 to ptr), align 1
  %ld10734.i = load i16, ptr inttoptr (i64 1415659455412 to ptr), align 4
  %279 = zext i16 %ld10734.i to i32
  %op10739.i6775 = or i32 %ld10730.i, %279
  store i32 %op10739.i6775, ptr inttoptr (i64 1415659456003 to ptr), align 1
  store i32 %op10739.i6775, ptr inttoptr (i64 1415659456007 to ptr), align 1
  %ld10758.i = load i8, ptr inttoptr (i64 1415659455122 to ptr), align 2
  %280 = and i8 %ld10758.i, 1
  %cmp10761.i.not = icmp eq i8 %280, 0
  br i1 %cmp10761.i.not, label %ifend10846.i, label %then10764.i

then10764.i:                                      ; preds = %ifend10728.i
  %ld10767.i = load i32, ptr inttoptr (i64 1415659456003 to ptr), align 1
  %cmp10775.i.not = icmp eq i64 %component_id_id2314.i.6, 0
  %cmp10788.i.not = icmp eq i32 %vid2314.i.6, %ld10767.i
  %or.cond7033 = select i1 %cmp10775.i.not, i1 true, i1 %cmp10788.i.not
  br i1 %or.cond7033, label %ifend10805.i, label %then10794.i

then10794.i:                                      ; preds = %then10764.i
  %z10784.i = zext i32 %ld10767.i to i64
  %z10781.i = zext i32 %vid2314.i.6 to i64
  store i64 %component_id_id2314.i.6, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 99, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.6, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4400738755849479578, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z10781.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z10784.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend10805.i

ifend10805.i:                                     ; preds = %then10764.i, %then10794.i
  %op10814.i6776 = or i32 %ld10767.i, %vid2314.i.6
  store i32 %ld10767.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld10767.i, ptr inttoptr (i64 1415659456918 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456917 to ptr), align 1
  br label %ifend10846.i

ifend10846.i:                                     ; preds = %ifend10728.i, %ifend10805.i
  %component_top_id_id2314.i.7 = phi i64 [ 4400738755849479578, %ifend10805.i ], [ %component_top_id_id2314.i.6, %ifend10728.i ]
  %component_id_id2314.i.7 = phi i64 [ 99, %ifend10805.i ], [ %component_id_id2314.i.6, %ifend10728.i ]
  %vid2314.i.7 = phi i32 [ %op10814.i6776, %ifend10805.i ], [ %vid2314.i.6, %ifend10728.i ]
  %ld10848.i = load i32, ptr inttoptr (i64 1415659455987 to ptr), align 1
  %ld10852.i = load i16, ptr inttoptr (i64 1415659455412 to ptr), align 4
  %281 = zext i16 %ld10852.i to i32
  %op10857.i6777 = and i32 %ld10848.i, %281
  store i32 %op10857.i6777, ptr inttoptr (i64 1415659456011 to ptr), align 1
  store i32 %op10857.i6777, ptr inttoptr (i64 1415659456015 to ptr), align 1
  %ld10876.i = load i8, ptr inttoptr (i64 1415659455120 to ptr), align 16
  %282 = and i8 %ld10876.i, 1
  %cmp10879.i.not = icmp eq i8 %282, 0
  br i1 %cmp10879.i.not, label %ifend10964.i, label %then10882.i

then10882.i:                                      ; preds = %ifend10846.i
  %ld10885.i = load i32, ptr inttoptr (i64 1415659456011 to ptr), align 1
  %cmp10893.i.not = icmp eq i64 %component_id_id2314.i.7, 0
  %cmp10906.i.not = icmp eq i32 %vid2314.i.7, %ld10885.i
  %or.cond7034 = select i1 %cmp10893.i.not, i1 true, i1 %cmp10906.i.not
  br i1 %or.cond7034, label %ifend10923.i, label %then10912.i

then10912.i:                                      ; preds = %then10882.i
  %z10902.i = zext i32 %ld10885.i to i64
  %z10899.i = zext i32 %vid2314.i.7 to i64
  store i64 %component_id_id2314.i.7, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 100, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.7, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4400738755849479578, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z10899.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z10902.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend10923.i

ifend10923.i:                                     ; preds = %then10882.i, %then10912.i
  %op10932.i6778 = or i32 %ld10885.i, %vid2314.i.7
  store i32 %ld10885.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld10885.i, ptr inttoptr (i64 1415659456923 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456922 to ptr), align 2
  br label %ifend10964.i

ifend10964.i:                                     ; preds = %ifend10846.i, %ifend10923.i
  %component_top_id_id2314.i.8 = phi i64 [ 4400738755849479578, %ifend10923.i ], [ %component_top_id_id2314.i.7, %ifend10846.i ]
  %component_id_id2314.i.8 = phi i64 [ 100, %ifend10923.i ], [ %component_id_id2314.i.7, %ifend10846.i ]
  %vid2314.i.8 = phi i32 [ %op10932.i6778, %ifend10923.i ], [ %vid2314.i.7, %ifend10846.i ]
  %ld10966.i = load i32, ptr inttoptr (i64 1415659455987 to ptr), align 1
  %ld10970.i = load i32, ptr inttoptr (i64 1415659455430 to ptr), align 2
  %cmp10973.i = icmp ult i32 %ld10966.i, %ld10970.i
  %t10976.i = zext i1 %cmp10973.i to i8
  store i8 %t10976.i, ptr inttoptr (i64 1415659456019 to ptr), align 1
  store i8 %t10976.i, ptr inttoptr (i64 1415659456020 to ptr), align 4
  %ld10992.i = load i8, ptr inttoptr (i64 1415659455118 to ptr), align 2
  %283 = and i8 %ld10992.i, 1
  %cmp10995.i.not = icmp eq i8 %283, 0
  br i1 %cmp10995.i.not, label %ifend11080.i, label %then10998.i

then10998.i:                                      ; preds = %ifend10964.i
  %ld11001.i = load i8, ptr inttoptr (i64 1415659456019 to ptr), align 1
  %284 = and i8 %ld11001.i, 1
  %cmp11009.i.not = icmp eq i64 %component_id_id2314.i.8, 0
  br i1 %cmp11009.i.not, label %ifend11039.i, label %rhs11012.i

rhs11012.i:                                       ; preds = %then10998.i
  %z11015.i = zext i32 %vid2314.i.8 to i64
  %z11018.i = zext nneg i8 %284 to i64
  %cmp11022.i.not = icmp eq i64 %z11015.i, %z11018.i
  br i1 %cmp11022.i.not, label %ifend11039.i, label %then11028.i

then11028.i:                                      ; preds = %rhs11012.i
  store i64 %component_id_id2314.i.8, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 101, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.8, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4400738755849479578, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z11015.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z11018.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend11039.i

ifend11039.i:                                     ; preds = %rhs11012.i, %then10998.i, %then11028.i
  %285 = zext nneg i8 %284 to i32
  %t11052.i = or i32 %vid2314.i.8, %285
  store i32 %285, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %285, ptr inttoptr (i64 1415659456933 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456932 to ptr), align 4
  br label %ifend11080.i

ifend11080.i:                                     ; preds = %ifend10964.i, %ifend11039.i
  %component_top_id_id2314.i.9 = phi i64 [ 4400738755849479578, %ifend11039.i ], [ %component_top_id_id2314.i.8, %ifend10964.i ]
  %component_id_id2314.i.9 = phi i64 [ 101, %ifend11039.i ], [ %component_id_id2314.i.8, %ifend10964.i ]
  %vid2314.i.9 = phi i32 [ %t11052.i, %ifend11039.i ], [ %vid2314.i.8, %ifend10964.i ]
  %ld11082.i = load i32, ptr inttoptr (i64 1415659455987 to ptr), align 1
  %ld11086.i = load i32, ptr inttoptr (i64 1415659455430 to ptr), align 2
  %cmp11095.i = icmp slt i32 %ld11082.i, %ld11086.i
  %t11098.i = zext i1 %cmp11095.i to i8
  store i8 %t11098.i, ptr inttoptr (i64 1415659456021 to ptr), align 1
  store i8 %t11098.i, ptr inttoptr (i64 1415659456022 to ptr), align 2
  %ld11114.i = load i8, ptr inttoptr (i64 1415659455116 to ptr), align 4
  %286 = and i8 %ld11114.i, 1
  %cmp11117.i.not = icmp eq i8 %286, 0
  br i1 %cmp11117.i.not, label %ifend11202.i, label %then11120.i

then11120.i:                                      ; preds = %ifend11080.i
  %ld11123.i = load i8, ptr inttoptr (i64 1415659456021 to ptr), align 1
  %287 = and i8 %ld11123.i, 1
  %cmp11131.i.not = icmp eq i64 %component_id_id2314.i.9, 0
  br i1 %cmp11131.i.not, label %ifend11161.i, label %rhs11134.i

rhs11134.i:                                       ; preds = %then11120.i
  %z11137.i = zext i32 %vid2314.i.9 to i64
  %z11140.i = zext nneg i8 %287 to i64
  %cmp11144.i.not = icmp eq i64 %z11137.i, %z11140.i
  br i1 %cmp11144.i.not, label %ifend11161.i, label %then11150.i

then11150.i:                                      ; preds = %rhs11134.i
  store i64 %component_id_id2314.i.9, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 102, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.9, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4400738755849479578, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z11137.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z11140.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend11161.i

ifend11161.i:                                     ; preds = %rhs11134.i, %then11120.i, %then11150.i
  %288 = zext nneg i8 %287 to i32
  %t11174.i = or i32 %vid2314.i.9, %288
  store i32 %288, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %288, ptr inttoptr (i64 1415659456943 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456942 to ptr), align 2
  br label %ifend11202.i

ifend11202.i:                                     ; preds = %ifend11080.i, %ifend11161.i
  %component_top_id_id2314.i.10 = phi i64 [ 4400738755849479578, %ifend11161.i ], [ %component_top_id_id2314.i.9, %ifend11080.i ]
  %component_id_id2314.i.10 = phi i64 [ 102, %ifend11161.i ], [ %component_id_id2314.i.9, %ifend11080.i ]
  %vid2314.i.10 = phi i32 [ %t11174.i, %ifend11161.i ], [ %vid2314.i.9, %ifend11080.i ]
  %ld11204.i = load i32, ptr inttoptr (i64 1415659455987 to ptr), align 1
  %ld11210.i = load i32, ptr inttoptr (i64 1415659455430 to ptr), align 2
  %add.narrowed6779 = add i32 %ld11210.i, %ld11204.i
  %add.narrowed.overflow6780 = icmp ult i32 %add.narrowed6779, %ld11204.i
  store i32 %add.narrowed6779, ptr inttoptr (i64 1415659456023 to ptr), align 1
  store i32 %add.narrowed6779, ptr inttoptr (i64 1415659456027 to ptr), align 1
  %t11253.i = zext i1 %add.narrowed.overflow6780 to i8
  store i8 %t11253.i, ptr inttoptr (i64 1415659457272 to ptr), align 8
  %ld11255.i = load i8, ptr inttoptr (i64 1415659455114 to ptr), align 2
  %289 = and i8 %ld11255.i, 1
  %cmp11258.i.not = icmp eq i8 %289, 0
  br i1 %cmp11258.i.not, label %ifend11343.i, label %then11261.i

then11261.i:                                      ; preds = %ifend11202.i
  %ld11264.i = load i32, ptr inttoptr (i64 1415659456023 to ptr), align 1
  %cmp11272.i.not = icmp eq i64 %component_id_id2314.i.10, 0
  %cmp11285.i.not = icmp eq i32 %vid2314.i.10, %ld11264.i
  %or.cond7035 = select i1 %cmp11272.i.not, i1 true, i1 %cmp11285.i.not
  br i1 %or.cond7035, label %ifend11302.i, label %then11291.i

then11291.i:                                      ; preds = %then11261.i
  %z11281.i = zext i32 %ld11264.i to i64
  %z11278.i = zext i32 %vid2314.i.10 to i64
  store i64 %component_id_id2314.i.10, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 89, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.10, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4400738755849479578, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z11278.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z11281.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend11302.i

ifend11302.i:                                     ; preds = %then11261.i, %then11291.i
  %op11311.i6781 = or i32 %ld11264.i, %vid2314.i.10
  store i32 %ld11264.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld11264.i, ptr inttoptr (i64 1415659456953 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456952 to ptr), align 8
  br label %ifend11343.i

ifend11343.i:                                     ; preds = %ifend11202.i, %ifend11302.i
  %component_top_id_id2314.i.11 = phi i64 [ 4400738755849479578, %ifend11302.i ], [ %component_top_id_id2314.i.10, %ifend11202.i ]
  %component_id_id2314.i.11 = phi i64 [ 89, %ifend11302.i ], [ %component_id_id2314.i.10, %ifend11202.i ]
  %vid2314.i.11 = phi i32 [ %op11311.i6781, %ifend11302.i ], [ %vid2314.i.10, %ifend11202.i ]
  store i32 0, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i8 0, ptr inttoptr (i64 1415659456031 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456036 to ptr), align 4
  %ld11360.i = load i8, ptr inttoptr (i64 1415659455766 to ptr), align 2
  %290 = and i8 %ld11360.i, 1
  %cmp11363.i.not = icmp eq i8 %290, 0
  br i1 %cmp11363.i.not, label %ifend11448.i, label %ifend11407.i

ifend11407.i:                                     ; preds = %ifend11343.i
  %ld11369.i = load i32, ptr inttoptr (i64 1415659457103 to ptr), align 1
  store i32 %ld11369.i, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i32 %ld11369.i, ptr inttoptr (i64 1415659456037 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456031 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456036 to ptr), align 4
  br label %ifend11448.i

ifend11448.i:                                     ; preds = %ifend11343.i, %ifend11407.i
  %ld11450.i = load i32, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i32 %ld11450.i, ptr inttoptr (i64 1415659456047 to ptr), align 1
  store i32 %ld11450.i, ptr inttoptr (i64 1415659456051 to ptr), align 1
  %ld11470.i = load i32, ptr inttoptr (i64 1415659456047 to ptr), align 1
  store i32 %ld11470.i, ptr inttoptr (i64 1415659456055 to ptr), align 1
  store i32 %ld11470.i, ptr inttoptr (i64 1415659456059 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1415659456064 to ptr), align 64
  store i8 0, ptr inttoptr (i64 1415659456063 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456068 to ptr), align 4
  %ld11500.i = load i8, ptr inttoptr (i64 1415659455268 to ptr), align 4
  %291 = and i8 %ld11500.i, 1
  %cmp11503.i.not = icmp eq i8 %291, 0
  br i1 %cmp11503.i.not, label %ifend11588.i, label %ifend11547.i

ifend11547.i:                                     ; preds = %ifend11448.i
  %ld11509.i = load i32, ptr inttoptr (i64 1415659456055 to ptr), align 1
  store i32 %ld11509.i, ptr inttoptr (i64 1415659456064 to ptr), align 64
  store i32 %ld11509.i, ptr inttoptr (i64 1415659456069 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456063 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456068 to ptr), align 4
  br label %ifend11588.i

ifend11588.i:                                     ; preds = %ifend11448.i, %ifend11547.i
  store i32 0, ptr inttoptr (i64 1415659456074 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659456073 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456078 to ptr), align 2
  %ld11600.i = load i8, ptr inttoptr (i64 1415659455266 to ptr), align 2
  %292 = and i8 %ld11600.i, 1
  %cmp11603.i.not = icmp eq i8 %292, 0
  br i1 %cmp11603.i.not, label %ifend11688.i, label %ifend11647.i

ifend11647.i:                                     ; preds = %ifend11588.i
  %ld11609.i = load i32, ptr inttoptr (i64 1415659456055 to ptr), align 1
  store i32 %ld11609.i, ptr inttoptr (i64 1415659456074 to ptr), align 2
  store i32 %ld11609.i, ptr inttoptr (i64 1415659456079 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456073 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456078 to ptr), align 2
  br label %ifend11688.i

ifend11688.i:                                     ; preds = %ifend11588.i, %ifend11647.i
  %ld11690.i = load i32, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i32 %ld11690.i, ptr inttoptr (i64 1415659456083 to ptr), align 1
  store i32 %ld11690.i, ptr inttoptr (i64 1415659456087 to ptr), align 1
  %ld11710.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  store i32 %ld11710.i, ptr inttoptr (i64 1415659456091 to ptr), align 1
  store i32 %ld11710.i, ptr inttoptr (i64 1415659456095 to ptr), align 1
  %ld11730.i = load i32, ptr inttoptr (i64 1415659456091 to ptr), align 1
  %293 = lshr i32 %ld11730.i, 31
  %t11738.i = trunc nuw nsw i32 %293 to i8
  store i8 %t11738.i, ptr inttoptr (i64 1415659456099 to ptr), align 1
  store i8 %t11738.i, ptr inttoptr (i64 1415659456100 to ptr), align 4
  %ld11754.i = load i8, ptr inttoptr (i64 1415659455838 to ptr), align 2
  %ld11758.i = load i8, ptr inttoptr (i64 1415659456099 to ptr), align 1
  %294 = xor i8 %ld11758.i, %ld11754.i
  %op11763.i6782 = and i8 %294, 1
  store i8 %op11763.i6782, ptr inttoptr (i64 1415659456101 to ptr), align 1
  store i8 %op11763.i6782, ptr inttoptr (i64 1415659456102 to ptr), align 2
  %ld11782.i = load i32, ptr inttoptr (i64 1415659456091 to ptr), align 1
  %295 = sub i32 0, %ld11782.i
  store i32 %295, ptr inttoptr (i64 1415659456103 to ptr), align 1
  store i32 %295, ptr inttoptr (i64 1415659456107 to ptr), align 1
  %ld11804.i = load i8, ptr inttoptr (i64 1415659456099 to ptr), align 1
  %296 = and i8 %ld11804.i, 1
  %cmp11810.i = icmp eq i8 %296, 0
  %.val7210 = load i32, ptr inttoptr (i64 1415659456091 to ptr), align 1
  %.val7211 = load i32, ptr inttoptr (i64 1415659456103 to ptr), align 1
  %cnd11826.i.in = select i1 %cmp11810.i, i32 %.val7210, i32 %.val7211
  store i32 %cnd11826.i.in, ptr inttoptr (i64 1415659456111 to ptr), align 1
  store i32 %cnd11826.i.in, ptr inttoptr (i64 1415659456115 to ptr), align 1
  %ld11844.i = load i32, ptr inttoptr (i64 1415659455840 to ptr), align 32
  %ld11850.i = load i32, ptr inttoptr (i64 1415659456111 to ptr), align 1
  %bz11863.i = icmp eq i32 %ld11850.i, 0
  %narrow = call i32 @llvm.umax.i32(i32 %ld11850.i, i32 1)
  %297 = urem i32 %ld11844.i, %narrow
  %rz11866.i.v = select i1 %bz11863.i, i32 %ld11844.i, i32 %297
  store i32 %rz11866.i.v, ptr inttoptr (i64 1415659456119 to ptr), align 1
  store i32 %rz11866.i.v, ptr inttoptr (i64 1415659456123 to ptr), align 1
  %ld11889.i = load i32, ptr inttoptr (i64 1415659456119 to ptr), align 1
  %298 = sub i32 0, %ld11889.i
  store i32 %298, ptr inttoptr (i64 1415659456127 to ptr), align 1
  store i32 %298, ptr inttoptr (i64 1415659456131 to ptr), align 1
  %ld11911.i = load i8, ptr inttoptr (i64 1415659456101 to ptr), align 1
  %299 = and i8 %ld11911.i, 1
  %cmp11917.i = icmp eq i8 %299, 0
  %.val7212 = load i32, ptr inttoptr (i64 1415659456119 to ptr), align 1
  %.val7213 = load i32, ptr inttoptr (i64 1415659456127 to ptr), align 1
  %cnd11933.i.in = select i1 %cmp11917.i, i32 %.val7212, i32 %.val7213
  store i32 %cnd11933.i.in, ptr inttoptr (i64 1415659456135 to ptr), align 1
  store i32 %cnd11933.i.in, ptr inttoptr (i64 1415659456139 to ptr), align 1
  %ld11951.i = load i8, ptr inttoptr (i64 1415659455616 to ptr), align 128
  %300 = and i8 %ld11951.i, 1
  %cmp11954.i.not = icmp eq i8 %300, 0
  br i1 %cmp11954.i.not, label %ifend12039.i, label %then11957.i

then11957.i:                                      ; preds = %ifend11688.i
  %ld11960.i = load i32, ptr inttoptr (i64 1415659456135 to ptr), align 1
  %cmp11981.i.not = icmp eq i32 %vid1878.i.0, %ld11960.i
  %or.cond7037 = select i1 %cmp9632.i.not, i1 true, i1 %cmp11981.i.not
  br i1 %or.cond7037, label %ifend11998.i, label %then11987.i

then11987.i:                                      ; preds = %then11957.i
  %z11977.i = zext i32 %ld11960.i to i64
  %z11974.i = zext i32 %vid1878.i.0 to i64
  store i64 %component_id_id1878.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 323, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1878.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z11974.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z11977.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend11998.i

ifend11998.i:                                     ; preds = %then11957.i, %then11987.i
  %op12007.i6783 = or i32 %ld11960.i, %vid1878.i.0
  store i32 %ld11960.i, ptr inttoptr (i64 1415659456342 to ptr), align 2
  store i32 %ld11960.i, ptr inttoptr (i64 1415659456352 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1415659456341 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456351 to ptr), align 1
  br label %ifend12039.i

ifend12039.i:                                     ; preds = %ifend11688.i, %ifend11998.i
  %vid1878.i.1 = phi i32 [ %op12007.i6783, %ifend11998.i ], [ %vid1878.i.0, %ifend11688.i ]
  %component_id_id1878.i.1 = phi i64 [ 323, %ifend11998.i ], [ %component_id_id1878.i.0, %ifend11688.i ]
  %component_top_id_id1878.i.1 = phi i64 [ 6677576169528730736, %ifend11998.i ], [ %component_top_id_id1878.i.0, %ifend11688.i ]
  %ld12041.i = load i32, ptr inttoptr (i64 1415659455840 to ptr), align 32
  %ld12047.i = load i32, ptr inttoptr (i64 1415659456111 to ptr), align 1
  %bz12060.i = icmp eq i32 %ld12047.i, 0
  %narrow6784 = call i32 @llvm.umax.i32(i32 %ld12047.i, i32 1)
  %301 = udiv i32 %ld12041.i, %narrow6784
  %narrow6785 = select i1 %bz12060.i, i32 0, i32 %301
  store i32 %narrow6785, ptr inttoptr (i64 1415659456143 to ptr), align 1
  store i32 %narrow6785, ptr inttoptr (i64 1415659456147 to ptr), align 1
  %ld12086.i = load i32, ptr inttoptr (i64 1415659456143 to ptr), align 1
  %302 = sub i32 0, %ld12086.i
  store i32 %302, ptr inttoptr (i64 1415659456151 to ptr), align 1
  store i32 %302, ptr inttoptr (i64 1415659456155 to ptr), align 1
  %ld12108.i = load i8, ptr inttoptr (i64 1415659456101 to ptr), align 1
  %303 = and i8 %ld12108.i, 1
  %cmp12114.i = icmp eq i8 %303, 0
  %.val7214 = load i32, ptr inttoptr (i64 1415659456143 to ptr), align 1
  %.val7215 = load i32, ptr inttoptr (i64 1415659456151 to ptr), align 1
  %cnd12130.i.in = select i1 %cmp12114.i, i32 %.val7214, i32 %.val7215
  store i32 %cnd12130.i.in, ptr inttoptr (i64 1415659456159 to ptr), align 1
  store i32 %cnd12130.i.in, ptr inttoptr (i64 1415659456163 to ptr), align 1
  %ld12148.i = load i8, ptr inttoptr (i64 1415659455616 to ptr), align 128
  %304 = and i8 %ld12148.i, 1
  %cmp12151.i.not = icmp eq i8 %304, 0
  br i1 %cmp12151.i.not, label %ifend12236.i, label %then12154.i

then12154.i:                                      ; preds = %ifend12039.i
  %ld12157.i = load i32, ptr inttoptr (i64 1415659456159 to ptr), align 1
  %cmp12178.i.not = icmp eq i32 %vid1908.i.0, %ld12157.i
  %or.cond7039 = select i1 %cmp9532.i.not, i1 true, i1 %cmp12178.i.not
  br i1 %or.cond7039, label %ifend12195.i, label %then12184.i

then12184.i:                                      ; preds = %then12154.i
  %z12174.i = zext i32 %ld12157.i to i64
  %z12171.i = zext i32 %vid1908.i.0 to i64
  store i64 %component_id_id1908.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 322, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1908.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z12171.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z12174.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend12195.i

ifend12195.i:                                     ; preds = %then12154.i, %then12184.i
  %op12204.i6786 = or i32 %ld12157.i, %vid1908.i.0
  store i32 %ld12157.i, ptr inttoptr (i64 1415659456372 to ptr), align 4
  store i32 %ld12157.i, ptr inttoptr (i64 1415659456382 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456371 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456381 to ptr), align 1
  br label %ifend12236.i

ifend12236.i:                                     ; preds = %ifend12039.i, %ifend12195.i
  %vid1908.i.1 = phi i32 [ %op12204.i6786, %ifend12195.i ], [ %vid1908.i.0, %ifend12039.i ]
  %component_id_id1908.i.1 = phi i64 [ 322, %ifend12195.i ], [ %component_id_id1908.i.0, %ifend12039.i ]
  %component_top_id_id1908.i.1 = phi i64 [ 6677576169528730736, %ifend12195.i ], [ %component_top_id_id1908.i.0, %ifend12039.i ]
  %ld12238.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  store i32 %ld12238.i, ptr inttoptr (i64 1415659456167 to ptr), align 1
  store i32 %ld12238.i, ptr inttoptr (i64 1415659456171 to ptr), align 1
  %ld12258.i = load i32, ptr inttoptr (i64 1415659456167 to ptr), align 1
  %z12259.i = zext i32 %ld12258.i to i64
  %ld12262.i = load i32, ptr inttoptr (i64 1415659454720 to ptr), align 256
  %z12263.i = zext i32 %ld12262.i to i64
  %shl12265.i = shl nuw i64 %z12263.i, 32
  %op12266.i = or disjoint i64 %shl12265.i, %z12259.i
  store i64 %op12266.i, ptr inttoptr (i64 1415659456175 to ptr), align 1
  store i64 %op12266.i, ptr inttoptr (i64 1415659456183 to ptr), align 1
  %ld12272.i = load i32, ptr inttoptr (i64 1415659456167 to ptr), align 1
  %305 = lshr i32 %ld12272.i, 31
  %t12280.i = trunc nuw nsw i32 %305 to i8
  store i8 %t12280.i, ptr inttoptr (i64 1415659456191 to ptr), align 1
  store i8 %t12280.i, ptr inttoptr (i64 1415659456192 to ptr), align 64
  %ld12296.i = load i8, ptr inttoptr (i64 1415659456191 to ptr), align 1
  %306 = and i8 %ld12296.i, 1
  %cmp12302.i = icmp eq i8 %306, 0
  br i1 %cmp12302.i, label %t_then12305.i, label %t_else12306.i

t_then12305.i:                                    ; preds = %ifend12236.i
  %ld12309.i = load i32, ptr inttoptr (i64 1415659456167 to ptr), align 1
  %z12310.i = zext i32 %ld12309.i to i64
  br label %t_end12307.i

t_else12306.i:                                    ; preds = %ifend12236.i
  %ld12313.i = load i64, ptr inttoptr (i64 1415659456175 to ptr), align 1
  br label %t_end12307.i

t_end12307.i:                                     ; preds = %t_else12306.i, %t_then12305.i
  %cnd12314.i = phi i64 [ %z12310.i, %t_then12305.i ], [ %ld12313.i, %t_else12306.i ]
  store i64 %cnd12314.i, ptr inttoptr (i64 1415659456193 to ptr), align 1
  store i64 %cnd12314.i, ptr inttoptr (i64 1415659456201 to ptr), align 1
  %ld12320.i = load i64, ptr inttoptr (i64 1415659455874 to ptr), align 2
  %ld12322.i = load i64, ptr inttoptr (i64 1415659456193 to ptr), align 1
  %op12323.i = mul i64 %ld12322.i, %ld12320.i
  store i64 %op12323.i, ptr inttoptr (i64 1415659456209 to ptr), align 1
  store i64 %op12323.i, ptr inttoptr (i64 1415659456217 to ptr), align 1
  %ld12329.i = load i64, ptr inttoptr (i64 1415659456209 to ptr), align 1
  %t12332.i = trunc i64 %ld12329.i to i32
  store i32 %t12332.i, ptr inttoptr (i64 1415659456225 to ptr), align 1
  store i32 %t12332.i, ptr inttoptr (i64 1415659456229 to ptr), align 1
  %ld12348.i = load i64, ptr inttoptr (i64 1415659456209 to ptr), align 1
  %shr12349.i = lshr i64 %ld12348.i, 32
  %t12354.i = trunc nuw i64 %shr12349.i to i32
  store i32 %t12354.i, ptr inttoptr (i64 1415659456233 to ptr), align 1
  store i32 %t12354.i, ptr inttoptr (i64 1415659456237 to ptr), align 1
  %ld12370.i = load i8, ptr inttoptr (i64 1415659455636 to ptr), align 4
  %307 = and i8 %ld12370.i, 1
  %cmp12373.i.not = icmp eq i8 %307, 0
  br i1 %cmp12373.i.not, label %ifend12548.i, label %then12376.i

then12376.i:                                      ; preds = %t_end12307.i
  %ld12379.i = load i32, ptr inttoptr (i64 1415659456233 to ptr), align 1
  %cmp12387.i.not = icmp eq i64 %component_id_id1878.i.1, 0
  %cmp12400.i.not = icmp eq i32 %vid1878.i.1, %ld12379.i
  %or.cond7040 = select i1 %cmp12387.i.not, i1 true, i1 %cmp12400.i.not
  br i1 %or.cond7040, label %ifend12458.i, label %then12406.i

then12406.i:                                      ; preds = %then12376.i
  %z12396.i = zext i32 %ld12379.i to i64
  %z12393.i = zext i32 %vid1878.i.1 to i64
  store i64 %component_id_id1878.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 315, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1878.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z12393.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z12396.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend12458.i

ifend12458.i:                                     ; preds = %then12406.i, %then12376.i
  %op12426.i6787 = or i32 %ld12379.i, %vid1878.i.1
  store i32 %ld12379.i, ptr inttoptr (i64 1415659456342 to ptr), align 2
  store i32 %ld12379.i, ptr inttoptr (i64 1415659456367 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456341 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456366 to ptr), align 2
  %ld12460.i.pre = load i8, ptr inttoptr (i64 1415659455636 to ptr), align 4
  %.pre7287 = and i8 %ld12460.i.pre, 1
  %308 = icmp eq i8 %.pre7287, 0
  br i1 %308, label %ifend12548.i, label %then12466.i

then12466.i:                                      ; preds = %ifend12458.i
  %ld12469.i = load i32, ptr inttoptr (i64 1415659456225 to ptr), align 1
  %cmp12477.i.not = icmp eq i64 %component_id_id1908.i.1, 0
  %cmp12490.i.not = icmp eq i32 %vid1908.i.1, %ld12469.i
  %or.cond7041 = select i1 %cmp12477.i.not, i1 true, i1 %cmp12490.i.not
  br i1 %or.cond7041, label %ifend12507.i, label %then12496.i

then12496.i:                                      ; preds = %then12466.i
  %z12486.i = zext i32 %ld12469.i to i64
  %z12483.i = zext i32 %vid1908.i.1 to i64
  store i64 %component_id_id1908.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 316, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1908.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z12483.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z12486.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend12507.i

ifend12507.i:                                     ; preds = %then12466.i, %then12496.i
  %op12516.i6788 = or i32 %ld12469.i, %vid1908.i.1
  store i32 %ld12469.i, ptr inttoptr (i64 1415659456372 to ptr), align 4
  store i32 %ld12469.i, ptr inttoptr (i64 1415659456397 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456371 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456396 to ptr), align 4
  br label %ifend12548.i

ifend12548.i:                                     ; preds = %t_end12307.i, %ifend12458.i, %ifend12507.i
  %component_top_id_id1878.i.27336 = phi i64 [ 6677576169528730736, %ifend12507.i ], [ 6677576169528730736, %ifend12458.i ], [ %component_top_id_id1878.i.1, %t_end12307.i ]
  %component_id_id1878.i.27335 = phi i64 [ 315, %ifend12507.i ], [ 315, %ifend12458.i ], [ %component_id_id1878.i.1, %t_end12307.i ]
  %vid1878.i.27334 = phi i32 [ %op12426.i6787, %ifend12507.i ], [ %op12426.i6787, %ifend12458.i ], [ %vid1878.i.1, %t_end12307.i ]
  %vid1908.i.2 = phi i32 [ %op12516.i6788, %ifend12507.i ], [ %vid1908.i.1, %ifend12458.i ], [ %vid1908.i.1, %t_end12307.i ]
  %component_id_id1908.i.2 = phi i64 [ 316, %ifend12507.i ], [ %component_id_id1908.i.1, %ifend12458.i ], [ %component_id_id1908.i.1, %t_end12307.i ]
  %component_top_id_id1908.i.2 = phi i64 [ 6677576169528730736, %ifend12507.i ], [ %component_top_id_id1908.i.1, %ifend12458.i ], [ %component_top_id_id1908.i.1, %t_end12307.i ]
  %ld12550.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld12554.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %cmp12557.i = icmp ult i32 %ld12550.i, %ld12554.i
  %t12560.i = zext i1 %cmp12557.i to i8
  store i8 %t12560.i, ptr inttoptr (i64 1415659456241 to ptr), align 1
  store i8 %t12560.i, ptr inttoptr (i64 1415659456242 to ptr), align 2
  %ld12576.i = load i8, ptr inttoptr (i64 1415659455602 to ptr), align 2
  %309 = and i8 %ld12576.i, 1
  %cmp12579.i.not = icmp eq i8 %309, 0
  br i1 %cmp12579.i.not, label %ifend12664.i, label %then12582.i

then12582.i:                                      ; preds = %ifend12548.i
  %ld12585.i = load i8, ptr inttoptr (i64 1415659456241 to ptr), align 1
  %310 = and i8 %ld12585.i, 1
  %cmp12593.i.not = icmp eq i64 %component_id_id2314.i.11, 0
  br i1 %cmp12593.i.not, label %ifend12623.i, label %rhs12596.i

rhs12596.i:                                       ; preds = %then12582.i
  %z12599.i = zext i32 %vid2314.i.11 to i64
  %z12602.i = zext nneg i8 %310 to i64
  %cmp12606.i.not = icmp eq i64 %z12599.i, %z12602.i
  br i1 %cmp12606.i.not, label %ifend12623.i, label %then12612.i

then12612.i:                                      ; preds = %rhs12596.i
  store i64 %component_id_id2314.i.11, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 351, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.11, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z12599.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z12602.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend12623.i

ifend12623.i:                                     ; preds = %rhs12596.i, %then12582.i, %then12612.i
  %311 = zext nneg i8 %310 to i32
  %t12636.i = or i32 %vid2314.i.11, %311
  store i32 %311, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %311, ptr inttoptr (i64 1415659456863 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456862 to ptr), align 2
  br label %ifend12664.i

ifend12664.i:                                     ; preds = %ifend12548.i, %ifend12623.i
  %component_top_id_id2314.i.12 = phi i64 [ 6677576169528730736, %ifend12623.i ], [ %component_top_id_id2314.i.11, %ifend12548.i ]
  %component_id_id2314.i.12 = phi i64 [ 351, %ifend12623.i ], [ %component_id_id2314.i.11, %ifend12548.i ]
  %vid2314.i.12 = phi i32 [ %t12636.i, %ifend12623.i ], [ %vid2314.i.11, %ifend12548.i ]
  %ld12666.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld12670.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %cmp12679.i = icmp slt i32 %ld12666.i, %ld12670.i
  %t12682.i = zext i1 %cmp12679.i to i8
  store i8 %t12682.i, ptr inttoptr (i64 1415659456243 to ptr), align 1
  store i8 %t12682.i, ptr inttoptr (i64 1415659456244 to ptr), align 4
  %ld12698.i = load i8, ptr inttoptr (i64 1415659455614 to ptr), align 2
  %312 = and i8 %ld12698.i, 1
  %cmp12701.i.not = icmp eq i8 %312, 0
  br i1 %cmp12701.i.not, label %ifend12786.i, label %then12704.i

then12704.i:                                      ; preds = %ifend12664.i
  %ld12707.i = load i8, ptr inttoptr (i64 1415659456243 to ptr), align 1
  %313 = and i8 %ld12707.i, 1
  %cmp12715.i.not = icmp eq i64 %component_id_id2314.i.12, 0
  br i1 %cmp12715.i.not, label %ifend12745.i, label %rhs12718.i

rhs12718.i:                                       ; preds = %then12704.i
  %z12721.i = zext i32 %vid2314.i.12 to i64
  %z12724.i = zext nneg i8 %313 to i64
  %cmp12728.i.not = icmp eq i64 %z12721.i, %z12724.i
  br i1 %cmp12728.i.not, label %ifend12745.i, label %then12734.i

then12734.i:                                      ; preds = %rhs12718.i
  store i64 %component_id_id2314.i.12, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 350, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.12, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z12721.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z12724.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend12745.i

ifend12745.i:                                     ; preds = %rhs12718.i, %then12704.i, %then12734.i
  %314 = zext nneg i8 %313 to i32
  %t12758.i = or i32 %vid2314.i.12, %314
  store i32 %314, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %314, ptr inttoptr (i64 1415659456853 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456852 to ptr), align 4
  br label %ifend12786.i

ifend12786.i:                                     ; preds = %ifend12664.i, %ifend12745.i
  %component_top_id_id2314.i.13 = phi i64 [ 6677576169528730736, %ifend12745.i ], [ %component_top_id_id2314.i.12, %ifend12664.i ]
  %component_id_id2314.i.13 = phi i64 [ 350, %ifend12745.i ], [ %component_id_id2314.i.12, %ifend12664.i ]
  %vid2314.i.13 = phi i32 [ %t12758.i, %ifend12745.i ], [ %vid2314.i.12, %ifend12664.i ]
  %ld12788.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %315 = sub i32 0, %ld12788.i
  store i32 %315, ptr inttoptr (i64 1415659456245 to ptr), align 1
  store i32 %315, ptr inttoptr (i64 1415659456249 to ptr), align 1
  %ld12810.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld12816.i = load i32, ptr inttoptr (i64 1415659456245 to ptr), align 1
  %add.narrowed6789 = add i32 %ld12816.i, %ld12810.i
  %add.narrowed.overflow6790 = icmp ult i32 %add.narrowed6789, %ld12810.i
  store i32 %add.narrowed6789, ptr inttoptr (i64 1415659456253 to ptr), align 1
  store i32 %add.narrowed6789, ptr inttoptr (i64 1415659456257 to ptr), align 1
  %t12859.i = zext i1 %add.narrowed.overflow6790 to i8
  store i8 %t12859.i, ptr inttoptr (i64 1415659457347 to ptr), align 1
  %ld12861.i = load i8, ptr inttoptr (i64 1415659455604 to ptr), align 4
  %316 = and i8 %ld12861.i, 1
  %cmp12864.i.not = icmp eq i8 %316, 0
  br i1 %cmp12864.i.not, label %ifend12949.i, label %then12867.i

then12867.i:                                      ; preds = %ifend12786.i
  %ld12870.i = load i32, ptr inttoptr (i64 1415659456253 to ptr), align 1
  %cmp12878.i.not = icmp eq i64 %component_id_id2314.i.13, 0
  %cmp12891.i.not = icmp eq i32 %vid2314.i.13, %ld12870.i
  %or.cond7042 = select i1 %cmp12878.i.not, i1 true, i1 %cmp12891.i.not
  br i1 %or.cond7042, label %ifend12908.i, label %then12897.i

then12897.i:                                      ; preds = %then12867.i
  %z12887.i = zext i32 %ld12870.i to i64
  %z12884.i = zext i32 %vid2314.i.13 to i64
  store i64 %component_id_id2314.i.13, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 335, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.13, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z12884.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z12887.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend12908.i

ifend12908.i:                                     ; preds = %then12867.i, %then12897.i
  %op12917.i6791 = or i32 %ld12870.i, %vid2314.i.13
  store i32 %ld12870.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld12870.i, ptr inttoptr (i64 1415659456803 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456802 to ptr), align 2
  br label %ifend12949.i

ifend12949.i:                                     ; preds = %ifend12786.i, %ifend12908.i
  %component_top_id_id2314.i.14 = phi i64 [ 6677576169528730736, %ifend12908.i ], [ %component_top_id_id2314.i.13, %ifend12786.i ]
  %component_id_id2314.i.14 = phi i64 [ 335, %ifend12908.i ], [ %component_id_id2314.i.13, %ifend12786.i ]
  %vid2314.i.14 = phi i32 [ %op12917.i6791, %ifend12908.i ], [ %vid2314.i.13, %ifend12786.i ]
  %ld12951.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld12955.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %op12960.i6792 = or i32 %ld12955.i, %ld12951.i
  %317 = xor i32 %op12960.i6792, -1
  store i32 %317, ptr inttoptr (i64 1415659456261 to ptr), align 1
  store i32 %317, ptr inttoptr (i64 1415659456265 to ptr), align 1
  %ld12981.i = load i8, ptr inttoptr (i64 1415659455486 to ptr), align 2
  %318 = and i8 %ld12981.i, 1
  %cmp12984.i.not = icmp eq i8 %318, 0
  br i1 %cmp12984.i.not, label %ifend13069.i, label %then12987.i

then12987.i:                                      ; preds = %ifend12949.i
  %ld12990.i = load i32, ptr inttoptr (i64 1415659456261 to ptr), align 1
  %cmp12998.i.not = icmp eq i64 %component_id_id2314.i.14, 0
  %cmp13011.i.not = icmp eq i32 %vid2314.i.14, %ld12990.i
  %or.cond7043 = select i1 %cmp12998.i.not, i1 true, i1 %cmp13011.i.not
  br i1 %or.cond7043, label %ifend13028.i, label %then13017.i

then13017.i:                                      ; preds = %then12987.i
  %z13007.i = zext i32 %ld12990.i to i64
  %z13004.i = zext i32 %vid2314.i.14 to i64
  store i64 %component_id_id2314.i.14, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 339, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.14, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13004.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13007.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13028.i

ifend13028.i:                                     ; preds = %then12987.i, %then13017.i
  %op13037.i6793 = or i32 %ld12990.i, %vid2314.i.14
  store i32 %ld12990.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld12990.i, ptr inttoptr (i64 1415659456843 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456842 to ptr), align 2
  br label %ifend13069.i

ifend13069.i:                                     ; preds = %ifend12949.i, %ifend13028.i
  %component_top_id_id2314.i.15 = phi i64 [ 6677576169528730736, %ifend13028.i ], [ %component_top_id_id2314.i.14, %ifend12949.i ]
  %component_id_id2314.i.15 = phi i64 [ 339, %ifend13028.i ], [ %component_id_id2314.i.14, %ifend12949.i ]
  %vid2314.i.15 = phi i32 [ %op13037.i6793, %ifend13028.i ], [ %vid2314.i.14, %ifend12949.i ]
  %ld13071.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld13075.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %op13080.i6794 = xor i32 %ld13075.i, %ld13071.i
  store i32 %op13080.i6794, ptr inttoptr (i64 1415659456269 to ptr), align 1
  store i32 %op13080.i6794, ptr inttoptr (i64 1415659456273 to ptr), align 1
  %ld13099.i = load i8, ptr inttoptr (i64 1415659455490 to ptr), align 2
  %319 = and i8 %ld13099.i, 1
  %cmp13102.i.not = icmp eq i8 %319, 0
  br i1 %cmp13102.i.not, label %ifend13187.i, label %then13105.i

then13105.i:                                      ; preds = %ifend13069.i
  %ld13108.i = load i32, ptr inttoptr (i64 1415659456269 to ptr), align 1
  %cmp13116.i.not = icmp eq i64 %component_id_id2314.i.15, 0
  %cmp13129.i.not = icmp eq i32 %vid2314.i.15, %ld13108.i
  %or.cond7044 = select i1 %cmp13116.i.not, i1 true, i1 %cmp13129.i.not
  br i1 %or.cond7044, label %ifend13146.i, label %then13135.i

then13135.i:                                      ; preds = %then13105.i
  %z13125.i = zext i32 %ld13108.i to i64
  %z13122.i = zext i32 %vid2314.i.15 to i64
  store i64 %component_id_id2314.i.15, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 338, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.15, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13122.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13125.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13146.i

ifend13146.i:                                     ; preds = %then13105.i, %then13135.i
  %op13155.i6795 = or i32 %ld13108.i, %vid2314.i.15
  store i32 %ld13108.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld13108.i, ptr inttoptr (i64 1415659456833 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456832 to ptr), align 64
  br label %ifend13187.i

ifend13187.i:                                     ; preds = %ifend13069.i, %ifend13146.i
  %component_top_id_id2314.i.16 = phi i64 [ 6677576169528730736, %ifend13146.i ], [ %component_top_id_id2314.i.15, %ifend13069.i ]
  %component_id_id2314.i.16 = phi i64 [ 338, %ifend13146.i ], [ %component_id_id2314.i.15, %ifend13069.i ]
  %vid2314.i.16 = phi i32 [ %op13155.i6795, %ifend13146.i ], [ %vid2314.i.15, %ifend13069.i ]
  %ld13189.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld13193.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %op13198.i6796 = or i32 %ld13193.i, %ld13189.i
  store i32 %op13198.i6796, ptr inttoptr (i64 1415659456277 to ptr), align 1
  store i32 %op13198.i6796, ptr inttoptr (i64 1415659456281 to ptr), align 1
  %ld13217.i = load i8, ptr inttoptr (i64 1415659455494 to ptr), align 2
  %320 = and i8 %ld13217.i, 1
  %cmp13220.i.not = icmp eq i8 %320, 0
  br i1 %cmp13220.i.not, label %ifend13305.i, label %then13223.i

then13223.i:                                      ; preds = %ifend13187.i
  %ld13226.i = load i32, ptr inttoptr (i64 1415659456277 to ptr), align 1
  %cmp13234.i.not = icmp eq i64 %component_id_id2314.i.16, 0
  %cmp13247.i.not = icmp eq i32 %vid2314.i.16, %ld13226.i
  %or.cond7045 = select i1 %cmp13234.i.not, i1 true, i1 %cmp13247.i.not
  br i1 %or.cond7045, label %ifend13264.i, label %then13253.i

then13253.i:                                      ; preds = %then13223.i
  %z13243.i = zext i32 %ld13226.i to i64
  %z13240.i = zext i32 %vid2314.i.16 to i64
  store i64 %component_id_id2314.i.16, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 337, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.16, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13240.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13243.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13264.i

ifend13264.i:                                     ; preds = %then13223.i, %then13253.i
  %op13273.i6797 = or i32 %ld13226.i, %vid2314.i.16
  store i32 %ld13226.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld13226.i, ptr inttoptr (i64 1415659456823 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456822 to ptr), align 2
  br label %ifend13305.i

ifend13305.i:                                     ; preds = %ifend13187.i, %ifend13264.i
  %component_top_id_id2314.i.17 = phi i64 [ 6677576169528730736, %ifend13264.i ], [ %component_top_id_id2314.i.16, %ifend13187.i ]
  %component_id_id2314.i.17 = phi i64 [ 337, %ifend13264.i ], [ %component_id_id2314.i.16, %ifend13187.i ]
  %vid2314.i.17 = phi i32 [ %op13273.i6797, %ifend13264.i ], [ %vid2314.i.16, %ifend13187.i ]
  %ld13307.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld13311.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %op13316.i6798 = and i32 %ld13311.i, %ld13307.i
  store i32 %op13316.i6798, ptr inttoptr (i64 1415659456285 to ptr), align 1
  store i32 %op13316.i6798, ptr inttoptr (i64 1415659456289 to ptr), align 1
  %ld13335.i = load i8, ptr inttoptr (i64 1415659455498 to ptr), align 2
  %321 = and i8 %ld13335.i, 1
  %cmp13338.i.not = icmp eq i8 %321, 0
  br i1 %cmp13338.i.not, label %ifend13423.i, label %then13341.i

then13341.i:                                      ; preds = %ifend13305.i
  %ld13344.i = load i32, ptr inttoptr (i64 1415659456285 to ptr), align 1
  %cmp13352.i.not = icmp eq i64 %component_id_id2314.i.17, 0
  %cmp13365.i.not = icmp eq i32 %vid2314.i.17, %ld13344.i
  %or.cond7046 = select i1 %cmp13352.i.not, i1 true, i1 %cmp13365.i.not
  br i1 %or.cond7046, label %ifend13382.i, label %then13371.i

then13371.i:                                      ; preds = %then13341.i
  %z13361.i = zext i32 %ld13344.i to i64
  %z13358.i = zext i32 %vid2314.i.17 to i64
  store i64 %component_id_id2314.i.17, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 336, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.17, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13358.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13361.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13382.i

ifend13382.i:                                     ; preds = %then13341.i, %then13371.i
  %op13391.i6799 = or i32 %ld13344.i, %vid2314.i.17
  store i32 %ld13344.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld13344.i, ptr inttoptr (i64 1415659456813 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456812 to ptr), align 4
  br label %ifend13423.i

ifend13423.i:                                     ; preds = %ifend13305.i, %ifend13382.i
  %component_top_id_id2314.i.18 = phi i64 [ 6677576169528730736, %ifend13382.i ], [ %component_top_id_id2314.i.17, %ifend13305.i ]
  %component_id_id2314.i.18 = phi i64 [ 336, %ifend13382.i ], [ %component_id_id2314.i.17, %ifend13305.i ]
  %vid2314.i.18 = phi i32 [ %op13391.i6799, %ifend13382.i ], [ %vid2314.i.17, %ifend13305.i ]
  %ld13425.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld13431.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %bz13444.i = icmp eq i32 %ld13431.i, 0
  %narrow6800 = call i32 @llvm.umax.i32(i32 %ld13431.i, i32 1)
  %322 = urem i32 %ld13425.i, %narrow6800
  %rz13447.i.v = select i1 %bz13444.i, i32 %ld13425.i, i32 %322
  store i32 %rz13447.i.v, ptr inttoptr (i64 1415659456293 to ptr), align 1
  store i32 %rz13447.i.v, ptr inttoptr (i64 1415659456297 to ptr), align 1
  %ld13470.i = load i8, ptr inttoptr (i64 1415659455606 to ptr), align 2
  %323 = and i8 %ld13470.i, 1
  %cmp13473.i.not = icmp eq i8 %323, 0
  br i1 %cmp13473.i.not, label %ifend13558.i, label %then13476.i

then13476.i:                                      ; preds = %ifend13423.i
  %ld13479.i = load i32, ptr inttoptr (i64 1415659456293 to ptr), align 1
  %cmp13487.i.not = icmp eq i64 %component_id_id1878.i.27335, 0
  %cmp13500.i.not = icmp eq i32 %vid1878.i.27334, %ld13479.i
  %or.cond7047 = select i1 %cmp13487.i.not, i1 true, i1 %cmp13500.i.not
  br i1 %or.cond7047, label %ifend13517.i, label %then13506.i

then13506.i:                                      ; preds = %then13476.i
  %z13496.i = zext i32 %ld13479.i to i64
  %z13493.i = zext i32 %vid1878.i.27334 to i64
  store i64 %component_id_id1878.i.27335, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 327, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1878.i.27336, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13493.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13496.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13517.i

ifend13517.i:                                     ; preds = %then13476.i, %then13506.i
  %op13526.i6801 = or i32 %ld13479.i, %vid1878.i.27334
  store i32 %ld13479.i, ptr inttoptr (i64 1415659456342 to ptr), align 2
  store i32 %ld13479.i, ptr inttoptr (i64 1415659456347 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456341 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456346 to ptr), align 2
  br label %ifend13558.i

ifend13558.i:                                     ; preds = %ifend13423.i, %ifend13517.i
  %vid1878.i.3 = phi i32 [ %op13526.i6801, %ifend13517.i ], [ %vid1878.i.27334, %ifend13423.i ]
  %component_id_id1878.i.3 = phi i64 [ 327, %ifend13517.i ], [ %component_id_id1878.i.27335, %ifend13423.i ]
  %component_top_id_id1878.i.3 = phi i64 [ 6677576169528730736, %ifend13517.i ], [ %component_top_id_id1878.i.27336, %ifend13423.i ]
  %ld13560.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld13566.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %bz13579.i = icmp eq i32 %ld13566.i, 0
  %narrow6802 = call i32 @llvm.umax.i32(i32 %ld13566.i, i32 1)
  %324 = udiv i32 %ld13560.i, %narrow6802
  %narrow6803 = select i1 %bz13579.i, i32 0, i32 %324
  store i32 %narrow6803, ptr inttoptr (i64 1415659456301 to ptr), align 1
  store i32 %narrow6803, ptr inttoptr (i64 1415659456305 to ptr), align 1
  %ld13605.i = load i8, ptr inttoptr (i64 1415659455606 to ptr), align 2
  %325 = and i8 %ld13605.i, 1
  %cmp13608.i.not = icmp eq i8 %325, 0
  br i1 %cmp13608.i.not, label %ifend13693.i, label %then13611.i

then13611.i:                                      ; preds = %ifend13558.i
  %ld13614.i = load i32, ptr inttoptr (i64 1415659456301 to ptr), align 1
  %cmp13622.i.not = icmp eq i64 %component_id_id1908.i.2, 0
  %cmp13635.i.not = icmp eq i32 %vid1908.i.2, %ld13614.i
  %or.cond7048 = select i1 %cmp13622.i.not, i1 true, i1 %cmp13635.i.not
  br i1 %or.cond7048, label %ifend13652.i, label %then13641.i

then13641.i:                                      ; preds = %then13611.i
  %z13631.i = zext i32 %ld13614.i to i64
  %z13628.i = zext i32 %vid1908.i.2 to i64
  store i64 %component_id_id1908.i.2, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 325, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1908.i.2, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13628.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13631.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13652.i

ifend13652.i:                                     ; preds = %then13611.i, %then13641.i
  %op13661.i6804 = or i32 %ld13614.i, %vid1908.i.2
  store i32 %ld13614.i, ptr inttoptr (i64 1415659456372 to ptr), align 4
  store i32 %ld13614.i, ptr inttoptr (i64 1415659456377 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456371 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456376 to ptr), align 8
  br label %ifend13693.i

ifend13693.i:                                     ; preds = %ifend13558.i, %ifend13652.i
  %vid1908.i.3 = phi i32 [ %op13661.i6804, %ifend13652.i ], [ %vid1908.i.2, %ifend13558.i ]
  %component_id_id1908.i.3 = phi i64 [ 325, %ifend13652.i ], [ %component_id_id1908.i.2, %ifend13558.i ]
  %component_top_id_id1908.i.3 = phi i64 [ 6677576169528730736, %ifend13652.i ], [ %component_top_id_id1908.i.2, %ifend13558.i ]
  %ld13695.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %z13696.i = zext i32 %ld13695.i to i64
  %ld13699.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %z13700.i = zext i32 %ld13699.i to i64
  %op13702.i = mul nuw i64 %z13700.i, %z13696.i
  store i64 %op13702.i, ptr inttoptr (i64 1415659456309 to ptr), align 1
  store i64 %op13702.i, ptr inttoptr (i64 1415659456317 to ptr), align 1
  %ld13708.i = load i64, ptr inttoptr (i64 1415659456309 to ptr), align 1
  %t13711.i = trunc i64 %ld13708.i to i32
  store i32 %t13711.i, ptr inttoptr (i64 1415659456325 to ptr), align 1
  store i32 %t13711.i, ptr inttoptr (i64 1415659456329 to ptr), align 1
  %ld13727.i = load i64, ptr inttoptr (i64 1415659456309 to ptr), align 1
  %shr13728.i = lshr i64 %ld13727.i, 32
  %t13733.i = trunc nuw i64 %shr13728.i to i32
  store i32 %t13733.i, ptr inttoptr (i64 1415659456333 to ptr), align 1
  store i32 %t13733.i, ptr inttoptr (i64 1415659456337 to ptr), align 1
  %ld13749.i = load i8, ptr inttoptr (i64 1415659455626 to ptr), align 2
  %326 = and i8 %ld13749.i, 1
  %cmp13752.i.not = icmp eq i8 %326, 0
  br i1 %cmp13752.i.not, label %ifend13927.i, label %then13755.i

then13755.i:                                      ; preds = %ifend13693.i
  %ld13758.i = load i32, ptr inttoptr (i64 1415659456333 to ptr), align 1
  %cmp13766.i.not = icmp eq i64 %component_id_id1878.i.3, 0
  %cmp13779.i.not = icmp eq i32 %vid1878.i.3, %ld13758.i
  %or.cond7049 = select i1 %cmp13766.i.not, i1 true, i1 %cmp13779.i.not
  br i1 %or.cond7049, label %ifend13837.i, label %then13785.i

then13785.i:                                      ; preds = %then13755.i
  %z13775.i = zext i32 %ld13758.i to i64
  %z13772.i = zext i32 %vid1878.i.3 to i64
  store i64 %component_id_id1878.i.3, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 317, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1878.i.3, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13772.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13775.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13837.i

ifend13837.i:                                     ; preds = %then13785.i, %then13755.i
  store i32 %ld13758.i, ptr inttoptr (i64 1415659456342 to ptr), align 2
  store i32 %ld13758.i, ptr inttoptr (i64 1415659456357 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456341 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456356 to ptr), align 4
  %ld13839.i.pre = load i8, ptr inttoptr (i64 1415659455626 to ptr), align 2
  %.pre7289 = and i8 %ld13839.i.pre, 1
  %327 = icmp eq i8 %.pre7289, 0
  br i1 %327, label %ifend13927.i, label %then13845.i

then13845.i:                                      ; preds = %ifend13837.i
  %ld13848.i = load i32, ptr inttoptr (i64 1415659456325 to ptr), align 1
  %cmp13856.i.not = icmp eq i64 %component_id_id1908.i.3, 0
  %cmp13869.i.not = icmp eq i32 %vid1908.i.3, %ld13848.i
  %or.cond7050 = select i1 %cmp13856.i.not, i1 true, i1 %cmp13869.i.not
  br i1 %or.cond7050, label %ifend13886.i, label %then13875.i

then13875.i:                                      ; preds = %then13845.i
  %z13865.i = zext i32 %ld13848.i to i64
  %z13862.i = zext i32 %vid1908.i.3 to i64
  store i64 %component_id_id1908.i.3, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 320, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1908.i.3, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13862.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13865.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13886.i

ifend13886.i:                                     ; preds = %then13845.i, %then13875.i
  store i32 %ld13848.i, ptr inttoptr (i64 1415659456372 to ptr), align 4
  store i32 %ld13848.i, ptr inttoptr (i64 1415659456387 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456371 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456386 to ptr), align 2
  br label %ifend13927.i

ifend13927.i:                                     ; preds = %ifend13693.i, %ifend13837.i, %ifend13886.i
  %ld13929.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld13935.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %add.narrowed6805 = add i32 %ld13935.i, %ld13929.i
  %add.narrowed.overflow6806 = icmp ult i32 %add.narrowed6805, %ld13929.i
  store i32 %add.narrowed6805, ptr inttoptr (i64 1415659456401 to ptr), align 1
  store i32 %add.narrowed6805, ptr inttoptr (i64 1415659456405 to ptr), align 1
  %t13978.i = zext i1 %add.narrowed.overflow6806 to i8
  store i8 %t13978.i, ptr inttoptr (i64 1415659457330 to ptr), align 2
  %ld13980.i = load i8, ptr inttoptr (i64 1415659455624 to ptr), align 8
  %328 = and i8 %ld13980.i, 1
  %cmp13983.i.not = icmp eq i8 %328, 0
  br i1 %cmp13983.i.not, label %ifend14068.i, label %then13986.i

then13986.i:                                      ; preds = %ifend13927.i
  %ld13989.i = load i32, ptr inttoptr (i64 1415659456401 to ptr), align 1
  %cmp13997.i.not = icmp eq i64 %component_id_id2314.i.18, 0
  %cmp14010.i.not = icmp eq i32 %vid2314.i.18, %ld13989.i
  %or.cond7051 = select i1 %cmp13997.i.not, i1 true, i1 %cmp14010.i.not
  br i1 %or.cond7051, label %ifend14027.i, label %then14016.i

then14016.i:                                      ; preds = %then13986.i
  %z14006.i = zext i32 %ld13989.i to i64
  %z14003.i = zext i32 %vid2314.i.18 to i64
  store i64 %component_id_id2314.i.18, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 334, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.18, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z14003.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z14006.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend14027.i

ifend14027.i:                                     ; preds = %then13986.i, %then14016.i
  %op14036.i6807 = or i32 %ld13989.i, %vid2314.i.18
  store i32 %ld13989.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld13989.i, ptr inttoptr (i64 1415659456793 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456792 to ptr), align 8
  br label %ifend14068.i

ifend14068.i:                                     ; preds = %ifend13927.i, %ifend14027.i
  %component_top_id_id2314.i.19 = phi i64 [ 6677576169528730736, %ifend14027.i ], [ %component_top_id_id2314.i.18, %ifend13927.i ]
  %component_id_id2314.i.19 = phi i64 [ 334, %ifend14027.i ], [ %component_id_id2314.i.18, %ifend13927.i ]
  %vid2314.i.19 = phi i32 [ %op14036.i6807, %ifend14027.i ], [ %vid2314.i.18, %ifend13927.i ]
  %ld14070.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %cmp14074.i = icmp eq i32 %ld14070.i, 0
  %t14077.i = zext i1 %cmp14074.i to i8
  store i8 %t14077.i, ptr inttoptr (i64 1415659456409 to ptr), align 1
  store i8 %t14077.i, ptr inttoptr (i64 1415659456410 to ptr), align 2
  %ld14093.i = load i8, ptr inttoptr (i64 1415659456409 to ptr), align 1
  %329 = and i8 %ld14093.i, 1
  %330 = xor i8 %329, 1
  store i8 %330, ptr inttoptr (i64 1415659456411 to ptr), align 1
  store i8 %330, ptr inttoptr (i64 1415659456412 to ptr), align 4
  %ld14116.i = load i8, ptr inttoptr (i64 1415659455610 to ptr), align 2
  %ld14120.i = load i8, ptr inttoptr (i64 1415659456411 to ptr), align 1
  %331 = and i8 %ld14116.i, 1
  %op14125.i6808 = and i8 %331, %ld14120.i
  store i8 %op14125.i6808, ptr inttoptr (i64 1415659456413 to ptr), align 1
  store i8 %op14125.i6808, ptr inttoptr (i64 1415659456414 to ptr), align 2
  %ld14144.i = load i8, ptr inttoptr (i64 1415659456413 to ptr), align 1
  %332 = and i8 %ld14144.i, 1
  %333 = xor i8 %332, 1
  store i8 %333, ptr inttoptr (i64 1415659456415 to ptr), align 1
  store i8 %333, ptr inttoptr (i64 1415659456416 to ptr), align 32
  %ld14167.i = load i8, ptr inttoptr (i64 1415659455610 to ptr), align 2
  %ld14171.i = load i8, ptr inttoptr (i64 1415659456415 to ptr), align 1
  %334 = and i8 %ld14167.i, 1
  %op14176.i6809 = and i8 %334, %ld14171.i
  store i8 %op14176.i6809, ptr inttoptr (i64 1415659456417 to ptr), align 1
  store i8 %op14176.i6809, ptr inttoptr (i64 1415659456418 to ptr), align 2
  %ld14195.i = load i8, ptr inttoptr (i64 1415659456413 to ptr), align 1
  %335 = and i8 %ld14195.i, 1
  %cmp14198.i.not = icmp eq i8 %335, 0
  br i1 %cmp14198.i.not, label %ifend14283.i, label %then14201.i

then14201.i:                                      ; preds = %ifend14068.i
  %ld14204.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %cmp14212.i.not = icmp eq i64 %component_id_id2314.i.19, 0
  %cmp14225.i.not = icmp eq i32 %vid2314.i.19, %ld14204.i
  %or.cond7052 = select i1 %cmp14212.i.not, i1 true, i1 %cmp14225.i.not
  br i1 %or.cond7052, label %ifend14242.i, label %then14231.i

then14231.i:                                      ; preds = %then14201.i
  %z14221.i = zext i32 %ld14204.i to i64
  %z14218.i = zext i32 %vid2314.i.19 to i64
  store i64 %component_id_id2314.i.19, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 291, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.19, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z14218.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z14221.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend14242.i

ifend14242.i:                                     ; preds = %then14201.i, %then14231.i
  %op14251.i6810 = or i32 %ld14204.i, %vid2314.i.19
  store i32 %ld14204.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld14204.i, ptr inttoptr (i64 1415659456798 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456797 to ptr), align 1
  br label %ifend14283.i

ifend14283.i:                                     ; preds = %ifend14068.i, %ifend14242.i
  %component_top_id_id2314.i.20 = phi i64 [ 6677576169528730736, %ifend14242.i ], [ %component_top_id_id2314.i.19, %ifend14068.i ]
  %component_id_id2314.i.20 = phi i64 [ 291, %ifend14242.i ], [ %component_id_id2314.i.19, %ifend14068.i ]
  %vid2314.i.20 = phi i32 [ %op14251.i6810, %ifend14242.i ], [ %vid2314.i.19, %ifend14068.i ]
  %ld14285.i = load i8, ptr inttoptr (i64 1415659455620 to ptr), align 4
  %ld14289.i = load i8, ptr inttoptr (i64 1415659456409 to ptr), align 1
  %336 = and i8 %ld14285.i, 1
  %op14294.i6811 = and i8 %336, %ld14289.i
  store i8 %op14294.i6811, ptr inttoptr (i64 1415659456419 to ptr), align 1
  store i8 %op14294.i6811, ptr inttoptr (i64 1415659456420 to ptr), align 4
  %ld14313.i = load i8, ptr inttoptr (i64 1415659456419 to ptr), align 1
  %337 = and i8 %ld14313.i, 1
  %338 = xor i8 %337, 1
  store i8 %338, ptr inttoptr (i64 1415659456421 to ptr), align 1
  store i8 %338, ptr inttoptr (i64 1415659456422 to ptr), align 2
  %ld14336.i = load i8, ptr inttoptr (i64 1415659455620 to ptr), align 4
  %ld14340.i = load i8, ptr inttoptr (i64 1415659456421 to ptr), align 1
  %339 = and i8 %ld14336.i, 1
  %op14345.i6812 = and i8 %339, %ld14340.i
  store i8 %op14345.i6812, ptr inttoptr (i64 1415659456423 to ptr), align 1
  store i8 %op14345.i6812, ptr inttoptr (i64 1415659456424 to ptr), align 8
  %ld14364.i = load i8, ptr inttoptr (i64 1415659456423 to ptr), align 1
  %ld14368.i = load i8, ptr inttoptr (i64 1415659456417 to ptr), align 1
  %340 = or i8 %ld14368.i, %ld14364.i
  %op14373.i6813 = and i8 %340, 1
  %341 = xor i8 %op14373.i6813, 1
  store i8 %341, ptr inttoptr (i64 1415659456425 to ptr), align 1
  store i8 %341, ptr inttoptr (i64 1415659456426 to ptr), align 2
  %ld14394.i = load i8, ptr inttoptr (i64 1415659455216 to ptr), align 16
  %ld14398.i = load i8, ptr inttoptr (i64 1415659455598 to ptr), align 2
  %ld14406.i = load i8, ptr inttoptr (i64 1415659456425 to ptr), align 1
  %342 = and i8 %ld14394.i, 1
  %op14403.i6814 = and i8 %342, %ld14398.i
  %op14411.i6815 = and i8 %op14403.i6814, %ld14406.i
  store i8 %op14411.i6815, ptr inttoptr (i64 1415659456427 to ptr), align 1
  store i8 %op14411.i6815, ptr inttoptr (i64 1415659456428 to ptr), align 4
  %ld14430.i = load i8, ptr inttoptr (i64 1415659456427 to ptr), align 1
  %343 = and i8 %ld14430.i, 1
  %cmp14433.i.not = icmp eq i8 %343, 0
  br i1 %cmp14433.i.not, label %ifend14518.i, label %then14436.i

then14436.i:                                      ; preds = %ifend14283.i
  %ld14439.i = load i8, ptr inttoptr (i64 1415659455272 to ptr), align 8
  %344 = and i8 %ld14439.i, 31
  %cmp14447.i.not = icmp eq i64 %component_id_id1966.i.5, 0
  %cmp14460.i.not = icmp eq i8 %vid1966.i.5, %344
  %or.cond7053 = select i1 %cmp14447.i.not, i1 true, i1 %cmp14460.i.not
  br i1 %or.cond7053, label %ifend14477.i, label %then14466.i

then14466.i:                                      ; preds = %then14436.i
  %z14456.i = zext nneg i8 %344 to i64
  %z14453.i = zext nneg i8 %vid1966.i.5 to i64
  store i64 %component_id_id1966.i.5, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 288, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1966.i.5, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 217, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z14453.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z14456.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend14477.i

ifend14477.i:                                     ; preds = %then14436.i, %then14466.i
  store i8 %344, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 %344, ptr inttoptr (i64 1415659456444 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456443 to ptr), align 1
  br label %ifend14518.i

ifend14518.i:                                     ; preds = %ifend14283.i, %ifend14477.i
  %ld14520.i = load i8, ptr inttoptr (i64 1415659456430 to ptr), align 2
  %345 = shl i8 %ld14520.i, 2
  %346 = and i8 %345, 124
  %t14527.i = zext nneg i8 %346 to i32
  store i32 %t14527.i, ptr inttoptr (i64 1415659456445 to ptr), align 1
  store i32 %t14527.i, ptr inttoptr (i64 1415659456449 to ptr), align 1
  %ld14543.i = load i8, ptr inttoptr (i64 1415659456419 to ptr), align 1
  %347 = and i8 %ld14543.i, 1
  %cmp14546.i.not = icmp eq i8 %347, 0
  br i1 %cmp14546.i.not, label %ifend14631.i, label %then14549.i

then14549.i:                                      ; preds = %ifend14518.i
  %ld14552.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %cmp14560.i.not = icmp eq i64 %component_id_id2314.i.20, 0
  %cmp14573.i.not = icmp eq i32 %vid2314.i.20, %ld14552.i
  %or.cond7054 = select i1 %cmp14560.i.not, i1 true, i1 %cmp14573.i.not
  br i1 %or.cond7054, label %ifend14590.i, label %then14579.i

then14579.i:                                      ; preds = %then14549.i
  %z14569.i = zext i32 %ld14552.i to i64
  %z14566.i = zext i32 %vid2314.i.20 to i64
  store i64 %component_id_id2314.i.20, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 287, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.20, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z14566.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z14569.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend14590.i

ifend14590.i:                                     ; preds = %then14549.i, %then14579.i
  %op14599.i6816 = or i32 %ld14552.i, %vid2314.i.20
  store i32 %ld14552.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld14552.i, ptr inttoptr (i64 1415659456808 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456807 to ptr), align 1
  br label %ifend14631.i

ifend14631.i:                                     ; preds = %ifend14518.i, %ifend14590.i
  %component_top_id_id2314.i.21 = phi i64 [ 6677576169528730736, %ifend14590.i ], [ %component_top_id_id2314.i.20, %ifend14518.i ]
  %component_id_id2314.i.21 = phi i64 [ 287, %ifend14590.i ], [ %component_id_id2314.i.20, %ifend14518.i ]
  %vid2314.i.21 = phi i32 [ %op14599.i6816, %ifend14590.i ], [ %vid2314.i.20, %ifend14518.i ]
  %ld14633.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld14638.i = load i8, ptr inttoptr (i64 1415659455923 to ptr), align 1
  %348 = and i8 %ld14638.i, 31
  %m14640.i = zext nneg i8 %348 to i32
  %asr.i = ashr i32 %ld14633.i, %m14640.i
  store i32 %asr.i, ptr inttoptr (i64 1415659456453 to ptr), align 1
  store i32 %asr.i, ptr inttoptr (i64 1415659456457 to ptr), align 1
  %ld14662.i = load i8, ptr inttoptr (i64 1415659455488 to ptr), align 1024
  %349 = and i8 %ld14662.i, 1
  %cmp14665.i.not = icmp eq i8 %349, 0
  br i1 %cmp14665.i.not, label %ifend14750.i, label %then14668.i

then14668.i:                                      ; preds = %ifend14631.i
  %ld14671.i = load i32, ptr inttoptr (i64 1415659456453 to ptr), align 1
  %cmp14679.i.not = icmp eq i64 %component_id_id2314.i.21, 0
  %cmp14692.i.not = icmp eq i32 %vid2314.i.21, %ld14671.i
  %or.cond7055 = select i1 %cmp14679.i.not, i1 true, i1 %cmp14692.i.not
  br i1 %or.cond7055, label %ifend14709.i, label %then14698.i

then14698.i:                                      ; preds = %then14668.i
  %z14688.i = zext i32 %ld14671.i to i64
  %z14685.i = zext i32 %vid2314.i.21 to i64
  store i64 %component_id_id2314.i.21, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 277, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.21, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z14685.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z14688.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend14709.i

ifend14709.i:                                     ; preds = %then14668.i, %then14698.i
  %op14718.i6817 = or i32 %ld14671.i, %vid2314.i.21
  store i32 %ld14671.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld14671.i, ptr inttoptr (i64 1415659456828 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456827 to ptr), align 1
  br label %ifend14750.i

ifend14750.i:                                     ; preds = %ifend14631.i, %ifend14709.i
  %component_top_id_id2314.i.22 = phi i64 [ 6677576169528730736, %ifend14709.i ], [ %component_top_id_id2314.i.21, %ifend14631.i ]
  %component_id_id2314.i.22 = phi i64 [ 277, %ifend14709.i ], [ %component_id_id2314.i.21, %ifend14631.i ]
  %vid2314.i.22 = phi i32 [ %op14718.i6817, %ifend14709.i ], [ %vid2314.i.21, %ifend14631.i ]
  %ld14752.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld14756.i = load i8, ptr inttoptr (i64 1415659455923 to ptr), align 1
  %350 = and i8 %ld14756.i, 31
  %m14758.i = zext nneg i8 %350 to i32
  %shr14761.i = lshr i32 %ld14752.i, %m14758.i
  store i32 %shr14761.i, ptr inttoptr (i64 1415659456461 to ptr), align 1
  store i32 %shr14761.i, ptr inttoptr (i64 1415659456465 to ptr), align 1
  %ld14780.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld14784.i = load i8, ptr inttoptr (i64 1415659455923 to ptr), align 1
  %m14786.i = zext i8 %ld14784.i to i32
  %m14790.i = call i32 @llvm.fshr.i32(i32 %ld14780.i, i32 %ld14780.i, i32 %m14786.i)
  store i32 %m14790.i, ptr inttoptr (i64 1415659456469 to ptr), align 1
  store i32 %m14790.i, ptr inttoptr (i64 1415659456473 to ptr), align 1
  %ld14808.i = load i8, ptr inttoptr (i64 1415659455284 to ptr), align 4
  %351 = and i8 %ld14808.i, 1
  %cmp14814.i = icmp eq i8 %351, 0
  %.val7216 = load i32, ptr inttoptr (i64 1415659456461 to ptr), align 1
  %.val7217 = load i32, ptr inttoptr (i64 1415659456469 to ptr), align 1
  %cnd14830.i.in = select i1 %cmp14814.i, i32 %.val7216, i32 %.val7217
  store i32 %cnd14830.i.in, ptr inttoptr (i64 1415659456477 to ptr), align 1
  store i32 %cnd14830.i.in, ptr inttoptr (i64 1415659456481 to ptr), align 1
  %ld14848.i = load i8, ptr inttoptr (i64 1415659455492 to ptr), align 4
  %352 = and i8 %ld14848.i, 1
  %cmp14851.i.not = icmp eq i8 %352, 0
  br i1 %cmp14851.i.not, label %ifend14936.i, label %then14854.i

then14854.i:                                      ; preds = %ifend14750.i
  %ld14857.i = load i32, ptr inttoptr (i64 1415659456477 to ptr), align 1
  %cmp14865.i.not = icmp eq i64 %component_id_id2314.i.22, 0
  %cmp14878.i.not = icmp eq i32 %vid2314.i.22, %ld14857.i
  %or.cond7057 = select i1 %cmp14865.i.not, i1 true, i1 %cmp14878.i.not
  br i1 %or.cond7057, label %ifend14895.i, label %then14884.i

then14884.i:                                      ; preds = %then14854.i
  %z14874.i = zext i32 %ld14857.i to i64
  %z14871.i = zext i32 %vid2314.i.22 to i64
  store i64 %component_id_id2314.i.22, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 275, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.22, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z14871.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z14874.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend14895.i

ifend14895.i:                                     ; preds = %then14854.i, %then14884.i
  %op14904.i6818 = or i32 %ld14857.i, %vid2314.i.22
  store i32 %ld14857.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld14857.i, ptr inttoptr (i64 1415659456838 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456837 to ptr), align 1
  br label %ifend14936.i

ifend14936.i:                                     ; preds = %ifend14750.i, %ifend14895.i
  %component_top_id_id2314.i.23 = phi i64 [ 6677576169528730736, %ifend14895.i ], [ %component_top_id_id2314.i.22, %ifend14750.i ]
  %component_id_id2314.i.23 = phi i64 [ 275, %ifend14895.i ], [ %component_id_id2314.i.22, %ifend14750.i ]
  %vid2314.i.23 = phi i32 [ %op14904.i6818, %ifend14895.i ], [ %vid2314.i.22, %ifend14750.i ]
  %ld14938.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld14942.i = load i8, ptr inttoptr (i64 1415659455923 to ptr), align 1
  %353 = and i8 %ld14942.i, 31
  %m14944.i = zext nneg i8 %353 to i32
  %shl14948.i = shl i32 %ld14938.i, %m14944.i
  store i32 %shl14948.i, ptr inttoptr (i64 1415659456485 to ptr), align 1
  store i32 %shl14948.i, ptr inttoptr (i64 1415659456489 to ptr), align 1
  %ld14967.i = load i8, ptr inttoptr (i64 1415659455600 to ptr), align 16
  %354 = and i8 %ld14967.i, 1
  %cmp14970.i.not = icmp eq i8 %354, 0
  br i1 %cmp14970.i.not, label %ifend15055.i, label %then14973.i

then14973.i:                                      ; preds = %ifend14936.i
  %ld14976.i = load i32, ptr inttoptr (i64 1415659456485 to ptr), align 1
  %cmp14984.i.not = icmp eq i64 %component_id_id2314.i.23, 0
  %cmp14997.i.not = icmp eq i32 %vid2314.i.23, %ld14976.i
  %or.cond7058 = select i1 %cmp14984.i.not, i1 true, i1 %cmp14997.i.not
  br i1 %or.cond7058, label %ifend15014.i, label %then15003.i

then15003.i:                                      ; preds = %then14973.i
  %z14993.i = zext i32 %ld14976.i to i64
  %z14990.i = zext i32 %vid2314.i.23 to i64
  store i64 %component_id_id2314.i.23, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 270, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.23, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z14990.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z14993.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend15014.i

ifend15014.i:                                     ; preds = %then14973.i, %then15003.i
  %op15023.i6819 = or i32 %ld14976.i, %vid2314.i.23
  store i32 %ld14976.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld14976.i, ptr inttoptr (i64 1415659456848 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456847 to ptr), align 1
  br label %ifend15055.i

ifend15055.i:                                     ; preds = %ifend14936.i, %ifend15014.i
  %component_top_id_id2314.i.24 = phi i64 [ 6677576169528730736, %ifend15014.i ], [ %component_top_id_id2314.i.23, %ifend14936.i ]
  %component_id_id2314.i.24 = phi i64 [ 270, %ifend15014.i ], [ %component_id_id2314.i.23, %ifend14936.i ]
  %vid2314.i.24 = phi i32 [ %op15023.i6819, %ifend15014.i ], [ %vid2314.i.23, %ifend14936.i ]
  %ld15057.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld15062.i = load i8, ptr inttoptr (i64 1415659455282 to ptr), align 2
  %355 = and i8 %ld15062.i, 31
  %m15064.i = zext nneg i8 %355 to i32
  %asr15070.i = ashr i32 %ld15057.i, %m15064.i
  store i32 %asr15070.i, ptr inttoptr (i64 1415659456493 to ptr), align 1
  store i32 %asr15070.i, ptr inttoptr (i64 1415659456497 to ptr), align 1
  %ld15089.i = load i8, ptr inttoptr (i64 1415659455612 to ptr), align 4
  %356 = and i8 %ld15089.i, 1
  %cmp15092.i.not = icmp eq i8 %356, 0
  br i1 %cmp15092.i.not, label %ifend15177.i, label %then15095.i

then15095.i:                                      ; preds = %ifend15055.i
  %ld15098.i = load i32, ptr inttoptr (i64 1415659456493 to ptr), align 1
  %cmp15106.i.not = icmp eq i64 %component_id_id2314.i.24, 0
  %cmp15119.i.not = icmp eq i32 %vid2314.i.24, %ld15098.i
  %or.cond7059 = select i1 %cmp15106.i.not, i1 true, i1 %cmp15119.i.not
  br i1 %or.cond7059, label %ifend15136.i, label %then15125.i

then15125.i:                                      ; preds = %then15095.i
  %z15115.i = zext i32 %ld15098.i to i64
  %z15112.i = zext i32 %vid2314.i.24 to i64
  store i64 %component_id_id2314.i.24, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 267, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.24, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z15112.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z15115.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend15136.i

ifend15136.i:                                     ; preds = %then15095.i, %then15125.i
  %op15145.i6820 = or i32 %ld15098.i, %vid2314.i.24
  store i32 %ld15098.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld15098.i, ptr inttoptr (i64 1415659456858 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456857 to ptr), align 1
  br label %ifend15177.i

ifend15177.i:                                     ; preds = %ifend15055.i, %ifend15136.i
  %component_top_id_id2314.i.25 = phi i64 [ 6677576169528730736, %ifend15136.i ], [ %component_top_id_id2314.i.24, %ifend15055.i ]
  %component_id_id2314.i.25 = phi i64 [ 267, %ifend15136.i ], [ %component_id_id2314.i.24, %ifend15055.i ]
  %vid2314.i.25 = phi i32 [ %op15145.i6820, %ifend15136.i ], [ %vid2314.i.24, %ifend15055.i ]
  %ld15179.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld15183.i = load i8, ptr inttoptr (i64 1415659455282 to ptr), align 2
  %m15185.i = zext i8 %ld15183.i to i32
  %m15194.i = call i32 @llvm.fshr.i32(i32 %ld15179.i, i32 %ld15179.i, i32 %m15185.i)
  store i32 %m15194.i, ptr inttoptr (i64 1415659456501 to ptr), align 1
  store i32 %m15194.i, ptr inttoptr (i64 1415659456505 to ptr), align 1
  %ld15212.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld15216.i = load i8, ptr inttoptr (i64 1415659455282 to ptr), align 2
  %357 = and i8 %ld15216.i, 31
  %m15218.i = zext nneg i8 %357 to i32
  %shr15222.i = lshr i32 %ld15212.i, %m15218.i
  store i32 %shr15222.i, ptr inttoptr (i64 1415659456509 to ptr), align 1
  store i32 %shr15222.i, ptr inttoptr (i64 1415659456513 to ptr), align 1
  %ld15241.i = load i8, ptr inttoptr (i64 1415659455230 to ptr), align 2
  %358 = and i8 %ld15241.i, 1
  %cmp15247.i = icmp eq i8 %358, 0
  %.val7218 = load i32, ptr inttoptr (i64 1415659456509 to ptr), align 1
  %.val7219 = load i32, ptr inttoptr (i64 1415659456501 to ptr), align 1
  %cnd15263.i.in = select i1 %cmp15247.i, i32 %.val7218, i32 %.val7219
  store i32 %cnd15263.i.in, ptr inttoptr (i64 1415659456517 to ptr), align 1
  store i32 %cnd15263.i.in, ptr inttoptr (i64 1415659456521 to ptr), align 1
  %ld15281.i = load i8, ptr inttoptr (i64 1415659455622 to ptr), align 2
  %359 = and i8 %ld15281.i, 1
  %cmp15284.i.not = icmp eq i8 %359, 0
  br i1 %cmp15284.i.not, label %ifend15369.i, label %then15287.i

then15287.i:                                      ; preds = %ifend15177.i
  %ld15290.i = load i32, ptr inttoptr (i64 1415659456517 to ptr), align 1
  %cmp15298.i.not = icmp eq i64 %component_id_id2314.i.25, 0
  %cmp15311.i.not = icmp eq i32 %vid2314.i.25, %ld15290.i
  %or.cond7061 = select i1 %cmp15298.i.not, i1 true, i1 %cmp15311.i.not
  br i1 %or.cond7061, label %ifend15328.i, label %then15317.i

then15317.i:                                      ; preds = %then15287.i
  %z15307.i = zext i32 %ld15290.i to i64
  %z15304.i = zext i32 %vid2314.i.25 to i64
  store i64 %component_id_id2314.i.25, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 265, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.25, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z15304.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z15307.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend15328.i

ifend15328.i:                                     ; preds = %then15287.i, %then15317.i
  %op15337.i6821 = or i32 %ld15290.i, %vid2314.i.25
  store i32 %ld15290.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld15290.i, ptr inttoptr (i64 1415659456868 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456867 to ptr), align 1
  br label %ifend15369.i

ifend15369.i:                                     ; preds = %ifend15177.i, %ifend15328.i
  %component_top_id_id2314.i.26 = phi i64 [ 6677576169528730736, %ifend15328.i ], [ %component_top_id_id2314.i.25, %ifend15177.i ]
  %component_id_id2314.i.26 = phi i64 [ 265, %ifend15328.i ], [ %component_id_id2314.i.25, %ifend15177.i ]
  %vid2314.i.26 = phi i32 [ %op15337.i6821, %ifend15328.i ], [ %vid2314.i.25, %ifend15177.i ]
  %ld15371.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld15375.i = load i8, ptr inttoptr (i64 1415659455282 to ptr), align 2
  %360 = and i8 %ld15375.i, 31
  %m15377.i = zext nneg i8 %360 to i32
  %shl15381.i = shl i32 %ld15371.i, %m15377.i
  store i32 %shl15381.i, ptr inttoptr (i64 1415659456525 to ptr), align 1
  store i32 %shl15381.i, ptr inttoptr (i64 1415659456529 to ptr), align 1
  %ld15400.i = load i8, ptr inttoptr (i64 1415659455662 to ptr), align 2
  %361 = and i8 %ld15400.i, 1
  %cmp15403.i.not = icmp eq i8 %361, 0
  br i1 %cmp15403.i.not, label %ifend15488.i, label %then15406.i

then15406.i:                                      ; preds = %ifend15369.i
  %ld15409.i = load i32, ptr inttoptr (i64 1415659456525 to ptr), align 1
  %cmp15417.i.not = icmp eq i64 %component_id_id2314.i.26, 0
  %cmp15430.i.not = icmp eq i32 %vid2314.i.26, %ld15409.i
  %or.cond7062 = select i1 %cmp15417.i.not, i1 true, i1 %cmp15430.i.not
  br i1 %or.cond7062, label %ifend15447.i, label %then15436.i

then15436.i:                                      ; preds = %then15406.i
  %z15426.i = zext i32 %ld15409.i to i64
  %z15423.i = zext i32 %vid2314.i.26 to i64
  store i64 %component_id_id2314.i.26, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 261, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.26, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z15423.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z15426.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend15447.i

ifend15447.i:                                     ; preds = %then15406.i, %then15436.i
  %op15456.i6822 = or i32 %ld15409.i, %vid2314.i.26
  store i32 %ld15409.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld15409.i, ptr inttoptr (i64 1415659456873 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456872 to ptr), align 8
  br label %ifend15488.i

ifend15488.i:                                     ; preds = %ifend15369.i, %ifend15447.i
  %component_top_id_id2314.i.27 = phi i64 [ 6677576169528730736, %ifend15447.i ], [ %component_top_id_id2314.i.26, %ifend15369.i ]
  %component_id_id2314.i.27 = phi i64 [ 261, %ifend15447.i ], [ %component_id_id2314.i.26, %ifend15369.i ]
  %vid2314.i.27 = phi i32 [ %op15456.i6822, %ifend15447.i ], [ %vid2314.i.26, %ifend15369.i ]
  %ld15490.i = load i32, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i32 %ld15490.i, ptr inttoptr (i64 1415659456533 to ptr), align 1
  store i32 %ld15490.i, ptr inttoptr (i64 1415659456537 to ptr), align 1
  %ld15510.i = load i16, ptr inttoptr (i64 1415659456533 to ptr), align 1
  store i16 %ld15510.i, ptr inttoptr (i64 1415659456541 to ptr), align 1
  store i16 %ld15510.i, ptr inttoptr (i64 1415659456543 to ptr), align 1
  %ld15531.i = load i16, ptr inttoptr (i64 1415659456541 to ptr), align 1
  %z15532.i = zext i16 %ld15531.i to i32
  %ld15535.i = load i16, ptr inttoptr (i64 1415659454736 to ptr), align 16
  %z15536.i = zext i16 %ld15535.i to i32
  %shl15539.i = shl nuw i32 %z15536.i, 16
  %op15543.i = or disjoint i32 %shl15539.i, %z15532.i
  store i32 %op15543.i, ptr inttoptr (i64 1415659456545 to ptr), align 1
  store i32 %op15543.i, ptr inttoptr (i64 1415659456549 to ptr), align 1
  %ld15562.i = load i16, ptr inttoptr (i64 1415659456541 to ptr), align 1
  %362 = lshr i16 %ld15562.i, 15
  %t15570.i = trunc nuw nsw i16 %362 to i8
  store i8 %t15570.i, ptr inttoptr (i64 1415659456553 to ptr), align 1
  store i8 %t15570.i, ptr inttoptr (i64 1415659456554 to ptr), align 2
  %ld15586.i = load i8, ptr inttoptr (i64 1415659456553 to ptr), align 1
  %363 = and i8 %ld15586.i, 1
  %cmp15592.i = icmp eq i8 %363, 0
  br i1 %cmp15592.i, label %t_then15595.i, label %t_else15596.i

t_then15595.i:                                    ; preds = %ifend15488.i
  %ld15599.i = load i16, ptr inttoptr (i64 1415659456541 to ptr), align 1
  %364 = zext i16 %ld15599.i to i32
  br label %t_end15597.i

t_else15596.i:                                    ; preds = %ifend15488.i
  %ld15603.i = load i32, ptr inttoptr (i64 1415659456545 to ptr), align 1
  br label %t_end15597.i

t_end15597.i:                                     ; preds = %t_else15596.i, %t_then15595.i
  %cnd15608.i = phi i32 [ %364, %t_then15595.i ], [ %ld15603.i, %t_else15596.i ]
  store i32 %cnd15608.i, ptr inttoptr (i64 1415659456555 to ptr), align 1
  store i32 %cnd15608.i, ptr inttoptr (i64 1415659456559 to ptr), align 1
  %ld15626.i = load i8, ptr inttoptr (i64 1415659455674 to ptr), align 2
  %365 = and i8 %ld15626.i, 1
  %cmp15629.i.not = icmp eq i8 %365, 0
  br i1 %cmp15629.i.not, label %ifend15714.i, label %then15632.i

then15632.i:                                      ; preds = %t_end15597.i
  %ld15635.i = load i32, ptr inttoptr (i64 1415659456555 to ptr), align 1
  %cmp15643.i.not = icmp eq i64 %component_id_id2314.i.27, 0
  %cmp15656.i.not = icmp eq i32 %vid2314.i.27, %ld15635.i
  %or.cond7063 = select i1 %cmp15643.i.not, i1 true, i1 %cmp15656.i.not
  br i1 %or.cond7063, label %ifend15673.i, label %then15662.i

then15662.i:                                      ; preds = %then15632.i
  %z15652.i = zext i32 %ld15635.i to i64
  %z15649.i = zext i32 %vid2314.i.27 to i64
  store i64 %component_id_id2314.i.27, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 229, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.27, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 7705693335316120971, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z15649.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z15652.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend15673.i

ifend15673.i:                                     ; preds = %then15632.i, %then15662.i
  %op15682.i6823 = or i32 %ld15635.i, %vid2314.i.27
  store i32 %ld15635.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld15635.i, ptr inttoptr (i64 1415659456883 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456882 to ptr), align 2
  br label %ifend15714.i

ifend15714.i:                                     ; preds = %t_end15597.i, %ifend15673.i
  %component_top_id_id2314.i.28 = phi i64 [ 7705693335316120971, %ifend15673.i ], [ %component_top_id_id2314.i.27, %t_end15597.i ]
  %component_id_id2314.i.28 = phi i64 [ 229, %ifend15673.i ], [ %component_id_id2314.i.27, %t_end15597.i ]
  %vid2314.i.28 = phi i32 [ %op15682.i6823, %ifend15673.i ], [ %vid2314.i.27, %t_end15597.i ]
  %ld15716.i = load i8, ptr inttoptr (i64 1415659456533 to ptr), align 1
  store i8 %ld15716.i, ptr inttoptr (i64 1415659456563 to ptr), align 1
  store i8 %ld15716.i, ptr inttoptr (i64 1415659456564 to ptr), align 4
  %ld15737.i = load i8, ptr inttoptr (i64 1415659456563 to ptr), align 1
  %z15738.i = zext i8 %ld15737.i to i32
  %ld15741.i = load i24, ptr inttoptr (i64 1415659454740 to ptr), align 4
  %z15742.i = zext i24 %ld15741.i to i32
  %shl15745.i = shl nuw i32 %z15742.i, 8
  %op15749.i = or disjoint i32 %shl15745.i, %z15738.i
  store i32 %op15749.i, ptr inttoptr (i64 1415659456565 to ptr), align 1
  store i32 %op15749.i, ptr inttoptr (i64 1415659456569 to ptr), align 1
  %ld15768.i = load i8, ptr inttoptr (i64 1415659456563 to ptr), align 1
  %366 = lshr i8 %ld15768.i, 7
  store i8 %366, ptr inttoptr (i64 1415659456573 to ptr), align 1
  store i8 %366, ptr inttoptr (i64 1415659456574 to ptr), align 2
  %ld15792.i = load i8, ptr inttoptr (i64 1415659456573 to ptr), align 1
  %367 = and i8 %ld15792.i, 1
  %cmp15798.i = icmp eq i8 %367, 0
  br i1 %cmp15798.i, label %t_then15801.i, label %t_else15802.i

t_then15801.i:                                    ; preds = %ifend15714.i
  %ld15805.i = load i8, ptr inttoptr (i64 1415659456563 to ptr), align 1
  %368 = zext i8 %ld15805.i to i32
  br label %t_end15803.i

t_else15802.i:                                    ; preds = %ifend15714.i
  %ld15809.i = load i32, ptr inttoptr (i64 1415659456565 to ptr), align 1
  br label %t_end15803.i

t_end15803.i:                                     ; preds = %t_else15802.i, %t_then15801.i
  %cnd15814.i = phi i32 [ %368, %t_then15801.i ], [ %ld15809.i, %t_else15802.i ]
  store i32 %cnd15814.i, ptr inttoptr (i64 1415659456575 to ptr), align 1
  store i32 %cnd15814.i, ptr inttoptr (i64 1415659456579 to ptr), align 1
  %ld15832.i = load i8, ptr inttoptr (i64 1415659455672 to ptr), align 8
  %369 = and i8 %ld15832.i, 1
  %cmp15835.i.not = icmp eq i8 %369, 0
  br i1 %cmp15835.i.not, label %ifend15920.i, label %then15838.i

then15838.i:                                      ; preds = %t_end15803.i
  %ld15841.i = load i32, ptr inttoptr (i64 1415659456575 to ptr), align 1
  %cmp15849.i.not = icmp eq i64 %component_id_id2314.i.28, 0
  %cmp15862.i.not = icmp eq i32 %vid2314.i.28, %ld15841.i
  %or.cond7064 = select i1 %cmp15849.i.not, i1 true, i1 %cmp15862.i.not
  br i1 %or.cond7064, label %ifend15879.i, label %then15868.i

then15868.i:                                      ; preds = %then15838.i
  %z15858.i = zext i32 %ld15841.i to i64
  %z15855.i = zext i32 %vid2314.i.28 to i64
  store i64 %component_id_id2314.i.28, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 228, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.28, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 7705693335316120971, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z15855.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z15858.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend15879.i

ifend15879.i:                                     ; preds = %then15838.i, %then15868.i
  %op15888.i6824 = or i32 %ld15841.i, %vid2314.i.28
  store i32 %ld15841.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld15841.i, ptr inttoptr (i64 1415659456893 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456892 to ptr), align 4
  br label %ifend15920.i

ifend15920.i:                                     ; preds = %t_end15803.i, %ifend15879.i
  %component_top_id_id2314.i.29 = phi i64 [ 7705693335316120971, %ifend15879.i ], [ %component_top_id_id2314.i.28, %t_end15803.i ]
  %component_id_id2314.i.29 = phi i64 [ 228, %ifend15879.i ], [ %component_id_id2314.i.28, %t_end15803.i ]
  %vid2314.i.29 = phi i32 [ %op15888.i6824, %ifend15879.i ], [ %vid2314.i.28, %t_end15803.i ]
  %ld15922.i = load i32, ptr inttoptr (i64 1415659456533 to ptr), align 1
  %t15927.i = trunc i32 %ld15922.i to i8
  store i8 %t15927.i, ptr inttoptr (i64 1415659456583 to ptr), align 1
  store i8 %t15927.i, ptr inttoptr (i64 1415659456584 to ptr), align 8
  %ld15943.i = load i32, ptr inttoptr (i64 1415659456533 to ptr), align 1
  %370 = lshr i32 %ld15943.i, 8
  %t15953.i = trunc i32 %370 to i8
  store i8 %t15953.i, ptr inttoptr (i64 1415659456585 to ptr), align 1
  store i8 %t15953.i, ptr inttoptr (i64 1415659456586 to ptr), align 2
  %ld15969.i = load i32, ptr inttoptr (i64 1415659456533 to ptr), align 1
  %371 = lshr i32 %ld15969.i, 16
  %t15979.i = trunc i32 %371 to i8
  store i8 %t15979.i, ptr inttoptr (i64 1415659456587 to ptr), align 1
  store i8 %t15979.i, ptr inttoptr (i64 1415659456588 to ptr), align 4
  %ld15995.i = load i32, ptr inttoptr (i64 1415659456533 to ptr), align 1
  %372 = lshr i32 %ld15995.i, 24
  %t16005.i = trunc nuw i32 %372 to i8
  store i8 %t16005.i, ptr inttoptr (i64 1415659456589 to ptr), align 1
  store i8 %t16005.i, ptr inttoptr (i64 1415659456590 to ptr), align 2
  %ld16021.i = load i8, ptr inttoptr (i64 1415659456585 to ptr), align 1
  %z16022.i = zext i8 %ld16021.i to i32
  %ld16025.i = load i8, ptr inttoptr (i64 1415659456583 to ptr), align 1
  %z16026.i = zext i8 %ld16025.i to i32
  %shl16029.i = shl nuw nsw i32 %z16026.i, 8
  %op16033.i = or disjoint i32 %shl16029.i, %z16022.i
  %ld16036.i = load i8, ptr inttoptr (i64 1415659456589 to ptr), align 1
  %z16037.i = zext i8 %ld16036.i to i32
  %shl16040.i = shl nuw nsw i32 %z16037.i, 16
  %op16044.i = or disjoint i32 %op16033.i, %shl16040.i
  %ld16047.i = load i8, ptr inttoptr (i64 1415659456587 to ptr), align 1
  %z16048.i = zext i8 %ld16047.i to i32
  %shl16051.i = shl nuw i32 %z16048.i, 24
  %op16055.i = or disjoint i32 %op16044.i, %shl16051.i
  store i32 %op16055.i, ptr inttoptr (i64 1415659456591 to ptr), align 1
  store i32 %op16055.i, ptr inttoptr (i64 1415659456595 to ptr), align 1
  %ld16074.i = load i8, ptr inttoptr (i64 1415659455676 to ptr), align 4
  %373 = and i8 %ld16074.i, 1
  %cmp16077.i.not = icmp eq i8 %373, 0
  br i1 %cmp16077.i.not, label %ifend16162.i, label %then16080.i

then16080.i:                                      ; preds = %ifend15920.i
  %ld16083.i = load i32, ptr inttoptr (i64 1415659456591 to ptr), align 1
  %cmp16091.i.not = icmp eq i64 %component_id_id2314.i.29, 0
  %cmp16104.i.not = icmp eq i32 %vid2314.i.29, %ld16083.i
  %or.cond7065 = select i1 %cmp16091.i.not, i1 true, i1 %cmp16104.i.not
  br i1 %or.cond7065, label %ifend16121.i, label %then16110.i

then16110.i:                                      ; preds = %then16080.i
  %z16100.i = zext i32 %ld16083.i to i64
  %z16097.i = zext i32 %vid2314.i.29 to i64
  store i64 %component_id_id2314.i.29, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 225, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.29, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 7705693335316120971, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z16097.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z16100.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend16121.i

ifend16121.i:                                     ; preds = %then16080.i, %then16110.i
  %op16130.i6825 = or i32 %ld16083.i, %vid2314.i.29
  store i32 %ld16083.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld16083.i, ptr inttoptr (i64 1415659456898 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456897 to ptr), align 1
  br label %ifend16162.i

ifend16162.i:                                     ; preds = %ifend15920.i, %ifend16121.i
  %component_top_id_id2314.i.30 = phi i64 [ 7705693335316120971, %ifend16121.i ], [ %component_top_id_id2314.i.29, %ifend15920.i ]
  %component_id_id2314.i.30 = phi i64 [ 225, %ifend16121.i ], [ %component_id_id2314.i.29, %ifend15920.i ]
  %vid2314.i.30 = phi i32 [ %op16130.i6825, %ifend16121.i ], [ %vid2314.i.29, %ifend15920.i ]
  %ld16164.i = load i32, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i32 %ld16164.i, ptr inttoptr (i64 1415659456599 to ptr), align 1
  store i32 %ld16164.i, ptr inttoptr (i64 1415659456603 to ptr), align 1
  %ld16184.i = load i32, ptr inttoptr (i64 1415659455925 to ptr), align 1
  %ld16188.i = load i32, ptr inttoptr (i64 1415659456599 to ptr), align 1
  %op16193.i.narrow = mul i32 %ld16188.i, %ld16184.i
  store i32 %op16193.i.narrow, ptr inttoptr (i64 1415659456607 to ptr), align 1
  store i32 %op16193.i.narrow, ptr inttoptr (i64 1415659456611 to ptr), align 1
  %ld16212.i = load i8, ptr inttoptr (i64 1415659455682 to ptr), align 2
  %374 = and i8 %ld16212.i, 1
  %cmp16215.i.not = icmp eq i8 %374, 0
  br i1 %cmp16215.i.not, label %ifend16300.i, label %then16218.i

then16218.i:                                      ; preds = %ifend16162.i
  %ld16221.i = load i32, ptr inttoptr (i64 1415659456607 to ptr), align 1
  %cmp16229.i.not = icmp eq i64 %component_id_id2314.i.30, 0
  %cmp16242.i.not = icmp eq i32 %vid2314.i.30, %ld16221.i
  %or.cond7066 = select i1 %cmp16229.i.not, i1 true, i1 %cmp16242.i.not
  br i1 %or.cond7066, label %ifend16259.i, label %then16248.i

then16248.i:                                      ; preds = %then16218.i
  %z16238.i = zext i32 %ld16221.i to i64
  %z16235.i = zext i32 %vid2314.i.30 to i64
  store i64 %component_id_id2314.i.30, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 212, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.30, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 904516735847590490, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z16235.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z16238.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend16259.i

ifend16259.i:                                     ; preds = %then16218.i, %then16248.i
  %op16268.i6826 = or i32 %ld16221.i, %vid2314.i.30
  store i32 %ld16221.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld16221.i, ptr inttoptr (i64 1415659456888 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456887 to ptr), align 1
  br label %ifend16300.i

ifend16300.i:                                     ; preds = %ifend16162.i, %ifend16259.i
  %component_top_id_id2314.i.31 = phi i64 [ 904516735847590490, %ifend16259.i ], [ %component_top_id_id2314.i.30, %ifend16162.i ]
  %component_id_id2314.i.31 = phi i64 [ 212, %ifend16259.i ], [ %component_id_id2314.i.30, %ifend16162.i ]
  %vid2314.i.31 = phi i32 [ %op16268.i6826, %ifend16259.i ], [ %vid2314.i.30, %ifend16162.i ]
  %ld16302.i = load i32, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i32 %ld16302.i, ptr inttoptr (i64 1415659456615 to ptr), align 1
  store i32 %ld16302.i, ptr inttoptr (i64 1415659456619 to ptr), align 1
  %ld16322.i = load i32, ptr inttoptr (i64 1415659455945 to ptr), align 1
  %ld16326.i = load i32, ptr inttoptr (i64 1415659456615 to ptr), align 1
  %cmp16331.i = icmp eq i32 %ld16322.i, %ld16326.i
  %t16334.i = zext i1 %cmp16331.i to i8
  store i8 %t16334.i, ptr inttoptr (i64 1415659456623 to ptr), align 1
  store i8 %t16334.i, ptr inttoptr (i64 1415659456624 to ptr), align 16
  %ld16350.i = load i8, ptr inttoptr (i64 1415659456623 to ptr), align 1
  %375 = and i8 %ld16350.i, 1
  %376 = xor i8 %375, 1
  store i8 %376, ptr inttoptr (i64 1415659456625 to ptr), align 1
  store i8 %376, ptr inttoptr (i64 1415659456626 to ptr), align 2
  %ld16373.i = load i8, ptr inttoptr (i64 1415659455096 to ptr), align 8
  %377 = and i8 %ld16373.i, 1
  %cmp16376.i.not = icmp eq i8 %377, 0
  br i1 %cmp16376.i.not, label %ifend16461.i, label %then16379.i

then16379.i:                                      ; preds = %ifend16300.i
  %ld16382.i = load i8, ptr inttoptr (i64 1415659456625 to ptr), align 1
  %378 = and i8 %ld16382.i, 1
  %cmp16390.i.not = icmp eq i64 %component_id_id2164.i.5, 0
  %cmp16403.i.not = icmp eq i8 %vid2164.i.5, %378
  %or.cond7067 = select i1 %cmp16390.i.not, i1 true, i1 %cmp16403.i.not
  br i1 %or.cond7067, label %ifend16420.i, label %then16409.i

then16409.i:                                      ; preds = %then16379.i
  %z16399.i = zext nneg i8 %378 to i64
  %z16396.i = zext nneg i8 %vid2164.i.5 to i64
  store i64 %component_id_id2164.i.5, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 177, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2164.i.5, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4708516301177758638, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 108, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z16396.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z16399.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend16420.i

ifend16420.i:                                     ; preds = %then16379.i, %then16409.i
  %op16429.i6827 = or i8 %378, %vid2164.i.5
  store i8 %378, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 %378, ptr inttoptr (i64 1415659456642 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456641 to ptr), align 1
  br label %ifend16461.i

ifend16461.i:                                     ; preds = %ifend16300.i, %ifend16420.i
  %component_top_id_id2164.i.6 = phi i64 [ 4708516301177758638, %ifend16420.i ], [ %component_top_id_id2164.i.5, %ifend16300.i ]
  %component_id_id2164.i.6 = phi i64 [ 177, %ifend16420.i ], [ %component_id_id2164.i.5, %ifend16300.i ]
  %vid2164.i.6 = phi i8 [ %op16429.i6827, %ifend16420.i ], [ %vid2164.i.5, %ifend16300.i ]
  %ld16463.i = load i8, ptr inttoptr (i64 1415659455094 to ptr), align 2
  %379 = and i8 %ld16463.i, 1
  %cmp16466.i.not = icmp eq i8 %379, 0
  br i1 %cmp16466.i.not, label %ifend16551.i, label %then16469.i

then16469.i:                                      ; preds = %ifend16461.i
  %ld16472.i = load i8, ptr inttoptr (i64 1415659456623 to ptr), align 1
  %380 = and i8 %ld16472.i, 1
  %cmp16480.i.not = icmp eq i64 %component_id_id2164.i.6, 0
  %cmp16493.i.not = icmp eq i8 %vid2164.i.6, %380
  %or.cond7068 = select i1 %cmp16480.i.not, i1 true, i1 %cmp16493.i.not
  br i1 %or.cond7068, label %ifend16510.i, label %then16499.i

then16499.i:                                      ; preds = %then16469.i
  %z16489.i = zext nneg i8 %380 to i64
  %z16486.i = zext nneg i8 %vid2164.i.6 to i64
  store i64 %component_id_id2164.i.6, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 175, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2164.i.6, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4708516301177758638, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 108, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z16486.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z16489.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend16510.i

ifend16510.i:                                     ; preds = %then16469.i, %then16499.i
  store i8 %380, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 %380, ptr inttoptr (i64 1415659456644 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456643 to ptr), align 1
  br label %ifend16551.i

ifend16551.i:                                     ; preds = %ifend16461.i, %ifend16510.i
  %ld16563.i = load i32, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i32 %ld16563.i, ptr inttoptr (i64 1415659456645 to ptr), align 1
  store i32 %ld16563.i, ptr inttoptr (i64 1415659456649 to ptr), align 1
  %ld16583.i = load i32, ptr inttoptr (i64 1415659456645 to ptr), align 1
  %t16590.i = trunc i32 %ld16583.i to i16
  store i16 %t16590.i, ptr inttoptr (i64 1415659456653 to ptr), align 1
  store i16 %t16590.i, ptr inttoptr (i64 1415659456655 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1415659456660 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1415659456659 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456664 to ptr), align 8
  %ld16616.i = load i8, ptr inttoptr (i64 1415659455150 to ptr), align 2
  %381 = and i8 %ld16616.i, 1
  %cmp16619.i.not = icmp eq i8 %381, 0
  br i1 %cmp16619.i.not, label %ifend16704.i, label %ifend16663.i

ifend16663.i:                                     ; preds = %ifend16551.i
  %ld16625.i = load i16, ptr inttoptr (i64 1415659456653 to ptr), align 1
  %t16631.i = zext i16 %ld16625.i to i32
  store i32 %t16631.i, ptr inttoptr (i64 1415659456660 to ptr), align 4
  store i32 %t16631.i, ptr inttoptr (i64 1415659456665 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456659 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456664 to ptr), align 8
  br label %ifend16704.i

ifend16704.i:                                     ; preds = %ifend16551.i, %ifend16663.i
  %vid2196.i.0 = phi i32 [ %t16631.i, %ifend16663.i ], [ 0, %ifend16551.i ]
  %component_id_id2196.i.0 = phi i64 [ 147, %ifend16663.i ], [ 0, %ifend16551.i ]
  %component_top_id_id2196.i.0 = phi i64 [ 494598521833784248, %ifend16663.i ], [ 0, %ifend16551.i ]
  %ld16706.i = load i32, ptr inttoptr (i64 1415659456645 to ptr), align 1
  %t16713.i = trunc i32 %ld16706.i to i8
  store i8 %t16713.i, ptr inttoptr (i64 1415659456657 to ptr), align 1
  store i8 %t16713.i, ptr inttoptr (i64 1415659456658 to ptr), align 2
  %ld16729.i = load i8, ptr inttoptr (i64 1415659455152 to ptr), align 16
  %382 = and i8 %ld16729.i, 1
  %cmp16732.i.not = icmp eq i8 %382, 0
  br i1 %cmp16732.i.not, label %ifend16817.i, label %then16735.i

then16735.i:                                      ; preds = %ifend16704.i
  %ld16738.i = load i8, ptr inttoptr (i64 1415659456657 to ptr), align 1
  br i1 %cmp16619.i.not, label %ifend16776.i, label %rhs16749.i

rhs16749.i:                                       ; preds = %then16735.i
  %z16752.i = zext nneg i32 %vid2196.i.0 to i64
  %z16755.i = zext i8 %ld16738.i to i64
  %cmp16759.i.not = icmp eq i64 %z16752.i, %z16755.i
  br i1 %cmp16759.i.not, label %ifend16776.i, label %then16765.i

then16765.i:                                      ; preds = %rhs16749.i
  store i64 %component_id_id2196.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 146, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2196.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 494598521833784248, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 28, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z16752.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z16755.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend16776.i

ifend16776.i:                                     ; preds = %rhs16749.i, %then16735.i, %then16765.i
  %383 = zext i8 %ld16738.i to i32
  %t16789.i = or i32 %vid2196.i.0, %383
  store i32 %383, ptr inttoptr (i64 1415659456660 to ptr), align 4
  store i32 %383, ptr inttoptr (i64 1415659456675 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456659 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456674 to ptr), align 2
  br label %ifend16817.i

ifend16817.i:                                     ; preds = %ifend16704.i, %ifend16776.i
  %vid2196.i.1 = phi i32 [ %t16789.i, %ifend16776.i ], [ %vid2196.i.0, %ifend16704.i ]
  %component_id_id2196.i.1 = phi i64 [ 146, %ifend16776.i ], [ %component_id_id2196.i.0, %ifend16704.i ]
  %component_top_id_id2196.i.1 = phi i64 [ 494598521833784248, %ifend16776.i ], [ %component_top_id_id2196.i.0, %ifend16704.i ]
  %ld16819.i = load i8, ptr inttoptr (i64 1415659455148 to ptr), align 4
  %384 = and i8 %ld16819.i, 1
  %cmp16822.i.not = icmp eq i8 %384, 0
  br i1 %cmp16822.i.not, label %ifend16907.i, label %then16825.i

then16825.i:                                      ; preds = %ifend16817.i
  %ld16828.i = load i32, ptr inttoptr (i64 1415659456645 to ptr), align 1
  %cmp16836.i.not = icmp eq i64 %component_id_id2196.i.1, 0
  %cmp16849.i.not = icmp eq i32 %vid2196.i.1, %ld16828.i
  %or.cond7069 = select i1 %cmp16836.i.not, i1 true, i1 %cmp16849.i.not
  br i1 %or.cond7069, label %ifend16866.i, label %then16855.i

then16855.i:                                      ; preds = %then16825.i
  %z16845.i = zext i32 %ld16828.i to i64
  %z16842.i = zext nneg i32 %vid2196.i.1 to i64
  store i64 %component_id_id2196.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 148, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2196.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 494598521833784248, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 28, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z16842.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z16845.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend16866.i

ifend16866.i:                                     ; preds = %then16825.i, %then16855.i
  store i32 %ld16828.i, ptr inttoptr (i64 1415659456660 to ptr), align 4
  store i32 %ld16828.i, ptr inttoptr (i64 1415659456670 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456659 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456669 to ptr), align 1
  br label %ifend16907.i

ifend16907.i:                                     ; preds = %ifend16817.i, %ifend16866.i
  store i32 0, ptr inttoptr (i64 1415659456692 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1415659456691 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456696 to ptr), align 8
  %ld16924.i = load i8, ptr inttoptr (i64 1415659455764 to ptr), align 4
  %385 = and i8 %ld16924.i, 1
  %cmp16927.i.not = icmp eq i8 %385, 0
  br i1 %cmp16927.i.not, label %ifend17012.i, label %ifend16971.i

ifend16971.i:                                     ; preds = %ifend16907.i
  %ld16933.i = load i32, ptr inttoptr (i64 1415659457121 to ptr), align 1
  store i32 %ld16933.i, ptr inttoptr (i64 1415659456692 to ptr), align 4
  store i32 %ld16933.i, ptr inttoptr (i64 1415659456697 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456691 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456696 to ptr), align 8
  br label %ifend17012.i

ifend17012.i:                                     ; preds = %ifend16907.i, %ifend16971.i
  store i32 0, ptr inttoptr (i64 1415659456702 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659456701 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456706 to ptr), align 2
  %ld17029.i = load i8, ptr inttoptr (i64 1415659455174 to ptr), align 2
  %386 = and i8 %ld17029.i, 1
  %cmp17032.i.not = icmp eq i8 %386, 0
  br i1 %cmp17032.i.not, label %ifend17117.i, label %ifend17117.i.thread

ifend17117.i:                                     ; preds = %ifend17012.i
  %ld17124.i = load i8, ptr inttoptr (i64 1415659455178 to ptr), align 2
  %387 = and i8 %ld17124.i, 1
  %cmp17127.i.not = icmp eq i8 %387, 0
  br i1 %cmp17127.i.not, label %ifend17213.i.thread, label %then17130.i

ifend17117.i.thread:                              ; preds = %ifend17012.i
  %ld17038.i = load i32, ptr inttoptr (i64 1415659457093 to ptr), align 1
  store i32 %ld17038.i, ptr inttoptr (i64 1415659456702 to ptr), align 2
  store i32 %ld17038.i, ptr inttoptr (i64 1415659456707 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456701 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456706 to ptr), align 2
  %ld17124.i7150 = load i8, ptr inttoptr (i64 1415659455178 to ptr), align 2
  %388 = and i8 %ld17124.i7150, 1
  %cmp17127.i.not7151 = icmp eq i8 %388, 0
  br i1 %cmp17127.i.not7151, label %ifend17213.i, label %rhs17145.i

then17130.i:                                      ; preds = %ifend17117.i
  %ld17133.i = load i16, ptr inttoptr (i64 1415659457085 to ptr), align 1
  br label %ifend17172.i

rhs17145.i:                                       ; preds = %ifend17117.i.thread
  %ld17133.i7156 = load i16, ptr inttoptr (i64 1415659457085 to ptr), align 1
  %z17148.i = zext i32 %ld17038.i to i64
  %z17151.i = zext i16 %ld17133.i7156 to i64
  %cmp17155.i.not = icmp eq i64 %z17148.i, %z17151.i
  br i1 %cmp17155.i.not, label %ifend17172.i, label %then17161.i

then17161.i:                                      ; preds = %rhs17145.i
  store i64 8, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 7, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 55, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z17148.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z17151.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend17172.i

ifend17172.i:                                     ; preds = %then17130.i, %rhs17145.i, %then17161.i
  %ld17133.i7161 = phi i16 [ %ld17133.i7156, %rhs17145.i ], [ %ld17133.i, %then17130.i ], [ %ld17133.i7156, %then17161.i ]
  %vid2238.i.071527159 = phi i32 [ %ld17038.i, %rhs17145.i ], [ 0, %then17130.i ], [ %ld17038.i, %then17161.i ]
  %389 = zext i16 %ld17133.i7161 to i32
  %t17185.i = or i32 %vid2238.i.071527159, %389
  store i32 %389, ptr inttoptr (i64 1415659456702 to ptr), align 2
  store i32 %389, ptr inttoptr (i64 1415659456712 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659456701 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456711 to ptr), align 1
  br label %ifend17213.i

ifend17213.i:                                     ; preds = %ifend17117.i.thread, %ifend17172.i
  %vid2238.i.1 = phi i32 [ %t17185.i, %ifend17172.i ], [ %ld17038.i, %ifend17117.i.thread ]
  %component_id_id2238.i.1 = phi i64 [ 7, %ifend17172.i ], [ 8, %ifend17117.i.thread ]
  %ld17220.i = load i8, ptr inttoptr (i64 1415659455182 to ptr), align 2
  %390 = and i8 %ld17220.i, 1
  %cmp17223.i.not = icmp eq i8 %390, 0
  br i1 %cmp17223.i.not, label %ifend17309.i, label %rhs17241.i

ifend17213.i.thread:                              ; preds = %ifend17117.i
  %ld17220.i7164 = load i8, ptr inttoptr (i64 1415659455182 to ptr), align 2
  %391 = and i8 %ld17220.i7164, 1
  %cmp17223.i.not7165 = icmp eq i8 %391, 0
  br i1 %cmp17223.i.not7165, label %ifend17309.i, label %then17226.i.thread

then17226.i.thread:                               ; preds = %ifend17213.i.thread
  %ld17229.i7170 = load i8, ptr inttoptr (i64 1415659457080 to ptr), align 8
  br label %ifend17268.i

rhs17241.i:                                       ; preds = %ifend17213.i
  %ld17229.i = load i8, ptr inttoptr (i64 1415659457080 to ptr), align 8
  %z17244.i = zext i32 %vid2238.i.1 to i64
  %z17247.i = zext i8 %ld17229.i to i64
  %cmp17251.i.not = icmp eq i64 %z17244.i, %z17247.i
  br i1 %cmp17251.i.not, label %ifend17268.i, label %then17257.i

then17257.i:                                      ; preds = %rhs17241.i
  store i64 %component_id_id2238.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 6, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 55, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z17244.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z17247.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend17268.i

ifend17268.i:                                     ; preds = %then17226.i.thread, %rhs17241.i, %then17257.i
  %t17236.i7173.in = phi i8 [ %ld17229.i7170, %then17226.i.thread ], [ %ld17229.i, %rhs17241.i ], [ %ld17229.i, %then17257.i ]
  %t17236.i7173 = zext i8 %t17236.i7173.in to i32
  store i32 %t17236.i7173, ptr inttoptr (i64 1415659456702 to ptr), align 2
  store i32 %t17236.i7173, ptr inttoptr (i64 1415659456717 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456701 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456716 to ptr), align 4
  br label %ifend17309.i

ifend17309.i:                                     ; preds = %ifend17213.i.thread, %ifend17213.i, %ifend17268.i
  %ld17311.i = load i32, ptr inttoptr (i64 1415659456702 to ptr), align 2
  store i32 %ld17311.i, ptr inttoptr (i64 1415659456721 to ptr), align 1
  store i32 %ld17311.i, ptr inttoptr (i64 1415659456725 to ptr), align 1
  %ld17331.i = load i16, ptr inttoptr (i64 1415659456721 to ptr), align 1
  store i16 %ld17331.i, ptr inttoptr (i64 1415659456729 to ptr), align 1
  store i16 %ld17331.i, ptr inttoptr (i64 1415659456731 to ptr), align 1
  %ld17352.i = load i16, ptr inttoptr (i64 1415659456729 to ptr), align 1
  %z17353.i = zext i16 %ld17352.i to i32
  %ld17356.i = load i16, ptr inttoptr (i64 1415659454756 to ptr), align 4
  %z17357.i = zext i16 %ld17356.i to i32
  %shl17360.i = shl nuw i32 %z17357.i, 16
  %op17364.i = or disjoint i32 %shl17360.i, %z17353.i
  store i32 %op17364.i, ptr inttoptr (i64 1415659456733 to ptr), align 1
  store i32 %op17364.i, ptr inttoptr (i64 1415659456737 to ptr), align 1
  %ld17383.i = load i16, ptr inttoptr (i64 1415659456729 to ptr), align 1
  %392 = lshr i16 %ld17383.i, 15
  %t17391.i = trunc nuw nsw i16 %392 to i8
  store i8 %t17391.i, ptr inttoptr (i64 1415659456741 to ptr), align 1
  store i8 %t17391.i, ptr inttoptr (i64 1415659456742 to ptr), align 2
  %ld17407.i = load i8, ptr inttoptr (i64 1415659456741 to ptr), align 1
  %393 = and i8 %ld17407.i, 1
  %cmp17413.i = icmp eq i8 %393, 0
  br i1 %cmp17413.i, label %t_then17416.i, label %t_else17417.i

t_then17416.i:                                    ; preds = %ifend17309.i
  %ld17420.i = load i16, ptr inttoptr (i64 1415659456729 to ptr), align 1
  %394 = zext i16 %ld17420.i to i32
  br label %t_end17418.i

t_else17417.i:                                    ; preds = %ifend17309.i
  %ld17424.i = load i32, ptr inttoptr (i64 1415659456733 to ptr), align 1
  br label %t_end17418.i

t_end17418.i:                                     ; preds = %t_else17417.i, %t_then17416.i
  %cnd17429.i = phi i32 [ %394, %t_then17416.i ], [ %ld17424.i, %t_else17417.i ]
  store i32 %cnd17429.i, ptr inttoptr (i64 1415659456743 to ptr), align 1
  store i32 %cnd17429.i, ptr inttoptr (i64 1415659456747 to ptr), align 1
  %ld17447.i = load i8, ptr inttoptr (i64 1415659455176 to ptr), align 8
  %395 = and i8 %ld17447.i, 1
  %cmp17450.i.not = icmp eq i8 %395, 0
  br i1 %cmp17450.i.not, label %ifend17535.i, label %then17453.i

then17453.i:                                      ; preds = %t_end17418.i
  %ld17456.i = load i32, ptr inttoptr (i64 1415659456743 to ptr), align 1
  %cmp17464.i.not = icmp eq i64 %component_id_id2314.i.31, 0
  %cmp17477.i.not = icmp eq i32 %vid2314.i.31, %ld17456.i
  %or.cond7070 = select i1 %cmp17464.i.not, i1 true, i1 %cmp17477.i.not
  br i1 %or.cond7070, label %ifend17494.i, label %then17483.i

then17483.i:                                      ; preds = %then17453.i
  %z17473.i = zext i32 %ld17456.i to i64
  %z17470.i = zext i32 %vid2314.i.31 to i64
  store i64 %component_id_id2314.i.31, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 130, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.31, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 8646075408652802908, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z17470.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z17473.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend17494.i

ifend17494.i:                                     ; preds = %then17453.i, %then17483.i
  %op17503.i6828 = or i32 %ld17456.i, %vid2314.i.31
  store i32 %ld17456.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld17456.i, ptr inttoptr (i64 1415659456958 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456957 to ptr), align 1
  br label %ifend17535.i

ifend17535.i:                                     ; preds = %t_end17418.i, %ifend17494.i
  %component_top_id_id2314.i.32 = phi i64 [ 8646075408652802908, %ifend17494.i ], [ %component_top_id_id2314.i.31, %t_end17418.i ]
  %component_id_id2314.i.32 = phi i64 [ 130, %ifend17494.i ], [ %component_id_id2314.i.31, %t_end17418.i ]
  %vid2314.i.32 = phi i32 [ %op17503.i6828, %ifend17494.i ], [ %vid2314.i.31, %t_end17418.i ]
  %ld17537.i = load i8, ptr inttoptr (i64 1415659456721 to ptr), align 1
  store i8 %ld17537.i, ptr inttoptr (i64 1415659456751 to ptr), align 1
  store i8 %ld17537.i, ptr inttoptr (i64 1415659456752 to ptr), align 16
  %ld17558.i = load i8, ptr inttoptr (i64 1415659456751 to ptr), align 1
  %z17559.i = zext i8 %ld17558.i to i32
  %ld17562.i = load i24, ptr inttoptr (i64 1415659454760 to ptr), align 8
  %z17563.i = zext i24 %ld17562.i to i32
  %shl17566.i = shl nuw i32 %z17563.i, 8
  %op17570.i = or disjoint i32 %shl17566.i, %z17559.i
  store i32 %op17570.i, ptr inttoptr (i64 1415659456753 to ptr), align 1
  store i32 %op17570.i, ptr inttoptr (i64 1415659456757 to ptr), align 1
  %ld17589.i = load i8, ptr inttoptr (i64 1415659456751 to ptr), align 1
  %396 = lshr i8 %ld17589.i, 7
  store i8 %396, ptr inttoptr (i64 1415659456761 to ptr), align 1
  store i8 %396, ptr inttoptr (i64 1415659456762 to ptr), align 2
  %ld17613.i = load i8, ptr inttoptr (i64 1415659456761 to ptr), align 1
  %397 = and i8 %ld17613.i, 1
  %cmp17619.i = icmp eq i8 %397, 0
  br i1 %cmp17619.i, label %t_then17622.i, label %t_else17623.i

t_then17622.i:                                    ; preds = %ifend17535.i
  %ld17626.i = load i8, ptr inttoptr (i64 1415659456751 to ptr), align 1
  %398 = zext i8 %ld17626.i to i32
  br label %t_end17624.i

t_else17623.i:                                    ; preds = %ifend17535.i
  %ld17630.i = load i32, ptr inttoptr (i64 1415659456753 to ptr), align 1
  br label %t_end17624.i

t_end17624.i:                                     ; preds = %t_else17623.i, %t_then17622.i
  %cnd17635.i = phi i32 [ %398, %t_then17622.i ], [ %ld17630.i, %t_else17623.i ]
  store i32 %cnd17635.i, ptr inttoptr (i64 1415659456763 to ptr), align 1
  store i32 %cnd17635.i, ptr inttoptr (i64 1415659456767 to ptr), align 1
  %ld17653.i = load i8, ptr inttoptr (i64 1415659455180 to ptr), align 4
  %399 = and i8 %ld17653.i, 1
  %cmp17656.i.not = icmp eq i8 %399, 0
  br i1 %cmp17656.i.not, label %ifend17741.i, label %then17659.i

then17659.i:                                      ; preds = %t_end17624.i
  %ld17662.i = load i32, ptr inttoptr (i64 1415659456763 to ptr), align 1
  %cmp17670.i.not = icmp eq i64 %component_id_id2314.i.32, 0
  %cmp17683.i.not = icmp eq i32 %vid2314.i.32, %ld17662.i
  %or.cond7071 = select i1 %cmp17670.i.not, i1 true, i1 %cmp17683.i.not
  br i1 %or.cond7071, label %ifend17700.i, label %then17689.i

then17689.i:                                      ; preds = %then17659.i
  %z17679.i = zext i32 %ld17662.i to i64
  %z17676.i = zext i32 %vid2314.i.32 to i64
  store i64 %component_id_id2314.i.32, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 128, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.32, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 8646075408652802908, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z17676.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z17679.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend17700.i

ifend17700.i:                                     ; preds = %then17659.i, %then17689.i
  %op17709.i6829 = or i32 %ld17662.i, %vid2314.i.32
  store i32 %ld17662.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld17662.i, ptr inttoptr (i64 1415659456963 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456962 to ptr), align 2
  br label %ifend17741.i

ifend17741.i:                                     ; preds = %t_end17624.i, %ifend17700.i
  %component_top_id_id2314.i.33 = phi i64 [ 8646075408652802908, %ifend17700.i ], [ %component_top_id_id2314.i.32, %t_end17624.i ]
  %component_id_id2314.i.33 = phi i64 [ 128, %ifend17700.i ], [ %component_id_id2314.i.32, %t_end17624.i ]
  %vid2314.i.33 = phi i32 [ %op17709.i6829, %ifend17700.i ], [ %vid2314.i.32, %t_end17624.i ]
  %ld17743.i = load i32, ptr inttoptr (i64 1415659456721 to ptr), align 1
  %t17750.i = trunc i32 %ld17743.i to i16
  store i16 %t17750.i, ptr inttoptr (i64 1415659456771 to ptr), align 1
  store i16 %t17750.i, ptr inttoptr (i64 1415659456773 to ptr), align 1
  %ld17766.i = load i8, ptr inttoptr (i64 1415659455170 to ptr), align 2
  %400 = and i8 %ld17766.i, 1
  %cmp17769.i.not = icmp eq i8 %400, 0
  br i1 %cmp17769.i.not, label %ifend17854.i, label %then17772.i

then17772.i:                                      ; preds = %ifend17741.i
  %ld17775.i = load i16, ptr inttoptr (i64 1415659456771 to ptr), align 1
  %cmp17783.i.not = icmp eq i64 %component_id_id2314.i.33, 0
  br i1 %cmp17783.i.not, label %ifend17813.i, label %rhs17786.i

rhs17786.i:                                       ; preds = %then17772.i
  %z17789.i = zext i32 %vid2314.i.33 to i64
  %z17792.i = zext i16 %ld17775.i to i64
  %cmp17796.i.not = icmp eq i64 %z17789.i, %z17792.i
  br i1 %cmp17796.i.not, label %ifend17813.i, label %then17802.i

then17802.i:                                      ; preds = %rhs17786.i
  store i64 %component_id_id2314.i.33, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 135, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.33, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 8646075408652802908, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z17789.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z17792.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend17813.i

ifend17813.i:                                     ; preds = %rhs17786.i, %then17772.i, %then17802.i
  %401 = zext i16 %ld17775.i to i32
  %t17826.i = or i32 %vid2314.i.33, %401
  store i32 %401, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %401, ptr inttoptr (i64 1415659456928 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456927 to ptr), align 1
  br label %ifend17854.i

ifend17854.i:                                     ; preds = %ifend17741.i, %ifend17813.i
  %component_top_id_id2314.i.34 = phi i64 [ 8646075408652802908, %ifend17813.i ], [ %component_top_id_id2314.i.33, %ifend17741.i ]
  %component_id_id2314.i.34 = phi i64 [ 135, %ifend17813.i ], [ %component_id_id2314.i.33, %ifend17741.i ]
  %vid2314.i.34 = phi i32 [ %t17826.i, %ifend17813.i ], [ %vid2314.i.33, %ifend17741.i ]
  %ld17856.i = load i32, ptr inttoptr (i64 1415659456721 to ptr), align 1
  %t17863.i = trunc i32 %ld17856.i to i8
  store i8 %t17863.i, ptr inttoptr (i64 1415659456775 to ptr), align 1
  store i8 %t17863.i, ptr inttoptr (i64 1415659456776 to ptr), align 8
  %ld17879.i = load i8, ptr inttoptr (i64 1415659455172 to ptr), align 4
  %402 = and i8 %ld17879.i, 1
  %cmp17882.i.not = icmp eq i8 %402, 0
  br i1 %cmp17882.i.not, label %ifend17967.i, label %then17885.i

then17885.i:                                      ; preds = %ifend17854.i
  %ld17888.i = load i8, ptr inttoptr (i64 1415659456775 to ptr), align 1
  %cmp17896.i.not = icmp eq i64 %component_id_id2314.i.34, 0
  br i1 %cmp17896.i.not, label %ifend17926.i, label %rhs17899.i

rhs17899.i:                                       ; preds = %then17885.i
  %z17902.i = zext i32 %vid2314.i.34 to i64
  %z17905.i = zext i8 %ld17888.i to i64
  %cmp17909.i.not = icmp eq i64 %z17902.i, %z17905.i
  br i1 %cmp17909.i.not, label %ifend17926.i, label %then17915.i

then17915.i:                                      ; preds = %rhs17899.i
  store i64 %component_id_id2314.i.34, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 132, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.34, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 8646075408652802908, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z17902.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z17905.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend17926.i

ifend17926.i:                                     ; preds = %rhs17899.i, %then17885.i, %then17915.i
  %403 = zext i8 %ld17888.i to i32
  %t17939.i = or i32 %vid2314.i.34, %403
  store i32 %403, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %403, ptr inttoptr (i64 1415659456938 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456937 to ptr), align 1
  br label %ifend17967.i

ifend17967.i:                                     ; preds = %ifend17854.i, %ifend17926.i
  %component_top_id_id2314.i.35 = phi i64 [ 8646075408652802908, %ifend17926.i ], [ %component_top_id_id2314.i.34, %ifend17854.i ]
  %component_id_id2314.i.35 = phi i64 [ 132, %ifend17926.i ], [ %component_id_id2314.i.34, %ifend17854.i ]
  %vid2314.i.35 = phi i32 [ %t17939.i, %ifend17926.i ], [ %vid2314.i.34, %ifend17854.i ]
  %ld17969.i = load i8, ptr inttoptr (i64 1415659455174 to ptr), align 2
  %404 = and i8 %ld17969.i, 1
  %cmp17972.i.not = icmp eq i8 %404, 0
  br i1 %cmp17972.i.not, label %mode_refresh.exit, label %then17975.i

then17975.i:                                      ; preds = %ifend17967.i
  %ld17978.i = load i32, ptr inttoptr (i64 1415659456721 to ptr), align 1
  %cmp17986.i.not = icmp eq i64 %component_id_id2314.i.35, 0
  %cmp17999.i.not = icmp eq i32 %vid2314.i.35, %ld17978.i
  %or.cond7072 = select i1 %cmp17986.i.not, i1 true, i1 %cmp17999.i.not
  br i1 %or.cond7072, label %ifend18016.i, label %then18005.i

then18005.i:                                      ; preds = %then17975.i
  %z17995.i = zext i32 %ld17978.i to i64
  %z17992.i = zext i32 %vid2314.i.35 to i64
  store i64 %component_id_id2314.i.35, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 131, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.35, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 8646075408652802908, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z17992.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z17995.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend18016.i

ifend18016.i:                                     ; preds = %then17975.i, %then18005.i
  store i32 %ld17978.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld17978.i, ptr inttoptr (i64 1415659456948 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456947 to ptr), align 1
  br label %mode_refresh.exit

mode_refresh.exit:                                ; preds = %ifend17967.i, %ifend18016.i
  %ld2.i957235 = load i64, ptr inttoptr (i64 1415603748872 to ptr), align 8
  %cmp7236 = icmp eq i64 %ld2.i957235, %g.last_command_id.1
  br i1 %cmp7236, label %body20, label %ifend

body20:                                           ; preds = %mode_refresh.exit, %body20
  call void @Sleep(i32 1)
  %ld2.i95 = load i64, ptr inttoptr (i64 1415603748872 to ptr), align 8
  %cmp = icmp eq i64 %ld2.i95, %g.last_command_id.1
  br i1 %cmp, label %body20, label %ifend

ifend:                                            ; preds = %body20, %mode_refresh.exit
  %ld2.i95.lcssa = phi i64 [ %ld2.i957235, %mode_refresh.exit ], [ %ld2.i95, %body20 ]
  store i64 %ld2.i95.lcssa, ptr inttoptr (i64 1415603814424 to ptr), align 8
  %ld2.i81 = load i64, ptr inttoptr (i64 1415603748864 to ptr), align 65536
  switch i64 %ld2.i81, label %loop16 [
    i64 0, label %case
    i64 3, label %case50
    i64 2, label %vector.body
  ]

vector.body:                                      ; preds = %ifend, %vector.body
  %index = phi i64 [ %index.next.1, %vector.body ], [ 0, %ifend ]
  %405 = shl nuw nsw i64 %index, 3
  %406 = getelementptr i8, ptr inttoptr (i64 1415603945472 to ptr), i64 %405
  %407 = getelementptr i8, ptr inttoptr (i64 1415672561664 to ptr), i64 %405
  %408 = getelementptr i8, ptr %407, i64 16
  %wide.load = load <2 x i64>, ptr %407, align 64
  %wide.load7350 = load <2 x i64>, ptr %408, align 16
  %409 = getelementptr i8, ptr %406, i64 16
  store <2 x i64> %wide.load, ptr %406, align 64
  store <2 x i64> %wide.load7350, ptr %409, align 16
  %index.next = shl i64 %index, 3
  %410 = or disjoint i64 %index.next, 32
  %411 = getelementptr i8, ptr inttoptr (i64 1415603945472 to ptr), i64 %410
  %412 = getelementptr i8, ptr inttoptr (i64 1415672561664 to ptr), i64 %410
  %413 = getelementptr i8, ptr %412, i64 16
  %wide.load.1 = load <2 x i64>, ptr %412, align 32
  %wide.load7350.1 = load <2 x i64>, ptr %413, align 16
  %414 = getelementptr i8, ptr %411, i64 16
  store <2 x i64> %wide.load.1, ptr %411, align 32
  store <2 x i64> %wide.load7350.1, ptr %414, align 16
  %index.next.1 = add nuw nsw i64 %index, 8
  %415 = icmp eq i64 %index.next.1, 1024
  br i1 %415, label %loop.loopexit, label %vector.body, !llvm.loop !0

case:                                             ; preds = %ifend
  %ld2.i200 = load i64, ptr inttoptr (i64 1415603814408 to ptr), align 8
  store i64 1, ptr inttoptr (i64 1415603814512 to ptr), align 16
  %ld2.i7069.i = load i64, ptr inttoptr (i64 1415603814416 to ptr), align 16
  switch i64 %ld2.i7069.i, label %next9.i [
    i64 1, label %mode_run.exit
    i64 2, label %rhs.i1185
  ]

rhs.i1185:                                        ; preds = %case
  %op.i1187 = add i64 %g.cycle.0.ph, 1
  %cmp4.i = icmp sgt i64 %op.i1187, -1
  br i1 %cmp4.i, label %mode_run.exit, label %next9.i

next9.i:                                          ; preds = %case, %rhs.i1185
  %ld2.i7055.i = load i64, ptr inttoptr (i64 1415603814440 to ptr), align 8
  %cmp12.i.not = icmp eq i64 %ld2.i7055.i, 0
  br i1 %cmp12.i.not, label %loop.i319.preheader, label %mode_run.exit

loop.i319.preheader:                              ; preds = %next9.i
  %ld2.i7026.i7260 = load i64, ptr inttoptr (i64 1415603748872 to ptr), align 8
  %cmp22.i7261 = icmp eq i64 %ld2.i7026.i7260, %ld2.i95.lcssa
  %cmp36.i7262 = icmp sgt i64 %ld2.i200, %g.cycle.0.ph
  %or.cond70747263 = select i1 %cmp22.i7261, i1 %cmp36.i7262, i1 false
  br i1 %or.cond70747263, label %body.i320, label %mode_run.exit

loop.i319.loopexit:                               ; preds = %mode_refresh.exit.i, %rhs6988.i, %ifend6975.i
  %ld2.i7026.i = load i64, ptr inttoptr (i64 1415603748872 to ptr), align 8
  %cmp22.i = icmp eq i64 %ld2.i7026.i, %ld2.i95.lcssa
  %or.cond7073 = select i1 %cmp22.i, i1 %halt_run.i.1.lcssa, i1 false
  %cmp36.i = icmp sgt i64 %ld2.i200, %g.cycle.2.lcssa
  %or.cond7074 = select i1 %or.cond7073, i1 %cmp36.i, i1 false
  br i1 %or.cond7074, label %body.i320, label %mode_run.exit

body.i320:                                        ; preds = %loop.i319.preheader, %loop.i319.loopexit
  %g.cycle.17273 = phi i64 [ %g.cycle.2.lcssa, %loop.i319.loopexit ], [ %g.cycle.0.ph, %loop.i319.preheader ]
  %g.time_component_last.17272 = phi i64 [ %g.time_component_last.2.lcssa, %loop.i319.loopexit ], [ %g.time_component_last.0.ph, %loop.i319.preheader ]
  %speed.i.07271 = phi i64 [ %speed.i.1, %loop.i319.loopexit ], [ 1, %loop.i319.preheader ]
  %last_target_speed.i.07270 = phi i64 [ %last_target_speed.i.1, %loop.i319.loopexit ], [ 0, %loop.i319.preheader ]
  %nanos_per_cycle.i.07268 = phi i64 [ %qz6962.i, %loop.i319.loopexit ], [ 0, %loop.i319.preheader ]
  %burst_cycles.i.07267 = phi i64 [ %burst_cycles.i.1, %loop.i319.loopexit ], [ 1, %loop.i319.preheader ]
  %last_time.i.07266 = phi i64 [ %op3.i1206, %loop.i319.loopexit ], [ 0, %loop.i319.preheader ]
  %orig_start_cycle.i.07265 = phi i64 [ %orig_start_cycle.i.1, %loop.i319.loopexit ], [ %g.cycle.0.ph, %loop.i319.preheader ]
  %original_start_time.i.07264 = phi i64 [ %original_start_time.i.1, %loop.i319.loopexit ], [ 0, %loop.i319.preheader ]
  %ld2.i7019.i = load i64, ptr inttoptr (i64 1415603748880 to ptr), align 16
  %mmv.i = call i64 @llvm.smax.i64(i64 %ld2.i7019.i, i64 1)
  %cmp46.i.not = icmp eq i64 %mmv.i, %last_target_speed.i.07270
  br i1 %cmp46.i.not, label %ifend56.i, label %then49.i

then49.i:                                         ; preds = %body.i320
  call void @llvm.lifetime.start.p0(ptr nonnull %ft.i)
  call void @GetSystemTimePreciseAsFileTime(ptr nonnull %ft.i)
  %ld.i1189 = load i64, ptr %ft.i, align 8
  %416 = mul i64 %ld.i1189, 100
  %op3.i = add i64 %416, 6802270473709551616
  call void @llvm.lifetime.end.p0(ptr nonnull %ft.i)
  %ld2.i7012.i = load i64, ptr inttoptr (i64 1415603748880 to ptr), align 16
  %mmv54.i = call i64 @llvm.umin.i64(i64 %ld2.i7012.i, i64 10000000000000)
  br label %ifend56.i

ifend56.i:                                        ; preds = %body.i320, %then49.i
  %original_start_time.i.1 = phi i64 [ %op3.i, %then49.i ], [ %original_start_time.i.07264, %body.i320 ]
  %orig_start_cycle.i.1 = phi i64 [ %g.cycle.17273, %then49.i ], [ %orig_start_cycle.i.07265, %body.i320 ]
  %last_time.i.1 = phi i64 [ %op3.i, %then49.i ], [ %last_time.i.07266, %body.i320 ]
  %last_target_speed.i.1 = phi i64 [ %mmv.i, %then49.i ], [ %last_target_speed.i.07270, %body.i320 ]
  %speed.i.1 = phi i64 [ %mmv54.i, %then49.i ], [ %speed.i.07271, %body.i320 ]
  %op60.i = add i64 %g.cycle.17273, %burst_cycles.i.07267
  %mmv64.i = call i64 @llvm.smin.i64(i64 %ld2.i200, i64 %op60.i)
  %ld65.i327 = load i32, ptr inttoptr (i64 1415659457127 to ptr), align 1
  %ld70.i329 = load i32, ptr inttoptr (i64 1415659457135 to ptr), align 1
  %ld76.i331 = load i32, ptr inttoptr (i64 1415659457331 to ptr), align 1
  %ld82.i = load i32, ptr inttoptr (i64 1415659457339 to ptr), align 1
  %cmp92.i7238 = icmp slt i64 %g.cycle.17273, %mmv64.i, !annotation !3
  br i1 %cmp92.i7238, label %body88.i, label %exit89.i, !annotation !3

body88.i:                                         ; preds = %ifend56.i, %ifend6671.i
  %g.cycle.27246 = phi i64 [ %op6928.i, %ifend6671.i ], [ %g.cycle.17273, %ifend56.i ]
  %g.time_component_last.27245 = phi i64 [ %mmv104.i, %ifend6671.i ], [ %g.time_component_last.17272, %ifend56.i ]
  %__stv_2875.i.07244 = phi i32 [ %__stv_2875.i.1, %ifend6671.i ], [ %ld82.i, %ifend56.i ]
  %__stv_2867.i.07243 = phi i32 [ %__stv_2867.i.1, %ifend6671.i ], [ %ld76.i331, %ifend56.i ]
  %__stv_2671.i.07242 = phi i32 [ %ld6459.i, %ifend6671.i ], [ %ld70.i329, %ifend56.i ]
  %__stv_2663.i.07241 = phi i32 [ %__stv_2663.i.1, %ifend6671.i ], [ %ld65.i327, %ifend56.i ]
  %burst_target_cycle.i.07240 = phi i64 [ %burst_target_cycle.i.1, %ifend6671.i ], [ %mmv64.i, %ifend56.i ]
  %halt_run.i.17239 = phi i8 [ %halt_run.i.2, %ifend6671.i ], [ 0, %ifend56.i ]
  %op99.i = sub i64 %g.cycle.27246, %g.cycle.17273, !annotation !3
  %op101.i = mul i64 %op99.i, %nanos_per_cycle.i.07268, !annotation !3
  %op102.i = add i64 %op101.i, %last_time.i.1, !annotation !3
  %mmv104.i = call i64 @llvm.umax.i64(i64 %g.time_component_last.27245, i64 %op102.i), !annotation !3
  %q.i345 = udiv i64 %mmv104.i, 1000, !annotation !3
  %r.i348 = urem i64 %q.i345, 1000000, !annotation !3
  %r124.i = urem i64 %mmv104.i, 1000000000, !annotation !3
  %q133.i = udiv i64 %mmv104.i, 1000000, !annotation !3
  %r142.i = urem i64 %q133.i, 1000, !annotation !3
  %q151.i = udiv i64 %mmv104.i, 1000000000, !annotation !3
  %z194.i = zext i32 %__stv_2671.i.07242 to i64, !annotation !3
  %shr.i356 = lshr i64 %z194.i, 26, !annotation !3
  %m232.i362 = and i64 %shr.i356, 7, !annotation !3
  %shr239.i = lshr i64 %z194.i, 29, !annotation !3
  %417 = and i32 %__stv_2671.i.07242, -268435456, !annotation !3
  %op318.i6969 = icmp eq i32 %417, 268435456, !annotation !3
  %cnd.i385 = select i1 %op318.i6969, i64 %m232.i362, i64 8
  %cmp378.i = icmp eq i64 %cnd.i385, 4, !annotation !3
  %cmp384.i = icmp eq i64 %cnd.i385, 5, !annotation !3
  %cmp390.i = icmp eq i64 %cnd.i385, 6, !annotation !3
  %cmp396.i = icmp eq i64 %cnd.i385, 7, !annotation !3
  %418 = and i32 %__stv_2671.i.07242, -536870912, !annotation !3
  %op444.i6970 = icmp eq i32 %418, 536870912, !annotation !3
  %cnd482.i = select i1 %op444.i6970, i64 %m232.i362, i64 8
  %cmp490.i = icmp eq i64 %cnd482.i, 1, !annotation !3
  %cmp496.i = icmp eq i64 %cnd482.i, 2, !annotation !3
  %cmp502.i = icmp eq i64 %cnd482.i, 3, !annotation !3
  %cmp508.i = icmp eq i64 %cnd482.i, 4, !annotation !3
  %cmp514.i = icmp eq i64 %cnd482.i, 5, !annotation !3
  %cmp520.i = icmp eq i64 %cnd482.i, 6, !annotation !3
  %cmp526.i = icmp eq i64 %cnd482.i, 7, !annotation !3
  %419 = icmp slt i32 %__stv_2671.i.07242, -1140850688, !annotation !3
  %cnd612.i = select i1 %419, i64 %shr239.i, i64 8
  %cmp638.i = icmp eq i64 %cnd612.i, 4, !annotation !3
  %cmp644.i424 = icmp eq i64 %cnd612.i, 5, !annotation !3
  %cnd680.i = select i1 %419, i64 %m232.i362, i64 8
  %cmp682.i = icmp eq i64 %cnd680.i, 0, !annotation !3
  %cmp688.i = icmp eq i64 %cnd680.i, 1, !annotation !3
  %cmp700.i = icmp eq i64 %cnd680.i, 3, !annotation !3
  %cmp706.i = icmp eq i64 %cnd680.i, 4, !annotation !3
  %cmp712.i = icmp eq i64 %cnd680.i, 5, !annotation !3
  %op737.i6999 = and i1 %cmp644.i424, %cmp700.i, !annotation !3
  %op924.i6972 = and i1 %cmp638.i, %cmp712.i, !annotation !3
  %op936.i6973 = and i1 %cmp638.i, %cmp706.i, !annotation !3
  %op948.i6998 = and i1 %cmp638.i, %cmp700.i, !annotation !3
  %op960.i6996 = and i1 %cmp638.i, %cmp688.i, !annotation !3
  %op972.i7003 = or i1 %op960.i6996, %op924.i6972, !annotation !3
  %op984.i6997 = and i1 %cmp638.i, %cmp682.i, !annotation !3
  %op996.i7005 = or i1 %op984.i6997, %op936.i6973, !annotation !3
  %420 = or i1 %op948.i6998, %op972.i7003, !annotation !3
  %op1015.i7006 = or i1 %op996.i7005, %420, !annotation !3
  %cmp1033.i = icmp eq i64 %shr.i356, 31, !annotation !3
  %cmp1052.i.not = icmp eq i64 %shr.i356, 28, !annotation !3
  %421 = and i64 %z194.i, 4160749568, !annotation !3
  %op1106.i6974.not = icmp eq i64 %421, 134217728, !annotation !3
  %422 = and i64 %z194.i, 4227858432, !annotation !3
  %cmp1149.i.not.not = icmp eq i64 %422, 201326592, !annotation !3
  %vid1966.i282.0 = select i1 %cmp1149.i.not.not, i64 31, i64 0
  %cmp1171.i490 = icmp eq i64 %shr.i356, 1, !annotation !3
  %cmp1195.i = icmp eq i64 %shr.i356, 0, !annotation !3
  %423 = lshr i64 %z194.i, 19, !annotation !3
  %t1245.i = and i64 %423, 124
  %shr1250.i = lshr i64 %z194.i, 16, !annotation !3
  %t1254.i = and i64 %shr1250.i, 31
  %m1276.i499 = and i64 %shr1250.i, 7, !annotation !3
  %cnd1280.i = select i1 %cmp1171.i490, i64 %m1276.i499, i64 8
  %cmp1282.i = icmp eq i64 %cnd1280.i, 0, !annotation !3
  %cmp1288.i = icmp eq i64 %cnd1280.i, 1, !annotation !3
  %424 = select i1 %op444.i6970, i1 true, i1 %op1015.i7006
  %vid1966.i282.2 = select i1 %424, i64 %t1254.i, i64 %vid1966.i282.0
  %t1384.i = shl nuw nsw i64 %t1254.i, 2
  %shr1389.i = lshr i64 %z194.i, 11, !annotation !3
  %t1393.i = and i64 %shr1389.i, 31
  %vid1966.i282.3 = select i1 %cmp1052.i.not, i64 %t1393.i, i64 %vid1966.i282.2
  %shr1477.i = lshr i64 %z194.i, 6, !annotation !3
  %t1481.i = and i64 %shr1477.i, 31
  %shr1514.i = lshr i64 %t1481.i, 3, !annotation !3
  %m1523.i523 = shl i32 %__stv_2671.i.07242, 2, !annotation !3
  %425 = and i32 %m1523.i523, 268435452, !annotation !3
  %vid1427.i279.0 = select i1 %op1106.i6974.not, i32 %425, i32 0
  %426 = and i32 %__stv_2671.i.07242, 65535, !annotation !3
  %cmp1618.i = icmp samesign ult i32 %426, 32768, !annotation !3
  %masksel = select i1 %cmp1618.i, i32 0, i32 -65536
  %cnd1633.i.v = or disjoint i32 %masksel, %426
  %shl1851.i = shl i32 %__stv_2671.i.07242, 16
  %vid2314.i278.0 = select i1 %cmp526.i, i32 %shl1851.i, i32 0
  %427 = and i32 %__stv_2671.i.07242, 63
  %t1882.i562 = zext nneg i32 %427 to i64
  %m1893.i564 = and i64 %t1882.i562, 7, !annotation !3
  %shr1900.i = lshr i64 %t1882.i562, 3, !annotation !3
  %cnd1926.i = select i1 %cmp1195.i, i64 %shr1900.i, i64 8
  %cmp1928.i = icmp eq i64 %cnd1926.i, 0, !annotation !3
  %cmp1934.i = icmp eq i64 %cnd1926.i, 1, !annotation !3
  %cmp1940.i = icmp eq i64 %cnd1926.i, 2, !annotation !3
  %cmp1946.i = icmp eq i64 %cnd1926.i, 3, !annotation !3
  %cmp1952.i = icmp eq i64 %cnd1926.i, 4, !annotation !3
  %cmp1958.i = icmp eq i64 %cnd1926.i, 5, !annotation !3
  %cnd1994.i = select i1 %cmp1195.i, i64 %m1893.i564, i64 8
  %cmp1996.i = icmp eq i64 %cnd1994.i, 0, !annotation !3
  %cmp2002.i = icmp eq i64 %cnd1994.i, 1, !annotation !3
  %cmp2008.i = icmp eq i64 %cnd1994.i, 2, !annotation !3
  %cmp2014.i = icmp eq i64 %cnd1994.i, 3, !annotation !3
  %cmp2020.i = icmp eq i64 %cnd1994.i, 4, !annotation !3
  %cmp2026.i578 = icmp eq i64 %cnd1994.i, 5, !annotation !3
  %cmp2032.i = icmp eq i64 %cnd1994.i, 6, !annotation !3
  %cmp2038.i = icmp eq i64 %cnd1994.i, 7, !annotation !3
  %op2063.i6986 = and i1 %cmp2038.i, %cmp1928.i, !annotation !3
  %op2087.i6987 = and i1 %cmp2032.i, %cmp1928.i, !annotation !3
  %op2099.i6976 = and i1 %cmp2026.i578, %cmp1952.i, !annotation !3
  %z2107.i = zext i1 %cmp1934.i to i64, !annotation !3
  %428 = and i1 %cmp2026.i578, %cmp1934.i, !annotation !3
  br i1 %428, label %then2122.i, label %ifend2124.i, !annotation !3

exit89.i.loopexit:                                ; preds = %ifend6671.i
  %429 = icmp eq i8 %halt_run.i.2, 0
  br label %exit89.i

exit89.i:                                         ; preds = %exit89.i.loopexit, %ifend56.i
  %halt_run.i.1.lcssa = phi i1 [ true, %ifend56.i ], [ %429, %exit89.i.loopexit ]
  %__stv_2663.i.0.lcssa = phi i32 [ %ld65.i327, %ifend56.i ], [ %__stv_2663.i.1, %exit89.i.loopexit ]
  %__stv_2671.i.0.lcssa = phi i32 [ %ld70.i329, %ifend56.i ], [ %ld6459.i, %exit89.i.loopexit ]
  %__stv_2867.i.0.lcssa = phi i32 [ %ld76.i331, %ifend56.i ], [ %__stv_2867.i.1, %exit89.i.loopexit ]
  %__stv_2875.i.0.lcssa = phi i32 [ %ld82.i, %ifend56.i ], [ %__stv_2875.i.1, %exit89.i.loopexit ]
  %g.time_component_last.2.lcssa = phi i64 [ %g.time_component_last.17272, %ifend56.i ], [ %mmv104.i, %exit89.i.loopexit ]
  %g.cycle.2.lcssa = phi i64 [ %g.cycle.17273, %ifend56.i ], [ %op6928.i, %exit89.i.loopexit ]
  store i32 %__stv_2663.i.0.lcssa, ptr inttoptr (i64 1415659457127 to ptr), align 1
  store i32 %__stv_2671.i.0.lcssa, ptr inttoptr (i64 1415659457135 to ptr), align 1
  store i32 %__stv_2867.i.0.lcssa, ptr inttoptr (i64 1415659457331 to ptr), align 1
  store i32 %__stv_2875.i.0.lcssa, ptr inttoptr (i64 1415659457339 to ptr), align 1
  store i64 %g.cycle.2.lcssa, ptr inttoptr (i64 1415603814400 to ptr), align 1048576
  call void @llvm.lifetime.start.p0(ptr nonnull %ft.i1201)
  call void @GetSystemTimePreciseAsFileTime(ptr nonnull %ft.i1201)
  %ld.i1202 = load i64, ptr %ft.i1201, align 8
  %430 = mul i64 %ld.i1202, 100
  %op3.i1206 = add i64 %430, 6802270473709551616
  call void @llvm.lifetime.end.p0(ptr nonnull %ft.i1201)
  %op6956.i = sub i64 %op3.i1206, %last_time.i.1
  %bz6959.i = icmp eq i64 %burst_cycles.i.07267, 0
  %sb6960.i = call i64 @llvm.umax.i64(i64 %burst_cycles.i.07267, i64 1)
  %q6961.i = udiv i64 %op6956.i, %sb6960.i
  %qz6962.i = select i1 %bz6959.i, i64 0, i64 %q6961.i
  %cmp6966.i = icmp ugt i64 %op6956.i, 33000000
  br i1 %cmp6966.i, label %then6969.i, label %next6970.i

then2122.i:                                       ; preds = %body88.i
  store i16 11, ptr inttoptr (i64 1415669809152 to ptr), align 65536
  store i8 98, ptr inttoptr (i64 1415669809154 to ptr), align 2
  store i8 114, ptr inttoptr (i64 1415669809155 to ptr), align 1
  store i8 101, ptr inttoptr (i64 1415669809156 to ptr), align 4
  store i8 97, ptr inttoptr (i64 1415669809157 to ptr), align 1
  store i8 107, ptr inttoptr (i64 1415669809158 to ptr), align 2
  store i8 32, ptr inttoptr (i64 1415669809159 to ptr), align 1
  store i8 112, ptr inttoptr (i64 1415669809160 to ptr), align 8
  store i8 111, ptr inttoptr (i64 1415669809161 to ptr), align 1
  store i8 105, ptr inttoptr (i64 1415669809162 to ptr), align 2
  store i8 110, ptr inttoptr (i64 1415669809163 to ptr), align 1
  store i8 116, ptr inttoptr (i64 1415669809164 to ptr), align 4
  br label %ifend2124.i

ifend2124.i:                                      ; preds = %then2122.i, %body88.i
  %halt_run.i.2 = phi i8 [ %halt_run.i.17239, %body88.i ], [ 1, %then2122.i ]
  %burst_target_cycle.i.1 = phi i64 [ %burst_target_cycle.i.07240, %body88.i ], [ %g.cycle.27246, %then2122.i ]
  %op2145.i6990 = and i1 %cmp2020.i, %cmp1934.i, !annotation !3
  %op2145.i = zext i1 %op2145.i6990 to i64, !annotation !3
  %spec.select7075 = select i1 %op2145.i6990, i64 2, i64 %vid1966.i282.3
  %m2196.i = and i64 %shr1477.i, 7, !annotation !3
  %cnd2200.i = select i1 %op2145.i6990, i64 %m2196.i, i64 8
  %cmp2208.i.not = icmp eq i64 %cnd2200.i, 1, !annotation !3
  %cmp2220.i = icmp ne i64 %cnd2200.i, 3, !annotation !3
  %cmp2226.i = icmp ne i64 %cnd2200.i, 4, !annotation !3
  %ld2252.i = load i16, ptr inttoptr (i64 1415671975984 to ptr), align 16, !annotation !3
  %431 = and i16 %ld2252.i, 4095, !annotation !3
  %ld2261.i = load i16, ptr inttoptr (i64 1415671975986 to ptr), align 2
  %432 = and i16 %ld2261.i, 4095, !annotation !3
  %cmp2277.i.not = icmp eq i16 %431, %432, !annotation !3
  %brmerge = select i1 %cmp2277.i.not, i1 true, i1 %cmp2226.i
  br i1 %brmerge, label %next2298.i, label %then2297.i, !annotation !3

then2297.i:                                       ; preds = %ifend2124.i
  %z2270.i = zext nneg i16 %431 to i64, !annotation !3
  %pa.i1155 = add nuw nsw i64 %z2270.i, 1415671971888, !annotation !3
  %p2302.i = inttoptr i64 %pa.i1155 to ptr, !annotation !3
  %ld2303.i = load i16, ptr %p2302.i, align 1, !annotation !3
  %433 = lshr i16 %ld2303.i, 8, !annotation !3
  %t2331.i = zext nneg i16 %433 to i32
  %op2337.i = add nuw nsw i16 %431, 8
  store i16 %op2337.i, ptr inttoptr (i64 1415671975984 to ptr), align 16, !annotation !3
  %434 = shl i16 %ld2303.i, 8, !annotation !3
  %435 = and i16 %434, 256, !annotation !3
  %436 = or disjoint i16 %435, 1, !annotation !3
  %437 = shl nuw nsw i32 %t2331.i, 16
  br label %ifend2342.i, !annotation !3

next2298.i:                                       ; preds = %ifend2124.i
  %cmp2352.i = icmp ne i16 %431, %ld2261.i, !annotation !3
  %438 = zext i1 %cmp2352.i to i16, !annotation !3
  br label %ifend2342.i, !annotation !3

ifend2342.i:                                      ; preds = %next2298.i, %then2297.i
  %vid1058.i.0 = phi i16 [ %436, %then2297.i ], [ %438, %next2298.i ]
  %vid1062.i.0 = phi i32 [ %437, %then2297.i ], [ 0, %next2298.i ]
  %z2379.i = zext nneg i16 %vid1058.i.0 to i32
  %op2392.i = or disjoint i32 %vid1062.i.0, %z2379.i
  %vid1105.i273.0 = select i1 %cmp2226.i, i32 0, i32 %op2392.i
  %439 = and i64 %z194.i, 2048, !annotation !3
  %cmp2437.i.not = icmp eq i64 %439, 0, !annotation !3
  %vid1087.i272.0 = select i1 %cmp2437.i.not, i1 true, i1 %cmp2220.i
  %not.cmp2437.i.not = xor i1 %cmp2437.i.not, true
  %vid1091.i270.0 = select i1 %not.cmp2437.i.not, i1 true, i1 %cmp2220.i
  %m2536.i = and i64 %shr1389.i, 7, !annotation !3
  %cnd2540.i = select i1 %cmp2208.i.not, i64 %m2536.i, i64 8
  %cmp2542.i = icmp eq i64 %cnd2540.i, 0, !annotation !3
  %cmp2548.i = icmp eq i64 %cnd2540.i, 1, !annotation !3
  %cmp2554.i = icmp eq i64 %cnd2540.i, 2, !annotation !3
  %cmp2560.i = icmp eq i64 %cnd2540.i, 3, !annotation !3
  %t2602.i = trunc nuw nsw i64 %r124.i to i32, !annotation !3
  %vid1105.i273.1 = select i1 %cmp2560.i, i32 %t2602.i, i32 %vid1105.i273.0
  %t2617.i = trunc nuw nsw i64 %r.i348 to i32, !annotation !3
  %vid1105.i273.2 = select i1 %cmp2554.i, i32 %t2617.i, i32 %vid1105.i273.1
  %t2632.i = trunc nuw nsw i64 %r142.i to i32, !annotation !3
  %vid1105.i273.3 = select i1 %cmp2548.i, i32 %t2632.i, i32 %vid1105.i273.2
  %t2647.i = trunc i64 %q151.i to i32, !annotation !3
  %vid1105.i273.4 = select i1 %cmp2542.i, i32 %t2647.i, i32 %vid1105.i273.3
  %vid2314.i278.1 = select i1 %op2145.i6990, i32 %vid1105.i273.4, i32 %vid2314.i278.0
  %z2688.i = zext i1 %cmp2014.i to i64, !annotation !3
  %z2715.i = zext i1 %cmp1946.i to i64, !annotation !3
  %op2719.i = and i64 %z2688.i, %z2715.i, !annotation !3
  %z2739.i = zext i1 %cmp1940.i to i64, !annotation !3
  %op2743.i = and i64 %z2688.i, %z2739.i, !annotation !3
  %op2767.i = and i64 %z2688.i, %z2107.i, !annotation !3
  %z2784.i = zext i1 %cmp2008.i to i64, !annotation !3
  %op2791.i6985 = and i1 %cmp2008.i, %cmp1958.i, !annotation !3
  %op2803.i = and i64 %z2784.i, %z2715.i, !annotation !3
  %440 = and i1 %cmp2008.i, %cmp1940.i, !annotation !3
  %vid2314.i278.2 = select i1 %440, i32 %__stv_2875.i.07244, i32 %vid2314.i278.1
  %op2856.i = and i64 %z2784.i, %z2107.i, !annotation !3
  %z2873.i = zext i1 %cmp2002.i to i64, !annotation !3
  %op2880.i6988 = and i1 %cmp2002.i, %cmp1952.i, !annotation !3
  %op2892.i650 = and i64 %z2873.i, %z2715.i, !annotation !3
  %op2916.i = and i64 %z2873.i, %z2739.i, !annotation !3
  %441 = and i1 %cmp2002.i, %cmp1934.i, !annotation !3
  %op2995.i6992 = and i1 %cmp1996.i, %cmp1946.i, !annotation !3
  %op2995.i = zext i1 %op2995.i6992 to i64, !annotation !3
  %442 = or i64 %op2743.i, %op2995.i, !annotation !3
  %443 = or i64 %442, %op2719.i, !annotation !3
  %444 = or i64 %443, %op2803.i, !annotation !3
  %445 = or i64 %444, %op2892.i650, !annotation !3
  %op3006.i = or i64 %445, %op2916.i, !annotation !3
  %446 = and i1 %cmp1996.i, %cmp1940.i, !annotation !3
  %vid2314.i278.3 = select i1 %446, i32 %__stv_2867.i.07243, i32 %vid2314.i278.2
  %447 = icmp samesign ult i64 %cnd1994.i, 2
  %narrow7232 = and i1 %447, %cmp1934.i
  %op3114.i7233 = or i1 %op1106.i6974.not, %narrow7232, !annotation !3
  %op3114.i = zext i1 %op3114.i7233 to i64, !annotation !3
  %448 = or i64 %cnd1994.i, %cnd1926.i, !annotation !3
  %op3127.i6991 = icmp eq i64 %448, 0, !annotation !3
  %cmp3173.i.not6977 = icmp samesign ugt i32 %427, 31, !annotation !3
  %cmp3173.i.not = select i1 %cmp1033.i, i1 %cmp3173.i.not6977, i1 false, !annotation !3
  %cnd3187.i = select i1 %cmp3173.i.not, i64 %shr1514.i, i64 8
  %cmp3201.i = icmp eq i64 %cnd3187.i, 2, !annotation !3
  %cmp3207.i = icmp eq i64 %cnd3187.i, 3, !annotation !3
  %cmp3269.i6978 = icmp eq i64 %m2196.i, 2, !annotation !3
  %cmp3269.i = select i1 %cmp3173.i.not, i1 %cmp3269.i6978, i1 false, !annotation !3
  %449 = and i64 %cnd3187.i, 10, !annotation !3
  %450 = icmp eq i64 %449, 2, !annotation !3
  %op3319.i6994 = or i1 %cmp3269.i, %450, !annotation !3
  %cmp3379.i6979 = icmp eq i64 %m1893.i564, 2, !annotation !3
  %cmp3379.i = select i1 %cmp1052.i.not, i1 %cmp3379.i6979, i1 false, !annotation !3
  %shl3429.i = shl i32 %__stv_2663.i.07241, 2
  %op3461.i = add i32 %shl3429.i, 4
  %shl1640.i6980 = add i32 %cnd1633.i.v, %__stv_2663.i.07241
  %op3521.i = shl i32 %shl1640.i6980, 2
  %451 = select i1 %op318.i6969, i1 true, i1 %cmp1171.i490
  %vid1427.i279.2 = select i1 %451, i32 %op3521.i, i32 %vid1427.i279.0
  %452 = or i1 %cmp1149.i.not.not, %441
  %vid2314.i278.5 = select i1 %452, i32 %op3461.i, i32 %vid2314.i278.3
  %pa3680.i = or disjoint i64 %t1245.i, 1419327637504, !annotation !3
  %p3681.i = inttoptr i64 %pa3680.i to ptr, !annotation !3
  %ld3682.i = load i32, ptr %p3681.i, align 4, !annotation !3
  %z3737.i = zext i32 %ld3682.i to i64, !annotation !3
  %453 = call i32 @llvm.umin.i32(i32 %ld3682.i, i32 7)
  %454 = shl nuw nsw i32 %453, 3
  %455 = zext nneg i32 %454 to i64
  %456 = add nuw nsw i64 %455, 1415659457143, !annotation !3
  %vid1341.i243.0 = select i1 %cmp2437.i.not, i64 %456, i64 1415659457143
  %neg.i724 = sub i32 0, %ld3682.i
  %shr3852.i = lshr i64 %z3737.i, 31, !annotation !3
  %cmp3864.i = icmp eq i64 %shr3852.i, 0, !annotation !3
  %t3880.i = select i1 %cmp3864.i, i32 %ld3682.i, i32 %neg.i724, !annotation !3
  %op3896.i = or disjoint i64 %z3737.i, -4294967296, !annotation !3
  %cnd3922.i = select i1 %cmp3864.i, i64 %z3737.i, i64 %op3896.i
  %cmp3927.i.not = icmp eq i64 %op2743.i, 0, !annotation !3
  %spec.select7076 = select i1 %cmp3927.i.not, i32 0, i32 %ld3682.i
  %cmp3944.i.not = icmp eq i64 %op2916.i, 0, !annotation !3
  %vid1878.i240.0 = select i1 %cmp3944.i.not, i32 0, i32 %ld3682.i
  %vid1427.i279.3 = select i1 %narrow7232, i32 %ld3682.i, i32 %vid1427.i279.2
  %457 = lshr i32 %vid1427.i279.3, 2, !annotation !3
  %458 = and i32 %ld3682.i, 31
  %ld3682.i.lobit = lshr i32 %ld3682.i, 31, !annotation !3
  %459 = xor i32 %ld3682.i.lobit, 1
  %t4023.i = zext nneg i32 %459 to i64
  %vid2164.i283.1 = select i1 %cmp1288.i, i64 %t4023.i, i64 %op3114.i
  %t4056.i = zext nneg i32 %ld3682.i.lobit to i64
  %vid2164.i283.2 = select i1 %cmp1282.i, i64 %t4056.i, i64 %vid2164.i283.1
  %cmp4068.i = icmp eq i32 %ld3682.i, 0, !annotation !3
  %460 = zext i1 %cmp4068.i to i32, !annotation !3
  %op4093.i6981 = or i32 %ld3682.i.lobit, %460, !annotation !3
  %461 = xor i32 %op4093.i6981, 1
  %t4105.i = zext nneg i32 %461 to i64
  %vid2164.i283.3 = select i1 %cmp396.i, i64 %t4105.i, i64 %vid2164.i283.2
  %t4138.i = zext nneg i32 %op4093.i6981 to i64
  %vid2164.i283.4 = select i1 %cmp390.i, i64 %t4138.i, i64 %vid2164.i283.3
  %op4167.i = add i32 %ld3682.i, %cnd1633.i.v
  %462 = and i32 %op4167.i, 67108863, !annotation !3
  %463 = zext nneg i32 %462 to i64, !annotation !3
  %464 = add nuw nsw i64 %463, 1415191726080, !annotation !3
  %vid1514.i236.0 = select i1 %419, i64 %464, i64 1415191726080
  %op4241.i = xor i32 %ld3682.i, %426
  %vid2314.i278.6 = select i1 %cmp520.i, i32 %op4241.i, i32 %vid2314.i278.5
  %op4272.i = or i32 %ld3682.i, %426
  %vid2314.i278.7 = select i1 %cmp514.i, i32 %op4272.i, i32 %vid2314.i278.6
  %op4303.i6982 = and i32 %ld3682.i, %426, !annotation !3
  %vid2314.i278.8 = select i1 %cmp508.i, i32 %op4303.i6982, i32 %vid2314.i278.7
  %cmp4333.i = icmp ult i32 %ld3682.i, %cnd1633.i.v, !annotation !3
  %t4354.i = zext i1 %cmp4333.i to i32, !annotation !3
  %vid2314.i278.9 = select i1 %cmp502.i, i32 %t4354.i, i32 %vid2314.i278.8
  %cmp4370.i = icmp slt i32 %ld3682.i, %cnd1633.i.v, !annotation !3
  %t4391.i = zext i1 %cmp4370.i to i32, !annotation !3
  %vid2314.i278.10 = select i1 %cmp496.i, i32 %t4391.i, i32 %vid2314.i278.9
  %vid2314.i278.11 = select i1 %cmp490.i, i32 %op4167.i, i32 %vid2314.i278.10
  %pa4453.i = or disjoint i64 %t1384.i, 1419327637504
  %p4454.i = inttoptr i64 %pa4453.i to ptr, !annotation !3
  %ld4455.i = load i32, ptr %p4454.i, align 4, !annotation !3
  %z4510.i = zext i32 %ld4455.i to i64, !annotation !3
  br i1 %vid1087.i272.0, label %ifend4580.i, label %then4565.i, !annotation !3

then4565.i:                                       ; preds = %ifend2342.i
  %465 = or disjoint i64 %455, 1415659456967, !annotation !3
  %p4575.i = inttoptr i64 %465 to ptr, !annotation !3
  store i64 %z4510.i, ptr %p4575.i, align 1, !annotation !3
  br label %ifend4580.i, !annotation !3

ifend4580.i:                                      ; preds = %ifend2342.i, %then4565.i
  br i1 %vid1091.i270.0, label %ifend4646.i, label %then4631.i, !annotation !3

then4631.i:                                       ; preds = %ifend4580.i
  %p4641.i1075 = inttoptr i64 %vid1341.i243.0 to ptr, !annotation !3
  store i64 %z4510.i, ptr %p4641.i1075, align 1, !annotation !3
  br label %ifend4646.i, !annotation !3

ifend4646.i:                                      ; preds = %ifend4580.i, %then4631.i
  %shr4663.i = lshr i64 %z4510.i, 31, !annotation !3
  %cmp4696.i = icmp eq i64 %shr4663.i, 0, !annotation !3
  %cmp4782.i.not = icmp eq i64 %op2803.i, 0, !annotation !3
  br i1 %cmp4782.i.not, label %ifend4876.i, label %then4867.i, !annotation !3

then4867.i:                                       ; preds = %ifend4646.i
  %cmp4761.i = icmp eq i64 %shr3852.i, %shr4663.i, !annotation !3
  %neg4684.i = sub i32 0, %ld4455.i
  %t4712.i = select i1 %cmp4696.i, i32 %ld4455.i, i32 %neg4684.i, !annotation !3
  %narrow6983 = call i32 @llvm.umax.i32(i32 %t4712.i, i32 1), !annotation !3
  %bz4733.i = icmp eq i32 %t4712.i, 0, !annotation !3
  %r4735.i = urem i32 %t3880.i, %narrow6983
  %t4738.i = select i1 %bz4733.i, i32 %t3880.i, i32 %r4735.i, !annotation !3
  %neg4749.i = sub i32 0, %t4738.i
  %cnd4775.i.v = select i1 %cmp4761.i, i32 %t4738.i, i32 %neg4749.i
  %466 = udiv i32 %t3880.i, %narrow6983, !annotation !3
  %narrow6984 = select i1 %bz4733.i, i32 0, i32 %466, !annotation !3
  %neg4831.i = sub i32 0, %narrow6984
  %cnd4857.i.v = select i1 %cmp4761.i, i32 %narrow6984, i32 %neg4831.i
  br label %ifend4876.i, !annotation !3

ifend4876.i:                                      ; preds = %ifend4646.i, %then4867.i
  %vid1878.i240.17178 = phi i32 [ %cnd4775.i.v, %then4867.i ], [ %vid1878.i240.0, %ifend4646.i ]
  %vid1908.i241.1 = phi i32 [ %cnd4857.i.v, %then4867.i ], [ %spec.select7076, %ifend4646.i ]
  %op4892.i = or disjoint i64 %z4510.i, -4294967296, !annotation !3
  %cnd4918.i = select i1 %cmp4696.i, i64 %z4510.i, i64 %op4892.i
  %op4921.i = mul i64 %cnd4918.i, %cnd3922.i, !annotation !3
  %t4925.i = trunc i64 %op4921.i to i32, !annotation !3
  %shr4927.i = lshr i64 %op4921.i, 32, !annotation !3
  %t4932.i = trunc nuw i64 %shr4927.i to i32, !annotation !3
  %vid1878.i240.2 = select i1 %op2995.i6992, i32 %t4932.i, i32 %vid1878.i240.17178
  %vid1908.i241.2 = select i1 %op2995.i6992, i32 %t4925.i, i32 %vid1908.i241.1
  %467 = and i1 %cmp2014.i, %cmp1958.i, !annotation !3
  %cmp4975.i = icmp ult i32 %ld3682.i, %ld4455.i, !annotation !3
  %t4996.i1071 = zext i1 %cmp4975.i to i32, !annotation !3
  %vid2314.i278.12 = select i1 %467, i32 %t4996.i1071, i32 %vid2314.i278.11
  %sa5011.i = sext i32 %ld4455.i to i64, !annotation !3
  %cmp5012.i = icmp slt i32 %ld3682.i, %ld4455.i, !annotation !3
  %t5033.i = zext i1 %cmp5012.i to i32, !annotation !3
  %vid2314.i278.13 = select i1 %op2791.i6985, i32 %t5033.i, i32 %vid2314.i278.12
  %468 = and i1 %cmp2014.i, %cmp1952.i, !annotation !3
  %op5065.i.narrow = sub i32 %ld3682.i, %ld4455.i, !annotation !3
  %vid2314.i278.14 = select i1 %468, i32 %op5065.i.narrow, i32 %vid2314.i278.13
  %op5106.i = or i32 %ld4455.i, %ld3682.i
  %469 = and i1 %cmp2038.i, %cmp1952.i, !annotation !3
  %t5112.i = xor i32 %op5106.i, -1, !annotation !3
  %vid2314.i278.15 = select i1 %469, i32 %t5112.i, i32 %vid2314.i278.14
  %470 = and i1 %cmp2032.i, %cmp1952.i, !annotation !3
  %op5138.i = xor i32 %ld4455.i, %ld3682.i
  %vid2314.i278.16 = select i1 %470, i32 %op5138.i, i32 %vid2314.i278.15
  %vid2314.i278.17 = select i1 %op2099.i6976, i32 %op5106.i, i32 %vid2314.i278.16
  %471 = and i1 %cmp2020.i, %cmp1952.i, !annotation !3
  %op5198.i = and i32 %ld4455.i, %ld3682.i
  %vid2314.i278.18 = select i1 %471, i32 %op5198.i, i32 %vid2314.i278.17
  %bz5240.i = icmp eq i32 %ld4455.i, 0, !annotation !3
  %cmp5256.i.not = icmp eq i64 %op2719.i, 0, !annotation !3
  br i1 %cmp5256.i.not, label %ifend5317.i, label %then5308.i, !annotation !3

then5308.i:                                       ; preds = %ifend4876.i
  %r5242.i.rhs.trunc = call i32 @llvm.umax.i32(i32 %ld4455.i, i32 1)
  %r5242.i7207 = urem i32 %ld3682.i, %r5242.i.rhs.trunc
  %t5245.i = select i1 %bz5240.i, i32 %ld3682.i, i32 %r5242.i7207, !annotation !3
  %q5291.i7208 = udiv i32 %ld3682.i, %r5242.i.rhs.trunc
  %t5294.i = select i1 %bz5240.i, i32 0, i32 %q5291.i7208, !annotation !3
  br label %ifend5317.i, !annotation !3

ifend5317.i:                                      ; preds = %ifend4876.i, %then5308.i
  %vid1878.i240.37180 = phi i32 [ %t5245.i, %then5308.i ], [ %vid1878.i240.2, %ifend4876.i ]
  %vid1908.i241.3 = phi i32 [ %t5294.i, %then5308.i ], [ %vid1908.i241.2, %ifend4876.i ]
  %op5326.i = mul nuw i64 %z4510.i, %z3737.i, !annotation !3
  %t5330.i = trunc i64 %op5326.i to i32, !annotation !3
  %cmp5342.i.not = icmp eq i64 %op2892.i650, 0, !annotation !3
  %shr5332.i = lshr i64 %op5326.i, 32, !annotation !3
  %t5337.i = trunc nuw i64 %shr5332.i to i32, !annotation !3
  %vid1878.i240.4 = select i1 %cmp5342.i.not, i32 %vid1878.i240.37180, i32 %t5337.i
  %cmp5359.i = icmp eq i64 %op3006.i, 1, !annotation !3
  %__stv_2867.i.1 = select i1 %cmp5359.i, i32 %vid1878.i240.4, i32 %__stv_2867.i.07243
  %vid1908.i241.4 = select i1 %cmp5342.i.not, i32 %vid1908.i241.3, i32 %t5330.i
  %__stv_2875.i.1 = select i1 %cmp5359.i, i32 %vid1908.i241.4, i32 %__stv_2875.i.07244
  %op5427.i = add i32 %ld4455.i, %ld3682.i
  %vid2314.i278.19 = select i1 %op2880.i6988, i32 %op5427.i, i32 %vid2314.i278.18
  %472 = xor i64 %op2767.i, -1
  %t5498.i = select i1 %bz5240.i, i64 1, i64 %472
  %op5507.i = and i64 %t5498.i, %op2767.i, !annotation !3
  %473 = xor i64 %op2856.i, -1
  %t5548.i = select i1 %bz5240.i, i64 %473, i64 1
  %op5557.i = and i64 %t5548.i, %op2856.i, !annotation !3
  %op5569.i = or i64 %op5557.i, %op5507.i, !annotation !3
  %t5575.i = xor i64 %op5569.i, 1
  %cmp5599.i.not.not6989 = icmp samesign ugt i64 %t5575.i, %op2145.i, !annotation !3
  %cmp5599.i.not.not = select i1 %cmp1195.i, i1 %cmp5599.i.not.not6989, i1 false, !annotation !3
  %474 = select i1 %cmp5599.i.not.not, i1 true, i1 %op3319.i6994
  %vid1966.i282.6 = select i1 %474, i64 %t1393.i, i64 %spec.select7075
  %475 = shl nuw nsw i64 %vid1966.i282.6, 2
  %t5621.i = and i64 %475, 1020
  %476 = select i1 %bz5240.i, i64 %op2856.i, i64 %op2767.i
  %477 = icmp eq i64 %476, 0
  %vid2314.i278.21 = select i1 %477, i32 %vid2314.i278.19, i32 %ld3682.i
  %asr.i890 = ashr i32 %ld4455.i, %458
  %vid2314.i278.22 = select i1 %op2063.i6986, i32 %asr.i890, i32 %vid2314.i278.21
  br i1 %op2087.i6987, label %then5732.i, label %ifend5741.i, !annotation !3

then5732.i:                                       ; preds = %ifend5317.i
  %478 = and i64 %z194.i, 64, !annotation !3
  %cmp5708.i = icmp eq i64 %478, 0, !annotation !3
  %shr5681.i = lshr i32 %ld4455.i, %458
  %amti.i894 = and i32 %neg.i724, 31
  %rl.i896 = shl i32 %ld4455.i, %amti.i894
  %z5718.i902 = select i1 %cmp5708.i, i32 0, i32 %rl.i896
  %cnd5722.i = or i32 %z5718.i902, %shr5681.i
  br label %ifend5741.i, !annotation !3

ifend5741.i:                                      ; preds = %ifend5317.i, %then5732.i
  %vid2314.i278.23 = phi i32 [ %cnd5722.i, %then5732.i ], [ %vid2314.i278.22, %ifend5317.i ]
  %479 = and i1 %cmp2020.i, %cmp1928.i, !annotation !3
  %shl5752.i = shl i32 %ld4455.i, %458
  %spec.select7078 = select i1 %479, i32 %shl5752.i, i32 %vid2314.i278.23
  %480 = and i1 %cmp2014.i, %cmp1928.i, !annotation !3
  %asr5788.i = ashr i64 %sa5011.i, %t1481.i, !annotation !3
  %t5792.i = trunc nsw i64 %asr5788.i to i32, !annotation !3
  %vid2314.i278.25 = select i1 %480, i32 %t5792.i, i32 %spec.select7078
  %481 = and i1 %cmp2008.i, %cmp1928.i, !annotation !3
  br i1 %481, label %then5876.i, label %ifend5885.i, !annotation !3

then5876.i:                                       ; preds = %ifend5741.i
  %rr5823.i = lshr i64 %z4510.i, %t1481.i, !annotation !3
  %482 = and i64 %z194.i, 2097152, !annotation !3
  %cmp5852.i = icmp eq i64 %482, 0, !annotation !3
  %amtc5821.i = sub nsw i64 0, %shr1477.i, !annotation !3
  %amti5822.i = and i64 %amtc5821.i, 31, !annotation !3
  %rl5824.i = shl nuw nsw i64 %z4510.i, %amti5822.i, !annotation !3
  %z5862.i = select i1 %cmp5852.i, i64 0, i64 %rl5824.i
  %cnd5866.i = or i64 %z5862.i, %rr5823.i
  %t5868.i = trunc i64 %cnd5866.i to i32, !annotation !3
  br label %ifend5885.i, !annotation !3

ifend5885.i:                                      ; preds = %ifend5741.i, %then5876.i
  %vid2314.i278.26 = phi i32 [ %t5868.i, %then5876.i ], [ %vid2314.i278.25, %ifend5741.i ]
  %shl5896.i = shl nuw nsw i64 %z4510.i, %t1481.i, !annotation !3
  %t5900.i = trunc i64 %shl5896.i to i32, !annotation !3
  %vid2314.i278.27 = select i1 %op3127.i6991, i32 %t5900.i, i32 %vid2314.i278.26
  %483 = and i32 %ld4455.i, 65535, !annotation !3
  %cmp5964.i = icmp samesign ult i32 %483, 32768, !annotation !3
  %masksel6993 = select i1 %cmp5964.i, i32 0, i32 -65536, !annotation !3
  %t5981.i = or disjoint i32 %masksel6993, %483, !annotation !3
  %vid2314.i278.28 = select i1 %cmp3207.i, i32 %t5981.i, i32 %vid2314.i278.27
  %484 = and i32 %ld4455.i, 255, !annotation !3
  %cmp6039.i933 = icmp samesign ult i32 %484, 128, !annotation !3
  %masksel6995 = select i1 %cmp6039.i933, i32 0, i32 -256, !annotation !3
  %t6056.i = or disjoint i32 %masksel6995, %484, !annotation !3
  %vid2314.i278.29 = select i1 %cmp3201.i, i32 %t6056.i, i32 %vid2314.i278.28
  br i1 %cmp3269.i, label %then6161.i, label %ifend6170.i, !annotation !3

then6161.i:                                       ; preds = %ifend5885.i
  %trunc = trunc i32 %ld4455.i to i16
  %rev = call i16 @llvm.bswap.i16(i16 %trunc)
  %485 = lshr i32 %ld4455.i, 8
  %shl6134.i = and i32 %485, 16711680
  %op6127.i = zext i16 %rev to i32
  %486 = shl i32 %ld4455.i, 8
  %shl6145.i = and i32 %486, -16777216
  %op6138.i = or disjoint i32 %shl6145.i, %shl6134.i
  %op6149.i = or disjoint i32 %op6138.i, %op6127.i
  br label %ifend6170.i, !annotation !3

ifend6170.i:                                      ; preds = %ifend5885.i, %then6161.i
  %vid2314.i278.30 = phi i32 [ %op6149.i, %then6161.i ], [ %vid2314.i278.29, %ifend5885.i ]
  %spec.select7079 = select i1 %cmp3379.i, i32 %t5330.i, i32 %vid2314.i278.30
  %cmp6221.i = icmp eq i32 %ld3682.i, %ld4455.i, !annotation !3
  %487 = xor i1 %cmp6221.i, true, !annotation !3
  %cmp6273.i73287329 = icmp eq i64 %vid2164.i283.4, 1, !annotation !3
  %cmp6273.i7328 = select i1 %cmp384.i, i1 %487, i1 %cmp6273.i73287329, !annotation !3
  %cmp6273.i = select i1 %cmp378.i, i1 %cmp6221.i, i1 %cmp6273.i7328, !annotation !3
  %488 = add i32 %__stv_2663.i.07241, 1, !annotation !3
  %__stv_2663.i.1 = select i1 %cmp6273.i, i32 %457, i32 %488
  %489 = and i1 %cmp644.i424, %cmp688.i, !annotation !3
  %vid2196.i207.0 = select i1 %489, i32 %483, i32 0
  %490 = and i1 %cmp644.i424, %cmp682.i, !annotation !3
  %vid2196.i207.1 = select i1 %490, i32 %484, i32 %vid2196.i207.0
  %vid2196.i207.2 = select i1 %op737.i6999, i32 %ld4455.i, i32 %vid2196.i207.1
  br i1 %op737.i6999, label %then6384.i, label %ifend6403.i, !annotation !3

then6384.i:                                       ; preds = %ifend6170.i
  %p6393.i = inttoptr i64 %vid1514.i236.0 to ptr, !annotation !3
  store i32 %ld4455.i, ptr %p6393.i, align 1, !annotation !3
  store i32 0, ptr inttoptr (i64 1415258834944 to ptr), align 2048, !annotation !3
  br label %ifend6403.i, !annotation !3

ifend6403.i:                                      ; preds = %ifend6170.i, %then6384.i
  br i1 %489, label %then6410.i, label %ifend6427.i, !annotation !3

then6410.i:                                       ; preds = %ifend6403.i
  %p6419.i = inttoptr i64 %vid1514.i236.0 to ptr, !annotation !3
  %t6425.i = trunc i32 %vid2196.i207.2 to i16, !annotation !3
  store i16 %t6425.i, ptr %p6419.i, align 1, !annotation !3
  store i16 0, ptr inttoptr (i64 1415258834944 to ptr), align 2048, !annotation !3
  br label %ifend6427.i, !annotation !3

ifend6427.i:                                      ; preds = %ifend6403.i, %then6410.i
  %p6443.i = inttoptr i64 %vid1514.i236.0 to ptr
  br i1 %490, label %then6434.i, label %ifend6506.i, !annotation !3

then6434.i:                                       ; preds = %ifend6427.i
  %t6449.i1021 = trunc i32 %vid2196.i207.2 to i8, !annotation !3
  store i8 %t6449.i1021, ptr %p6443.i, align 1, !annotation !3
  br label %ifend6506.i, !annotation !3

ifend6506.i:                                      ; preds = %ifend6427.i, %then6434.i
  %491 = and i32 %shl3429.i, 67108860, !annotation !3
  %op6455.i = zext nneg i32 %491 to i64, !annotation !3
  %pa6457.i = add nuw nsw i64 %op6455.i, 1415191726080, !annotation !3
  %p6458.i = inttoptr i64 %pa6457.i to ptr, !annotation !3
  %ld6459.i = load i32, ptr %p6458.i, align 4, !annotation !3
  br i1 %op948.i6998, label %then6541.i, label %ifend6569.i, !annotation !3

then6541.i:                                       ; preds = %ifend6506.i
  %ld6522.i = load i32, ptr %p6443.i, align 1, !annotation !3
  br label %ifend6569.i, !annotation !3

ifend6569.i:                                      ; preds = %ifend6506.i, %then6541.i
  %vid2238.i204.0 = phi i32 [ %ld6522.i, %then6541.i ], [ 0, %ifend6506.i ]
  br i1 %op972.i7003, label %then6590.i, label %ifend6620.i, !annotation !3

then6590.i:                                       ; preds = %ifend6569.i
  %ld6578.i = load i16, ptr %p6443.i, align 1, !annotation !3
  %492 = zext i16 %ld6578.i to i32, !annotation !3
  %op6601.i7000 = or i32 %vid2238.i204.0, %492, !annotation !3
  br label %ifend6620.i, !annotation !3

ifend6620.i:                                      ; preds = %ifend6569.i, %then6590.i
  %vid2238.i204.1 = phi i32 [ %op6601.i7000, %then6590.i ], [ %vid2238.i204.0, %ifend6569.i ]
  br i1 %op996.i7005, label %then6641.i, label %ifend6671.i, !annotation !3

then6641.i:                                       ; preds = %ifend6620.i
  %ld6629.i975 = load i8, ptr %p6443.i, align 1, !annotation !3
  %493 = zext i8 %ld6629.i975 to i32, !annotation !3
  %op6652.i7001 = or i32 %vid2238.i204.1, %493, !annotation !3
  br label %ifend6671.i, !annotation !3

ifend6671.i:                                      ; preds = %ifend6620.i, %then6641.i
  %vid2238.i204.2 = phi i32 [ %op6652.i7001, %then6641.i ], [ %vid2238.i204.1, %ifend6620.i ]
  %494 = and i32 %vid2238.i204.2, 65535, !annotation !3
  %cmp6718.i = icmp samesign ult i32 %494, 32768, !annotation !3
  %masksel7002 = select i1 %cmp6718.i, i32 0, i32 -65536, !annotation !3
  %t6735.i = or disjoint i32 %masksel7002, %494, !annotation !3
  %vid2314.i278.32 = select i1 %op960.i6996, i32 %t6735.i, i32 %spec.select7079
  %495 = and i32 %vid2238.i204.2, 255, !annotation !3
  %cmp6793.i = icmp samesign ult i32 %495, 128, !annotation !3
  %masksel7004 = select i1 %cmp6793.i, i32 0, i32 -256, !annotation !3
  %t6810.i = or disjoint i32 %masksel7004, %495, !annotation !3
  %vid2314.i278.33 = select i1 %op984.i6997, i32 %t6810.i, i32 %vid2314.i278.32
  %vid2314.i278.34 = select i1 %op924.i6972, i32 %494, i32 %vid2314.i278.33
  %vid2314.i278.35 = select i1 %op936.i6973, i32 %495, i32 %vid2314.i278.34
  %vid2314.i278.36 = select i1 %op948.i6998, i32 %vid2238.i204.2, i32 %vid2314.i278.35
  %pa6915.i = or disjoint i64 %t5621.i, 1419327637504, !annotation !3
  %p6916.i = inttoptr i64 %pa6915.i to ptr, !annotation !3
  store i32 %vid2314.i278.36, ptr %p6916.i, align 4, !annotation !3
  store i32 0, ptr inttoptr (i64 1419327637760 to ptr), align 256, !annotation !3
  %op6928.i = add nsw i64 %g.cycle.27246, 1, !annotation !3
  %cmp92.i = icmp slt i64 %op6928.i, %burst_target_cycle.i.1, !annotation !3
  br i1 %cmp92.i, label %body88.i, label %exit89.i.loopexit, !annotation !3

then6969.i:                                       ; preds = %exit89.i
  %op6972.i = add i64 %burst_cycles.i.07267, -1
  %mmv6974.i = call i64 @llvm.smax.i64(i64 %op6972.i, i64 1)
  br label %ifend6975.i

next6970.i:                                       ; preds = %exit89.i
  %op6977.i = add i64 %burst_cycles.i.07267, 1
  br label %ifend6975.i

ifend6975.i:                                      ; preds = %next6970.i, %then6969.i
  %burst_cycles.i.1 = phi i64 [ %mmv6974.i, %then6969.i ], [ %op6977.i, %next6970.i ]
  %q.i1225.pn.in7254 = sub i64 %op3.i1206, %original_start_time.i.1
  %q.i1225.pn7255 = udiv i64 %q.i1225.pn.in7254, 1000000
  %q6.i1229.pn.in7256 = mul i64 %q.i1225.pn7255, %speed.i.1
  %q6.i1229.pn7257 = udiv i64 %q6.i1229.pn.in7256, 1000000
  %run_target_cycle.i.07258 = add i64 %q6.i1229.pn7257, %orig_start_cycle.i.1
  %cmp6985.i7259 = icmp sgt i64 %g.cycle.2.lcssa, %run_target_cycle.i.07258
  br i1 %cmp6985.i7259, label %rhs6988.i.preheader, label %loop.i319.loopexit

rhs6988.i.preheader:                              ; preds = %ifend6975.i
  %invariant.op = sub i64 6802270473709551616, %original_start_time.i.1
  br label %rhs6988.i

body6981.i:                                       ; preds = %rhs6988.i
  call void @Sleep(i32 1)
  store i32 -1, ptr inttoptr (i64 1415659454720 to ptr), align 256
  store i32 -1, ptr inttoptr (i64 1415659454724 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 1415659454728 to ptr), align 8
  store i32 -1, ptr inttoptr (i64 1415659454732 to ptr), align 4
  store i16 -1, ptr inttoptr (i64 1415659454736 to ptr), align 16
  store i16 -1, ptr inttoptr (i64 1415659454738 to ptr), align 2
  store i24 -1, ptr inttoptr (i64 1415659454740 to ptr), align 4
  store i24 -1, ptr inttoptr (i64 1415659454744 to ptr), align 8
  store i16 -1, ptr inttoptr (i64 1415659454748 to ptr), align 4
  store i16 -1, ptr inttoptr (i64 1415659454750 to ptr), align 2
  store i16 -1, ptr inttoptr (i64 1415659454752 to ptr), align 32
  store i16 -1, ptr inttoptr (i64 1415659454754 to ptr), align 2
  store i16 -1, ptr inttoptr (i64 1415659454756 to ptr), align 4
  store i16 -1, ptr inttoptr (i64 1415659454758 to ptr), align 2
  store i24 -1, ptr inttoptr (i64 1415659454760 to ptr), align 8
  store i24 -1, ptr inttoptr (i64 1415659454764 to ptr), align 4
  store i16 -1, ptr inttoptr (i64 1415659454768 to ptr), align 16
  store i16 -1, ptr inttoptr (i64 1415659454770 to ptr), align 2
  store i16 -1, ptr inttoptr (i64 1415659454772 to ptr), align 4
  store i16 -1, ptr inttoptr (i64 1415659454774 to ptr), align 2
  store i64 1000000, ptr inttoptr (i64 1415659454776 to ptr), align 8
  store i64 1000000, ptr inttoptr (i64 1415659454784 to ptr), align 64
  store i64 1000, ptr inttoptr (i64 1415659454792 to ptr), align 8
  store i64 1000, ptr inttoptr (i64 1415659454800 to ptr), align 16
  store i64 1000000000, ptr inttoptr (i64 1415659454808 to ptr), align 8
  store i64 1000000000, ptr inttoptr (i64 1415659454816 to ptr), align 32
  store i64 1000, ptr inttoptr (i64 1415659454824 to ptr), align 8
  store i64 1000, ptr inttoptr (i64 1415659454832 to ptr), align 16
  store i64 1000000, ptr inttoptr (i64 1415659454840 to ptr), align 8
  store i64 1000000, ptr inttoptr (i64 1415659454848 to ptr), align 128
  store i64 1000000000, ptr inttoptr (i64 1415659454856 to ptr), align 8
  store i64 1000000000, ptr inttoptr (i64 1415659454864 to ptr), align 16
  store i64 %g.time_component_last.2.lcssa, ptr inttoptr (i64 1415659454872 to ptr), align 8
  store i64 %g.time_component_last.2.lcssa, ptr inttoptr (i64 1415659454880 to ptr), align 32
  %ld37.i.i = load i64, ptr inttoptr (i64 1415659454872 to ptr), align 8
  %ld39.i.i = load i64, ptr inttoptr (i64 1415659454824 to ptr), align 8
  %bz.i.i = icmp eq i64 %ld39.i.i, 0
  %sb.i.i = call i64 @llvm.umax.i64(i64 %ld39.i.i, i64 1)
  %q.i.i = udiv i64 %ld37.i.i, %sb.i.i
  %qz.i.i = select i1 %bz.i.i, i64 0, i64 %q.i.i
  store i64 %qz.i.i, ptr inttoptr (i64 1415659454888 to ptr), align 8
  store i64 %qz.i.i, ptr inttoptr (i64 1415659454896 to ptr), align 16
  %ld48.i.i = load i64, ptr inttoptr (i64 1415659454888 to ptr), align 8
  %ld50.i.i = load i64, ptr inttoptr (i64 1415659454776 to ptr), align 8
  %bz53.i.i = icmp eq i64 %ld50.i.i, 0
  %sb54.i.i = call i64 @llvm.umax.i64(i64 %ld50.i.i, i64 1)
  %r.i.i = urem i64 %ld48.i.i, %sb54.i.i
  %rz.i.i = select i1 %bz53.i.i, i64 %ld48.i.i, i64 %r.i.i
  store i64 %rz.i.i, ptr inttoptr (i64 1415659454904 to ptr), align 8
  store i64 %rz.i.i, ptr inttoptr (i64 1415659454912 to ptr), align 64
  %ld61.i.i = load i64, ptr inttoptr (i64 1415659454872 to ptr), align 8
  %ld63.i.i = load i64, ptr inttoptr (i64 1415659454808 to ptr), align 8
  %bz66.i.i = icmp eq i64 %ld63.i.i, 0
  %sb67.i.i = call i64 @llvm.umax.i64(i64 %ld63.i.i, i64 1)
  %r68.i.i = urem i64 %ld61.i.i, %sb67.i.i
  %rz69.i.i = select i1 %bz66.i.i, i64 %ld61.i.i, i64 %r68.i.i
  store i64 %rz69.i.i, ptr inttoptr (i64 1415659454920 to ptr), align 8
  store i64 %rz69.i.i, ptr inttoptr (i64 1415659454928 to ptr), align 16
  %ld76.i.i = load i64, ptr inttoptr (i64 1415659454872 to ptr), align 8
  %ld78.i.i = load i64, ptr inttoptr (i64 1415659454840 to ptr), align 8
  %bz81.i.i = icmp eq i64 %ld78.i.i, 0
  %sb82.i.i = call i64 @llvm.umax.i64(i64 %ld78.i.i, i64 1)
  %q83.i.i = udiv i64 %ld76.i.i, %sb82.i.i
  %qz84.i.i = select i1 %bz81.i.i, i64 0, i64 %q83.i.i
  store i64 %qz84.i.i, ptr inttoptr (i64 1415659454936 to ptr), align 8
  store i64 %qz84.i.i, ptr inttoptr (i64 1415659454944 to ptr), align 32
  %ld91.i.i = load i64, ptr inttoptr (i64 1415659454936 to ptr), align 8
  %ld93.i.i = load i64, ptr inttoptr (i64 1415659454792 to ptr), align 8
  %bz96.i.i = icmp eq i64 %ld93.i.i, 0
  %sb97.i.i = call i64 @llvm.umax.i64(i64 %ld93.i.i, i64 1)
  %r98.i.i = urem i64 %ld91.i.i, %sb97.i.i
  %rz99.i.i = select i1 %bz96.i.i, i64 %ld91.i.i, i64 %r98.i.i
  store i64 %rz99.i.i, ptr inttoptr (i64 1415659454952 to ptr), align 8
  store i64 %rz99.i.i, ptr inttoptr (i64 1415659454960 to ptr), align 16
  %ld106.i.i = load i64, ptr inttoptr (i64 1415659454872 to ptr), align 8
  %ld108.i.i = load i64, ptr inttoptr (i64 1415659454856 to ptr), align 8
  %bz111.i.i = icmp eq i64 %ld108.i.i, 0
  %sb112.i.i = call i64 @llvm.umax.i64(i64 %ld108.i.i, i64 1)
  %q113.i.i = udiv i64 %ld106.i.i, %sb112.i.i
  %qz114.i.i = select i1 %bz111.i.i, i64 0, i64 %q113.i.i
  store i64 %qz114.i.i, ptr inttoptr (i64 1415659454968 to ptr), align 8
  store i64 %qz114.i.i, ptr inttoptr (i64 1415659454976 to ptr), align 512
  store i8 2, ptr inttoptr (i64 1415659454984 to ptr), align 8
  store i8 2, ptr inttoptr (i64 1415659454985 to ptr), align 1
  %ld123.i.i = load i32, ptr inttoptr (i64 1415659457343 to ptr), align 1
  store i32 %ld123.i.i, ptr inttoptr (i64 1415659454986 to ptr), align 2
  store i32 %ld123.i.i, ptr inttoptr (i64 1415659454990 to ptr), align 2
  %ld140.i.i = load i32, ptr inttoptr (i64 1415659457335 to ptr), align 1
  store i32 %ld140.i.i, ptr inttoptr (i64 1415659454994 to ptr), align 2
  store i32 %ld140.i.i, ptr inttoptr (i64 1415659454998 to ptr), align 2
  store i32 4, ptr inttoptr (i64 1415659455002 to ptr), align 2
  store i32 4, ptr inttoptr (i64 1415659455006 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455010 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455011 to ptr), align 1
  store i8 31, ptr inttoptr (i64 1415659455012 to ptr), align 4
  store i8 31, ptr inttoptr (i64 1415659455013 to ptr), align 1
  store i32 4, ptr inttoptr (i64 1415659455014 to ptr), align 2
  store i32 4, ptr inttoptr (i64 1415659455018 to ptr), align 2
  store i8 8, ptr inttoptr (i64 1415659455022 to ptr), align 2
  store i8 8, ptr inttoptr (i64 1415659455023 to ptr), align 1
  store i8 4, ptr inttoptr (i64 1415659455024 to ptr), align 16
  store i8 4, ptr inttoptr (i64 1415659455025 to ptr), align 1
  store i8 16, ptr inttoptr (i64 1415659455026 to ptr), align 2
  store i8 16, ptr inttoptr (i64 1415659455027 to ptr), align 1
  store i8 8, ptr inttoptr (i64 1415659455028 to ptr), align 4
  store i8 8, ptr inttoptr (i64 1415659455029 to ptr), align 1
  store i8 32, ptr inttoptr (i64 1415659455030 to ptr), align 2
  store i8 32, ptr inttoptr (i64 1415659455031 to ptr), align 1
  store i8 47, ptr inttoptr (i64 1415659455032 to ptr), align 8
  store i8 47, ptr inttoptr (i64 1415659455033 to ptr), align 1
  store i8 31, ptr inttoptr (i64 1415659455034 to ptr), align 2
  store i8 31, ptr inttoptr (i64 1415659455035 to ptr), align 1
  store i8 28, ptr inttoptr (i64 1415659455036 to ptr), align 4
  store i8 28, ptr inttoptr (i64 1415659455037 to ptr), align 1
  store i8 3, ptr inttoptr (i64 1415659455038 to ptr), align 2
  store i8 3, ptr inttoptr (i64 1415659455039 to ptr), align 1
  store i8 2, ptr inttoptr (i64 1415659455040 to ptr), align 64
  store i8 2, ptr inttoptr (i64 1415659455041 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455042 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455043 to ptr), align 1
  %ld190.i.i = load i32, ptr inttoptr (i64 1415659457139 to ptr), align 1
  store i32 %ld190.i.i, ptr inttoptr (i64 1415659455044 to ptr), align 4
  store i32 %ld190.i.i, ptr inttoptr (i64 1415659455048 to ptr), align 8
  %ld210.i.i = load i32, ptr inttoptr (i64 1415659455044 to ptr), align 4
  store i32 %ld210.i.i, ptr inttoptr (i64 1415659455052 to ptr), align 4
  store i32 %ld210.i.i, ptr inttoptr (i64 1415659455056 to ptr), align 16
  %ld230.i.i = load i32, ptr inttoptr (i64 1415659455052 to ptr), align 4
  %496 = lshr i32 %ld230.i.i, 26
  %t237.i.i = trunc nuw nsw i32 %496 to i8
  store i8 %t237.i.i, ptr inttoptr (i64 1415659455060 to ptr), align 4
  store i8 %t237.i.i, ptr inttoptr (i64 1415659455061 to ptr), align 1
  %ld253.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %497 = and i8 %ld253.i.i, 63
  store i8 %497, ptr inttoptr (i64 1415659455062 to ptr), align 2
  store i8 %497, ptr inttoptr (i64 1415659455063 to ptr), align 1
  %ld273.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %498 = and i8 %ld273.i.i, 63
  store i8 %498, ptr inttoptr (i64 1415659455064 to ptr), align 8
  store i8 %498, ptr inttoptr (i64 1415659455065 to ptr), align 1
  %ld293.i.i = load i8, ptr inttoptr (i64 1415659455064 to ptr), align 8
  %499 = and i8 %ld293.i.i, 1
  store i8 %499, ptr inttoptr (i64 1415659455066 to ptr), align 2
  store i8 %499, ptr inttoptr (i64 1415659455067 to ptr), align 1
  %ld315.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %500 = and i8 %ld315.i.i, 63
  store i8 %500, ptr inttoptr (i64 1415659455068 to ptr), align 4
  store i8 %500, ptr inttoptr (i64 1415659455069 to ptr), align 1
  %ld335.i.i = load i8, ptr inttoptr (i64 1415659455068 to ptr), align 4
  %501 = and i8 %ld335.i.i, 7
  store i8 %501, ptr inttoptr (i64 1415659455070 to ptr), align 2
  store i8 %501, ptr inttoptr (i64 1415659455071 to ptr), align 1
  %ld356.i.i = load i8, ptr inttoptr (i64 1415659455068 to ptr), align 4
  %502 = lshr i8 %ld356.i.i, 3
  %503 = and i8 %502, 7
  store i8 %503, ptr inttoptr (i64 1415659455072 to ptr), align 32
  store i8 %503, ptr inttoptr (i64 1415659455073 to ptr), align 1
  %ld381.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %504 = and i8 %ld381.i.i, 63
  store i8 %504, ptr inttoptr (i64 1415659455074 to ptr), align 2
  store i8 %504, ptr inttoptr (i64 1415659455075 to ptr), align 1
  %ld401.i.i = load i8, ptr inttoptr (i64 1415659455074 to ptr), align 2
  %505 = and i8 %ld401.i.i, 7
  store i8 %505, ptr inttoptr (i64 1415659455076 to ptr), align 4
  store i8 %505, ptr inttoptr (i64 1415659455077 to ptr), align 1
  %ld422.i.i = load i8, ptr inttoptr (i64 1415659455074 to ptr), align 2
  %506 = lshr i8 %ld422.i.i, 3
  %507 = and i8 %506, 7
  store i8 %507, ptr inttoptr (i64 1415659455078 to ptr), align 2
  store i8 %507, ptr inttoptr (i64 1415659455079 to ptr), align 1
  %ld448.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %508 = and i8 %ld448.i.i, 63
  store i8 %508, ptr inttoptr (i64 1415659455080 to ptr), align 8
  store i8 %508, ptr inttoptr (i64 1415659455081 to ptr), align 1
  %ld468.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %509 = and i8 %ld468.i.i, 63
  %ld472.i.i = load i8, ptr inttoptr (i64 1415659455024 to ptr), align 16
  %510 = and i8 %ld472.i.i, 63
  %cmp.i7042.i = icmp samesign ult i8 %509, %510
  %t476.i.i = zext i1 %cmp.i7042.i to i8
  store i8 %t476.i.i, ptr inttoptr (i64 1415659455082 to ptr), align 2
  store i8 %t476.i.i, ptr inttoptr (i64 1415659455083 to ptr), align 1
  %ld492.i.i = load i8, ptr inttoptr (i64 1415659455082 to ptr), align 2
  %511 = and i8 %ld492.i.i, 1
  %512 = xor i8 %511, 1
  store i8 %512, ptr inttoptr (i64 1415659455084 to ptr), align 4
  store i8 %512, ptr inttoptr (i64 1415659455085 to ptr), align 1
  %ld514.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %513 = and i8 %ld514.i.i, 63
  %ld518.i.i = load i8, ptr inttoptr (i64 1415659455022 to ptr), align 2
  %514 = and i8 %ld518.i.i, 63
  %cmp521.i.i = icmp samesign ult i8 %513, %514
  %t524.i.i = zext i1 %cmp521.i.i to i8
  store i8 %t524.i.i, ptr inttoptr (i64 1415659455086 to ptr), align 2
  store i8 %t524.i.i, ptr inttoptr (i64 1415659455087 to ptr), align 1
  %ld540.i.i = load i8, ptr inttoptr (i64 1415659455086 to ptr), align 2
  %ld544.i.i = load i8, ptr inttoptr (i64 1415659455084 to ptr), align 4
  %515 = and i8 %ld540.i.i, 1
  %op549.i.i6830 = and i8 %515, %ld544.i.i
  store i8 %op549.i.i6830, ptr inttoptr (i64 1415659455088 to ptr), align 16
  store i8 %op549.i.i6830, ptr inttoptr (i64 1415659455089 to ptr), align 1
  %ld568.i.i = load i8, ptr inttoptr (i64 1415659455088 to ptr), align 16
  %516 = and i8 %ld568.i.i, 1
  store i8 %516, ptr inttoptr (i64 1415659455090 to ptr), align 2
  store i8 %516, ptr inttoptr (i64 1415659455091 to ptr), align 1
  %ld588.i.i = load i8, ptr inttoptr (i64 1415659455090 to ptr), align 2
  %517 = and i8 %ld588.i.i, 1
  %518 = xor i8 %517, 1
  store i8 %518, ptr inttoptr (i64 1415659455092 to ptr), align 4
  store i8 %518, ptr inttoptr (i64 1415659455093 to ptr), align 1
  %ld611.i.i = load i8, ptr inttoptr (i64 1415659455092 to ptr), align 4
  %519 = and i8 %ld611.i.i, 1
  %cmp617.i.i.not = icmp eq i8 %519, 0
  br i1 %cmp617.i.i.not, label %t_else.i.i, label %t_end.i.i

t_else.i.i:                                       ; preds = %body6981.i
  %ld620.i.i = load i8, ptr inttoptr (i64 1415659455062 to ptr), align 2
  %520 = and i8 %ld620.i.i, 7
  %m622.i.i = zext nneg i8 %520 to i64
  br label %t_end.i.i

t_end.i.i:                                        ; preds = %body6981.i, %t_else.i.i
  %cnd.i.i = phi i64 [ %m622.i.i, %t_else.i.i ], [ 8, %body6981.i ]
  %cmp628.i.i = icmp eq i64 %cnd.i.i, 0
  %t634.i.i = zext i1 %cmp628.i.i to i8
  store i8 %t634.i.i, ptr inttoptr (i64 1415659457297 to ptr), align 1
  %cmp636.i.i = icmp eq i64 %cnd.i.i, 1
  %t642.i.i = zext i1 %cmp636.i.i to i8
  store i8 %t642.i.i, ptr inttoptr (i64 1415659457298 to ptr), align 2
  %cmp644.i.i = icmp eq i64 %cnd.i.i, 2
  %t650.i.i = zext i1 %cmp644.i.i to i8
  store i8 %t650.i.i, ptr inttoptr (i64 1415659457299 to ptr), align 1
  %cmp652.i.i = icmp eq i64 %cnd.i.i, 3
  %t658.i.i = zext i1 %cmp652.i.i to i8
  store i8 %t658.i.i, ptr inttoptr (i64 1415659457300 to ptr), align 4
  %cmp660.i.i = icmp eq i64 %cnd.i.i, 4
  %t666.i.i = zext i1 %cmp660.i.i to i8
  store i8 %t666.i.i, ptr inttoptr (i64 1415659455094 to ptr), align 2
  store i8 %t666.i.i, ptr inttoptr (i64 1415659455095 to ptr), align 1
  %cmp673.i.i = icmp eq i64 %cnd.i.i, 5
  %t679.i.i = zext i1 %cmp673.i.i to i8
  store i8 %t679.i.i, ptr inttoptr (i64 1415659455096 to ptr), align 8
  store i8 %t679.i.i, ptr inttoptr (i64 1415659455097 to ptr), align 1
  %cmp686.i.i = icmp eq i64 %cnd.i.i, 6
  %t692.i.i = zext i1 %cmp686.i.i to i8
  store i8 %t692.i.i, ptr inttoptr (i64 1415659455098 to ptr), align 2
  store i8 %t692.i.i, ptr inttoptr (i64 1415659455099 to ptr), align 1
  %cmp699.i.i = icmp eq i64 %cnd.i.i, 7
  %t705.i.i = zext i1 %cmp699.i.i to i8
  store i8 %t705.i.i, ptr inttoptr (i64 1415659455100 to ptr), align 4
  store i8 %t705.i.i, ptr inttoptr (i64 1415659455101 to ptr), align 1
  %ld712.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %521 = and i8 %ld712.i.i, 63
  %ld716.i.i = load i8, ptr inttoptr (i64 1415659455026 to ptr), align 2
  %522 = and i8 %ld716.i.i, 63
  %cmp719.i.i = icmp samesign ult i8 %521, %522
  %t722.i.i = zext i1 %cmp719.i.i to i8
  store i8 %t722.i.i, ptr inttoptr (i64 1415659455102 to ptr), align 2
  store i8 %t722.i.i, ptr inttoptr (i64 1415659455103 to ptr), align 1
  %ld738.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %523 = and i8 %ld738.i.i, 63
  %ld742.i.i = load i8, ptr inttoptr (i64 1415659455028 to ptr), align 4
  %524 = and i8 %ld742.i.i, 63
  %cmp745.i.i = icmp samesign ult i8 %523, %524
  %t748.i.i = zext i1 %cmp745.i.i to i8
  store i8 %t748.i.i, ptr inttoptr (i64 1415659455104 to ptr), align 128
  store i8 %t748.i.i, ptr inttoptr (i64 1415659455105 to ptr), align 1
  %ld764.i.i = load i8, ptr inttoptr (i64 1415659455104 to ptr), align 128
  %525 = and i8 %ld764.i.i, 1
  %526 = xor i8 %525, 1
  store i8 %526, ptr inttoptr (i64 1415659455106 to ptr), align 2
  store i8 %526, ptr inttoptr (i64 1415659455107 to ptr), align 1
  %ld787.i.i = load i8, ptr inttoptr (i64 1415659455102 to ptr), align 2
  %ld791.i.i = load i8, ptr inttoptr (i64 1415659455106 to ptr), align 2
  %527 = and i8 %ld787.i.i, 1
  %op796.i.i6831 = and i8 %527, %ld791.i.i
  store i8 %op796.i.i6831, ptr inttoptr (i64 1415659455108 to ptr), align 4
  store i8 %op796.i.i6831, ptr inttoptr (i64 1415659455109 to ptr), align 1
  %ld815.i.i = load i8, ptr inttoptr (i64 1415659455108 to ptr), align 4
  %528 = and i8 %ld815.i.i, 1
  store i8 %528, ptr inttoptr (i64 1415659455110 to ptr), align 2
  store i8 %528, ptr inttoptr (i64 1415659455111 to ptr), align 1
  %ld835.i.i = load i8, ptr inttoptr (i64 1415659455110 to ptr), align 2
  %529 = and i8 %ld835.i.i, 1
  %530 = xor i8 %529, 1
  store i8 %530, ptr inttoptr (i64 1415659455112 to ptr), align 8
  store i8 %530, ptr inttoptr (i64 1415659455113 to ptr), align 1
  %ld858.i.i = load i8, ptr inttoptr (i64 1415659455112 to ptr), align 8
  %531 = and i8 %ld858.i.i, 1
  %cmp864.i.i.not = icmp eq i8 %531, 0
  br i1 %cmp864.i.i.not, label %t_else868.i.i, label %t_end869.i.i

t_else868.i.i:                                    ; preds = %t_end.i.i
  %ld871.i.i = load i8, ptr inttoptr (i64 1415659455080 to ptr), align 8
  %532 = and i8 %ld871.i.i, 7
  %m873.i.i = zext nneg i8 %532 to i64
  br label %t_end869.i.i

t_end869.i.i:                                     ; preds = %t_end.i.i, %t_else868.i.i
  %cnd878.i.i = phi i64 [ %m873.i.i, %t_else868.i.i ], [ 8, %t_end.i.i ]
  %cmp880.i.i = icmp eq i64 %cnd878.i.i, 0
  %t886.i.i = zext i1 %cmp880.i.i to i8
  store i8 %t886.i.i, ptr inttoptr (i64 1415659457271 to ptr), align 1
  %cmp888.i.i = icmp eq i64 %cnd878.i.i, 1
  %t894.i.i = zext i1 %cmp888.i.i to i8
  store i8 %t894.i.i, ptr inttoptr (i64 1415659455114 to ptr), align 2
  store i8 %t894.i.i, ptr inttoptr (i64 1415659455115 to ptr), align 1
  %cmp901.i.i = icmp eq i64 %cnd878.i.i, 2
  %t907.i.i = zext i1 %cmp901.i.i to i8
  store i8 %t907.i.i, ptr inttoptr (i64 1415659455116 to ptr), align 4
  store i8 %t907.i.i, ptr inttoptr (i64 1415659455117 to ptr), align 1
  %cmp914.i.i = icmp eq i64 %cnd878.i.i, 3
  %t920.i.i = zext i1 %cmp914.i.i to i8
  store i8 %t920.i.i, ptr inttoptr (i64 1415659455118 to ptr), align 2
  store i8 %t920.i.i, ptr inttoptr (i64 1415659455119 to ptr), align 1
  %cmp927.i.i = icmp eq i64 %cnd878.i.i, 4
  %t933.i.i = zext i1 %cmp927.i.i to i8
  store i8 %t933.i.i, ptr inttoptr (i64 1415659455120 to ptr), align 16
  store i8 %t933.i.i, ptr inttoptr (i64 1415659455121 to ptr), align 1
  %cmp940.i.i = icmp eq i64 %cnd878.i.i, 5
  %t946.i.i = zext i1 %cmp940.i.i to i8
  store i8 %t946.i.i, ptr inttoptr (i64 1415659455122 to ptr), align 2
  store i8 %t946.i.i, ptr inttoptr (i64 1415659455123 to ptr), align 1
  %cmp953.i.i = icmp eq i64 %cnd878.i.i, 6
  %t959.i.i = zext i1 %cmp953.i.i to i8
  store i8 %t959.i.i, ptr inttoptr (i64 1415659455124 to ptr), align 4
  store i8 %t959.i.i, ptr inttoptr (i64 1415659455125 to ptr), align 1
  %cmp966.i.i = icmp eq i64 %cnd878.i.i, 7
  %t972.i.i = zext i1 %cmp966.i.i to i8
  store i8 %t972.i.i, ptr inttoptr (i64 1415659455126 to ptr), align 2
  store i8 %t972.i.i, ptr inttoptr (i64 1415659455127 to ptr), align 1
  %ld979.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %533 = and i8 %ld979.i.i, 63
  %ld983.i.i = load i8, ptr inttoptr (i64 1415659455030 to ptr), align 2
  %534 = and i8 %ld983.i.i, 63
  %cmp986.i.i = icmp samesign ult i8 %533, %534
  %t989.i.i = zext i1 %cmp986.i.i to i8
  store i8 %t989.i.i, ptr inttoptr (i64 1415659455128 to ptr), align 8
  store i8 %t989.i.i, ptr inttoptr (i64 1415659455129 to ptr), align 1
  %ld1005.i.i = load i8, ptr inttoptr (i64 1415659455128 to ptr), align 8
  %535 = and i8 %ld1005.i.i, 1
  %536 = xor i8 %535, 1
  store i8 %536, ptr inttoptr (i64 1415659455130 to ptr), align 2
  store i8 %536, ptr inttoptr (i64 1415659455131 to ptr), align 1
  %ld1028.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %537 = and i8 %ld1028.i.i, 63
  %ld1032.i.i = load i8, ptr inttoptr (i64 1415659455032 to ptr), align 8
  %538 = and i8 %ld1032.i.i, 63
  %cmp1035.i.i = icmp samesign ult i8 %537, %538
  %t1038.i.i = zext i1 %cmp1035.i.i to i8
  store i8 %t1038.i.i, ptr inttoptr (i64 1415659455132 to ptr), align 4
  store i8 %t1038.i.i, ptr inttoptr (i64 1415659455133 to ptr), align 1
  %ld1054.i.i = load i8, ptr inttoptr (i64 1415659455132 to ptr), align 4
  %ld1058.i.i = load i8, ptr inttoptr (i64 1415659455130 to ptr), align 2
  %539 = and i8 %ld1054.i.i, 1
  %op1063.i.i6832 = and i8 %539, %ld1058.i.i
  store i8 %op1063.i.i6832, ptr inttoptr (i64 1415659455134 to ptr), align 2
  store i8 %op1063.i.i6832, ptr inttoptr (i64 1415659455135 to ptr), align 1
  %ld1082.i.i = load i8, ptr inttoptr (i64 1415659455134 to ptr), align 2
  %540 = and i8 %ld1082.i.i, 1
  store i8 %540, ptr inttoptr (i64 1415659455136 to ptr), align 32
  store i8 %540, ptr inttoptr (i64 1415659455137 to ptr), align 1
  %ld1102.i.i = load i8, ptr inttoptr (i64 1415659455136 to ptr), align 32
  %541 = and i8 %ld1102.i.i, 1
  %542 = xor i8 %541, 1
  store i8 %542, ptr inttoptr (i64 1415659455138 to ptr), align 2
  store i8 %542, ptr inttoptr (i64 1415659455139 to ptr), align 1
  %ld1125.i.i = load i8, ptr inttoptr (i64 1415659455138 to ptr), align 2
  %543 = and i8 %ld1125.i.i, 1
  %cmp1131.i.i.not = icmp eq i8 %543, 0
  br i1 %cmp1131.i.i.not, label %t_else1135.i.i, label %t_end1136.i.i

t_else1135.i.i:                                   ; preds = %t_end869.i.i
  %ld1138.i.i = load i8, ptr inttoptr (i64 1415659455072 to ptr), align 32
  %544 = and i8 %ld1138.i.i, 7
  %m1140.i.i = zext nneg i8 %544 to i64
  br label %t_end1136.i.i

t_end1136.i.i:                                    ; preds = %t_end869.i.i, %t_else1135.i.i
  %cnd1145.i.i = phi i64 [ %m1140.i.i, %t_else1135.i.i ], [ 8, %t_end869.i.i ]
  %cmp1147.i.i = icmp eq i64 %cnd1145.i.i, 0
  %t1153.i.i = zext i1 %cmp1147.i.i to i8
  store i8 %t1153.i.i, ptr inttoptr (i64 1415659457289 to ptr), align 1
  %cmp1155.i.i = icmp eq i64 %cnd1145.i.i, 1
  %t1161.i.i = zext i1 %cmp1155.i.i to i8
  store i8 %t1161.i.i, ptr inttoptr (i64 1415659457290 to ptr), align 2
  %cmp1163.i.i = icmp eq i64 %cnd1145.i.i, 2
  %t1169.i.i = zext i1 %cmp1163.i.i to i8
  store i8 %t1169.i.i, ptr inttoptr (i64 1415659457291 to ptr), align 1
  %cmp1171.i.i = icmp eq i64 %cnd1145.i.i, 3
  %t1177.i.i = zext i1 %cmp1171.i.i to i8
  store i8 %t1177.i.i, ptr inttoptr (i64 1415659457292 to ptr), align 4
  %cmp1179.i.i = icmp eq i64 %cnd1145.i.i, 4
  %t1185.i.i = zext i1 %cmp1179.i.i to i8
  store i8 %t1185.i.i, ptr inttoptr (i64 1415659457293 to ptr), align 1
  %cmp1187.i.i = icmp eq i64 %cnd1145.i.i, 5
  %t1193.i.i = zext i1 %cmp1187.i.i to i8
  store i8 %t1193.i.i, ptr inttoptr (i64 1415659455140 to ptr), align 4
  store i8 %t1193.i.i, ptr inttoptr (i64 1415659455141 to ptr), align 1
  %cmp1200.i.i = icmp eq i64 %cnd1145.i.i, 6
  %t1206.i.i = zext i1 %cmp1200.i.i to i8
  store i8 %t1206.i.i, ptr inttoptr (i64 1415659457294 to ptr), align 2
  %cmp1208.i.i = icmp eq i64 %cnd1145.i.i, 7
  %t1214.i.i = zext i1 %cmp1208.i.i to i8
  store i8 %t1214.i.i, ptr inttoptr (i64 1415659457295 to ptr), align 1
  %ld1216.i.i = load i8, ptr inttoptr (i64 1415659455138 to ptr), align 2
  %545 = and i8 %ld1216.i.i, 1
  %cmp1222.i.i.not = icmp eq i8 %545, 0
  br i1 %cmp1222.i.i.not, label %t_else1226.i.i, label %t_end1227.i.i

t_else1226.i.i:                                   ; preds = %t_end1136.i.i
  %ld1229.i.i = load i8, ptr inttoptr (i64 1415659455070 to ptr), align 2
  %546 = and i8 %ld1229.i.i, 7
  %m1231.i.i = zext nneg i8 %546 to i64
  br label %t_end1227.i.i

t_end1227.i.i:                                    ; preds = %t_end1136.i.i, %t_else1226.i.i
  %cnd1236.i.i = phi i64 [ %m1231.i.i, %t_else1226.i.i ], [ 8, %t_end1136.i.i ]
  %cmp1238.i.i = icmp eq i64 %cnd1236.i.i, 0
  %t1244.i.i = zext i1 %cmp1238.i.i to i8
  store i8 %t1244.i.i, ptr inttoptr (i64 1415659455142 to ptr), align 2
  store i8 %t1244.i.i, ptr inttoptr (i64 1415659455143 to ptr), align 1
  %cmp1251.i.i = icmp eq i64 %cnd1236.i.i, 1
  %t1257.i.i = zext i1 %cmp1251.i.i to i8
  store i8 %t1257.i.i, ptr inttoptr (i64 1415659455144 to ptr), align 8
  store i8 %t1257.i.i, ptr inttoptr (i64 1415659455145 to ptr), align 1
  %cmp1264.i.i = icmp eq i64 %cnd1236.i.i, 2
  %t1270.i.i = zext i1 %cmp1264.i.i to i8
  store i8 %t1270.i.i, ptr inttoptr (i64 1415659457284 to ptr), align 4
  %cmp1272.i.i = icmp eq i64 %cnd1236.i.i, 3
  %t1278.i.i = zext i1 %cmp1272.i.i to i8
  store i8 %t1278.i.i, ptr inttoptr (i64 1415659455146 to ptr), align 2
  store i8 %t1278.i.i, ptr inttoptr (i64 1415659455147 to ptr), align 1
  %cmp1285.i.i = icmp eq i64 %cnd1236.i.i, 4
  %t1291.i.i = zext i1 %cmp1285.i.i to i8
  store i8 %t1291.i.i, ptr inttoptr (i64 1415659457285 to ptr), align 1
  %cmp1293.i.i = icmp eq i64 %cnd1236.i.i, 5
  %t1299.i.i = zext i1 %cmp1293.i.i to i8
  store i8 %t1299.i.i, ptr inttoptr (i64 1415659457286 to ptr), align 2
  %cmp1301.i.i = icmp eq i64 %cnd1236.i.i, 6
  %t1307.i.i = zext i1 %cmp1301.i.i to i8
  store i8 %t1307.i.i, ptr inttoptr (i64 1415659457287 to ptr), align 1
  %cmp1309.i.i = icmp eq i64 %cnd1236.i.i, 7
  %t1315.i.i = zext i1 %cmp1309.i.i to i8
  store i8 %t1315.i.i, ptr inttoptr (i64 1415659457288 to ptr), align 8
  %ld1317.i.i = load i8, ptr inttoptr (i64 1415659455146 to ptr), align 2
  %ld1321.i.i = load i8, ptr inttoptr (i64 1415659455140 to ptr), align 4
  %547 = and i8 %ld1317.i.i, 1
  %op1326.i.i6833 = and i8 %547, %ld1321.i.i
  store i8 %op1326.i.i6833, ptr inttoptr (i64 1415659455148 to ptr), align 4
  store i8 %op1326.i.i6833, ptr inttoptr (i64 1415659455149 to ptr), align 1
  %ld1345.i.i = load i8, ptr inttoptr (i64 1415659455144 to ptr), align 8
  %ld1349.i.i = load i8, ptr inttoptr (i64 1415659455140 to ptr), align 4
  %548 = and i8 %ld1345.i.i, 1
  %op1354.i.i6834 = and i8 %548, %ld1349.i.i
  store i8 %op1354.i.i6834, ptr inttoptr (i64 1415659455150 to ptr), align 2
  store i8 %op1354.i.i6834, ptr inttoptr (i64 1415659455151 to ptr), align 1
  %ld1373.i.i = load i8, ptr inttoptr (i64 1415659455142 to ptr), align 2
  %ld1377.i.i = load i8, ptr inttoptr (i64 1415659455140 to ptr), align 4
  %549 = and i8 %ld1373.i.i, 1
  %op1382.i.i6835 = and i8 %549, %ld1377.i.i
  store i8 %op1382.i.i6835, ptr inttoptr (i64 1415659455152 to ptr), align 16
  store i8 %op1382.i.i6835, ptr inttoptr (i64 1415659455153 to ptr), align 1
  %ld1401.i.i = load i8, ptr inttoptr (i64 1415659455134 to ptr), align 2
  %550 = and i8 %ld1401.i.i, 1
  store i8 %550, ptr inttoptr (i64 1415659455154 to ptr), align 2
  store i8 %550, ptr inttoptr (i64 1415659455155 to ptr), align 1
  %ld1421.i.i = load i8, ptr inttoptr (i64 1415659455154 to ptr), align 2
  %551 = and i8 %ld1421.i.i, 1
  %552 = xor i8 %551, 1
  store i8 %552, ptr inttoptr (i64 1415659455156 to ptr), align 4
  store i8 %552, ptr inttoptr (i64 1415659455157 to ptr), align 1
  %ld1444.i.i = load i8, ptr inttoptr (i64 1415659455156 to ptr), align 4
  %553 = and i8 %ld1444.i.i, 1
  %cmp1450.i.i.not = icmp eq i8 %553, 0
  br i1 %cmp1450.i.i.not, label %t_else1454.i.i, label %t_end1455.i.i

t_else1454.i.i:                                   ; preds = %t_end1227.i.i
  %ld1457.i.i = load i8, ptr inttoptr (i64 1415659455078 to ptr), align 2
  %554 = and i8 %ld1457.i.i, 7
  %m1459.i.i = zext nneg i8 %554 to i64
  br label %t_end1455.i.i

t_end1455.i.i:                                    ; preds = %t_end1227.i.i, %t_else1454.i.i
  %cnd1464.i.i = phi i64 [ %m1459.i.i, %t_else1454.i.i ], [ 8, %t_end1227.i.i ]
  %cmp1466.i.i = icmp eq i64 %cnd1464.i.i, 0
  %t1472.i.i = zext i1 %cmp1466.i.i to i8
  store i8 %t1472.i.i, ptr inttoptr (i64 1415659457277 to ptr), align 1
  %cmp1474.i.i = icmp eq i64 %cnd1464.i.i, 1
  %t1480.i.i = zext i1 %cmp1474.i.i to i8
  store i8 %t1480.i.i, ptr inttoptr (i64 1415659457278 to ptr), align 2
  %cmp1482.i.i = icmp eq i64 %cnd1464.i.i, 2
  %t1488.i.i = zext i1 %cmp1482.i.i to i8
  store i8 %t1488.i.i, ptr inttoptr (i64 1415659457279 to ptr), align 1
  %cmp1490.i.i = icmp eq i64 %cnd1464.i.i, 3
  %t1496.i.i = zext i1 %cmp1490.i.i to i8
  store i8 %t1496.i.i, ptr inttoptr (i64 1415659457280 to ptr), align 256
  %cmp1498.i.i = icmp eq i64 %cnd1464.i.i, 4
  %t1504.i.i = zext i1 %cmp1498.i.i to i8
  store i8 %t1504.i.i, ptr inttoptr (i64 1415659455158 to ptr), align 2
  store i8 %t1504.i.i, ptr inttoptr (i64 1415659455159 to ptr), align 1
  %cmp1511.i.i = icmp eq i64 %cnd1464.i.i, 5
  %t1517.i.i = zext i1 %cmp1511.i.i to i8
  store i8 %t1517.i.i, ptr inttoptr (i64 1415659457281 to ptr), align 1
  %cmp1519.i.i = icmp eq i64 %cnd1464.i.i, 6
  %t1525.i.i = zext i1 %cmp1519.i.i to i8
  store i8 %t1525.i.i, ptr inttoptr (i64 1415659457282 to ptr), align 2
  %cmp1527.i.i = icmp eq i64 %cnd1464.i.i, 7
  %t1533.i.i = zext i1 %cmp1527.i.i to i8
  store i8 %t1533.i.i, ptr inttoptr (i64 1415659457283 to ptr), align 1
  %ld1535.i.i = load i8, ptr inttoptr (i64 1415659455156 to ptr), align 4
  %555 = and i8 %ld1535.i.i, 1
  %cmp1541.i.i.not = icmp eq i8 %555, 0
  br i1 %cmp1541.i.i.not, label %t_else1545.i.i, label %t_end1546.i.i

t_else1545.i.i:                                   ; preds = %t_end1455.i.i
  %ld1548.i.i = load i8, ptr inttoptr (i64 1415659455076 to ptr), align 4
  %556 = and i8 %ld1548.i.i, 7
  %m1550.i.i = zext nneg i8 %556 to i64
  br label %t_end1546.i.i

t_end1546.i.i:                                    ; preds = %t_end1455.i.i, %t_else1545.i.i
  %cnd1555.i.i = phi i64 [ %m1550.i.i, %t_else1545.i.i ], [ 8, %t_end1455.i.i ]
  %cmp1557.i.i = icmp eq i64 %cnd1555.i.i, 0
  %t1563.i.i = zext i1 %cmp1557.i.i to i8
  store i8 %t1563.i.i, ptr inttoptr (i64 1415659455160 to ptr), align 8
  store i8 %t1563.i.i, ptr inttoptr (i64 1415659455161 to ptr), align 1
  %cmp1570.i.i = icmp eq i64 %cnd1555.i.i, 1
  %t1576.i.i = zext i1 %cmp1570.i.i to i8
  store i8 %t1576.i.i, ptr inttoptr (i64 1415659455162 to ptr), align 2
  store i8 %t1576.i.i, ptr inttoptr (i64 1415659455163 to ptr), align 1
  %cmp1583.i.i = icmp eq i64 %cnd1555.i.i, 2
  %t1589.i.i = zext i1 %cmp1583.i.i to i8
  store i8 %t1589.i.i, ptr inttoptr (i64 1415659457274 to ptr), align 2
  %cmp1591.i.i = icmp eq i64 %cnd1555.i.i, 3
  %t1597.i.i = zext i1 %cmp1591.i.i to i8
  store i8 %t1597.i.i, ptr inttoptr (i64 1415659455164 to ptr), align 4
  store i8 %t1597.i.i, ptr inttoptr (i64 1415659455165 to ptr), align 1
  %cmp1604.i.i = icmp eq i64 %cnd1555.i.i, 4
  %t1610.i.i = zext i1 %cmp1604.i.i to i8
  store i8 %t1610.i.i, ptr inttoptr (i64 1415659455166 to ptr), align 2
  store i8 %t1610.i.i, ptr inttoptr (i64 1415659455167 to ptr), align 1
  %cmp1617.i.i = icmp eq i64 %cnd1555.i.i, 5
  %t1623.i.i = zext i1 %cmp1617.i.i to i8
  store i8 %t1623.i.i, ptr inttoptr (i64 1415659455168 to ptr), align 64
  store i8 %t1623.i.i, ptr inttoptr (i64 1415659455169 to ptr), align 1
  %cmp1630.i.i = icmp eq i64 %cnd1555.i.i, 6
  %t1636.i.i = zext i1 %cmp1630.i.i to i8
  store i8 %t1636.i.i, ptr inttoptr (i64 1415659457275 to ptr), align 1
  %cmp1638.i.i = icmp eq i64 %cnd1555.i.i, 7
  %t1644.i.i = zext i1 %cmp1638.i.i to i8
  store i8 %t1644.i.i, ptr inttoptr (i64 1415659457276 to ptr), align 4
  %ld1646.i.i = load i8, ptr inttoptr (i64 1415659455168 to ptr), align 64
  %ld1650.i.i = load i8, ptr inttoptr (i64 1415659455158 to ptr), align 2
  %557 = and i8 %ld1646.i.i, 1
  %op1655.i.i6836 = and i8 %557, %ld1650.i.i
  store i8 %op1655.i.i6836, ptr inttoptr (i64 1415659455170 to ptr), align 2
  store i8 %op1655.i.i6836, ptr inttoptr (i64 1415659455171 to ptr), align 1
  %ld1674.i.i = load i8, ptr inttoptr (i64 1415659455166 to ptr), align 2
  %ld1678.i.i = load i8, ptr inttoptr (i64 1415659455158 to ptr), align 2
  %558 = and i8 %ld1674.i.i, 1
  %op1683.i.i6837 = and i8 %558, %ld1678.i.i
  store i8 %op1683.i.i6837, ptr inttoptr (i64 1415659455172 to ptr), align 4
  store i8 %op1683.i.i6837, ptr inttoptr (i64 1415659455173 to ptr), align 1
  %ld1702.i.i = load i8, ptr inttoptr (i64 1415659455164 to ptr), align 4
  %ld1706.i.i = load i8, ptr inttoptr (i64 1415659455158 to ptr), align 2
  %559 = and i8 %ld1702.i.i, 1
  %op1711.i.i6838 = and i8 %559, %ld1706.i.i
  store i8 %op1711.i.i6838, ptr inttoptr (i64 1415659455174 to ptr), align 2
  store i8 %op1711.i.i6838, ptr inttoptr (i64 1415659455175 to ptr), align 1
  %ld1730.i.i = load i8, ptr inttoptr (i64 1415659455162 to ptr), align 2
  %ld1734.i.i = load i8, ptr inttoptr (i64 1415659455158 to ptr), align 2
  %560 = and i8 %ld1730.i.i, 1
  %op1739.i.i6839 = and i8 %560, %ld1734.i.i
  store i8 %op1739.i.i6839, ptr inttoptr (i64 1415659455176 to ptr), align 8
  store i8 %op1739.i.i6839, ptr inttoptr (i64 1415659455177 to ptr), align 1
  %ld1758.i.i = load i8, ptr inttoptr (i64 1415659455170 to ptr), align 2
  %ld1762.i.i = load i8, ptr inttoptr (i64 1415659455176 to ptr), align 8
  %561 = or i8 %ld1762.i.i, %ld1758.i.i
  %op1767.i.i6840 = and i8 %561, 1
  store i8 %op1767.i.i6840, ptr inttoptr (i64 1415659455178 to ptr), align 2
  store i8 %op1767.i.i6840, ptr inttoptr (i64 1415659455179 to ptr), align 1
  %ld1786.i.i = load i8, ptr inttoptr (i64 1415659455160 to ptr), align 8
  %ld1790.i.i = load i8, ptr inttoptr (i64 1415659455158 to ptr), align 2
  %562 = and i8 %ld1786.i.i, 1
  %op1795.i.i6841 = and i8 %562, %ld1790.i.i
  store i8 %op1795.i.i6841, ptr inttoptr (i64 1415659455180 to ptr), align 4
  store i8 %op1795.i.i6841, ptr inttoptr (i64 1415659455181 to ptr), align 1
  %ld1814.i.i = load i8, ptr inttoptr (i64 1415659455172 to ptr), align 4
  %ld1818.i.i = load i8, ptr inttoptr (i64 1415659455180 to ptr), align 4
  %563 = or i8 %ld1818.i.i, %ld1814.i.i
  %op1823.i.i6842 = and i8 %563, 1
  store i8 %op1823.i.i6842, ptr inttoptr (i64 1415659455182 to ptr), align 2
  store i8 %op1823.i.i6842, ptr inttoptr (i64 1415659455183 to ptr), align 1
  %ld1842.i.i = load i8, ptr inttoptr (i64 1415659455182 to ptr), align 2
  %ld1846.i.i = load i8, ptr inttoptr (i64 1415659455178 to ptr), align 2
  %564 = or i8 %ld1846.i.i, %ld1842.i.i
  %ld1854.i.i = load i8, ptr inttoptr (i64 1415659455174 to ptr), align 2
  %op1851.i.i68436845 = or i8 %564, %ld1854.i.i
  %op1859.i.i6844 = and i8 %op1851.i.i68436845, 1
  store i8 %op1859.i.i6844, ptr inttoptr (i64 1415659455184 to ptr), align 16
  store i8 %op1859.i.i6844, ptr inttoptr (i64 1415659455185 to ptr), align 1
  %ld1878.i.i = load i8, ptr inttoptr (i64 1415659455134 to ptr), align 2
  %565 = and i8 %ld1878.i.i, 1
  store i8 %565, ptr inttoptr (i64 1415659455186 to ptr), align 2
  store i8 %565, ptr inttoptr (i64 1415659455187 to ptr), align 1
  %ld1898.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %ld1902.i.i = load i8, ptr inttoptr (i64 1415659455034 to ptr), align 2
  %566 = xor i8 %ld1902.i.i, %ld1898.i.i
  %567 = and i8 %566, 63
  %cmp1907.i.i = icmp eq i8 %567, 0
  %t1910.i.i = zext i1 %cmp1907.i.i to i8
  store i8 %t1910.i.i, ptr inttoptr (i64 1415659455188 to ptr), align 4
  store i8 %t1910.i.i, ptr inttoptr (i64 1415659455189 to ptr), align 1
  %ld1926.i.i = load i8, ptr inttoptr (i64 1415659455188 to ptr), align 4
  %568 = and i8 %ld1926.i.i, 1
  store i8 %568, ptr inttoptr (i64 1415659455190 to ptr), align 2
  store i8 %568, ptr inttoptr (i64 1415659455191 to ptr), align 1
  %ld1946.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %ld1950.i.i = load i8, ptr inttoptr (i64 1415659455036 to ptr), align 4
  %569 = xor i8 %ld1950.i.i, %ld1946.i.i
  %570 = and i8 %569, 63
  %cmp1955.i.i = icmp eq i8 %570, 0
  %t1958.i.i = zext i1 %cmp1955.i.i to i8
  store i8 %t1958.i.i, ptr inttoptr (i64 1415659455192 to ptr), align 8
  store i8 %t1958.i.i, ptr inttoptr (i64 1415659455193 to ptr), align 1
  %ld1974.i.i = load i8, ptr inttoptr (i64 1415659455192 to ptr), align 8
  %571 = and i8 %ld1974.i.i, 1
  store i8 %571, ptr inttoptr (i64 1415659455194 to ptr), align 2
  store i8 %571, ptr inttoptr (i64 1415659455195 to ptr), align 1
  %ld1994.i.i = load i8, ptr inttoptr (i64 1415659455194 to ptr), align 2
  %572 = and i8 %ld1994.i.i, 1
  %573 = xor i8 %572, 1
  store i8 %573, ptr inttoptr (i64 1415659455196 to ptr), align 4
  store i8 %573, ptr inttoptr (i64 1415659455197 to ptr), align 1
  %ld2017.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %ld2021.i.i = load i8, ptr inttoptr (i64 1415659455040 to ptr), align 64
  %574 = xor i8 %ld2021.i.i, %ld2017.i.i
  %575 = and i8 %574, 63
  %cmp2026.i.i = icmp eq i8 %575, 0
  %t2029.i.i = zext i1 %cmp2026.i.i to i8
  store i8 %t2029.i.i, ptr inttoptr (i64 1415659455198 to ptr), align 2
  store i8 %t2029.i.i, ptr inttoptr (i64 1415659455199 to ptr), align 1
  %ld2045.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %ld2049.i.i = load i8, ptr inttoptr (i64 1415659455038 to ptr), align 2
  %576 = xor i8 %ld2049.i.i, %ld2045.i.i
  %577 = and i8 %576, 63
  %cmp2054.i.i = icmp eq i8 %577, 0
  %t2057.i.i = zext i1 %cmp2054.i.i to i8
  store i8 %t2057.i.i, ptr inttoptr (i64 1415659455200 to ptr), align 32
  store i8 %t2057.i.i, ptr inttoptr (i64 1415659455201 to ptr), align 1
  %ld2073.i.i = load i8, ptr inttoptr (i64 1415659455200 to ptr), align 32
  %ld2077.i.i = load i8, ptr inttoptr (i64 1415659455198 to ptr), align 2
  %578 = or i8 %ld2077.i.i, %ld2073.i.i
  %op2082.i.i6846 = and i8 %578, 1
  store i8 %op2082.i.i6846, ptr inttoptr (i64 1415659455202 to ptr), align 2
  store i8 %op2082.i.i6846, ptr inttoptr (i64 1415659455203 to ptr), align 1
  %ld2101.i.i = load i8, ptr inttoptr (i64 1415659455202 to ptr), align 2
  %579 = and i8 %ld2101.i.i, 1
  store i8 %579, ptr inttoptr (i64 1415659455204 to ptr), align 4
  store i8 %579, ptr inttoptr (i64 1415659455205 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456637 to ptr), align 1
  %ld2131.i.i = load i8, ptr inttoptr (i64 1415659455204 to ptr), align 4
  %cmp2134.i.i.not = trunc i8 %ld2131.i.i to i1
  br i1 %cmp2134.i.i.not, label %ifend.i.i, label %ifend2211.i.i

ifend.i.i:                                        ; preds = %t_end1546.i.i
  %ld2138.i.i = load i8, ptr inttoptr (i64 1415659455010 to ptr), align 2
  %580 = and i8 %ld2138.i.i, 1
  store i8 %580, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 %580, ptr inttoptr (i64 1415659456638 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456637 to ptr), align 1
  %ld2213.i.i.pre = load i8, ptr inttoptr (i64 1415659455204 to ptr), align 4
  br label %ifend2211.i.i

ifend2211.i.i:                                    ; preds = %t_end1546.i.i, %ifend.i.i
  %ld2213.i.i = phi i8 [ %ld2213.i.i.pre, %ifend.i.i ], [ %ld2131.i.i, %t_end1546.i.i ]
  %vid2164.i.i.0 = phi i8 [ %580, %ifend.i.i ], [ 0, %t_end1546.i.i ]
  %component_id_id2164.i.i.0 = phi i64 [ 163, %ifend.i.i ], [ 0, %t_end1546.i.i ]
  %component_top_id_id2164.i.i.0 = phi i64 [ 3356952633707275056, %ifend.i.i ], [ 0, %t_end1546.i.i ]
  %ld2217.i.i = load i8, ptr inttoptr (i64 1415659455066 to ptr), align 2
  %581 = and i8 %ld2213.i.i, 1
  %op2222.i.i6847 = and i8 %581, %ld2217.i.i
  store i8 %op2222.i.i6847, ptr inttoptr (i64 1415659455206 to ptr), align 2
  store i8 %op2222.i.i6847, ptr inttoptr (i64 1415659455207 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456435 to ptr), align 1
  %ld2251.i.i = load i8, ptr inttoptr (i64 1415659455206 to ptr), align 2
  %582 = and i8 %ld2251.i.i, 1
  %cmp2254.i.i.not = icmp eq i8 %582, 0
  br i1 %cmp2254.i.i.not, label %ifend2339.i.i, label %ifend2298.i.i

ifend2298.i.i:                                    ; preds = %ifend2211.i.i
  %ld2260.i.i = load i8, ptr inttoptr (i64 1415659455012 to ptr), align 4
  %583 = and i8 %ld2260.i.i, 31
  store i8 %583, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 %583, ptr inttoptr (i64 1415659456436 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456435 to ptr), align 1
  br label %ifend2339.i.i

ifend2339.i.i:                                    ; preds = %ifend2211.i.i, %ifend2298.i.i
  %vid1966.i.i.0 = phi i8 [ %583, %ifend2298.i.i ], [ 0, %ifend2211.i.i ]
  %component_id_id1966.i.i.0 = phi i64 [ 160, %ifend2298.i.i ], [ 0, %ifend2211.i.i ]
  %component_top_id_id1966.i.i.0 = phi i64 [ 3356952633707275056, %ifend2298.i.i ], [ 0, %ifend2211.i.i ]
  %ld2341.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %584 = and i8 %ld2341.i.i, 63
  %ld2345.i.i = load i8, ptr inttoptr (i64 1415659455042 to ptr), align 2
  %585 = and i8 %ld2345.i.i, 1
  %cmp2350.i.i = icmp eq i8 %584, %585
  %t2353.i.i = zext i1 %cmp2350.i.i to i8
  store i8 %t2353.i.i, ptr inttoptr (i64 1415659455208 to ptr), align 8
  store i8 %t2353.i.i, ptr inttoptr (i64 1415659455209 to ptr), align 1
  %ld2369.i.i = load i8, ptr inttoptr (i64 1415659455208 to ptr), align 8
  %586 = and i8 %ld2369.i.i, 1
  store i8 %586, ptr inttoptr (i64 1415659455210 to ptr), align 2
  store i8 %586, ptr inttoptr (i64 1415659455211 to ptr), align 1
  %ld2389.i.i = load i8, ptr inttoptr (i64 1415659455210 to ptr), align 2
  %587 = and i8 %ld2389.i.i, 1
  %588 = xor i8 %587, 1
  store i8 %588, ptr inttoptr (i64 1415659455212 to ptr), align 4
  store i8 %588, ptr inttoptr (i64 1415659455213 to ptr), align 1
  %ld2412.i.i = load i8, ptr inttoptr (i64 1415659455060 to ptr), align 4
  %589 = and i8 %ld2412.i.i, 63
  %cmp2416.i.i = icmp eq i8 %589, 0
  %t2419.i.i = zext i1 %cmp2416.i.i to i8
  store i8 %t2419.i.i, ptr inttoptr (i64 1415659455214 to ptr), align 2
  store i8 %t2419.i.i, ptr inttoptr (i64 1415659455215 to ptr), align 1
  %ld2435.i.i = load i8, ptr inttoptr (i64 1415659455214 to ptr), align 2
  %590 = and i8 %ld2435.i.i, 1
  store i8 %590, ptr inttoptr (i64 1415659455216 to ptr), align 16
  store i8 %590, ptr inttoptr (i64 1415659455217 to ptr), align 1
  %ld2455.i.i = load i8, ptr inttoptr (i64 1415659455216 to ptr), align 16
  %591 = and i8 %ld2455.i.i, 1
  %592 = xor i8 %591, 1
  store i8 %592, ptr inttoptr (i64 1415659455218 to ptr), align 2
  store i8 %592, ptr inttoptr (i64 1415659455219 to ptr), align 1
  %ld2478.i.i = load i32, ptr inttoptr (i64 1415659455044 to ptr), align 4
  store i32 %ld2478.i.i, ptr inttoptr (i64 1415659455220 to ptr), align 4
  store i32 %ld2478.i.i, ptr inttoptr (i64 1415659455224 to ptr), align 8
  %ld2498.i.i = load i32, ptr inttoptr (i64 1415659455220 to ptr), align 4
  %593 = lshr i32 %ld2498.i.i, 21
  %594 = trunc i32 %593 to i8
  %t2506.i.i = and i8 %594, 31
  store i8 %t2506.i.i, ptr inttoptr (i64 1415659455228 to ptr), align 4
  store i8 %t2506.i.i, ptr inttoptr (i64 1415659455229 to ptr), align 1
  %ld2522.i.i = load i8, ptr inttoptr (i64 1415659455228 to ptr), align 4
  %595 = and i8 %ld2522.i.i, 1
  store i8 %595, ptr inttoptr (i64 1415659455230 to ptr), align 2
  store i8 %595, ptr inttoptr (i64 1415659455231 to ptr), align 1
  %ld2543.i.i = load i8, ptr inttoptr (i64 1415659455228 to ptr), align 4
  %596 = shl i8 %ld2543.i.i, 2
  %597 = and i8 %596, 124
  %t2550.i.i = zext nneg i8 %597 to i32
  store i32 %t2550.i.i, ptr inttoptr (i64 1415659455232 to ptr), align 256
  store i32 %t2550.i.i, ptr inttoptr (i64 1415659455236 to ptr), align 4
  %ld2566.i.i = load i32, ptr inttoptr (i64 1415659455220 to ptr), align 4
  %598 = lshr i32 %ld2566.i.i, 16
  %599 = trunc i32 %598 to i8
  %t2574.i.i = and i8 %599, 31
  store i8 %t2574.i.i, ptr inttoptr (i64 1415659455240 to ptr), align 8
  store i8 %t2574.i.i, ptr inttoptr (i64 1415659455241 to ptr), align 1
  %ld2590.i.i = load i8, ptr inttoptr (i64 1415659455240 to ptr), align 8
  %600 = and i8 %ld2590.i.i, 31
  store i8 %600, ptr inttoptr (i64 1415659455242 to ptr), align 2
  store i8 %600, ptr inttoptr (i64 1415659455243 to ptr), align 1
  %ld2610.i.i = load i8, ptr inttoptr (i64 1415659455212 to ptr), align 4
  %601 = and i8 %ld2610.i.i, 1
  %cmp2616.i.i.not = icmp eq i8 %601, 0
  br i1 %cmp2616.i.i.not, label %t_else2620.i.i, label %t_end2621.i.i

t_else2620.i.i:                                   ; preds = %ifend2339.i.i
  %ld2623.i.i = load i8, ptr inttoptr (i64 1415659455242 to ptr), align 2
  %602 = and i8 %ld2623.i.i, 7
  %m2625.i.i = zext nneg i8 %602 to i64
  br label %t_end2621.i.i

t_end2621.i.i:                                    ; preds = %ifend2339.i.i, %t_else2620.i.i
  %cnd2630.i.i = phi i64 [ %m2625.i.i, %t_else2620.i.i ], [ 8, %ifend2339.i.i ]
  %cmp2632.i.i = icmp eq i64 %cnd2630.i.i, 0
  %t2638.i.i = zext i1 %cmp2632.i.i to i8
  store i8 %t2638.i.i, ptr inttoptr (i64 1415659455244 to ptr), align 4
  store i8 %t2638.i.i, ptr inttoptr (i64 1415659455245 to ptr), align 1
  %cmp2645.i.i = icmp eq i64 %cnd2630.i.i, 1
  %t2651.i.i = zext i1 %cmp2645.i.i to i8
  store i8 %t2651.i.i, ptr inttoptr (i64 1415659455246 to ptr), align 2
  store i8 %t2651.i.i, ptr inttoptr (i64 1415659455247 to ptr), align 1
  %cmp2658.i.i = icmp eq i64 %cnd2630.i.i, 2
  %t2664.i.i = zext i1 %cmp2658.i.i to i8
  store i8 %t2664.i.i, ptr inttoptr (i64 1415659457302 to ptr), align 2
  %cmp2666.i.i = icmp eq i64 %cnd2630.i.i, 3
  %t2672.i.i = zext i1 %cmp2666.i.i to i8
  store i8 %t2672.i.i, ptr inttoptr (i64 1415659457303 to ptr), align 1
  %cmp2674.i.i = icmp eq i64 %cnd2630.i.i, 4
  %t2680.i.i = zext i1 %cmp2674.i.i to i8
  store i8 %t2680.i.i, ptr inttoptr (i64 1415659457304 to ptr), align 8
  %cmp2682.i.i = icmp eq i64 %cnd2630.i.i, 5
  %t2688.i.i = zext i1 %cmp2682.i.i to i8
  store i8 %t2688.i.i, ptr inttoptr (i64 1415659457305 to ptr), align 1
  %cmp2690.i.i = icmp eq i64 %cnd2630.i.i, 6
  %t2696.i.i = zext i1 %cmp2690.i.i to i8
  store i8 %t2696.i.i, ptr inttoptr (i64 1415659457306 to ptr), align 2
  %cmp2698.i.i = icmp eq i64 %cnd2630.i.i, 7
  %t2704.i.i = zext i1 %cmp2698.i.i to i8
  store i8 %t2704.i.i, ptr inttoptr (i64 1415659457307 to ptr), align 1
  %ld2706.i.i = load i8, ptr inttoptr (i64 1415659455240 to ptr), align 8
  %603 = and i8 %ld2706.i.i, 31
  store i8 %603, ptr inttoptr (i64 1415659455248 to ptr), align 16
  store i8 %603, ptr inttoptr (i64 1415659455249 to ptr), align 1
  %ld2726.i.i = load i8, ptr inttoptr (i64 1415659455184 to ptr), align 16
  %604 = and i8 %ld2726.i.i, 1
  %cmp2729.i.i.not = icmp eq i8 %604, 0
  br i1 %cmp2729.i.i.not, label %ifend2814.i.i, label %then2732.i.i

then2732.i.i:                                     ; preds = %t_end2621.i.i
  %ld2735.i.i = load i8, ptr inttoptr (i64 1415659455248 to ptr), align 16
  %605 = and i8 %ld2735.i.i, 31
  %cmp2756.i.i.not = icmp eq i8 %vid1966.i.i.0, %605
  %or.cond7080 = select i1 %cmp2254.i.i.not, i1 true, i1 %cmp2756.i.i.not
  br i1 %or.cond7080, label %ifend2773.i.i, label %then2762.i.i

then2762.i.i:                                     ; preds = %then2732.i.i
  %z2752.i.i = zext nneg i8 %605 to i64
  %z2749.i.i = zext nneg i8 %vid1966.i.i.0 to i64
  store i64 %component_id_id1966.i.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 125, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1966.i.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 8646075408652802908, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 217, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z2749.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z2752.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend2773.i.i

ifend2773.i.i:                                    ; preds = %then2732.i.i, %then2762.i.i
  %op2782.i.i6848 = or i8 %605, %vid1966.i.i.0
  store i8 %605, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 %605, ptr inttoptr (i64 1415659456432 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456431 to ptr), align 1
  br label %ifend2814.i.i

ifend2814.i.i:                                    ; preds = %t_end2621.i.i, %ifend2773.i.i
  %vid1966.i.i.1 = phi i8 [ %op2782.i.i6848, %ifend2773.i.i ], [ %vid1966.i.i.0, %t_end2621.i.i ]
  %component_id_id1966.i.i.1 = phi i64 [ 125, %ifend2773.i.i ], [ %component_id_id1966.i.i.0, %t_end2621.i.i ]
  %component_top_id_id1966.i.i.1 = phi i64 [ 8646075408652802908, %ifend2773.i.i ], [ %component_top_id_id1966.i.i.0, %t_end2621.i.i ]
  %ld2816.i.i = load i8, ptr inttoptr (i64 1415659455240 to ptr), align 8
  %606 = and i8 %ld2816.i.i, 31
  store i8 %606, ptr inttoptr (i64 1415659455250 to ptr), align 2
  store i8 %606, ptr inttoptr (i64 1415659455251 to ptr), align 1
  %ld2836.i.i = load i8, ptr inttoptr (i64 1415659455110 to ptr), align 2
  %607 = and i8 %ld2836.i.i, 1
  %cmp2839.i.i.not = icmp eq i8 %607, 0
  br i1 %cmp2839.i.i.not, label %ifend2924.i.i, label %then2842.i.i

then2842.i.i:                                     ; preds = %ifend2814.i.i
  %ld2845.i.i = load i8, ptr inttoptr (i64 1415659455250 to ptr), align 2
  %608 = and i8 %ld2845.i.i, 31
  %cmp2853.i.i.not = icmp eq i64 %component_id_id1966.i.i.1, 0
  %cmp2866.i.i.not = icmp eq i8 %vid1966.i.i.1, %608
  %or.cond7081 = select i1 %cmp2853.i.i.not, i1 true, i1 %cmp2866.i.i.not
  br i1 %or.cond7081, label %ifend2883.i.i, label %then2872.i.i

then2872.i.i:                                     ; preds = %then2842.i.i
  %z2862.i.i = zext nneg i8 %608 to i64
  %z2859.i.i = zext nneg i8 %vid1966.i.i.1 to i64
  store i64 %component_id_id1966.i.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 90, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1966.i.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4400738755849479578, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 217, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z2859.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z2862.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend2883.i.i

ifend2883.i.i:                                    ; preds = %then2842.i.i, %then2872.i.i
  %op2892.i.i6849 = or i8 %608, %vid1966.i.i.1
  store i8 %608, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 %608, ptr inttoptr (i64 1415659456434 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456433 to ptr), align 1
  br label %ifend2924.i.i

ifend2924.i.i:                                    ; preds = %ifend2814.i.i, %ifend2883.i.i
  %vid1966.i.i.2 = phi i8 [ %op2892.i.i6849, %ifend2883.i.i ], [ %vid1966.i.i.1, %ifend2814.i.i ]
  %component_id_id1966.i.i.2 = phi i64 [ 90, %ifend2883.i.i ], [ %component_id_id1966.i.i.1, %ifend2814.i.i ]
  %component_top_id_id1966.i.i.2 = phi i64 [ 4400738755849479578, %ifend2883.i.i ], [ %component_top_id_id1966.i.i.1, %ifend2814.i.i ]
  %ld2926.i.i = load i8, ptr inttoptr (i64 1415659455240 to ptr), align 8
  %609 = shl i8 %ld2926.i.i, 2
  %610 = and i8 %609, 124
  %t2933.i.i = zext nneg i8 %610 to i32
  store i32 %t2933.i.i, ptr inttoptr (i64 1415659455252 to ptr), align 4
  store i32 %t2933.i.i, ptr inttoptr (i64 1415659455256 to ptr), align 8
  %ld2949.i.i = load i32, ptr inttoptr (i64 1415659455220 to ptr), align 4
  %611 = lshr i32 %ld2949.i.i, 11
  %612 = trunc i32 %611 to i8
  %t2957.i.i = and i8 %612, 31
  store i8 %t2957.i.i, ptr inttoptr (i64 1415659455260 to ptr), align 4
  store i8 %t2957.i.i, ptr inttoptr (i64 1415659455261 to ptr), align 1
  %ld2973.i.i = load i8, ptr inttoptr (i64 1415659455260 to ptr), align 4
  %613 = and i8 %ld2973.i.i, 31
  store i8 %613, ptr inttoptr (i64 1415659455262 to ptr), align 2
  store i8 %613, ptr inttoptr (i64 1415659455263 to ptr), align 1
  %ld2993.i.i = load i8, ptr inttoptr (i64 1415659455262 to ptr), align 2
  %614 = and i8 %ld2993.i.i, 1
  store i8 %614, ptr inttoptr (i64 1415659455264 to ptr), align 32
  store i8 %614, ptr inttoptr (i64 1415659455265 to ptr), align 1
  %ld3016.i.i = load i8, ptr inttoptr (i64 1415659455264 to ptr), align 32
  %615 = and i8 %ld3016.i.i, 1
  %t3030.i.i = xor i8 %615, 1
  store i8 %t3030.i.i, ptr inttoptr (i64 1415659455266 to ptr), align 2
  store i8 %t3030.i.i, ptr inttoptr (i64 1415659455267 to ptr), align 1
  store i8 %615, ptr inttoptr (i64 1415659455268 to ptr), align 4
  store i8 %615, ptr inttoptr (i64 1415659455269 to ptr), align 1
  %ld3052.i.i = load i8, ptr inttoptr (i64 1415659455260 to ptr), align 4
  %616 = and i8 %ld3052.i.i, 31
  store i8 %616, ptr inttoptr (i64 1415659455270 to ptr), align 2
  store i8 %616, ptr inttoptr (i64 1415659455271 to ptr), align 1
  %ld3072.i.i = load i8, ptr inttoptr (i64 1415659455260 to ptr), align 4
  %617 = and i8 %ld3072.i.i, 31
  store i8 %617, ptr inttoptr (i64 1415659455272 to ptr), align 8
  store i8 %617, ptr inttoptr (i64 1415659455273 to ptr), align 1
  %ld3092.i.i = load i8, ptr inttoptr (i64 1415659455260 to ptr), align 4
  %618 = and i8 %ld3092.i.i, 31
  store i8 %618, ptr inttoptr (i64 1415659455274 to ptr), align 2
  store i8 %618, ptr inttoptr (i64 1415659455275 to ptr), align 1
  %ld3112.i.i = load i8, ptr inttoptr (i64 1415659455260 to ptr), align 4
  %619 = and i8 %ld3112.i.i, 31
  store i8 %619, ptr inttoptr (i64 1415659455276 to ptr), align 4
  store i8 %619, ptr inttoptr (i64 1415659455277 to ptr), align 1
  %ld3132.i.i = load i8, ptr inttoptr (i64 1415659455194 to ptr), align 2
  %620 = and i8 %ld3132.i.i, 1
  %cmp3135.i.i.not = icmp eq i8 %620, 0
  br i1 %cmp3135.i.i.not, label %ifend3220.i.i, label %then3138.i.i

then3138.i.i:                                     ; preds = %ifend2924.i.i
  %ld3141.i.i = load i8, ptr inttoptr (i64 1415659455276 to ptr), align 4
  %621 = and i8 %ld3141.i.i, 31
  %cmp3149.i.i.not = icmp eq i64 %component_id_id1966.i.i.2, 0
  %cmp3162.i.i.not = icmp eq i8 %vid1966.i.i.2, %621
  %or.cond7082 = select i1 %cmp3149.i.i.not, i1 true, i1 %cmp3162.i.i.not
  br i1 %or.cond7082, label %ifend3179.i.i, label %then3168.i.i

then3168.i.i:                                     ; preds = %then3138.i.i
  %z3158.i.i = zext nneg i8 %621 to i64
  %z3155.i.i = zext nneg i8 %vid1966.i.i.2 to i64
  store i64 %component_id_id1966.i.i.2, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 211, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1966.i.i.2, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 904516735847590490, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 217, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z3155.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z3158.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend3179.i.i

ifend3179.i.i:                                    ; preds = %then3138.i.i, %then3168.i.i
  %op3188.i.i6850 = or i8 %621, %vid1966.i.i.2
  store i8 %621, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 %621, ptr inttoptr (i64 1415659456438 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456437 to ptr), align 1
  br label %ifend3220.i.i

ifend3220.i.i:                                    ; preds = %ifend2924.i.i, %ifend3179.i.i
  %vid1966.i.i.3 = phi i8 [ %op3188.i.i6850, %ifend3179.i.i ], [ %vid1966.i.i.2, %ifend2924.i.i ]
  %component_id_id1966.i.i.3 = phi i64 [ 211, %ifend3179.i.i ], [ %component_id_id1966.i.i.2, %ifend2924.i.i ]
  %component_top_id_id1966.i.i.3 = phi i64 [ 904516735847590490, %ifend3179.i.i ], [ %component_top_id_id1966.i.i.2, %ifend2924.i.i ]
  %ld3222.i.i = load i32, ptr inttoptr (i64 1415659455220 to ptr), align 4
  %622 = lshr i32 %ld3222.i.i, 6
  %623 = trunc i32 %622 to i8
  %t3230.i.i = and i8 %623, 31
  store i8 %t3230.i.i, ptr inttoptr (i64 1415659455278 to ptr), align 2
  store i8 %t3230.i.i, ptr inttoptr (i64 1415659455279 to ptr), align 1
  %ld3246.i.i = load i8, ptr inttoptr (i64 1415659455278 to ptr), align 2
  %624 = and i8 %ld3246.i.i, 31
  store i8 %624, ptr inttoptr (i64 1415659455280 to ptr), align 16
  store i8 %624, ptr inttoptr (i64 1415659455281 to ptr), align 1
  %ld3266.i.i = load i8, ptr inttoptr (i64 1415659455278 to ptr), align 2
  %625 = and i8 %ld3266.i.i, 31
  store i8 %625, ptr inttoptr (i64 1415659455282 to ptr), align 2
  store i8 %625, ptr inttoptr (i64 1415659455283 to ptr), align 1
  %ld3286.i.i = load i8, ptr inttoptr (i64 1415659455282 to ptr), align 2
  %626 = and i8 %ld3286.i.i, 1
  store i8 %626, ptr inttoptr (i64 1415659455284 to ptr), align 4
  store i8 %626, ptr inttoptr (i64 1415659455285 to ptr), align 1
  %ld3309.i.i = load i8, ptr inttoptr (i64 1415659455278 to ptr), align 2
  %627 = and i8 %ld3309.i.i, 31
  store i8 %627, ptr inttoptr (i64 1415659455286 to ptr), align 2
  store i8 %627, ptr inttoptr (i64 1415659455287 to ptr), align 1
  %ld3329.i.i = load i8, ptr inttoptr (i64 1415659455286 to ptr), align 2
  %628 = lshr i8 %ld3329.i.i, 3
  %629 = and i8 %628, 3
  store i8 %629, ptr inttoptr (i64 1415659455288 to ptr), align 8
  store i8 %629, ptr inttoptr (i64 1415659455289 to ptr), align 1
  %ld3353.i.i = load i32, ptr inttoptr (i64 1415659455220 to ptr), align 4
  %630 = and i32 %ld3353.i.i, 67108863
  store i32 %630, ptr inttoptr (i64 1415659455290 to ptr), align 2
  store i32 %630, ptr inttoptr (i64 1415659455294 to ptr), align 2
  %ld3376.i.i = load i32, ptr inttoptr (i64 1415659455290 to ptr), align 2
  %631 = and i32 %ld3376.i.i, 67108863
  store i32 %631, ptr inttoptr (i64 1415659455298 to ptr), align 2
  store i32 %631, ptr inttoptr (i64 1415659455302 to ptr), align 2
  %ld3396.i.i = load i32, ptr inttoptr (i64 1415659455298 to ptr), align 2
  %632 = shl i32 %ld3396.i.i, 2
  %633 = and i32 %632, 268435452
  store i32 %633, ptr inttoptr (i64 1415659455306 to ptr), align 2
  store i32 %633, ptr inttoptr (i64 1415659455310 to ptr), align 2
  store i32 0, ptr inttoptr (i64 1415659455891 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455890 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659455895 to ptr), align 1
  %ld3429.i.i = load i8, ptr inttoptr (i64 1415659455204 to ptr), align 4
  %634 = and i8 %ld3429.i.i, 1
  %cmp3432.i.i.not = icmp eq i8 %634, 0
  br i1 %cmp3432.i.i.not, label %ifend3517.i.i, label %ifend3476.i.i

ifend3476.i.i:                                    ; preds = %ifend3220.i.i
  %ld3438.i.i = load i32, ptr inttoptr (i64 1415659455306 to ptr), align 2
  store i32 %ld3438.i.i, ptr inttoptr (i64 1415659455891 to ptr), align 1
  store i32 %ld3438.i.i, ptr inttoptr (i64 1415659455896 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659455890 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455895 to ptr), align 1
  br label %ifend3517.i.i

ifend3517.i.i:                                    ; preds = %ifend3220.i.i, %ifend3476.i.i
  %vid1427.i.i.0 = phi i32 [ %ld3438.i.i, %ifend3476.i.i ], [ 0, %ifend3220.i.i ]
  %component_id_id1427.i.i.0 = phi i64 [ 164, %ifend3476.i.i ], [ 0, %ifend3220.i.i ]
  %component_top_id_id1427.i.i.0 = phi i64 [ 3356952633707275056, %ifend3476.i.i ], [ 0, %ifend3220.i.i ]
  %ld3519.i.i = load i32, ptr inttoptr (i64 1415659455220 to ptr), align 4
  %t3526.i.i = trunc i32 %ld3519.i.i to i16
  store i16 %t3526.i.i, ptr inttoptr (i64 1415659455314 to ptr), align 2
  store i16 %t3526.i.i, ptr inttoptr (i64 1415659455316 to ptr), align 4
  %ld3542.i.i = load i16, ptr inttoptr (i64 1415659455314 to ptr), align 2
  store i16 %ld3542.i.i, ptr inttoptr (i64 1415659455318 to ptr), align 2
  store i16 %ld3542.i.i, ptr inttoptr (i64 1415659455320 to ptr), align 8
  %ld3562.i.i = load i16, ptr inttoptr (i64 1415659455318 to ptr), align 2
  store i16 %ld3562.i.i, ptr inttoptr (i64 1415659455322 to ptr), align 2
  store i16 %ld3562.i.i, ptr inttoptr (i64 1415659455324 to ptr), align 4
  %ld3582.i.i = load i16, ptr inttoptr (i64 1415659455322 to ptr), align 2
  %z3583.i.i = zext i16 %ld3582.i.i to i32
  %ld3586.i.i = load i16, ptr inttoptr (i64 1415659454748 to ptr), align 4
  %z3587.i.i = zext i16 %ld3586.i.i to i32
  %shl3590.i.i = shl nuw i32 %z3587.i.i, 16
  %op3594.i.i = or disjoint i32 %shl3590.i.i, %z3583.i.i
  store i32 %op3594.i.i, ptr inttoptr (i64 1415659455326 to ptr), align 2
  store i32 %op3594.i.i, ptr inttoptr (i64 1415659455330 to ptr), align 2
  %ld3613.i.i = load i16, ptr inttoptr (i64 1415659455322 to ptr), align 2
  %635 = lshr i16 %ld3613.i.i, 15
  %t3621.i.i = trunc nuw nsw i16 %635 to i8
  store i8 %t3621.i.i, ptr inttoptr (i64 1415659455334 to ptr), align 2
  store i8 %t3621.i.i, ptr inttoptr (i64 1415659455335 to ptr), align 1
  %ld3637.i.i = load i8, ptr inttoptr (i64 1415659455334 to ptr), align 2
  %636 = and i8 %ld3637.i.i, 1
  %cmp3643.i.i = icmp eq i8 %636, 0
  br i1 %cmp3643.i.i, label %t_then3646.i.i, label %t_else3647.i.i

t_then3646.i.i:                                   ; preds = %ifend3517.i.i
  %ld3650.i.i = load i16, ptr inttoptr (i64 1415659455322 to ptr), align 2
  %637 = zext i16 %ld3650.i.i to i32
  br label %t_end3648.i.i

t_else3647.i.i:                                   ; preds = %ifend3517.i.i
  %ld3654.i.i = load i32, ptr inttoptr (i64 1415659455326 to ptr), align 2
  br label %t_end3648.i.i

t_end3648.i.i:                                    ; preds = %t_else3647.i.i, %t_then3646.i.i
  %cnd3659.i.i = phi i32 [ %637, %t_then3646.i.i ], [ %ld3654.i.i, %t_else3647.i.i ]
  store i32 %cnd3659.i.i, ptr inttoptr (i64 1415659455336 to ptr), align 8
  store i32 %cnd3659.i.i, ptr inttoptr (i64 1415659455340 to ptr), align 4
  %ld3677.i.i = load i32, ptr inttoptr (i64 1415659455336 to ptr), align 8
  %shl3681.i.i = shl i32 %ld3677.i.i, 2
  store i32 %shl3681.i.i, ptr inttoptr (i64 1415659455344 to ptr), align 16
  store i32 %shl3681.i.i, ptr inttoptr (i64 1415659455348 to ptr), align 4
  %ld3700.i.i = load i16, ptr inttoptr (i64 1415659455314 to ptr), align 2
  store i16 %ld3700.i.i, ptr inttoptr (i64 1415659455352 to ptr), align 8
  store i16 %ld3700.i.i, ptr inttoptr (i64 1415659455354 to ptr), align 2
  %ld3720.i.i = load i16, ptr inttoptr (i64 1415659455352 to ptr), align 8
  store i16 %ld3720.i.i, ptr inttoptr (i64 1415659455356 to ptr), align 4
  store i16 %ld3720.i.i, ptr inttoptr (i64 1415659455358 to ptr), align 2
  %ld3740.i.i = load i16, ptr inttoptr (i64 1415659455356 to ptr), align 4
  %z3741.i.i = zext i16 %ld3740.i.i to i32
  %ld3744.i.i = load i16, ptr inttoptr (i64 1415659454752 to ptr), align 32
  %z3745.i.i = zext i16 %ld3744.i.i to i32
  %shl3748.i.i = shl nuw i32 %z3745.i.i, 16
  %op3752.i.i = or disjoint i32 %shl3748.i.i, %z3741.i.i
  store i32 %op3752.i.i, ptr inttoptr (i64 1415659455360 to ptr), align 128
  store i32 %op3752.i.i, ptr inttoptr (i64 1415659455364 to ptr), align 4
  %ld3771.i.i = load i16, ptr inttoptr (i64 1415659455356 to ptr), align 4
  %638 = lshr i16 %ld3771.i.i, 15
  %t3779.i.i = trunc nuw nsw i16 %638 to i8
  store i8 %t3779.i.i, ptr inttoptr (i64 1415659455368 to ptr), align 8
  store i8 %t3779.i.i, ptr inttoptr (i64 1415659455369 to ptr), align 1
  %ld3795.i.i = load i8, ptr inttoptr (i64 1415659455368 to ptr), align 8
  %639 = and i8 %ld3795.i.i, 1
  %cmp3801.i.i = icmp eq i8 %639, 0
  br i1 %cmp3801.i.i, label %t_then3804.i.i, label %t_else3805.i.i

t_then3804.i.i:                                   ; preds = %t_end3648.i.i
  %ld3808.i.i = load i16, ptr inttoptr (i64 1415659455356 to ptr), align 4
  %640 = zext i16 %ld3808.i.i to i32
  br label %t_end3806.i.i

t_else3805.i.i:                                   ; preds = %t_end3648.i.i
  %ld3812.i.i = load i32, ptr inttoptr (i64 1415659455360 to ptr), align 128
  br label %t_end3806.i.i

t_end3806.i.i:                                    ; preds = %t_else3805.i.i, %t_then3804.i.i
  %cnd3817.i.i = phi i32 [ %640, %t_then3804.i.i ], [ %ld3812.i.i, %t_else3805.i.i ]
  store i32 %cnd3817.i.i, ptr inttoptr (i64 1415659455370 to ptr), align 2
  store i32 %cnd3817.i.i, ptr inttoptr (i64 1415659455374 to ptr), align 2
  %ld3835.i.i = load i32, ptr inttoptr (i64 1415659455370 to ptr), align 2
  %shl3839.i.i = shl i32 %ld3835.i.i, 2
  store i32 %shl3839.i.i, ptr inttoptr (i64 1415659455378 to ptr), align 2
  store i32 %shl3839.i.i, ptr inttoptr (i64 1415659455382 to ptr), align 2
  %ld3858.i.i = load i16, ptr inttoptr (i64 1415659455314 to ptr), align 2
  store i16 %ld3858.i.i, ptr inttoptr (i64 1415659455386 to ptr), align 2
  store i16 %ld3858.i.i, ptr inttoptr (i64 1415659455388 to ptr), align 4
  %ld3878.i.i = load i16, ptr inttoptr (i64 1415659455386 to ptr), align 2
  store i16 %ld3878.i.i, ptr inttoptr (i64 1415659455390 to ptr), align 2
  store i16 %ld3878.i.i, ptr inttoptr (i64 1415659455392 to ptr), align 32
  %ld3898.i.i = load i16, ptr inttoptr (i64 1415659455390 to ptr), align 2
  %z3899.i.i = zext i16 %ld3898.i.i to i32
  %ld3902.i.i = load i16, ptr inttoptr (i64 1415659454768 to ptr), align 16
  %z3903.i.i = zext i16 %ld3902.i.i to i32
  %shl3906.i.i = shl nuw i32 %z3903.i.i, 16
  %op3910.i.i = or disjoint i32 %shl3906.i.i, %z3899.i.i
  store i32 %op3910.i.i, ptr inttoptr (i64 1415659455394 to ptr), align 2
  store i32 %op3910.i.i, ptr inttoptr (i64 1415659455398 to ptr), align 2
  %ld3929.i.i = load i16, ptr inttoptr (i64 1415659455390 to ptr), align 2
  %641 = lshr i16 %ld3929.i.i, 15
  %t3937.i.i = trunc nuw nsw i16 %641 to i8
  store i8 %t3937.i.i, ptr inttoptr (i64 1415659455402 to ptr), align 2
  store i8 %t3937.i.i, ptr inttoptr (i64 1415659455403 to ptr), align 1
  %ld3953.i.i = load i8, ptr inttoptr (i64 1415659455402 to ptr), align 2
  %642 = and i8 %ld3953.i.i, 1
  %cmp3959.i.i = icmp eq i8 %642, 0
  br i1 %cmp3959.i.i, label %t_then3962.i.i, label %t_else3963.i.i

t_then3962.i.i:                                   ; preds = %t_end3806.i.i
  %ld3966.i.i = load i16, ptr inttoptr (i64 1415659455390 to ptr), align 2
  %643 = zext i16 %ld3966.i.i to i32
  br label %t_end3964.i.i

t_else3963.i.i:                                   ; preds = %t_end3806.i.i
  %ld3970.i.i = load i32, ptr inttoptr (i64 1415659455394 to ptr), align 2
  br label %t_end3964.i.i

t_end3964.i.i:                                    ; preds = %t_else3963.i.i, %t_then3962.i.i
  %cnd3975.i.i = phi i32 [ %643, %t_then3962.i.i ], [ %ld3970.i.i, %t_else3963.i.i ]
  store i32 %cnd3975.i.i, ptr inttoptr (i64 1415659455404 to ptr), align 4
  store i32 %cnd3975.i.i, ptr inttoptr (i64 1415659455408 to ptr), align 16
  %ld3993.i.i = load i16, ptr inttoptr (i64 1415659455314 to ptr), align 2
  store i16 %ld3993.i.i, ptr inttoptr (i64 1415659455412 to ptr), align 4
  store i16 %ld3993.i.i, ptr inttoptr (i64 1415659455414 to ptr), align 2
  %ld4013.i.i = load i16, ptr inttoptr (i64 1415659455412 to ptr), align 4
  store i16 %ld4013.i.i, ptr inttoptr (i64 1415659455416 to ptr), align 8
  store i16 %ld4013.i.i, ptr inttoptr (i64 1415659455418 to ptr), align 2
  %ld4033.i.i = load i16, ptr inttoptr (i64 1415659455416 to ptr), align 8
  %z4034.i.i = zext i16 %ld4033.i.i to i32
  %ld4037.i.i = load i16, ptr inttoptr (i64 1415659454772 to ptr), align 4
  %z4038.i.i = zext i16 %ld4037.i.i to i32
  %shl4041.i.i = shl nuw i32 %z4038.i.i, 16
  %op4045.i.i = or disjoint i32 %shl4041.i.i, %z4034.i.i
  store i32 %op4045.i.i, ptr inttoptr (i64 1415659455420 to ptr), align 4
  store i32 %op4045.i.i, ptr inttoptr (i64 1415659455424 to ptr), align 64
  %ld4064.i.i = load i16, ptr inttoptr (i64 1415659455416 to ptr), align 8
  %644 = lshr i16 %ld4064.i.i, 15
  %t4072.i.i = trunc nuw nsw i16 %644 to i8
  store i8 %t4072.i.i, ptr inttoptr (i64 1415659455428 to ptr), align 4
  store i8 %t4072.i.i, ptr inttoptr (i64 1415659455429 to ptr), align 1
  %ld4088.i.i = load i8, ptr inttoptr (i64 1415659455428 to ptr), align 4
  %645 = and i8 %ld4088.i.i, 1
  %cmp4094.i.i = icmp eq i8 %645, 0
  br i1 %cmp4094.i.i, label %t_then4097.i.i, label %t_else4098.i.i

t_then4097.i.i:                                   ; preds = %t_end3964.i.i
  %ld4101.i.i = load i16, ptr inttoptr (i64 1415659455416 to ptr), align 8
  %646 = zext i16 %ld4101.i.i to i32
  br label %t_end4099.i.i

t_else4098.i.i:                                   ; preds = %t_end3964.i.i
  %ld4105.i.i = load i32, ptr inttoptr (i64 1415659455420 to ptr), align 4
  br label %t_end4099.i.i

t_end4099.i.i:                                    ; preds = %t_else4098.i.i, %t_then4097.i.i
  %cnd4110.i.i = phi i32 [ %646, %t_then4097.i.i ], [ %ld4105.i.i, %t_else4098.i.i ]
  store i32 %cnd4110.i.i, ptr inttoptr (i64 1415659455430 to ptr), align 2
  store i32 %cnd4110.i.i, ptr inttoptr (i64 1415659455434 to ptr), align 2
  %ld4128.i.i = load i16, ptr inttoptr (i64 1415659455412 to ptr), align 4
  %z4129.i.i = zext i16 %ld4128.i.i to i32
  %shl4132.i.i = shl nuw i32 %z4129.i.i, 16
  store i32 %shl4132.i.i, ptr inttoptr (i64 1415659455438 to ptr), align 2
  store i32 %shl4132.i.i, ptr inttoptr (i64 1415659455442 to ptr), align 2
  store i32 0, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456907 to ptr), align 1
  %ld4161.i.i = load i8, ptr inttoptr (i64 1415659455126 to ptr), align 2
  %647 = and i8 %ld4161.i.i, 1
  %cmp4164.i.i.not = icmp eq i8 %647, 0
  br i1 %cmp4164.i.i.not, label %ifend4249.i.i, label %ifend4208.i.i

ifend4208.i.i:                                    ; preds = %t_end4099.i.i
  %ld4170.i.i = load i32, ptr inttoptr (i64 1415659455438 to ptr), align 2
  store i32 %ld4170.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld4170.i.i, ptr inttoptr (i64 1415659456908 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456907 to ptr), align 1
  br label %ifend4249.i.i

ifend4249.i.i:                                    ; preds = %t_end4099.i.i, %ifend4208.i.i
  %vid2314.i.i.0 = phi i32 [ %ld4170.i.i, %ifend4208.i.i ], [ 0, %t_end4099.i.i ]
  %component_id_id2314.i.i.0 = phi i64 [ 97, %ifend4208.i.i ], [ 0, %t_end4099.i.i ]
  %component_top_id_id2314.i.i.0 = phi i64 [ 4400738755849479578, %ifend4208.i.i ], [ 0, %t_end4099.i.i ]
  %ld4251.i.i = load i32, ptr inttoptr (i64 1415659455220 to ptr), align 4
  %648 = trunc i32 %ld4251.i.i to i8
  %t4258.i.i = and i8 %648, 63
  store i8 %t4258.i.i, ptr inttoptr (i64 1415659455446 to ptr), align 2
  store i8 %t4258.i.i, ptr inttoptr (i64 1415659455447 to ptr), align 1
  %ld4274.i.i = load i8, ptr inttoptr (i64 1415659455446 to ptr), align 2
  %649 = and i8 %ld4274.i.i, 63
  store i8 %649, ptr inttoptr (i64 1415659455448 to ptr), align 8
  store i8 %649, ptr inttoptr (i64 1415659455449 to ptr), align 1
  %ld4294.i.i = load i8, ptr inttoptr (i64 1415659455448 to ptr), align 8
  %650 = and i8 %ld4294.i.i, 7
  store i8 %650, ptr inttoptr (i64 1415659455450 to ptr), align 2
  store i8 %650, ptr inttoptr (i64 1415659455451 to ptr), align 1
  %ld4315.i.i = load i8, ptr inttoptr (i64 1415659455448 to ptr), align 8
  %651 = lshr i8 %ld4315.i.i, 3
  %652 = and i8 %651, 7
  store i8 %652, ptr inttoptr (i64 1415659455452 to ptr), align 4
  store i8 %652, ptr inttoptr (i64 1415659455453 to ptr), align 1
  %ld4341.i.i = load i8, ptr inttoptr (i64 1415659455218 to ptr), align 2
  %653 = and i8 %ld4341.i.i, 1
  %cmp4347.i.i.not = icmp eq i8 %653, 0
  br i1 %cmp4347.i.i.not, label %t_else4351.i.i, label %t_end4352.i.i

t_else4351.i.i:                                   ; preds = %ifend4249.i.i
  %ld4354.i.i = load i8, ptr inttoptr (i64 1415659455452 to ptr), align 4
  %654 = and i8 %ld4354.i.i, 7
  %m4356.i.i = zext nneg i8 %654 to i64
  br label %t_end4352.i.i

t_end4352.i.i:                                    ; preds = %ifend4249.i.i, %t_else4351.i.i
  %cnd4361.i.i = phi i64 [ %m4356.i.i, %t_else4351.i.i ], [ 8, %ifend4249.i.i ]
  %cmp4363.i.i = icmp eq i64 %cnd4361.i.i, 0
  %t4369.i.i = zext i1 %cmp4363.i.i to i8
  store i8 %t4369.i.i, ptr inttoptr (i64 1415659455454 to ptr), align 2
  store i8 %t4369.i.i, ptr inttoptr (i64 1415659455455 to ptr), align 1
  %cmp4376.i.i = icmp eq i64 %cnd4361.i.i, 1
  %t4382.i.i = zext i1 %cmp4376.i.i to i8
  store i8 %t4382.i.i, ptr inttoptr (i64 1415659455456 to ptr), align 32
  store i8 %t4382.i.i, ptr inttoptr (i64 1415659455457 to ptr), align 1
  %cmp4389.i.i = icmp eq i64 %cnd4361.i.i, 2
  %t4395.i.i = zext i1 %cmp4389.i.i to i8
  store i8 %t4395.i.i, ptr inttoptr (i64 1415659455458 to ptr), align 2
  store i8 %t4395.i.i, ptr inttoptr (i64 1415659455459 to ptr), align 1
  %cmp4402.i.i = icmp eq i64 %cnd4361.i.i, 3
  %t4408.i.i = zext i1 %cmp4402.i.i to i8
  store i8 %t4408.i.i, ptr inttoptr (i64 1415659455460 to ptr), align 4
  store i8 %t4408.i.i, ptr inttoptr (i64 1415659455461 to ptr), align 1
  %cmp4415.i.i = icmp eq i64 %cnd4361.i.i, 4
  %t4421.i.i = zext i1 %cmp4415.i.i to i8
  store i8 %t4421.i.i, ptr inttoptr (i64 1415659455462 to ptr), align 2
  store i8 %t4421.i.i, ptr inttoptr (i64 1415659455463 to ptr), align 1
  %cmp4428.i.i = icmp eq i64 %cnd4361.i.i, 5
  %t4434.i.i = zext i1 %cmp4428.i.i to i8
  store i8 %t4434.i.i, ptr inttoptr (i64 1415659455464 to ptr), align 8
  store i8 %t4434.i.i, ptr inttoptr (i64 1415659455465 to ptr), align 1
  %cmp4441.i.i = icmp eq i64 %cnd4361.i.i, 6
  %t4447.i.i = zext i1 %cmp4441.i.i to i8
  store i8 %t4447.i.i, ptr inttoptr (i64 1415659455466 to ptr), align 2
  store i8 %t4447.i.i, ptr inttoptr (i64 1415659455467 to ptr), align 1
  %cmp4454.i.i = icmp eq i64 %cnd4361.i.i, 7
  %t4460.i.i = zext i1 %cmp4454.i.i to i8
  store i8 %t4460.i.i, ptr inttoptr (i64 1415659455468 to ptr), align 4
  store i8 %t4460.i.i, ptr inttoptr (i64 1415659455469 to ptr), align 1
  %ld4467.i.i = load i8, ptr inttoptr (i64 1415659455218 to ptr), align 2
  %655 = and i8 %ld4467.i.i, 1
  %cmp4473.i.i.not = icmp eq i8 %655, 0
  br i1 %cmp4473.i.i.not, label %t_else4477.i.i, label %t_end4478.i.i

t_else4477.i.i:                                   ; preds = %t_end4352.i.i
  %ld4480.i.i = load i8, ptr inttoptr (i64 1415659455450 to ptr), align 2
  %656 = and i8 %ld4480.i.i, 7
  %m4482.i.i = zext nneg i8 %656 to i64
  br label %t_end4478.i.i

t_end4478.i.i:                                    ; preds = %t_end4352.i.i, %t_else4477.i.i
  %cnd4487.i.i = phi i64 [ %m4482.i.i, %t_else4477.i.i ], [ 8, %t_end4352.i.i ]
  %cmp4489.i.i = icmp eq i64 %cnd4487.i.i, 0
  %t4495.i.i = zext i1 %cmp4489.i.i to i8
  store i8 %t4495.i.i, ptr inttoptr (i64 1415659455470 to ptr), align 2
  store i8 %t4495.i.i, ptr inttoptr (i64 1415659455471 to ptr), align 1
  %cmp4502.i.i = icmp eq i64 %cnd4487.i.i, 1
  %t4508.i.i = zext i1 %cmp4502.i.i to i8
  store i8 %t4508.i.i, ptr inttoptr (i64 1415659455472 to ptr), align 16
  store i8 %t4508.i.i, ptr inttoptr (i64 1415659455473 to ptr), align 1
  %cmp4515.i.i = icmp eq i64 %cnd4487.i.i, 2
  %t4521.i.i = zext i1 %cmp4515.i.i to i8
  store i8 %t4521.i.i, ptr inttoptr (i64 1415659455474 to ptr), align 2
  store i8 %t4521.i.i, ptr inttoptr (i64 1415659455475 to ptr), align 1
  %cmp4528.i.i = icmp eq i64 %cnd4487.i.i, 3
  %t4534.i.i = zext i1 %cmp4528.i.i to i8
  store i8 %t4534.i.i, ptr inttoptr (i64 1415659455476 to ptr), align 4
  store i8 %t4534.i.i, ptr inttoptr (i64 1415659455477 to ptr), align 1
  %cmp4541.i.i = icmp eq i64 %cnd4487.i.i, 4
  %t4547.i.i = zext i1 %cmp4541.i.i to i8
  store i8 %t4547.i.i, ptr inttoptr (i64 1415659455478 to ptr), align 2
  store i8 %t4547.i.i, ptr inttoptr (i64 1415659455479 to ptr), align 1
  %cmp4554.i.i = icmp eq i64 %cnd4487.i.i, 5
  %t4560.i.i = zext i1 %cmp4554.i.i to i8
  store i8 %t4560.i.i, ptr inttoptr (i64 1415659455480 to ptr), align 8
  store i8 %t4560.i.i, ptr inttoptr (i64 1415659455481 to ptr), align 1
  %cmp4567.i.i = icmp eq i64 %cnd4487.i.i, 6
  %t4573.i.i = zext i1 %cmp4567.i.i to i8
  store i8 %t4573.i.i, ptr inttoptr (i64 1415659455482 to ptr), align 2
  store i8 %t4573.i.i, ptr inttoptr (i64 1415659455483 to ptr), align 1
  %cmp4580.i.i = icmp eq i64 %cnd4487.i.i, 7
  %t4586.i.i = zext i1 %cmp4580.i.i to i8
  store i8 %t4586.i.i, ptr inttoptr (i64 1415659455484 to ptr), align 4
  store i8 %t4586.i.i, ptr inttoptr (i64 1415659455485 to ptr), align 1
  %ld4593.i.i = load i8, ptr inttoptr (i64 1415659455484 to ptr), align 4
  %ld4597.i.i = load i8, ptr inttoptr (i64 1415659455462 to ptr), align 2
  %657 = and i8 %ld4593.i.i, 1
  %op4602.i.i6851 = and i8 %657, %ld4597.i.i
  store i8 %op4602.i.i6851, ptr inttoptr (i64 1415659455486 to ptr), align 2
  store i8 %op4602.i.i6851, ptr inttoptr (i64 1415659455487 to ptr), align 1
  %ld4621.i.i = load i8, ptr inttoptr (i64 1415659455484 to ptr), align 4
  %ld4625.i.i = load i8, ptr inttoptr (i64 1415659455454 to ptr), align 2
  %658 = and i8 %ld4621.i.i, 1
  %op4630.i.i6852 = and i8 %658, %ld4625.i.i
  store i8 %op4630.i.i6852, ptr inttoptr (i64 1415659455488 to ptr), align 1024
  store i8 %op4630.i.i6852, ptr inttoptr (i64 1415659455489 to ptr), align 1
  %ld4649.i.i = load i8, ptr inttoptr (i64 1415659455482 to ptr), align 2
  %ld4653.i.i = load i8, ptr inttoptr (i64 1415659455462 to ptr), align 2
  %659 = and i8 %ld4649.i.i, 1
  %op4658.i.i6853 = and i8 %659, %ld4653.i.i
  store i8 %op4658.i.i6853, ptr inttoptr (i64 1415659455490 to ptr), align 2
  store i8 %op4658.i.i6853, ptr inttoptr (i64 1415659455491 to ptr), align 1
  %ld4677.i.i = load i8, ptr inttoptr (i64 1415659455482 to ptr), align 2
  %ld4681.i.i = load i8, ptr inttoptr (i64 1415659455454 to ptr), align 2
  %660 = and i8 %ld4677.i.i, 1
  %op4686.i.i6854 = and i8 %660, %ld4681.i.i
  store i8 %op4686.i.i6854, ptr inttoptr (i64 1415659455492 to ptr), align 4
  store i8 %op4686.i.i6854, ptr inttoptr (i64 1415659455493 to ptr), align 1
  %ld4705.i.i = load i8, ptr inttoptr (i64 1415659455480 to ptr), align 8
  %ld4709.i.i = load i8, ptr inttoptr (i64 1415659455462 to ptr), align 2
  %661 = and i8 %ld4705.i.i, 1
  %op4714.i.i6855 = and i8 %661, %ld4709.i.i
  store i8 %op4714.i.i6855, ptr inttoptr (i64 1415659455494 to ptr), align 2
  store i8 %op4714.i.i6855, ptr inttoptr (i64 1415659455495 to ptr), align 1
  %ld4733.i.i = load i8, ptr inttoptr (i64 1415659455480 to ptr), align 8
  %ld4737.i.i = load i8, ptr inttoptr (i64 1415659455456 to ptr), align 32
  %662 = and i8 %ld4733.i.i, 1
  %op4742.i.i6856 = and i8 %662, %ld4737.i.i
  store i8 %op4742.i.i6856, ptr inttoptr (i64 1415659455496 to ptr), align 8
  store i8 %op4742.i.i6856, ptr inttoptr (i64 1415659455497 to ptr), align 1
  %ld4761.i.i = load i8, ptr inttoptr (i64 1415659455478 to ptr), align 2
  %ld4765.i.i = load i8, ptr inttoptr (i64 1415659455462 to ptr), align 2
  %663 = and i8 %ld4761.i.i, 1
  %op4770.i.i6857 = and i8 %663, %ld4765.i.i
  store i8 %op4770.i.i6857, ptr inttoptr (i64 1415659455498 to ptr), align 2
  store i8 %op4770.i.i6857, ptr inttoptr (i64 1415659455499 to ptr), align 1
  %ld4789.i.i = load i8, ptr inttoptr (i64 1415659455478 to ptr), align 2
  %ld4793.i.i = load i8, ptr inttoptr (i64 1415659455456 to ptr), align 32
  %664 = and i8 %ld4789.i.i, 1
  %op4798.i.i6858 = and i8 %664, %ld4793.i.i
  store i8 %op4798.i.i6858, ptr inttoptr (i64 1415659455500 to ptr), align 4
  store i8 %op4798.i.i6858, ptr inttoptr (i64 1415659455501 to ptr), align 1
  %ld4817.i.i = load i8, ptr inttoptr (i64 1415659455500 to ptr), align 4
  %665 = and i8 %ld4817.i.i, 1
  store i8 %665, ptr inttoptr (i64 1415659455502 to ptr), align 2
  store i8 %665, ptr inttoptr (i64 1415659455503 to ptr), align 1
  %ld4837.i.i = load i8, ptr inttoptr (i64 1415659455502 to ptr), align 2
  %666 = and i8 %ld4837.i.i, 1
  %cmp4840.i.i.not = icmp eq i8 %666, 0
  br i1 %cmp4840.i.i.not, label %ifend4925.i.i, label %then4843.i.i

then4843.i.i:                                     ; preds = %t_end4478.i.i
  %ld4846.i.i = load i8, ptr inttoptr (i64 1415659454984 to ptr), align 8
  %667 = and i8 %ld4846.i.i, 31
  %cmp4854.i.i.not = icmp eq i64 %component_id_id1966.i.i.3, 0
  %cmp4867.i.i.not = icmp eq i8 %vid1966.i.i.3, %667
  %or.cond7083 = select i1 %cmp4854.i.i.not, i1 true, i1 %cmp4867.i.i.not
  br i1 %or.cond7083, label %ifend4884.i.i, label %then4873.i.i

then4873.i.i:                                     ; preds = %then4843.i.i
  %z4863.i.i = zext nneg i8 %667 to i64
  %z4860.i.i = zext nneg i8 %vid1966.i.i.3 to i64
  store i64 %component_id_id1966.i.i.3, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 368, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1966.i.i.3, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 369701042740800430, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 217, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z4860.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z4863.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend4884.i.i

ifend4884.i.i:                                    ; preds = %then4843.i.i, %then4873.i.i
  %op4893.i.i6859 = or i8 %667, %vid1966.i.i.3
  store i8 %667, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 %667, ptr inttoptr (i64 1415659456442 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456441 to ptr), align 1
  %ld4927.i.i.pre = load i8, ptr inttoptr (i64 1415659455502 to ptr), align 2
  %.pre7291 = and i8 %ld4927.i.i.pre, 1
  %668 = xor i8 %.pre7291, 1
  br label %ifend4925.i.i

ifend4925.i.i:                                    ; preds = %t_end4478.i.i, %ifend4884.i.i
  %.pre-phi7292 = phi i8 [ 1, %t_end4478.i.i ], [ %668, %ifend4884.i.i ]
  %vid1966.i.i.4 = phi i8 [ %vid1966.i.i.3, %t_end4478.i.i ], [ %op4893.i.i6859, %ifend4884.i.i ]
  %component_id_id1966.i.i.4 = phi i64 [ %component_id_id1966.i.i.3, %t_end4478.i.i ], [ 368, %ifend4884.i.i ]
  %component_top_id_id1966.i.i.4 = phi i64 [ %component_top_id_id1966.i.i.3, %t_end4478.i.i ], [ 369701042740800430, %ifend4884.i.i ]
  store i8 %.pre-phi7292, ptr inttoptr (i64 1415659455504 to ptr), align 16
  store i8 %.pre-phi7292, ptr inttoptr (i64 1415659455505 to ptr), align 1
  %ld4950.i.i = load i8, ptr inttoptr (i64 1415659455504 to ptr), align 16
  %669 = and i8 %ld4950.i.i, 1
  %cmp4956.i.i.not = icmp eq i8 %669, 0
  br i1 %cmp4956.i.i.not, label %t_else4960.i.i, label %t_end4961.i.i

t_else4960.i.i:                                   ; preds = %ifend4925.i.i
  %ld4963.i.i = load i8, ptr inttoptr (i64 1415659455280 to ptr), align 16
  %670 = and i8 %ld4963.i.i, 7
  %m4965.i.i = zext nneg i8 %670 to i64
  br label %t_end4961.i.i

t_end4961.i.i:                                    ; preds = %ifend4925.i.i, %t_else4960.i.i
  %cnd4970.i.i = phi i64 [ %m4965.i.i, %t_else4960.i.i ], [ 8, %ifend4925.i.i ]
  %cmp4972.i.i = icmp eq i64 %cnd4970.i.i, 0
  %t4978.i.i = zext i1 %cmp4972.i.i to i8
  store i8 %t4978.i.i, ptr inttoptr (i64 1415659455506 to ptr), align 2
  store i8 %t4978.i.i, ptr inttoptr (i64 1415659455507 to ptr), align 1
  %cmp4985.i.i = icmp eq i64 %cnd4970.i.i, 1
  %t4991.i.i = zext i1 %cmp4985.i.i to i8
  store i8 %t4991.i.i, ptr inttoptr (i64 1415659455508 to ptr), align 4
  store i8 %t4991.i.i, ptr inttoptr (i64 1415659455509 to ptr), align 1
  %cmp4998.i.i = icmp eq i64 %cnd4970.i.i, 2
  %t5004.i.i = zext i1 %cmp4998.i.i to i8
  store i8 %t5004.i.i, ptr inttoptr (i64 1415659455510 to ptr), align 2
  store i8 %t5004.i.i, ptr inttoptr (i64 1415659455511 to ptr), align 1
  %cmp5011.i.i = icmp eq i64 %cnd4970.i.i, 3
  %t5017.i.i = zext i1 %cmp5011.i.i to i8
  store i8 %t5017.i.i, ptr inttoptr (i64 1415659455512 to ptr), align 8
  store i8 %t5017.i.i, ptr inttoptr (i64 1415659455513 to ptr), align 1
  %cmp5024.i.i = icmp eq i64 %cnd4970.i.i, 4
  %t5030.i.i = zext i1 %cmp5024.i.i to i8
  store i8 %t5030.i.i, ptr inttoptr (i64 1415659455514 to ptr), align 2
  store i8 %t5030.i.i, ptr inttoptr (i64 1415659455515 to ptr), align 1
  %cmp5037.i.i = icmp eq i64 %cnd4970.i.i, 5
  %t5043.i.i = zext i1 %cmp5037.i.i to i8
  store i8 %t5043.i.i, ptr inttoptr (i64 1415659455516 to ptr), align 4
  store i8 %t5043.i.i, ptr inttoptr (i64 1415659455517 to ptr), align 1
  %cmp5050.i.i = icmp eq i64 %cnd4970.i.i, 6
  %t5056.i.i = zext i1 %cmp5050.i.i to i8
  store i8 %t5056.i.i, ptr inttoptr (i64 1415659455518 to ptr), align 2
  store i8 %t5056.i.i, ptr inttoptr (i64 1415659455519 to ptr), align 1
  %cmp5063.i.i = icmp eq i64 %cnd4970.i.i, 7
  %t5069.i.i = zext i1 %cmp5063.i.i to i8
  store i8 %t5069.i.i, ptr inttoptr (i64 1415659455520 to ptr), align 32
  store i8 %t5069.i.i, ptr inttoptr (i64 1415659455521 to ptr), align 1
  %ld5076.i.i = load i32, ptr inttoptr (i64 1415659457263 to ptr), align 1
  %671 = lshr i32 %ld5076.i.i, 16
  %672 = trunc i32 %671 to i8
  %t5090.i.i = and i8 %672, 1
  store i8 %t5090.i.i, ptr inttoptr (i64 1415659455522 to ptr), align 2
  store i8 %t5090.i.i, ptr inttoptr (i64 1415659455523 to ptr), align 1
  %ld5099.i.i = load i8, ptr inttoptr (i64 1415659457263 to ptr), align 1
  %673 = and i8 %ld5099.i.i, 1
  store i8 %673, ptr inttoptr (i64 1415659455524 to ptr), align 4
  store i8 %673, ptr inttoptr (i64 1415659455525 to ptr), align 1
  %ld5119.i.i = load i16, ptr inttoptr (i64 1415659457263 to ptr), align 1
  %674 = lshr i16 %ld5119.i.i, 8
  %t5133.i.i = trunc nuw i16 %674 to i8
  store i8 %t5133.i.i, ptr inttoptr (i64 1415659455526 to ptr), align 2
  store i8 %t5133.i.i, ptr inttoptr (i64 1415659455527 to ptr), align 1
  %ld5142.i.i = load i8, ptr inttoptr (i64 1415659455522 to ptr), align 2
  %675 = and i8 %ld5142.i.i, 1
  %m5144.i.i = zext nneg i8 %675 to i16
  %ld5147.i.i = load i8, ptr inttoptr (i64 1415659455524 to ptr), align 4
  %676 = and i8 %ld5147.i.i, 1
  %m5149.i.i = zext nneg i8 %676 to i16
  %shl5152.i.i = shl nuw nsw i16 %m5149.i.i, 8
  %op5156.i.i = or disjoint i16 %shl5152.i.i, %m5144.i.i
  store i16 %op5156.i.i, ptr inttoptr (i64 1415659455528 to ptr), align 8
  store i16 %op5156.i.i, ptr inttoptr (i64 1415659455530 to ptr), align 2
  %ld5175.i.i = load i16, ptr inttoptr (i64 1415659455528 to ptr), align 8
  %z5176.i.i = zext i16 %ld5175.i.i to i32
  %ld5179.i.i = load i8, ptr inttoptr (i64 1415659455526 to ptr), align 2
  %z5180.i.i = zext i8 %ld5179.i.i to i32
  %shl5184.i.i = shl nuw nsw i32 %z5180.i.i, 16
  %op5188.i.i = or disjoint i32 %shl5184.i.i, %z5176.i.i
  store i32 %op5188.i.i, ptr inttoptr (i64 1415659455532 to ptr), align 4
  store i32 %op5188.i.i, ptr inttoptr (i64 1415659455536 to ptr), align 16
  %ld5207.i.i = load i32, ptr inttoptr (i64 1415659455532 to ptr), align 4
  store i32 %ld5207.i.i, ptr inttoptr (i64 1415659455540 to ptr), align 4
  store i32 %ld5207.i.i, ptr inttoptr (i64 1415659455544 to ptr), align 8
  store i32 0, ptr inttoptr (i64 1415659455569 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455568 to ptr), align 16
  store i8 0, ptr inttoptr (i64 1415659455593 to ptr), align 1
  %ld5237.i.i = load i8, ptr inttoptr (i64 1415659455514 to ptr), align 2
  %677 = and i8 %ld5237.i.i, 1
  %cmp5240.i.i.not = icmp eq i8 %677, 0
  br i1 %cmp5240.i.i.not, label %ifend5325.i.i, label %ifend5284.i.i

ifend5284.i.i:                                    ; preds = %t_end4961.i.i
  %ld5246.i.i = load i32, ptr inttoptr (i64 1415659455540 to ptr), align 4
  store i32 %ld5246.i.i, ptr inttoptr (i64 1415659455569 to ptr), align 1
  store i32 %ld5246.i.i, ptr inttoptr (i64 1415659455594 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455568 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659455593 to ptr), align 1
  br label %ifend5325.i.i

ifend5325.i.i:                                    ; preds = %t_end4961.i.i, %ifend5284.i.i
  %vid1105.i.i.0 = phi i32 [ %ld5246.i.i, %ifend5284.i.i ], [ 0, %t_end4961.i.i ]
  %component_id_id1105.i.i.0 = phi i64 [ 384, %ifend5284.i.i ], [ 0, %t_end4961.i.i ]
  %component_top_id_id1105.i.i.0 = phi i64 [ 369701042740800430, %ifend5284.i.i ], [ 0, %t_end4961.i.i ]
  %ld5327.i.i = load i8, ptr inttoptr (i64 1415659455512 to ptr), align 8
  %678 = and i8 %ld5327.i.i, 1
  store i8 %678, ptr inttoptr (i64 1415659455548 to ptr), align 4
  store i8 %678, ptr inttoptr (i64 1415659455549 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455551 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455550 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659455552 to ptr), align 64
  %ld5357.i.i = load i8, ptr inttoptr (i64 1415659455268 to ptr), align 4
  %679 = and i8 %ld5357.i.i, 1
  %cmp5360.i.i.not = icmp eq i8 %679, 0
  br i1 %cmp5360.i.i.not, label %ifend5445.i.i, label %ifend5404.i.i

ifend5404.i.i:                                    ; preds = %ifend5325.i.i
  %ld5366.i.i = load i8, ptr inttoptr (i64 1415659455548 to ptr), align 4
  %680 = and i8 %ld5366.i.i, 1
  store i8 %680, ptr inttoptr (i64 1415659455551 to ptr), align 1
  store i8 %680, ptr inttoptr (i64 1415659455553 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455550 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455552 to ptr), align 64
  br label %ifend5445.i.i

ifend5445.i.i:                                    ; preds = %ifend5325.i.i, %ifend5404.i.i
  store i8 0, ptr inttoptr (i64 1415659455555 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455554 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659455556 to ptr), align 4
  %ld5457.i.i = load i8, ptr inttoptr (i64 1415659455266 to ptr), align 2
  %681 = and i8 %ld5457.i.i, 1
  %cmp5460.i.i.not = icmp eq i8 %681, 0
  br i1 %cmp5460.i.i.not, label %ifend5545.i.i, label %ifend5504.i.i

ifend5504.i.i:                                    ; preds = %ifend5445.i.i
  %ld5466.i.i = load i8, ptr inttoptr (i64 1415659455548 to ptr), align 4
  %682 = and i8 %ld5466.i.i, 1
  store i8 %682, ptr inttoptr (i64 1415659455555 to ptr), align 1
  store i8 %682, ptr inttoptr (i64 1415659455557 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455554 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455556 to ptr), align 4
  br label %ifend5545.i.i

ifend5545.i.i:                                    ; preds = %ifend5445.i.i, %ifend5504.i.i
  %ld5547.i.i = load i8, ptr inttoptr (i64 1415659455508 to ptr), align 4
  %683 = and i8 %ld5547.i.i, 1
  %684 = xor i8 %683, 1
  store i8 %684, ptr inttoptr (i64 1415659455558 to ptr), align 2
  store i8 %684, ptr inttoptr (i64 1415659455559 to ptr), align 1
  %ld5570.i.i = load i8, ptr inttoptr (i64 1415659455558 to ptr), align 2
  %685 = and i8 %ld5570.i.i, 1
  %cmp5576.i.i.not = icmp eq i8 %685, 0
  br i1 %cmp5576.i.i.not, label %t_else5580.i.i, label %t_end5581.i.i

t_else5580.i.i:                                   ; preds = %ifend5545.i.i
  %ld5583.i.i = load i8, ptr inttoptr (i64 1415659455270 to ptr), align 2
  %686 = and i8 %ld5583.i.i, 7
  %m5585.i.i = zext nneg i8 %686 to i64
  br label %t_end5581.i.i

t_end5581.i.i:                                    ; preds = %ifend5545.i.i, %t_else5580.i.i
  %cnd5590.i.i = phi i64 [ %m5585.i.i, %t_else5580.i.i ], [ 8, %ifend5545.i.i ]
  %cmp5592.i.i = icmp eq i64 %cnd5590.i.i, 0
  %t5598.i.i = zext i1 %cmp5592.i.i to i8
  store i8 %t5598.i.i, ptr inttoptr (i64 1415659455560 to ptr), align 8
  store i8 %t5598.i.i, ptr inttoptr (i64 1415659455561 to ptr), align 1
  %cmp5605.i.i = icmp eq i64 %cnd5590.i.i, 1
  %t5611.i.i = zext i1 %cmp5605.i.i to i8
  store i8 %t5611.i.i, ptr inttoptr (i64 1415659455562 to ptr), align 2
  store i8 %t5611.i.i, ptr inttoptr (i64 1415659455563 to ptr), align 1
  %cmp5618.i.i = icmp eq i64 %cnd5590.i.i, 2
  %t5624.i.i = zext i1 %cmp5618.i.i to i8
  store i8 %t5624.i.i, ptr inttoptr (i64 1415659455564 to ptr), align 4
  store i8 %t5624.i.i, ptr inttoptr (i64 1415659455565 to ptr), align 1
  %cmp5631.i.i = icmp eq i64 %cnd5590.i.i, 3
  %t5637.i.i = zext i1 %cmp5631.i.i to i8
  store i8 %t5637.i.i, ptr inttoptr (i64 1415659455566 to ptr), align 2
  store i8 %t5637.i.i, ptr inttoptr (i64 1415659455567 to ptr), align 1
  %cmp5644.i.i = icmp eq i64 %cnd5590.i.i, 4
  %t5650.i.i = zext i1 %cmp5644.i.i to i8
  store i8 %t5650.i.i, ptr inttoptr (i64 1415659457364 to ptr), align 4
  %cmp5652.i.i = icmp eq i64 %cnd5590.i.i, 5
  %t5658.i.i = zext i1 %cmp5652.i.i to i8
  store i8 %t5658.i.i, ptr inttoptr (i64 1415659457365 to ptr), align 1
  %cmp5660.i.i = icmp eq i64 %cnd5590.i.i, 6
  %t5666.i.i = zext i1 %cmp5660.i.i to i8
  store i8 %t5666.i.i, ptr inttoptr (i64 1415659457366 to ptr), align 2
  %cmp5668.i.i = icmp eq i64 %cnd5590.i.i, 7
  %t5674.i.i = zext i1 %cmp5668.i.i to i8
  store i8 %t5674.i.i, ptr inttoptr (i64 1415659457367 to ptr), align 1
  %ld5676.i.i = load i8, ptr inttoptr (i64 1415659455566 to ptr), align 2
  %687 = and i8 %ld5676.i.i, 1
  %cmp5679.i.i.not = icmp eq i8 %687, 0
  br i1 %cmp5679.i.i.not, label %ifend5764.i.i, label %then5682.i.i

then5682.i.i:                                     ; preds = %t_end5581.i.i
  %ld5685.i.i = load i32, ptr inttoptr (i64 1415659454920 to ptr), align 8
  %cmp5706.i.i.not = icmp eq i32 %vid1105.i.i.0, %ld5685.i.i
  %or.cond7084 = select i1 %cmp5240.i.i.not, i1 true, i1 %cmp5706.i.i.not
  br i1 %or.cond7084, label %ifend5723.i.i, label %then5712.i.i

then5712.i.i:                                     ; preds = %then5682.i.i
  %z5702.i.i = zext i32 %ld5685.i.i to i64
  %z5699.i.i = zext i32 %vid1105.i.i.0 to i64
  store i64 %component_id_id1105.i.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 382, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1105.i.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 369701042740800430, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z5699.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z5702.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend5723.i.i

ifend5723.i.i:                                    ; preds = %then5682.i.i, %then5712.i.i
  %op5732.i.i6860 = or i32 %ld5685.i.i, %vid1105.i.i.0
  store i32 %ld5685.i.i, ptr inttoptr (i64 1415659455569 to ptr), align 1
  store i32 %ld5685.i.i, ptr inttoptr (i64 1415659455589 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455568 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659455588 to ptr), align 4
  br label %ifend5764.i.i

ifend5764.i.i:                                    ; preds = %t_end5581.i.i, %ifend5723.i.i
  %vid1105.i.i.1 = phi i32 [ %op5732.i.i6860, %ifend5723.i.i ], [ %vid1105.i.i.0, %t_end5581.i.i ]
  %component_id_id1105.i.i.1 = phi i64 [ 382, %ifend5723.i.i ], [ %component_id_id1105.i.i.0, %t_end5581.i.i ]
  %component_top_id_id1105.i.i.1 = phi i64 [ 369701042740800430, %ifend5723.i.i ], [ %component_top_id_id1105.i.i.0, %t_end5581.i.i ]
  %ld5766.i.i = load i8, ptr inttoptr (i64 1415659455564 to ptr), align 4
  %688 = and i8 %ld5766.i.i, 1
  %cmp5769.i.i.not = icmp eq i8 %688, 0
  br i1 %cmp5769.i.i.not, label %ifend5854.i.i, label %then5772.i.i

then5772.i.i:                                     ; preds = %ifend5764.i.i
  %ld5775.i.i = load i32, ptr inttoptr (i64 1415659454904 to ptr), align 8
  %cmp5783.i.i.not = icmp eq i64 %component_id_id1105.i.i.1, 0
  %cmp5796.i.i.not = icmp eq i32 %vid1105.i.i.1, %ld5775.i.i
  %or.cond7085 = select i1 %cmp5783.i.i.not, i1 true, i1 %cmp5796.i.i.not
  br i1 %or.cond7085, label %ifend5813.i.i, label %then5802.i.i

then5802.i.i:                                     ; preds = %then5772.i.i
  %z5792.i.i = zext i32 %ld5775.i.i to i64
  %z5789.i.i = zext i32 %vid1105.i.i.1 to i64
  store i64 %component_id_id1105.i.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 380, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1105.i.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 369701042740800430, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z5789.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z5792.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend5813.i.i

ifend5813.i.i:                                    ; preds = %then5772.i.i, %then5802.i.i
  %op5822.i.i6861 = or i32 %ld5775.i.i, %vid1105.i.i.1
  store i32 %ld5775.i.i, ptr inttoptr (i64 1415659455569 to ptr), align 1
  store i32 %ld5775.i.i, ptr inttoptr (i64 1415659455584 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1415659455568 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659455583 to ptr), align 1
  br label %ifend5854.i.i

ifend5854.i.i:                                    ; preds = %ifend5764.i.i, %ifend5813.i.i
  %vid1105.i.i.2 = phi i32 [ %op5822.i.i6861, %ifend5813.i.i ], [ %vid1105.i.i.1, %ifend5764.i.i ]
  %component_id_id1105.i.i.2 = phi i64 [ 380, %ifend5813.i.i ], [ %component_id_id1105.i.i.1, %ifend5764.i.i ]
  %component_top_id_id1105.i.i.2 = phi i64 [ 369701042740800430, %ifend5813.i.i ], [ %component_top_id_id1105.i.i.1, %ifend5764.i.i ]
  %ld5856.i.i = load i8, ptr inttoptr (i64 1415659455562 to ptr), align 2
  %689 = and i8 %ld5856.i.i, 1
  %cmp5859.i.i.not = icmp eq i8 %689, 0
  br i1 %cmp5859.i.i.not, label %ifend5944.i.i, label %then5862.i.i

then5862.i.i:                                     ; preds = %ifend5854.i.i
  %ld5865.i.i = load i32, ptr inttoptr (i64 1415659454952 to ptr), align 8
  %cmp5873.i.i.not = icmp eq i64 %component_id_id1105.i.i.2, 0
  %cmp5886.i.i.not = icmp eq i32 %vid1105.i.i.2, %ld5865.i.i
  %or.cond7086 = select i1 %cmp5873.i.i.not, i1 true, i1 %cmp5886.i.i.not
  br i1 %or.cond7086, label %ifend5903.i.i, label %then5892.i.i

then5892.i.i:                                     ; preds = %then5862.i.i
  %z5882.i.i = zext i32 %ld5865.i.i to i64
  %z5879.i.i = zext i32 %vid1105.i.i.2 to i64
  store i64 %component_id_id1105.i.i.2, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 377, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1105.i.i.2, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 369701042740800430, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z5879.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z5882.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend5903.i.i

ifend5903.i.i:                                    ; preds = %then5862.i.i, %then5892.i.i
  %op5912.i.i6862 = or i32 %ld5865.i.i, %vid1105.i.i.2
  store i32 %ld5865.i.i, ptr inttoptr (i64 1415659455569 to ptr), align 1
  store i32 %ld5865.i.i, ptr inttoptr (i64 1415659455579 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455568 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659455578 to ptr), align 2
  br label %ifend5944.i.i

ifend5944.i.i:                                    ; preds = %ifend5854.i.i, %ifend5903.i.i
  %vid1105.i.i.3 = phi i32 [ %op5912.i.i6862, %ifend5903.i.i ], [ %vid1105.i.i.2, %ifend5854.i.i ]
  %component_id_id1105.i.i.3 = phi i64 [ 377, %ifend5903.i.i ], [ %component_id_id1105.i.i.2, %ifend5854.i.i ]
  %component_top_id_id1105.i.i.3 = phi i64 [ 369701042740800430, %ifend5903.i.i ], [ %component_top_id_id1105.i.i.2, %ifend5854.i.i ]
  %ld5946.i.i = load i8, ptr inttoptr (i64 1415659455560 to ptr), align 8
  %690 = and i8 %ld5946.i.i, 1
  %cmp5949.i.i.not = icmp eq i8 %690, 0
  br i1 %cmp5949.i.i.not, label %ifend6034.i.i, label %then5952.i.i

then5952.i.i:                                     ; preds = %ifend5944.i.i
  %ld5955.i.i = load i32, ptr inttoptr (i64 1415659454968 to ptr), align 8
  %cmp5963.i.i.not = icmp eq i64 %component_id_id1105.i.i.3, 0
  %cmp5976.i.i.not = icmp eq i32 %vid1105.i.i.3, %ld5955.i.i
  %or.cond7087 = select i1 %cmp5963.i.i.not, i1 true, i1 %cmp5976.i.i.not
  br i1 %or.cond7087, label %ifend5993.i.i, label %then5982.i.i

then5982.i.i:                                     ; preds = %then5952.i.i
  %z5972.i.i = zext i32 %ld5955.i.i to i64
  %z5969.i.i = zext i32 %vid1105.i.i.3 to i64
  store i64 %component_id_id1105.i.i.3, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 374, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1105.i.i.3, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 369701042740800430, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z5969.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z5972.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend5993.i.i

ifend5993.i.i:                                    ; preds = %then5952.i.i, %then5982.i.i
  store i32 %ld5955.i.i, ptr inttoptr (i64 1415659455569 to ptr), align 1
  store i32 %ld5955.i.i, ptr inttoptr (i64 1415659455574 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455568 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659455573 to ptr), align 1
  br label %ifend6034.i.i

ifend6034.i.i:                                    ; preds = %ifend5944.i.i, %ifend5993.i.i
  %ld6036.i.i = load i8, ptr inttoptr (i64 1415659455502 to ptr), align 2
  %691 = and i8 %ld6036.i.i, 1
  %cmp6039.i.i.not = icmp eq i8 %691, 0
  br i1 %cmp6039.i.i.not, label %ifend6124.i.i, label %then6042.i.i

then6042.i.i:                                     ; preds = %ifend6034.i.i
  %ld6045.i.i = load i32, ptr inttoptr (i64 1415659455569 to ptr), align 1
  %cmp6066.i.i.not = icmp eq i32 %vid2314.i.i.0, %ld6045.i.i
  %or.cond7088 = select i1 %cmp4164.i.i.not, i1 true, i1 %cmp6066.i.i.not
  br i1 %or.cond7088, label %ifend6083.i.i, label %then6072.i.i

then6072.i.i:                                     ; preds = %then6042.i.i
  %z6062.i.i = zext i32 %ld6045.i.i to i64
  %z6059.i.i = zext i32 %vid2314.i.i.0 to i64
  store i64 %component_id_id2314.i.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 369, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 369701042740800430, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z6059.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z6062.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend6083.i.i

ifend6083.i.i:                                    ; preds = %then6042.i.i, %then6072.i.i
  %op6092.i.i6863 = or i32 %ld6045.i.i, %vid2314.i.i.0
  store i32 %ld6045.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld6045.i.i, ptr inttoptr (i64 1415659456878 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456877 to ptr), align 1
  br label %ifend6124.i.i

ifend6124.i.i:                                    ; preds = %ifend6034.i.i, %ifend6083.i.i
  %vid2314.i.i.1 = phi i32 [ %op6092.i.i6863, %ifend6083.i.i ], [ %vid2314.i.i.0, %ifend6034.i.i ]
  %component_id_id2314.i.i.1 = phi i64 [ 369, %ifend6083.i.i ], [ %component_id_id2314.i.i.0, %ifend6034.i.i ]
  %component_top_id_id2314.i.i.1 = phi i64 [ 369701042740800430, %ifend6083.i.i ], [ %component_top_id_id2314.i.i.0, %ifend6034.i.i ]
  %ld6126.i.i = load i8, ptr inttoptr (i64 1415659455500 to ptr), align 4
  %692 = and i8 %ld6126.i.i, 1
  %693 = xor i8 %692, 1
  store i8 %693, ptr inttoptr (i64 1415659455598 to ptr), align 2
  store i8 %693, ptr inttoptr (i64 1415659455599 to ptr), align 1
  %ld6149.i.i = load i8, ptr inttoptr (i64 1415659455478 to ptr), align 2
  %ld6153.i.i = load i8, ptr inttoptr (i64 1415659455454 to ptr), align 2
  %694 = and i8 %ld6149.i.i, 1
  %op6158.i.i6864 = and i8 %694, %ld6153.i.i
  store i8 %op6158.i.i6864, ptr inttoptr (i64 1415659455600 to ptr), align 16
  store i8 %op6158.i.i6864, ptr inttoptr (i64 1415659455601 to ptr), align 1
  %ld6177.i.i = load i8, ptr inttoptr (i64 1415659455476 to ptr), align 4
  %ld6181.i.i = load i8, ptr inttoptr (i64 1415659455464 to ptr), align 8
  %695 = and i8 %ld6177.i.i, 1
  %op6186.i.i6865 = and i8 %695, %ld6181.i.i
  store i8 %op6186.i.i6865, ptr inttoptr (i64 1415659455602 to ptr), align 2
  store i8 %op6186.i.i6865, ptr inttoptr (i64 1415659455603 to ptr), align 1
  %ld6205.i.i = load i8, ptr inttoptr (i64 1415659455476 to ptr), align 4
  %ld6209.i.i = load i8, ptr inttoptr (i64 1415659455462 to ptr), align 2
  %696 = and i8 %ld6205.i.i, 1
  %op6214.i.i6866 = and i8 %696, %ld6209.i.i
  store i8 %op6214.i.i6866, ptr inttoptr (i64 1415659455604 to ptr), align 4
  store i8 %op6214.i.i6866, ptr inttoptr (i64 1415659455605 to ptr), align 1
  %ld6233.i.i = load i8, ptr inttoptr (i64 1415659455476 to ptr), align 4
  %ld6237.i.i = load i8, ptr inttoptr (i64 1415659455460 to ptr), align 4
  %697 = and i8 %ld6233.i.i, 1
  %op6242.i.i6867 = and i8 %697, %ld6237.i.i
  store i8 %op6242.i.i6867, ptr inttoptr (i64 1415659455606 to ptr), align 2
  store i8 %op6242.i.i6867, ptr inttoptr (i64 1415659455607 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455639 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455638 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659455644 to ptr), align 4
  %ld6271.i.i = load i8, ptr inttoptr (i64 1415659455606 to ptr), align 2
  %698 = and i8 %ld6271.i.i, 1
  %cmp6274.i.i.not = icmp eq i8 %698, 0
  br i1 %cmp6274.i.i.not, label %ifend6359.i.i, label %ifend6318.i.i

ifend6318.i.i:                                    ; preds = %ifend6124.i.i
  store i8 1, ptr inttoptr (i64 1415659455639 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455645 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455638 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455644 to ptr), align 4
  br label %ifend6359.i.i

ifend6359.i.i:                                    ; preds = %ifend6124.i.i, %ifend6318.i.i
  %vid1175.i.i.0 = phi i8 [ 1, %ifend6318.i.i ], [ 0, %ifend6124.i.i ]
  %component_id_id1175.i.i.0 = phi i64 [ 358, %ifend6318.i.i ], [ 0, %ifend6124.i.i ]
  %component_top_id_id1175.i.i.0 = phi i64 [ 6677576169528730736, %ifend6318.i.i ], [ 0, %ifend6124.i.i ]
  %ld6361.i.i = load i8, ptr inttoptr (i64 1415659455476 to ptr), align 4
  %ld6365.i.i = load i8, ptr inttoptr (i64 1415659455458 to ptr), align 2
  %699 = and i8 %ld6361.i.i, 1
  %op6370.i.i6868 = and i8 %699, %ld6365.i.i
  store i8 %op6370.i.i6868, ptr inttoptr (i64 1415659455608 to ptr), align 8
  store i8 %op6370.i.i6868, ptr inttoptr (i64 1415659455609 to ptr), align 1
  %ld6389.i.i = load i8, ptr inttoptr (i64 1415659455608 to ptr), align 8
  %700 = and i8 %ld6389.i.i, 1
  %cmp6392.i.i.not = icmp eq i8 %700, 0
  br i1 %cmp6392.i.i.not, label %ifend6477.i.i, label %then6395.i.i

then6395.i.i:                                     ; preds = %ifend6359.i.i
  store i8 1, ptr inttoptr (i64 1415659455639 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455649 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455638 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455648 to ptr), align 32
  br label %ifend6477.i.i

ifend6477.i.i:                                    ; preds = %ifend6359.i.i, %then6395.i.i
  %vid1175.i.i.1 = phi i8 [ 1, %then6395.i.i ], [ %vid1175.i.i.0, %ifend6359.i.i ]
  %component_id_id1175.i.i.1 = phi i64 [ 313, %then6395.i.i ], [ %component_id_id1175.i.i.0, %ifend6359.i.i ]
  %component_top_id_id1175.i.i.1 = phi i64 [ 6677576169528730736, %then6395.i.i ], [ %component_top_id_id1175.i.i.0, %ifend6359.i.i ]
  %ld6479.i.i = load i8, ptr inttoptr (i64 1415659455476 to ptr), align 4
  %ld6483.i.i = load i8, ptr inttoptr (i64 1415659455456 to ptr), align 32
  %701 = and i8 %ld6479.i.i, 1
  %op6488.i.i6869 = and i8 %701, %ld6483.i.i
  store i8 %op6488.i.i6869, ptr inttoptr (i64 1415659455610 to ptr), align 2
  store i8 %op6488.i.i6869, ptr inttoptr (i64 1415659455611 to ptr), align 1
  %ld6507.i.i = load i8, ptr inttoptr (i64 1415659455476 to ptr), align 4
  %ld6511.i.i = load i8, ptr inttoptr (i64 1415659455454 to ptr), align 2
  %702 = and i8 %ld6507.i.i, 1
  %op6516.i.i6870 = and i8 %702, %ld6511.i.i
  store i8 %op6516.i.i6870, ptr inttoptr (i64 1415659455612 to ptr), align 4
  store i8 %op6516.i.i6870, ptr inttoptr (i64 1415659455613 to ptr), align 1
  %ld6535.i.i = load i8, ptr inttoptr (i64 1415659455474 to ptr), align 2
  %ld6539.i.i = load i8, ptr inttoptr (i64 1415659455464 to ptr), align 8
  %703 = and i8 %ld6535.i.i, 1
  %op6544.i.i6871 = and i8 %703, %ld6539.i.i
  store i8 %op6544.i.i6871, ptr inttoptr (i64 1415659455614 to ptr), align 2
  store i8 %op6544.i.i6871, ptr inttoptr (i64 1415659455615 to ptr), align 1
  %ld6563.i.i = load i8, ptr inttoptr (i64 1415659455474 to ptr), align 2
  %ld6567.i.i = load i8, ptr inttoptr (i64 1415659455460 to ptr), align 4
  %704 = and i8 %ld6563.i.i, 1
  %op6572.i.i6872 = and i8 %704, %ld6567.i.i
  store i8 %op6572.i.i6872, ptr inttoptr (i64 1415659455616 to ptr), align 128
  store i8 %op6572.i.i6872, ptr inttoptr (i64 1415659455617 to ptr), align 1
  %ld6591.i.i = load i8, ptr inttoptr (i64 1415659455616 to ptr), align 128
  %705 = and i8 %ld6591.i.i, 1
  %cmp6594.i.i.not = icmp eq i8 %705, 0
  br i1 %cmp6594.i.i.not, label %ifend6679.i.i, label %then6597.i.i

then6597.i.i:                                     ; preds = %ifend6477.i.i
  %cmp6608.i.i.not = icmp eq i64 %component_id_id1175.i.i.1, 0
  %cmp6621.i.i.not = icmp eq i8 %vid1175.i.i.1, 1
  %or.cond7089 = or i1 %cmp6621.i.i.not, %cmp6608.i.i.not
  br i1 %or.cond7089, label %ifend6638.i.i, label %then6627.i.i

then6627.i.i:                                     ; preds = %then6597.i.i
  store i64 %component_id_id1175.i.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 357, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1175.i.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 1, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend6638.i.i

ifend6638.i.i:                                    ; preds = %then6597.i.i, %then6627.i.i
  store i8 1, ptr inttoptr (i64 1415659455639 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455641 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455638 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455640 to ptr), align 8
  br label %ifend6679.i.i

ifend6679.i.i:                                    ; preds = %ifend6477.i.i, %ifend6638.i.i
  %vid1175.i.i.2 = phi i8 [ 1, %ifend6638.i.i ], [ %vid1175.i.i.1, %ifend6477.i.i ]
  %component_id_id1175.i.i.2 = phi i64 [ 357, %ifend6638.i.i ], [ %component_id_id1175.i.i.1, %ifend6477.i.i ]
  %component_top_id_id1175.i.i.2 = phi i64 [ 6677576169528730736, %ifend6638.i.i ], [ %component_top_id_id1175.i.i.1, %ifend6477.i.i ]
  %ld6681.i.i = load i8, ptr inttoptr (i64 1415659455474 to ptr), align 2
  %ld6685.i.i = load i8, ptr inttoptr (i64 1415659455458 to ptr), align 2
  %706 = and i8 %ld6681.i.i, 1
  %op6690.i.i6873 = and i8 %706, %ld6685.i.i
  store i8 %op6690.i.i6873, ptr inttoptr (i64 1415659455618 to ptr), align 2
  store i8 %op6690.i.i6873, ptr inttoptr (i64 1415659455619 to ptr), align 1
  %ld6709.i.i = load i8, ptr inttoptr (i64 1415659455618 to ptr), align 2
  %707 = and i8 %ld6709.i.i, 1
  %cmp6712.i.i.not = icmp eq i8 %707, 0
  br i1 %cmp6712.i.i.not, label %ifend6797.i.i, label %then6715.i.i

then6715.i.i:                                     ; preds = %ifend6679.i.i
  %ld6718.i.i = load i32, ptr inttoptr (i64 1415659454986 to ptr), align 2
  %cmp6726.i.i.not = icmp eq i64 %component_id_id2314.i.i.1, 0
  %cmp6739.i.i.not = icmp eq i32 %vid2314.i.i.1, %ld6718.i.i
  %or.cond7090 = select i1 %cmp6726.i.i.not, i1 true, i1 %cmp6739.i.i.not
  br i1 %or.cond7090, label %ifend6756.i.i, label %then6745.i.i

then6745.i.i:                                     ; preds = %then6715.i.i
  %z6735.i.i = zext i32 %ld6718.i.i to i64
  %z6732.i.i = zext i32 %vid2314.i.i.1 to i64
  store i64 %component_id_id2314.i.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 303, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z6732.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z6735.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend6756.i.i

ifend6756.i.i:                                    ; preds = %then6715.i.i, %then6745.i.i
  %op6765.i.i6874 = or i32 %ld6718.i.i, %vid2314.i.i.1
  store i32 %ld6718.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld6718.i.i, ptr inttoptr (i64 1415659456783 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456782 to ptr), align 2
  br label %ifend6797.i.i

ifend6797.i.i:                                    ; preds = %ifend6679.i.i, %ifend6756.i.i
  %vid2314.i.i.2 = phi i32 [ %op6765.i.i6874, %ifend6756.i.i ], [ %vid2314.i.i.1, %ifend6679.i.i ]
  %component_id_id2314.i.i.2 = phi i64 [ 303, %ifend6756.i.i ], [ %component_id_id2314.i.i.1, %ifend6679.i.i ]
  %component_top_id_id2314.i.i.2 = phi i64 [ 6677576169528730736, %ifend6756.i.i ], [ %component_top_id_id2314.i.i.1, %ifend6679.i.i ]
  %ld6799.i.i = load i8, ptr inttoptr (i64 1415659455474 to ptr), align 2
  %ld6803.i.i = load i8, ptr inttoptr (i64 1415659455456 to ptr), align 32
  %708 = and i8 %ld6799.i.i, 1
  %op6808.i.i6875 = and i8 %708, %ld6803.i.i
  store i8 %op6808.i.i6875, ptr inttoptr (i64 1415659455620 to ptr), align 4
  store i8 %op6808.i.i6875, ptr inttoptr (i64 1415659455621 to ptr), align 1
  %ld6827.i.i = load i8, ptr inttoptr (i64 1415659455474 to ptr), align 2
  %ld6831.i.i = load i8, ptr inttoptr (i64 1415659455454 to ptr), align 2
  %709 = and i8 %ld6827.i.i, 1
  %op6836.i.i6876 = and i8 %709, %ld6831.i.i
  store i8 %op6836.i.i6876, ptr inttoptr (i64 1415659455622 to ptr), align 2
  store i8 %op6836.i.i6876, ptr inttoptr (i64 1415659455623 to ptr), align 1
  %ld6855.i.i = load i8, ptr inttoptr (i64 1415659455472 to ptr), align 16
  %ld6859.i.i = load i8, ptr inttoptr (i64 1415659455462 to ptr), align 2
  %710 = and i8 %ld6855.i.i, 1
  %op6864.i.i6877 = and i8 %710, %ld6859.i.i
  store i8 %op6864.i.i6877, ptr inttoptr (i64 1415659455624 to ptr), align 8
  store i8 %op6864.i.i6877, ptr inttoptr (i64 1415659455625 to ptr), align 1
  %ld6883.i.i = load i8, ptr inttoptr (i64 1415659455472 to ptr), align 16
  %ld6887.i.i = load i8, ptr inttoptr (i64 1415659455460 to ptr), align 4
  %711 = and i8 %ld6883.i.i, 1
  %op6892.i.i6878 = and i8 %711, %ld6887.i.i
  store i8 %op6892.i.i6878, ptr inttoptr (i64 1415659455626 to ptr), align 2
  store i8 %op6892.i.i6878, ptr inttoptr (i64 1415659455627 to ptr), align 1
  %ld6911.i.i = load i8, ptr inttoptr (i64 1415659455626 to ptr), align 2
  %712 = and i8 %ld6911.i.i, 1
  %cmp6914.i.i.not = icmp eq i8 %712, 0
  br i1 %cmp6914.i.i.not, label %ifend6999.i.i, label %then6917.i.i

then6917.i.i:                                     ; preds = %ifend6797.i.i
  %cmp6928.i.i.not = icmp eq i64 %component_id_id1175.i.i.2, 0
  %cmp6941.i.i.not = icmp eq i8 %vid1175.i.i.2, 1
  %or.cond7091 = or i1 %cmp6941.i.i.not, %cmp6928.i.i.not
  br i1 %or.cond7091, label %ifend6958.i.i, label %then6947.i.i

then6947.i.i:                                     ; preds = %then6917.i.i
  store i64 %component_id_id1175.i.i.2, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 356, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1175.i.i.2, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 1, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend6958.i.i

ifend6958.i.i:                                    ; preds = %then6917.i.i, %then6947.i.i
  store i8 1, ptr inttoptr (i64 1415659455639 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455643 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455638 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455642 to ptr), align 2
  br label %ifend6999.i.i

ifend6999.i.i:                                    ; preds = %ifend6797.i.i, %ifend6958.i.i
  %vid1175.i.i.3 = phi i8 [ 1, %ifend6958.i.i ], [ %vid1175.i.i.2, %ifend6797.i.i ]
  %component_id_id1175.i.i.3 = phi i64 [ 356, %ifend6958.i.i ], [ %component_id_id1175.i.i.2, %ifend6797.i.i ]
  %component_top_id_id1175.i.i.3 = phi i64 [ 6677576169528730736, %ifend6958.i.i ], [ %component_top_id_id1175.i.i.2, %ifend6797.i.i ]
  %ld7001.i.i = load i8, ptr inttoptr (i64 1415659455472 to ptr), align 16
  %ld7005.i.i = load i8, ptr inttoptr (i64 1415659455458 to ptr), align 2
  %713 = and i8 %ld7001.i.i, 1
  %op7010.i.i6879 = and i8 %713, %ld7005.i.i
  store i8 %op7010.i.i6879, ptr inttoptr (i64 1415659455628 to ptr), align 4
  store i8 %op7010.i.i6879, ptr inttoptr (i64 1415659455629 to ptr), align 1
  %ld7029.i.i = load i8, ptr inttoptr (i64 1415659455628 to ptr), align 4
  %714 = and i8 %ld7029.i.i, 1
  %cmp7032.i.i.not = icmp eq i8 %714, 0
  br i1 %cmp7032.i.i.not, label %ifend7117.i.i, label %then7035.i.i

then7035.i.i:                                     ; preds = %ifend6999.i.i
  %cmp7046.i.i.not = icmp eq i64 %component_id_id1175.i.i.3, 0
  %cmp7059.i.i.not = icmp eq i8 %vid1175.i.i.3, 1
  %or.cond7092 = or i1 %cmp7059.i.i.not, %cmp7046.i.i.not
  br i1 %or.cond7092, label %ifend7076.i.i, label %then7065.i.i

then7065.i.i:                                     ; preds = %then7035.i.i
  store i64 %component_id_id1175.i.i.3, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 314, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1175.i.i.3, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 1, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend7076.i.i

ifend7076.i.i:                                    ; preds = %then7035.i.i, %then7065.i.i
  store i8 1, ptr inttoptr (i64 1415659455639 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455651 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455638 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455650 to ptr), align 2
  br label %ifend7117.i.i

ifend7117.i.i:                                    ; preds = %ifend6999.i.i, %ifend7076.i.i
  %vid1175.i.i.4 = phi i8 [ 1, %ifend7076.i.i ], [ %vid1175.i.i.3, %ifend6999.i.i ]
  %component_id_id1175.i.i.4 = phi i64 [ 314, %ifend7076.i.i ], [ %component_id_id1175.i.i.3, %ifend6999.i.i ]
  %component_top_id_id1175.i.i.4 = phi i64 [ 6677576169528730736, %ifend7076.i.i ], [ %component_top_id_id1175.i.i.3, %ifend6999.i.i ]
  %ld7119.i.i = load i8, ptr inttoptr (i64 1415659455472 to ptr), align 16
  %ld7123.i.i = load i8, ptr inttoptr (i64 1415659455456 to ptr), align 32
  %715 = and i8 %ld7119.i.i, 1
  %op7128.i.i6880 = and i8 %715, %ld7123.i.i
  store i8 %op7128.i.i6880, ptr inttoptr (i64 1415659455630 to ptr), align 2
  store i8 %op7128.i.i6880, ptr inttoptr (i64 1415659455631 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455633 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455632 to ptr), align 16
  store i8 0, ptr inttoptr (i64 1415659455634 to ptr), align 2
  %ld7157.i.i = load i8, ptr inttoptr (i64 1415659455630 to ptr), align 2
  %716 = and i8 %ld7157.i.i, 1
  %cmp7160.i.i.not = icmp eq i8 %716, 0
  br i1 %cmp7160.i.i.not, label %ifend7245.i.i, label %ifend7204.i.i

ifend7204.i.i:                                    ; preds = %ifend7117.i.i
  store i8 1, ptr inttoptr (i64 1415659455633 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455635 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455632 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659455634 to ptr), align 2
  br label %ifend7245.i.i

ifend7245.i.i:                                    ; preds = %ifend7117.i.i, %ifend7204.i.i
  %ld7247.i.i = load i8, ptr inttoptr (i64 1415659455470 to ptr), align 2
  %ld7251.i.i = load i8, ptr inttoptr (i64 1415659455460 to ptr), align 4
  %717 = and i8 %ld7247.i.i, 1
  %op7256.i.i6881 = and i8 %717, %ld7251.i.i
  store i8 %op7256.i.i6881, ptr inttoptr (i64 1415659455636 to ptr), align 4
  store i8 %op7256.i.i6881, ptr inttoptr (i64 1415659455637 to ptr), align 1
  %ld7275.i.i = load i8, ptr inttoptr (i64 1415659455636 to ptr), align 4
  %718 = and i8 %ld7275.i.i, 1
  %cmp7278.i.i.not = icmp eq i8 %718, 0
  br i1 %cmp7278.i.i.not, label %ifend7363.i.i, label %then7281.i.i

then7281.i.i:                                     ; preds = %ifend7245.i.i
  %cmp7292.i.i.not = icmp eq i64 %component_id_id1175.i.i.4, 0
  %cmp7305.i.i.not = icmp eq i8 %vid1175.i.i.4, 1
  %or.cond7093 = or i1 %cmp7305.i.i.not, %cmp7292.i.i.not
  br i1 %or.cond7093, label %ifend7322.i.i, label %then7311.i.i

then7311.i.i:                                     ; preds = %then7281.i.i
  store i64 %component_id_id1175.i.i.4, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 355, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1175.i.i.4, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 1, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend7322.i.i

ifend7322.i.i:                                    ; preds = %then7281.i.i, %then7311.i.i
  store i8 1, ptr inttoptr (i64 1415659455639 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455647 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455638 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455646 to ptr), align 2
  br label %ifend7363.i.i

ifend7363.i.i:                                    ; preds = %ifend7245.i.i, %ifend7322.i.i
  %ld7365.i.i = load i8, ptr inttoptr (i64 1415659455470 to ptr), align 2
  %ld7369.i.i = load i8, ptr inttoptr (i64 1415659455458 to ptr), align 2
  %719 = and i8 %ld7365.i.i, 1
  %op7374.i.i6882 = and i8 %719, %ld7369.i.i
  store i8 %op7374.i.i6882, ptr inttoptr (i64 1415659455652 to ptr), align 4
  store i8 %op7374.i.i6882, ptr inttoptr (i64 1415659455653 to ptr), align 1
  %ld7393.i.i = load i8, ptr inttoptr (i64 1415659455652 to ptr), align 4
  %720 = and i8 %ld7393.i.i, 1
  %cmp7396.i.i.not = icmp eq i8 %720, 0
  br i1 %cmp7396.i.i.not, label %ifend7481.i.i, label %then7399.i.i

then7399.i.i:                                     ; preds = %ifend7363.i.i
  %ld7402.i.i = load i32, ptr inttoptr (i64 1415659454994 to ptr), align 2
  %cmp7410.i.i.not = icmp eq i64 %component_id_id2314.i.i.2, 0
  %cmp7423.i.i.not = icmp eq i32 %vid2314.i.i.2, %ld7402.i.i
  %or.cond7094 = select i1 %cmp7410.i.i.not, i1 true, i1 %cmp7423.i.i.not
  br i1 %or.cond7094, label %ifend7440.i.i, label %then7429.i.i

then7429.i.i:                                     ; preds = %then7399.i.i
  %z7419.i.i = zext i32 %ld7402.i.i to i64
  %z7416.i.i = zext i32 %vid2314.i.i.2 to i64
  store i64 %component_id_id2314.i.i.2, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 300, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.2, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z7416.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z7419.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend7440.i.i

ifend7440.i.i:                                    ; preds = %then7399.i.i, %then7429.i.i
  %op7449.i.i6883 = or i32 %ld7402.i.i, %vid2314.i.i.2
  store i32 %ld7402.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld7402.i.i, ptr inttoptr (i64 1415659456788 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456787 to ptr), align 1
  br label %ifend7481.i.i

ifend7481.i.i:                                    ; preds = %ifend7363.i.i, %ifend7440.i.i
  %vid2314.i.i.3 = phi i32 [ %op7449.i.i6883, %ifend7440.i.i ], [ %vid2314.i.i.2, %ifend7363.i.i ]
  %component_id_id2314.i.i.3 = phi i64 [ 300, %ifend7440.i.i ], [ %component_id_id2314.i.i.2, %ifend7363.i.i ]
  %component_top_id_id2314.i.i.3 = phi i64 [ 6677576169528730736, %ifend7440.i.i ], [ %component_top_id_id2314.i.i.2, %ifend7363.i.i ]
  %ld7483.i.i = load i8, ptr inttoptr (i64 1415659455470 to ptr), align 2
  %ld7487.i.i = load i8, ptr inttoptr (i64 1415659455456 to ptr), align 32
  %721 = and i8 %ld7483.i.i, 1
  %op7492.i.i6884 = and i8 %721, %ld7487.i.i
  store i8 %op7492.i.i6884, ptr inttoptr (i64 1415659455654 to ptr), align 2
  store i8 %op7492.i.i6884, ptr inttoptr (i64 1415659455655 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455657 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455656 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1415659455658 to ptr), align 2
  %ld7521.i.i = load i8, ptr inttoptr (i64 1415659455654 to ptr), align 2
  %722 = and i8 %ld7521.i.i, 1
  %cmp7524.i.i.not = icmp eq i8 %722, 0
  br i1 %cmp7524.i.i.not, label %ifend7609.i.i, label %ifend7568.i.i

ifend7568.i.i:                                    ; preds = %ifend7481.i.i
  store i8 1, ptr inttoptr (i64 1415659455657 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455659 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455656 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659455658 to ptr), align 2
  br label %ifend7609.i.i

ifend7609.i.i:                                    ; preds = %ifend7481.i.i, %ifend7568.i.i
  %ld7611.i.i = load i8, ptr inttoptr (i64 1415659455633 to ptr), align 1
  %ld7615.i.i = load i8, ptr inttoptr (i64 1415659455657 to ptr), align 1
  %723 = or i8 %ld7615.i.i, %ld7611.i.i
  %op7620.i.i6885 = and i8 %723, 1
  store i8 %op7620.i.i6885, ptr inttoptr (i64 1415659455660 to ptr), align 4
  store i8 %op7620.i.i6885, ptr inttoptr (i64 1415659455661 to ptr), align 1
  %ld7639.i.i = load i8, ptr inttoptr (i64 1415659455660 to ptr), align 4
  %724 = and i8 %ld7639.i.i, 1
  %cmp7642.i.i.not = icmp eq i8 %724, 0
  br i1 %cmp7642.i.i.not, label %ifend7727.i.i, label %then7645.i.i

then7645.i.i:                                     ; preds = %ifend7609.i.i
  %cmp7669.i.i.not.not = icmp eq i8 %vid2164.i.i.0, 0
  %or.cond7095 = select i1 %cmp2134.i.i.not, i1 %cmp7669.i.i.not.not, i1 false
  br i1 %or.cond7095, label %then7675.i.i, label %ifend7686.i.i

then7675.i.i:                                     ; preds = %then7645.i.i
  store i64 %component_id_id2164.i.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 354, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2164.i.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 108, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 1, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend7686.i.i

ifend7686.i.i:                                    ; preds = %then7645.i.i, %then7675.i.i
  store i8 1, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456634 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456633 to ptr), align 1
  br label %ifend7727.i.i

ifend7727.i.i:                                    ; preds = %ifend7609.i.i, %ifend7686.i.i
  %vid2164.i.i.1 = phi i8 [ 1, %ifend7686.i.i ], [ %vid2164.i.i.0, %ifend7609.i.i ]
  %component_id_id2164.i.i.1 = phi i64 [ 354, %ifend7686.i.i ], [ %component_id_id2164.i.i.0, %ifend7609.i.i ]
  %component_top_id_id2164.i.i.1 = phi i64 [ 6677576169528730736, %ifend7686.i.i ], [ %component_top_id_id2164.i.i.0, %ifend7609.i.i ]
  %ld7729.i.i = load i8, ptr inttoptr (i64 1415659455470 to ptr), align 2
  %ld7733.i.i = load i8, ptr inttoptr (i64 1415659455454 to ptr), align 2
  %725 = and i8 %ld7729.i.i, 1
  %op7738.i.i6886 = and i8 %725, %ld7733.i.i
  store i8 %op7738.i.i6886, ptr inttoptr (i64 1415659455662 to ptr), align 2
  store i8 %op7738.i.i6886, ptr inttoptr (i64 1415659455663 to ptr), align 1
  %ld7757.i.i = load i8, ptr inttoptr (i64 1415659455446 to ptr), align 2
  %726 = and i8 %ld7757.i.i, 63
  store i8 %726, ptr inttoptr (i64 1415659455664 to ptr), align 16
  store i8 %726, ptr inttoptr (i64 1415659455665 to ptr), align 1
  %ld7777.i.i = load i8, ptr inttoptr (i64 1415659455664 to ptr), align 16
  %727 = lshr i8 %ld7777.i.i, 5
  %728 = and i8 %727, 1
  store i8 %728, ptr inttoptr (i64 1415659455666 to ptr), align 2
  store i8 %728, ptr inttoptr (i64 1415659455667 to ptr), align 1
  %ld7801.i.i = load i8, ptr inttoptr (i64 1415659455190 to ptr), align 2
  %ld7805.i.i = load i8, ptr inttoptr (i64 1415659455666 to ptr), align 2
  %729 = and i8 %ld7801.i.i, 1
  %op7810.i.i6887 = and i8 %729, %ld7805.i.i
  store i8 %op7810.i.i6887, ptr inttoptr (i64 1415659455668 to ptr), align 4
  store i8 %op7810.i.i6887, ptr inttoptr (i64 1415659455669 to ptr), align 1
  %ld7829.i.i = load i8, ptr inttoptr (i64 1415659455668 to ptr), align 4
  %730 = and i8 %ld7829.i.i, 1
  %731 = xor i8 %730, 1
  store i8 %731, ptr inttoptr (i64 1415659455670 to ptr), align 2
  store i8 %731, ptr inttoptr (i64 1415659455671 to ptr), align 1
  %ld7852.i.i = load i8, ptr inttoptr (i64 1415659455670 to ptr), align 2
  %732 = and i8 %ld7852.i.i, 1
  %cmp7858.i.i.not = icmp eq i8 %732, 0
  br i1 %cmp7858.i.i.not, label %t_else7862.i.i, label %t_end7863.i.i

t_else7862.i.i:                                   ; preds = %ifend7727.i.i
  %ld7865.i.i = load i8, ptr inttoptr (i64 1415659455288 to ptr), align 8
  %733 = and i8 %ld7865.i.i, 3
  %m7867.i.i = zext nneg i8 %733 to i64
  br label %t_end7863.i.i

t_end7863.i.i:                                    ; preds = %ifend7727.i.i, %t_else7862.i.i
  %cnd7872.i.i = phi i64 [ %m7867.i.i, %t_else7862.i.i ], [ 8, %ifend7727.i.i ]
  %cmp7874.i.i = icmp eq i64 %cnd7872.i.i, 0
  %t7880.i.i = zext i1 %cmp7874.i.i to i8
  store i8 %t7880.i.i, ptr inttoptr (i64 1415659457323 to ptr), align 1
  %cmp7882.i.i = icmp eq i64 %cnd7872.i.i, 1
  %t7888.i.i = zext i1 %cmp7882.i.i to i8
  store i8 %t7888.i.i, ptr inttoptr (i64 1415659457324 to ptr), align 4
  %cmp7890.i.i = icmp eq i64 %cnd7872.i.i, 2
  %t7896.i.i = zext i1 %cmp7890.i.i to i8
  store i8 %t7896.i.i, ptr inttoptr (i64 1415659455672 to ptr), align 8
  store i8 %t7896.i.i, ptr inttoptr (i64 1415659455673 to ptr), align 1
  %cmp7903.i.i = icmp eq i64 %cnd7872.i.i, 3
  %t7909.i.i = zext i1 %cmp7903.i.i to i8
  store i8 %t7909.i.i, ptr inttoptr (i64 1415659455674 to ptr), align 2
  store i8 %t7909.i.i, ptr inttoptr (i64 1415659455675 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659457325 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659457326 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659457327 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659457328 to ptr), align 16
  %ld7948.i.i = load i8, ptr inttoptr (i64 1415659455670 to ptr), align 2
  %734 = and i8 %ld7948.i.i, 1
  %cmp7954.i.i.not = icmp eq i8 %734, 0
  br i1 %cmp7954.i.i.not, label %t_else7958.i.i, label %t_end7959.i.i

t_else7958.i.i:                                   ; preds = %t_end7863.i.i
  %ld7961.i.i = load i8, ptr inttoptr (i64 1415659455286 to ptr), align 2
  %735 = and i8 %ld7961.i.i, 7
  %m7963.i.i = zext nneg i8 %735 to i64
  br label %t_end7959.i.i

t_end7959.i.i:                                    ; preds = %t_end7863.i.i, %t_else7958.i.i
  %cnd7968.i.i = phi i64 [ %m7963.i.i, %t_else7958.i.i ], [ 8, %t_end7863.i.i ]
  %cmp7970.i.i = icmp eq i64 %cnd7968.i.i, 0
  %t7976.i.i = zext i1 %cmp7970.i.i to i8
  store i8 %t7976.i.i, ptr inttoptr (i64 1415659457316 to ptr), align 4
  %cmp7978.i.i = icmp eq i64 %cnd7968.i.i, 1
  %t7984.i.i = zext i1 %cmp7978.i.i to i8
  store i8 %t7984.i.i, ptr inttoptr (i64 1415659457317 to ptr), align 1
  %cmp7986.i.i = icmp eq i64 %cnd7968.i.i, 2
  %t7992.i.i = zext i1 %cmp7986.i.i to i8
  store i8 %t7992.i.i, ptr inttoptr (i64 1415659455676 to ptr), align 4
  store i8 %t7992.i.i, ptr inttoptr (i64 1415659455677 to ptr), align 1
  %cmp7999.i.i = icmp eq i64 %cnd7968.i.i, 3
  %t8005.i.i = zext i1 %cmp7999.i.i to i8
  store i8 %t8005.i.i, ptr inttoptr (i64 1415659457318 to ptr), align 2
  %cmp8007.i.i = icmp eq i64 %cnd7968.i.i, 4
  %t8013.i.i = zext i1 %cmp8007.i.i to i8
  store i8 %t8013.i.i, ptr inttoptr (i64 1415659457319 to ptr), align 1
  %cmp8015.i.i = icmp eq i64 %cnd7968.i.i, 5
  %t8021.i.i = zext i1 %cmp8015.i.i to i8
  store i8 %t8021.i.i, ptr inttoptr (i64 1415659457320 to ptr), align 8
  %cmp8023.i.i = icmp eq i64 %cnd7968.i.i, 6
  %t8029.i.i = zext i1 %cmp8023.i.i to i8
  store i8 %t8029.i.i, ptr inttoptr (i64 1415659457321 to ptr), align 1
  %cmp8031.i.i = icmp eq i64 %cnd7968.i.i, 7
  %t8037.i.i = zext i1 %cmp8031.i.i to i8
  store i8 %t8037.i.i, ptr inttoptr (i64 1415659457322 to ptr), align 2
  %ld8039.i.i = load i8, ptr inttoptr (i64 1415659455676 to ptr), align 4
  %ld8043.i.i = load i8, ptr inttoptr (i64 1415659455672 to ptr), align 8
  %736 = or i8 %ld8043.i.i, %ld8039.i.i
  %ld8051.i.i = load i8, ptr inttoptr (i64 1415659455674 to ptr), align 2
  %op8048.i.i68886890 = or i8 %736, %ld8051.i.i
  %op8056.i.i6889 = and i8 %op8048.i.i68886890, 1
  store i8 %op8056.i.i6889, ptr inttoptr (i64 1415659455678 to ptr), align 2
  store i8 %op8056.i.i6889, ptr inttoptr (i64 1415659455679 to ptr), align 1
  %ld8075.i.i = load i8, ptr inttoptr (i64 1415659455678 to ptr), align 2
  %737 = and i8 %ld8075.i.i, 1
  %cmp8078.i.i.not = icmp eq i8 %737, 0
  br i1 %cmp8078.i.i.not, label %ifend8163.i.i, label %then8081.i.i

then8081.i.i:                                     ; preds = %t_end7959.i.i
  %ld8084.i.i = load i8, ptr inttoptr (i64 1415659455274 to ptr), align 2
  %738 = and i8 %ld8084.i.i, 31
  %cmp8092.i.i.not = icmp eq i64 %component_id_id1966.i.i.4, 0
  %cmp8105.i.i.not = icmp eq i8 %vid1966.i.i.4, %738
  %or.cond7096 = select i1 %cmp8092.i.i.not, i1 true, i1 %cmp8105.i.i.not
  br i1 %or.cond7096, label %ifend8122.i.i, label %then8111.i.i

then8111.i.i:                                     ; preds = %then8081.i.i
  %z8101.i.i = zext nneg i8 %738 to i64
  %z8098.i.i = zext nneg i8 %vid1966.i.i.4 to i64
  store i64 %component_id_id1966.i.i.4, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 230, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1966.i.i.4, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 7705693335316120971, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 217, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z8098.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z8101.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend8122.i.i

ifend8122.i.i:                                    ; preds = %then8081.i.i, %then8111.i.i
  %op8131.i.i6891 = or i8 %738, %vid1966.i.i.4
  store i8 %738, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 %738, ptr inttoptr (i64 1415659456440 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456439 to ptr), align 1
  br label %ifend8163.i.i

ifend8163.i.i:                                    ; preds = %t_end7959.i.i, %ifend8122.i.i
  %vid1966.i.i.5 = phi i8 [ %op8131.i.i6891, %ifend8122.i.i ], [ %vid1966.i.i.4, %t_end7959.i.i ]
  %component_id_id1966.i.i.5 = phi i64 [ 230, %ifend8122.i.i ], [ %component_id_id1966.i.i.4, %t_end7959.i.i ]
  %component_top_id_id1966.i.i.5 = phi i64 [ 7705693335316120971, %ifend8122.i.i ], [ %component_top_id_id1966.i.i.4, %t_end7959.i.i ]
  %ld8165.i.i = load i8, ptr inttoptr (i64 1415659455446 to ptr), align 2
  %739 = and i8 %ld8165.i.i, 63
  store i8 %739, ptr inttoptr (i64 1415659455680 to ptr), align 64
  store i8 %739, ptr inttoptr (i64 1415659455681 to ptr), align 1
  %ld8185.i.i = load i8, ptr inttoptr (i64 1415659455196 to ptr), align 4
  %740 = and i8 %ld8185.i.i, 1
  %cmp8191.i.i.not = icmp eq i8 %740, 0
  br i1 %cmp8191.i.i.not, label %t_else8195.i.i, label %t_end8196.i.i

t_else8195.i.i:                                   ; preds = %ifend8163.i.i
  %ld8198.i.i = load i8, ptr inttoptr (i64 1415659455680 to ptr), align 64
  %741 = and i8 %ld8198.i.i, 7
  %m8200.i.i = zext nneg i8 %741 to i64
  br label %t_end8196.i.i

t_end8196.i.i:                                    ; preds = %ifend8163.i.i, %t_else8195.i.i
  %cnd8205.i.i = phi i64 [ %m8200.i.i, %t_else8195.i.i ], [ 8, %ifend8163.i.i ]
  %cmp8207.i.i = icmp eq i64 %cnd8205.i.i, 0
  %t8213.i.i = zext i1 %cmp8207.i.i to i8
  store i8 %t8213.i.i, ptr inttoptr (i64 1415659457309 to ptr), align 1
  %cmp8215.i.i = icmp eq i64 %cnd8205.i.i, 1
  %t8221.i.i = zext i1 %cmp8215.i.i to i8
  store i8 %t8221.i.i, ptr inttoptr (i64 1415659457310 to ptr), align 2
  %cmp8223.i.i = icmp eq i64 %cnd8205.i.i, 2
  %t8229.i.i = zext i1 %cmp8223.i.i to i8
  store i8 %t8229.i.i, ptr inttoptr (i64 1415659455682 to ptr), align 2
  store i8 %t8229.i.i, ptr inttoptr (i64 1415659455683 to ptr), align 1
  %cmp8236.i.i = icmp eq i64 %cnd8205.i.i, 3
  %t8242.i.i = zext i1 %cmp8236.i.i to i8
  store i8 %t8242.i.i, ptr inttoptr (i64 1415659457311 to ptr), align 1
  %cmp8244.i.i = icmp eq i64 %cnd8205.i.i, 4
  %t8250.i.i = zext i1 %cmp8244.i.i to i8
  store i8 %t8250.i.i, ptr inttoptr (i64 1415659457312 to ptr), align 32
  %cmp8252.i.i = icmp eq i64 %cnd8205.i.i, 5
  %t8258.i.i = zext i1 %cmp8252.i.i to i8
  store i8 %t8258.i.i, ptr inttoptr (i64 1415659457313 to ptr), align 1
  %cmp8260.i.i = icmp eq i64 %cnd8205.i.i, 6
  %t8266.i.i = zext i1 %cmp8260.i.i to i8
  store i8 %t8266.i.i, ptr inttoptr (i64 1415659457314 to ptr), align 2
  %cmp8268.i.i = icmp eq i64 %cnd8205.i.i, 7
  %t8274.i.i = zext i1 %cmp8268.i.i to i8
  store i8 %t8274.i.i, ptr inttoptr (i64 1415659457315 to ptr), align 1
  %ld8276.i.i = load i32, ptr inttoptr (i64 1415659457131 to ptr), align 1
  store i32 %ld8276.i.i, ptr inttoptr (i64 1415659455684 to ptr), align 4
  store i32 %ld8276.i.i, ptr inttoptr (i64 1415659455688 to ptr), align 8
  %ld8296.i.i = load i32, ptr inttoptr (i64 1415659455684 to ptr), align 4
  %shl8300.i.i = shl i32 %ld8296.i.i, 2
  store i32 %shl8300.i.i, ptr inttoptr (i64 1415659455692 to ptr), align 4
  store i32 %shl8300.i.i, ptr inttoptr (i64 1415659455696 to ptr), align 16
  %ld8319.i.i = load i32, ptr inttoptr (i64 1415659455692 to ptr), align 4
  store i32 %ld8319.i.i, ptr inttoptr (i64 1415659455700 to ptr), align 4
  store i32 %ld8319.i.i, ptr inttoptr (i64 1415659455704 to ptr), align 8
  %ld8339.i.i = load i32, ptr inttoptr (i64 1415659455002 to ptr), align 2
  %ld8345.i.i = load i32, ptr inttoptr (i64 1415659455700 to ptr), align 4
  %add.narrowed6892 = add i32 %ld8345.i.i, %ld8339.i.i
  %add.narrowed.overflow6893 = icmp ult i32 %add.narrowed6892, %ld8339.i.i
  store i32 %add.narrowed6892, ptr inttoptr (i64 1415659455708 to ptr), align 4
  store i32 %add.narrowed6892, ptr inttoptr (i64 1415659455712 to ptr), align 32
  %t8388.i.i = zext i1 %add.narrowed.overflow6893 to i8
  store i8 %t8388.i.i, ptr inttoptr (i64 1415659457329 to ptr), align 1
  %ld8390.i.i = load i8, ptr inttoptr (i64 1415659455630 to ptr), align 2
  %742 = and i8 %ld8390.i.i, 1
  %cmp8393.i.i.not = icmp eq i8 %742, 0
  br i1 %cmp8393.i.i.not, label %ifend8478.i.i, label %then8396.i.i

then8396.i.i:                                     ; preds = %t_end8196.i.i
  %ld8399.i.i = load i32, ptr inttoptr (i64 1415659455708 to ptr), align 4
  %cmp8407.i.i.not = icmp eq i64 %component_id_id2314.i.i.3, 0
  %cmp8420.i.i.not = icmp eq i32 %vid2314.i.i.3, %ld8399.i.i
  %or.cond7097 = select i1 %cmp8407.i.i.not, i1 true, i1 %cmp8420.i.i.not
  br i1 %or.cond7097, label %ifend8437.i.i, label %then8426.i.i

then8426.i.i:                                     ; preds = %then8396.i.i
  %z8416.i.i = zext i32 %ld8399.i.i to i64
  %z8413.i.i = zext i32 %vid2314.i.i.3 to i64
  store i64 %component_id_id2314.i.i.3, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 284, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.3, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z8413.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z8416.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend8437.i.i

ifend8437.i.i:                                    ; preds = %then8396.i.i, %then8426.i.i
  %op8446.i.i6894 = or i32 %ld8399.i.i, %vid2314.i.i.3
  store i32 %ld8399.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld8399.i.i, ptr inttoptr (i64 1415659456818 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456817 to ptr), align 1
  br label %ifend8478.i.i

ifend8478.i.i:                                    ; preds = %t_end8196.i.i, %ifend8437.i.i
  %vid2314.i.i.4 = phi i32 [ %op8446.i.i6894, %ifend8437.i.i ], [ %vid2314.i.i.3, %t_end8196.i.i ]
  %component_id_id2314.i.i.4 = phi i64 [ 284, %ifend8437.i.i ], [ %component_id_id2314.i.i.3, %t_end8196.i.i ]
  %component_top_id_id2314.i.i.4 = phi i64 [ 6677576169528730736, %ifend8437.i.i ], [ %component_top_id_id2314.i.i.3, %t_end8196.i.i ]
  %ld8480.i.i = load i32, ptr inttoptr (i64 1415659455692 to ptr), align 4
  store i32 %ld8480.i.i, ptr inttoptr (i64 1415659455716 to ptr), align 4
  store i32 %ld8480.i.i, ptr inttoptr (i64 1415659455720 to ptr), align 8
  %ld8500.i.i = load i32, ptr inttoptr (i64 1415659455344 to ptr), align 16
  %ld8506.i.i = load i32, ptr inttoptr (i64 1415659455716 to ptr), align 4
  %add.narrowed6895 = add i32 %ld8506.i.i, %ld8500.i.i
  %add.narrowed.overflow6896 = icmp ult i32 %add.narrowed6895, %ld8500.i.i
  store i32 %add.narrowed6895, ptr inttoptr (i64 1415659455724 to ptr), align 4
  store i32 %add.narrowed6895, ptr inttoptr (i64 1415659455728 to ptr), align 16
  %t8549.i.i = zext i1 %add.narrowed.overflow6896 to i8
  store i8 %t8549.i.i, ptr inttoptr (i64 1415659457308 to ptr), align 4
  %ld8551.i.i = load i8, ptr inttoptr (i64 1415659455210 to ptr), align 2
  %743 = and i8 %ld8551.i.i, 1
  %cmp8554.i.i.not = icmp eq i8 %743, 0
  br i1 %cmp8554.i.i.not, label %ifend8639.i.i, label %then8557.i.i

then8557.i.i:                                     ; preds = %ifend8478.i.i
  %ld8560.i.i = load i32, ptr inttoptr (i64 1415659455724 to ptr), align 4
  %cmp8581.i.i.not = icmp eq i32 %vid1427.i.i.0, %ld8560.i.i
  %or.cond7098 = select i1 %cmp3432.i.i.not, i1 true, i1 %cmp8581.i.i.not
  br i1 %or.cond7098, label %ifend8598.i.i, label %then8587.i.i

then8587.i.i:                                     ; preds = %then8557.i.i
  %z8577.i.i = zext i32 %ld8560.i.i to i64
  %z8574.i.i = zext i32 %vid1427.i.i.0 to i64
  store i64 %component_id_id1427.i.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 202, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1427.i.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6275358078157056721, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 209, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z8574.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z8577.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend8598.i.i

ifend8598.i.i:                                    ; preds = %then8557.i.i, %then8587.i.i
  %op8607.i.i6897 = or i32 %ld8560.i.i, %vid1427.i.i.0
  store i32 %ld8560.i.i, ptr inttoptr (i64 1415659455891 to ptr), align 1
  store i32 %ld8560.i.i, ptr inttoptr (i64 1415659455906 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455890 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455905 to ptr), align 1
  br label %ifend8639.i.i

ifend8639.i.i:                                    ; preds = %ifend8478.i.i, %ifend8598.i.i
  %vid1427.i.i.1 = phi i32 [ %op8607.i.i6897, %ifend8598.i.i ], [ %vid1427.i.i.0, %ifend8478.i.i ]
  %component_id_id1427.i.i.1 = phi i64 [ 202, %ifend8598.i.i ], [ %component_id_id1427.i.i.0, %ifend8478.i.i ]
  %component_top_id_id1427.i.i.1 = phi i64 [ 6275358078157056721, %ifend8598.i.i ], [ %component_top_id_id1427.i.i.0, %ifend8478.i.i ]
  %ld8641.i.i = load i32, ptr inttoptr (i64 1415659455692 to ptr), align 4
  store i32 %ld8641.i.i, ptr inttoptr (i64 1415659455732 to ptr), align 4
  store i32 %ld8641.i.i, ptr inttoptr (i64 1415659455736 to ptr), align 8
  %ld8661.i.i = load i32, ptr inttoptr (i64 1415659455378 to ptr), align 2
  %ld8667.i.i = load i32, ptr inttoptr (i64 1415659455732 to ptr), align 4
  %add.narrowed6898 = add i32 %ld8667.i.i, %ld8661.i.i
  %add.narrowed.overflow6899 = icmp ult i32 %add.narrowed6898, %ld8661.i.i
  store i32 %add.narrowed6898, ptr inttoptr (i64 1415659455740 to ptr), align 4
  store i32 %add.narrowed6898, ptr inttoptr (i64 1415659455744 to ptr), align 256
  %t8710.i.i = zext i1 %add.narrowed.overflow6899 to i8
  store i8 %t8710.i.i, ptr inttoptr (i64 1415659457301 to ptr), align 1
  %ld8712.i.i = load i8, ptr inttoptr (i64 1415659455090 to ptr), align 2
  %744 = and i8 %ld8712.i.i, 1
  %cmp8715.i.i.not = icmp eq i8 %744, 0
  br i1 %cmp8715.i.i.not, label %ifend8800.i.i, label %then8718.i.i

then8718.i.i:                                     ; preds = %ifend8639.i.i
  %ld8721.i.i = load i32, ptr inttoptr (i64 1415659455740 to ptr), align 4
  %cmp8729.i.i.not = icmp eq i64 %component_id_id1427.i.i.1, 0
  %cmp8742.i.i.not = icmp eq i32 %vid1427.i.i.1, %ld8721.i.i
  %or.cond7099 = select i1 %cmp8729.i.i.not, i1 true, i1 %cmp8742.i.i.not
  br i1 %or.cond7099, label %ifend8759.i.i, label %then8748.i.i

then8748.i.i:                                     ; preds = %then8718.i.i
  %z8738.i.i = zext i32 %ld8721.i.i to i64
  %z8735.i.i = zext i32 %vid1427.i.i.1 to i64
  store i64 %component_id_id1427.i.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 187, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1427.i.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4708516301177758638, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 209, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z8735.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z8738.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend8759.i.i

ifend8759.i.i:                                    ; preds = %then8718.i.i, %then8748.i.i
  %op8768.i.i6900 = or i32 %ld8721.i.i, %vid1427.i.i.1
  store i32 %ld8721.i.i, ptr inttoptr (i64 1415659455891 to ptr), align 1
  store i32 %ld8721.i.i, ptr inttoptr (i64 1415659455901 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455890 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455900 to ptr), align 4
  br label %ifend8800.i.i

ifend8800.i.i:                                    ; preds = %ifend8639.i.i, %ifend8759.i.i
  %vid1427.i.i.2 = phi i32 [ %op8768.i.i6900, %ifend8759.i.i ], [ %vid1427.i.i.1, %ifend8639.i.i ]
  %component_id_id1427.i.i.2 = phi i64 [ 187, %ifend8759.i.i ], [ %component_id_id1427.i.i.1, %ifend8639.i.i ]
  %component_top_id_id1427.i.i.2 = phi i64 [ 4708516301177758638, %ifend8759.i.i ], [ %component_top_id_id1427.i.i.1, %ifend8639.i.i ]
  %ld8802.i.i = load i32, ptr inttoptr (i64 1415659455692 to ptr), align 4
  store i32 %ld8802.i.i, ptr inttoptr (i64 1415659455748 to ptr), align 4
  store i32 %ld8802.i.i, ptr inttoptr (i64 1415659455752 to ptr), align 8
  %ld8822.i.i = load i32, ptr inttoptr (i64 1415659455014 to ptr), align 2
  %ld8828.i.i = load i32, ptr inttoptr (i64 1415659455748 to ptr), align 4
  %add.narrowed6901 = add i32 %ld8828.i.i, %ld8822.i.i
  %add.narrowed.overflow6902 = icmp ult i32 %add.narrowed6901, %ld8822.i.i
  store i32 %add.narrowed6901, ptr inttoptr (i64 1415659455756 to ptr), align 4
  store i32 %add.narrowed6901, ptr inttoptr (i64 1415659455760 to ptr), align 16
  %t8871.i.i = zext i1 %add.narrowed.overflow6902 to i8
  store i8 %t8871.i.i, ptr inttoptr (i64 1415659457296 to ptr), align 16
  %ld8873.i.i = load i8, ptr inttoptr (i64 1415659455206 to ptr), align 2
  %745 = and i8 %ld8873.i.i, 1
  %cmp8876.i.i.not = icmp eq i8 %745, 0
  br i1 %cmp8876.i.i.not, label %ifend8961.i.i, label %then8879.i.i

then8879.i.i:                                     ; preds = %ifend8800.i.i
  %ld8882.i.i = load i32, ptr inttoptr (i64 1415659455756 to ptr), align 4
  %cmp8890.i.i.not = icmp eq i64 %component_id_id2314.i.i.4, 0
  %cmp8903.i.i.not = icmp eq i32 %vid2314.i.i.4, %ld8882.i.i
  %or.cond7100 = select i1 %cmp8890.i.i.not, i1 true, i1 %cmp8903.i.i.not
  br i1 %or.cond7100, label %ifend8920.i.i, label %then8909.i.i

then8909.i.i:                                     ; preds = %then8879.i.i
  %z8899.i.i = zext i32 %ld8882.i.i to i64
  %z8896.i.i = zext i32 %vid2314.i.i.4 to i64
  store i64 %component_id_id2314.i.i.4, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 159, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.4, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 3356952633707275056, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z8896.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z8899.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend8920.i.i

ifend8920.i.i:                                    ; preds = %then8879.i.i, %then8909.i.i
  %op8929.i.i6903 = or i32 %ld8882.i.i, %vid2314.i.i.4
  store i32 %ld8882.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld8882.i.i, ptr inttoptr (i64 1415659456903 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456902 to ptr), align 2
  br label %ifend8961.i.i

ifend8961.i.i:                                    ; preds = %ifend8800.i.i, %ifend8920.i.i
  %vid2314.i.i.5 = phi i32 [ %op8929.i.i6903, %ifend8920.i.i ], [ %vid2314.i.i.4, %ifend8800.i.i ]
  %component_id_id2314.i.i.5 = phi i64 [ 159, %ifend8920.i.i ], [ %component_id_id2314.i.i.4, %ifend8800.i.i ]
  %component_top_id_id2314.i.i.5 = phi i64 [ 3356952633707275056, %ifend8920.i.i ], [ %component_top_id_id2314.i.i.4, %ifend8800.i.i ]
  store i8 1, ptr inttoptr (i64 1415659455764 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659455765 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455766 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455767 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455768 to ptr), align 8
  store i8 0, ptr inttoptr (i64 1415659455773 to ptr), align 1
  %ld8982.i.i = load i8, ptr inttoptr (i64 1415659455766 to ptr), align 2
  %746 = and i8 %ld8982.i.i, 1
  %cmp8985.i.i.not = icmp eq i8 %746, 0
  br i1 %cmp8985.i.i.not, label %ifend9070.i.i, label %ifend9029.i.i

ifend9029.i.i:                                    ; preds = %ifend8961.i.i
  %ld8991.i.i = load i32, ptr inttoptr (i64 1415659457111 to ptr), align 1
  store i32 %ld8991.i.i, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld8991.i.i, ptr inttoptr (i64 1415659455774 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455768 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659455773 to ptr), align 1
  br label %ifend9070.i.i

ifend9070.i.i:                                    ; preds = %ifend8961.i.i, %ifend9029.i.i
  %ld9072.i.i = load i32, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld9072.i.i, ptr inttoptr (i64 1415659455778 to ptr), align 2
  store i32 %ld9072.i.i, ptr inttoptr (i64 1415659455782 to ptr), align 2
  %ld9092.i.i = load i32, ptr inttoptr (i64 1415659455778 to ptr), align 2
  store i32 %ld9092.i.i, ptr inttoptr (i64 1415659455786 to ptr), align 2
  store i32 %ld9092.i.i, ptr inttoptr (i64 1415659455790 to ptr), align 2
  store i32 0, ptr inttoptr (i64 1415659455795 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455794 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659455799 to ptr), align 1
  %ld9122.i.i = load i8, ptr inttoptr (i64 1415659455268 to ptr), align 4
  %747 = and i8 %ld9122.i.i, 1
  %cmp9125.i.i.not = icmp eq i8 %747, 0
  br i1 %cmp9125.i.i.not, label %ifend9210.i.i, label %ifend9169.i.i

ifend9169.i.i:                                    ; preds = %ifend9070.i.i
  %ld9131.i.i = load i32, ptr inttoptr (i64 1415659455786 to ptr), align 2
  store i32 %ld9131.i.i, ptr inttoptr (i64 1415659455795 to ptr), align 1
  store i32 %ld9131.i.i, ptr inttoptr (i64 1415659455800 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659455794 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455799 to ptr), align 1
  br label %ifend9210.i.i

ifend9210.i.i:                                    ; preds = %ifend9070.i.i, %ifend9169.i.i
  store i32 0, ptr inttoptr (i64 1415659455805 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455804 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1415659455809 to ptr), align 1
  %ld9222.i.i = load i8, ptr inttoptr (i64 1415659455266 to ptr), align 2
  %748 = and i8 %ld9222.i.i, 1
  %cmp9225.i.i.not = icmp eq i8 %748, 0
  br i1 %cmp9225.i.i.not, label %ifend9310.i.i, label %ifend9269.i.i

ifend9269.i.i:                                    ; preds = %ifend9210.i.i
  %ld9231.i.i = load i32, ptr inttoptr (i64 1415659455786 to ptr), align 2
  store i32 %ld9231.i.i, ptr inttoptr (i64 1415659455805 to ptr), align 1
  store i32 %ld9231.i.i, ptr inttoptr (i64 1415659455810 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455804 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659455809 to ptr), align 1
  br label %ifend9310.i.i

ifend9310.i.i:                                    ; preds = %ifend9210.i.i, %ifend9269.i.i
  %ld9312.i.i = load i32, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld9312.i.i, ptr inttoptr (i64 1415659455814 to ptr), align 2
  store i32 %ld9312.i.i, ptr inttoptr (i64 1415659455818 to ptr), align 2
  %ld9332.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  store i32 %ld9332.i.i, ptr inttoptr (i64 1415659455822 to ptr), align 2
  store i32 %ld9332.i.i, ptr inttoptr (i64 1415659455826 to ptr), align 2
  %ld9352.i.i = load i32, ptr inttoptr (i64 1415659455822 to ptr), align 2
  %749 = sub i32 0, %ld9352.i.i
  store i32 %749, ptr inttoptr (i64 1415659455830 to ptr), align 2
  store i32 %749, ptr inttoptr (i64 1415659455834 to ptr), align 2
  %ld9373.i.i = load i32, ptr inttoptr (i64 1415659455822 to ptr), align 2
  %750 = lshr i32 %ld9373.i.i, 31
  %t9381.i.i = trunc nuw nsw i32 %750 to i8
  store i8 %t9381.i.i, ptr inttoptr (i64 1415659455838 to ptr), align 2
  store i8 %t9381.i.i, ptr inttoptr (i64 1415659455839 to ptr), align 1
  %ld9397.i.i = load i8, ptr inttoptr (i64 1415659455838 to ptr), align 2
  %751 = and i8 %ld9397.i.i, 1
  %cmp9403.i.i = icmp eq i8 %751, 0
  %.val7220 = load i32, ptr inttoptr (i64 1415659455822 to ptr), align 2
  %.val7221 = load i32, ptr inttoptr (i64 1415659455830 to ptr), align 2
  %cnd9419.i.i.in = select i1 %cmp9403.i.i, i32 %.val7220, i32 %.val7221
  store i32 %cnd9419.i.i.in, ptr inttoptr (i64 1415659455840 to ptr), align 32
  store i32 %cnd9419.i.i.in, ptr inttoptr (i64 1415659455844 to ptr), align 4
  %ld9437.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  store i32 %ld9437.i.i, ptr inttoptr (i64 1415659455848 to ptr), align 8
  store i32 %ld9437.i.i, ptr inttoptr (i64 1415659455852 to ptr), align 4
  %ld9457.i.i = load i32, ptr inttoptr (i64 1415659455848 to ptr), align 8
  %z9458.i.i = zext i32 %ld9457.i.i to i64
  %ld9461.i.i = load i32, ptr inttoptr (i64 1415659454728 to ptr), align 8
  %z9462.i.i = zext i32 %ld9461.i.i to i64
  %shl9464.i.i = shl nuw i64 %z9462.i.i, 32
  %op9465.i.i = or disjoint i64 %shl9464.i.i, %z9458.i.i
  store i64 %op9465.i.i, ptr inttoptr (i64 1415659455856 to ptr), align 16
  store i64 %op9465.i.i, ptr inttoptr (i64 1415659455864 to ptr), align 8
  %ld9471.i.i = load i32, ptr inttoptr (i64 1415659455848 to ptr), align 8
  %752 = lshr i32 %ld9471.i.i, 31
  %t9479.i.i = trunc nuw nsw i32 %752 to i8
  store i8 %t9479.i.i, ptr inttoptr (i64 1415659455872 to ptr), align 128
  store i8 %t9479.i.i, ptr inttoptr (i64 1415659455873 to ptr), align 1
  %ld9495.i.i = load i8, ptr inttoptr (i64 1415659455872 to ptr), align 128
  %753 = and i8 %ld9495.i.i, 1
  %cmp9501.i.i = icmp eq i8 %753, 0
  br i1 %cmp9501.i.i, label %t_then9504.i.i, label %t_else9505.i.i

t_then9504.i.i:                                   ; preds = %ifend9310.i.i
  %ld9508.i.i = load i32, ptr inttoptr (i64 1415659455848 to ptr), align 8
  %z9509.i.i = zext i32 %ld9508.i.i to i64
  br label %t_end9506.i.i

t_else9505.i.i:                                   ; preds = %ifend9310.i.i
  %ld9512.i.i = load i64, ptr inttoptr (i64 1415659455856 to ptr), align 16
  br label %t_end9506.i.i

t_end9506.i.i:                                    ; preds = %t_else9505.i.i, %t_then9504.i.i
  %cnd9513.i.i = phi i64 [ %z9509.i.i, %t_then9504.i.i ], [ %ld9512.i.i, %t_else9505.i.i ]
  store i64 %cnd9513.i.i, ptr inttoptr (i64 1415659455874 to ptr), align 2
  store i64 %cnd9513.i.i, ptr inttoptr (i64 1415659455882 to ptr), align 2
  store i32 0, ptr inttoptr (i64 1415659456372 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1415659456371 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456391 to ptr), align 1
  %ld9529.i.i = load i8, ptr inttoptr (i64 1415659455608 to ptr), align 8
  %754 = and i8 %ld9529.i.i, 1
  %cmp9532.i.i.not = icmp eq i8 %754, 0
  br i1 %cmp9532.i.i.not, label %ifend9617.i.i, label %ifend9576.i.i

ifend9576.i.i:                                    ; preds = %t_end9506.i.i
  %ld9538.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  store i32 %ld9538.i.i, ptr inttoptr (i64 1415659456372 to ptr), align 4
  store i32 %ld9538.i.i, ptr inttoptr (i64 1415659456392 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659456371 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456391 to ptr), align 1
  br label %ifend9617.i.i

ifend9617.i.i:                                    ; preds = %t_end9506.i.i, %ifend9576.i.i
  %vid1908.i.i.0 = phi i32 [ %ld9538.i.i, %ifend9576.i.i ], [ 0, %t_end9506.i.i ]
  %component_id_id1908.i.i.0 = phi i64 [ 302, %ifend9576.i.i ], [ 0, %t_end9506.i.i ]
  %component_top_id_id1908.i.i.0 = phi i64 [ 6677576169528730736, %ifend9576.i.i ], [ 0, %t_end9506.i.i ]
  store i32 0, ptr inttoptr (i64 1415659456342 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659456341 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456361 to ptr), align 1
  %ld9629.i.i = load i8, ptr inttoptr (i64 1415659455628 to ptr), align 4
  %755 = and i8 %ld9629.i.i, 1
  %cmp9632.i.i.not = icmp eq i8 %755, 0
  br i1 %cmp9632.i.i.not, label %ifend9717.i.i, label %ifend9676.i.i

ifend9676.i.i:                                    ; preds = %ifend9617.i.i
  %ld9638.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  store i32 %ld9638.i.i, ptr inttoptr (i64 1415659456342 to ptr), align 2
  store i32 %ld9638.i.i, ptr inttoptr (i64 1415659456362 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456341 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456361 to ptr), align 1
  br label %ifend9717.i.i

ifend9717.i.i:                                    ; preds = %ifend9617.i.i, %ifend9676.i.i
  %vid1878.i.i.0 = phi i32 [ %ld9638.i.i, %ifend9676.i.i ], [ 0, %ifend9617.i.i ]
  %component_id_id1878.i.i.0 = phi i64 [ 301, %ifend9676.i.i ], [ 0, %ifend9617.i.i ]
  %component_top_id_id1878.i.i.0 = phi i64 [ 6677576169528730736, %ifend9676.i.i ], [ 0, %ifend9617.i.i ]
  %ld9719.i.i = load i8, ptr inttoptr (i64 1415659455660 to ptr), align 4
  %756 = and i8 %ld9719.i.i, 1
  %cmp9722.i.i.not = icmp eq i8 %756, 0
  br i1 %cmp9722.i.i.not, label %ifend9807.i.i, label %then9725.i.i

then9725.i.i:                                     ; preds = %ifend9717.i.i
  %ld9728.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %cmp9736.i.i.not = icmp eq i64 %component_id_id1427.i.i.2, 0
  %cmp9749.i.i.not = icmp eq i32 %vid1427.i.i.2, %ld9728.i.i
  %or.cond7102 = select i1 %cmp9736.i.i.not, i1 true, i1 %cmp9749.i.i.not
  br i1 %or.cond7102, label %ifend9766.i.i, label %then9755.i.i

then9755.i.i:                                     ; preds = %then9725.i.i
  %z9745.i.i = zext i32 %ld9728.i.i to i64
  %z9742.i.i = zext i32 %vid1427.i.i.2 to i64
  store i64 %component_id_id1427.i.i.2, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 278, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1427.i.i.2, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 209, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z9742.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z9745.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend9766.i.i

ifend9766.i.i:                                    ; preds = %then9725.i.i, %then9755.i.i
  store i32 %ld9728.i.i, ptr inttoptr (i64 1415659455891 to ptr), align 1
  store i32 %ld9728.i.i, ptr inttoptr (i64 1415659455911 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455890 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659455910 to ptr), align 2
  br label %ifend9807.i.i

ifend9807.i.i:                                    ; preds = %ifend9717.i.i, %ifend9766.i.i
  %ld9809.i.i = load i32, ptr inttoptr (i64 1415659455891 to ptr), align 1
  %757 = lshr i32 %ld9809.i.i, 2
  store i32 %757, ptr inttoptr (i64 1415659455915 to ptr), align 1
  store i32 %757, ptr inttoptr (i64 1415659455919 to ptr), align 1
  %ld9833.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %758 = trunc i32 %ld9833.i.i to i8
  %t9840.i.i = and i8 %758, 31
  store i8 %t9840.i.i, ptr inttoptr (i64 1415659455923 to ptr), align 1
  store i8 %t9840.i.i, ptr inttoptr (i64 1415659455924 to ptr), align 4
  %ld9856.i.i = load i32, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld9856.i.i, ptr inttoptr (i64 1415659455925 to ptr), align 1
  store i32 %ld9856.i.i, ptr inttoptr (i64 1415659455929 to ptr), align 1
  %ld9876.i.i = load i32, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld9876.i.i, ptr inttoptr (i64 1415659455933 to ptr), align 1
  store i32 %ld9876.i.i, ptr inttoptr (i64 1415659455937 to ptr), align 1
  %ld9896.i.i = load i32, ptr inttoptr (i64 1415659455933 to ptr), align 1
  %ld9896.i.i.lobit = lshr i32 %ld9896.i.i, 31
  %t9903.i.i = trunc nuw nsw i32 %ld9896.i.i.lobit to i8
  store i8 %t9903.i.i, ptr inttoptr (i64 1415659455941 to ptr), align 1
  store i8 %t9903.i.i, ptr inttoptr (i64 1415659455942 to ptr), align 2
  %ld9919.i.i = load i8, ptr inttoptr (i64 1415659455941 to ptr), align 1
  %759 = and i8 %ld9919.i.i, 1
  %760 = xor i8 %759, 1
  store i8 %760, ptr inttoptr (i64 1415659455943 to ptr), align 1
  store i8 %760, ptr inttoptr (i64 1415659455944 to ptr), align 8
  %ld9942.i.i = load i8, ptr inttoptr (i64 1415659455246 to ptr), align 2
  %761 = and i8 %ld9942.i.i, 1
  %cmp9945.i.i.not = icmp eq i8 %761, 0
  br i1 %cmp9945.i.i.not, label %ifend10030.i.i, label %then9948.i.i

then9948.i.i:                                     ; preds = %ifend9807.i.i
  %ld9951.i.i = load i8, ptr inttoptr (i64 1415659455943 to ptr), align 1
  %762 = and i8 %ld9951.i.i, 1
  %cmp9959.i.i.not = icmp eq i64 %component_id_id2164.i.i.1, 0
  %cmp9972.i.i.not = icmp eq i8 %vid2164.i.i.1, %762
  %or.cond7103 = select i1 %cmp9959.i.i.not, i1 true, i1 %cmp9972.i.i.not
  br i1 %or.cond7103, label %ifend9989.i.i, label %then9978.i.i

then9978.i.i:                                     ; preds = %then9948.i.i
  %z9968.i.i = zext nneg i8 %762 to i64
  %z9965.i.i = zext nneg i8 %vid2164.i.i.1 to i64
  store i64 %component_id_id2164.i.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 200, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2164.i.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6275358078157056721, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 108, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z9965.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z9968.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend9989.i.i

ifend9989.i.i:                                    ; preds = %then9948.i.i, %then9978.i.i
  %op9998.i.i6904 = or i8 %762, %vid2164.i.i.1
  store i8 %762, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 %762, ptr inttoptr (i64 1415659456630 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456629 to ptr), align 1
  br label %ifend10030.i.i

ifend10030.i.i:                                   ; preds = %ifend9807.i.i, %ifend9989.i.i
  %vid2164.i.i.2 = phi i8 [ %op9998.i.i6904, %ifend9989.i.i ], [ %vid2164.i.i.1, %ifend9807.i.i ]
  %component_id_id2164.i.i.2 = phi i64 [ 200, %ifend9989.i.i ], [ %component_id_id2164.i.i.1, %ifend9807.i.i ]
  %component_top_id_id2164.i.i.2 = phi i64 [ 6275358078157056721, %ifend9989.i.i ], [ %component_top_id_id2164.i.i.1, %ifend9807.i.i ]
  %ld10032.i.i = load i8, ptr inttoptr (i64 1415659455244 to ptr), align 4
  %763 = and i8 %ld10032.i.i, 1
  %cmp10035.i.i.not = icmp eq i8 %763, 0
  br i1 %cmp10035.i.i.not, label %ifend10120.i.i, label %then10038.i.i

then10038.i.i:                                    ; preds = %ifend10030.i.i
  %ld10041.i.i = load i8, ptr inttoptr (i64 1415659455941 to ptr), align 1
  %764 = and i8 %ld10041.i.i, 1
  %cmp10049.i.i.not = icmp eq i64 %component_id_id2164.i.i.2, 0
  %cmp10062.i.i.not = icmp eq i8 %vid2164.i.i.2, %764
  %or.cond7104 = select i1 %cmp10049.i.i.not, i1 true, i1 %cmp10062.i.i.not
  br i1 %or.cond7104, label %ifend10079.i.i, label %then10068.i.i

then10068.i.i:                                    ; preds = %then10038.i.i
  %z10058.i.i = zext nneg i8 %764 to i64
  %z10055.i.i = zext nneg i8 %vid2164.i.i.2 to i64
  store i64 %component_id_id2164.i.i.2, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 198, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2164.i.i.2, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6275358078157056721, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 108, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z10055.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z10058.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend10079.i.i

ifend10079.i.i:                                   ; preds = %then10038.i.i, %then10068.i.i
  %op10088.i.i6905 = or i8 %764, %vid2164.i.i.2
  store i8 %764, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 %764, ptr inttoptr (i64 1415659456632 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456631 to ptr), align 1
  br label %ifend10120.i.i

ifend10120.i.i:                                   ; preds = %ifend10030.i.i, %ifend10079.i.i
  %vid2164.i.i.3 = phi i8 [ %op10088.i.i6905, %ifend10079.i.i ], [ %vid2164.i.i.2, %ifend10030.i.i ]
  %component_id_id2164.i.i.3 = phi i64 [ 198, %ifend10079.i.i ], [ %component_id_id2164.i.i.2, %ifend10030.i.i ]
  %component_top_id_id2164.i.i.3 = phi i64 [ 6275358078157056721, %ifend10079.i.i ], [ %component_top_id_id2164.i.i.2, %ifend10030.i.i ]
  %ld10122.i.i = load i32, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld10122.i.i, ptr inttoptr (i64 1415659455945 to ptr), align 1
  store i32 %ld10122.i.i, ptr inttoptr (i64 1415659455949 to ptr), align 1
  %ld10142.i.i = load i32, ptr inttoptr (i64 1415659455945 to ptr), align 1
  %cmp10146.i.i = icmp eq i32 %ld10142.i.i, 0
  %t10149.i.i = zext i1 %cmp10146.i.i to i8
  store i8 %t10149.i.i, ptr inttoptr (i64 1415659455953 to ptr), align 1
  store i8 %t10149.i.i, ptr inttoptr (i64 1415659455954 to ptr), align 2
  %ld10165.i.i = load i32, ptr inttoptr (i64 1415659455945 to ptr), align 1
  %ld10165.i.i.lobit = lshr i32 %ld10165.i.i, 31
  %t10174.i.i = trunc nuw nsw i32 %ld10165.i.i.lobit to i8
  store i8 %t10174.i.i, ptr inttoptr (i64 1415659455955 to ptr), align 1
  store i8 %t10174.i.i, ptr inttoptr (i64 1415659455956 to ptr), align 4
  %ld10190.i.i = load i8, ptr inttoptr (i64 1415659455955 to ptr), align 1
  %ld10194.i.i = load i8, ptr inttoptr (i64 1415659455953 to ptr), align 1
  %765 = or i8 %ld10194.i.i, %ld10190.i.i
  %op10199.i.i6906 = and i8 %765, 1
  store i8 %op10199.i.i6906, ptr inttoptr (i64 1415659455957 to ptr), align 1
  store i8 %op10199.i.i6906, ptr inttoptr (i64 1415659455958 to ptr), align 2
  %ld10218.i.i = load i8, ptr inttoptr (i64 1415659455957 to ptr), align 1
  %766 = and i8 %ld10218.i.i, 1
  %767 = xor i8 %766, 1
  store i8 %767, ptr inttoptr (i64 1415659455959 to ptr), align 1
  store i8 %767, ptr inttoptr (i64 1415659455960 to ptr), align 8
  %ld10241.i.i = load i8, ptr inttoptr (i64 1415659455100 to ptr), align 4
  %768 = and i8 %ld10241.i.i, 1
  %cmp10244.i.i.not = icmp eq i8 %768, 0
  br i1 %cmp10244.i.i.not, label %ifend10329.i.i, label %then10247.i.i

then10247.i.i:                                    ; preds = %ifend10120.i.i
  %ld10250.i.i = load i8, ptr inttoptr (i64 1415659455959 to ptr), align 1
  %769 = and i8 %ld10250.i.i, 1
  %cmp10258.i.i.not = icmp eq i64 %component_id_id2164.i.i.3, 0
  %cmp10271.i.i.not = icmp eq i8 %vid2164.i.i.3, %769
  %or.cond7105 = select i1 %cmp10258.i.i.not, i1 true, i1 %cmp10271.i.i.not
  br i1 %or.cond7105, label %ifend10288.i.i, label %then10277.i.i

then10277.i.i:                                    ; preds = %then10247.i.i
  %z10267.i.i = zext nneg i8 %769 to i64
  %z10264.i.i = zext nneg i8 %vid2164.i.i.3 to i64
  store i64 %component_id_id2164.i.i.3, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 182, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2164.i.i.3, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4708516301177758638, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 108, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z10264.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z10267.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend10288.i.i

ifend10288.i.i:                                   ; preds = %then10247.i.i, %then10277.i.i
  %op10297.i.i6907 = or i8 %769, %vid2164.i.i.3
  store i8 %769, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 %769, ptr inttoptr (i64 1415659456636 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456635 to ptr), align 1
  br label %ifend10329.i.i

ifend10329.i.i:                                   ; preds = %ifend10120.i.i, %ifend10288.i.i
  %vid2164.i.i.4 = phi i8 [ %op10297.i.i6907, %ifend10288.i.i ], [ %vid2164.i.i.3, %ifend10120.i.i ]
  %component_id_id2164.i.i.4 = phi i64 [ 182, %ifend10288.i.i ], [ %component_id_id2164.i.i.3, %ifend10120.i.i ]
  %component_top_id_id2164.i.i.4 = phi i64 [ 4708516301177758638, %ifend10288.i.i ], [ %component_top_id_id2164.i.i.3, %ifend10120.i.i ]
  %ld10331.i.i = load i8, ptr inttoptr (i64 1415659455098 to ptr), align 2
  %770 = and i8 %ld10331.i.i, 1
  %cmp10334.i.i.not = icmp eq i8 %770, 0
  br i1 %cmp10334.i.i.not, label %ifend10419.i.i, label %then10337.i.i

then10337.i.i:                                    ; preds = %ifend10329.i.i
  %ld10340.i.i = load i8, ptr inttoptr (i64 1415659455957 to ptr), align 1
  %771 = and i8 %ld10340.i.i, 1
  %cmp10348.i.i.not = icmp eq i64 %component_id_id2164.i.i.4, 0
  %cmp10361.i.i.not = icmp eq i8 %vid2164.i.i.4, %771
  %or.cond7106 = select i1 %cmp10348.i.i.not, i1 true, i1 %cmp10361.i.i.not
  br i1 %or.cond7106, label %ifend10378.i.i, label %then10367.i.i

then10367.i.i:                                    ; preds = %then10337.i.i
  %z10357.i.i = zext nneg i8 %771 to i64
  %z10354.i.i = zext nneg i8 %vid2164.i.i.4 to i64
  store i64 %component_id_id2164.i.i.4, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 181, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2164.i.i.4, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4708516301177758638, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 108, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z10354.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z10357.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend10378.i.i

ifend10378.i.i:                                   ; preds = %then10337.i.i, %then10367.i.i
  %op10387.i.i6908 = or i8 %771, %vid2164.i.i.4
  store i8 %771, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 %771, ptr inttoptr (i64 1415659456640 to ptr), align 128
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456639 to ptr), align 1
  br label %ifend10419.i.i

ifend10419.i.i:                                   ; preds = %ifend10329.i.i, %ifend10378.i.i
  %vid2164.i.i.5 = phi i8 [ %op10387.i.i6908, %ifend10378.i.i ], [ %vid2164.i.i.4, %ifend10329.i.i ]
  %component_id_id2164.i.i.5 = phi i64 [ 181, %ifend10378.i.i ], [ %component_id_id2164.i.i.4, %ifend10329.i.i ]
  %component_top_id_id2164.i.i.5 = phi i64 [ 4708516301177758638, %ifend10378.i.i ], [ %component_top_id_id2164.i.i.4, %ifend10329.i.i ]
  %ld10421.i.i = load i32, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld10421.i.i, ptr inttoptr (i64 1415659455961 to ptr), align 1
  store i32 %ld10421.i.i, ptr inttoptr (i64 1415659455965 to ptr), align 1
  %ld10441.i.i = load i32, ptr inttoptr (i64 1415659455404 to ptr), align 4
  %ld10447.i.i = load i32, ptr inttoptr (i64 1415659455961 to ptr), align 1
  %add.narrowed6909 = add i32 %ld10447.i.i, %ld10441.i.i
  %add.narrowed.overflow6910 = icmp ult i32 %add.narrowed6909, %ld10441.i.i
  store i32 %add.narrowed6909, ptr inttoptr (i64 1415659455969 to ptr), align 1
  store i32 %add.narrowed6909, ptr inttoptr (i64 1415659455973 to ptr), align 1
  %t10490.i.i = zext i1 %add.narrowed.overflow6910 to i8
  store i8 %t10490.i.i, ptr inttoptr (i64 1415659457273 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1415659455978 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659455977 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659455982 to ptr), align 2
  %ld10502.i.i = load i8, ptr inttoptr (i64 1415659455186 to ptr), align 2
  %772 = and i8 %ld10502.i.i, 1
  %cmp10505.i.i.not = icmp eq i8 %772, 0
  br i1 %cmp10505.i.i.not, label %ifend10590.i.i, label %ifend10549.i.i

ifend10549.i.i:                                   ; preds = %ifend10419.i.i
  %ld10511.i.i = load i32, ptr inttoptr (i64 1415659455969 to ptr), align 1
  store i32 %ld10511.i.i, ptr inttoptr (i64 1415659455978 to ptr), align 2
  store i32 %ld10511.i.i, ptr inttoptr (i64 1415659455983 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455977 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659455982 to ptr), align 2
  br label %ifend10590.i.i

ifend10590.i.i:                                   ; preds = %ifend10419.i.i, %ifend10549.i.i
  %ld10592.i.i = load i32, ptr inttoptr (i64 1415659455769 to ptr), align 1
  store i32 %ld10592.i.i, ptr inttoptr (i64 1415659455987 to ptr), align 1
  store i32 %ld10592.i.i, ptr inttoptr (i64 1415659455991 to ptr), align 1
  %ld10612.i.i = load i32, ptr inttoptr (i64 1415659455987 to ptr), align 1
  %ld10616.i.i = load i16, ptr inttoptr (i64 1415659455412 to ptr), align 4
  %773 = zext i16 %ld10616.i.i to i32
  %op10621.i.i6911 = xor i32 %ld10612.i.i, %773
  store i32 %op10621.i.i6911, ptr inttoptr (i64 1415659455995 to ptr), align 1
  store i32 %op10621.i.i6911, ptr inttoptr (i64 1415659455999 to ptr), align 1
  %ld10640.i.i = load i8, ptr inttoptr (i64 1415659455124 to ptr), align 4
  %774 = and i8 %ld10640.i.i, 1
  %cmp10643.i.i.not = icmp eq i8 %774, 0
  br i1 %cmp10643.i.i.not, label %ifend10728.i.i, label %then10646.i.i

then10646.i.i:                                    ; preds = %ifend10590.i.i
  %ld10649.i.i = load i32, ptr inttoptr (i64 1415659455995 to ptr), align 1
  %cmp10657.i.i.not = icmp eq i64 %component_id_id2314.i.i.5, 0
  %cmp10670.i.i.not = icmp eq i32 %vid2314.i.i.5, %ld10649.i.i
  %or.cond7107 = select i1 %cmp10657.i.i.not, i1 true, i1 %cmp10670.i.i.not
  br i1 %or.cond7107, label %ifend10687.i.i, label %then10676.i.i

then10676.i.i:                                    ; preds = %then10646.i.i
  %z10666.i.i = zext i32 %ld10649.i.i to i64
  %z10663.i.i = zext i32 %vid2314.i.i.5 to i64
  store i64 %component_id_id2314.i.i.5, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 98, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.5, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4400738755849479578, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z10663.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z10666.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend10687.i.i

ifend10687.i.i:                                   ; preds = %then10646.i.i, %then10676.i.i
  %op10696.i.i6912 = or i32 %ld10649.i.i, %vid2314.i.i.5
  store i32 %ld10649.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld10649.i.i, ptr inttoptr (i64 1415659456913 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456912 to ptr), align 16
  br label %ifend10728.i.i

ifend10728.i.i:                                   ; preds = %ifend10590.i.i, %ifend10687.i.i
  %vid2314.i.i.6 = phi i32 [ %op10696.i.i6912, %ifend10687.i.i ], [ %vid2314.i.i.5, %ifend10590.i.i ]
  %component_id_id2314.i.i.6 = phi i64 [ 98, %ifend10687.i.i ], [ %component_id_id2314.i.i.5, %ifend10590.i.i ]
  %component_top_id_id2314.i.i.6 = phi i64 [ 4400738755849479578, %ifend10687.i.i ], [ %component_top_id_id2314.i.i.5, %ifend10590.i.i ]
  %ld10730.i.i = load i32, ptr inttoptr (i64 1415659455987 to ptr), align 1
  %ld10734.i.i = load i16, ptr inttoptr (i64 1415659455412 to ptr), align 4
  %775 = zext i16 %ld10734.i.i to i32
  %op10739.i.i6913 = or i32 %ld10730.i.i, %775
  store i32 %op10739.i.i6913, ptr inttoptr (i64 1415659456003 to ptr), align 1
  store i32 %op10739.i.i6913, ptr inttoptr (i64 1415659456007 to ptr), align 1
  %ld10758.i.i = load i8, ptr inttoptr (i64 1415659455122 to ptr), align 2
  %776 = and i8 %ld10758.i.i, 1
  %cmp10761.i.i.not = icmp eq i8 %776, 0
  br i1 %cmp10761.i.i.not, label %ifend10846.i.i, label %then10764.i.i

then10764.i.i:                                    ; preds = %ifend10728.i.i
  %ld10767.i.i = load i32, ptr inttoptr (i64 1415659456003 to ptr), align 1
  %cmp10775.i.i.not = icmp eq i64 %component_id_id2314.i.i.6, 0
  %cmp10788.i.i.not = icmp eq i32 %vid2314.i.i.6, %ld10767.i.i
  %or.cond7108 = select i1 %cmp10775.i.i.not, i1 true, i1 %cmp10788.i.i.not
  br i1 %or.cond7108, label %ifend10805.i.i, label %then10794.i.i

then10794.i.i:                                    ; preds = %then10764.i.i
  %z10784.i.i = zext i32 %ld10767.i.i to i64
  %z10781.i.i = zext i32 %vid2314.i.i.6 to i64
  store i64 %component_id_id2314.i.i.6, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 99, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.6, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4400738755849479578, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z10781.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z10784.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend10805.i.i

ifend10805.i.i:                                   ; preds = %then10764.i.i, %then10794.i.i
  %op10814.i.i6914 = or i32 %ld10767.i.i, %vid2314.i.i.6
  store i32 %ld10767.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld10767.i.i, ptr inttoptr (i64 1415659456918 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456917 to ptr), align 1
  br label %ifend10846.i.i

ifend10846.i.i:                                   ; preds = %ifend10728.i.i, %ifend10805.i.i
  %vid2314.i.i.7 = phi i32 [ %op10814.i.i6914, %ifend10805.i.i ], [ %vid2314.i.i.6, %ifend10728.i.i ]
  %component_id_id2314.i.i.7 = phi i64 [ 99, %ifend10805.i.i ], [ %component_id_id2314.i.i.6, %ifend10728.i.i ]
  %component_top_id_id2314.i.i.7 = phi i64 [ 4400738755849479578, %ifend10805.i.i ], [ %component_top_id_id2314.i.i.6, %ifend10728.i.i ]
  %ld10848.i.i = load i32, ptr inttoptr (i64 1415659455987 to ptr), align 1
  %ld10852.i.i = load i16, ptr inttoptr (i64 1415659455412 to ptr), align 4
  %777 = zext i16 %ld10852.i.i to i32
  %op10857.i.i6915 = and i32 %ld10848.i.i, %777
  store i32 %op10857.i.i6915, ptr inttoptr (i64 1415659456011 to ptr), align 1
  store i32 %op10857.i.i6915, ptr inttoptr (i64 1415659456015 to ptr), align 1
  %ld10876.i.i = load i8, ptr inttoptr (i64 1415659455120 to ptr), align 16
  %778 = and i8 %ld10876.i.i, 1
  %cmp10879.i.i.not = icmp eq i8 %778, 0
  br i1 %cmp10879.i.i.not, label %ifend10964.i.i, label %then10882.i.i

then10882.i.i:                                    ; preds = %ifend10846.i.i
  %ld10885.i.i = load i32, ptr inttoptr (i64 1415659456011 to ptr), align 1
  %cmp10893.i.i.not = icmp eq i64 %component_id_id2314.i.i.7, 0
  %cmp10906.i.i.not = icmp eq i32 %vid2314.i.i.7, %ld10885.i.i
  %or.cond7109 = select i1 %cmp10893.i.i.not, i1 true, i1 %cmp10906.i.i.not
  br i1 %or.cond7109, label %ifend10923.i.i, label %then10912.i.i

then10912.i.i:                                    ; preds = %then10882.i.i
  %z10902.i.i = zext i32 %ld10885.i.i to i64
  %z10899.i.i = zext i32 %vid2314.i.i.7 to i64
  store i64 %component_id_id2314.i.i.7, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 100, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.7, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4400738755849479578, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z10899.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z10902.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend10923.i.i

ifend10923.i.i:                                   ; preds = %then10882.i.i, %then10912.i.i
  %op10932.i.i6916 = or i32 %ld10885.i.i, %vid2314.i.i.7
  store i32 %ld10885.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld10885.i.i, ptr inttoptr (i64 1415659456923 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456922 to ptr), align 2
  br label %ifend10964.i.i

ifend10964.i.i:                                   ; preds = %ifend10846.i.i, %ifend10923.i.i
  %vid2314.i.i.8 = phi i32 [ %op10932.i.i6916, %ifend10923.i.i ], [ %vid2314.i.i.7, %ifend10846.i.i ]
  %component_id_id2314.i.i.8 = phi i64 [ 100, %ifend10923.i.i ], [ %component_id_id2314.i.i.7, %ifend10846.i.i ]
  %component_top_id_id2314.i.i.8 = phi i64 [ 4400738755849479578, %ifend10923.i.i ], [ %component_top_id_id2314.i.i.7, %ifend10846.i.i ]
  %ld10966.i.i = load i32, ptr inttoptr (i64 1415659455987 to ptr), align 1
  %ld10970.i.i = load i32, ptr inttoptr (i64 1415659455430 to ptr), align 2
  %cmp10973.i.i = icmp ult i32 %ld10966.i.i, %ld10970.i.i
  %t10976.i.i = zext i1 %cmp10973.i.i to i8
  store i8 %t10976.i.i, ptr inttoptr (i64 1415659456019 to ptr), align 1
  store i8 %t10976.i.i, ptr inttoptr (i64 1415659456020 to ptr), align 4
  %ld10992.i.i = load i8, ptr inttoptr (i64 1415659455118 to ptr), align 2
  %779 = and i8 %ld10992.i.i, 1
  %cmp10995.i.i.not = icmp eq i8 %779, 0
  br i1 %cmp10995.i.i.not, label %ifend11080.i.i, label %then10998.i.i

then10998.i.i:                                    ; preds = %ifend10964.i.i
  %ld11001.i.i = load i8, ptr inttoptr (i64 1415659456019 to ptr), align 1
  %780 = and i8 %ld11001.i.i, 1
  %cmp11009.i.i.not = icmp eq i64 %component_id_id2314.i.i.8, 0
  br i1 %cmp11009.i.i.not, label %ifend11039.i.i, label %rhs11012.i.i

rhs11012.i.i:                                     ; preds = %then10998.i.i
  %z11015.i.i = zext i32 %vid2314.i.i.8 to i64
  %z11018.i.i = zext nneg i8 %780 to i64
  %cmp11022.i.i.not = icmp eq i64 %z11015.i.i, %z11018.i.i
  br i1 %cmp11022.i.i.not, label %ifend11039.i.i, label %then11028.i.i

then11028.i.i:                                    ; preds = %rhs11012.i.i
  store i64 %component_id_id2314.i.i.8, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 101, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.8, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4400738755849479578, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z11015.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z11018.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend11039.i.i

ifend11039.i.i:                                   ; preds = %rhs11012.i.i, %then10998.i.i, %then11028.i.i
  %781 = zext nneg i8 %780 to i32
  %t11052.i.i = or i32 %vid2314.i.i.8, %781
  store i32 %781, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %781, ptr inttoptr (i64 1415659456933 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456932 to ptr), align 4
  br label %ifend11080.i.i

ifend11080.i.i:                                   ; preds = %ifend10964.i.i, %ifend11039.i.i
  %vid2314.i.i.9 = phi i32 [ %t11052.i.i, %ifend11039.i.i ], [ %vid2314.i.i.8, %ifend10964.i.i ]
  %component_id_id2314.i.i.9 = phi i64 [ 101, %ifend11039.i.i ], [ %component_id_id2314.i.i.8, %ifend10964.i.i ]
  %component_top_id_id2314.i.i.9 = phi i64 [ 4400738755849479578, %ifend11039.i.i ], [ %component_top_id_id2314.i.i.8, %ifend10964.i.i ]
  %ld11082.i.i = load i32, ptr inttoptr (i64 1415659455987 to ptr), align 1
  %ld11086.i.i = load i32, ptr inttoptr (i64 1415659455430 to ptr), align 2
  %cmp11095.i.i = icmp slt i32 %ld11082.i.i, %ld11086.i.i
  %t11098.i.i = zext i1 %cmp11095.i.i to i8
  store i8 %t11098.i.i, ptr inttoptr (i64 1415659456021 to ptr), align 1
  store i8 %t11098.i.i, ptr inttoptr (i64 1415659456022 to ptr), align 2
  %ld11114.i.i = load i8, ptr inttoptr (i64 1415659455116 to ptr), align 4
  %782 = and i8 %ld11114.i.i, 1
  %cmp11117.i.i.not = icmp eq i8 %782, 0
  br i1 %cmp11117.i.i.not, label %ifend11202.i.i, label %then11120.i.i

then11120.i.i:                                    ; preds = %ifend11080.i.i
  %ld11123.i.i = load i8, ptr inttoptr (i64 1415659456021 to ptr), align 1
  %783 = and i8 %ld11123.i.i, 1
  %cmp11131.i.i.not = icmp eq i64 %component_id_id2314.i.i.9, 0
  br i1 %cmp11131.i.i.not, label %ifend11161.i.i, label %rhs11134.i.i

rhs11134.i.i:                                     ; preds = %then11120.i.i
  %z11137.i.i = zext i32 %vid2314.i.i.9 to i64
  %z11140.i.i = zext nneg i8 %783 to i64
  %cmp11144.i.i.not = icmp eq i64 %z11137.i.i, %z11140.i.i
  br i1 %cmp11144.i.i.not, label %ifend11161.i.i, label %then11150.i.i

then11150.i.i:                                    ; preds = %rhs11134.i.i
  store i64 %component_id_id2314.i.i.9, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 102, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.9, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4400738755849479578, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z11137.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z11140.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend11161.i.i

ifend11161.i.i:                                   ; preds = %rhs11134.i.i, %then11120.i.i, %then11150.i.i
  %784 = zext nneg i8 %783 to i32
  %t11174.i.i = or i32 %vid2314.i.i.9, %784
  store i32 %784, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %784, ptr inttoptr (i64 1415659456943 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456942 to ptr), align 2
  br label %ifend11202.i.i

ifend11202.i.i:                                   ; preds = %ifend11080.i.i, %ifend11161.i.i
  %vid2314.i.i.10 = phi i32 [ %t11174.i.i, %ifend11161.i.i ], [ %vid2314.i.i.9, %ifend11080.i.i ]
  %component_id_id2314.i.i.10 = phi i64 [ 102, %ifend11161.i.i ], [ %component_id_id2314.i.i.9, %ifend11080.i.i ]
  %component_top_id_id2314.i.i.10 = phi i64 [ 4400738755849479578, %ifend11161.i.i ], [ %component_top_id_id2314.i.i.9, %ifend11080.i.i ]
  %ld11204.i.i = load i32, ptr inttoptr (i64 1415659455987 to ptr), align 1
  %ld11210.i.i = load i32, ptr inttoptr (i64 1415659455430 to ptr), align 2
  %add.narrowed6917 = add i32 %ld11210.i.i, %ld11204.i.i
  %add.narrowed.overflow6918 = icmp ult i32 %add.narrowed6917, %ld11204.i.i
  store i32 %add.narrowed6917, ptr inttoptr (i64 1415659456023 to ptr), align 1
  store i32 %add.narrowed6917, ptr inttoptr (i64 1415659456027 to ptr), align 1
  %t11253.i.i = zext i1 %add.narrowed.overflow6918 to i8
  store i8 %t11253.i.i, ptr inttoptr (i64 1415659457272 to ptr), align 8
  %ld11255.i.i = load i8, ptr inttoptr (i64 1415659455114 to ptr), align 2
  %785 = and i8 %ld11255.i.i, 1
  %cmp11258.i.i.not = icmp eq i8 %785, 0
  br i1 %cmp11258.i.i.not, label %ifend11343.i.i, label %then11261.i.i

then11261.i.i:                                    ; preds = %ifend11202.i.i
  %ld11264.i.i = load i32, ptr inttoptr (i64 1415659456023 to ptr), align 1
  %cmp11272.i.i.not = icmp eq i64 %component_id_id2314.i.i.10, 0
  %cmp11285.i.i.not = icmp eq i32 %vid2314.i.i.10, %ld11264.i.i
  %or.cond7110 = select i1 %cmp11272.i.i.not, i1 true, i1 %cmp11285.i.i.not
  br i1 %or.cond7110, label %ifend11302.i.i, label %then11291.i.i

then11291.i.i:                                    ; preds = %then11261.i.i
  %z11281.i.i = zext i32 %ld11264.i.i to i64
  %z11278.i.i = zext i32 %vid2314.i.i.10 to i64
  store i64 %component_id_id2314.i.i.10, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 89, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.10, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4400738755849479578, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z11278.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z11281.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend11302.i.i

ifend11302.i.i:                                   ; preds = %then11261.i.i, %then11291.i.i
  %op11311.i.i6919 = or i32 %ld11264.i.i, %vid2314.i.i.10
  store i32 %ld11264.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld11264.i.i, ptr inttoptr (i64 1415659456953 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456952 to ptr), align 8
  br label %ifend11343.i.i

ifend11343.i.i:                                   ; preds = %ifend11202.i.i, %ifend11302.i.i
  %vid2314.i.i.11 = phi i32 [ %op11311.i.i6919, %ifend11302.i.i ], [ %vid2314.i.i.10, %ifend11202.i.i ]
  %component_id_id2314.i.i.11 = phi i64 [ 89, %ifend11302.i.i ], [ %component_id_id2314.i.i.10, %ifend11202.i.i ]
  %component_top_id_id2314.i.i.11 = phi i64 [ 4400738755849479578, %ifend11302.i.i ], [ %component_top_id_id2314.i.i.10, %ifend11202.i.i ]
  store i32 0, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i8 0, ptr inttoptr (i64 1415659456031 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456036 to ptr), align 4
  %ld11360.i.i = load i8, ptr inttoptr (i64 1415659455766 to ptr), align 2
  %786 = and i8 %ld11360.i.i, 1
  %cmp11363.i.i.not = icmp eq i8 %786, 0
  br i1 %cmp11363.i.i.not, label %ifend11448.i.i, label %ifend11407.i.i

ifend11407.i.i:                                   ; preds = %ifend11343.i.i
  %ld11369.i.i = load i32, ptr inttoptr (i64 1415659457103 to ptr), align 1
  store i32 %ld11369.i.i, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i32 %ld11369.i.i, ptr inttoptr (i64 1415659456037 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456031 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456036 to ptr), align 4
  br label %ifend11448.i.i

ifend11448.i.i:                                   ; preds = %ifend11343.i.i, %ifend11407.i.i
  %ld11450.i.i = load i32, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i32 %ld11450.i.i, ptr inttoptr (i64 1415659456047 to ptr), align 1
  store i32 %ld11450.i.i, ptr inttoptr (i64 1415659456051 to ptr), align 1
  %ld11470.i.i = load i32, ptr inttoptr (i64 1415659456047 to ptr), align 1
  store i32 %ld11470.i.i, ptr inttoptr (i64 1415659456055 to ptr), align 1
  store i32 %ld11470.i.i, ptr inttoptr (i64 1415659456059 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1415659456064 to ptr), align 64
  store i8 0, ptr inttoptr (i64 1415659456063 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456068 to ptr), align 4
  %ld11500.i.i = load i8, ptr inttoptr (i64 1415659455268 to ptr), align 4
  %787 = and i8 %ld11500.i.i, 1
  %cmp11503.i.i.not = icmp eq i8 %787, 0
  br i1 %cmp11503.i.i.not, label %ifend11588.i.i, label %ifend11547.i.i

ifend11547.i.i:                                   ; preds = %ifend11448.i.i
  %ld11509.i.i = load i32, ptr inttoptr (i64 1415659456055 to ptr), align 1
  store i32 %ld11509.i.i, ptr inttoptr (i64 1415659456064 to ptr), align 64
  store i32 %ld11509.i.i, ptr inttoptr (i64 1415659456069 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456063 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456068 to ptr), align 4
  br label %ifend11588.i.i

ifend11588.i.i:                                   ; preds = %ifend11448.i.i, %ifend11547.i.i
  store i32 0, ptr inttoptr (i64 1415659456074 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659456073 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456078 to ptr), align 2
  %ld11600.i.i = load i8, ptr inttoptr (i64 1415659455266 to ptr), align 2
  %788 = and i8 %ld11600.i.i, 1
  %cmp11603.i.i.not = icmp eq i8 %788, 0
  br i1 %cmp11603.i.i.not, label %ifend11688.i.i, label %ifend11647.i.i

ifend11647.i.i:                                   ; preds = %ifend11588.i.i
  %ld11609.i.i = load i32, ptr inttoptr (i64 1415659456055 to ptr), align 1
  store i32 %ld11609.i.i, ptr inttoptr (i64 1415659456074 to ptr), align 2
  store i32 %ld11609.i.i, ptr inttoptr (i64 1415659456079 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456073 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456078 to ptr), align 2
  br label %ifend11688.i.i

ifend11688.i.i:                                   ; preds = %ifend11588.i.i, %ifend11647.i.i
  %ld11690.i.i = load i32, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i32 %ld11690.i.i, ptr inttoptr (i64 1415659456083 to ptr), align 1
  store i32 %ld11690.i.i, ptr inttoptr (i64 1415659456087 to ptr), align 1
  %ld11710.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  store i32 %ld11710.i.i, ptr inttoptr (i64 1415659456091 to ptr), align 1
  store i32 %ld11710.i.i, ptr inttoptr (i64 1415659456095 to ptr), align 1
  %ld11730.i.i = load i32, ptr inttoptr (i64 1415659456091 to ptr), align 1
  %789 = lshr i32 %ld11730.i.i, 31
  %t11738.i.i = trunc nuw nsw i32 %789 to i8
  store i8 %t11738.i.i, ptr inttoptr (i64 1415659456099 to ptr), align 1
  store i8 %t11738.i.i, ptr inttoptr (i64 1415659456100 to ptr), align 4
  %ld11754.i.i = load i8, ptr inttoptr (i64 1415659455838 to ptr), align 2
  %ld11758.i.i = load i8, ptr inttoptr (i64 1415659456099 to ptr), align 1
  %790 = xor i8 %ld11758.i.i, %ld11754.i.i
  %op11763.i.i6920 = and i8 %790, 1
  store i8 %op11763.i.i6920, ptr inttoptr (i64 1415659456101 to ptr), align 1
  store i8 %op11763.i.i6920, ptr inttoptr (i64 1415659456102 to ptr), align 2
  %ld11782.i.i = load i32, ptr inttoptr (i64 1415659456091 to ptr), align 1
  %791 = sub i32 0, %ld11782.i.i
  store i32 %791, ptr inttoptr (i64 1415659456103 to ptr), align 1
  store i32 %791, ptr inttoptr (i64 1415659456107 to ptr), align 1
  %ld11804.i.i = load i8, ptr inttoptr (i64 1415659456099 to ptr), align 1
  %792 = and i8 %ld11804.i.i, 1
  %cmp11810.i.i = icmp eq i8 %792, 0
  %.val7222 = load i32, ptr inttoptr (i64 1415659456091 to ptr), align 1
  %.val7223 = load i32, ptr inttoptr (i64 1415659456103 to ptr), align 1
  %cnd11826.i.i.in = select i1 %cmp11810.i.i, i32 %.val7222, i32 %.val7223
  store i32 %cnd11826.i.i.in, ptr inttoptr (i64 1415659456111 to ptr), align 1
  store i32 %cnd11826.i.i.in, ptr inttoptr (i64 1415659456115 to ptr), align 1
  %ld11844.i.i = load i32, ptr inttoptr (i64 1415659455840 to ptr), align 32
  %ld11850.i.i = load i32, ptr inttoptr (i64 1415659456111 to ptr), align 1
  %bz11863.i.i = icmp eq i32 %ld11850.i.i, 0
  %narrow6921 = call i32 @llvm.umax.i32(i32 %ld11850.i.i, i32 1)
  %793 = urem i32 %ld11844.i.i, %narrow6921
  %rz11866.i.i.v = select i1 %bz11863.i.i, i32 %ld11844.i.i, i32 %793
  store i32 %rz11866.i.i.v, ptr inttoptr (i64 1415659456119 to ptr), align 1
  store i32 %rz11866.i.i.v, ptr inttoptr (i64 1415659456123 to ptr), align 1
  %ld11889.i.i = load i32, ptr inttoptr (i64 1415659456119 to ptr), align 1
  %794 = sub i32 0, %ld11889.i.i
  store i32 %794, ptr inttoptr (i64 1415659456127 to ptr), align 1
  store i32 %794, ptr inttoptr (i64 1415659456131 to ptr), align 1
  %ld11911.i.i = load i8, ptr inttoptr (i64 1415659456101 to ptr), align 1
  %795 = and i8 %ld11911.i.i, 1
  %cmp11917.i.i = icmp eq i8 %795, 0
  %.val7224 = load i32, ptr inttoptr (i64 1415659456119 to ptr), align 1
  %.val7225 = load i32, ptr inttoptr (i64 1415659456127 to ptr), align 1
  %cnd11933.i.i.in = select i1 %cmp11917.i.i, i32 %.val7224, i32 %.val7225
  store i32 %cnd11933.i.i.in, ptr inttoptr (i64 1415659456135 to ptr), align 1
  store i32 %cnd11933.i.i.in, ptr inttoptr (i64 1415659456139 to ptr), align 1
  %ld11951.i.i = load i8, ptr inttoptr (i64 1415659455616 to ptr), align 128
  %796 = and i8 %ld11951.i.i, 1
  %cmp11954.i.i.not = icmp eq i8 %796, 0
  br i1 %cmp11954.i.i.not, label %ifend12039.i.i, label %then11957.i.i

then11957.i.i:                                    ; preds = %ifend11688.i.i
  %ld11960.i.i = load i32, ptr inttoptr (i64 1415659456135 to ptr), align 1
  %cmp11981.i.i.not = icmp eq i32 %vid1878.i.i.0, %ld11960.i.i
  %or.cond7112 = select i1 %cmp9632.i.i.not, i1 true, i1 %cmp11981.i.i.not
  br i1 %or.cond7112, label %ifend11998.i.i, label %then11987.i.i

then11987.i.i:                                    ; preds = %then11957.i.i
  %z11977.i.i = zext i32 %ld11960.i.i to i64
  %z11974.i.i = zext i32 %vid1878.i.i.0 to i64
  store i64 %component_id_id1878.i.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 323, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1878.i.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z11974.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z11977.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend11998.i.i

ifend11998.i.i:                                   ; preds = %then11957.i.i, %then11987.i.i
  %op12007.i.i6922 = or i32 %ld11960.i.i, %vid1878.i.i.0
  store i32 %ld11960.i.i, ptr inttoptr (i64 1415659456342 to ptr), align 2
  store i32 %ld11960.i.i, ptr inttoptr (i64 1415659456352 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1415659456341 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456351 to ptr), align 1
  br label %ifend12039.i.i

ifend12039.i.i:                                   ; preds = %ifend11688.i.i, %ifend11998.i.i
  %vid1878.i.i.1 = phi i32 [ %op12007.i.i6922, %ifend11998.i.i ], [ %vid1878.i.i.0, %ifend11688.i.i ]
  %component_id_id1878.i.i.1 = phi i64 [ 323, %ifend11998.i.i ], [ %component_id_id1878.i.i.0, %ifend11688.i.i ]
  %component_top_id_id1878.i.i.1 = phi i64 [ 6677576169528730736, %ifend11998.i.i ], [ %component_top_id_id1878.i.i.0, %ifend11688.i.i ]
  %ld12041.i.i = load i32, ptr inttoptr (i64 1415659455840 to ptr), align 32
  %ld12047.i.i = load i32, ptr inttoptr (i64 1415659456111 to ptr), align 1
  %bz12060.i.i = icmp eq i32 %ld12047.i.i, 0
  %narrow6923 = call i32 @llvm.umax.i32(i32 %ld12047.i.i, i32 1)
  %797 = udiv i32 %ld12041.i.i, %narrow6923
  %narrow6924 = select i1 %bz12060.i.i, i32 0, i32 %797
  store i32 %narrow6924, ptr inttoptr (i64 1415659456143 to ptr), align 1
  store i32 %narrow6924, ptr inttoptr (i64 1415659456147 to ptr), align 1
  %ld12086.i.i = load i32, ptr inttoptr (i64 1415659456143 to ptr), align 1
  %798 = sub i32 0, %ld12086.i.i
  store i32 %798, ptr inttoptr (i64 1415659456151 to ptr), align 1
  store i32 %798, ptr inttoptr (i64 1415659456155 to ptr), align 1
  %ld12108.i.i = load i8, ptr inttoptr (i64 1415659456101 to ptr), align 1
  %799 = and i8 %ld12108.i.i, 1
  %cmp12114.i.i = icmp eq i8 %799, 0
  %.val7226 = load i32, ptr inttoptr (i64 1415659456143 to ptr), align 1
  %.val7227 = load i32, ptr inttoptr (i64 1415659456151 to ptr), align 1
  %cnd12130.i.i.in = select i1 %cmp12114.i.i, i32 %.val7226, i32 %.val7227
  store i32 %cnd12130.i.i.in, ptr inttoptr (i64 1415659456159 to ptr), align 1
  store i32 %cnd12130.i.i.in, ptr inttoptr (i64 1415659456163 to ptr), align 1
  %ld12148.i.i = load i8, ptr inttoptr (i64 1415659455616 to ptr), align 128
  %800 = and i8 %ld12148.i.i, 1
  %cmp12151.i.i.not = icmp eq i8 %800, 0
  br i1 %cmp12151.i.i.not, label %ifend12236.i.i, label %then12154.i.i

then12154.i.i:                                    ; preds = %ifend12039.i.i
  %ld12157.i.i = load i32, ptr inttoptr (i64 1415659456159 to ptr), align 1
  %cmp12178.i.i.not = icmp eq i32 %vid1908.i.i.0, %ld12157.i.i
  %or.cond7114 = select i1 %cmp9532.i.i.not, i1 true, i1 %cmp12178.i.i.not
  br i1 %or.cond7114, label %ifend12195.i.i, label %then12184.i.i

then12184.i.i:                                    ; preds = %then12154.i.i
  %z12174.i.i = zext i32 %ld12157.i.i to i64
  %z12171.i.i = zext i32 %vid1908.i.i.0 to i64
  store i64 %component_id_id1908.i.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 322, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1908.i.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z12171.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z12174.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend12195.i.i

ifend12195.i.i:                                   ; preds = %then12154.i.i, %then12184.i.i
  %op12204.i.i6925 = or i32 %ld12157.i.i, %vid1908.i.i.0
  store i32 %ld12157.i.i, ptr inttoptr (i64 1415659456372 to ptr), align 4
  store i32 %ld12157.i.i, ptr inttoptr (i64 1415659456382 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456371 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456381 to ptr), align 1
  br label %ifend12236.i.i

ifend12236.i.i:                                   ; preds = %ifend12039.i.i, %ifend12195.i.i
  %vid1908.i.i.1 = phi i32 [ %op12204.i.i6925, %ifend12195.i.i ], [ %vid1908.i.i.0, %ifend12039.i.i ]
  %component_id_id1908.i.i.1 = phi i64 [ 322, %ifend12195.i.i ], [ %component_id_id1908.i.i.0, %ifend12039.i.i ]
  %component_top_id_id1908.i.i.1 = phi i64 [ 6677576169528730736, %ifend12195.i.i ], [ %component_top_id_id1908.i.i.0, %ifend12039.i.i ]
  %ld12238.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  store i32 %ld12238.i.i, ptr inttoptr (i64 1415659456167 to ptr), align 1
  store i32 %ld12238.i.i, ptr inttoptr (i64 1415659456171 to ptr), align 1
  %ld12258.i.i = load i32, ptr inttoptr (i64 1415659456167 to ptr), align 1
  %z12259.i.i = zext i32 %ld12258.i.i to i64
  %ld12262.i.i = load i32, ptr inttoptr (i64 1415659454720 to ptr), align 256
  %z12263.i.i = zext i32 %ld12262.i.i to i64
  %shl12265.i.i = shl nuw i64 %z12263.i.i, 32
  %op12266.i.i = or disjoint i64 %shl12265.i.i, %z12259.i.i
  store i64 %op12266.i.i, ptr inttoptr (i64 1415659456175 to ptr), align 1
  store i64 %op12266.i.i, ptr inttoptr (i64 1415659456183 to ptr), align 1
  %ld12272.i.i = load i32, ptr inttoptr (i64 1415659456167 to ptr), align 1
  %801 = lshr i32 %ld12272.i.i, 31
  %t12280.i.i = trunc nuw nsw i32 %801 to i8
  store i8 %t12280.i.i, ptr inttoptr (i64 1415659456191 to ptr), align 1
  store i8 %t12280.i.i, ptr inttoptr (i64 1415659456192 to ptr), align 64
  %ld12296.i.i = load i8, ptr inttoptr (i64 1415659456191 to ptr), align 1
  %802 = and i8 %ld12296.i.i, 1
  %cmp12302.i.i = icmp eq i8 %802, 0
  br i1 %cmp12302.i.i, label %t_then12305.i.i, label %t_else12306.i.i

t_then12305.i.i:                                  ; preds = %ifend12236.i.i
  %ld12309.i.i = load i32, ptr inttoptr (i64 1415659456167 to ptr), align 1
  %z12310.i.i = zext i32 %ld12309.i.i to i64
  br label %t_end12307.i.i

t_else12306.i.i:                                  ; preds = %ifend12236.i.i
  %ld12313.i.i = load i64, ptr inttoptr (i64 1415659456175 to ptr), align 1
  br label %t_end12307.i.i

t_end12307.i.i:                                   ; preds = %t_else12306.i.i, %t_then12305.i.i
  %cnd12314.i.i = phi i64 [ %z12310.i.i, %t_then12305.i.i ], [ %ld12313.i.i, %t_else12306.i.i ]
  store i64 %cnd12314.i.i, ptr inttoptr (i64 1415659456193 to ptr), align 1
  store i64 %cnd12314.i.i, ptr inttoptr (i64 1415659456201 to ptr), align 1
  %ld12320.i.i = load i64, ptr inttoptr (i64 1415659455874 to ptr), align 2
  %ld12322.i.i = load i64, ptr inttoptr (i64 1415659456193 to ptr), align 1
  %op12323.i.i = mul i64 %ld12322.i.i, %ld12320.i.i
  store i64 %op12323.i.i, ptr inttoptr (i64 1415659456209 to ptr), align 1
  store i64 %op12323.i.i, ptr inttoptr (i64 1415659456217 to ptr), align 1
  %ld12329.i.i = load i64, ptr inttoptr (i64 1415659456209 to ptr), align 1
  %t12332.i.i = trunc i64 %ld12329.i.i to i32
  store i32 %t12332.i.i, ptr inttoptr (i64 1415659456225 to ptr), align 1
  store i32 %t12332.i.i, ptr inttoptr (i64 1415659456229 to ptr), align 1
  %ld12348.i.i = load i64, ptr inttoptr (i64 1415659456209 to ptr), align 1
  %shr12349.i.i = lshr i64 %ld12348.i.i, 32
  %t12354.i.i = trunc nuw i64 %shr12349.i.i to i32
  store i32 %t12354.i.i, ptr inttoptr (i64 1415659456233 to ptr), align 1
  store i32 %t12354.i.i, ptr inttoptr (i64 1415659456237 to ptr), align 1
  %ld12370.i.i = load i8, ptr inttoptr (i64 1415659455636 to ptr), align 4
  %803 = and i8 %ld12370.i.i, 1
  %cmp12373.i.i.not = icmp eq i8 %803, 0
  br i1 %cmp12373.i.i.not, label %ifend12548.i.i, label %then12376.i.i

then12376.i.i:                                    ; preds = %t_end12307.i.i
  %ld12379.i.i = load i32, ptr inttoptr (i64 1415659456233 to ptr), align 1
  %cmp12387.i.i.not = icmp eq i64 %component_id_id1878.i.i.1, 0
  %cmp12400.i.i.not = icmp eq i32 %vid1878.i.i.1, %ld12379.i.i
  %or.cond7115 = select i1 %cmp12387.i.i.not, i1 true, i1 %cmp12400.i.i.not
  br i1 %or.cond7115, label %ifend12458.i.i, label %then12406.i.i

then12406.i.i:                                    ; preds = %then12376.i.i
  %z12396.i.i = zext i32 %ld12379.i.i to i64
  %z12393.i.i = zext i32 %vid1878.i.i.1 to i64
  store i64 %component_id_id1878.i.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 315, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1878.i.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z12393.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z12396.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend12458.i.i

ifend12458.i.i:                                   ; preds = %then12406.i.i, %then12376.i.i
  %op12426.i.i6926 = or i32 %ld12379.i.i, %vid1878.i.i.1
  store i32 %ld12379.i.i, ptr inttoptr (i64 1415659456342 to ptr), align 2
  store i32 %ld12379.i.i, ptr inttoptr (i64 1415659456367 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456341 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456366 to ptr), align 2
  %ld12460.i.i.pre = load i8, ptr inttoptr (i64 1415659455636 to ptr), align 4
  %.pre7293 = and i8 %ld12460.i.i.pre, 1
  %804 = icmp eq i8 %.pre7293, 0
  br i1 %804, label %ifend12548.i.i, label %then12466.i.i

then12466.i.i:                                    ; preds = %ifend12458.i.i
  %ld12469.i.i = load i32, ptr inttoptr (i64 1415659456225 to ptr), align 1
  %cmp12477.i.i.not = icmp eq i64 %component_id_id1908.i.i.1, 0
  %cmp12490.i.i.not = icmp eq i32 %vid1908.i.i.1, %ld12469.i.i
  %or.cond7116 = select i1 %cmp12477.i.i.not, i1 true, i1 %cmp12490.i.i.not
  br i1 %or.cond7116, label %ifend12507.i.i, label %then12496.i.i

then12496.i.i:                                    ; preds = %then12466.i.i
  %z12486.i.i = zext i32 %ld12469.i.i to i64
  %z12483.i.i = zext i32 %vid1908.i.i.1 to i64
  store i64 %component_id_id1908.i.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 316, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1908.i.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z12483.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z12486.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend12507.i.i

ifend12507.i.i:                                   ; preds = %then12466.i.i, %then12496.i.i
  %op12516.i.i6927 = or i32 %ld12469.i.i, %vid1908.i.i.1
  store i32 %ld12469.i.i, ptr inttoptr (i64 1415659456372 to ptr), align 4
  store i32 %ld12469.i.i, ptr inttoptr (i64 1415659456397 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456371 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456396 to ptr), align 4
  br label %ifend12548.i.i

ifend12548.i.i:                                   ; preds = %t_end12307.i.i, %ifend12458.i.i, %ifend12507.i.i
  %component_top_id_id1878.i.i.27344 = phi i64 [ 6677576169528730736, %ifend12507.i.i ], [ 6677576169528730736, %ifend12458.i.i ], [ %component_top_id_id1878.i.i.1, %t_end12307.i.i ]
  %component_id_id1878.i.i.27343 = phi i64 [ 315, %ifend12507.i.i ], [ 315, %ifend12458.i.i ], [ %component_id_id1878.i.i.1, %t_end12307.i.i ]
  %vid1878.i.i.27342 = phi i32 [ %op12426.i.i6926, %ifend12507.i.i ], [ %op12426.i.i6926, %ifend12458.i.i ], [ %vid1878.i.i.1, %t_end12307.i.i ]
  %vid1908.i.i.2 = phi i32 [ %op12516.i.i6927, %ifend12507.i.i ], [ %vid1908.i.i.1, %ifend12458.i.i ], [ %vid1908.i.i.1, %t_end12307.i.i ]
  %component_id_id1908.i.i.2 = phi i64 [ 316, %ifend12507.i.i ], [ %component_id_id1908.i.i.1, %ifend12458.i.i ], [ %component_id_id1908.i.i.1, %t_end12307.i.i ]
  %component_top_id_id1908.i.i.2 = phi i64 [ 6677576169528730736, %ifend12507.i.i ], [ %component_top_id_id1908.i.i.1, %ifend12458.i.i ], [ %component_top_id_id1908.i.i.1, %t_end12307.i.i ]
  %ld12550.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld12554.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %cmp12557.i.i = icmp ult i32 %ld12550.i.i, %ld12554.i.i
  %t12560.i.i = zext i1 %cmp12557.i.i to i8
  store i8 %t12560.i.i, ptr inttoptr (i64 1415659456241 to ptr), align 1
  store i8 %t12560.i.i, ptr inttoptr (i64 1415659456242 to ptr), align 2
  %ld12576.i.i = load i8, ptr inttoptr (i64 1415659455602 to ptr), align 2
  %805 = and i8 %ld12576.i.i, 1
  %cmp12579.i.i.not = icmp eq i8 %805, 0
  br i1 %cmp12579.i.i.not, label %ifend12664.i.i, label %then12582.i.i

then12582.i.i:                                    ; preds = %ifend12548.i.i
  %ld12585.i.i = load i8, ptr inttoptr (i64 1415659456241 to ptr), align 1
  %806 = and i8 %ld12585.i.i, 1
  %cmp12593.i.i.not = icmp eq i64 %component_id_id2314.i.i.11, 0
  br i1 %cmp12593.i.i.not, label %ifend12623.i.i, label %rhs12596.i.i

rhs12596.i.i:                                     ; preds = %then12582.i.i
  %z12599.i.i = zext i32 %vid2314.i.i.11 to i64
  %z12602.i.i = zext nneg i8 %806 to i64
  %cmp12606.i.i.not = icmp eq i64 %z12599.i.i, %z12602.i.i
  br i1 %cmp12606.i.i.not, label %ifend12623.i.i, label %then12612.i.i

then12612.i.i:                                    ; preds = %rhs12596.i.i
  store i64 %component_id_id2314.i.i.11, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 351, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.11, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z12599.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z12602.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend12623.i.i

ifend12623.i.i:                                   ; preds = %rhs12596.i.i, %then12582.i.i, %then12612.i.i
  %807 = zext nneg i8 %806 to i32
  %t12636.i.i = or i32 %vid2314.i.i.11, %807
  store i32 %807, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %807, ptr inttoptr (i64 1415659456863 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456862 to ptr), align 2
  br label %ifend12664.i.i

ifend12664.i.i:                                   ; preds = %ifend12548.i.i, %ifend12623.i.i
  %vid2314.i.i.12 = phi i32 [ %t12636.i.i, %ifend12623.i.i ], [ %vid2314.i.i.11, %ifend12548.i.i ]
  %component_id_id2314.i.i.12 = phi i64 [ 351, %ifend12623.i.i ], [ %component_id_id2314.i.i.11, %ifend12548.i.i ]
  %component_top_id_id2314.i.i.12 = phi i64 [ 6677576169528730736, %ifend12623.i.i ], [ %component_top_id_id2314.i.i.11, %ifend12548.i.i ]
  %ld12666.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld12670.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %cmp12679.i.i = icmp slt i32 %ld12666.i.i, %ld12670.i.i
  %t12682.i.i = zext i1 %cmp12679.i.i to i8
  store i8 %t12682.i.i, ptr inttoptr (i64 1415659456243 to ptr), align 1
  store i8 %t12682.i.i, ptr inttoptr (i64 1415659456244 to ptr), align 4
  %ld12698.i.i = load i8, ptr inttoptr (i64 1415659455614 to ptr), align 2
  %808 = and i8 %ld12698.i.i, 1
  %cmp12701.i.i.not = icmp eq i8 %808, 0
  br i1 %cmp12701.i.i.not, label %ifend12786.i.i, label %then12704.i.i

then12704.i.i:                                    ; preds = %ifend12664.i.i
  %ld12707.i.i = load i8, ptr inttoptr (i64 1415659456243 to ptr), align 1
  %809 = and i8 %ld12707.i.i, 1
  %cmp12715.i.i.not = icmp eq i64 %component_id_id2314.i.i.12, 0
  br i1 %cmp12715.i.i.not, label %ifend12745.i.i, label %rhs12718.i.i

rhs12718.i.i:                                     ; preds = %then12704.i.i
  %z12721.i.i = zext i32 %vid2314.i.i.12 to i64
  %z12724.i.i = zext nneg i8 %809 to i64
  %cmp12728.i.i.not = icmp eq i64 %z12721.i.i, %z12724.i.i
  br i1 %cmp12728.i.i.not, label %ifend12745.i.i, label %then12734.i.i

then12734.i.i:                                    ; preds = %rhs12718.i.i
  store i64 %component_id_id2314.i.i.12, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 350, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.12, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z12721.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z12724.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend12745.i.i

ifend12745.i.i:                                   ; preds = %rhs12718.i.i, %then12704.i.i, %then12734.i.i
  %810 = zext nneg i8 %809 to i32
  %t12758.i.i = or i32 %vid2314.i.i.12, %810
  store i32 %810, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %810, ptr inttoptr (i64 1415659456853 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456852 to ptr), align 4
  br label %ifend12786.i.i

ifend12786.i.i:                                   ; preds = %ifend12664.i.i, %ifend12745.i.i
  %vid2314.i.i.13 = phi i32 [ %t12758.i.i, %ifend12745.i.i ], [ %vid2314.i.i.12, %ifend12664.i.i ]
  %component_id_id2314.i.i.13 = phi i64 [ 350, %ifend12745.i.i ], [ %component_id_id2314.i.i.12, %ifend12664.i.i ]
  %component_top_id_id2314.i.i.13 = phi i64 [ 6677576169528730736, %ifend12745.i.i ], [ %component_top_id_id2314.i.i.12, %ifend12664.i.i ]
  %ld12788.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %811 = sub i32 0, %ld12788.i.i
  store i32 %811, ptr inttoptr (i64 1415659456245 to ptr), align 1
  store i32 %811, ptr inttoptr (i64 1415659456249 to ptr), align 1
  %ld12810.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld12816.i.i = load i32, ptr inttoptr (i64 1415659456245 to ptr), align 1
  %add.narrowed6928 = add i32 %ld12816.i.i, %ld12810.i.i
  %add.narrowed.overflow6929 = icmp ult i32 %add.narrowed6928, %ld12810.i.i
  store i32 %add.narrowed6928, ptr inttoptr (i64 1415659456253 to ptr), align 1
  store i32 %add.narrowed6928, ptr inttoptr (i64 1415659456257 to ptr), align 1
  %t12859.i.i = zext i1 %add.narrowed.overflow6929 to i8
  store i8 %t12859.i.i, ptr inttoptr (i64 1415659457347 to ptr), align 1
  %ld12861.i.i = load i8, ptr inttoptr (i64 1415659455604 to ptr), align 4
  %812 = and i8 %ld12861.i.i, 1
  %cmp12864.i.i.not = icmp eq i8 %812, 0
  br i1 %cmp12864.i.i.not, label %ifend12949.i.i, label %then12867.i.i

then12867.i.i:                                    ; preds = %ifend12786.i.i
  %ld12870.i.i = load i32, ptr inttoptr (i64 1415659456253 to ptr), align 1
  %cmp12878.i.i.not = icmp eq i64 %component_id_id2314.i.i.13, 0
  %cmp12891.i.i.not = icmp eq i32 %vid2314.i.i.13, %ld12870.i.i
  %or.cond7117 = select i1 %cmp12878.i.i.not, i1 true, i1 %cmp12891.i.i.not
  br i1 %or.cond7117, label %ifend12908.i.i, label %then12897.i.i

then12897.i.i:                                    ; preds = %then12867.i.i
  %z12887.i.i = zext i32 %ld12870.i.i to i64
  %z12884.i.i = zext i32 %vid2314.i.i.13 to i64
  store i64 %component_id_id2314.i.i.13, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 335, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.13, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z12884.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z12887.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend12908.i.i

ifend12908.i.i:                                   ; preds = %then12867.i.i, %then12897.i.i
  %op12917.i.i6930 = or i32 %ld12870.i.i, %vid2314.i.i.13
  store i32 %ld12870.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld12870.i.i, ptr inttoptr (i64 1415659456803 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456802 to ptr), align 2
  br label %ifend12949.i.i

ifend12949.i.i:                                   ; preds = %ifend12786.i.i, %ifend12908.i.i
  %vid2314.i.i.14 = phi i32 [ %op12917.i.i6930, %ifend12908.i.i ], [ %vid2314.i.i.13, %ifend12786.i.i ]
  %component_id_id2314.i.i.14 = phi i64 [ 335, %ifend12908.i.i ], [ %component_id_id2314.i.i.13, %ifend12786.i.i ]
  %component_top_id_id2314.i.i.14 = phi i64 [ 6677576169528730736, %ifend12908.i.i ], [ %component_top_id_id2314.i.i.13, %ifend12786.i.i ]
  %ld12951.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld12955.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %op12960.i.i6931 = or i32 %ld12955.i.i, %ld12951.i.i
  %813 = xor i32 %op12960.i.i6931, -1
  store i32 %813, ptr inttoptr (i64 1415659456261 to ptr), align 1
  store i32 %813, ptr inttoptr (i64 1415659456265 to ptr), align 1
  %ld12981.i.i = load i8, ptr inttoptr (i64 1415659455486 to ptr), align 2
  %814 = and i8 %ld12981.i.i, 1
  %cmp12984.i.i.not = icmp eq i8 %814, 0
  br i1 %cmp12984.i.i.not, label %ifend13069.i.i, label %then12987.i.i

then12987.i.i:                                    ; preds = %ifend12949.i.i
  %ld12990.i.i = load i32, ptr inttoptr (i64 1415659456261 to ptr), align 1
  %cmp12998.i.i.not = icmp eq i64 %component_id_id2314.i.i.14, 0
  %cmp13011.i.i.not = icmp eq i32 %vid2314.i.i.14, %ld12990.i.i
  %or.cond7118 = select i1 %cmp12998.i.i.not, i1 true, i1 %cmp13011.i.i.not
  br i1 %or.cond7118, label %ifend13028.i.i, label %then13017.i.i

then13017.i.i:                                    ; preds = %then12987.i.i
  %z13007.i.i = zext i32 %ld12990.i.i to i64
  %z13004.i.i = zext i32 %vid2314.i.i.14 to i64
  store i64 %component_id_id2314.i.i.14, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 339, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.14, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13004.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13007.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13028.i.i

ifend13028.i.i:                                   ; preds = %then12987.i.i, %then13017.i.i
  %op13037.i.i6932 = or i32 %ld12990.i.i, %vid2314.i.i.14
  store i32 %ld12990.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld12990.i.i, ptr inttoptr (i64 1415659456843 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456842 to ptr), align 2
  br label %ifend13069.i.i

ifend13069.i.i:                                   ; preds = %ifend12949.i.i, %ifend13028.i.i
  %vid2314.i.i.15 = phi i32 [ %op13037.i.i6932, %ifend13028.i.i ], [ %vid2314.i.i.14, %ifend12949.i.i ]
  %component_id_id2314.i.i.15 = phi i64 [ 339, %ifend13028.i.i ], [ %component_id_id2314.i.i.14, %ifend12949.i.i ]
  %component_top_id_id2314.i.i.15 = phi i64 [ 6677576169528730736, %ifend13028.i.i ], [ %component_top_id_id2314.i.i.14, %ifend12949.i.i ]
  %ld13071.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld13075.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %op13080.i.i6933 = xor i32 %ld13075.i.i, %ld13071.i.i
  store i32 %op13080.i.i6933, ptr inttoptr (i64 1415659456269 to ptr), align 1
  store i32 %op13080.i.i6933, ptr inttoptr (i64 1415659456273 to ptr), align 1
  %ld13099.i.i = load i8, ptr inttoptr (i64 1415659455490 to ptr), align 2
  %815 = and i8 %ld13099.i.i, 1
  %cmp13102.i.i.not = icmp eq i8 %815, 0
  br i1 %cmp13102.i.i.not, label %ifend13187.i.i, label %then13105.i.i

then13105.i.i:                                    ; preds = %ifend13069.i.i
  %ld13108.i.i = load i32, ptr inttoptr (i64 1415659456269 to ptr), align 1
  %cmp13116.i.i.not = icmp eq i64 %component_id_id2314.i.i.15, 0
  %cmp13129.i.i.not = icmp eq i32 %vid2314.i.i.15, %ld13108.i.i
  %or.cond7119 = select i1 %cmp13116.i.i.not, i1 true, i1 %cmp13129.i.i.not
  br i1 %or.cond7119, label %ifend13146.i.i, label %then13135.i.i

then13135.i.i:                                    ; preds = %then13105.i.i
  %z13125.i.i = zext i32 %ld13108.i.i to i64
  %z13122.i.i = zext i32 %vid2314.i.i.15 to i64
  store i64 %component_id_id2314.i.i.15, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 338, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.15, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13122.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13125.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13146.i.i

ifend13146.i.i:                                   ; preds = %then13105.i.i, %then13135.i.i
  %op13155.i.i6934 = or i32 %ld13108.i.i, %vid2314.i.i.15
  store i32 %ld13108.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld13108.i.i, ptr inttoptr (i64 1415659456833 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456832 to ptr), align 64
  br label %ifend13187.i.i

ifend13187.i.i:                                   ; preds = %ifend13069.i.i, %ifend13146.i.i
  %vid2314.i.i.16 = phi i32 [ %op13155.i.i6934, %ifend13146.i.i ], [ %vid2314.i.i.15, %ifend13069.i.i ]
  %component_id_id2314.i.i.16 = phi i64 [ 338, %ifend13146.i.i ], [ %component_id_id2314.i.i.15, %ifend13069.i.i ]
  %component_top_id_id2314.i.i.16 = phi i64 [ 6677576169528730736, %ifend13146.i.i ], [ %component_top_id_id2314.i.i.15, %ifend13069.i.i ]
  %ld13189.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld13193.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %op13198.i.i6935 = or i32 %ld13193.i.i, %ld13189.i.i
  store i32 %op13198.i.i6935, ptr inttoptr (i64 1415659456277 to ptr), align 1
  store i32 %op13198.i.i6935, ptr inttoptr (i64 1415659456281 to ptr), align 1
  %ld13217.i.i = load i8, ptr inttoptr (i64 1415659455494 to ptr), align 2
  %816 = and i8 %ld13217.i.i, 1
  %cmp13220.i.i.not = icmp eq i8 %816, 0
  br i1 %cmp13220.i.i.not, label %ifend13305.i.i, label %then13223.i.i

then13223.i.i:                                    ; preds = %ifend13187.i.i
  %ld13226.i.i = load i32, ptr inttoptr (i64 1415659456277 to ptr), align 1
  %cmp13234.i.i.not = icmp eq i64 %component_id_id2314.i.i.16, 0
  %cmp13247.i.i.not = icmp eq i32 %vid2314.i.i.16, %ld13226.i.i
  %or.cond7120 = select i1 %cmp13234.i.i.not, i1 true, i1 %cmp13247.i.i.not
  br i1 %or.cond7120, label %ifend13264.i.i, label %then13253.i.i

then13253.i.i:                                    ; preds = %then13223.i.i
  %z13243.i.i = zext i32 %ld13226.i.i to i64
  %z13240.i.i = zext i32 %vid2314.i.i.16 to i64
  store i64 %component_id_id2314.i.i.16, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 337, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.16, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13240.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13243.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13264.i.i

ifend13264.i.i:                                   ; preds = %then13223.i.i, %then13253.i.i
  %op13273.i.i6936 = or i32 %ld13226.i.i, %vid2314.i.i.16
  store i32 %ld13226.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld13226.i.i, ptr inttoptr (i64 1415659456823 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456822 to ptr), align 2
  br label %ifend13305.i.i

ifend13305.i.i:                                   ; preds = %ifend13187.i.i, %ifend13264.i.i
  %vid2314.i.i.17 = phi i32 [ %op13273.i.i6936, %ifend13264.i.i ], [ %vid2314.i.i.16, %ifend13187.i.i ]
  %component_id_id2314.i.i.17 = phi i64 [ 337, %ifend13264.i.i ], [ %component_id_id2314.i.i.16, %ifend13187.i.i ]
  %component_top_id_id2314.i.i.17 = phi i64 [ 6677576169528730736, %ifend13264.i.i ], [ %component_top_id_id2314.i.i.16, %ifend13187.i.i ]
  %ld13307.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld13311.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %op13316.i.i6937 = and i32 %ld13311.i.i, %ld13307.i.i
  store i32 %op13316.i.i6937, ptr inttoptr (i64 1415659456285 to ptr), align 1
  store i32 %op13316.i.i6937, ptr inttoptr (i64 1415659456289 to ptr), align 1
  %ld13335.i.i = load i8, ptr inttoptr (i64 1415659455498 to ptr), align 2
  %817 = and i8 %ld13335.i.i, 1
  %cmp13338.i.i.not = icmp eq i8 %817, 0
  br i1 %cmp13338.i.i.not, label %ifend13423.i.i, label %then13341.i.i

then13341.i.i:                                    ; preds = %ifend13305.i.i
  %ld13344.i.i = load i32, ptr inttoptr (i64 1415659456285 to ptr), align 1
  %cmp13352.i.i.not = icmp eq i64 %component_id_id2314.i.i.17, 0
  %cmp13365.i.i.not = icmp eq i32 %vid2314.i.i.17, %ld13344.i.i
  %or.cond7121 = select i1 %cmp13352.i.i.not, i1 true, i1 %cmp13365.i.i.not
  br i1 %or.cond7121, label %ifend13382.i.i, label %then13371.i.i

then13371.i.i:                                    ; preds = %then13341.i.i
  %z13361.i.i = zext i32 %ld13344.i.i to i64
  %z13358.i.i = zext i32 %vid2314.i.i.17 to i64
  store i64 %component_id_id2314.i.i.17, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 336, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.17, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13358.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13361.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13382.i.i

ifend13382.i.i:                                   ; preds = %then13341.i.i, %then13371.i.i
  %op13391.i.i6938 = or i32 %ld13344.i.i, %vid2314.i.i.17
  store i32 %ld13344.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld13344.i.i, ptr inttoptr (i64 1415659456813 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456812 to ptr), align 4
  br label %ifend13423.i.i

ifend13423.i.i:                                   ; preds = %ifend13305.i.i, %ifend13382.i.i
  %vid2314.i.i.18 = phi i32 [ %op13391.i.i6938, %ifend13382.i.i ], [ %vid2314.i.i.17, %ifend13305.i.i ]
  %component_id_id2314.i.i.18 = phi i64 [ 336, %ifend13382.i.i ], [ %component_id_id2314.i.i.17, %ifend13305.i.i ]
  %component_top_id_id2314.i.i.18 = phi i64 [ 6677576169528730736, %ifend13382.i.i ], [ %component_top_id_id2314.i.i.17, %ifend13305.i.i ]
  %ld13425.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld13431.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %bz13444.i.i = icmp eq i32 %ld13431.i.i, 0
  %narrow6939 = call i32 @llvm.umax.i32(i32 %ld13431.i.i, i32 1)
  %818 = urem i32 %ld13425.i.i, %narrow6939
  %rz13447.i.i.v = select i1 %bz13444.i.i, i32 %ld13425.i.i, i32 %818
  store i32 %rz13447.i.i.v, ptr inttoptr (i64 1415659456293 to ptr), align 1
  store i32 %rz13447.i.i.v, ptr inttoptr (i64 1415659456297 to ptr), align 1
  %ld13470.i.i = load i8, ptr inttoptr (i64 1415659455606 to ptr), align 2
  %819 = and i8 %ld13470.i.i, 1
  %cmp13473.i.i.not = icmp eq i8 %819, 0
  br i1 %cmp13473.i.i.not, label %ifend13558.i.i, label %then13476.i.i

then13476.i.i:                                    ; preds = %ifend13423.i.i
  %ld13479.i.i = load i32, ptr inttoptr (i64 1415659456293 to ptr), align 1
  %cmp13487.i.i.not = icmp eq i64 %component_id_id1878.i.i.27343, 0
  %cmp13500.i.i.not = icmp eq i32 %vid1878.i.i.27342, %ld13479.i.i
  %or.cond7122 = select i1 %cmp13487.i.i.not, i1 true, i1 %cmp13500.i.i.not
  br i1 %or.cond7122, label %ifend13517.i.i, label %then13506.i.i

then13506.i.i:                                    ; preds = %then13476.i.i
  %z13496.i.i = zext i32 %ld13479.i.i to i64
  %z13493.i.i = zext i32 %vid1878.i.i.27342 to i64
  store i64 %component_id_id1878.i.i.27343, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 327, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1878.i.i.27344, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13493.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13496.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13517.i.i

ifend13517.i.i:                                   ; preds = %then13476.i.i, %then13506.i.i
  %op13526.i.i6940 = or i32 %ld13479.i.i, %vid1878.i.i.27342
  store i32 %ld13479.i.i, ptr inttoptr (i64 1415659456342 to ptr), align 2
  store i32 %ld13479.i.i, ptr inttoptr (i64 1415659456347 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456341 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456346 to ptr), align 2
  br label %ifend13558.i.i

ifend13558.i.i:                                   ; preds = %ifend13423.i.i, %ifend13517.i.i
  %vid1878.i.i.3 = phi i32 [ %op13526.i.i6940, %ifend13517.i.i ], [ %vid1878.i.i.27342, %ifend13423.i.i ]
  %component_id_id1878.i.i.3 = phi i64 [ 327, %ifend13517.i.i ], [ %component_id_id1878.i.i.27343, %ifend13423.i.i ]
  %component_top_id_id1878.i.i.3 = phi i64 [ 6677576169528730736, %ifend13517.i.i ], [ %component_top_id_id1878.i.i.27344, %ifend13423.i.i ]
  %ld13560.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld13566.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %bz13579.i.i = icmp eq i32 %ld13566.i.i, 0
  %narrow6941 = call i32 @llvm.umax.i32(i32 %ld13566.i.i, i32 1)
  %820 = udiv i32 %ld13560.i.i, %narrow6941
  %narrow6942 = select i1 %bz13579.i.i, i32 0, i32 %820
  store i32 %narrow6942, ptr inttoptr (i64 1415659456301 to ptr), align 1
  store i32 %narrow6942, ptr inttoptr (i64 1415659456305 to ptr), align 1
  %ld13605.i.i = load i8, ptr inttoptr (i64 1415659455606 to ptr), align 2
  %821 = and i8 %ld13605.i.i, 1
  %cmp13608.i.i.not = icmp eq i8 %821, 0
  br i1 %cmp13608.i.i.not, label %ifend13693.i.i, label %then13611.i.i

then13611.i.i:                                    ; preds = %ifend13558.i.i
  %ld13614.i.i = load i32, ptr inttoptr (i64 1415659456301 to ptr), align 1
  %cmp13622.i.i.not = icmp eq i64 %component_id_id1908.i.i.2, 0
  %cmp13635.i.i.not = icmp eq i32 %vid1908.i.i.2, %ld13614.i.i
  %or.cond7123 = select i1 %cmp13622.i.i.not, i1 true, i1 %cmp13635.i.i.not
  br i1 %or.cond7123, label %ifend13652.i.i, label %then13641.i.i

then13641.i.i:                                    ; preds = %then13611.i.i
  %z13631.i.i = zext i32 %ld13614.i.i to i64
  %z13628.i.i = zext i32 %vid1908.i.i.2 to i64
  store i64 %component_id_id1908.i.i.2, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 325, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1908.i.i.2, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13628.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13631.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13652.i.i

ifend13652.i.i:                                   ; preds = %then13611.i.i, %then13641.i.i
  %op13661.i.i6943 = or i32 %ld13614.i.i, %vid1908.i.i.2
  store i32 %ld13614.i.i, ptr inttoptr (i64 1415659456372 to ptr), align 4
  store i32 %ld13614.i.i, ptr inttoptr (i64 1415659456377 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456371 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456376 to ptr), align 8
  br label %ifend13693.i.i

ifend13693.i.i:                                   ; preds = %ifend13558.i.i, %ifend13652.i.i
  %vid1908.i.i.3 = phi i32 [ %op13661.i.i6943, %ifend13652.i.i ], [ %vid1908.i.i.2, %ifend13558.i.i ]
  %component_id_id1908.i.i.3 = phi i64 [ 325, %ifend13652.i.i ], [ %component_id_id1908.i.i.2, %ifend13558.i.i ]
  %component_top_id_id1908.i.i.3 = phi i64 [ 6677576169528730736, %ifend13652.i.i ], [ %component_top_id_id1908.i.i.2, %ifend13558.i.i ]
  %ld13695.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %z13696.i.i = zext i32 %ld13695.i.i to i64
  %ld13699.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %z13700.i.i = zext i32 %ld13699.i.i to i64
  %op13702.i.i = mul nuw i64 %z13700.i.i, %z13696.i.i
  store i64 %op13702.i.i, ptr inttoptr (i64 1415659456309 to ptr), align 1
  store i64 %op13702.i.i, ptr inttoptr (i64 1415659456317 to ptr), align 1
  %ld13708.i.i = load i64, ptr inttoptr (i64 1415659456309 to ptr), align 1
  %t13711.i.i = trunc i64 %ld13708.i.i to i32
  store i32 %t13711.i.i, ptr inttoptr (i64 1415659456325 to ptr), align 1
  store i32 %t13711.i.i, ptr inttoptr (i64 1415659456329 to ptr), align 1
  %ld13727.i.i = load i64, ptr inttoptr (i64 1415659456309 to ptr), align 1
  %shr13728.i.i = lshr i64 %ld13727.i.i, 32
  %t13733.i.i = trunc nuw i64 %shr13728.i.i to i32
  store i32 %t13733.i.i, ptr inttoptr (i64 1415659456333 to ptr), align 1
  store i32 %t13733.i.i, ptr inttoptr (i64 1415659456337 to ptr), align 1
  %ld13749.i.i = load i8, ptr inttoptr (i64 1415659455626 to ptr), align 2
  %822 = and i8 %ld13749.i.i, 1
  %cmp13752.i.i.not = icmp eq i8 %822, 0
  br i1 %cmp13752.i.i.not, label %ifend13927.i.i, label %then13755.i.i

then13755.i.i:                                    ; preds = %ifend13693.i.i
  %ld13758.i.i = load i32, ptr inttoptr (i64 1415659456333 to ptr), align 1
  %cmp13766.i.i.not = icmp eq i64 %component_id_id1878.i.i.3, 0
  %cmp13779.i.i.not = icmp eq i32 %vid1878.i.i.3, %ld13758.i.i
  %or.cond7124 = select i1 %cmp13766.i.i.not, i1 true, i1 %cmp13779.i.i.not
  br i1 %or.cond7124, label %ifend13837.i.i, label %then13785.i.i

then13785.i.i:                                    ; preds = %then13755.i.i
  %z13775.i.i = zext i32 %ld13758.i.i to i64
  %z13772.i.i = zext i32 %vid1878.i.i.3 to i64
  store i64 %component_id_id1878.i.i.3, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 317, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1878.i.i.3, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13772.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13775.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13837.i.i

ifend13837.i.i:                                   ; preds = %then13785.i.i, %then13755.i.i
  store i32 %ld13758.i.i, ptr inttoptr (i64 1415659456342 to ptr), align 2
  store i32 %ld13758.i.i, ptr inttoptr (i64 1415659456357 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456341 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456356 to ptr), align 4
  %ld13839.i.i.pre = load i8, ptr inttoptr (i64 1415659455626 to ptr), align 2
  %.pre7295 = and i8 %ld13839.i.i.pre, 1
  %823 = icmp eq i8 %.pre7295, 0
  br i1 %823, label %ifend13927.i.i, label %then13845.i.i

then13845.i.i:                                    ; preds = %ifend13837.i.i
  %ld13848.i.i = load i32, ptr inttoptr (i64 1415659456325 to ptr), align 1
  %cmp13856.i.i.not = icmp eq i64 %component_id_id1908.i.i.3, 0
  %cmp13869.i.i.not = icmp eq i32 %vid1908.i.i.3, %ld13848.i.i
  %or.cond7125 = select i1 %cmp13856.i.i.not, i1 true, i1 %cmp13869.i.i.not
  br i1 %or.cond7125, label %ifend13886.i.i, label %then13875.i.i

then13875.i.i:                                    ; preds = %then13845.i.i
  %z13865.i.i = zext i32 %ld13848.i.i to i64
  %z13862.i.i = zext i32 %vid1908.i.i.3 to i64
  store i64 %component_id_id1908.i.i.3, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 320, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1908.i.i.3, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z13862.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z13865.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend13886.i.i

ifend13886.i.i:                                   ; preds = %then13845.i.i, %then13875.i.i
  store i32 %ld13848.i.i, ptr inttoptr (i64 1415659456372 to ptr), align 4
  store i32 %ld13848.i.i, ptr inttoptr (i64 1415659456387 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456371 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456386 to ptr), align 2
  br label %ifend13927.i.i

ifend13927.i.i:                                   ; preds = %ifend13693.i.i, %ifend13837.i.i, %ifend13886.i.i
  %ld13929.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %ld13935.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %add.narrowed6944 = add i32 %ld13935.i.i, %ld13929.i.i
  %add.narrowed.overflow6945 = icmp ult i32 %add.narrowed6944, %ld13929.i.i
  store i32 %add.narrowed6944, ptr inttoptr (i64 1415659456401 to ptr), align 1
  store i32 %add.narrowed6944, ptr inttoptr (i64 1415659456405 to ptr), align 1
  %t13978.i.i = zext i1 %add.narrowed.overflow6945 to i8
  store i8 %t13978.i.i, ptr inttoptr (i64 1415659457330 to ptr), align 2
  %ld13980.i.i = load i8, ptr inttoptr (i64 1415659455624 to ptr), align 8
  %824 = and i8 %ld13980.i.i, 1
  %cmp13983.i.i.not = icmp eq i8 %824, 0
  br i1 %cmp13983.i.i.not, label %ifend14068.i.i, label %then13986.i.i

then13986.i.i:                                    ; preds = %ifend13927.i.i
  %ld13989.i.i = load i32, ptr inttoptr (i64 1415659456401 to ptr), align 1
  %cmp13997.i.i.not = icmp eq i64 %component_id_id2314.i.i.18, 0
  %cmp14010.i.i.not = icmp eq i32 %vid2314.i.i.18, %ld13989.i.i
  %or.cond7126 = select i1 %cmp13997.i.i.not, i1 true, i1 %cmp14010.i.i.not
  br i1 %or.cond7126, label %ifend14027.i.i, label %then14016.i.i

then14016.i.i:                                    ; preds = %then13986.i.i
  %z14006.i.i = zext i32 %ld13989.i.i to i64
  %z14003.i.i = zext i32 %vid2314.i.i.18 to i64
  store i64 %component_id_id2314.i.i.18, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 334, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.18, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z14003.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z14006.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend14027.i.i

ifend14027.i.i:                                   ; preds = %then13986.i.i, %then14016.i.i
  %op14036.i.i6946 = or i32 %ld13989.i.i, %vid2314.i.i.18
  store i32 %ld13989.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld13989.i.i, ptr inttoptr (i64 1415659456793 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456792 to ptr), align 8
  br label %ifend14068.i.i

ifend14068.i.i:                                   ; preds = %ifend13927.i.i, %ifend14027.i.i
  %vid2314.i.i.19 = phi i32 [ %op14036.i.i6946, %ifend14027.i.i ], [ %vid2314.i.i.18, %ifend13927.i.i ]
  %component_id_id2314.i.i.19 = phi i64 [ 334, %ifend14027.i.i ], [ %component_id_id2314.i.i.18, %ifend13927.i.i ]
  %component_top_id_id2314.i.i.19 = phi i64 [ 6677576169528730736, %ifend14027.i.i ], [ %component_top_id_id2314.i.i.18, %ifend13927.i.i ]
  %ld14070.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %cmp14074.i.i = icmp eq i32 %ld14070.i.i, 0
  %t14077.i.i = zext i1 %cmp14074.i.i to i8
  store i8 %t14077.i.i, ptr inttoptr (i64 1415659456409 to ptr), align 1
  store i8 %t14077.i.i, ptr inttoptr (i64 1415659456410 to ptr), align 2
  %ld14093.i.i = load i8, ptr inttoptr (i64 1415659456409 to ptr), align 1
  %825 = and i8 %ld14093.i.i, 1
  %826 = xor i8 %825, 1
  store i8 %826, ptr inttoptr (i64 1415659456411 to ptr), align 1
  store i8 %826, ptr inttoptr (i64 1415659456412 to ptr), align 4
  %ld14116.i.i = load i8, ptr inttoptr (i64 1415659455610 to ptr), align 2
  %ld14120.i.i = load i8, ptr inttoptr (i64 1415659456411 to ptr), align 1
  %827 = and i8 %ld14116.i.i, 1
  %op14125.i.i6947 = and i8 %827, %ld14120.i.i
  store i8 %op14125.i.i6947, ptr inttoptr (i64 1415659456413 to ptr), align 1
  store i8 %op14125.i.i6947, ptr inttoptr (i64 1415659456414 to ptr), align 2
  %ld14144.i.i = load i8, ptr inttoptr (i64 1415659456413 to ptr), align 1
  %828 = and i8 %ld14144.i.i, 1
  %829 = xor i8 %828, 1
  store i8 %829, ptr inttoptr (i64 1415659456415 to ptr), align 1
  store i8 %829, ptr inttoptr (i64 1415659456416 to ptr), align 32
  %ld14167.i.i = load i8, ptr inttoptr (i64 1415659455610 to ptr), align 2
  %ld14171.i.i = load i8, ptr inttoptr (i64 1415659456415 to ptr), align 1
  %830 = and i8 %ld14167.i.i, 1
  %op14176.i.i6948 = and i8 %830, %ld14171.i.i
  store i8 %op14176.i.i6948, ptr inttoptr (i64 1415659456417 to ptr), align 1
  store i8 %op14176.i.i6948, ptr inttoptr (i64 1415659456418 to ptr), align 2
  %ld14195.i.i = load i8, ptr inttoptr (i64 1415659456413 to ptr), align 1
  %831 = and i8 %ld14195.i.i, 1
  %cmp14198.i.i.not = icmp eq i8 %831, 0
  br i1 %cmp14198.i.i.not, label %ifend14283.i.i, label %then14201.i.i

then14201.i.i:                                    ; preds = %ifend14068.i.i
  %ld14204.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %cmp14212.i.i.not = icmp eq i64 %component_id_id2314.i.i.19, 0
  %cmp14225.i.i.not = icmp eq i32 %vid2314.i.i.19, %ld14204.i.i
  %or.cond7127 = select i1 %cmp14212.i.i.not, i1 true, i1 %cmp14225.i.i.not
  br i1 %or.cond7127, label %ifend14242.i.i, label %then14231.i.i

then14231.i.i:                                    ; preds = %then14201.i.i
  %z14221.i.i = zext i32 %ld14204.i.i to i64
  %z14218.i.i = zext i32 %vid2314.i.i.19 to i64
  store i64 %component_id_id2314.i.i.19, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 291, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.19, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z14218.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z14221.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend14242.i.i

ifend14242.i.i:                                   ; preds = %then14201.i.i, %then14231.i.i
  %op14251.i.i6949 = or i32 %ld14204.i.i, %vid2314.i.i.19
  store i32 %ld14204.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld14204.i.i, ptr inttoptr (i64 1415659456798 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456797 to ptr), align 1
  br label %ifend14283.i.i

ifend14283.i.i:                                   ; preds = %ifend14068.i.i, %ifend14242.i.i
  %vid2314.i.i.20 = phi i32 [ %op14251.i.i6949, %ifend14242.i.i ], [ %vid2314.i.i.19, %ifend14068.i.i ]
  %component_id_id2314.i.i.20 = phi i64 [ 291, %ifend14242.i.i ], [ %component_id_id2314.i.i.19, %ifend14068.i.i ]
  %component_top_id_id2314.i.i.20 = phi i64 [ 6677576169528730736, %ifend14242.i.i ], [ %component_top_id_id2314.i.i.19, %ifend14068.i.i ]
  %ld14285.i.i = load i8, ptr inttoptr (i64 1415659455620 to ptr), align 4
  %ld14289.i.i = load i8, ptr inttoptr (i64 1415659456409 to ptr), align 1
  %832 = and i8 %ld14285.i.i, 1
  %op14294.i.i6950 = and i8 %832, %ld14289.i.i
  store i8 %op14294.i.i6950, ptr inttoptr (i64 1415659456419 to ptr), align 1
  store i8 %op14294.i.i6950, ptr inttoptr (i64 1415659456420 to ptr), align 4
  %ld14313.i.i = load i8, ptr inttoptr (i64 1415659456419 to ptr), align 1
  %833 = and i8 %ld14313.i.i, 1
  %834 = xor i8 %833, 1
  store i8 %834, ptr inttoptr (i64 1415659456421 to ptr), align 1
  store i8 %834, ptr inttoptr (i64 1415659456422 to ptr), align 2
  %ld14336.i.i = load i8, ptr inttoptr (i64 1415659455620 to ptr), align 4
  %ld14340.i.i = load i8, ptr inttoptr (i64 1415659456421 to ptr), align 1
  %835 = and i8 %ld14336.i.i, 1
  %op14345.i.i6951 = and i8 %835, %ld14340.i.i
  store i8 %op14345.i.i6951, ptr inttoptr (i64 1415659456423 to ptr), align 1
  store i8 %op14345.i.i6951, ptr inttoptr (i64 1415659456424 to ptr), align 8
  %ld14364.i.i = load i8, ptr inttoptr (i64 1415659456423 to ptr), align 1
  %ld14368.i.i = load i8, ptr inttoptr (i64 1415659456417 to ptr), align 1
  %836 = or i8 %ld14368.i.i, %ld14364.i.i
  %op14373.i.i6952 = and i8 %836, 1
  %837 = xor i8 %op14373.i.i6952, 1
  store i8 %837, ptr inttoptr (i64 1415659456425 to ptr), align 1
  store i8 %837, ptr inttoptr (i64 1415659456426 to ptr), align 2
  %ld14394.i.i = load i8, ptr inttoptr (i64 1415659455216 to ptr), align 16
  %ld14398.i.i = load i8, ptr inttoptr (i64 1415659455598 to ptr), align 2
  %ld14406.i.i = load i8, ptr inttoptr (i64 1415659456425 to ptr), align 1
  %838 = and i8 %ld14394.i.i, 1
  %op14403.i.i6953 = and i8 %838, %ld14398.i.i
  %op14411.i.i6954 = and i8 %op14403.i.i6953, %ld14406.i.i
  store i8 %op14411.i.i6954, ptr inttoptr (i64 1415659456427 to ptr), align 1
  store i8 %op14411.i.i6954, ptr inttoptr (i64 1415659456428 to ptr), align 4
  %ld14430.i.i = load i8, ptr inttoptr (i64 1415659456427 to ptr), align 1
  %839 = and i8 %ld14430.i.i, 1
  %cmp14433.i.i.not = icmp eq i8 %839, 0
  br i1 %cmp14433.i.i.not, label %ifend14518.i.i, label %then14436.i.i

then14436.i.i:                                    ; preds = %ifend14283.i.i
  %ld14439.i.i = load i8, ptr inttoptr (i64 1415659455272 to ptr), align 8
  %840 = and i8 %ld14439.i.i, 31
  %cmp14447.i.i.not = icmp eq i64 %component_id_id1966.i.i.5, 0
  %cmp14460.i.i.not = icmp eq i8 %vid1966.i.i.5, %840
  %or.cond7128 = select i1 %cmp14447.i.i.not, i1 true, i1 %cmp14460.i.i.not
  br i1 %or.cond7128, label %ifend14477.i.i, label %then14466.i.i

then14466.i.i:                                    ; preds = %then14436.i.i
  %z14456.i.i = zext nneg i8 %840 to i64
  %z14453.i.i = zext nneg i8 %vid1966.i.i.5 to i64
  store i64 %component_id_id1966.i.i.5, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 288, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id1966.i.i.5, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 217, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z14453.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z14456.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend14477.i.i

ifend14477.i.i:                                   ; preds = %then14436.i.i, %then14466.i.i
  store i8 %840, ptr inttoptr (i64 1415659456430 to ptr), align 2
  store i8 %840, ptr inttoptr (i64 1415659456444 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456429 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456443 to ptr), align 1
  br label %ifend14518.i.i

ifend14518.i.i:                                   ; preds = %ifend14283.i.i, %ifend14477.i.i
  %ld14520.i.i = load i8, ptr inttoptr (i64 1415659456430 to ptr), align 2
  %841 = shl i8 %ld14520.i.i, 2
  %842 = and i8 %841, 124
  %t14527.i.i = zext nneg i8 %842 to i32
  store i32 %t14527.i.i, ptr inttoptr (i64 1415659456445 to ptr), align 1
  store i32 %t14527.i.i, ptr inttoptr (i64 1415659456449 to ptr), align 1
  %ld14543.i.i = load i8, ptr inttoptr (i64 1415659456419 to ptr), align 1
  %843 = and i8 %ld14543.i.i, 1
  %cmp14546.i.i.not = icmp eq i8 %843, 0
  br i1 %cmp14546.i.i.not, label %ifend14631.i.i, label %then14549.i.i

then14549.i.i:                                    ; preds = %ifend14518.i.i
  %ld14552.i.i = load i32, ptr inttoptr (i64 1415659455814 to ptr), align 2
  %cmp14560.i.i.not = icmp eq i64 %component_id_id2314.i.i.20, 0
  %cmp14573.i.i.not = icmp eq i32 %vid2314.i.i.20, %ld14552.i.i
  %or.cond7129 = select i1 %cmp14560.i.i.not, i1 true, i1 %cmp14573.i.i.not
  br i1 %or.cond7129, label %ifend14590.i.i, label %then14579.i.i

then14579.i.i:                                    ; preds = %then14549.i.i
  %z14569.i.i = zext i32 %ld14552.i.i to i64
  %z14566.i.i = zext i32 %vid2314.i.i.20 to i64
  store i64 %component_id_id2314.i.i.20, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 287, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.20, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z14566.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z14569.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend14590.i.i

ifend14590.i.i:                                   ; preds = %then14549.i.i, %then14579.i.i
  %op14599.i.i6955 = or i32 %ld14552.i.i, %vid2314.i.i.20
  store i32 %ld14552.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld14552.i.i, ptr inttoptr (i64 1415659456808 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456807 to ptr), align 1
  br label %ifend14631.i.i

ifend14631.i.i:                                   ; preds = %ifend14518.i.i, %ifend14590.i.i
  %vid2314.i.i.21 = phi i32 [ %op14599.i.i6955, %ifend14590.i.i ], [ %vid2314.i.i.20, %ifend14518.i.i ]
  %component_id_id2314.i.i.21 = phi i64 [ 287, %ifend14590.i.i ], [ %component_id_id2314.i.i.20, %ifend14518.i.i ]
  %component_top_id_id2314.i.i.21 = phi i64 [ 6677576169528730736, %ifend14590.i.i ], [ %component_top_id_id2314.i.i.20, %ifend14518.i.i ]
  %ld14633.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld14638.i.i = load i8, ptr inttoptr (i64 1415659455923 to ptr), align 1
  %844 = and i8 %ld14638.i.i, 31
  %m14640.i.i = zext nneg i8 %844 to i32
  %asr.i.i = ashr i32 %ld14633.i.i, %m14640.i.i
  store i32 %asr.i.i, ptr inttoptr (i64 1415659456453 to ptr), align 1
  store i32 %asr.i.i, ptr inttoptr (i64 1415659456457 to ptr), align 1
  %ld14662.i.i = load i8, ptr inttoptr (i64 1415659455488 to ptr), align 1024
  %845 = and i8 %ld14662.i.i, 1
  %cmp14665.i.i.not = icmp eq i8 %845, 0
  br i1 %cmp14665.i.i.not, label %ifend14750.i.i, label %then14668.i.i

then14668.i.i:                                    ; preds = %ifend14631.i.i
  %ld14671.i.i = load i32, ptr inttoptr (i64 1415659456453 to ptr), align 1
  %cmp14679.i.i.not = icmp eq i64 %component_id_id2314.i.i.21, 0
  %cmp14692.i.i.not = icmp eq i32 %vid2314.i.i.21, %ld14671.i.i
  %or.cond7130 = select i1 %cmp14679.i.i.not, i1 true, i1 %cmp14692.i.i.not
  br i1 %or.cond7130, label %ifend14709.i.i, label %then14698.i.i

then14698.i.i:                                    ; preds = %then14668.i.i
  %z14688.i.i = zext i32 %ld14671.i.i to i64
  %z14685.i.i = zext i32 %vid2314.i.i.21 to i64
  store i64 %component_id_id2314.i.i.21, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 277, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.21, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z14685.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z14688.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend14709.i.i

ifend14709.i.i:                                   ; preds = %then14668.i.i, %then14698.i.i
  %op14718.i.i6956 = or i32 %ld14671.i.i, %vid2314.i.i.21
  store i32 %ld14671.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld14671.i.i, ptr inttoptr (i64 1415659456828 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456827 to ptr), align 1
  br label %ifend14750.i.i

ifend14750.i.i:                                   ; preds = %ifend14631.i.i, %ifend14709.i.i
  %vid2314.i.i.22 = phi i32 [ %op14718.i.i6956, %ifend14709.i.i ], [ %vid2314.i.i.21, %ifend14631.i.i ]
  %component_id_id2314.i.i.22 = phi i64 [ 277, %ifend14709.i.i ], [ %component_id_id2314.i.i.21, %ifend14631.i.i ]
  %component_top_id_id2314.i.i.22 = phi i64 [ 6677576169528730736, %ifend14709.i.i ], [ %component_top_id_id2314.i.i.21, %ifend14631.i.i ]
  %ld14752.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld14756.i.i = load i8, ptr inttoptr (i64 1415659455923 to ptr), align 1
  %846 = and i8 %ld14756.i.i, 31
  %m14758.i.i = zext nneg i8 %846 to i32
  %shr14761.i.i = lshr i32 %ld14752.i.i, %m14758.i.i
  store i32 %shr14761.i.i, ptr inttoptr (i64 1415659456461 to ptr), align 1
  store i32 %shr14761.i.i, ptr inttoptr (i64 1415659456465 to ptr), align 1
  %ld14780.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld14784.i.i = load i8, ptr inttoptr (i64 1415659455923 to ptr), align 1
  %m14786.i.i = zext i8 %ld14784.i.i to i32
  %m14790.i.i = call i32 @llvm.fshr.i32(i32 %ld14780.i.i, i32 %ld14780.i.i, i32 %m14786.i.i)
  store i32 %m14790.i.i, ptr inttoptr (i64 1415659456469 to ptr), align 1
  store i32 %m14790.i.i, ptr inttoptr (i64 1415659456473 to ptr), align 1
  %ld14808.i.i = load i8, ptr inttoptr (i64 1415659455284 to ptr), align 4
  %847 = and i8 %ld14808.i.i, 1
  %cmp14814.i.i = icmp eq i8 %847, 0
  %.val7228 = load i32, ptr inttoptr (i64 1415659456461 to ptr), align 1
  %.val7229 = load i32, ptr inttoptr (i64 1415659456469 to ptr), align 1
  %cnd14830.i.i.in = select i1 %cmp14814.i.i, i32 %.val7228, i32 %.val7229
  store i32 %cnd14830.i.i.in, ptr inttoptr (i64 1415659456477 to ptr), align 1
  store i32 %cnd14830.i.i.in, ptr inttoptr (i64 1415659456481 to ptr), align 1
  %ld14848.i.i = load i8, ptr inttoptr (i64 1415659455492 to ptr), align 4
  %848 = and i8 %ld14848.i.i, 1
  %cmp14851.i.i.not = icmp eq i8 %848, 0
  br i1 %cmp14851.i.i.not, label %ifend14936.i.i, label %then14854.i.i

then14854.i.i:                                    ; preds = %ifend14750.i.i
  %ld14857.i.i = load i32, ptr inttoptr (i64 1415659456477 to ptr), align 1
  %cmp14865.i.i.not = icmp eq i64 %component_id_id2314.i.i.22, 0
  %cmp14878.i.i.not = icmp eq i32 %vid2314.i.i.22, %ld14857.i.i
  %or.cond7132 = select i1 %cmp14865.i.i.not, i1 true, i1 %cmp14878.i.i.not
  br i1 %or.cond7132, label %ifend14895.i.i, label %then14884.i.i

then14884.i.i:                                    ; preds = %then14854.i.i
  %z14874.i.i = zext i32 %ld14857.i.i to i64
  %z14871.i.i = zext i32 %vid2314.i.i.22 to i64
  store i64 %component_id_id2314.i.i.22, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 275, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.22, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z14871.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z14874.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend14895.i.i

ifend14895.i.i:                                   ; preds = %then14854.i.i, %then14884.i.i
  %op14904.i.i6957 = or i32 %ld14857.i.i, %vid2314.i.i.22
  store i32 %ld14857.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld14857.i.i, ptr inttoptr (i64 1415659456838 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456837 to ptr), align 1
  br label %ifend14936.i.i

ifend14936.i.i:                                   ; preds = %ifend14750.i.i, %ifend14895.i.i
  %vid2314.i.i.23 = phi i32 [ %op14904.i.i6957, %ifend14895.i.i ], [ %vid2314.i.i.22, %ifend14750.i.i ]
  %component_id_id2314.i.i.23 = phi i64 [ 275, %ifend14895.i.i ], [ %component_id_id2314.i.i.22, %ifend14750.i.i ]
  %component_top_id_id2314.i.i.23 = phi i64 [ 6677576169528730736, %ifend14895.i.i ], [ %component_top_id_id2314.i.i.22, %ifend14750.i.i ]
  %ld14938.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld14942.i.i = load i8, ptr inttoptr (i64 1415659455923 to ptr), align 1
  %849 = and i8 %ld14942.i.i, 31
  %m14944.i.i = zext nneg i8 %849 to i32
  %shl14948.i.i = shl i32 %ld14938.i.i, %m14944.i.i
  store i32 %shl14948.i.i, ptr inttoptr (i64 1415659456485 to ptr), align 1
  store i32 %shl14948.i.i, ptr inttoptr (i64 1415659456489 to ptr), align 1
  %ld14967.i.i = load i8, ptr inttoptr (i64 1415659455600 to ptr), align 16
  %850 = and i8 %ld14967.i.i, 1
  %cmp14970.i.i.not = icmp eq i8 %850, 0
  br i1 %cmp14970.i.i.not, label %ifend15055.i.i, label %then14973.i.i

then14973.i.i:                                    ; preds = %ifend14936.i.i
  %ld14976.i.i = load i32, ptr inttoptr (i64 1415659456485 to ptr), align 1
  %cmp14984.i.i.not = icmp eq i64 %component_id_id2314.i.i.23, 0
  %cmp14997.i.i.not = icmp eq i32 %vid2314.i.i.23, %ld14976.i.i
  %or.cond7133 = select i1 %cmp14984.i.i.not, i1 true, i1 %cmp14997.i.i.not
  br i1 %or.cond7133, label %ifend15014.i.i, label %then15003.i.i

then15003.i.i:                                    ; preds = %then14973.i.i
  %z14993.i.i = zext i32 %ld14976.i.i to i64
  %z14990.i.i = zext i32 %vid2314.i.i.23 to i64
  store i64 %component_id_id2314.i.i.23, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 270, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.23, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z14990.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z14993.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend15014.i.i

ifend15014.i.i:                                   ; preds = %then14973.i.i, %then15003.i.i
  %op15023.i.i6958 = or i32 %ld14976.i.i, %vid2314.i.i.23
  store i32 %ld14976.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld14976.i.i, ptr inttoptr (i64 1415659456848 to ptr), align 16
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456847 to ptr), align 1
  br label %ifend15055.i.i

ifend15055.i.i:                                   ; preds = %ifend14936.i.i, %ifend15014.i.i
  %vid2314.i.i.24 = phi i32 [ %op15023.i.i6958, %ifend15014.i.i ], [ %vid2314.i.i.23, %ifend14936.i.i ]
  %component_id_id2314.i.i.24 = phi i64 [ 270, %ifend15014.i.i ], [ %component_id_id2314.i.i.23, %ifend14936.i.i ]
  %component_top_id_id2314.i.i.24 = phi i64 [ 6677576169528730736, %ifend15014.i.i ], [ %component_top_id_id2314.i.i.23, %ifend14936.i.i ]
  %ld15057.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld15062.i.i = load i8, ptr inttoptr (i64 1415659455282 to ptr), align 2
  %851 = and i8 %ld15062.i.i, 31
  %m15064.i.i = zext nneg i8 %851 to i32
  %asr15070.i.i = ashr i32 %ld15057.i.i, %m15064.i.i
  store i32 %asr15070.i.i, ptr inttoptr (i64 1415659456493 to ptr), align 1
  store i32 %asr15070.i.i, ptr inttoptr (i64 1415659456497 to ptr), align 1
  %ld15089.i.i = load i8, ptr inttoptr (i64 1415659455612 to ptr), align 4
  %852 = and i8 %ld15089.i.i, 1
  %cmp15092.i.i.not = icmp eq i8 %852, 0
  br i1 %cmp15092.i.i.not, label %ifend15177.i.i, label %then15095.i.i

then15095.i.i:                                    ; preds = %ifend15055.i.i
  %ld15098.i.i = load i32, ptr inttoptr (i64 1415659456493 to ptr), align 1
  %cmp15106.i.i.not = icmp eq i64 %component_id_id2314.i.i.24, 0
  %cmp15119.i.i.not = icmp eq i32 %vid2314.i.i.24, %ld15098.i.i
  %or.cond7134 = select i1 %cmp15106.i.i.not, i1 true, i1 %cmp15119.i.i.not
  br i1 %or.cond7134, label %ifend15136.i.i, label %then15125.i.i

then15125.i.i:                                    ; preds = %then15095.i.i
  %z15115.i.i = zext i32 %ld15098.i.i to i64
  %z15112.i.i = zext i32 %vid2314.i.i.24 to i64
  store i64 %component_id_id2314.i.i.24, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 267, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.24, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z15112.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z15115.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend15136.i.i

ifend15136.i.i:                                   ; preds = %then15095.i.i, %then15125.i.i
  %op15145.i.i6959 = or i32 %ld15098.i.i, %vid2314.i.i.24
  store i32 %ld15098.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld15098.i.i, ptr inttoptr (i64 1415659456858 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456857 to ptr), align 1
  br label %ifend15177.i.i

ifend15177.i.i:                                   ; preds = %ifend15055.i.i, %ifend15136.i.i
  %vid2314.i.i.25 = phi i32 [ %op15145.i.i6959, %ifend15136.i.i ], [ %vid2314.i.i.24, %ifend15055.i.i ]
  %component_id_id2314.i.i.25 = phi i64 [ 267, %ifend15136.i.i ], [ %component_id_id2314.i.i.24, %ifend15055.i.i ]
  %component_top_id_id2314.i.i.25 = phi i64 [ 6677576169528730736, %ifend15136.i.i ], [ %component_top_id_id2314.i.i.24, %ifend15055.i.i ]
  %ld15179.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld15183.i.i = load i8, ptr inttoptr (i64 1415659455282 to ptr), align 2
  %m15185.i.i = zext i8 %ld15183.i.i to i32
  %m15194.i.i = call i32 @llvm.fshr.i32(i32 %ld15179.i.i, i32 %ld15179.i.i, i32 %m15185.i.i)
  store i32 %m15194.i.i, ptr inttoptr (i64 1415659456501 to ptr), align 1
  store i32 %m15194.i.i, ptr inttoptr (i64 1415659456505 to ptr), align 1
  %ld15212.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld15216.i.i = load i8, ptr inttoptr (i64 1415659455282 to ptr), align 2
  %853 = and i8 %ld15216.i.i, 31
  %m15218.i.i = zext nneg i8 %853 to i32
  %shr15222.i.i = lshr i32 %ld15212.i.i, %m15218.i.i
  store i32 %shr15222.i.i, ptr inttoptr (i64 1415659456509 to ptr), align 1
  store i32 %shr15222.i.i, ptr inttoptr (i64 1415659456513 to ptr), align 1
  %ld15241.i.i = load i8, ptr inttoptr (i64 1415659455230 to ptr), align 2
  %854 = and i8 %ld15241.i.i, 1
  %cmp15247.i.i = icmp eq i8 %854, 0
  %.val7230 = load i32, ptr inttoptr (i64 1415659456509 to ptr), align 1
  %.val7231 = load i32, ptr inttoptr (i64 1415659456501 to ptr), align 1
  %cnd15263.i.i.in = select i1 %cmp15247.i.i, i32 %.val7230, i32 %.val7231
  store i32 %cnd15263.i.i.in, ptr inttoptr (i64 1415659456517 to ptr), align 1
  store i32 %cnd15263.i.i.in, ptr inttoptr (i64 1415659456521 to ptr), align 1
  %ld15281.i.i = load i8, ptr inttoptr (i64 1415659455622 to ptr), align 2
  %855 = and i8 %ld15281.i.i, 1
  %cmp15284.i.i.not = icmp eq i8 %855, 0
  br i1 %cmp15284.i.i.not, label %ifend15369.i.i, label %then15287.i.i

then15287.i.i:                                    ; preds = %ifend15177.i.i
  %ld15290.i.i = load i32, ptr inttoptr (i64 1415659456517 to ptr), align 1
  %cmp15298.i.i.not = icmp eq i64 %component_id_id2314.i.i.25, 0
  %cmp15311.i.i.not = icmp eq i32 %vid2314.i.i.25, %ld15290.i.i
  %or.cond7136 = select i1 %cmp15298.i.i.not, i1 true, i1 %cmp15311.i.i.not
  br i1 %or.cond7136, label %ifend15328.i.i, label %then15317.i.i

then15317.i.i:                                    ; preds = %then15287.i.i
  %z15307.i.i = zext i32 %ld15290.i.i to i64
  %z15304.i.i = zext i32 %vid2314.i.i.25 to i64
  store i64 %component_id_id2314.i.i.25, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 265, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.25, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z15304.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z15307.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend15328.i.i

ifend15328.i.i:                                   ; preds = %then15287.i.i, %then15317.i.i
  %op15337.i.i6960 = or i32 %ld15290.i.i, %vid2314.i.i.25
  store i32 %ld15290.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld15290.i.i, ptr inttoptr (i64 1415659456868 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456867 to ptr), align 1
  br label %ifend15369.i.i

ifend15369.i.i:                                   ; preds = %ifend15177.i.i, %ifend15328.i.i
  %vid2314.i.i.26 = phi i32 [ %op15337.i.i6960, %ifend15328.i.i ], [ %vid2314.i.i.25, %ifend15177.i.i ]
  %component_id_id2314.i.i.26 = phi i64 [ 265, %ifend15328.i.i ], [ %component_id_id2314.i.i.25, %ifend15177.i.i ]
  %component_top_id_id2314.i.i.26 = phi i64 [ 6677576169528730736, %ifend15328.i.i ], [ %component_top_id_id2314.i.i.25, %ifend15177.i.i ]
  %ld15371.i.i = load i32, ptr inttoptr (i64 1415659456083 to ptr), align 1
  %ld15375.i.i = load i8, ptr inttoptr (i64 1415659455282 to ptr), align 2
  %856 = and i8 %ld15375.i.i, 31
  %m15377.i.i = zext nneg i8 %856 to i32
  %shl15381.i.i = shl i32 %ld15371.i.i, %m15377.i.i
  store i32 %shl15381.i.i, ptr inttoptr (i64 1415659456525 to ptr), align 1
  store i32 %shl15381.i.i, ptr inttoptr (i64 1415659456529 to ptr), align 1
  %ld15400.i.i = load i8, ptr inttoptr (i64 1415659455662 to ptr), align 2
  %857 = and i8 %ld15400.i.i, 1
  %cmp15403.i.i.not = icmp eq i8 %857, 0
  br i1 %cmp15403.i.i.not, label %ifend15488.i.i, label %then15406.i.i

then15406.i.i:                                    ; preds = %ifend15369.i.i
  %ld15409.i.i = load i32, ptr inttoptr (i64 1415659456525 to ptr), align 1
  %cmp15417.i.i.not = icmp eq i64 %component_id_id2314.i.i.26, 0
  %cmp15430.i.i.not = icmp eq i32 %vid2314.i.i.26, %ld15409.i.i
  %or.cond7137 = select i1 %cmp15417.i.i.not, i1 true, i1 %cmp15430.i.i.not
  br i1 %or.cond7137, label %ifend15447.i.i, label %then15436.i.i

then15436.i.i:                                    ; preds = %then15406.i.i
  %z15426.i.i = zext i32 %ld15409.i.i to i64
  %z15423.i.i = zext i32 %vid2314.i.i.26 to i64
  store i64 %component_id_id2314.i.i.26, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 261, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.26, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 6677576169528730736, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z15423.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z15426.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend15447.i.i

ifend15447.i.i:                                   ; preds = %then15406.i.i, %then15436.i.i
  %op15456.i.i6961 = or i32 %ld15409.i.i, %vid2314.i.i.26
  store i32 %ld15409.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld15409.i.i, ptr inttoptr (i64 1415659456873 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456872 to ptr), align 8
  br label %ifend15488.i.i

ifend15488.i.i:                                   ; preds = %ifend15369.i.i, %ifend15447.i.i
  %vid2314.i.i.27 = phi i32 [ %op15456.i.i6961, %ifend15447.i.i ], [ %vid2314.i.i.26, %ifend15369.i.i ]
  %component_id_id2314.i.i.27 = phi i64 [ 261, %ifend15447.i.i ], [ %component_id_id2314.i.i.26, %ifend15369.i.i ]
  %component_top_id_id2314.i.i.27 = phi i64 [ 6677576169528730736, %ifend15447.i.i ], [ %component_top_id_id2314.i.i.26, %ifend15369.i.i ]
  %ld15490.i.i = load i32, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i32 %ld15490.i.i, ptr inttoptr (i64 1415659456533 to ptr), align 1
  store i32 %ld15490.i.i, ptr inttoptr (i64 1415659456537 to ptr), align 1
  %ld15510.i.i = load i16, ptr inttoptr (i64 1415659456533 to ptr), align 1
  store i16 %ld15510.i.i, ptr inttoptr (i64 1415659456541 to ptr), align 1
  store i16 %ld15510.i.i, ptr inttoptr (i64 1415659456543 to ptr), align 1
  %ld15531.i.i = load i16, ptr inttoptr (i64 1415659456541 to ptr), align 1
  %z15532.i.i = zext i16 %ld15531.i.i to i32
  %ld15535.i.i = load i16, ptr inttoptr (i64 1415659454736 to ptr), align 16
  %z15536.i.i = zext i16 %ld15535.i.i to i32
  %shl15539.i.i = shl nuw i32 %z15536.i.i, 16
  %op15543.i.i = or disjoint i32 %shl15539.i.i, %z15532.i.i
  store i32 %op15543.i.i, ptr inttoptr (i64 1415659456545 to ptr), align 1
  store i32 %op15543.i.i, ptr inttoptr (i64 1415659456549 to ptr), align 1
  %ld15562.i.i = load i16, ptr inttoptr (i64 1415659456541 to ptr), align 1
  %858 = lshr i16 %ld15562.i.i, 15
  %t15570.i.i = trunc nuw nsw i16 %858 to i8
  store i8 %t15570.i.i, ptr inttoptr (i64 1415659456553 to ptr), align 1
  store i8 %t15570.i.i, ptr inttoptr (i64 1415659456554 to ptr), align 2
  %ld15586.i.i = load i8, ptr inttoptr (i64 1415659456553 to ptr), align 1
  %859 = and i8 %ld15586.i.i, 1
  %cmp15592.i.i = icmp eq i8 %859, 0
  br i1 %cmp15592.i.i, label %t_then15595.i.i, label %t_else15596.i.i

t_then15595.i.i:                                  ; preds = %ifend15488.i.i
  %ld15599.i.i = load i16, ptr inttoptr (i64 1415659456541 to ptr), align 1
  %860 = zext i16 %ld15599.i.i to i32
  br label %t_end15597.i.i

t_else15596.i.i:                                  ; preds = %ifend15488.i.i
  %ld15603.i.i = load i32, ptr inttoptr (i64 1415659456545 to ptr), align 1
  br label %t_end15597.i.i

t_end15597.i.i:                                   ; preds = %t_else15596.i.i, %t_then15595.i.i
  %cnd15608.i.i = phi i32 [ %860, %t_then15595.i.i ], [ %ld15603.i.i, %t_else15596.i.i ]
  store i32 %cnd15608.i.i, ptr inttoptr (i64 1415659456555 to ptr), align 1
  store i32 %cnd15608.i.i, ptr inttoptr (i64 1415659456559 to ptr), align 1
  %ld15626.i.i = load i8, ptr inttoptr (i64 1415659455674 to ptr), align 2
  %861 = and i8 %ld15626.i.i, 1
  %cmp15629.i.i.not = icmp eq i8 %861, 0
  br i1 %cmp15629.i.i.not, label %ifend15714.i.i, label %then15632.i.i

then15632.i.i:                                    ; preds = %t_end15597.i.i
  %ld15635.i.i = load i32, ptr inttoptr (i64 1415659456555 to ptr), align 1
  %cmp15643.i.i.not = icmp eq i64 %component_id_id2314.i.i.27, 0
  %cmp15656.i.i.not = icmp eq i32 %vid2314.i.i.27, %ld15635.i.i
  %or.cond7138 = select i1 %cmp15643.i.i.not, i1 true, i1 %cmp15656.i.i.not
  br i1 %or.cond7138, label %ifend15673.i.i, label %then15662.i.i

then15662.i.i:                                    ; preds = %then15632.i.i
  %z15652.i.i = zext i32 %ld15635.i.i to i64
  %z15649.i.i = zext i32 %vid2314.i.i.27 to i64
  store i64 %component_id_id2314.i.i.27, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 229, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.27, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 7705693335316120971, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z15649.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z15652.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend15673.i.i

ifend15673.i.i:                                   ; preds = %then15632.i.i, %then15662.i.i
  %op15682.i.i6962 = or i32 %ld15635.i.i, %vid2314.i.i.27
  store i32 %ld15635.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld15635.i.i, ptr inttoptr (i64 1415659456883 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456882 to ptr), align 2
  br label %ifend15714.i.i

ifend15714.i.i:                                   ; preds = %t_end15597.i.i, %ifend15673.i.i
  %vid2314.i.i.28 = phi i32 [ %op15682.i.i6962, %ifend15673.i.i ], [ %vid2314.i.i.27, %t_end15597.i.i ]
  %component_id_id2314.i.i.28 = phi i64 [ 229, %ifend15673.i.i ], [ %component_id_id2314.i.i.27, %t_end15597.i.i ]
  %component_top_id_id2314.i.i.28 = phi i64 [ 7705693335316120971, %ifend15673.i.i ], [ %component_top_id_id2314.i.i.27, %t_end15597.i.i ]
  %ld15716.i.i = load i8, ptr inttoptr (i64 1415659456533 to ptr), align 1
  store i8 %ld15716.i.i, ptr inttoptr (i64 1415659456563 to ptr), align 1
  store i8 %ld15716.i.i, ptr inttoptr (i64 1415659456564 to ptr), align 4
  %ld15737.i.i = load i8, ptr inttoptr (i64 1415659456563 to ptr), align 1
  %z15738.i.i = zext i8 %ld15737.i.i to i32
  %ld15741.i.i = load i24, ptr inttoptr (i64 1415659454740 to ptr), align 4
  %z15742.i.i = zext i24 %ld15741.i.i to i32
  %shl15745.i.i = shl nuw i32 %z15742.i.i, 8
  %op15749.i.i = or disjoint i32 %shl15745.i.i, %z15738.i.i
  store i32 %op15749.i.i, ptr inttoptr (i64 1415659456565 to ptr), align 1
  store i32 %op15749.i.i, ptr inttoptr (i64 1415659456569 to ptr), align 1
  %ld15768.i.i = load i8, ptr inttoptr (i64 1415659456563 to ptr), align 1
  %862 = lshr i8 %ld15768.i.i, 7
  store i8 %862, ptr inttoptr (i64 1415659456573 to ptr), align 1
  store i8 %862, ptr inttoptr (i64 1415659456574 to ptr), align 2
  %ld15792.i.i = load i8, ptr inttoptr (i64 1415659456573 to ptr), align 1
  %863 = and i8 %ld15792.i.i, 1
  %cmp15798.i.i = icmp eq i8 %863, 0
  br i1 %cmp15798.i.i, label %t_then15801.i.i, label %t_else15802.i.i

t_then15801.i.i:                                  ; preds = %ifend15714.i.i
  %ld15805.i.i = load i8, ptr inttoptr (i64 1415659456563 to ptr), align 1
  %864 = zext i8 %ld15805.i.i to i32
  br label %t_end15803.i.i

t_else15802.i.i:                                  ; preds = %ifend15714.i.i
  %ld15809.i.i = load i32, ptr inttoptr (i64 1415659456565 to ptr), align 1
  br label %t_end15803.i.i

t_end15803.i.i:                                   ; preds = %t_else15802.i.i, %t_then15801.i.i
  %cnd15814.i.i = phi i32 [ %864, %t_then15801.i.i ], [ %ld15809.i.i, %t_else15802.i.i ]
  store i32 %cnd15814.i.i, ptr inttoptr (i64 1415659456575 to ptr), align 1
  store i32 %cnd15814.i.i, ptr inttoptr (i64 1415659456579 to ptr), align 1
  %ld15832.i.i = load i8, ptr inttoptr (i64 1415659455672 to ptr), align 8
  %865 = and i8 %ld15832.i.i, 1
  %cmp15835.i.i.not = icmp eq i8 %865, 0
  br i1 %cmp15835.i.i.not, label %ifend15920.i.i, label %then15838.i.i

then15838.i.i:                                    ; preds = %t_end15803.i.i
  %ld15841.i.i = load i32, ptr inttoptr (i64 1415659456575 to ptr), align 1
  %cmp15849.i.i.not = icmp eq i64 %component_id_id2314.i.i.28, 0
  %cmp15862.i.i.not = icmp eq i32 %vid2314.i.i.28, %ld15841.i.i
  %or.cond7139 = select i1 %cmp15849.i.i.not, i1 true, i1 %cmp15862.i.i.not
  br i1 %or.cond7139, label %ifend15879.i.i, label %then15868.i.i

then15868.i.i:                                    ; preds = %then15838.i.i
  %z15858.i.i = zext i32 %ld15841.i.i to i64
  %z15855.i.i = zext i32 %vid2314.i.i.28 to i64
  store i64 %component_id_id2314.i.i.28, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 228, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.28, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 7705693335316120971, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z15855.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z15858.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend15879.i.i

ifend15879.i.i:                                   ; preds = %then15838.i.i, %then15868.i.i
  %op15888.i.i6963 = or i32 %ld15841.i.i, %vid2314.i.i.28
  store i32 %ld15841.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld15841.i.i, ptr inttoptr (i64 1415659456893 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456892 to ptr), align 4
  br label %ifend15920.i.i

ifend15920.i.i:                                   ; preds = %t_end15803.i.i, %ifend15879.i.i
  %vid2314.i.i.29 = phi i32 [ %op15888.i.i6963, %ifend15879.i.i ], [ %vid2314.i.i.28, %t_end15803.i.i ]
  %component_id_id2314.i.i.29 = phi i64 [ 228, %ifend15879.i.i ], [ %component_id_id2314.i.i.28, %t_end15803.i.i ]
  %component_top_id_id2314.i.i.29 = phi i64 [ 7705693335316120971, %ifend15879.i.i ], [ %component_top_id_id2314.i.i.28, %t_end15803.i.i ]
  %ld15922.i.i = load i32, ptr inttoptr (i64 1415659456533 to ptr), align 1
  %t15927.i.i = trunc i32 %ld15922.i.i to i8
  store i8 %t15927.i.i, ptr inttoptr (i64 1415659456583 to ptr), align 1
  store i8 %t15927.i.i, ptr inttoptr (i64 1415659456584 to ptr), align 8
  %ld15943.i.i = load i32, ptr inttoptr (i64 1415659456533 to ptr), align 1
  %866 = lshr i32 %ld15943.i.i, 8
  %t15953.i.i = trunc i32 %866 to i8
  store i8 %t15953.i.i, ptr inttoptr (i64 1415659456585 to ptr), align 1
  store i8 %t15953.i.i, ptr inttoptr (i64 1415659456586 to ptr), align 2
  %ld15969.i.i = load i32, ptr inttoptr (i64 1415659456533 to ptr), align 1
  %867 = lshr i32 %ld15969.i.i, 16
  %t15979.i.i = trunc i32 %867 to i8
  store i8 %t15979.i.i, ptr inttoptr (i64 1415659456587 to ptr), align 1
  store i8 %t15979.i.i, ptr inttoptr (i64 1415659456588 to ptr), align 4
  %ld15995.i.i = load i32, ptr inttoptr (i64 1415659456533 to ptr), align 1
  %868 = lshr i32 %ld15995.i.i, 24
  %t16005.i.i = trunc nuw i32 %868 to i8
  store i8 %t16005.i.i, ptr inttoptr (i64 1415659456589 to ptr), align 1
  store i8 %t16005.i.i, ptr inttoptr (i64 1415659456590 to ptr), align 2
  %ld16021.i.i = load i8, ptr inttoptr (i64 1415659456585 to ptr), align 1
  %z16022.i.i = zext i8 %ld16021.i.i to i32
  %ld16025.i.i = load i8, ptr inttoptr (i64 1415659456583 to ptr), align 1
  %z16026.i.i = zext i8 %ld16025.i.i to i32
  %shl16029.i.i = shl nuw nsw i32 %z16026.i.i, 8
  %op16033.i.i = or disjoint i32 %shl16029.i.i, %z16022.i.i
  %ld16036.i.i = load i8, ptr inttoptr (i64 1415659456589 to ptr), align 1
  %z16037.i.i = zext i8 %ld16036.i.i to i32
  %shl16040.i.i = shl nuw nsw i32 %z16037.i.i, 16
  %op16044.i.i = or disjoint i32 %op16033.i.i, %shl16040.i.i
  %ld16047.i.i = load i8, ptr inttoptr (i64 1415659456587 to ptr), align 1
  %z16048.i.i = zext i8 %ld16047.i.i to i32
  %shl16051.i.i = shl nuw i32 %z16048.i.i, 24
  %op16055.i.i = or disjoint i32 %op16044.i.i, %shl16051.i.i
  store i32 %op16055.i.i, ptr inttoptr (i64 1415659456591 to ptr), align 1
  store i32 %op16055.i.i, ptr inttoptr (i64 1415659456595 to ptr), align 1
  %ld16074.i.i = load i8, ptr inttoptr (i64 1415659455676 to ptr), align 4
  %869 = and i8 %ld16074.i.i, 1
  %cmp16077.i.i.not = icmp eq i8 %869, 0
  br i1 %cmp16077.i.i.not, label %ifend16162.i.i, label %then16080.i.i

then16080.i.i:                                    ; preds = %ifend15920.i.i
  %ld16083.i.i = load i32, ptr inttoptr (i64 1415659456591 to ptr), align 1
  %cmp16091.i.i.not = icmp eq i64 %component_id_id2314.i.i.29, 0
  %cmp16104.i.i.not = icmp eq i32 %vid2314.i.i.29, %ld16083.i.i
  %or.cond7140 = select i1 %cmp16091.i.i.not, i1 true, i1 %cmp16104.i.i.not
  br i1 %or.cond7140, label %ifend16121.i.i, label %then16110.i.i

then16110.i.i:                                    ; preds = %then16080.i.i
  %z16100.i.i = zext i32 %ld16083.i.i to i64
  %z16097.i.i = zext i32 %vid2314.i.i.29 to i64
  store i64 %component_id_id2314.i.i.29, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 225, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.29, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 7705693335316120971, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z16097.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z16100.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend16121.i.i

ifend16121.i.i:                                   ; preds = %then16080.i.i, %then16110.i.i
  %op16130.i.i6964 = or i32 %ld16083.i.i, %vid2314.i.i.29
  store i32 %ld16083.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld16083.i.i, ptr inttoptr (i64 1415659456898 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456897 to ptr), align 1
  br label %ifend16162.i.i

ifend16162.i.i:                                   ; preds = %ifend15920.i.i, %ifend16121.i.i
  %vid2314.i.i.30 = phi i32 [ %op16130.i.i6964, %ifend16121.i.i ], [ %vid2314.i.i.29, %ifend15920.i.i ]
  %component_id_id2314.i.i.30 = phi i64 [ 225, %ifend16121.i.i ], [ %component_id_id2314.i.i.29, %ifend15920.i.i ]
  %component_top_id_id2314.i.i.30 = phi i64 [ 7705693335316120971, %ifend16121.i.i ], [ %component_top_id_id2314.i.i.29, %ifend15920.i.i ]
  %ld16164.i.i = load i32, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i32 %ld16164.i.i, ptr inttoptr (i64 1415659456599 to ptr), align 1
  store i32 %ld16164.i.i, ptr inttoptr (i64 1415659456603 to ptr), align 1
  %ld16184.i.i = load i32, ptr inttoptr (i64 1415659455925 to ptr), align 1
  %ld16188.i.i = load i32, ptr inttoptr (i64 1415659456599 to ptr), align 1
  %op16193.i.i.narrow = mul i32 %ld16188.i.i, %ld16184.i.i
  store i32 %op16193.i.i.narrow, ptr inttoptr (i64 1415659456607 to ptr), align 1
  store i32 %op16193.i.i.narrow, ptr inttoptr (i64 1415659456611 to ptr), align 1
  %ld16212.i.i = load i8, ptr inttoptr (i64 1415659455682 to ptr), align 2
  %870 = and i8 %ld16212.i.i, 1
  %cmp16215.i.i.not = icmp eq i8 %870, 0
  br i1 %cmp16215.i.i.not, label %ifend16300.i.i, label %then16218.i.i

then16218.i.i:                                    ; preds = %ifend16162.i.i
  %ld16221.i.i = load i32, ptr inttoptr (i64 1415659456607 to ptr), align 1
  %cmp16229.i.i.not = icmp eq i64 %component_id_id2314.i.i.30, 0
  %cmp16242.i.i.not = icmp eq i32 %vid2314.i.i.30, %ld16221.i.i
  %or.cond7141 = select i1 %cmp16229.i.i.not, i1 true, i1 %cmp16242.i.i.not
  br i1 %or.cond7141, label %ifend16259.i.i, label %then16248.i.i

then16248.i.i:                                    ; preds = %then16218.i.i
  %z16238.i.i = zext i32 %ld16221.i.i to i64
  %z16235.i.i = zext i32 %vid2314.i.i.30 to i64
  store i64 %component_id_id2314.i.i.30, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 212, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.30, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 904516735847590490, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z16235.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z16238.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend16259.i.i

ifend16259.i.i:                                   ; preds = %then16218.i.i, %then16248.i.i
  %op16268.i.i6965 = or i32 %ld16221.i.i, %vid2314.i.i.30
  store i32 %ld16221.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld16221.i.i, ptr inttoptr (i64 1415659456888 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456887 to ptr), align 1
  br label %ifend16300.i.i

ifend16300.i.i:                                   ; preds = %ifend16162.i.i, %ifend16259.i.i
  %vid2314.i.i.31 = phi i32 [ %op16268.i.i6965, %ifend16259.i.i ], [ %vid2314.i.i.30, %ifend16162.i.i ]
  %component_id_id2314.i.i.31 = phi i64 [ 212, %ifend16259.i.i ], [ %component_id_id2314.i.i.30, %ifend16162.i.i ]
  %component_top_id_id2314.i.i.31 = phi i64 [ 904516735847590490, %ifend16259.i.i ], [ %component_top_id_id2314.i.i.30, %ifend16162.i.i ]
  %ld16302.i.i = load i32, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i32 %ld16302.i.i, ptr inttoptr (i64 1415659456615 to ptr), align 1
  store i32 %ld16302.i.i, ptr inttoptr (i64 1415659456619 to ptr), align 1
  %ld16322.i.i = load i32, ptr inttoptr (i64 1415659455945 to ptr), align 1
  %ld16326.i.i = load i32, ptr inttoptr (i64 1415659456615 to ptr), align 1
  %cmp16331.i.i = icmp eq i32 %ld16322.i.i, %ld16326.i.i
  %t16334.i.i = zext i1 %cmp16331.i.i to i8
  store i8 %t16334.i.i, ptr inttoptr (i64 1415659456623 to ptr), align 1
  store i8 %t16334.i.i, ptr inttoptr (i64 1415659456624 to ptr), align 16
  %ld16350.i.i = load i8, ptr inttoptr (i64 1415659456623 to ptr), align 1
  %871 = and i8 %ld16350.i.i, 1
  %872 = xor i8 %871, 1
  store i8 %872, ptr inttoptr (i64 1415659456625 to ptr), align 1
  store i8 %872, ptr inttoptr (i64 1415659456626 to ptr), align 2
  %ld16373.i.i = load i8, ptr inttoptr (i64 1415659455096 to ptr), align 8
  %873 = and i8 %ld16373.i.i, 1
  %cmp16376.i.i.not = icmp eq i8 %873, 0
  br i1 %cmp16376.i.i.not, label %ifend16461.i.i, label %then16379.i.i

then16379.i.i:                                    ; preds = %ifend16300.i.i
  %ld16382.i.i = load i8, ptr inttoptr (i64 1415659456625 to ptr), align 1
  %874 = and i8 %ld16382.i.i, 1
  %cmp16390.i.i.not = icmp eq i64 %component_id_id2164.i.i.5, 0
  %cmp16403.i.i.not = icmp eq i8 %vid2164.i.i.5, %874
  %or.cond7142 = select i1 %cmp16390.i.i.not, i1 true, i1 %cmp16403.i.i.not
  br i1 %or.cond7142, label %ifend16420.i.i, label %then16409.i.i

then16409.i.i:                                    ; preds = %then16379.i.i
  %z16399.i.i = zext nneg i8 %874 to i64
  %z16396.i.i = zext nneg i8 %vid2164.i.i.5 to i64
  store i64 %component_id_id2164.i.i.5, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 177, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2164.i.i.5, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4708516301177758638, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 108, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z16396.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z16399.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend16420.i.i

ifend16420.i.i:                                   ; preds = %then16379.i.i, %then16409.i.i
  %op16429.i.i6966 = or i8 %874, %vid2164.i.i.5
  store i8 %874, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 %874, ptr inttoptr (i64 1415659456642 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456641 to ptr), align 1
  br label %ifend16461.i.i

ifend16461.i.i:                                   ; preds = %ifend16300.i.i, %ifend16420.i.i
  %vid2164.i.i.6 = phi i8 [ %op16429.i.i6966, %ifend16420.i.i ], [ %vid2164.i.i.5, %ifend16300.i.i ]
  %component_id_id2164.i.i.6 = phi i64 [ 177, %ifend16420.i.i ], [ %component_id_id2164.i.i.5, %ifend16300.i.i ]
  %component_top_id_id2164.i.i.6 = phi i64 [ 4708516301177758638, %ifend16420.i.i ], [ %component_top_id_id2164.i.i.5, %ifend16300.i.i ]
  %ld16463.i.i = load i8, ptr inttoptr (i64 1415659455094 to ptr), align 2
  %875 = and i8 %ld16463.i.i, 1
  %cmp16466.i.i.not = icmp eq i8 %875, 0
  br i1 %cmp16466.i.i.not, label %ifend16551.i.i, label %then16469.i.i

then16469.i.i:                                    ; preds = %ifend16461.i.i
  %ld16472.i.i = load i8, ptr inttoptr (i64 1415659456623 to ptr), align 1
  %876 = and i8 %ld16472.i.i, 1
  %cmp16480.i.i.not = icmp eq i64 %component_id_id2164.i.i.6, 0
  %cmp16493.i.i.not = icmp eq i8 %vid2164.i.i.6, %876
  %or.cond7143 = select i1 %cmp16480.i.i.not, i1 true, i1 %cmp16493.i.i.not
  br i1 %or.cond7143, label %ifend16510.i.i, label %then16499.i.i

then16499.i.i:                                    ; preds = %then16469.i.i
  %z16489.i.i = zext nneg i8 %876 to i64
  %z16486.i.i = zext nneg i8 %vid2164.i.i.6 to i64
  store i64 %component_id_id2164.i.i.6, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 175, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2164.i.i.6, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 4708516301177758638, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 108, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z16486.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z16489.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend16510.i.i

ifend16510.i.i:                                   ; preds = %then16469.i.i, %then16499.i.i
  store i8 %876, ptr inttoptr (i64 1415659456628 to ptr), align 4
  store i8 %876, ptr inttoptr (i64 1415659456644 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456627 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456643 to ptr), align 1
  br label %ifend16551.i.i

ifend16551.i.i:                                   ; preds = %ifend16461.i.i, %ifend16510.i.i
  %ld16563.i.i = load i32, ptr inttoptr (i64 1415659456032 to ptr), align 32
  store i32 %ld16563.i.i, ptr inttoptr (i64 1415659456645 to ptr), align 1
  store i32 %ld16563.i.i, ptr inttoptr (i64 1415659456649 to ptr), align 1
  %ld16583.i.i = load i32, ptr inttoptr (i64 1415659456645 to ptr), align 1
  %t16590.i.i = trunc i32 %ld16583.i.i to i16
  store i16 %t16590.i.i, ptr inttoptr (i64 1415659456653 to ptr), align 1
  store i16 %t16590.i.i, ptr inttoptr (i64 1415659456655 to ptr), align 1
  store i32 0, ptr inttoptr (i64 1415659456660 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1415659456659 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456664 to ptr), align 8
  %ld16616.i.i = load i8, ptr inttoptr (i64 1415659455150 to ptr), align 2
  %877 = and i8 %ld16616.i.i, 1
  %cmp16619.i.i.not = icmp eq i8 %877, 0
  br i1 %cmp16619.i.i.not, label %ifend16704.i.i, label %ifend16663.i.i

ifend16663.i.i:                                   ; preds = %ifend16551.i.i
  %ld16625.i.i = load i16, ptr inttoptr (i64 1415659456653 to ptr), align 1
  %t16631.i.i = zext i16 %ld16625.i.i to i32
  store i32 %t16631.i.i, ptr inttoptr (i64 1415659456660 to ptr), align 4
  store i32 %t16631.i.i, ptr inttoptr (i64 1415659456665 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456659 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456664 to ptr), align 8
  br label %ifend16704.i.i

ifend16704.i.i:                                   ; preds = %ifend16551.i.i, %ifend16663.i.i
  %vid2196.i.i.0 = phi i32 [ %t16631.i.i, %ifend16663.i.i ], [ 0, %ifend16551.i.i ]
  %component_id_id2196.i.i.0 = phi i64 [ 147, %ifend16663.i.i ], [ 0, %ifend16551.i.i ]
  %component_top_id_id2196.i.i.0 = phi i64 [ 494598521833784248, %ifend16663.i.i ], [ 0, %ifend16551.i.i ]
  %ld16706.i.i = load i32, ptr inttoptr (i64 1415659456645 to ptr), align 1
  %t16713.i.i = trunc i32 %ld16706.i.i to i8
  store i8 %t16713.i.i, ptr inttoptr (i64 1415659456657 to ptr), align 1
  store i8 %t16713.i.i, ptr inttoptr (i64 1415659456658 to ptr), align 2
  %ld16729.i.i = load i8, ptr inttoptr (i64 1415659455152 to ptr), align 16
  %878 = and i8 %ld16729.i.i, 1
  %cmp16732.i.i.not = icmp eq i8 %878, 0
  br i1 %cmp16732.i.i.not, label %ifend16817.i.i, label %then16735.i.i

then16735.i.i:                                    ; preds = %ifend16704.i.i
  %ld16738.i.i = load i8, ptr inttoptr (i64 1415659456657 to ptr), align 1
  br i1 %cmp16619.i.i.not, label %ifend16776.i.i, label %rhs16749.i.i

rhs16749.i.i:                                     ; preds = %then16735.i.i
  %z16752.i.i = zext nneg i32 %vid2196.i.i.0 to i64
  %z16755.i.i = zext i8 %ld16738.i.i to i64
  %cmp16759.i.i.not = icmp eq i64 %z16752.i.i, %z16755.i.i
  br i1 %cmp16759.i.i.not, label %ifend16776.i.i, label %then16765.i.i

then16765.i.i:                                    ; preds = %rhs16749.i.i
  store i64 %component_id_id2196.i.i.0, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 146, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2196.i.i.0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 494598521833784248, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 28, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z16752.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z16755.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend16776.i.i

ifend16776.i.i:                                   ; preds = %rhs16749.i.i, %then16735.i.i, %then16765.i.i
  %879 = zext i8 %ld16738.i.i to i32
  %t16789.i.i = or i32 %vid2196.i.i.0, %879
  store i32 %879, ptr inttoptr (i64 1415659456660 to ptr), align 4
  store i32 %879, ptr inttoptr (i64 1415659456675 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456659 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456674 to ptr), align 2
  br label %ifend16817.i.i

ifend16817.i.i:                                   ; preds = %ifend16704.i.i, %ifend16776.i.i
  %vid2196.i.i.1 = phi i32 [ %t16789.i.i, %ifend16776.i.i ], [ %vid2196.i.i.0, %ifend16704.i.i ]
  %component_id_id2196.i.i.1 = phi i64 [ 146, %ifend16776.i.i ], [ %component_id_id2196.i.i.0, %ifend16704.i.i ]
  %component_top_id_id2196.i.i.1 = phi i64 [ 494598521833784248, %ifend16776.i.i ], [ %component_top_id_id2196.i.i.0, %ifend16704.i.i ]
  %ld16819.i.i = load i8, ptr inttoptr (i64 1415659455148 to ptr), align 4
  %880 = and i8 %ld16819.i.i, 1
  %cmp16822.i.i.not = icmp eq i8 %880, 0
  br i1 %cmp16822.i.i.not, label %ifend16907.i.i, label %then16825.i.i

then16825.i.i:                                    ; preds = %ifend16817.i.i
  %ld16828.i.i = load i32, ptr inttoptr (i64 1415659456645 to ptr), align 1
  %cmp16836.i.i.not = icmp eq i64 %component_id_id2196.i.i.1, 0
  %cmp16849.i.i.not = icmp eq i32 %vid2196.i.i.1, %ld16828.i.i
  %or.cond7144 = select i1 %cmp16836.i.i.not, i1 true, i1 %cmp16849.i.i.not
  br i1 %or.cond7144, label %ifend16866.i.i, label %then16855.i.i

then16855.i.i:                                    ; preds = %then16825.i.i
  %z16845.i.i = zext i32 %ld16828.i.i to i64
  %z16842.i.i = zext nneg i32 %vid2196.i.i.1 to i64
  store i64 %component_id_id2196.i.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 148, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2196.i.i.1, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 494598521833784248, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 28, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z16842.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z16845.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend16866.i.i

ifend16866.i.i:                                   ; preds = %then16825.i.i, %then16855.i.i
  store i32 %ld16828.i.i, ptr inttoptr (i64 1415659456660 to ptr), align 4
  store i32 %ld16828.i.i, ptr inttoptr (i64 1415659456670 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456659 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456669 to ptr), align 1
  br label %ifend16907.i.i

ifend16907.i.i:                                   ; preds = %ifend16817.i.i, %ifend16866.i.i
  store i32 0, ptr inttoptr (i64 1415659456692 to ptr), align 4
  store i8 0, ptr inttoptr (i64 1415659456691 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456696 to ptr), align 8
  %ld16924.i.i = load i8, ptr inttoptr (i64 1415659455764 to ptr), align 4
  %881 = and i8 %ld16924.i.i, 1
  %cmp16927.i.i.not = icmp eq i8 %881, 0
  br i1 %cmp16927.i.i.not, label %ifend17012.i.i, label %ifend16971.i.i

ifend16971.i.i:                                   ; preds = %ifend16907.i.i
  %ld16933.i.i = load i32, ptr inttoptr (i64 1415659457121 to ptr), align 1
  store i32 %ld16933.i.i, ptr inttoptr (i64 1415659456692 to ptr), align 4
  store i32 %ld16933.i.i, ptr inttoptr (i64 1415659456697 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456691 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456696 to ptr), align 8
  br label %ifend17012.i.i

ifend17012.i.i:                                   ; preds = %ifend16907.i.i, %ifend16971.i.i
  store i32 0, ptr inttoptr (i64 1415659456702 to ptr), align 2
  store i8 0, ptr inttoptr (i64 1415659456701 to ptr), align 1
  store i8 0, ptr inttoptr (i64 1415659456706 to ptr), align 2
  %ld17029.i.i = load i8, ptr inttoptr (i64 1415659455174 to ptr), align 2
  %882 = and i8 %ld17029.i.i, 1
  %cmp17032.i.i.not = icmp eq i8 %882, 0
  br i1 %cmp17032.i.i.not, label %ifend17117.i.i, label %ifend17117.i.i.thread

ifend17117.i.i:                                   ; preds = %ifend17012.i.i
  %ld17124.i.i = load i8, ptr inttoptr (i64 1415659455178 to ptr), align 2
  %883 = and i8 %ld17124.i.i, 1
  %cmp17127.i.i.not = icmp eq i8 %883, 0
  br i1 %cmp17127.i.i.not, label %ifend17213.i.i.thread, label %then17130.i.i

ifend17117.i.i.thread:                            ; preds = %ifend17012.i.i
  %ld17038.i.i = load i32, ptr inttoptr (i64 1415659457093 to ptr), align 1
  store i32 %ld17038.i.i, ptr inttoptr (i64 1415659456702 to ptr), align 2
  store i32 %ld17038.i.i, ptr inttoptr (i64 1415659456707 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456701 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456706 to ptr), align 2
  %ld17124.i.i7183 = load i8, ptr inttoptr (i64 1415659455178 to ptr), align 2
  %884 = and i8 %ld17124.i.i7183, 1
  %cmp17127.i.i.not7184 = icmp eq i8 %884, 0
  br i1 %cmp17127.i.i.not7184, label %ifend17213.i.i, label %rhs17145.i.i

then17130.i.i:                                    ; preds = %ifend17117.i.i
  %ld17133.i.i = load i16, ptr inttoptr (i64 1415659457085 to ptr), align 1
  br label %ifend17172.i.i

rhs17145.i.i:                                     ; preds = %ifend17117.i.i.thread
  %ld17133.i.i7189 = load i16, ptr inttoptr (i64 1415659457085 to ptr), align 1
  %z17148.i.i = zext i32 %ld17038.i.i to i64
  %z17151.i.i = zext i16 %ld17133.i.i7189 to i64
  %cmp17155.i.i.not = icmp eq i64 %z17148.i.i, %z17151.i.i
  br i1 %cmp17155.i.i.not, label %ifend17172.i.i, label %then17161.i.i

then17161.i.i:                                    ; preds = %rhs17145.i.i
  store i64 8, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 7, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 55, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z17148.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z17151.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend17172.i.i

ifend17172.i.i:                                   ; preds = %then17130.i.i, %rhs17145.i.i, %then17161.i.i
  %ld17133.i.i7194 = phi i16 [ %ld17133.i.i7189, %rhs17145.i.i ], [ %ld17133.i.i, %then17130.i.i ], [ %ld17133.i.i7189, %then17161.i.i ]
  %vid2238.i.i.071857192 = phi i32 [ %ld17038.i.i, %rhs17145.i.i ], [ 0, %then17130.i.i ], [ %ld17038.i.i, %then17161.i.i ]
  %885 = zext i16 %ld17133.i.i7194 to i32
  %t17185.i.i = or i32 %vid2238.i.i.071857192, %885
  store i32 %885, ptr inttoptr (i64 1415659456702 to ptr), align 2
  store i32 %885, ptr inttoptr (i64 1415659456712 to ptr), align 8
  store i8 1, ptr inttoptr (i64 1415659456701 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456711 to ptr), align 1
  br label %ifend17213.i.i

ifend17213.i.i:                                   ; preds = %ifend17117.i.i.thread, %ifend17172.i.i
  %vid2238.i.i.1 = phi i32 [ %t17185.i.i, %ifend17172.i.i ], [ %ld17038.i.i, %ifend17117.i.i.thread ]
  %component_id_id2238.i.i.1 = phi i64 [ 7, %ifend17172.i.i ], [ 8, %ifend17117.i.i.thread ]
  %ld17220.i.i = load i8, ptr inttoptr (i64 1415659455182 to ptr), align 2
  %886 = and i8 %ld17220.i.i, 1
  %cmp17223.i.i.not = icmp eq i8 %886, 0
  br i1 %cmp17223.i.i.not, label %ifend17309.i.i, label %rhs17241.i.i

ifend17213.i.i.thread:                            ; preds = %ifend17117.i.i
  %ld17220.i.i7197 = load i8, ptr inttoptr (i64 1415659455182 to ptr), align 2
  %887 = and i8 %ld17220.i.i7197, 1
  %cmp17223.i.i.not7198 = icmp eq i8 %887, 0
  br i1 %cmp17223.i.i.not7198, label %ifend17309.i.i, label %then17226.i.i.thread

then17226.i.i.thread:                             ; preds = %ifend17213.i.i.thread
  %ld17229.i.i7203 = load i8, ptr inttoptr (i64 1415659457080 to ptr), align 8
  br label %ifend17268.i.i

rhs17241.i.i:                                     ; preds = %ifend17213.i.i
  %ld17229.i.i = load i8, ptr inttoptr (i64 1415659457080 to ptr), align 8
  %z17244.i.i = zext i32 %vid2238.i.i.1 to i64
  %z17247.i.i = zext i8 %ld17229.i.i to i64
  %cmp17251.i.i.not = icmp eq i64 %z17244.i.i, %z17247.i.i
  br i1 %cmp17251.i.i.not, label %ifend17268.i.i, label %then17257.i.i

then17257.i.i:                                    ; preds = %rhs17241.i.i
  store i64 %component_id_id2238.i.i.1, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 6, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 0, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 55, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z17244.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z17247.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend17268.i.i

ifend17268.i.i:                                   ; preds = %then17226.i.i.thread, %rhs17241.i.i, %then17257.i.i
  %t17236.i.i7206.in = phi i8 [ %ld17229.i.i7203, %then17226.i.i.thread ], [ %ld17229.i.i, %rhs17241.i.i ], [ %ld17229.i.i, %then17257.i.i ]
  %t17236.i.i7206 = zext i8 %t17236.i.i7206.in to i32
  store i32 %t17236.i.i7206, ptr inttoptr (i64 1415659456702 to ptr), align 2
  store i32 %t17236.i.i7206, ptr inttoptr (i64 1415659456717 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456701 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456716 to ptr), align 4
  br label %ifend17309.i.i

ifend17309.i.i:                                   ; preds = %ifend17213.i.i.thread, %ifend17213.i.i, %ifend17268.i.i
  %ld17311.i.i = load i32, ptr inttoptr (i64 1415659456702 to ptr), align 2
  store i32 %ld17311.i.i, ptr inttoptr (i64 1415659456721 to ptr), align 1
  store i32 %ld17311.i.i, ptr inttoptr (i64 1415659456725 to ptr), align 1
  %ld17331.i.i = load i16, ptr inttoptr (i64 1415659456721 to ptr), align 1
  store i16 %ld17331.i.i, ptr inttoptr (i64 1415659456729 to ptr), align 1
  store i16 %ld17331.i.i, ptr inttoptr (i64 1415659456731 to ptr), align 1
  %ld17352.i.i = load i16, ptr inttoptr (i64 1415659456729 to ptr), align 1
  %z17353.i.i = zext i16 %ld17352.i.i to i32
  %ld17356.i.i = load i16, ptr inttoptr (i64 1415659454756 to ptr), align 4
  %z17357.i.i = zext i16 %ld17356.i.i to i32
  %shl17360.i.i = shl nuw i32 %z17357.i.i, 16
  %op17364.i.i = or disjoint i32 %shl17360.i.i, %z17353.i.i
  store i32 %op17364.i.i, ptr inttoptr (i64 1415659456733 to ptr), align 1
  store i32 %op17364.i.i, ptr inttoptr (i64 1415659456737 to ptr), align 1
  %ld17383.i.i = load i16, ptr inttoptr (i64 1415659456729 to ptr), align 1
  %888 = lshr i16 %ld17383.i.i, 15
  %t17391.i.i = trunc nuw nsw i16 %888 to i8
  store i8 %t17391.i.i, ptr inttoptr (i64 1415659456741 to ptr), align 1
  store i8 %t17391.i.i, ptr inttoptr (i64 1415659456742 to ptr), align 2
  %ld17407.i.i = load i8, ptr inttoptr (i64 1415659456741 to ptr), align 1
  %889 = and i8 %ld17407.i.i, 1
  %cmp17413.i.i = icmp eq i8 %889, 0
  br i1 %cmp17413.i.i, label %t_then17416.i.i, label %t_else17417.i.i

t_then17416.i.i:                                  ; preds = %ifend17309.i.i
  %ld17420.i.i = load i16, ptr inttoptr (i64 1415659456729 to ptr), align 1
  %890 = zext i16 %ld17420.i.i to i32
  br label %t_end17418.i.i

t_else17417.i.i:                                  ; preds = %ifend17309.i.i
  %ld17424.i.i = load i32, ptr inttoptr (i64 1415659456733 to ptr), align 1
  br label %t_end17418.i.i

t_end17418.i.i:                                   ; preds = %t_else17417.i.i, %t_then17416.i.i
  %cnd17429.i.i = phi i32 [ %890, %t_then17416.i.i ], [ %ld17424.i.i, %t_else17417.i.i ]
  store i32 %cnd17429.i.i, ptr inttoptr (i64 1415659456743 to ptr), align 1
  store i32 %cnd17429.i.i, ptr inttoptr (i64 1415659456747 to ptr), align 1
  %ld17447.i.i = load i8, ptr inttoptr (i64 1415659455176 to ptr), align 8
  %891 = and i8 %ld17447.i.i, 1
  %cmp17450.i.i.not = icmp eq i8 %891, 0
  br i1 %cmp17450.i.i.not, label %ifend17535.i.i, label %then17453.i.i

then17453.i.i:                                    ; preds = %t_end17418.i.i
  %ld17456.i.i = load i32, ptr inttoptr (i64 1415659456743 to ptr), align 1
  %cmp17464.i.i.not = icmp eq i64 %component_id_id2314.i.i.31, 0
  %cmp17477.i.i.not = icmp eq i32 %vid2314.i.i.31, %ld17456.i.i
  %or.cond7145 = select i1 %cmp17464.i.i.not, i1 true, i1 %cmp17477.i.i.not
  br i1 %or.cond7145, label %ifend17494.i.i, label %then17483.i.i

then17483.i.i:                                    ; preds = %then17453.i.i
  %z17473.i.i = zext i32 %ld17456.i.i to i64
  %z17470.i.i = zext i32 %vid2314.i.i.31 to i64
  store i64 %component_id_id2314.i.i.31, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 130, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.31, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 8646075408652802908, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z17470.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z17473.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend17494.i.i

ifend17494.i.i:                                   ; preds = %then17453.i.i, %then17483.i.i
  %op17503.i.i6967 = or i32 %ld17456.i.i, %vid2314.i.i.31
  store i32 %ld17456.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld17456.i.i, ptr inttoptr (i64 1415659456958 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456957 to ptr), align 1
  br label %ifend17535.i.i

ifend17535.i.i:                                   ; preds = %t_end17418.i.i, %ifend17494.i.i
  %vid2314.i.i.32 = phi i32 [ %op17503.i.i6967, %ifend17494.i.i ], [ %vid2314.i.i.31, %t_end17418.i.i ]
  %component_id_id2314.i.i.32 = phi i64 [ 130, %ifend17494.i.i ], [ %component_id_id2314.i.i.31, %t_end17418.i.i ]
  %component_top_id_id2314.i.i.32 = phi i64 [ 8646075408652802908, %ifend17494.i.i ], [ %component_top_id_id2314.i.i.31, %t_end17418.i.i ]
  %ld17537.i.i = load i8, ptr inttoptr (i64 1415659456721 to ptr), align 1
  store i8 %ld17537.i.i, ptr inttoptr (i64 1415659456751 to ptr), align 1
  store i8 %ld17537.i.i, ptr inttoptr (i64 1415659456752 to ptr), align 16
  %ld17558.i.i = load i8, ptr inttoptr (i64 1415659456751 to ptr), align 1
  %z17559.i.i = zext i8 %ld17558.i.i to i32
  %ld17562.i.i = load i24, ptr inttoptr (i64 1415659454760 to ptr), align 8
  %z17563.i.i = zext i24 %ld17562.i.i to i32
  %shl17566.i.i = shl nuw i32 %z17563.i.i, 8
  %op17570.i.i = or disjoint i32 %shl17566.i.i, %z17559.i.i
  store i32 %op17570.i.i, ptr inttoptr (i64 1415659456753 to ptr), align 1
  store i32 %op17570.i.i, ptr inttoptr (i64 1415659456757 to ptr), align 1
  %ld17589.i.i = load i8, ptr inttoptr (i64 1415659456751 to ptr), align 1
  %892 = lshr i8 %ld17589.i.i, 7
  store i8 %892, ptr inttoptr (i64 1415659456761 to ptr), align 1
  store i8 %892, ptr inttoptr (i64 1415659456762 to ptr), align 2
  %ld17613.i.i = load i8, ptr inttoptr (i64 1415659456761 to ptr), align 1
  %893 = and i8 %ld17613.i.i, 1
  %cmp17619.i.i = icmp eq i8 %893, 0
  br i1 %cmp17619.i.i, label %t_then17622.i.i, label %t_else17623.i.i

t_then17622.i.i:                                  ; preds = %ifend17535.i.i
  %ld17626.i.i = load i8, ptr inttoptr (i64 1415659456751 to ptr), align 1
  %894 = zext i8 %ld17626.i.i to i32
  br label %t_end17624.i.i

t_else17623.i.i:                                  ; preds = %ifend17535.i.i
  %ld17630.i.i = load i32, ptr inttoptr (i64 1415659456753 to ptr), align 1
  br label %t_end17624.i.i

t_end17624.i.i:                                   ; preds = %t_else17623.i.i, %t_then17622.i.i
  %cnd17635.i.i = phi i32 [ %894, %t_then17622.i.i ], [ %ld17630.i.i, %t_else17623.i.i ]
  store i32 %cnd17635.i.i, ptr inttoptr (i64 1415659456763 to ptr), align 1
  store i32 %cnd17635.i.i, ptr inttoptr (i64 1415659456767 to ptr), align 1
  %ld17653.i.i = load i8, ptr inttoptr (i64 1415659455180 to ptr), align 4
  %895 = and i8 %ld17653.i.i, 1
  %cmp17656.i.i.not = icmp eq i8 %895, 0
  br i1 %cmp17656.i.i.not, label %ifend17741.i.i, label %then17659.i.i

then17659.i.i:                                    ; preds = %t_end17624.i.i
  %ld17662.i.i = load i32, ptr inttoptr (i64 1415659456763 to ptr), align 1
  %cmp17670.i.i.not = icmp eq i64 %component_id_id2314.i.i.32, 0
  %cmp17683.i.i.not = icmp eq i32 %vid2314.i.i.32, %ld17662.i.i
  %or.cond7146 = select i1 %cmp17670.i.i.not, i1 true, i1 %cmp17683.i.i.not
  br i1 %or.cond7146, label %ifend17700.i.i, label %then17689.i.i

then17689.i.i:                                    ; preds = %then17659.i.i
  %z17679.i.i = zext i32 %ld17662.i.i to i64
  %z17676.i.i = zext i32 %vid2314.i.i.32 to i64
  store i64 %component_id_id2314.i.i.32, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 128, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.32, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 8646075408652802908, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z17676.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z17679.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend17700.i.i

ifend17700.i.i:                                   ; preds = %then17659.i.i, %then17689.i.i
  %op17709.i.i6968 = or i32 %ld17662.i.i, %vid2314.i.i.32
  store i32 %ld17662.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld17662.i.i, ptr inttoptr (i64 1415659456963 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456962 to ptr), align 2
  br label %ifend17741.i.i

ifend17741.i.i:                                   ; preds = %t_end17624.i.i, %ifend17700.i.i
  %vid2314.i.i.33 = phi i32 [ %op17709.i.i6968, %ifend17700.i.i ], [ %vid2314.i.i.32, %t_end17624.i.i ]
  %component_id_id2314.i.i.33 = phi i64 [ 128, %ifend17700.i.i ], [ %component_id_id2314.i.i.32, %t_end17624.i.i ]
  %component_top_id_id2314.i.i.33 = phi i64 [ 8646075408652802908, %ifend17700.i.i ], [ %component_top_id_id2314.i.i.32, %t_end17624.i.i ]
  %ld17743.i.i = load i32, ptr inttoptr (i64 1415659456721 to ptr), align 1
  %t17750.i.i = trunc i32 %ld17743.i.i to i16
  store i16 %t17750.i.i, ptr inttoptr (i64 1415659456771 to ptr), align 1
  store i16 %t17750.i.i, ptr inttoptr (i64 1415659456773 to ptr), align 1
  %ld17766.i.i = load i8, ptr inttoptr (i64 1415659455170 to ptr), align 2
  %896 = and i8 %ld17766.i.i, 1
  %cmp17769.i.i.not = icmp eq i8 %896, 0
  br i1 %cmp17769.i.i.not, label %ifend17854.i.i, label %then17772.i.i

then17772.i.i:                                    ; preds = %ifend17741.i.i
  %ld17775.i.i = load i16, ptr inttoptr (i64 1415659456771 to ptr), align 1
  %cmp17783.i.i.not = icmp eq i64 %component_id_id2314.i.i.33, 0
  br i1 %cmp17783.i.i.not, label %ifend17813.i.i, label %rhs17786.i.i

rhs17786.i.i:                                     ; preds = %then17772.i.i
  %z17789.i.i = zext i32 %vid2314.i.i.33 to i64
  %z17792.i.i = zext i16 %ld17775.i.i to i64
  %cmp17796.i.i.not = icmp eq i64 %z17789.i.i, %z17792.i.i
  br i1 %cmp17796.i.i.not, label %ifend17813.i.i, label %then17802.i.i

then17802.i.i:                                    ; preds = %rhs17786.i.i
  store i64 %component_id_id2314.i.i.33, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 135, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.33, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 8646075408652802908, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z17789.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z17792.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend17813.i.i

ifend17813.i.i:                                   ; preds = %rhs17786.i.i, %then17772.i.i, %then17802.i.i
  %897 = zext i16 %ld17775.i.i to i32
  %t17826.i.i = or i32 %vid2314.i.i.33, %897
  store i32 %897, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %897, ptr inttoptr (i64 1415659456928 to ptr), align 32
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456927 to ptr), align 1
  br label %ifend17854.i.i

ifend17854.i.i:                                   ; preds = %ifend17741.i.i, %ifend17813.i.i
  %vid2314.i.i.34 = phi i32 [ %t17826.i.i, %ifend17813.i.i ], [ %vid2314.i.i.33, %ifend17741.i.i ]
  %component_id_id2314.i.i.34 = phi i64 [ 135, %ifend17813.i.i ], [ %component_id_id2314.i.i.33, %ifend17741.i.i ]
  %component_top_id_id2314.i.i.34 = phi i64 [ 8646075408652802908, %ifend17813.i.i ], [ %component_top_id_id2314.i.i.33, %ifend17741.i.i ]
  %ld17856.i.i = load i32, ptr inttoptr (i64 1415659456721 to ptr), align 1
  %t17863.i.i = trunc i32 %ld17856.i.i to i8
  store i8 %t17863.i.i, ptr inttoptr (i64 1415659456775 to ptr), align 1
  store i8 %t17863.i.i, ptr inttoptr (i64 1415659456776 to ptr), align 8
  %ld17879.i.i = load i8, ptr inttoptr (i64 1415659455172 to ptr), align 4
  %898 = and i8 %ld17879.i.i, 1
  %cmp17882.i.i.not = icmp eq i8 %898, 0
  br i1 %cmp17882.i.i.not, label %ifend17967.i.i, label %then17885.i.i

then17885.i.i:                                    ; preds = %ifend17854.i.i
  %ld17888.i.i = load i8, ptr inttoptr (i64 1415659456775 to ptr), align 1
  %cmp17896.i.i.not = icmp eq i64 %component_id_id2314.i.i.34, 0
  br i1 %cmp17896.i.i.not, label %ifend17926.i.i, label %rhs17899.i.i

rhs17899.i.i:                                     ; preds = %then17885.i.i
  %z17902.i.i = zext i32 %vid2314.i.i.34 to i64
  %z17905.i.i = zext i8 %ld17888.i.i to i64
  %cmp17909.i.i.not = icmp eq i64 %z17902.i.i, %z17905.i.i
  br i1 %cmp17909.i.i.not, label %ifend17926.i.i, label %then17915.i.i

then17915.i.i:                                    ; preds = %rhs17899.i.i
  store i64 %component_id_id2314.i.i.34, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 132, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.34, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 8646075408652802908, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z17902.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z17905.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend17926.i.i

ifend17926.i.i:                                   ; preds = %rhs17899.i.i, %then17885.i.i, %then17915.i.i
  %899 = zext i8 %ld17888.i.i to i32
  %t17939.i.i = or i32 %vid2314.i.i.34, %899
  store i32 %899, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %899, ptr inttoptr (i64 1415659456938 to ptr), align 2
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456937 to ptr), align 1
  br label %ifend17967.i.i

ifend17967.i.i:                                   ; preds = %ifend17854.i.i, %ifend17926.i.i
  %vid2314.i.i.35 = phi i32 [ %t17939.i.i, %ifend17926.i.i ], [ %vid2314.i.i.34, %ifend17854.i.i ]
  %component_id_id2314.i.i.35 = phi i64 [ 132, %ifend17926.i.i ], [ %component_id_id2314.i.i.34, %ifend17854.i.i ]
  %component_top_id_id2314.i.i.35 = phi i64 [ 8646075408652802908, %ifend17926.i.i ], [ %component_top_id_id2314.i.i.34, %ifend17854.i.i ]
  %ld17969.i.i = load i8, ptr inttoptr (i64 1415659455174 to ptr), align 2
  %900 = and i8 %ld17969.i.i, 1
  %cmp17972.i.i.not = icmp eq i8 %900, 0
  br i1 %cmp17972.i.i.not, label %mode_refresh.exit.i, label %then17975.i.i

then17975.i.i:                                    ; preds = %ifend17967.i.i
  %ld17978.i.i = load i32, ptr inttoptr (i64 1415659456721 to ptr), align 1
  %cmp17986.i.i.not = icmp eq i64 %component_id_id2314.i.i.35, 0
  %cmp17999.i.i.not = icmp eq i32 %vid2314.i.i.35, %ld17978.i.i
  %or.cond7147 = select i1 %cmp17986.i.i.not, i1 true, i1 %cmp17999.i.i.not
  br i1 %or.cond7147, label %ifend18016.i.i, label %then18005.i.i

then18005.i.i:                                    ; preds = %then17975.i.i
  %z17995.i.i = zext i32 %ld17978.i.i to i64
  %z17992.i.i = zext i32 %vid2314.i.i.35 to i64
  store i64 %component_id_id2314.i.i.35, ptr inttoptr (i64 1415603814440 to ptr), align 8
  store i64 131, ptr inttoptr (i64 1415603814448 to ptr), align 16
  store i64 0, ptr inttoptr (i64 1415603814456 to ptr), align 8
  store i64 0, ptr inttoptr (i64 1415603814464 to ptr), align 64
  store i64 %component_top_id_id2314.i.i.35, ptr inttoptr (i64 1415603814472 to ptr), align 8
  store i64 8646075408652802908, ptr inttoptr (i64 1415603814480 to ptr), align 16
  store i64 61, ptr inttoptr (i64 1415603814504 to ptr), align 8
  store i64 %z17992.i.i, ptr inttoptr (i64 1415603814488 to ptr), align 8
  store i64 %z17995.i.i, ptr inttoptr (i64 1415603814496 to ptr), align 32
  br label %ifend18016.i.i

ifend18016.i.i:                                   ; preds = %then17975.i.i, %then18005.i.i
  store i32 %ld17978.i.i, ptr inttoptr (i64 1415659456778 to ptr), align 2
  store i32 %ld17978.i.i, ptr inttoptr (i64 1415659456948 to ptr), align 4
  store i8 1, ptr inttoptr (i64 1415659456777 to ptr), align 1
  store i8 1, ptr inttoptr (i64 1415659456947 to ptr), align 1
  br label %mode_refresh.exit.i

mode_refresh.exit.i:                              ; preds = %ifend17967.i.i, %ifend18016.i.i
  call void @llvm.lifetime.start.p0(ptr nonnull %ft.i1194)
  call void @GetSystemTimePreciseAsFileTime(ptr nonnull %ft.i1194)
  %ld.i1195 = load i64, ptr %ft.i1194, align 8
  %901 = mul i64 %ld.i1195, 100
  call void @llvm.lifetime.end.p0(ptr nonnull %ft.i1194)
  %q.i1225.pn.in.reass.reass.reass = add i64 %901, %invariant.op
  %q.i1225.pn = udiv i64 %q.i1225.pn.in.reass.reass.reass, 1000000
  %q6.i1229.pn.in = mul i64 %q.i1225.pn, %speed.i.1
  %q6.i1229.pn = udiv i64 %q6.i1229.pn.in, 1000000
  %run_target_cycle.i.0 = add i64 %q6.i1229.pn, %orig_start_cycle.i.1
  %cmp6985.i = icmp sgt i64 %g.cycle.2.lcssa, %run_target_cycle.i.0
  br i1 %cmp6985.i, label %rhs6988.i, label %loop.i319.loopexit

rhs6988.i:                                        ; preds = %rhs6988.i.preheader, %mode_refresh.exit.i
  %ld2.i.i337 = load i64, ptr inttoptr (i64 1415603748872 to ptr), align 8
  %cmp6991.i = icmp eq i64 %ld2.i.i337, %ld2.i95.lcssa
  br i1 %cmp6991.i, label %body6981.i, label %loop.i319.loopexit

mode_run.exit:                                    ; preds = %loop.i319.loopexit, %loop.i319.preheader, %next9.i, %rhs.i1185, %case
  %g.time_component_last.3 = phi i64 [ %g.time_component_last.0.ph, %next9.i ], [ %g.time_component_last.0.ph, %case ], [ %g.time_component_last.0.ph, %rhs.i1185 ], [ %g.time_component_last.0.ph, %loop.i319.preheader ], [ %g.time_component_last.2.lcssa, %loop.i319.loopexit ]
  %g.cycle.4 = phi i64 [ %g.cycle.0.ph, %next9.i ], [ %g.cycle.0.ph, %case ], [ %g.cycle.0.ph, %rhs.i1185 ], [ %g.cycle.0.ph, %loop.i319.preheader ], [ %g.cycle.2.lcssa, %loop.i319.loopexit ]
  store i64 0, ptr inttoptr (i64 1415603814512 to ptr), align 16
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
declare i64 @llvm.umax.i64(i64, i64) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshr.i32(i32, i32, i32) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.bswap.i16(i16) #2

attributes #0 = { nobuiltin }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nounwind }

!0 = distinct !{!0, !1, !2}
!1 = !{!"llvm.loop.isvectorized", i32 1}
!2 = !{!"llvm.loop.unroll.runtime.disable"}
!3 = !{!"tc.hotcycle"}
