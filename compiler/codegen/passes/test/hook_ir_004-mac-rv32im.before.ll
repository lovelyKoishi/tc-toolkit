; ModuleID = 'simplex'
source_filename = "simplex"
target datalayout = "e-m:o-i64:64-i128:128-n32:64-S128"
target triple = "arm64-apple-macos"

@last_command_id = internal unnamed_addr global i64 0

; Function Attrs: nobuiltin
define void @tc_main() local_unnamed_addr #0 {
entry:
  %g.init12 = load i64, ptr @last_command_id, align 8
  br label %loop

loop.loopexit:                                    ; preds = %vector.body
  br label %loop, !llvm.loop !0

loop:                                             ; preds = %loop.loopexit, %entry
  %g.last_command_id.0 = phi i64 [ %g.init12, %entry ], [ %ld2.i95.lcssa, %loop.loopexit ]
  store i16 0, ptr inttoptr (i64 4476731392 to ptr), align 32768
  store i64 -1, ptr inttoptr (i64 4476665856 to ptr), align 32768
  store i64 0, ptr inttoptr (i64 4476665896 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665904 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4476665872 to ptr), align 16
  br label %vector.body3310

vector.body3310:                                  ; preds = %vector.body3310, %loop
  %index3311 = phi i64 [ 0, %loop ], [ %index.next3312, %vector.body3310 ]
  %0 = shl i64 %index3311, 3
  %1 = add nuw nsw i64 %0, 4480958512
  %2 = add nuw nsw i64 %0, 4480958520
  %3 = add nuw nsw i64 %0, 4480958528
  %4 = add nuw nsw i64 %0, 4480958536
  %5 = inttoptr i64 %1 to ptr
  %6 = inttoptr i64 %2 to ptr
  %7 = inttoptr i64 %3 to ptr
  %8 = inttoptr i64 %4 to ptr
  store i64 0, ptr %5, align 16
  store i64 0, ptr %6, align 8
  store i64 0, ptr %7, align 32
  store i64 0, ptr %8, align 8
  %index.next3312 = add nuw i64 %index3311, 4
  %9 = icmp eq i64 %index.next3312, 1020
  br i1 %9, label %body.i257, label %vector.body3310, !llvm.loop !3

body.i257:                                        ; preds = %vector.body3310
  store i64 0, ptr inttoptr (i64 4480966672 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4480966680 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4480966688 to ptr), align 32
  store i8 0, ptr inttoptr (i64 4480966696 to ptr), align 8
  store i8 0, ptr inttoptr (i64 4480966697 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4480966698 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4480966699 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4480966700 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4480966701 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4480966702 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4480966703 to ptr), align 1
  br label %vector.body3304

vector.body3304:                                  ; preds = %vector.body3304, %body.i257
  %index3305 = phi i64 [ 0, %body.i257 ], [ %index.next3306, %vector.body3304 ]
  %10 = shl i64 %index3305, 3
  %11 = add nuw nsw i64 %10, 4480970800
  %12 = add nuw nsw i64 %10, 4480970808
  %13 = add nuw nsw i64 %10, 4480970816
  %14 = add nuw nsw i64 %10, 4480970824
  %15 = inttoptr i64 %11 to ptr
  %16 = inttoptr i64 %12 to ptr
  %17 = inttoptr i64 %13 to ptr
  %18 = inttoptr i64 %14 to ptr
  store i64 0, ptr %15, align 16
  store i64 0, ptr %16, align 8
  store i64 0, ptr %17, align 32
  store i64 0, ptr %18, align 8
  %index.next3306 = add nuw i64 %index3305, 4
  %19 = icmp eq i64 %index.next3306, 1020
  br i1 %19, label %body.i223, label %vector.body3304, !llvm.loop !4

body.i223:                                        ; preds = %vector.body3304
  store i64 0, ptr inttoptr (i64 4480978960 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4480978968 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4480978976 to ptr), align 32
  store i8 0, ptr inttoptr (i64 4480978984 to ptr), align 8
  store i8 0, ptr inttoptr (i64 4480978985 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4480978986 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4480978987 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4480978988 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4480978989 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4480978990 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4480978991 to ptr), align 1
  br label %vector.body3298

vector.body3298:                                  ; preds = %vector.body3298, %body.i223
  %index3299 = phi i64 [ 0, %body.i223 ], [ %index.next3300, %vector.body3298 ]
  %20 = shl i64 %index3299, 3
  %21 = add nuw nsw i64 %20, 4586356736
  %22 = add nuw nsw i64 %20, 4586356744
  %23 = add nuw nsw i64 %20, 4586356752
  %24 = add nuw nsw i64 %20, 4586356760
  %25 = inttoptr i64 %21 to ptr
  %26 = inttoptr i64 %22 to ptr
  %27 = inttoptr i64 %23 to ptr
  %28 = inttoptr i64 %24 to ptr
  store i64 0, ptr %25, align 32
  store i64 0, ptr %26, align 8
  store i64 0, ptr %27, align 16
  store i64 0, ptr %28, align 8
  %index.next3300 = add nuw i64 %index3299, 4
  %29 = icmp eq i64 %index.next3300, 284
  br i1 %29, label %body.i189, label %vector.body3298, !llvm.loop !5

body.i189:                                        ; preds = %vector.body3298
  store i64 0, ptr inttoptr (i64 4586359008 to ptr), align 32
  store i64 0, ptr inttoptr (i64 4586359016 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4586359024 to ptr), align 16
  store i8 0, ptr inttoptr (i64 4586359032 to ptr), align 8
  store i8 0, ptr inttoptr (i64 4586359033 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586359034 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4586359035 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586359036 to ptr), align 4
  br label %body.i332

body.i332:                                        ; preds = %body.i189, %body.i332
  %length_left.i297.03227 = phi i64 [ 536875008, %body.i189 ], [ %op.i334, %body.i332 ]
  %i.i296.03226 = phi i64 [ 0, %body.i189 ], [ %op12.i346, %body.i332 ]
  %op.i334 = add nsw i64 %length_left.i297.03227, -8
  %pa.i337 = add nuw nsw i64 %i.i296.03226, 12884901888
  %p.i338 = inttoptr i64 %pa.i337 to ptr
  %ld5.i339 = load i64, ptr %p.i338, align 8
  %pa8.i342 = add nuw nsw i64 %i.i296.03226, 5190795264
  %p9.i343 = inttoptr i64 %pa8.i342 to ptr
  store i64 %ld5.i339, ptr %p9.i343, align 8
  %op12.i346 = add nuw nsw i64 %i.i296.03226, 8
  %cmp.i304 = icmp samesign ugt i64 %length_left.i297.03227, 15
  br i1 %cmp.i304, label %body.i332, label %vector.body3292

vector.body3292:                                  ; preds = %body.i332, %vector.body3292
  %index3293 = phi i64 [ %index.next3294, %vector.body3292 ], [ 0, %body.i332 ]
  %30 = shl i64 %index3293, 3
  %31 = add nuw nsw i64 %30, 5055873024
  %32 = add nuw nsw i64 %30, 5055873032
  %33 = add nuw nsw i64 %30, 5055873040
  %34 = add nuw nsw i64 %30, 5055873048
  %35 = inttoptr i64 %31 to ptr
  %36 = inttoptr i64 %32 to ptr
  %37 = inttoptr i64 %33 to ptr
  %38 = inttoptr i64 %34 to ptr
  store i64 0, ptr %35, align 32
  store i64 0, ptr %36, align 8
  store i64 0, ptr %37, align 16
  store i64 0, ptr %38, align 8
  %index.next3294 = add nuw i64 %index3293, 4
  %39 = icmp eq i64 %index.next3294, 540
  br i1 %39, label %body.i159, label %vector.body3292, !llvm.loop !6

body.i159:                                        ; preds = %vector.body3292
  store i64 0, ptr inttoptr (i64 5055877344 to ptr), align 32
  store i64 0, ptr inttoptr (i64 5055877352 to ptr), align 8
  store i64 0, ptr inttoptr (i64 5055877360 to ptr), align 16
  store i8 0, ptr inttoptr (i64 5055877368 to ptr), align 8
  store i8 0, ptr inttoptr (i64 5055877369 to ptr), align 1
  store i8 0, ptr inttoptr (i64 5055877370 to ptr), align 2
  store i8 0, ptr inttoptr (i64 5055877371 to ptr), align 1
  store i8 0, ptr inttoptr (i64 5055877372 to ptr), align 4
  store i8 0, ptr inttoptr (i64 5055877373 to ptr), align 1
  store i8 0, ptr inttoptr (i64 5055877374 to ptr), align 2
  store i8 0, ptr inttoptr (i64 5055877375 to ptr), align 1
  br label %body.i283

body.i283:                                        ; preds = %body.i159, %body.i283
  %length_left.i269.03236 = phi i64 [ %op.i285, %body.i283 ], [ 4352, %body.i159 ]
  %i.i268.03235 = phi i64 [ %op12.i, %body.i283 ], [ 0, %body.i159 ]
  %op.i285 = add nsw i64 %length_left.i269.03236, -8
  %pa.i288 = add nuw nsw i64 %i.i268.03235, 5134073856
  %p.i289 = inttoptr i64 %pa.i288 to ptr
  %ld5.i290 = load i64, ptr %p.i289, align 8
  %pa8.i = add nuw nsw i64 %i.i268.03235, 5055873024
  %p9.i = inttoptr i64 %pa8.i to ptr
  store i64 %ld5.i290, ptr %p9.i, align 8
  %op12.i = add nuw nsw i64 %i.i268.03235, 8
  %cmp.i275 = icmp samesign ugt i64 %length_left.i269.03236, 15
  br i1 %cmp.i275, label %body.i283, label %memory_copy.exit

memory_copy.exit:                                 ; preds = %body.i283
  store i64 16777200, ptr inttoptr (i64 4586358773 to ptr), align 1
  store i64 16777200, ptr inttoptr (i64 4586358885 to ptr), align 1
  br label %loop16.outer

loop16.outer:                                     ; preds = %mode_run.exit, %memory_copy.exit
  %g.time_component_last.0.ph = phi i64 [ %g.time_component_last.3, %mode_run.exit ], [ 0, %memory_copy.exit ]
  %g.last_command_id.1.ph = phi i64 [ %ld2.i95.lcssa, %mode_run.exit ], [ %g.last_command_id.0, %memory_copy.exit ]
  %g.cycle.0.ph = phi i64 [ %g.cycle.4, %mode_run.exit ], [ -1, %memory_copy.exit ]
  br label %loop16

loop16:                                           ; preds = %loop16.outer, %ifend
  %g.last_command_id.1 = phi i64 [ %ld2.i95.lcssa, %ifend ], [ %g.last_command_id.1.ph, %loop16.outer ]
  store i8 0, ptr inttoptr (i64 4586356992 to ptr), align 256
  store i8 0, ptr inttoptr (i64 4586356993 to ptr), align 1
  store i8 19, ptr inttoptr (i64 4586356994 to ptr), align 2
  store i8 19, ptr inttoptr (i64 4586356995 to ptr), align 1
  store i24 1048575, ptr inttoptr (i64 4586356996 to ptr), align 4
  store i24 1048575, ptr inttoptr (i64 4586357000 to ptr), align 8
  store i8 3, ptr inttoptr (i64 4586357004 to ptr), align 4
  store i8 3, ptr inttoptr (i64 4586357005 to ptr), align 1
  store i16 4095, ptr inttoptr (i64 4586357006 to ptr), align 2
  store i16 4095, ptr inttoptr (i64 4586357008 to ptr), align 16
  store i8 0, ptr inttoptr (i64 4586357010 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4586357011 to ptr), align 1
  store i8 103, ptr inttoptr (i64 4586357012 to ptr), align 4
  store i8 103, ptr inttoptr (i64 4586357013 to ptr), align 1
  store i8 99, ptr inttoptr (i64 4586357014 to ptr), align 2
  store i8 99, ptr inttoptr (i64 4586357015 to ptr), align 1
  store i8 35, ptr inttoptr (i64 4586357016 to ptr), align 8
  store i8 35, ptr inttoptr (i64 4586357017 to ptr), align 1
  store i16 0, ptr inttoptr (i64 4586357018 to ptr), align 2
  store i16 0, ptr inttoptr (i64 4586357020 to ptr), align 4
  store i8 23, ptr inttoptr (i64 4586357022 to ptr), align 2
  store i8 23, ptr inttoptr (i64 4586357023 to ptr), align 1
  store i8 55, ptr inttoptr (i64 4586357024 to ptr), align 32
  store i8 55, ptr inttoptr (i64 4586357025 to ptr), align 1
  store i8 111, ptr inttoptr (i64 4586357026 to ptr), align 2
  store i8 111, ptr inttoptr (i64 4586357027 to ptr), align 1
  store i32 -1, ptr inttoptr (i64 4586357028 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 4586357032 to ptr), align 8
  store i32 -1, ptr inttoptr (i64 4586357036 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 4586357040 to ptr), align 16
  store i32 -1, ptr inttoptr (i64 4586357044 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 4586357048 to ptr), align 8
  store i8 1, ptr inttoptr (i64 4586357052 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586357053 to ptr), align 1
  store i8 51, ptr inttoptr (i64 4586357054 to ptr), align 2
  store i8 51, ptr inttoptr (i64 4586357055 to ptr), align 1
  store i16 -1, ptr inttoptr (i64 4586357056 to ptr), align 64
  store i16 -1, ptr inttoptr (i64 4586357058 to ptr), align 2
  store i24 -1, ptr inttoptr (i64 4586357060 to ptr), align 4
  store i24 -1, ptr inttoptr (i64 4586357064 to ptr), align 8
  store i8 3, ptr inttoptr (i64 4586357068 to ptr), align 4
  store i8 3, ptr inttoptr (i64 4586357069 to ptr), align 1
  store i8 35, ptr inttoptr (i64 4586357070 to ptr), align 2
  store i8 35, ptr inttoptr (i64 4586357071 to ptr), align 1
  store i32 -65536, ptr inttoptr (i64 4586357072 to ptr), align 16
  store i32 -65536, ptr inttoptr (i64 4586357076 to ptr), align 4
  store i8 3, ptr inttoptr (i64 4586357080 to ptr), align 8
  store i8 3, ptr inttoptr (i64 4586357081 to ptr), align 1
  store i32 12, ptr inttoptr (i64 4586357082 to ptr), align 2
  store i32 12, ptr inttoptr (i64 4586357086 to ptr), align 2
  store i32 8, ptr inttoptr (i64 4586357090 to ptr), align 2
  store i32 8, ptr inttoptr (i64 4586357094 to ptr), align 2
  store i32 -131072, ptr inttoptr (i64 4586357098 to ptr), align 2
  store i32 -131072, ptr inttoptr (i64 4586357102 to ptr), align 2
  %ld.i358 = load i32, ptr inttoptr (i64 4586357082 to ptr), align 2
  %ld56.i = load i32, ptr inttoptr (i64 4586357098 to ptr), align 2
  %op.i3612888 = or i32 %ld56.i, %ld.i358
  store i32 %op.i3612888, ptr inttoptr (i64 4586357106 to ptr), align 2
  store i32 %op.i3612888, ptr inttoptr (i64 4586357110 to ptr), align 2
  %ld78.i = load i32, ptr inttoptr (i64 4586357090 to ptr), align 2
  %ld82.i = load i32, ptr inttoptr (i64 4586357098 to ptr), align 2
  %op87.i2889 = or i32 %ld82.i, %ld78.i
  store i32 %op87.i2889, ptr inttoptr (i64 4586357114 to ptr), align 2
  store i32 %op87.i2889, ptr inttoptr (i64 4586357118 to ptr), align 2
  store i64 %g.time_component_last.0.ph, ptr inttoptr (i64 4586357122 to ptr), align 2
  store i64 %g.time_component_last.0.ph, ptr inttoptr (i64 4586357130 to ptr), align 2
  %ld111.i = load i64, ptr inttoptr (i64 4586357122 to ptr), align 2
  %t114.i = trunc i64 %ld111.i to i32
  store i32 %t114.i, ptr inttoptr (i64 4586357138 to ptr), align 2
  store i32 %t114.i, ptr inttoptr (i64 4586357142 to ptr), align 2
  %ld130.i = load i64, ptr inttoptr (i64 4586357122 to ptr), align 2
  %shr.i = lshr i64 %ld130.i, 32
  %t135.i = trunc nuw i64 %shr.i to i32
  store i32 %t135.i, ptr inttoptr (i64 4586357146 to ptr), align 2
  store i32 %t135.i, ptr inttoptr (i64 4586357150 to ptr), align 2
  store i8 55, ptr inttoptr (i64 4586357154 to ptr), align 2
  store i8 55, ptr inttoptr (i64 4586357155 to ptr), align 1
  store i8 23, ptr inttoptr (i64 4586357156 to ptr), align 4
  store i8 23, ptr inttoptr (i64 4586357157 to ptr), align 1
  store i32 -2, ptr inttoptr (i64 4586357158 to ptr), align 2
  store i32 -2, ptr inttoptr (i64 4586357162 to ptr), align 2
  store i32 4, ptr inttoptr (i64 4586357166 to ptr), align 2
  store i32 4, ptr inttoptr (i64 4586357170 to ptr), align 2
  store i8 111, ptr inttoptr (i64 4586357174 to ptr), align 2
  store i8 111, ptr inttoptr (i64 4586357175 to ptr), align 1
  store i8 103, ptr inttoptr (i64 4586357176 to ptr), align 8
  store i8 103, ptr inttoptr (i64 4586357177 to ptr), align 1
  store i8 99, ptr inttoptr (i64 4586357178 to ptr), align 2
  store i8 99, ptr inttoptr (i64 4586357179 to ptr), align 1
  store i8 51, ptr inttoptr (i64 4586357180 to ptr), align 4
  store i8 51, ptr inttoptr (i64 4586357181 to ptr), align 1
  store i8 19, ptr inttoptr (i64 4586357182 to ptr), align 2
  store i8 19, ptr inttoptr (i64 4586357183 to ptr), align 1
  store i32 4, ptr inttoptr (i64 4586357184 to ptr), align 64
  store i32 4, ptr inttoptr (i64 4586357188 to ptr), align 4
  %ld171.i = load i32, ptr inttoptr (i64 4586359001 to ptr), align 1
  store i32 %ld171.i, ptr inttoptr (i64 4586357192 to ptr), align 8
  store i32 %ld171.i, ptr inttoptr (i64 4586357196 to ptr), align 4
  %ld191.i = load i32, ptr inttoptr (i64 4586357192 to ptr), align 8
  store i32 %ld191.i, ptr inttoptr (i64 4586357200 to ptr), align 16
  store i32 %ld191.i, ptr inttoptr (i64 4586357204 to ptr), align 4
  %ld211.i = load i32, ptr inttoptr (i64 4586357192 to ptr), align 8
  store i32 %ld211.i, ptr inttoptr (i64 4586357208 to ptr), align 8
  store i32 %ld211.i, ptr inttoptr (i64 4586357212 to ptr), align 4
  %ld231.i = load i32, ptr inttoptr (i64 4586357208 to ptr), align 8
  %ld237.i = load i32, ptr inttoptr (i64 4586357166 to ptr), align 2
  %add.narrowed = add i32 %ld237.i, %ld231.i
  %add.narrowed.overflow = icmp ult i32 %add.narrowed, %ld231.i
  store i32 %add.narrowed, ptr inttoptr (i64 4586357216 to ptr), align 32
  store i32 %add.narrowed, ptr inttoptr (i64 4586357220 to ptr), align 4
  %t280.i = zext i1 %add.narrowed.overflow to i8
  store i8 %t280.i, ptr inttoptr (i64 4586359011 to ptr), align 1
  %ld282.i = load i32, ptr inttoptr (i64 4586357192 to ptr), align 8
  store i32 %ld282.i, ptr inttoptr (i64 4586357224 to ptr), align 8
  store i32 %ld282.i, ptr inttoptr (i64 4586357228 to ptr), align 4
  %ld302.i = load i32, ptr inttoptr (i64 4586357184 to ptr), align 64
  %ld308.i = load i32, ptr inttoptr (i64 4586357192 to ptr), align 8
  %add.narrowed2890 = add i32 %ld308.i, %ld302.i
  %add.narrowed.overflow2891 = icmp ult i32 %add.narrowed2890, %ld302.i
  store i32 %add.narrowed2890, ptr inttoptr (i64 4586357232 to ptr), align 16
  store i32 %add.narrowed2890, ptr inttoptr (i64 4586357236 to ptr), align 4
  %t351.i = zext i1 %add.narrowed.overflow2891 to i8
  store i8 %t351.i, ptr inttoptr (i64 4586359005 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357240 to ptr), align 8
  store i8 1, ptr inttoptr (i64 4586357241 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357242 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586357243 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4586357245 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357244 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4586357249 to ptr), align 1
  %ld371.i = load i8, ptr inttoptr (i64 4586357242 to ptr), align 2
  %40 = and i8 %ld371.i, 1
  %cmp.i363.not = icmp eq i8 %40, 0
  br i1 %cmp.i363.not, label %ifend448.i, label %ifend.i

ifend.i:                                          ; preds = %loop16
  %ld375.i = load i32, ptr inttoptr (i64 4586358719 to ptr), align 1
  store i32 %ld375.i, ptr inttoptr (i64 4586357245 to ptr), align 1
  store i32 %ld375.i, ptr inttoptr (i64 4586357250 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586357244 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586357249 to ptr), align 1
  br label %ifend448.i

ifend448.i:                                       ; preds = %loop16, %ifend.i
  %ld450.i = load i32, ptr inttoptr (i64 4586357245 to ptr), align 1
  store i32 %ld450.i, ptr inttoptr (i64 4586357254 to ptr), align 2
  store i32 %ld450.i, ptr inttoptr (i64 4586357258 to ptr), align 2
  %ld470.i = load i32, ptr inttoptr (i64 4586357254 to ptr), align 2
  store i32 %ld470.i, ptr inttoptr (i64 4586357262 to ptr), align 2
  store i32 %ld470.i, ptr inttoptr (i64 4586357266 to ptr), align 2
  %ld490.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %41 = lshr i32 %ld490.i, 20
  %t498.i = trunc nuw nsw i32 %41 to i16
  store i16 %t498.i, ptr inttoptr (i64 4586357270 to ptr), align 2
  store i16 %t498.i, ptr inttoptr (i64 4586357272 to ptr), align 8
  %ld514.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %42 = trunc i32 %ld514.i to i8
  %43 = lshr i8 %42, 7
  store i8 %43, ptr inttoptr (i64 4586357274 to ptr), align 2
  store i8 %43, ptr inttoptr (i64 4586357275 to ptr), align 1
  %ld538.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %44 = lshr i32 %ld538.i, 25
  %45 = trunc nuw nsw i32 %44 to i8
  %t546.i = and i8 %45, 63
  store i8 %t546.i, ptr inttoptr (i64 4586357276 to ptr), align 4
  store i8 %t546.i, ptr inttoptr (i64 4586357277 to ptr), align 1
  %ld562.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %46 = lshr i32 %ld562.i, 8
  %47 = trunc i32 %46 to i8
  %t570.i = and i8 %47, 15
  store i8 %t570.i, ptr inttoptr (i64 4586357278 to ptr), align 2
  store i8 %t570.i, ptr inttoptr (i64 4586357279 to ptr), align 1
  %ld586.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %48 = lshr i32 %ld586.i, 25
  %t594.i = trunc nuw nsw i32 %48 to i8
  store i8 %t594.i, ptr inttoptr (i64 4586357280 to ptr), align 32
  store i8 %t594.i, ptr inttoptr (i64 4586357281 to ptr), align 1
  %ld610.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %49 = lshr i32 %ld610.i, 7
  %50 = trunc i32 %49 to i8
  %t618.i = and i8 %50, 31
  store i8 %t618.i, ptr inttoptr (i64 4586357282 to ptr), align 2
  store i8 %t618.i, ptr inttoptr (i64 4586357283 to ptr), align 1
  %ld634.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %51 = lshr i32 %ld634.i, 12
  %t642.i = trunc nuw nsw i32 %51 to i24
  store i24 %t642.i, ptr inttoptr (i64 4586357284 to ptr), align 4
  store i24 %t642.i, ptr inttoptr (i64 4586357288 to ptr), align 8
  %ld658.i = load i16, ptr inttoptr (i64 4586357018 to ptr), align 2
  %52 = and i16 %ld658.i, 4095
  %m660.i = zext nneg i16 %52 to i32
  %ld662.i = load i24, ptr inttoptr (i64 4586357284 to ptr), align 4
  %m664.i = zext i24 %ld662.i to i32
  %shl.i = shl i32 %m664.i, 12
  %op669.i = or disjoint i32 %shl.i, %m660.i
  store i32 %op669.i, ptr inttoptr (i64 4586357292 to ptr), align 4
  store i32 %op669.i, ptr inttoptr (i64 4586357296 to ptr), align 16
  %ld688.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %53 = lshr i32 %ld688.i, 31
  %t696.i = trunc nuw nsw i32 %53 to i8
  store i8 %t696.i, ptr inttoptr (i64 4586357300 to ptr), align 4
  store i8 %t696.i, ptr inttoptr (i64 4586357301 to ptr), align 1
  %ld712.i = load i8, ptr inttoptr (i64 4586357300 to ptr), align 4
  %54 = and i8 %ld712.i, 1
  %cmp718.i = icmp eq i8 %54, 0
  br i1 %cmp718.i, label %t_end.i, label %t_else.i

t_else.i:                                         ; preds = %ifend448.i
  %ld722.i = load i24, ptr inttoptr (i64 4586356996 to ptr), align 4
  %55 = and i24 %ld722.i, 1048575
  %m724.i = zext nneg i24 %55 to i64
  br label %t_end.i

t_end.i:                                          ; preds = %ifend448.i, %t_else.i
  %cnd.i = phi i64 [ %m724.i, %t_else.i ], [ 0, %ifend448.i ]
  %t727.i = trunc nuw nsw i64 %cnd.i to i24
  store i24 %t727.i, ptr inttoptr (i64 4586357302 to ptr), align 2
  store i24 %t727.i, ptr inttoptr (i64 4586357306 to ptr), align 2
  %ld743.i = load i16, ptr inttoptr (i64 4586357270 to ptr), align 2
  %56 = and i16 %ld743.i, 4095
  %m745.i = zext nneg i16 %56 to i32
  %ld747.i = load i24, ptr inttoptr (i64 4586357302 to ptr), align 2
  %m749.i = zext i24 %ld747.i to i32
  %shl751.i = shl i32 %m749.i, 12
  %op755.i = or disjoint i32 %shl751.i, %m745.i
  store i32 %op755.i, ptr inttoptr (i64 4586357310 to ptr), align 2
  store i32 %op755.i, ptr inttoptr (i64 4586357314 to ptr), align 2
  %ld774.i = load i8, ptr inttoptr (i64 4586357010 to ptr), align 2
  %57 = and i8 %ld774.i, 1
  %ld778.i = load i8, ptr inttoptr (i64 4586357278 to ptr), align 2
  %58 = shl i8 %ld778.i, 1
  %59 = and i8 %58, 30
  %op786.i2892 = or disjoint i8 %59, %57
  %op786.i = zext nneg i8 %op786.i2892 to i32
  %ld789.i = load i8, ptr inttoptr (i64 4586357276 to ptr), align 4
  %60 = and i8 %ld789.i, 63
  %m791.i = zext nneg i8 %60 to i32
  %shl793.i = shl nuw nsw i32 %m791.i, 5
  %op797.i = or disjoint i32 %shl793.i, %op786.i
  %ld800.i = load i8, ptr inttoptr (i64 4586357274 to ptr), align 2
  %61 = and i8 %ld800.i, 1
  %m802.i = zext nneg i8 %61 to i32
  %shl804.i = shl nuw nsw i32 %m802.i, 11
  %op808.i = or disjoint i32 %op797.i, %shl804.i
  %ld811.i = load i24, ptr inttoptr (i64 4586357302 to ptr), align 2
  %m813.i = zext i24 %ld811.i to i32
  %shl815.i = shl i32 %m813.i, 12
  %op819.i = or disjoint i32 %op808.i, %shl815.i
  store i32 %op819.i, ptr inttoptr (i64 4586357318 to ptr), align 2
  store i32 %op819.i, ptr inttoptr (i64 4586357322 to ptr), align 2
  %ld847.i = load i8, ptr inttoptr (i64 4586357282 to ptr), align 2
  %62 = and i8 %ld847.i, 31
  %m849.i = zext nneg i8 %62 to i32
  %ld851.i = load i8, ptr inttoptr (i64 4586357280 to ptr), align 32
  %63 = and i8 %ld851.i, 127
  %m853.i = zext nneg i8 %63 to i32
  %shl855.i = shl nuw nsw i32 %m853.i, 5
  %op859.i = or disjoint i32 %shl855.i, %m849.i
  %ld865.i = load i24, ptr inttoptr (i64 4586357302 to ptr), align 2
  %m867.i = zext i24 %ld865.i to i32
  %shl869.i = shl i32 %m867.i, 12
  %op873.i = or disjoint i32 %op859.i, %shl869.i
  store i32 %op873.i, ptr inttoptr (i64 4586357326 to ptr), align 2
  store i32 %op873.i, ptr inttoptr (i64 4586357330 to ptr), align 2
  %ld892.i = load i8, ptr inttoptr (i64 4586357300 to ptr), align 4
  %64 = and i8 %ld892.i, 1
  %cmp898.i = icmp eq i8 %64, 0
  br i1 %cmp898.i, label %t_end903.i, label %t_else902.i

t_else902.i:                                      ; preds = %t_end.i
  %ld905.i = load i16, ptr inttoptr (i64 4586357006 to ptr), align 2
  %65 = and i16 %ld905.i, 4095
  br label %t_end903.i

t_end903.i:                                       ; preds = %t_end.i, %t_else902.i
  %cnd909.i = phi i16 [ %65, %t_else902.i ], [ 0, %t_end.i ]
  store i16 %cnd909.i, ptr inttoptr (i64 4586357334 to ptr), align 2
  store i16 %cnd909.i, ptr inttoptr (i64 4586357336 to ptr), align 8
  %ld927.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %66 = lshr i32 %ld927.i, 12
  %t935.i = trunc i32 %66 to i8
  store i8 %t935.i, ptr inttoptr (i64 4586357338 to ptr), align 2
  store i8 %t935.i, ptr inttoptr (i64 4586357339 to ptr), align 1
  %ld951.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %67 = lshr i32 %ld951.i, 20
  %68 = trunc i32 %67 to i8
  %t959.i = and i8 %68, 1
  store i8 %t959.i, ptr inttoptr (i64 4586357340 to ptr), align 4
  store i8 %t959.i, ptr inttoptr (i64 4586357341 to ptr), align 1
  %ld975.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %69 = lshr i32 %ld975.i, 21
  %70 = trunc nuw nsw i32 %69 to i16
  %t983.i = and i16 %70, 1023
  store i16 %t983.i, ptr inttoptr (i64 4586357342 to ptr), align 2
  store i16 %t983.i, ptr inttoptr (i64 4586357344 to ptr), align 32
  %ld999.i = load i8, ptr inttoptr (i64 4586356992 to ptr), align 256
  %71 = and i8 %ld999.i, 1
  %ld1003.i = load i16, ptr inttoptr (i64 4586357342 to ptr), align 2
  %72 = shl i16 %ld1003.i, 1
  %73 = and i16 %72, 2046
  %74 = zext nneg i8 %71 to i16
  %op1011.i2893 = or disjoint i16 %73, %74
  %op1011.i = zext nneg i16 %op1011.i2893 to i32
  %ld1014.i = load i8, ptr inttoptr (i64 4586357340 to ptr), align 4
  %75 = and i8 %ld1014.i, 1
  %m1016.i = zext nneg i8 %75 to i32
  %shl1018.i = shl nuw nsw i32 %m1016.i, 11
  %op1022.i = or disjoint i32 %shl1018.i, %op1011.i
  %ld1025.i = load i8, ptr inttoptr (i64 4586357338 to ptr), align 2
  %z1026.i = zext i8 %ld1025.i to i32
  %shl1029.i = shl nuw nsw i32 %z1026.i, 12
  %op1033.i = or disjoint i32 %op1022.i, %shl1029.i
  %ld1039.i = load i16, ptr inttoptr (i64 4586357334 to ptr), align 2
  %m1041.i = zext i16 %ld1039.i to i32
  %shl1043.i = shl i32 %m1041.i, 20
  %op1047.i = or disjoint i32 %op1033.i, %shl1043.i
  store i32 %op1047.i, ptr inttoptr (i64 4586357346 to ptr), align 2
  store i32 %op1047.i, ptr inttoptr (i64 4586357350 to ptr), align 2
  %ld1072.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %76 = trunc i32 %ld1072.i to i8
  %t1079.i = and i8 %76, 127
  store i8 %t1079.i, ptr inttoptr (i64 4586357354 to ptr), align 2
  store i8 %t1079.i, ptr inttoptr (i64 4586357355 to ptr), align 1
  %ld1095.i = load i8, ptr inttoptr (i64 4586356994 to ptr), align 2
  %ld1099.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %77 = xor i8 %ld1099.i, %ld1095.i
  %78 = and i8 %77, 127
  %cmp1104.i = icmp eq i8 %78, 0
  %t1107.i = zext i1 %cmp1104.i to i8
  store i8 %t1107.i, ptr inttoptr (i64 4586357356 to ptr), align 4
  store i8 %t1107.i, ptr inttoptr (i64 4586357357 to ptr), align 1
  %ld1123.i = load i8, ptr inttoptr (i64 4586357004 to ptr), align 4
  %ld1127.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %79 = xor i8 %ld1127.i, %ld1123.i
  %80 = and i8 %79, 127
  %cmp1132.i = icmp eq i8 %80, 0
  %t1135.i = zext i1 %cmp1132.i to i8
  store i8 %t1135.i, ptr inttoptr (i64 4586357358 to ptr), align 2
  store i8 %t1135.i, ptr inttoptr (i64 4586357359 to ptr), align 1
  %ld1151.i = load i8, ptr inttoptr (i64 4586357012 to ptr), align 4
  %ld1155.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %81 = xor i8 %ld1155.i, %ld1151.i
  %82 = and i8 %81, 127
  %cmp1160.i = icmp eq i8 %82, 0
  %t1163.i = zext i1 %cmp1160.i to i8
  store i8 %t1163.i, ptr inttoptr (i64 4586357360 to ptr), align 16
  store i8 %t1163.i, ptr inttoptr (i64 4586357361 to ptr), align 1
  %ld1179.i = load i8, ptr inttoptr (i64 4586357360 to ptr), align 16
  %ld1183.i = load i8, ptr inttoptr (i64 4586357358 to ptr), align 2
  %83 = or i8 %ld1183.i, %ld1179.i
  %ld1191.i = load i8, ptr inttoptr (i64 4586357356 to ptr), align 4
  %op1188.i28942896 = or i8 %83, %ld1191.i
  %op1196.i2895 = and i8 %op1188.i28942896, 1
  store i8 %op1196.i2895, ptr inttoptr (i64 4586357362 to ptr), align 2
  store i8 %op1196.i2895, ptr inttoptr (i64 4586357363 to ptr), align 1
  %ld1215.i = load i8, ptr inttoptr (i64 4586357014 to ptr), align 2
  %ld1219.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %84 = xor i8 %ld1219.i, %ld1215.i
  %85 = and i8 %84, 127
  %cmp1224.i = icmp eq i8 %85, 0
  %t1227.i = zext i1 %cmp1224.i to i8
  store i8 %t1227.i, ptr inttoptr (i64 4586357364 to ptr), align 4
  store i8 %t1227.i, ptr inttoptr (i64 4586357365 to ptr), align 1
  %ld1243.i = load i8, ptr inttoptr (i64 4586357016 to ptr), align 8
  %ld1247.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %86 = xor i8 %ld1247.i, %ld1243.i
  %87 = and i8 %86, 127
  %cmp1252.i = icmp eq i8 %87, 0
  %t1255.i = zext i1 %cmp1252.i to i8
  store i8 %t1255.i, ptr inttoptr (i64 4586357366 to ptr), align 2
  store i8 %t1255.i, ptr inttoptr (i64 4586357367 to ptr), align 1
  %ld1271.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %ld1275.i = load i8, ptr inttoptr (i64 4586357022 to ptr), align 2
  %88 = xor i8 %ld1275.i, %ld1271.i
  %89 = and i8 %88, 127
  %cmp1280.i = icmp eq i8 %89, 0
  %t1283.i = zext i1 %cmp1280.i to i8
  store i8 %t1283.i, ptr inttoptr (i64 4586357368 to ptr), align 8
  store i8 %t1283.i, ptr inttoptr (i64 4586357369 to ptr), align 1
  %ld1299.i = load i8, ptr inttoptr (i64 4586357024 to ptr), align 32
  %ld1303.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %90 = xor i8 %ld1303.i, %ld1299.i
  %91 = and i8 %90, 127
  %cmp1308.i = icmp eq i8 %91, 0
  %t1311.i = zext i1 %cmp1308.i to i8
  store i8 %t1311.i, ptr inttoptr (i64 4586357370 to ptr), align 2
  store i8 %t1311.i, ptr inttoptr (i64 4586357371 to ptr), align 1
  %ld1327.i = load i8, ptr inttoptr (i64 4586357370 to ptr), align 2
  %ld1331.i = load i8, ptr inttoptr (i64 4586357368 to ptr), align 8
  %92 = or i8 %ld1331.i, %ld1327.i
  %op1336.i2897 = and i8 %92, 1
  store i8 %op1336.i2897, ptr inttoptr (i64 4586357372 to ptr), align 4
  store i8 %op1336.i2897, ptr inttoptr (i64 4586357373 to ptr), align 1
  %ld1355.i = load i8, ptr inttoptr (i64 4586357026 to ptr), align 2
  %ld1359.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %93 = xor i8 %ld1359.i, %ld1355.i
  %94 = and i8 %93, 127
  %cmp1364.i = icmp eq i8 %94, 0
  %t1367.i = zext i1 %cmp1364.i to i8
  store i8 %t1367.i, ptr inttoptr (i64 4586357374 to ptr), align 2
  store i8 %t1367.i, ptr inttoptr (i64 4586357375 to ptr), align 1
  %ld1383.i = load i8, ptr inttoptr (i64 4586357374 to ptr), align 2
  %95 = and i8 %ld1383.i, 1
  %cmp1389.i = icmp eq i8 %95, 0
  br i1 %cmp1389.i, label %t_end1394.i, label %t_else1393.i

t_else1393.i:                                     ; preds = %t_end903.i
  %ld1396.i = load i32, ptr inttoptr (i64 4586357346 to ptr), align 2
  br label %t_end1394.i

t_end1394.i:                                      ; preds = %t_end903.i, %t_else1393.i
  %cnd1400.i = phi i32 [ %ld1396.i, %t_else1393.i ], [ 0, %t_end903.i ]
  store i32 %cnd1400.i, ptr inttoptr (i64 4586357376 to ptr), align 128
  store i32 %cnd1400.i, ptr inttoptr (i64 4586357380 to ptr), align 4
  %ld1418.i = load i8, ptr inttoptr (i64 4586357372 to ptr), align 4
  %96 = and i8 %ld1418.i, 1
  %cmp1424.i = icmp eq i8 %96, 0
  %. = select i1 %cmp1424.i, ptr inttoptr (i64 4586357376 to ptr), ptr inttoptr (i64 4586357292 to ptr)
  %cnd1440.i.in = load i32, ptr %., align 4
  store i32 %cnd1440.i.in, ptr inttoptr (i64 4586357384 to ptr), align 8
  store i32 %cnd1440.i.in, ptr inttoptr (i64 4586357388 to ptr), align 4
  %ld1458.i = load i8, ptr inttoptr (i64 4586357366 to ptr), align 2
  %97 = and i8 %ld1458.i, 1
  %cmp1464.i = icmp eq i8 %97, 0
  %cnd1480.i.in.in = select i1 %cmp1464.i, ptr inttoptr (i64 4586357384 to ptr), ptr inttoptr (i64 4586357326 to ptr)
  %cnd1480.i.in = load i32, ptr %cnd1480.i.in.in, align 2
  store i32 %cnd1480.i.in, ptr inttoptr (i64 4586357392 to ptr), align 16
  store i32 %cnd1480.i.in, ptr inttoptr (i64 4586357396 to ptr), align 4
  %ld1498.i = load i8, ptr inttoptr (i64 4586357364 to ptr), align 4
  %98 = and i8 %ld1498.i, 1
  %cmp1504.i = icmp eq i8 %98, 0
  %cnd1520.i.in.in = select i1 %cmp1504.i, ptr inttoptr (i64 4586357392 to ptr), ptr inttoptr (i64 4586357318 to ptr)
  %cnd1520.i.in = load i32, ptr %cnd1520.i.in.in, align 2
  store i32 %cnd1520.i.in, ptr inttoptr (i64 4586357400 to ptr), align 8
  store i32 %cnd1520.i.in, ptr inttoptr (i64 4586357404 to ptr), align 4
  %ld1538.i = load i8, ptr inttoptr (i64 4586357362 to ptr), align 2
  %99 = and i8 %ld1538.i, 1
  %cmp1544.i = icmp eq i8 %99, 0
  %cnd1560.i.in.in = select i1 %cmp1544.i, ptr inttoptr (i64 4586357400 to ptr), ptr inttoptr (i64 4586357310 to ptr)
  %cnd1560.i.in = load i32, ptr %cnd1560.i.in.in, align 2
  store i32 %cnd1560.i.in, ptr inttoptr (i64 4586357408 to ptr), align 32
  store i32 %cnd1560.i.in, ptr inttoptr (i64 4586357412 to ptr), align 4
  %ld1578.i = load i32, ptr inttoptr (i64 4586357408 to ptr), align 32
  store i32 %ld1578.i, ptr inttoptr (i64 4586357416 to ptr), align 8
  store i32 %ld1578.i, ptr inttoptr (i64 4586357420 to ptr), align 4
  %ld1598.i = load i32, ptr inttoptr (i64 4586357408 to ptr), align 32
  store i32 %ld1598.i, ptr inttoptr (i64 4586357424 to ptr), align 16
  store i32 %ld1598.i, ptr inttoptr (i64 4586357428 to ptr), align 4
  %ld1618.i = load i32, ptr inttoptr (i64 4586357424 to ptr), align 16
  %ld1624.i = load i32, ptr inttoptr (i64 4586357200 to ptr), align 16
  %add.narrowed2898 = add i32 %ld1624.i, %ld1618.i
  %add.narrowed.overflow2899 = icmp ult i32 %add.narrowed2898, %ld1618.i
  store i32 %add.narrowed2898, ptr inttoptr (i64 4586357432 to ptr), align 8
  store i32 %add.narrowed2898, ptr inttoptr (i64 4586357436 to ptr), align 4
  %t1667.i = zext i1 %add.narrowed.overflow2899 to i8
  store i8 %t1667.i, ptr inttoptr (i64 4586359016 to ptr), align 8
  %ld1669.i = load i32, ptr inttoptr (i64 4586357408 to ptr), align 32
  store i32 %ld1669.i, ptr inttoptr (i64 4586357440 to ptr), align 64
  store i32 %ld1669.i, ptr inttoptr (i64 4586357444 to ptr), align 4
  %ld1689.i = load i32, ptr inttoptr (i64 4586357440 to ptr), align 64
  %ld1695.i = load i32, ptr inttoptr (i64 4586357208 to ptr), align 8
  %add.narrowed2900 = add i32 %ld1695.i, %ld1689.i
  %add.narrowed.overflow2901 = icmp ult i32 %add.narrowed2900, %ld1689.i
  store i32 %add.narrowed2900, ptr inttoptr (i64 4586357448 to ptr), align 8
  store i32 %add.narrowed2900, ptr inttoptr (i64 4586357452 to ptr), align 4
  %t1738.i = zext i1 %add.narrowed.overflow2901 to i8
  store i8 %t1738.i, ptr inttoptr (i64 4586359013 to ptr), align 1
  %ld1740.i = load i32, ptr inttoptr (i64 4586357408 to ptr), align 32
  store i32 %ld1740.i, ptr inttoptr (i64 4586357456 to ptr), align 16
  store i32 %ld1740.i, ptr inttoptr (i64 4586357460 to ptr), align 4
  %ld1760.i = load i32, ptr inttoptr (i64 4586357456 to ptr), align 16
  %ld1766.i = load i32, ptr inttoptr (i64 4586357224 to ptr), align 8
  %add.narrowed2902 = add i32 %ld1766.i, %ld1760.i
  %add.narrowed.overflow2903 = icmp ult i32 %add.narrowed2902, %ld1760.i
  store i32 %add.narrowed2902, ptr inttoptr (i64 4586357464 to ptr), align 8
  store i32 %add.narrowed2902, ptr inttoptr (i64 4586357468 to ptr), align 4
  %t1809.i = zext i1 %add.narrowed.overflow2903 to i8
  store i8 %t1809.i, ptr inttoptr (i64 4586359010 to ptr), align 2
  %ld1811.i = load i32, ptr inttoptr (i64 4586357408 to ptr), align 32
  store i32 %ld1811.i, ptr inttoptr (i64 4586357472 to ptr), align 32
  store i32 %ld1811.i, ptr inttoptr (i64 4586357476 to ptr), align 4
  %ld1831.i = load i32, ptr inttoptr (i64 4586357472 to ptr), align 32
  %100 = trunc i32 %ld1831.i to i8
  %t1838.i = and i8 %100, 31
  store i8 %t1838.i, ptr inttoptr (i64 4586357480 to ptr), align 8
  store i8 %t1838.i, ptr inttoptr (i64 4586357481 to ptr), align 1
  %ld1854.i = load i32, ptr inttoptr (i64 4586357254 to ptr), align 2
  %101 = lshr i32 %ld1854.i, 25
  %t1862.i = trunc nuw nsw i32 %101 to i8
  store i8 %t1862.i, ptr inttoptr (i64 4586357482 to ptr), align 2
  store i8 %t1862.i, ptr inttoptr (i64 4586357483 to ptr), align 1
  %ld1878.i = load i8, ptr inttoptr (i64 4586357482 to ptr), align 2
  %102 = and i8 %ld1878.i, 127
  store i8 %102, ptr inttoptr (i64 4586357484 to ptr), align 4
  store i8 %102, ptr inttoptr (i64 4586357485 to ptr), align 1
  %ld1898.i = load i8, ptr inttoptr (i64 4586357052 to ptr), align 4
  %ld1902.i = load i8, ptr inttoptr (i64 4586357484 to ptr), align 4
  %103 = xor i8 %ld1902.i, %ld1898.i
  %104 = and i8 %103, 127
  %cmp1907.i = icmp eq i8 %104, 0
  %t1910.i = zext i1 %cmp1907.i to i8
  store i8 %t1910.i, ptr inttoptr (i64 4586357486 to ptr), align 2
  store i8 %t1910.i, ptr inttoptr (i64 4586357487 to ptr), align 1
  %ld1926.i = load i8, ptr inttoptr (i64 4586357482 to ptr), align 2
  %105 = and i8 %ld1926.i, 127
  store i8 %105, ptr inttoptr (i64 4586357488 to ptr), align 16
  store i8 %105, ptr inttoptr (i64 4586357489 to ptr), align 1
  %ld1946.i = load i8, ptr inttoptr (i64 4586357488 to ptr), align 16
  %106 = and i8 %ld1946.i, 31
  %cmp1950.i = icmp eq i8 %106, 0
  %t1953.i = zext i1 %cmp1950.i to i8
  store i8 %t1953.i, ptr inttoptr (i64 4586357490 to ptr), align 2
  store i8 %t1953.i, ptr inttoptr (i64 4586357491 to ptr), align 1
  %ld1969.i = load i8, ptr inttoptr (i64 4586357488 to ptr), align 16
  %107 = lshr i8 %ld1969.i, 5
  %108 = and i8 %107, 1
  store i8 %108, ptr inttoptr (i64 4586357492 to ptr), align 4
  store i8 %108, ptr inttoptr (i64 4586357493 to ptr), align 1
  %ld1993.i = load i32, ptr inttoptr (i64 4586357254 to ptr), align 2
  %109 = lshr i32 %ld1993.i, 12
  %110 = trunc i32 %109 to i8
  %t2001.i = and i8 %110, 7
  store i8 %t2001.i, ptr inttoptr (i64 4586357494 to ptr), align 2
  store i8 %t2001.i, ptr inttoptr (i64 4586357495 to ptr), align 1
  %ld2017.i = load i8, ptr inttoptr (i64 4586357494 to ptr), align 2
  %111 = and i8 %ld2017.i, 7
  store i8 %111, ptr inttoptr (i64 4586357496 to ptr), align 8
  store i8 %111, ptr inttoptr (i64 4586357497 to ptr), align 1
  %ld2037.i = load i8, ptr inttoptr (i64 4586357496 to ptr), align 8
  %112 = and i8 %ld2037.i, 1
  store i8 %112, ptr inttoptr (i64 4586357498 to ptr), align 2
  store i8 %112, ptr inttoptr (i64 4586357499 to ptr), align 1
  %shr2066.i = lshr i8 %ld2037.i, 1
  %op2069.i = and i8 %shr2066.i, 1
  store i8 %op2069.i, ptr inttoptr (i64 4586357500 to ptr), align 4
  store i8 %op2069.i, ptr inttoptr (i64 4586357501 to ptr), align 1
  %113 = lshr i8 %ld2037.i, 2
  %114 = and i8 %113, 1
  store i8 %114, ptr inttoptr (i64 4586357502 to ptr), align 2
  store i8 %114, ptr inttoptr (i64 4586357503 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586359035 to ptr), align 1
  %ld2131.i = load i8, ptr inttoptr (i64 4586357500 to ptr), align 4
  %115 = and i8 %ld2131.i, 1
  %116 = xor i8 %115, 1
  store i8 %116, ptr inttoptr (i64 4586357504 to ptr), align 256
  store i8 %116, ptr inttoptr (i64 4586357505 to ptr), align 1
  %ld2154.i = load i8, ptr inttoptr (i64 4586357498 to ptr), align 2
  %ld2158.i = load i8, ptr inttoptr (i64 4586357504 to ptr), align 256
  %117 = and i8 %ld2154.i, 1
  %op2163.i2904 = and i8 %117, %ld2158.i
  store i8 %op2163.i2904, ptr inttoptr (i64 4586357506 to ptr), align 2
  store i8 %op2163.i2904, ptr inttoptr (i64 4586357507 to ptr), align 1
  %ld2182.i = load i8, ptr inttoptr (i64 4586357498 to ptr), align 2
  %ld2186.i = load i8, ptr inttoptr (i64 4586357500 to ptr), align 4
  %118 = xor i8 %ld2186.i, %ld2182.i
  %op2191.i2905 = and i8 %118, 1
  store i8 %op2191.i2905, ptr inttoptr (i64 4586357508 to ptr), align 4
  store i8 %op2191.i2905, ptr inttoptr (i64 4586357509 to ptr), align 1
  %ld2210.i = load i8, ptr inttoptr (i64 4586357498 to ptr), align 2
  %ld2214.i = load i8, ptr inttoptr (i64 4586357500 to ptr), align 4
  %119 = or i8 %ld2214.i, %ld2210.i
  %op2219.i2906 = and i8 %119, 1
  store i8 %op2219.i2906, ptr inttoptr (i64 4586357510 to ptr), align 2
  store i8 %op2219.i2906, ptr inttoptr (i64 4586357511 to ptr), align 1
  %ld2238.i = load i8, ptr inttoptr (i64 4586357498 to ptr), align 2
  %120 = and i8 %ld2238.i, 1
  %121 = xor i8 %120, 1
  store i8 %121, ptr inttoptr (i64 4586357512 to ptr), align 8
  store i8 %121, ptr inttoptr (i64 4586357513 to ptr), align 1
  %ld2261.i = load i8, ptr inttoptr (i64 4586357494 to ptr), align 2
  %122 = and i8 %ld2261.i, 7
  store i8 %122, ptr inttoptr (i64 4586357514 to ptr), align 2
  store i8 %122, ptr inttoptr (i64 4586357515 to ptr), align 1
  %ld2281.i = load i8, ptr inttoptr (i64 4586357514 to ptr), align 2
  %123 = and i8 %ld2281.i, 3
  store i8 %123, ptr inttoptr (i64 4586357516 to ptr), align 4
  store i8 %123, ptr inttoptr (i64 4586357517 to ptr), align 1
  %ld2304.i = load i8, ptr inttoptr (i64 4586357514 to ptr), align 2
  %124 = and i8 %ld2304.i, 1
  store i8 %124, ptr inttoptr (i64 4586357518 to ptr), align 2
  store i8 %124, ptr inttoptr (i64 4586357519 to ptr), align 1
  %shr2333.i = lshr i8 %ld2304.i, 1
  %op2336.i = and i8 %shr2333.i, 1
  store i8 %op2336.i, ptr inttoptr (i64 4586357520 to ptr), align 16
  store i8 %op2336.i, ptr inttoptr (i64 4586357521 to ptr), align 1
  %125 = lshr i8 %ld2304.i, 2
  %126 = and i8 %125, 1
  store i8 %126, ptr inttoptr (i64 4586357522 to ptr), align 2
  store i8 %126, ptr inttoptr (i64 4586357523 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586359034 to ptr), align 2
  %ld2398.i = load i8, ptr inttoptr (i64 4586357522 to ptr), align 2
  %127 = and i8 %ld2398.i, 1
  %128 = xor i8 %127, 1
  store i8 %128, ptr inttoptr (i64 4586357524 to ptr), align 4
  store i8 %128, ptr inttoptr (i64 4586357525 to ptr), align 1
  %ld2421.i = load i8, ptr inttoptr (i64 4586357494 to ptr), align 2
  %129 = and i8 %ld2421.i, 7
  store i8 %129, ptr inttoptr (i64 4586357526 to ptr), align 2
  store i8 %129, ptr inttoptr (i64 4586357527 to ptr), align 1
  %ld2441.i = load i8, ptr inttoptr (i64 4586357526 to ptr), align 2
  %130 = and i8 %ld2441.i, 1
  store i8 %130, ptr inttoptr (i64 4586357528 to ptr), align 8
  store i8 %130, ptr inttoptr (i64 4586357529 to ptr), align 1
  %shr2470.i = lshr i8 %ld2441.i, 1
  %op2473.i = and i8 %shr2470.i, 1
  store i8 %op2473.i, ptr inttoptr (i64 4586357530 to ptr), align 2
  store i8 %op2473.i, ptr inttoptr (i64 4586357531 to ptr), align 1
  %131 = lshr i8 %ld2441.i, 2
  %132 = and i8 %131, 1
  store i8 %132, ptr inttoptr (i64 4586357532 to ptr), align 4
  store i8 %132, ptr inttoptr (i64 4586357533 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586359009 to ptr), align 1
  %ld2535.i = load i8, ptr inttoptr (i64 4586357494 to ptr), align 2
  %133 = and i8 %ld2535.i, 7
  store i8 %133, ptr inttoptr (i64 4586357534 to ptr), align 2
  store i8 %133, ptr inttoptr (i64 4586357535 to ptr), align 1
  %ld2555.i = load i8, ptr inttoptr (i64 4586357534 to ptr), align 2
  %134 = and i8 %ld2555.i, 1
  store i8 %134, ptr inttoptr (i64 4586357536 to ptr), align 32
  store i8 %134, ptr inttoptr (i64 4586357537 to ptr), align 1
  %shr2584.i = lshr i8 %ld2555.i, 1
  %op2587.i = and i8 %shr2584.i, 1
  store i8 %op2587.i, ptr inttoptr (i64 4586357538 to ptr), align 2
  store i8 %op2587.i, ptr inttoptr (i64 4586357539 to ptr), align 1
  %135 = lshr i8 %ld2555.i, 2
  %136 = and i8 %135, 1
  store i8 %136, ptr inttoptr (i64 4586357540 to ptr), align 4
  store i8 %136, ptr inttoptr (i64 4586357541 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586359006 to ptr), align 2
  %ld2649.i = load i32, ptr inttoptr (i64 4586357254 to ptr), align 2
  %137 = trunc i32 %ld2649.i to i8
  %t2656.i = and i8 %137, 127
  store i8 %t2656.i, ptr inttoptr (i64 4586357542 to ptr), align 2
  store i8 %t2656.i, ptr inttoptr (i64 4586357543 to ptr), align 1
  %ld2672.i = load i8, ptr inttoptr (i64 4586357542 to ptr), align 2
  %138 = and i8 %ld2672.i, 127
  store i8 %138, ptr inttoptr (i64 4586357544 to ptr), align 8
  store i8 %138, ptr inttoptr (i64 4586357545 to ptr), align 1
  %ld2692.i = load i8, ptr inttoptr (i64 4586357054 to ptr), align 2
  %ld2696.i = load i8, ptr inttoptr (i64 4586357544 to ptr), align 8
  %139 = xor i8 %ld2696.i, %ld2692.i
  %140 = and i8 %139, 127
  %cmp2701.i = icmp eq i8 %140, 0
  %t2704.i = zext i1 %cmp2701.i to i8
  store i8 %t2704.i, ptr inttoptr (i64 4586357546 to ptr), align 2
  store i8 %t2704.i, ptr inttoptr (i64 4586357547 to ptr), align 1
  %ld2720.i = load i8, ptr inttoptr (i64 4586357546 to ptr), align 2
  %ld2724.i = load i8, ptr inttoptr (i64 4586357486 to ptr), align 2
  %141 = and i8 %ld2720.i, 1
  %op2729.i2907 = and i8 %141, %ld2724.i
  store i8 %op2729.i2907, ptr inttoptr (i64 4586357548 to ptr), align 4
  store i8 %op2729.i2907, ptr inttoptr (i64 4586357549 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357551 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357550 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4586357552 to ptr), align 16
  %ld2758.i = load i8, ptr inttoptr (i64 4586357548 to ptr), align 4
  %142 = and i8 %ld2758.i, 1
  %cmp2761.i.not = icmp eq i8 %142, 0
  br i1 %cmp2761.i.not, label %ifend2846.i, label %ifend2805.i

ifend2805.i:                                      ; preds = %t_end1394.i
  store i8 1, ptr inttoptr (i64 4586357551 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357553 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357550 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586357552 to ptr), align 16
  br label %ifend2846.i

ifend2846.i:                                      ; preds = %t_end1394.i, %ifend2805.i
  %ld2848.i = load i8, ptr inttoptr (i64 4586357542 to ptr), align 2
  %143 = and i8 %ld2848.i, 127
  store i8 %143, ptr inttoptr (i64 4586357554 to ptr), align 2
  store i8 %143, ptr inttoptr (i64 4586357555 to ptr), align 1
  %ld2868.i = load i8, ptr inttoptr (i64 4586357554 to ptr), align 2
  %ld2872.i = load i8, ptr inttoptr (i64 4586357068 to ptr), align 4
  %144 = xor i8 %ld2872.i, %ld2868.i
  %145 = and i8 %144, 127
  %cmp2877.i = icmp eq i8 %145, 0
  %t2880.i = zext i1 %cmp2877.i to i8
  store i8 %t2880.i, ptr inttoptr (i64 4586357556 to ptr), align 4
  store i8 %t2880.i, ptr inttoptr (i64 4586357557 to ptr), align 1
  %ld2896.i = load i8, ptr inttoptr (i64 4586357070 to ptr), align 2
  %ld2900.i = load i8, ptr inttoptr (i64 4586357554 to ptr), align 2
  %146 = xor i8 %ld2900.i, %ld2896.i
  %147 = and i8 %146, 127
  %cmp2905.i = icmp eq i8 %147, 0
  %t2908.i = zext i1 %cmp2905.i to i8
  store i8 %t2908.i, ptr inttoptr (i64 4586357558 to ptr), align 2
  store i8 %t2908.i, ptr inttoptr (i64 4586357559 to ptr), align 1
  %ld2924.i = load i8, ptr inttoptr (i64 4586357516 to ptr), align 4
  %148 = and i8 %ld2924.i, 3
  %ld2928.i = load i8, ptr inttoptr (i64 4586357558 to ptr), align 2
  %149 = shl i8 %ld2928.i, 2
  %150 = and i8 %149, 4
  %op2936.i2908 = or disjoint i8 %150, %148
  store i8 %op2936.i2908, ptr inttoptr (i64 4586357560 to ptr), align 8
  store i8 %op2936.i2908, ptr inttoptr (i64 4586357561 to ptr), align 1
  %ld2955.i = load i8, ptr inttoptr (i64 4586357558 to ptr), align 2
  %ld2959.i = load i8, ptr inttoptr (i64 4586357556 to ptr), align 4
  %151 = or i8 %ld2959.i, %ld2955.i
  %op2964.i2909 = and i8 %151, 1
  store i8 %op2964.i2909, ptr inttoptr (i64 4586357562 to ptr), align 2
  store i8 %op2964.i2909, ptr inttoptr (i64 4586357563 to ptr), align 1
  %ld2983.i = load i8, ptr inttoptr (i64 4586357562 to ptr), align 2
  %152 = and i8 %ld2983.i, 1
  %ld2987.i = load i8, ptr inttoptr (i64 4586357560 to ptr), align 8
  %153 = and i8 %ld2987.i, 7
  %shl2992.i = shl nuw i8 %152, %153
  store i8 %shl2992.i, ptr inttoptr (i64 4586357564 to ptr), align 4
  store i8 %shl2992.i, ptr inttoptr (i64 4586357565 to ptr), align 1
  %ld3011.i = load i8, ptr inttoptr (i64 4586357564 to ptr), align 4
  store i8 %ld3011.i, ptr inttoptr (i64 4586357566 to ptr), align 2
  store i8 %ld3011.i, ptr inttoptr (i64 4586357567 to ptr), align 1
  %ld3031.i = load i8, ptr inttoptr (i64 4586357542 to ptr), align 2
  %154 = and i8 %ld3031.i, 127
  store i8 %154, ptr inttoptr (i64 4586357568 to ptr), align 64
  store i8 %154, ptr inttoptr (i64 4586357569 to ptr), align 1
  %ld3051.i = load i8, ptr inttoptr (i64 4586357568 to ptr), align 64
  %ld3055.i = load i8, ptr inttoptr (i64 4586357080 to ptr), align 8
  %155 = xor i8 %ld3055.i, %ld3051.i
  %156 = and i8 %155, 127
  %cmp3060.i = icmp eq i8 %156, 0
  %t3063.i = zext i1 %cmp3060.i to i8
  store i8 %t3063.i, ptr inttoptr (i64 4586357570 to ptr), align 2
  store i8 %t3063.i, ptr inttoptr (i64 4586357571 to ptr), align 1
  %ld3079.i = load i8, ptr inttoptr (i64 4586357542 to ptr), align 2
  %157 = and i8 %ld3079.i, 127
  store i8 %157, ptr inttoptr (i64 4586357572 to ptr), align 4
  store i8 %157, ptr inttoptr (i64 4586357573 to ptr), align 1
  %ld3099.i = load i8, ptr inttoptr (i64 4586357154 to ptr), align 2
  %ld3103.i = load i8, ptr inttoptr (i64 4586357572 to ptr), align 4
  %158 = xor i8 %ld3103.i, %ld3099.i
  %159 = and i8 %158, 127
  %cmp3108.i = icmp eq i8 %159, 0
  %t3111.i = zext i1 %cmp3108.i to i8
  store i8 %t3111.i, ptr inttoptr (i64 4586357574 to ptr), align 2
  store i8 %t3111.i, ptr inttoptr (i64 4586357575 to ptr), align 1
  %ld3127.i = load i8, ptr inttoptr (i64 4586357572 to ptr), align 4
  %ld3131.i = load i8, ptr inttoptr (i64 4586357156 to ptr), align 4
  %160 = xor i8 %ld3131.i, %ld3127.i
  %161 = and i8 %160, 127
  %cmp3136.i = icmp eq i8 %161, 0
  %t3139.i = zext i1 %cmp3136.i to i8
  store i8 %t3139.i, ptr inttoptr (i64 4586357576 to ptr), align 8
  store i8 %t3139.i, ptr inttoptr (i64 4586357577 to ptr), align 1
  %ld3155.i = load i8, ptr inttoptr (i64 4586357574 to ptr), align 2
  %ld3159.i = load i8, ptr inttoptr (i64 4586357576 to ptr), align 8
  %162 = or i8 %ld3159.i, %ld3155.i
  %op3164.i2910 = and i8 %162, 1
  store i8 %op3164.i2910, ptr inttoptr (i64 4586357578 to ptr), align 2
  store i8 %op3164.i2910, ptr inttoptr (i64 4586357579 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357581 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357580 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4586357582 to ptr), align 2
  %ld3193.i = load i8, ptr inttoptr (i64 4586357578 to ptr), align 2
  %163 = and i8 %ld3193.i, 1
  %cmp3196.i.not = icmp eq i8 %163, 0
  br i1 %cmp3196.i.not, label %ifend3281.i, label %ifend3240.i

ifend3240.i:                                      ; preds = %ifend2846.i
  store i8 1, ptr inttoptr (i64 4586357581 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357583 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357580 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586357582 to ptr), align 2
  br label %ifend3281.i

ifend3281.i:                                      ; preds = %ifend2846.i, %ifend3240.i
  %ld3283.i = load i8, ptr inttoptr (i64 4586357572 to ptr), align 4
  %164 = lshr i8 %ld3283.i, 5
  %165 = and i8 %164, 1
  store i8 %165, ptr inttoptr (i64 4586357584 to ptr), align 16
  store i8 %165, ptr inttoptr (i64 4586357585 to ptr), align 1
  %ld3307.i = load i8, ptr inttoptr (i64 4586357584 to ptr), align 16
  %166 = and i8 %ld3307.i, 1
  %cmp3313.i = icmp eq i8 %166, 0
  %.3030 = select i1 %cmp3313.i, ptr inttoptr (i64 4586357432 to ptr), ptr inttoptr (i64 4586357424 to ptr)
  %cnd3329.i.in = load i32, ptr %.3030, align 8
  store i32 %cnd3329.i.in, ptr inttoptr (i64 4586357586 to ptr), align 2
  store i32 %cnd3329.i.in, ptr inttoptr (i64 4586357590 to ptr), align 2
  store i32 0, ptr inttoptr (i64 4586358683 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586358682 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4586358692 to ptr), align 4
  %ld3357.i = load i8, ptr inttoptr (i64 4586357578 to ptr), align 2
  %167 = and i8 %ld3357.i, 1
  %cmp3360.i.not = icmp eq i8 %167, 0
  br i1 %cmp3360.i.not, label %ifend3445.i, label %ifend3404.i

ifend3404.i:                                      ; preds = %ifend3281.i
  %ld3366.i = load i32, ptr inttoptr (i64 4586357586 to ptr), align 2
  store i32 %ld3366.i, ptr inttoptr (i64 4586358683 to ptr), align 1
  store i32 %ld3366.i, ptr inttoptr (i64 4586358693 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586358682 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358692 to ptr), align 4
  br label %ifend3445.i

ifend3445.i:                                      ; preds = %ifend3281.i, %ifend3404.i
  %vid1947.i.0 = phi i32 [ %ld3366.i, %ifend3404.i ], [ 0, %ifend3281.i ]
  %component_id_id1947.i.0 = phi i64 [ 160, %ifend3404.i ], [ 0, %ifend3281.i ]
  %component_top_id_id1947.i.0 = phi i64 [ 2315099362905850646, %ifend3404.i ], [ 0, %ifend3281.i ]
  %ld3447.i = load i8, ptr inttoptr (i64 4586357542 to ptr), align 2
  %168 = and i8 %ld3447.i, 127
  store i8 %168, ptr inttoptr (i64 4586357594 to ptr), align 2
  store i8 %168, ptr inttoptr (i64 4586357595 to ptr), align 1
  %ld3467.i = load i8, ptr inttoptr (i64 4586357594 to ptr), align 2
  %ld3471.i = load i8, ptr inttoptr (i64 4586357174 to ptr), align 2
  %169 = xor i8 %ld3471.i, %ld3467.i
  %170 = and i8 %169, 127
  %cmp3476.i = icmp eq i8 %170, 0
  %t3479.i = zext i1 %cmp3476.i to i8
  store i8 %t3479.i, ptr inttoptr (i64 4586357596 to ptr), align 4
  store i8 %t3479.i, ptr inttoptr (i64 4586357597 to ptr), align 1
  %ld3495.i = load i8, ptr inttoptr (i64 4586357176 to ptr), align 8
  %ld3499.i = load i8, ptr inttoptr (i64 4586357594 to ptr), align 2
  %171 = xor i8 %ld3499.i, %ld3495.i
  %172 = and i8 %171, 127
  %cmp3504.i = icmp eq i8 %172, 0
  %t3507.i = zext i1 %cmp3504.i to i8
  store i8 %t3507.i, ptr inttoptr (i64 4586357598 to ptr), align 2
  store i8 %t3507.i, ptr inttoptr (i64 4586357599 to ptr), align 1
  %ld3523.i = load i8, ptr inttoptr (i64 4586357598 to ptr), align 2
  %ld3527.i = load i8, ptr inttoptr (i64 4586357596 to ptr), align 4
  %173 = or i8 %ld3527.i, %ld3523.i
  %op3532.i2911 = and i8 %173, 1
  store i8 %op3532.i2911, ptr inttoptr (i64 4586357600 to ptr), align 32
  store i8 %op3532.i2911, ptr inttoptr (i64 4586357601 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357603 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357602 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4586357604 to ptr), align 4
  %ld3561.i = load i8, ptr inttoptr (i64 4586357600 to ptr), align 32
  %174 = and i8 %ld3561.i, 1
  %cmp3564.i.not = icmp eq i8 %174, 0
  br i1 %cmp3564.i.not, label %ifend3649.i, label %ifend3608.i

ifend3608.i:                                      ; preds = %ifend3445.i
  store i8 1, ptr inttoptr (i64 4586357603 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357605 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357602 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586357604 to ptr), align 4
  br label %ifend3649.i

ifend3649.i:                                      ; preds = %ifend3445.i, %ifend3608.i
  %ld3651.i = load i8, ptr inttoptr (i64 4586357551 to ptr), align 1
  %ld3655.i = load i8, ptr inttoptr (i64 4586357603 to ptr), align 1
  %175 = or i8 %ld3655.i, %ld3651.i
  %ld3663.i = load i8, ptr inttoptr (i64 4586357556 to ptr), align 4
  %op3660.i29122914 = or i8 %175, %ld3663.i
  %op3668.i2913 = and i8 %op3660.i29122914, 1
  store i8 %op3668.i2913, ptr inttoptr (i64 4586357606 to ptr), align 2
  store i8 %op3668.i2913, ptr inttoptr (i64 4586357607 to ptr), align 1
  %ld3687.i = load i8, ptr inttoptr (i64 4586357600 to ptr), align 32
  %176 = and i8 %ld3687.i, 1
  %cmp3690.i.not = icmp eq i8 %176, 0
  br i1 %cmp3690.i.not, label %ifend3775.i, label %then3693.i

then3693.i:                                       ; preds = %ifend3649.i
  %ld3696.i = load i32, ptr inttoptr (i64 4586357216 to ptr), align 32
  %cmp3717.i.not = icmp eq i32 %vid1947.i.0, %ld3696.i
  %or.cond = select i1 %cmp3360.i.not, i1 true, i1 %cmp3717.i.not
  br i1 %or.cond, label %ifend3734.i, label %then3723.i

then3723.i:                                       ; preds = %then3693.i
  %z3713.i = zext i32 %ld3696.i to i64
  %z3710.i = zext i32 %vid1947.i.0 to i64
  store i64 %component_id_id1947.i.0, ptr inttoptr (i64 4476665896 to ptr), align 8
  store i64 141, ptr inttoptr (i64 4476665904 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4476665912 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665920 to ptr), align 64
  store i64 %component_top_id_id1947.i.0, ptr inttoptr (i64 4476665928 to ptr), align 8
  store i64 3150318956804994448, ptr inttoptr (i64 4476665936 to ptr), align 16
  store i64 132, ptr inttoptr (i64 4476665960 to ptr), align 8
  store i64 %z3710.i, ptr inttoptr (i64 4476665944 to ptr), align 8
  store i64 %z3713.i, ptr inttoptr (i64 4476665952 to ptr), align 32
  br label %ifend3734.i

ifend3734.i:                                      ; preds = %then3693.i, %then3723.i
  %op3743.i2915 = or i32 %ld3696.i, %vid1947.i.0
  store i32 %ld3696.i, ptr inttoptr (i64 4586358683 to ptr), align 1
  store i32 %ld3696.i, ptr inttoptr (i64 4586358698 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358682 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358697 to ptr), align 1
  br label %ifend3775.i

ifend3775.i:                                      ; preds = %ifend3649.i, %ifend3734.i
  %vid1947.i.1 = phi i32 [ %op3743.i2915, %ifend3734.i ], [ %vid1947.i.0, %ifend3649.i ]
  %component_id_id1947.i.1 = phi i64 [ 141, %ifend3734.i ], [ %component_id_id1947.i.0, %ifend3649.i ]
  %component_top_id_id1947.i.1 = phi i64 [ 3150318956804994448, %ifend3734.i ], [ %component_top_id_id1947.i.0, %ifend3649.i ]
  %ld3777.i = load i8, ptr inttoptr (i64 4586357542 to ptr), align 2
  %177 = and i8 %ld3777.i, 127
  store i8 %177, ptr inttoptr (i64 4586357608 to ptr), align 8
  store i8 %177, ptr inttoptr (i64 4586357609 to ptr), align 1
  %ld3797.i = load i8, ptr inttoptr (i64 4586357178 to ptr), align 2
  %ld3801.i = load i8, ptr inttoptr (i64 4586357608 to ptr), align 8
  %178 = xor i8 %ld3801.i, %ld3797.i
  %179 = and i8 %178, 127
  %cmp3806.i = icmp eq i8 %179, 0
  %t3809.i = zext i1 %cmp3806.i to i8
  store i8 %t3809.i, ptr inttoptr (i64 4586357610 to ptr), align 2
  store i8 %t3809.i, ptr inttoptr (i64 4586357611 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4586357613 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357612 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4586357617 to ptr), align 1
  %ld3835.i = load i8, ptr inttoptr (i64 4586357610 to ptr), align 2
  %180 = and i8 %ld3835.i, 1
  %cmp3838.i.not = icmp eq i8 %180, 0
  br i1 %cmp3838.i.not, label %ifend3923.i, label %ifend3882.i

ifend3882.i:                                      ; preds = %ifend3775.i
  %ld3844.i = load i32, ptr inttoptr (i64 4586357464 to ptr), align 8
  store i32 %ld3844.i, ptr inttoptr (i64 4586357613 to ptr), align 1
  store i32 %ld3844.i, ptr inttoptr (i64 4586357618 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586357612 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586357617 to ptr), align 1
  br label %ifend3923.i

ifend3923.i:                                      ; preds = %ifend3775.i, %ifend3882.i
  %ld3925.i = load i8, ptr inttoptr (i64 4586357542 to ptr), align 2
  %181 = and i8 %ld3925.i, 127
  store i8 %181, ptr inttoptr (i64 4586357622 to ptr), align 2
  store i8 %181, ptr inttoptr (i64 4586357623 to ptr), align 1
  %ld3945.i = load i8, ptr inttoptr (i64 4586357180 to ptr), align 4
  %ld3949.i = load i8, ptr inttoptr (i64 4586357622 to ptr), align 2
  %182 = xor i8 %ld3949.i, %ld3945.i
  %183 = and i8 %182, 127
  %cmp3954.i = icmp eq i8 %183, 0
  %t3957.i = zext i1 %cmp3954.i to i8
  store i8 %t3957.i, ptr inttoptr (i64 4586357624 to ptr), align 8
  store i8 %t3957.i, ptr inttoptr (i64 4586357625 to ptr), align 1
  %ld3973.i = load i8, ptr inttoptr (i64 4586357624 to ptr), align 8
  %ld3977.i = load i8, ptr inttoptr (i64 4586357490 to ptr), align 2
  %184 = and i8 %ld3973.i, 1
  %op3982.i2916 = and i8 %184, %ld3977.i
  store i8 %op3982.i2916, ptr inttoptr (i64 4586357626 to ptr), align 2
  store i8 %op3982.i2916, ptr inttoptr (i64 4586357627 to ptr), align 1
  %ld4001.i = load i8, ptr inttoptr (i64 4586357622 to ptr), align 2
  %ld4005.i = load i8, ptr inttoptr (i64 4586357182 to ptr), align 2
  %185 = xor i8 %ld4005.i, %ld4001.i
  %186 = and i8 %185, 127
  %cmp4010.i = icmp eq i8 %186, 0
  %t4013.i = zext i1 %cmp4010.i to i8
  store i8 %t4013.i, ptr inttoptr (i64 4586357628 to ptr), align 4
  store i8 %t4013.i, ptr inttoptr (i64 4586357629 to ptr), align 1
  %ld4029.i = load i8, ptr inttoptr (i64 4586357626 to ptr), align 2
  %ld4033.i = load i8, ptr inttoptr (i64 4586357628 to ptr), align 4
  %187 = or i8 %ld4033.i, %ld4029.i
  %op4038.i2917 = and i8 %187, 1
  store i8 %op4038.i2917, ptr inttoptr (i64 4586357630 to ptr), align 2
  store i8 %op4038.i2917, ptr inttoptr (i64 4586357631 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357633 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357632 to ptr), align 128
  store i8 0, ptr inttoptr (i64 4586357634 to ptr), align 2
  %ld4067.i = load i8, ptr inttoptr (i64 4586357630 to ptr), align 2
  %188 = and i8 %ld4067.i, 1
  %cmp4070.i.not = icmp eq i8 %188, 0
  br i1 %cmp4070.i.not, label %ifend4155.i, label %ifend4114.i

ifend4114.i:                                      ; preds = %ifend3923.i
  store i8 1, ptr inttoptr (i64 4586357633 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357635 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357632 to ptr), align 128
  store i8 1, ptr inttoptr (i64 4586357634 to ptr), align 2
  br label %ifend4155.i

ifend4155.i:                                      ; preds = %ifend3923.i, %ifend4114.i
  %ld4157.i = load i8, ptr inttoptr (i64 4586357633 to ptr), align 1
  %ld4161.i = load i8, ptr inttoptr (i64 4586357581 to ptr), align 1
  %189 = or i8 %ld4161.i, %ld4157.i
  %ld4169.i = load i8, ptr inttoptr (i64 4586357606 to ptr), align 2
  %op4166.i29182920 = or i8 %189, %ld4169.i
  %op4174.i2919 = and i8 %op4166.i29182920, 1
  store i8 %op4174.i2919, ptr inttoptr (i64 4586357636 to ptr), align 4
  store i8 %op4174.i2919, ptr inttoptr (i64 4586357637 to ptr), align 1
  %ld4193.i = load i32, ptr inttoptr (i64 4586357254 to ptr), align 2
  %190 = lshr i32 %ld4193.i, 7
  %191 = trunc i32 %190 to i8
  %t4201.i = and i8 %191, 31
  store i8 %t4201.i, ptr inttoptr (i64 4586357638 to ptr), align 2
  store i8 %t4201.i, ptr inttoptr (i64 4586357639 to ptr), align 1
  %ld4217.i = load i8, ptr inttoptr (i64 4586357638 to ptr), align 2
  %192 = shl i8 %ld4217.i, 2
  %193 = and i8 %192, 124
  store i8 %193, ptr inttoptr (i64 4586357640 to ptr), align 8
  store i8 %193, ptr inttoptr (i64 4586357641 to ptr), align 1
  %ld4240.i = load i8, ptr inttoptr (i64 4586357640 to ptr), align 8
  %194 = and i8 %ld4240.i, 127
  %cmp4244.i = icmp eq i8 %194, 0
  %t4247.i = zext i1 %cmp4244.i to i8
  store i8 %t4247.i, ptr inttoptr (i64 4586357642 to ptr), align 2
  store i8 %t4247.i, ptr inttoptr (i64 4586357643 to ptr), align 1
  %ld4263.i = load i8, ptr inttoptr (i64 4586357642 to ptr), align 2
  %195 = and i8 %ld4263.i, 1
  %196 = xor i8 %195, 1
  store i8 %196, ptr inttoptr (i64 4586357644 to ptr), align 4
  store i8 %196, ptr inttoptr (i64 4586357645 to ptr), align 1
  %ld4286.i = load i8, ptr inttoptr (i64 4586357636 to ptr), align 4
  %ld4290.i = load i8, ptr inttoptr (i64 4586357644 to ptr), align 4
  %197 = and i8 %ld4286.i, 1
  %op4295.i2921 = and i8 %197, %ld4290.i
  store i8 %op4295.i2921, ptr inttoptr (i64 4586357646 to ptr), align 2
  store i8 %op4295.i2921, ptr inttoptr (i64 4586357647 to ptr), align 1
  %ld4314.i = load i32, ptr inttoptr (i64 4586357254 to ptr), align 2
  %198 = lshr i32 %ld4314.i, 20
  %199 = trunc i32 %198 to i8
  %t4322.i = and i8 %199, 31
  store i8 %t4322.i, ptr inttoptr (i64 4586357648 to ptr), align 16
  store i8 %t4322.i, ptr inttoptr (i64 4586357649 to ptr), align 1
  %ld4338.i = load i8, ptr inttoptr (i64 4586357648 to ptr), align 16
  %200 = shl i8 %ld4338.i, 2
  %201 = and i8 %200, 124
  store i8 %201, ptr inttoptr (i64 4586357650 to ptr), align 2
  store i8 %201, ptr inttoptr (i64 4586357651 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4586357653 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357652 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4586357657 to ptr), align 1
  %ld4377.i = load i8, ptr inttoptr (i64 4586357240 to ptr), align 8
  %202 = and i8 %ld4377.i, 1
  %cmp4380.i.not = icmp eq i8 %202, 0
  br i1 %cmp4380.i.not, label %ifend4465.i, label %ifend4424.i

ifend4424.i:                                      ; preds = %ifend4155.i
  %ld4386.i = load i32, ptr inttoptr (i64 4586358745 to ptr), align 1
  store i32 %ld4386.i, ptr inttoptr (i64 4586357653 to ptr), align 1
  store i32 %ld4386.i, ptr inttoptr (i64 4586357658 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586357652 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586357657 to ptr), align 1
  br label %ifend4465.i

ifend4465.i:                                      ; preds = %ifend4155.i, %ifend4424.i
  %ld4467.i = load i32, ptr inttoptr (i64 4586357653 to ptr), align 1
  store i32 %ld4467.i, ptr inttoptr (i64 4586357662 to ptr), align 2
  store i32 %ld4467.i, ptr inttoptr (i64 4586357666 to ptr), align 2
  %ld4487.i = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %203 = lshr i32 %ld4487.i, 31
  %t4495.i = trunc nuw nsw i32 %203 to i8
  store i8 %t4495.i, ptr inttoptr (i64 4586357670 to ptr), align 2
  store i8 %t4495.i, ptr inttoptr (i64 4586357671 to ptr), align 1
  %ld4511.i = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %204 = lshr i32 %ld4511.i, 31
  %t4519.i = trunc nuw nsw i32 %204 to i8
  store i8 %t4519.i, ptr inttoptr (i64 4586357672 to ptr), align 8
  store i8 %t4519.i, ptr inttoptr (i64 4586357673 to ptr), align 1
  %ld4535.i = load i8, ptr inttoptr (i64 4586357672 to ptr), align 8
  %205 = and i8 %ld4535.i, 1
  %cmp4541.i = icmp eq i8 %205, 0
  br i1 %cmp4541.i, label %t_end4546.i, label %t_else4545.i

t_else4545.i:                                     ; preds = %ifend4465.i
  %ld4548.i = load i32, ptr inttoptr (i64 4586357028 to ptr), align 4
  br label %t_end4546.i

t_end4546.i:                                      ; preds = %ifend4465.i, %t_else4545.i
  %cnd4552.i = phi i32 [ %ld4548.i, %t_else4545.i ], [ 0, %ifend4465.i ]
  store i32 %cnd4552.i, ptr inttoptr (i64 4586357674 to ptr), align 2
  store i32 %cnd4552.i, ptr inttoptr (i64 4586357678 to ptr), align 2
  %ld4570.i = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %z4571.i = zext i32 %ld4570.i to i64
  %ld4574.i = load i32, ptr inttoptr (i64 4586357674 to ptr), align 2
  %z4575.i = zext i32 %ld4574.i to i64
  %shl4577.i = shl nuw i64 %z4575.i, 32
  %op4578.i = or disjoint i64 %shl4577.i, %z4571.i
  store i64 %op4578.i, ptr inttoptr (i64 4586357682 to ptr), align 2
  store i64 %op4578.i, ptr inttoptr (i64 4586357690 to ptr), align 2
  %ld4584.i = load i8, ptr inttoptr (i64 4586357506 to ptr), align 2
  %206 = and i8 %ld4584.i, 1
  %cmp4590.i = icmp eq i8 %206, 0
  br i1 %cmp4590.i, label %t_then4593.i, label %t_else4594.i

t_then4593.i:                                     ; preds = %t_end4546.i
  %ld4597.i = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %z4598.i = zext i32 %ld4597.i to i64
  br label %t_end4595.i

t_else4594.i:                                     ; preds = %t_end4546.i
  %ld4601.i = load i64, ptr inttoptr (i64 4586357682 to ptr), align 2
  br label %t_end4595.i

t_end4595.i:                                      ; preds = %t_else4594.i, %t_then4593.i
  %cnd4602.i = phi i64 [ %z4598.i, %t_then4593.i ], [ %ld4601.i, %t_else4594.i ]
  store i64 %cnd4602.i, ptr inttoptr (i64 4586357698 to ptr), align 2
  store i64 %cnd4602.i, ptr inttoptr (i64 4586357706 to ptr), align 2
  %ld4608.i = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %207 = sub i32 0, %ld4608.i
  store i32 %207, ptr inttoptr (i64 4586357714 to ptr), align 2
  store i32 %207, ptr inttoptr (i64 4586357718 to ptr), align 2
  %ld4629.i = load i8, ptr inttoptr (i64 4586357670 to ptr), align 2
  %208 = and i8 %ld4629.i, 1
  %cmp4635.i = icmp eq i8 %208, 0
  %.val = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %.val3087 = load i32, ptr inttoptr (i64 4586357714 to ptr), align 2
  %cnd4651.i.in = select i1 %cmp4635.i, i32 %.val, i32 %.val3087
  store i32 %cnd4651.i.in, ptr inttoptr (i64 4586357722 to ptr), align 2
  store i32 %cnd4651.i.in, ptr inttoptr (i64 4586357726 to ptr), align 2
  %ld4669.i = load i8, ptr inttoptr (i64 4586357498 to ptr), align 2
  %209 = and i8 %ld4669.i, 1
  %cmp4675.i = icmp eq i8 %209, 0
  %.val3088 = load i32, ptr inttoptr (i64 4586357722 to ptr), align 2
  %.val3089 = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %cnd4691.i.in = select i1 %cmp4675.i, i32 %.val3088, i32 %.val3089
  store i32 %cnd4691.i.in, ptr inttoptr (i64 4586357730 to ptr), align 2
  store i32 %cnd4691.i.in, ptr inttoptr (i64 4586357734 to ptr), align 2
  %ld4709.i = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %cmp4713.i = icmp eq i32 %ld4709.i, 0
  %t4716.i = zext i1 %cmp4713.i to i8
  store i8 %t4716.i, ptr inttoptr (i64 4586357738 to ptr), align 2
  store i8 %t4716.i, ptr inttoptr (i64 4586357739 to ptr), align 1
  %ld4732.i = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %210 = lshr i32 %ld4732.i, 31
  %t4740.i = trunc nuw nsw i32 %210 to i8
  store i8 %t4740.i, ptr inttoptr (i64 4586357740 to ptr), align 4
  store i8 %t4740.i, ptr inttoptr (i64 4586357741 to ptr), align 1
  %ld4756.i = load i32, ptr inttoptr (i64 4586357653 to ptr), align 1
  store i32 %ld4756.i, ptr inttoptr (i64 4586357742 to ptr), align 2
  store i32 %ld4756.i, ptr inttoptr (i64 4586357746 to ptr), align 2
  %ld4776.i = load i32, ptr inttoptr (i64 4586357742 to ptr), align 2
  %t4783.i = trunc i32 %ld4776.i to i8
  store i8 %t4783.i, ptr inttoptr (i64 4586357750 to ptr), align 2
  store i8 %t4783.i, ptr inttoptr (i64 4586357751 to ptr), align 1
  %ld4799.i = load i32, ptr inttoptr (i64 4586357742 to ptr), align 2
  %t4806.i = trunc i32 %ld4799.i to i16
  store i16 %t4806.i, ptr inttoptr (i64 4586357752 to ptr), align 8
  store i16 %t4806.i, ptr inttoptr (i64 4586357754 to ptr), align 2
  %ld4822.i = load i8, ptr inttoptr (i64 4586357518 to ptr), align 2
  %211 = and i8 %ld4822.i, 1
  %cmp4828.i = icmp eq i8 %211, 0
  br i1 %cmp4828.i, label %t_then4831.i, label %t_else4832.i

t_then4831.i:                                     ; preds = %t_end4595.i
  %ld4835.i = load i8, ptr inttoptr (i64 4586357750 to ptr), align 2
  %z4836.i = zext i8 %ld4835.i to i32
  br label %t_end4833.i

t_else4832.i:                                     ; preds = %t_end4595.i
  %ld4839.i = load i16, ptr inttoptr (i64 4586357752 to ptr), align 8
  %z4840.i = zext i16 %ld4839.i to i32
  br label %t_end4833.i

t_end4833.i:                                      ; preds = %t_else4832.i, %t_then4831.i
  %cnd4844.i = phi i32 [ %z4836.i, %t_then4831.i ], [ %z4840.i, %t_else4832.i ]
  store i32 %cnd4844.i, ptr inttoptr (i64 4586357756 to ptr), align 4
  store i32 %cnd4844.i, ptr inttoptr (i64 4586357760 to ptr), align 1024
  %ld4862.i = load i8, ptr inttoptr (i64 4586357520 to ptr), align 16
  %212 = and i8 %ld4862.i, 1
  %cmp4868.i = icmp eq i8 %212, 0
  %.3032 = select i1 %cmp4868.i, ptr inttoptr (i64 4586357756 to ptr), ptr inttoptr (i64 4586357742 to ptr)
  %cnd4884.i.in = load i32, ptr %.3032, align 2
  store i32 %cnd4884.i.in, ptr inttoptr (i64 4586357764 to ptr), align 4
  store i32 %cnd4884.i.in, ptr inttoptr (i64 4586357768 to ptr), align 8
  %ld4902.i = load i32, ptr inttoptr (i64 4586357764 to ptr), align 4
  store i32 %ld4902.i, ptr inttoptr (i64 4586357772 to ptr), align 4
  store i32 %ld4902.i, ptr inttoptr (i64 4586357776 to ptr), align 16
  %ld4922.i = load i32, ptr inttoptr (i64 4586357653 to ptr), align 1
  store i32 %ld4922.i, ptr inttoptr (i64 4586357780 to ptr), align 4
  store i32 %ld4922.i, ptr inttoptr (i64 4586357784 to ptr), align 8
  %ld4942.i = load i32, ptr inttoptr (i64 4586357653 to ptr), align 1
  store i32 %ld4942.i, ptr inttoptr (i64 4586357788 to ptr), align 4
  store i32 %ld4942.i, ptr inttoptr (i64 4586357792 to ptr), align 32
  %ld4962.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %213 = trunc i32 %ld4962.i to i8
  %t4969.i = and i8 %213, 31
  store i8 %t4969.i, ptr inttoptr (i64 4586357796 to ptr), align 4
  store i8 %t4969.i, ptr inttoptr (i64 4586357797 to ptr), align 1
  %ld4985.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %214 = trunc i32 %ld4985.i to i8
  %t4992.i = and i8 %214, 31
  store i8 %t4992.i, ptr inttoptr (i64 4586357798 to ptr), align 2
  store i8 %t4992.i, ptr inttoptr (i64 4586357799 to ptr), align 1
  %ld5008.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %215 = sub i32 0, %ld5008.i
  store i32 %215, ptr inttoptr (i64 4586357800 to ptr), align 8
  store i32 %215, ptr inttoptr (i64 4586357804 to ptr), align 4
  %ld5030.i = load i8, ptr inttoptr (i64 4586357492 to ptr), align 4
  %216 = and i8 %ld5030.i, 1
  %cmp5036.i = icmp eq i8 %216, 0
  %.val3090 = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %.val3091 = load i32, ptr inttoptr (i64 4586357800 to ptr), align 8
  %cnd5052.i.in = select i1 %cmp5036.i, i32 %.val3090, i32 %.val3091
  store i32 %cnd5052.i.in, ptr inttoptr (i64 4586357808 to ptr), align 16
  store i32 %cnd5052.i.in, ptr inttoptr (i64 4586357812 to ptr), align 4
  %ld5070.i = load i32, ptr inttoptr (i64 4586357254 to ptr), align 2
  %217 = lshr i32 %ld5070.i, 15
  %218 = trunc i32 %217 to i8
  %t5078.i = and i8 %218, 31
  store i8 %t5078.i, ptr inttoptr (i64 4586357816 to ptr), align 8
  store i8 %t5078.i, ptr inttoptr (i64 4586357817 to ptr), align 1
  %ld5094.i = load i8, ptr inttoptr (i64 4586357816 to ptr), align 8
  %219 = shl i8 %ld5094.i, 2
  %220 = and i8 %219, 124
  store i8 %220, ptr inttoptr (i64 4586357818 to ptr), align 2
  store i8 %220, ptr inttoptr (i64 4586357819 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4586357821 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357820 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4586357825 to ptr), align 1
  %ld5133.i = load i8, ptr inttoptr (i64 4586357240 to ptr), align 8
  %221 = and i8 %ld5133.i, 1
  %cmp5136.i.not = icmp eq i8 %221, 0
  br i1 %cmp5136.i.not, label %ifend5221.i, label %ifend5180.i

ifend5180.i:                                      ; preds = %t_end4833.i
  %ld5142.i = load i32, ptr inttoptr (i64 4586358753 to ptr), align 1
  store i32 %ld5142.i, ptr inttoptr (i64 4586357821 to ptr), align 1
  store i32 %ld5142.i, ptr inttoptr (i64 4586357826 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586357820 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586357825 to ptr), align 1
  br label %ifend5221.i

ifend5221.i:                                      ; preds = %t_end4833.i, %ifend5180.i
  %ld5223.i = load i32, ptr inttoptr (i64 4586357821 to ptr), align 1
  store i32 %ld5223.i, ptr inttoptr (i64 4586357836 to ptr), align 4
  store i32 %ld5223.i, ptr inttoptr (i64 4586357840 to ptr), align 16
  %ld5243.i = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %222 = lshr i32 %ld5243.i, 31
  %t5251.i = trunc nuw nsw i32 %222 to i8
  store i8 %t5251.i, ptr inttoptr (i64 4586357844 to ptr), align 4
  store i8 %t5251.i, ptr inttoptr (i64 4586357845 to ptr), align 1
  %ld5267.i = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %223 = lshr i32 %ld5267.i, 31
  %t5275.i = trunc nuw nsw i32 %223 to i8
  store i8 %t5275.i, ptr inttoptr (i64 4586357846 to ptr), align 2
  store i8 %t5275.i, ptr inttoptr (i64 4586357847 to ptr), align 1
  %ld5291.i = load i8, ptr inttoptr (i64 4586357846 to ptr), align 2
  %224 = and i8 %ld5291.i, 1
  %cmp5297.i = icmp eq i8 %224, 0
  br i1 %cmp5297.i, label %t_end5302.i, label %t_else5301.i

t_else5301.i:                                     ; preds = %ifend5221.i
  %ld5304.i = load i32, ptr inttoptr (i64 4586357044 to ptr), align 4
  br label %t_end5302.i

t_end5302.i:                                      ; preds = %ifend5221.i, %t_else5301.i
  %cnd5308.i = phi i32 [ %ld5304.i, %t_else5301.i ], [ 0, %ifend5221.i ]
  store i32 %cnd5308.i, ptr inttoptr (i64 4586357848 to ptr), align 8
  store i32 %cnd5308.i, ptr inttoptr (i64 4586357852 to ptr), align 4
  %ld5326.i = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %z5327.i = zext i32 %ld5326.i to i64
  %ld5330.i = load i32, ptr inttoptr (i64 4586357848 to ptr), align 8
  %z5331.i = zext i32 %ld5330.i to i64
  %shl5333.i = shl nuw i64 %z5331.i, 32
  %op5334.i = or disjoint i64 %shl5333.i, %z5327.i
  store i64 %op5334.i, ptr inttoptr (i64 4586357856 to ptr), align 32
  store i64 %op5334.i, ptr inttoptr (i64 4586357864 to ptr), align 8
  %ld5340.i = load i8, ptr inttoptr (i64 4586357508 to ptr), align 4
  %225 = and i8 %ld5340.i, 1
  %cmp5346.i = icmp eq i8 %225, 0
  br i1 %cmp5346.i, label %t_then5349.i, label %t_else5350.i

t_then5349.i:                                     ; preds = %t_end5302.i
  %ld5353.i = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %z5354.i = zext i32 %ld5353.i to i64
  br label %t_end5351.i

t_else5350.i:                                     ; preds = %t_end5302.i
  %ld5357.i = load i64, ptr inttoptr (i64 4586357856 to ptr), align 32
  br label %t_end5351.i

t_end5351.i:                                      ; preds = %t_else5350.i, %t_then5349.i
  %cnd5358.i = phi i64 [ %z5354.i, %t_then5349.i ], [ %ld5357.i, %t_else5350.i ]
  store i64 %cnd5358.i, ptr inttoptr (i64 4586357872 to ptr), align 16
  store i64 %cnd5358.i, ptr inttoptr (i64 4586357880 to ptr), align 8
  %ld5364.i = load i64, ptr inttoptr (i64 4586357872 to ptr), align 16
  %ld5366.i = load i64, ptr inttoptr (i64 4586357698 to ptr), align 2
  %op5367.i = mul i64 %ld5366.i, %ld5364.i
  store i64 %op5367.i, ptr inttoptr (i64 4586357888 to ptr), align 128
  store i64 %op5367.i, ptr inttoptr (i64 4586357896 to ptr), align 8
  %ld5373.i = load i64, ptr inttoptr (i64 4586357888 to ptr), align 128
  %t5376.i = trunc i64 %ld5373.i to i32
  store i32 %t5376.i, ptr inttoptr (i64 4586357904 to ptr), align 16
  store i32 %t5376.i, ptr inttoptr (i64 4586357908 to ptr), align 4
  %ld5392.i = load i64, ptr inttoptr (i64 4586357888 to ptr), align 128
  %shr5393.i = lshr i64 %ld5392.i, 32
  %t5398.i = trunc nuw i64 %shr5393.i to i32
  store i32 %t5398.i, ptr inttoptr (i64 4586357912 to ptr), align 8
  store i32 %t5398.i, ptr inttoptr (i64 4586357916 to ptr), align 4
  %ld5414.i = load i8, ptr inttoptr (i64 4586357510 to ptr), align 2
  %226 = and i8 %ld5414.i, 1
  %cmp5420.i = icmp eq i8 %226, 0
  %.val3092 = load i32, ptr inttoptr (i64 4586357904 to ptr), align 16
  %.val3093 = load i32, ptr inttoptr (i64 4586357912 to ptr), align 8
  %cnd5436.i.in = select i1 %cmp5420.i, i32 %.val3092, i32 %.val3093
  store i32 %cnd5436.i.in, ptr inttoptr (i64 4586357920 to ptr), align 32
  store i32 %cnd5436.i.in, ptr inttoptr (i64 4586357924 to ptr), align 4
  %ld5454.i = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %227 = sub i32 0, %ld5454.i
  store i32 %227, ptr inttoptr (i64 4586357928 to ptr), align 8
  store i32 %227, ptr inttoptr (i64 4586357932 to ptr), align 4
  %ld5476.i = load i8, ptr inttoptr (i64 4586357844 to ptr), align 4
  %228 = and i8 %ld5476.i, 1
  %cmp5482.i = icmp eq i8 %228, 0
  %.val3094 = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %.val3095 = load i32, ptr inttoptr (i64 4586357928 to ptr), align 8
  %cnd5498.i.in = select i1 %cmp5482.i, i32 %.val3094, i32 %.val3095
  store i32 %cnd5498.i.in, ptr inttoptr (i64 4586357936 to ptr), align 16
  store i32 %cnd5498.i.in, ptr inttoptr (i64 4586357940 to ptr), align 4
  %ld5516.i = load i8, ptr inttoptr (i64 4586357498 to ptr), align 2
  %229 = and i8 %ld5516.i, 1
  %cmp5522.i = icmp eq i8 %229, 0
  %.val3096 = load i32, ptr inttoptr (i64 4586357936 to ptr), align 16
  %.val3097 = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %cnd5538.i.in = select i1 %cmp5522.i, i32 %.val3096, i32 %.val3097
  store i32 %cnd5538.i.in, ptr inttoptr (i64 4586357944 to ptr), align 8
  store i32 %cnd5538.i.in, ptr inttoptr (i64 4586357948 to ptr), align 4
  %ld5556.i = load i32, ptr inttoptr (i64 4586357944 to ptr), align 8
  %ld5562.i = load i32, ptr inttoptr (i64 4586357730 to ptr), align 2
  %bz.i = icmp eq i32 %ld5562.i, 0
  %narrow = tail call i32 @llvm.umax.i32(i32 %ld5562.i, i32 1)
  %230 = udiv i32 %ld5556.i, %narrow
  %narrow2922 = select i1 %bz.i, i32 0, i32 %230
  store i32 %narrow2922, ptr inttoptr (i64 4586357952 to ptr), align 64
  store i32 %narrow2922, ptr inttoptr (i64 4586357956 to ptr), align 4
  %ld5597.i = load i32, ptr inttoptr (i64 4586357952 to ptr), align 64
  %231 = sub i32 0, %ld5597.i
  store i32 %231, ptr inttoptr (i64 4586357960 to ptr), align 8
  store i32 %231, ptr inttoptr (i64 4586357964 to ptr), align 4
  %ld5619.i = load i32, ptr inttoptr (i64 4586357944 to ptr), align 8
  %ld5625.i = load i32, ptr inttoptr (i64 4586357730 to ptr), align 2
  %bz5638.i = icmp eq i32 %ld5625.i, 0
  %narrow2923 = tail call i32 @llvm.umax.i32(i32 %ld5625.i, i32 1)
  %232 = urem i32 %ld5619.i, %narrow2923
  %rz.i.v = select i1 %bz5638.i, i32 %ld5619.i, i32 %232
  store i32 %rz.i.v, ptr inttoptr (i64 4586357968 to ptr), align 16
  store i32 %rz.i.v, ptr inttoptr (i64 4586357972 to ptr), align 4
  %ld5662.i = load i32, ptr inttoptr (i64 4586357968 to ptr), align 16
  %233 = sub i32 0, %ld5662.i
  store i32 %233, ptr inttoptr (i64 4586357976 to ptr), align 8
  store i32 %233, ptr inttoptr (i64 4586357980 to ptr), align 4
  %ld5684.i = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %234 = lshr i32 %ld5684.i, 31
  %t5692.i = trunc nuw nsw i32 %234 to i8
  store i8 %t5692.i, ptr inttoptr (i64 4586357984 to ptr), align 32
  store i8 %t5692.i, ptr inttoptr (i64 4586357985 to ptr), align 1
  %ld5708.i = load i8, ptr inttoptr (i64 4586357984 to ptr), align 32
  %ld5712.i = load i8, ptr inttoptr (i64 4586357512 to ptr), align 8
  %235 = and i8 %ld5708.i, 1
  %op5717.i2924 = and i8 %235, %ld5712.i
  store i8 %op5717.i2924, ptr inttoptr (i64 4586357986 to ptr), align 2
  store i8 %op5717.i2924, ptr inttoptr (i64 4586357987 to ptr), align 1
  %ld5736.i = load i8, ptr inttoptr (i64 4586357986 to ptr), align 2
  %236 = and i8 %ld5736.i, 1
  %cmp5742.i = icmp eq i8 %236, 0
  %.val3098 = load i32, ptr inttoptr (i64 4586357968 to ptr), align 16
  %.val3099 = load i32, ptr inttoptr (i64 4586357976 to ptr), align 8
  %cnd5758.i.in = select i1 %cmp5742.i, i32 %.val3098, i32 %.val3099
  store i32 %cnd5758.i.in, ptr inttoptr (i64 4586357988 to ptr), align 4
  store i32 %cnd5758.i.in, ptr inttoptr (i64 4586357992 to ptr), align 8
  %ld5776.i = load i8, ptr inttoptr (i64 4586357740 to ptr), align 4
  %ld5780.i = load i8, ptr inttoptr (i64 4586357984 to ptr), align 32
  %237 = xor i8 %ld5780.i, %ld5776.i
  %op5785.i2925 = and i8 %237, 1
  store i8 %op5785.i2925, ptr inttoptr (i64 4586357996 to ptr), align 4
  store i8 %op5785.i2925, ptr inttoptr (i64 4586357997 to ptr), align 1
  %ld5804.i = load i8, ptr inttoptr (i64 4586357512 to ptr), align 8
  %ld5808.i = load i8, ptr inttoptr (i64 4586357996 to ptr), align 4
  %238 = and i8 %ld5804.i, 1
  %op5813.i2926 = and i8 %238, %ld5808.i
  store i8 %op5813.i2926, ptr inttoptr (i64 4586357998 to ptr), align 2
  store i8 %op5813.i2926, ptr inttoptr (i64 4586357999 to ptr), align 1
  %ld5832.i = load i8, ptr inttoptr (i64 4586357998 to ptr), align 2
  %239 = and i8 %ld5832.i, 1
  %cmp5838.i = icmp eq i8 %239, 0
  %.val3100 = load i32, ptr inttoptr (i64 4586357952 to ptr), align 64
  %.val3101 = load i32, ptr inttoptr (i64 4586357960 to ptr), align 8
  %cnd5854.i.in = select i1 %cmp5838.i, i32 %.val3100, i32 %.val3101
  store i32 %cnd5854.i.in, ptr inttoptr (i64 4586358000 to ptr), align 16
  store i32 %cnd5854.i.in, ptr inttoptr (i64 4586358004 to ptr), align 4
  %ld5872.i = load i8, ptr inttoptr (i64 4586357738 to ptr), align 2
  %240 = and i8 %ld5872.i, 1
  %cmp5878.i = icmp eq i8 %240, 0
  %cnd5894.i.in.in = select i1 %cmp5878.i, ptr inttoptr (i64 4586358000 to ptr), ptr inttoptr (i64 4586357036 to ptr)
  %cnd5894.i.in = load i32, ptr %cnd5894.i.in.in, align 4
  store i32 %cnd5894.i.in, ptr inttoptr (i64 4586358008 to ptr), align 8
  store i32 %cnd5894.i.in, ptr inttoptr (i64 4586358012 to ptr), align 4
  %ld5912.i = load i8, ptr inttoptr (i64 4586357500 to ptr), align 4
  %241 = and i8 %ld5912.i, 1
  %cmp5918.i = icmp eq i8 %241, 0
  %.val3102 = load i32, ptr inttoptr (i64 4586358008 to ptr), align 8
  %.val3103 = load i32, ptr inttoptr (i64 4586357988 to ptr), align 4
  %cnd5934.i.in = select i1 %cmp5918.i, i32 %.val3102, i32 %.val3103
  store i32 %cnd5934.i.in, ptr inttoptr (i64 4586358016 to ptr), align 256
  store i32 %cnd5934.i.in, ptr inttoptr (i64 4586358020 to ptr), align 4
  %ld5952.i = load i8, ptr inttoptr (i64 4586357502 to ptr), align 2
  %242 = and i8 %ld5952.i, 1
  %cmp5958.i = icmp eq i8 %242, 0
  %.val3104 = load i32, ptr inttoptr (i64 4586357920 to ptr), align 32
  %.val3105 = load i32, ptr inttoptr (i64 4586358016 to ptr), align 256
  %cnd5974.i.in = select i1 %cmp5958.i, i32 %.val3104, i32 %.val3105
  store i32 %cnd5974.i.in, ptr inttoptr (i64 4586358024 to ptr), align 8
  store i32 %cnd5974.i.in, ptr inttoptr (i64 4586358028 to ptr), align 4
  store i32 0, ptr inttoptr (i64 4586358033 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586358032 to ptr), align 16
  store i8 0, ptr inttoptr (i64 4586358037 to ptr), align 1
  %ld6002.i = load i8, ptr inttoptr (i64 4586357548 to ptr), align 4
  %243 = and i8 %ld6002.i, 1
  %cmp6005.i.not = icmp eq i8 %243, 0
  br i1 %cmp6005.i.not, label %ifend6090.i, label %ifend6049.i

ifend6049.i:                                      ; preds = %t_end5351.i
  %ld6011.i = load i32, ptr inttoptr (i64 4586358024 to ptr), align 8
  store i32 %ld6011.i, ptr inttoptr (i64 4586358033 to ptr), align 1
  store i32 %ld6011.i, ptr inttoptr (i64 4586358038 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358032 to ptr), align 16
  store i8 1, ptr inttoptr (i64 4586358037 to ptr), align 1
  br label %ifend6090.i

ifend6090.i:                                      ; preds = %t_end5351.i, %ifend6049.i
  %ld6092.i = load i32, ptr inttoptr (i64 4586357821 to ptr), align 1
  store i32 %ld6092.i, ptr inttoptr (i64 4586358042 to ptr), align 2
  store i32 %ld6092.i, ptr inttoptr (i64 4586358046 to ptr), align 2
  %ld6112.i = load i32, ptr inttoptr (i64 4586358042 to ptr), align 2
  %ld6118.i = load i32, ptr inttoptr (i64 4586357416 to ptr), align 8
  %add.narrowed2927 = add i32 %ld6118.i, %ld6112.i
  %add.narrowed.overflow2928 = icmp ult i32 %add.narrowed2927, %ld6112.i
  store i32 %add.narrowed2927, ptr inttoptr (i64 4586358050 to ptr), align 2
  store i32 %add.narrowed2927, ptr inttoptr (i64 4586358054 to ptr), align 2
  %t6161.i = zext i1 %add.narrowed.overflow2928 to i8
  store i8 %t6161.i, ptr inttoptr (i64 4586359033 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4586358059 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586358058 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4586358063 to ptr), align 1
  %ld6173.i = load i8, ptr inttoptr (i64 4586357562 to ptr), align 2
  %244 = and i8 %ld6173.i, 1
  %cmp6176.i.not = icmp eq i8 %244, 0
  br i1 %cmp6176.i.not, label %ifend6261.i, label %ifend6220.i

ifend6220.i:                                      ; preds = %ifend6090.i
  %ld6182.i = load i32, ptr inttoptr (i64 4586358050 to ptr), align 2
  store i32 %ld6182.i, ptr inttoptr (i64 4586358059 to ptr), align 1
  store i32 %ld6182.i, ptr inttoptr (i64 4586358064 to ptr), align 16
  store i8 1, ptr inttoptr (i64 4586358058 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358063 to ptr), align 1
  br label %ifend6261.i

ifend6261.i:                                      ; preds = %ifend6090.i, %ifend6220.i
  %ld6263.i = load i32, ptr inttoptr (i64 4586358059 to ptr), align 1
  store i32 %ld6263.i, ptr inttoptr (i64 4586358068 to ptr), align 4
  store i32 %ld6263.i, ptr inttoptr (i64 4586358072 to ptr), align 8
  %ld6283.i = load i32, ptr inttoptr (i64 4586358068 to ptr), align 4
  %ld6287.i = load i32, ptr inttoptr (i64 4586357072 to ptr), align 16
  %cmp6290.i = icmp ult i32 %ld6283.i, %ld6287.i
  %t6293.i = zext i1 %cmp6290.i to i8
  store i8 %t6293.i, ptr inttoptr (i64 4586358076 to ptr), align 4
  store i8 %t6293.i, ptr inttoptr (i64 4586358077 to ptr), align 1
  %ld6309.i = load i8, ptr inttoptr (i64 4586358076 to ptr), align 4
  %245 = and i8 %ld6309.i, 1
  %246 = xor i8 %245, 1
  store i8 %246, ptr inttoptr (i64 4586358078 to ptr), align 2
  store i8 %246, ptr inttoptr (i64 4586358079 to ptr), align 1
  %ld6332.i = load i32, ptr inttoptr (i64 4586357106 to ptr), align 2
  %ld6336.i = load i32, ptr inttoptr (i64 4586358068 to ptr), align 4
  %cmp6341.i = icmp eq i32 %ld6332.i, %ld6336.i
  %t6344.i = zext i1 %cmp6341.i to i8
  store i8 %t6344.i, ptr inttoptr (i64 4586358080 to ptr), align 64
  store i8 %t6344.i, ptr inttoptr (i64 4586358081 to ptr), align 1
  %ld6360.i = load i32, ptr inttoptr (i64 4586357772 to ptr), align 4
  %z6361.i = zext i32 %ld6360.i to i64
  %ld6364.i = load i8, ptr inttoptr (i64 4586358080 to ptr), align 64
  %247 = and i8 %ld6364.i, 1
  %m6366.i = zext nneg i8 %247 to i64
  %shl6368.i = shl nuw nsw i64 %m6366.i, 32
  %op6372.i = or disjoint i64 %shl6368.i, %z6361.i
  store i64 %op6372.i, ptr inttoptr (i64 4586358082 to ptr), align 2
  store i64 %op6372.i, ptr inttoptr (i64 4586358090 to ptr), align 2
  %ld6386.i = load i64, ptr inttoptr (i64 4586358082 to ptr), align 2
  %m6387.i = and i64 %ld6386.i, 8589934591
  store i64 %m6387.i, ptr inttoptr (i64 4586358098 to ptr), align 2
  store i64 %m6387.i, ptr inttoptr (i64 4586358106 to ptr), align 2
  %ld6400.i = load i64, ptr inttoptr (i64 4586358098 to ptr), align 2
  %m6401.i = lshr i64 %ld6400.i, 31
  %248 = trunc i64 %m6401.i to i8
  %t6407.i = and i8 %248, 3
  store i8 %t6407.i, ptr inttoptr (i64 4586358114 to ptr), align 2
  store i8 %t6407.i, ptr inttoptr (i64 4586358115 to ptr), align 1
  %ld6423.i = load i8, ptr inttoptr (i64 4586358114 to ptr), align 2
  %249 = and i8 %ld6423.i, 3
  %cmp6431.i = icmp eq i8 %249, 0
  %t6437.i = zext i1 %cmp6431.i to i8
  store i8 %t6437.i, ptr inttoptr (i64 4586359014 to ptr), align 2
  %cmp6441.i = icmp eq i8 %249, 1
  %t6447.i = zext i1 %cmp6441.i to i8
  store i8 %t6447.i, ptr inttoptr (i64 4586359015 to ptr), align 1
  %cmp6451.i = icmp eq i8 %249, 2
  %t6457.i = zext i1 %cmp6451.i to i8
  store i8 %t6457.i, ptr inttoptr (i64 4586358116 to ptr), align 4
  store i8 %t6457.i, ptr inttoptr (i64 4586358117 to ptr), align 1
  %cmp6466.i = icmp eq i8 %249, 3
  %t6472.i = zext i1 %cmp6466.i to i8
  store i8 %t6472.i, ptr inttoptr (i64 4586358118 to ptr), align 2
  store i8 %t6472.i, ptr inttoptr (i64 4586358119 to ptr), align 1
  %ld6479.i = load i64, ptr inttoptr (i64 4586358098 to ptr), align 2
  %m6480.i = lshr i64 %ld6479.i, 29
  %250 = trunc i64 %m6480.i to i8
  %t6486.i = and i8 %250, 3
  store i8 %t6486.i, ptr inttoptr (i64 4586358120 to ptr), align 8
  store i8 %t6486.i, ptr inttoptr (i64 4586358121 to ptr), align 1
  %ld6502.i = load i64, ptr inttoptr (i64 4586358098 to ptr), align 2
  %251 = trunc i64 %ld6502.i to i32
  %t6508.i = and i32 %251, 536870911
  store i32 %t6508.i, ptr inttoptr (i64 4586358122 to ptr), align 2
  store i32 %t6508.i, ptr inttoptr (i64 4586358126 to ptr), align 2
  %ld6524.i = load i32, ptr inttoptr (i64 4586358068 to ptr), align 4
  %252 = trunc i32 %ld6524.i to i8
  %253 = lshr i8 %252, 3
  %t6532.i = and i8 %253, 1
  store i8 %t6532.i, ptr inttoptr (i64 4586358130 to ptr), align 2
  store i8 %t6532.i, ptr inttoptr (i64 4586358131 to ptr), align 1
  %ld6548.i = load i32, ptr inttoptr (i64 4586357114 to ptr), align 2
  %ld6552.i = load i32, ptr inttoptr (i64 4586358068 to ptr), align 4
  %cmp6557.i = icmp eq i32 %ld6548.i, %ld6552.i
  %t6560.i = zext i1 %cmp6557.i to i8
  store i8 %t6560.i, ptr inttoptr (i64 4586358132 to ptr), align 4
  store i8 %t6560.i, ptr inttoptr (i64 4586358133 to ptr), align 1
  %ld6576.i = load i32, ptr inttoptr (i64 4586358989 to ptr), align 1
  %254 = lshr i32 %ld6576.i, 16
  %255 = trunc i32 %254 to i8
  %t6590.i = and i8 %255, 1
  store i8 %t6590.i, ptr inttoptr (i64 4586358134 to ptr), align 2
  store i8 %t6590.i, ptr inttoptr (i64 4586358135 to ptr), align 1
  %ld6599.i = load i8, ptr inttoptr (i64 4586358989 to ptr), align 1
  %256 = and i8 %ld6599.i, 1
  store i8 %256, ptr inttoptr (i64 4586358136 to ptr), align 8
  store i8 %256, ptr inttoptr (i64 4586358137 to ptr), align 1
  %ld6619.i = load i16, ptr inttoptr (i64 4586358989 to ptr), align 1
  %257 = lshr i16 %ld6619.i, 8
  %t6633.i = trunc nuw i16 %257 to i8
  store i8 %t6633.i, ptr inttoptr (i64 4586358138 to ptr), align 2
  store i8 %t6633.i, ptr inttoptr (i64 4586358139 to ptr), align 1
  %ld6642.i = load i8, ptr inttoptr (i64 4586358134 to ptr), align 2
  %258 = and i8 %ld6642.i, 1
  %m6644.i = zext nneg i8 %258 to i16
  %ld6647.i = load i8, ptr inttoptr (i64 4586358136 to ptr), align 8
  %259 = and i8 %ld6647.i, 1
  %m6649.i = zext nneg i8 %259 to i16
  %shl6652.i = shl nuw nsw i16 %m6649.i, 8
  %op6656.i = or disjoint i16 %shl6652.i, %m6644.i
  store i16 %op6656.i, ptr inttoptr (i64 4586358140 to ptr), align 4
  store i16 %op6656.i, ptr inttoptr (i64 4586358142 to ptr), align 2
  %ld6675.i = load i16, ptr inttoptr (i64 4586358140 to ptr), align 4
  %z6676.i = zext i16 %ld6675.i to i32
  %ld6679.i = load i8, ptr inttoptr (i64 4586358138 to ptr), align 2
  %z6680.i = zext i8 %ld6679.i to i32
  %shl6684.i = shl nuw nsw i32 %z6680.i, 16
  %op6688.i = or disjoint i32 %shl6684.i, %z6676.i
  store i32 %op6688.i, ptr inttoptr (i64 4586358144 to ptr), align 128
  store i32 %op6688.i, ptr inttoptr (i64 4586358148 to ptr), align 4
  %ld6707.i = load i32, ptr inttoptr (i64 4586358144 to ptr), align 128
  store i32 %ld6707.i, ptr inttoptr (i64 4586358152 to ptr), align 8
  store i32 %ld6707.i, ptr inttoptr (i64 4586358156 to ptr), align 4
  %ld6727.i = load i32, ptr inttoptr (i64 4586358068 to ptr), align 4
  %260 = trunc i32 %ld6727.i to i8
  %261 = lshr i8 %260, 2
  %t6735.i = and i8 %261, 1
  store i8 %t6735.i, ptr inttoptr (i64 4586358160 to ptr), align 16
  store i8 %t6735.i, ptr inttoptr (i64 4586358161 to ptr), align 1
  %ld6751.i = load i8, ptr inttoptr (i64 4586358160 to ptr), align 16
  %262 = and i8 %ld6751.i, 1
  %cmp6757.i = icmp eq i8 %262, 0
  %.3034 = select i1 %cmp6757.i, ptr inttoptr (i64 4586357138 to ptr), ptr inttoptr (i64 4586357146 to ptr)
  %cnd6773.i.in = load i32, ptr %.3034, align 2
  store i32 %cnd6773.i.in, ptr inttoptr (i64 4586358162 to ptr), align 2
  store i32 %cnd6773.i.in, ptr inttoptr (i64 4586358166 to ptr), align 2
  %ld6791.i = load i8, ptr inttoptr (i64 4586358130 to ptr), align 2
  %263 = and i8 %ld6791.i, 1
  %cmp6797.i = icmp eq i8 %263, 0
  %.val3106 = load i32, ptr inttoptr (i64 4586358162 to ptr), align 2
  %.val3107 = load i32, ptr inttoptr (i64 4586358152 to ptr), align 8
  %cnd6813.i.in = select i1 %cmp6797.i, i32 %.val3106, i32 %.val3107
  store i32 %cnd6813.i.in, ptr inttoptr (i64 4586358170 to ptr), align 2
  store i32 %cnd6813.i.in, ptr inttoptr (i64 4586358174 to ptr), align 2
  %ld6831.i = load i32, ptr inttoptr (i64 4586358068 to ptr), align 4
  %ld6835.i = load i32, ptr inttoptr (i64 4586357098 to ptr), align 2
  %cmp6838.i = icmp ult i32 %ld6831.i, %ld6835.i
  %t6841.i = zext i1 %cmp6838.i to i8
  store i8 %t6841.i, ptr inttoptr (i64 4586358178 to ptr), align 2
  store i8 %t6841.i, ptr inttoptr (i64 4586358179 to ptr), align 1
  %ld6857.i = load i8, ptr inttoptr (i64 4586358078 to ptr), align 2
  %ld6861.i = load i8, ptr inttoptr (i64 4586358178 to ptr), align 2
  %264 = or i8 %ld6861.i, %ld6857.i
  %op6866.i2929 = and i8 %264, 1
  store i8 %op6866.i2929, ptr inttoptr (i64 4586358180 to ptr), align 4
  store i8 %op6866.i2929, ptr inttoptr (i64 4586358181 to ptr), align 1
  %ld6885.i = load i8, ptr inttoptr (i64 4586358180 to ptr), align 4
  %265 = and i8 %ld6885.i, 1
  %cmp6891.i = icmp eq i8 %265, 0
  br i1 %cmp6891.i, label %t_end6896.i, label %t_else6895.i

t_else6895.i:                                     ; preds = %ifend6261.i
  %ld6898.i = load i8, ptr inttoptr (i64 4586357566 to ptr), align 2
  br label %t_end6896.i

t_end6896.i:                                      ; preds = %ifend6261.i, %t_else6895.i
  %cnd6902.i = phi i8 [ %ld6898.i, %t_else6895.i ], [ 0, %ifend6261.i ]
  store i8 %cnd6902.i, ptr inttoptr (i64 4586358182 to ptr), align 2
  store i8 %cnd6902.i, ptr inttoptr (i64 4586358183 to ptr), align 1
  %ld6920.i = load i8, ptr inttoptr (i64 4586358182 to ptr), align 2
  %266 = lshr i8 %ld6920.i, 2
  %267 = and i8 %266, 1
  store i8 %267, ptr inttoptr (i64 4586358184 to ptr), align 8
  store i8 %267, ptr inttoptr (i64 4586358185 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4586358197 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586358196 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4586358211 to ptr), align 1
  %ld6959.i = load i8, ptr inttoptr (i64 4586358184 to ptr), align 8
  %268 = and i8 %ld6959.i, 1
  %cmp6962.i.not = icmp eq i8 %268, 0
  br i1 %cmp6962.i.not, label %ifend7047.i, label %ifend7006.i

ifend7006.i:                                      ; preds = %t_end6896.i
  %ld6968.i = load i32, ptr inttoptr (i64 4586358733 to ptr), align 1
  store i32 %ld6968.i, ptr inttoptr (i64 4586358197 to ptr), align 1
  store i32 %ld6968.i, ptr inttoptr (i64 4586358212 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586358196 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586358211 to ptr), align 1
  br label %ifend7047.i

ifend7047.i:                                      ; preds = %t_end6896.i, %ifend7006.i
  %vid1461.i.0 = phi i32 [ %ld6968.i, %ifend7006.i ], [ 0, %t_end6896.i ]
  %component_id_id1461.i.0 = phi i64 [ 6, %ifend7006.i ], [ 0, %t_end6896.i ]
  %ld7049.i = load i8, ptr inttoptr (i64 4586358182 to ptr), align 2
  %269 = and i8 %ld7049.i, 1
  store i8 %269, ptr inttoptr (i64 4586358186 to ptr), align 2
  store i8 %269, ptr inttoptr (i64 4586358187 to ptr), align 1
  %ld7077.i = load i8, ptr inttoptr (i64 4586358186 to ptr), align 2
  %270 = and i8 %ld7077.i, 1
  %cmp7080.i.not = icmp eq i8 %270, 0
  br i1 %cmp7080.i.not, label %ifend7166.i, label %then7083.i

then7083.i:                                       ; preds = %ifend7047.i
  %ld7086.i = load i8, ptr inttoptr (i64 4586358724 to ptr), align 4
  br i1 %cmp6962.i.not, label %ifend7125.i, label %rhs7098.i

rhs7098.i:                                        ; preds = %then7083.i
  %z7101.i = zext i32 %vid1461.i.0 to i64
  %z7104.i = zext i8 %ld7086.i to i64
  %cmp7108.i.not = icmp eq i64 %z7101.i, %z7104.i
  br i1 %cmp7108.i.not, label %ifend7125.i, label %then7114.i

then7114.i:                                       ; preds = %rhs7098.i
  store i64 %component_id_id1461.i.0, ptr inttoptr (i64 4476665896 to ptr), align 8
  store i64 4, ptr inttoptr (i64 4476665904 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4476665912 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665920 to ptr), align 64
  store i64 0, ptr inttoptr (i64 4476665928 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665936 to ptr), align 16
  store i64 145, ptr inttoptr (i64 4476665960 to ptr), align 8
  store i64 %z7101.i, ptr inttoptr (i64 4476665944 to ptr), align 8
  store i64 %z7104.i, ptr inttoptr (i64 4476665952 to ptr), align 32
  br label %ifend7125.i

ifend7125.i:                                      ; preds = %rhs7098.i, %then7083.i, %then7114.i
  %271 = zext i8 %ld7086.i to i32
  %t7138.i = or i32 %vid1461.i.0, %271
  store i32 %271, ptr inttoptr (i64 4586358197 to ptr), align 1
  store i32 %271, ptr inttoptr (i64 4586358202 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358196 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586358201 to ptr), align 1
  br label %ifend7166.i

ifend7166.i:                                      ; preds = %ifend7047.i, %ifend7125.i
  %vid1461.i.1 = phi i32 [ %t7138.i, %ifend7125.i ], [ %vid1461.i.0, %ifend7047.i ]
  %component_id_id1461.i.1 = phi i64 [ 4, %ifend7125.i ], [ %component_id_id1461.i.0, %ifend7047.i ]
  %ld7168.i = load i8, ptr inttoptr (i64 4586358182 to ptr), align 2
  %272 = lshr i8 %ld7168.i, 6
  %273 = and i8 %272, 1
  store i8 %273, ptr inttoptr (i64 4586358188 to ptr), align 4
  store i8 %273, ptr inttoptr (i64 4586358189 to ptr), align 1
  %ld7192.i = load i8, ptr inttoptr (i64 4586358182 to ptr), align 2
  %274 = lshr i8 %ld7192.i, 5
  %275 = and i8 %274, 1
  store i8 %275, ptr inttoptr (i64 4586358190 to ptr), align 2
  store i8 %275, ptr inttoptr (i64 4586358191 to ptr), align 1
  %ld7216.i = load i8, ptr inttoptr (i64 4586358182 to ptr), align 2
  %276 = lshr i8 %ld7216.i, 4
  %277 = and i8 %276, 1
  store i8 %277, ptr inttoptr (i64 4586358192 to ptr), align 16
  store i8 %277, ptr inttoptr (i64 4586358193 to ptr), align 1
  %ld7240.i = load i8, ptr inttoptr (i64 4586358182 to ptr), align 2
  %278 = lshr i8 %ld7240.i, 1
  %279 = and i8 %278, 1
  store i8 %279, ptr inttoptr (i64 4586358194 to ptr), align 2
  store i8 %279, ptr inttoptr (i64 4586358195 to ptr), align 1
  %ld7269.i = load i8, ptr inttoptr (i64 4586358194 to ptr), align 2
  %280 = and i8 %ld7269.i, 1
  %cmp7272.i.not = icmp eq i8 %280, 0
  br i1 %cmp7272.i.not, label %ifend7358.i, label %then7275.i

then7275.i:                                       ; preds = %ifend7166.i
  %ld7278.i = load i16, ptr inttoptr (i64 4586358727 to ptr), align 1
  %t7285.i = zext i16 %ld7278.i to i32
  %cmp7287.i.not = icmp eq i64 %component_id_id1461.i.1, 0
  br i1 %cmp7287.i.not, label %ifend7317.i, label %rhs7290.i

rhs7290.i:                                        ; preds = %then7275.i
  %z7293.i = zext i32 %vid1461.i.1 to i64
  %z7296.i = zext i16 %ld7278.i to i64
  %cmp7300.i.not = icmp eq i64 %z7293.i, %z7296.i
  br i1 %cmp7300.i.not, label %ifend7317.i, label %then7306.i

then7306.i:                                       ; preds = %rhs7290.i
  store i64 %component_id_id1461.i.1, ptr inttoptr (i64 4476665896 to ptr), align 8
  store i64 5, ptr inttoptr (i64 4476665904 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4476665912 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665920 to ptr), align 64
  store i64 0, ptr inttoptr (i64 4476665928 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665936 to ptr), align 16
  store i64 145, ptr inttoptr (i64 4476665960 to ptr), align 8
  store i64 %z7293.i, ptr inttoptr (i64 4476665944 to ptr), align 8
  store i64 %z7296.i, ptr inttoptr (i64 4476665952 to ptr), align 32
  br label %ifend7317.i

ifend7317.i:                                      ; preds = %rhs7290.i, %then7275.i, %then7306.i
  store i32 %t7285.i, ptr inttoptr (i64 4586358197 to ptr), align 1
  store i32 %t7285.i, ptr inttoptr (i64 4586358207 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586358196 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586358206 to ptr), align 2
  br label %ifend7358.i

ifend7358.i:                                      ; preds = %ifend7166.i, %ifend7317.i
  %ld7360.i = load i32, ptr inttoptr (i64 4586358197 to ptr), align 1
  store i32 %ld7360.i, ptr inttoptr (i64 4586358234 to ptr), align 2
  store i32 %ld7360.i, ptr inttoptr (i64 4586358238 to ptr), align 2
  %ld7380.i = load i32, ptr inttoptr (i64 4586358234 to ptr), align 2
  %281 = lshr i32 %ld7380.i, 15
  %282 = trunc i32 %281 to i8
  %t7388.i = and i8 %282, 1
  store i8 %t7388.i, ptr inttoptr (i64 4586358242 to ptr), align 2
  store i8 %t7388.i, ptr inttoptr (i64 4586358243 to ptr), align 1
  %ld7404.i = load i8, ptr inttoptr (i64 4586357524 to ptr), align 4
  %ld7408.i = load i8, ptr inttoptr (i64 4586358242 to ptr), align 2
  %283 = and i8 %ld7404.i, 1
  %op7413.i2930 = and i8 %283, %ld7408.i
  store i8 %op7413.i2930, ptr inttoptr (i64 4586358244 to ptr), align 4
  store i8 %op7413.i2930, ptr inttoptr (i64 4586358245 to ptr), align 1
  %ld7432.i = load i8, ptr inttoptr (i64 4586358244 to ptr), align 4
  %284 = and i8 %ld7432.i, 1
  %cmp7438.i = icmp eq i8 %284, 0
  br i1 %cmp7438.i, label %t_end7443.i, label %t_else7442.i

t_else7442.i:                                     ; preds = %ifend7358.i
  %ld7445.i = load i16, ptr inttoptr (i64 4586357056 to ptr), align 64
  br label %t_end7443.i

t_end7443.i:                                      ; preds = %ifend7358.i, %t_else7442.i
  %cnd7449.i = phi i16 [ %ld7445.i, %t_else7442.i ], [ 0, %ifend7358.i ]
  store i16 %cnd7449.i, ptr inttoptr (i64 4586358246 to ptr), align 2
  store i16 %cnd7449.i, ptr inttoptr (i64 4586358248 to ptr), align 8
  %ld7467.i = load i32, ptr inttoptr (i64 4586358234 to ptr), align 2
  %285 = trunc i32 %ld7467.i to i8
  %286 = lshr i8 %285, 7
  store i8 %286, ptr inttoptr (i64 4586358250 to ptr), align 2
  store i8 %286, ptr inttoptr (i64 4586358251 to ptr), align 1
  %ld7491.i = load i8, ptr inttoptr (i64 4586358250 to ptr), align 2
  %ld7495.i = load i8, ptr inttoptr (i64 4586357524 to ptr), align 4
  %287 = and i8 %ld7491.i, 1
  %op7500.i2931 = and i8 %287, %ld7495.i
  store i8 %op7500.i2931, ptr inttoptr (i64 4586358252 to ptr), align 4
  store i8 %op7500.i2931, ptr inttoptr (i64 4586358253 to ptr), align 1
  %ld7519.i = load i8, ptr inttoptr (i64 4586358252 to ptr), align 4
  %288 = and i8 %ld7519.i, 1
  %cmp7525.i = icmp eq i8 %288, 0
  br i1 %cmp7525.i, label %t_end7530.i, label %t_else7529.i

t_else7529.i:                                     ; preds = %t_end7443.i
  %ld7532.i = load i24, ptr inttoptr (i64 4586357060 to ptr), align 4
  %z7533.i = zext i24 %ld7532.i to i64
  br label %t_end7530.i

t_end7530.i:                                      ; preds = %t_end7443.i, %t_else7529.i
  %cnd7536.i = phi i64 [ %z7533.i, %t_else7529.i ], [ 0, %t_end7443.i ]
  %t7538.i = trunc nuw i64 %cnd7536.i to i24
  store i24 %t7538.i, ptr inttoptr (i64 4586358254 to ptr), align 2
  store i24 %t7538.i, ptr inttoptr (i64 4586358258 to ptr), align 2
  %ld7554.i = load i32, ptr inttoptr (i64 4586358234 to ptr), align 2
  %t7561.i = trunc i32 %ld7554.i to i8
  store i8 %t7561.i, ptr inttoptr (i64 4586358262 to ptr), align 2
  store i8 %t7561.i, ptr inttoptr (i64 4586358263 to ptr), align 1
  %ld7577.i = load i8, ptr inttoptr (i64 4586358262 to ptr), align 2
  %z7578.i = zext i8 %ld7577.i to i32
  %ld7581.i = load i24, ptr inttoptr (i64 4586358254 to ptr), align 2
  %z7582.i = zext i24 %ld7581.i to i32
  %shl7585.i = shl nuw i32 %z7582.i, 8
  %op7589.i = or disjoint i32 %shl7585.i, %z7578.i
  store i32 %op7589.i, ptr inttoptr (i64 4586358264 to ptr), align 8
  store i32 %op7589.i, ptr inttoptr (i64 4586358268 to ptr), align 4
  %ld7608.i = load i32, ptr inttoptr (i64 4586358234 to ptr), align 2
  %t7615.i = trunc i32 %ld7608.i to i16
  store i16 %t7615.i, ptr inttoptr (i64 4586358272 to ptr), align 512
  store i16 %t7615.i, ptr inttoptr (i64 4586358274 to ptr), align 2
  %ld7631.i = load i16, ptr inttoptr (i64 4586358272 to ptr), align 512
  %z7632.i = zext i16 %ld7631.i to i32
  %ld7635.i = load i16, ptr inttoptr (i64 4586358246 to ptr), align 2
  %z7636.i = zext i16 %ld7635.i to i32
  %shl7639.i = shl nuw i32 %z7636.i, 16
  %op7643.i = or disjoint i32 %shl7639.i, %z7632.i
  store i32 %op7643.i, ptr inttoptr (i64 4586358276 to ptr), align 4
  store i32 %op7643.i, ptr inttoptr (i64 4586358280 to ptr), align 8
  %ld7662.i = load i8, ptr inttoptr (i64 4586357518 to ptr), align 2
  %289 = and i8 %ld7662.i, 1
  %cmp7668.i = icmp eq i8 %289, 0
  %.val3108 = load i32, ptr inttoptr (i64 4586358264 to ptr), align 8
  %.val3109 = load i32, ptr inttoptr (i64 4586358276 to ptr), align 4
  %cnd7684.i.in = select i1 %cmp7668.i, i32 %.val3108, i32 %.val3109
  store i32 %cnd7684.i.in, ptr inttoptr (i64 4586358284 to ptr), align 4
  store i32 %cnd7684.i.in, ptr inttoptr (i64 4586358288 to ptr), align 16
  %ld7702.i = load i8, ptr inttoptr (i64 4586357520 to ptr), align 16
  %290 = and i8 %ld7702.i, 1
  %cmp7708.i = icmp eq i8 %290, 0
  %.val3110 = load i32, ptr inttoptr (i64 4586358284 to ptr), align 4
  %.val3111 = load i32, ptr inttoptr (i64 4586358234 to ptr), align 2
  %cnd7724.i.in = select i1 %cmp7708.i, i32 %.val3110, i32 %.val3111
  store i32 %cnd7724.i.in, ptr inttoptr (i64 4586358292 to ptr), align 4
  store i32 %cnd7724.i.in, ptr inttoptr (i64 4586358296 to ptr), align 8
  store i32 0, ptr inttoptr (i64 4586358301 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586358300 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4586358305 to ptr), align 1
  %ld7752.i = load i8, ptr inttoptr (i64 4586357556 to ptr), align 4
  %291 = and i8 %ld7752.i, 1
  %cmp7755.i.not = icmp eq i8 %291, 0
  br i1 %cmp7755.i.not, label %ifend7840.i, label %ifend7799.i

ifend7799.i:                                      ; preds = %t_end7530.i
  %ld7761.i = load i32, ptr inttoptr (i64 4586358292 to ptr), align 4
  store i32 %ld7761.i, ptr inttoptr (i64 4586358301 to ptr), align 1
  store i32 %ld7761.i, ptr inttoptr (i64 4586358306 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358300 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586358305 to ptr), align 1
  br label %ifend7840.i

ifend7840.i:                                      ; preds = %t_end7530.i, %ifend7799.i
  %ld7842.i = load i32, ptr inttoptr (i64 4586358301 to ptr), align 1
  store i32 %ld7842.i, ptr inttoptr (i64 4586358310 to ptr), align 2
  store i32 %ld7842.i, ptr inttoptr (i64 4586358314 to ptr), align 2
  %ld7862.i = load i8, ptr inttoptr (i64 4586358180 to ptr), align 4
  %292 = and i8 %ld7862.i, 1
  %cmp7868.i = icmp eq i8 %292, 0
  %.3036 = select i1 %cmp7868.i, ptr inttoptr (i64 4586358170 to ptr), ptr inttoptr (i64 4586358310 to ptr)
  %cnd7884.i.in = load i32, ptr %.3036, align 2
  store i32 %cnd7884.i.in, ptr inttoptr (i64 4586358318 to ptr), align 2
  store i32 %cnd7884.i.in, ptr inttoptr (i64 4586358322 to ptr), align 2
  %ld7902.i = load i8, ptr inttoptr (i64 4586357570 to ptr), align 2
  %293 = and i8 %ld7902.i, 1
  %cmp7905.i.not = icmp eq i8 %293, 0
  br i1 %cmp7905.i.not, label %ifend7990.i, label %then7908.i

then7908.i:                                       ; preds = %ifend7840.i
  %ld7911.i = load i32, ptr inttoptr (i64 4586358318 to ptr), align 2
  %cmp7919.i.not = icmp eq i64 %component_id_id1947.i.1, 0
  %cmp7932.i.not = icmp eq i32 %vid1947.i.1, %ld7911.i
  %or.cond3037 = select i1 %cmp7919.i.not, i1 true, i1 %cmp7932.i.not
  br i1 %or.cond3037, label %ifend7949.i, label %then7938.i

then7938.i:                                       ; preds = %then7908.i
  %z7928.i = zext i32 %ld7911.i to i64
  %z7925.i = zext i32 %vid1947.i.1 to i64
  store i64 %component_id_id1947.i.1, ptr inttoptr (i64 4476665896 to ptr), align 8
  store i64 187, ptr inttoptr (i64 4476665904 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4476665912 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665920 to ptr), align 64
  store i64 %component_top_id_id1947.i.1, ptr inttoptr (i64 4476665928 to ptr), align 8
  store i64 4811601840093037108, ptr inttoptr (i64 4476665936 to ptr), align 16
  store i64 132, ptr inttoptr (i64 4476665960 to ptr), align 8
  store i64 %z7925.i, ptr inttoptr (i64 4476665944 to ptr), align 8
  store i64 %z7928.i, ptr inttoptr (i64 4476665952 to ptr), align 32
  br label %ifend7949.i

ifend7949.i:                                      ; preds = %then7908.i, %then7938.i
  %op7958.i2932 = or i32 %ld7911.i, %vid1947.i.1
  store i32 %ld7911.i, ptr inttoptr (i64 4586358683 to ptr), align 1
  store i32 %ld7911.i, ptr inttoptr (i64 4586358703 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586358682 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358702 to ptr), align 2
  br label %ifend7990.i

ifend7990.i:                                      ; preds = %ifend7840.i, %ifend7949.i
  %vid1947.i.2 = phi i32 [ %op7958.i2932, %ifend7949.i ], [ %vid1947.i.1, %ifend7840.i ]
  %component_id_id1947.i.2 = phi i64 [ 187, %ifend7949.i ], [ %component_id_id1947.i.1, %ifend7840.i ]
  %component_top_id_id1947.i.2 = phi i64 [ 4811601840093037108, %ifend7949.i ], [ %component_top_id_id1947.i.1, %ifend7840.i ]
  %ld7992.i = load i32, ptr inttoptr (i64 4586357821 to ptr), align 1
  store i32 %ld7992.i, ptr inttoptr (i64 4586358326 to ptr), align 2
  store i32 %ld7992.i, ptr inttoptr (i64 4586358330 to ptr), align 2
  %ld8012.i = load i32, ptr inttoptr (i64 4586358326 to ptr), align 2
  %ld8018.i = load i32, ptr inttoptr (i64 4586357440 to ptr), align 64
  %add.narrowed2933 = add i32 %ld8018.i, %ld8012.i
  %add.narrowed.overflow2934 = icmp ult i32 %add.narrowed2933, %ld8012.i
  store i32 %add.narrowed2933, ptr inttoptr (i64 4586358334 to ptr), align 2
  store i32 %add.narrowed2933, ptr inttoptr (i64 4586358338 to ptr), align 2
  %t8061.i = zext i1 %add.narrowed.overflow2934 to i8
  store i8 %t8061.i, ptr inttoptr (i64 4586359012 to ptr), align 4
  %ld8063.i = load i32, ptr inttoptr (i64 4586357158 to ptr), align 2
  %ld8067.i = load i32, ptr inttoptr (i64 4586358334 to ptr), align 2
  %op8072.i2935 = and i32 %ld8067.i, %ld8063.i
  store i32 %op8072.i2935, ptr inttoptr (i64 4586358342 to ptr), align 2
  store i32 %op8072.i2935, ptr inttoptr (i64 4586358346 to ptr), align 2
  %ld8091.i = load i8, ptr inttoptr (i64 4586357596 to ptr), align 4
  %294 = and i8 %ld8091.i, 1
  %cmp8097.i = icmp eq i8 %294, 0
  %.3038 = select i1 %cmp8097.i, ptr inttoptr (i64 4586358342 to ptr), ptr inttoptr (i64 4586357448 to ptr)
  %cnd8113.i.in = load i32, ptr %.3038, align 2
  store i32 %cnd8113.i.in, ptr inttoptr (i64 4586358350 to ptr), align 2
  store i32 %cnd8113.i.in, ptr inttoptr (i64 4586358354 to ptr), align 2
  %ld8131.i = load i8, ptr inttoptr (i64 4586357600 to ptr), align 32
  %295 = and i8 %ld8131.i, 1
  %cmp8137.i = icmp eq i8 %295, 0
  br i1 %cmp8137.i, label %t_end8142.i, label %t_else8141.i

t_else8141.i:                                     ; preds = %ifend7990.i
  %ld8144.i = load i32, ptr inttoptr (i64 4586358350 to ptr), align 2
  br label %t_end8142.i

t_end8142.i:                                      ; preds = %ifend7990.i, %t_else8141.i
  %cnd8148.i = phi i32 [ %ld8144.i, %t_else8141.i ], [ 0, %ifend7990.i ]
  store i32 %cnd8148.i, ptr inttoptr (i64 4586358358 to ptr), align 2
  store i32 %cnd8148.i, ptr inttoptr (i64 4586358362 to ptr), align 2
  %ld8166.i = load i32, ptr inttoptr (i64 4586358358 to ptr), align 2
  %ld8170.i = load i32, ptr inttoptr (i64 4586357613 to ptr), align 1
  %op8175.i2936 = or i32 %ld8170.i, %ld8166.i
  store i32 %op8175.i2936, ptr inttoptr (i64 4586358366 to ptr), align 2
  store i32 %op8175.i2936, ptr inttoptr (i64 4586358370 to ptr), align 2
  %ld8194.i = load i32, ptr inttoptr (i64 4586358366 to ptr), align 2
  store i32 %ld8194.i, ptr inttoptr (i64 4586358374 to ptr), align 2
  store i32 %ld8194.i, ptr inttoptr (i64 4586358378 to ptr), align 2
  %ld8214.i = load i32, ptr inttoptr (i64 4586357821 to ptr), align 1
  store i32 %ld8214.i, ptr inttoptr (i64 4586358382 to ptr), align 2
  store i32 %ld8214.i, ptr inttoptr (i64 4586358386 to ptr), align 2
  %ld8234.i = load i32, ptr inttoptr (i64 4586358382 to ptr), align 2
  %ld8238.i = load i32, ptr inttoptr (i64 4586357780 to ptr), align 4
  %cmp8241.i = icmp ult i32 %ld8234.i, %ld8238.i
  %t8244.i = zext i1 %cmp8241.i to i8
  store i8 %t8244.i, ptr inttoptr (i64 4586358390 to ptr), align 2
  store i8 %t8244.i, ptr inttoptr (i64 4586358391 to ptr), align 1
  %ld8260.i = load i32, ptr inttoptr (i64 4586358382 to ptr), align 2
  %ld8264.i = load i32, ptr inttoptr (i64 4586357780 to ptr), align 4
  %cmp8271.i = icmp slt i32 %ld8260.i, %ld8264.i
  %t8274.i = zext i1 %cmp8271.i to i8
  store i8 %t8274.i, ptr inttoptr (i64 4586358392 to ptr), align 8
  store i8 %t8274.i, ptr inttoptr (i64 4586358393 to ptr), align 1
  %ld8290.i = load i8, ptr inttoptr (i64 4586357530 to ptr), align 2
  %296 = and i8 %ld8290.i, 1
  %cmp8296.i = icmp eq i8 %296, 0
  %.val3112 = load i8, ptr inttoptr (i64 4586358392 to ptr), align 8
  %.val3113 = load i8, ptr inttoptr (i64 4586358390 to ptr), align 2
  %cnd8312.i.in.in = select i1 %cmp8296.i, i8 %.val3112, i8 %.val3113
  %cnd8312.i.in = and i8 %cnd8312.i.in.in, 1
  store i8 %cnd8312.i.in, ptr inttoptr (i64 4586358394 to ptr), align 2
  store i8 %cnd8312.i.in, ptr inttoptr (i64 4586358395 to ptr), align 1
  %ld8330.i = load i32, ptr inttoptr (i64 4586358382 to ptr), align 2
  %ld8334.i = load i32, ptr inttoptr (i64 4586357780 to ptr), align 4
  %cmp8339.i = icmp eq i32 %ld8330.i, %ld8334.i
  %t8342.i = zext i1 %cmp8339.i to i8
  store i8 %t8342.i, ptr inttoptr (i64 4586358396 to ptr), align 4
  store i8 %t8342.i, ptr inttoptr (i64 4586358397 to ptr), align 1
  %ld8358.i = load i8, ptr inttoptr (i64 4586357532 to ptr), align 4
  %297 = and i8 %ld8358.i, 1
  %cmp8364.i = icmp eq i8 %297, 0
  %.3281 = select i1 %cmp8364.i, i8 1, i8 3
  %.val3284 = load i8, ptr inttoptr (i64 4586358396 to ptr), align 4
  %.val3285 = load i8, ptr inttoptr (i64 4586358394 to ptr), align 2
  %ld8375.i = select i1 %cmp8364.i, i8 %.val3284, i8 %.val3285
  %298 = and i8 %ld8375.i, %.3281
  store i8 %298, ptr inttoptr (i64 4586358398 to ptr), align 2
  store i8 %298, ptr inttoptr (i64 4586358399 to ptr), align 1
  %ld8398.i = load i8, ptr inttoptr (i64 4586357528 to ptr), align 8
  %ld8402.i = load i8, ptr inttoptr (i64 4586358398 to ptr), align 2
  %299 = xor i8 %ld8402.i, %ld8398.i
  %op8407.i2937 = and i8 %299, 1
  store i8 %op8407.i2937, ptr inttoptr (i64 4586358400 to ptr), align 128
  store i8 %op8407.i2937, ptr inttoptr (i64 4586358401 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586358403 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586358402 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4586358404 to ptr), align 4
  %ld8436.i = load i8, ptr inttoptr (i64 4586357610 to ptr), align 2
  %300 = and i8 %ld8436.i, 1
  %cmp8439.i.not = icmp eq i8 %300, 0
  br i1 %cmp8439.i.not, label %ifend8524.i, label %ifend8483.i

ifend8483.i:                                      ; preds = %t_end8142.i
  %ld8445.i = load i8, ptr inttoptr (i64 4586358400 to ptr), align 128
  %301 = and i8 %ld8445.i, 1
  store i8 %301, ptr inttoptr (i64 4586358403 to ptr), align 1
  store i8 %301, ptr inttoptr (i64 4586358405 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586358402 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358404 to ptr), align 4
  br label %ifend8524.i

ifend8524.i:                                      ; preds = %t_end8142.i, %ifend8483.i
  %ld8526.i = load i8, ptr inttoptr (i64 4586357600 to ptr), align 32
  %ld8530.i = load i8, ptr inttoptr (i64 4586358403 to ptr), align 1
  %302 = or i8 %ld8530.i, %ld8526.i
  %op8535.i2938 = and i8 %302, 1
  store i8 %op8535.i2938, ptr inttoptr (i64 4586358406 to ptr), align 2
  store i8 %op8535.i2938, ptr inttoptr (i64 4586358407 to ptr), align 1
  %ld8554.i = load i8, ptr inttoptr (i64 4586358406 to ptr), align 2
  %303 = and i8 %ld8554.i, 1
  store i8 %303, ptr inttoptr (i64 4586358408 to ptr), align 8
  store i8 %303, ptr inttoptr (i64 4586358409 to ptr), align 1
  %ld8574.i = load i8, ptr inttoptr (i64 4586358408 to ptr), align 8
  %304 = and i8 %ld8574.i, 1
  %cmp8580.i = icmp eq i8 %304, 0
  %.3040 = select i1 %cmp8580.i, ptr inttoptr (i64 4586357232 to ptr), ptr inttoptr (i64 4586358374 to ptr)
  %cnd8596.i.in = load i32, ptr %.3040, align 2
  store i32 %cnd8596.i.in, ptr inttoptr (i64 4586358410 to ptr), align 2
  store i32 %cnd8596.i.in, ptr inttoptr (i64 4586358414 to ptr), align 2
  %ld8614.i = load i32, ptr inttoptr (i64 4586357821 to ptr), align 1
  store i32 %ld8614.i, ptr inttoptr (i64 4586358418 to ptr), align 2
  store i32 %ld8614.i, ptr inttoptr (i64 4586358422 to ptr), align 2
  %ld8634.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8639.i = load i8, ptr inttoptr (i64 4586357480 to ptr), align 8
  %305 = and i8 %ld8639.i, 31
  %m8641.i = zext nneg i8 %305 to i32
  %asr.i = ashr i32 %ld8634.i, %m8641.i
  store i32 %asr.i, ptr inttoptr (i64 4586358426 to ptr), align 2
  store i32 %asr.i, ptr inttoptr (i64 4586358430 to ptr), align 2
  %ld8663.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8667.i = load i8, ptr inttoptr (i64 4586357480 to ptr), align 8
  %306 = and i8 %ld8667.i, 31
  %m8669.i = zext nneg i8 %306 to i32
  %shr8673.i = lshr i32 %ld8663.i, %m8669.i
  store i32 %shr8673.i, ptr inttoptr (i64 4586358434 to ptr), align 2
  store i32 %shr8673.i, ptr inttoptr (i64 4586358438 to ptr), align 2
  %ld8692.i = load i8, ptr inttoptr (i64 4586357492 to ptr), align 4
  %307 = and i8 %ld8692.i, 1
  %cmp8698.i = icmp eq i8 %307, 0
  %.val3114 = load i32, ptr inttoptr (i64 4586358434 to ptr), align 2
  %.val3115 = load i32, ptr inttoptr (i64 4586358426 to ptr), align 2
  %cnd8714.i.in = select i1 %cmp8698.i, i32 %.val3114, i32 %.val3115
  store i32 %cnd8714.i.in, ptr inttoptr (i64 4586358442 to ptr), align 2
  store i32 %cnd8714.i.in, ptr inttoptr (i64 4586358446 to ptr), align 2
  %ld8732.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8736.i = load i8, ptr inttoptr (i64 4586357480 to ptr), align 8
  %308 = and i8 %ld8736.i, 31
  %m8738.i = zext nneg i8 %308 to i32
  %shl8742.i = shl i32 %ld8732.i, %m8738.i
  store i32 %shl8742.i, ptr inttoptr (i64 4586358450 to ptr), align 2
  store i32 %shl8742.i, ptr inttoptr (i64 4586358454 to ptr), align 2
  %ld8761.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8765.i = load i32, ptr inttoptr (i64 4586357472 to ptr), align 32
  %op8770.i2939 = and i32 %ld8765.i, %ld8761.i
  store i32 %op8770.i2939, ptr inttoptr (i64 4586358458 to ptr), align 2
  store i32 %op8770.i2939, ptr inttoptr (i64 4586358462 to ptr), align 2
  %ld8789.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8793.i = load i32, ptr inttoptr (i64 4586357472 to ptr), align 32
  %op8798.i2940 = or i32 %ld8793.i, %ld8789.i
  store i32 %op8798.i2940, ptr inttoptr (i64 4586358466 to ptr), align 2
  store i32 %op8798.i2940, ptr inttoptr (i64 4586358470 to ptr), align 2
  %ld8817.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %309 = and i8 %ld8817.i, 1
  %cmp8823.i = icmp eq i8 %309, 0
  %.val3116 = load i32, ptr inttoptr (i64 4586358466 to ptr), align 2
  %.val3117 = load i32, ptr inttoptr (i64 4586358458 to ptr), align 2
  %cnd8839.i.in = select i1 %cmp8823.i, i32 %.val3116, i32 %.val3117
  store i32 %cnd8839.i.in, ptr inttoptr (i64 4586358474 to ptr), align 2
  store i32 %cnd8839.i.in, ptr inttoptr (i64 4586358478 to ptr), align 2
  %ld8857.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8861.i = load i32, ptr inttoptr (i64 4586357472 to ptr), align 32
  %op8866.i2941 = xor i32 %ld8861.i, %ld8857.i
  store i32 %op8866.i2941, ptr inttoptr (i64 4586358482 to ptr), align 2
  store i32 %op8866.i2941, ptr inttoptr (i64 4586358486 to ptr), align 2
  %ld8885.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %310 = and i8 %ld8885.i, 1
  %cmp8891.i = icmp eq i8 %310, 0
  %.val3118 = load i32, ptr inttoptr (i64 4586358482 to ptr), align 2
  %.val3119 = load i32, ptr inttoptr (i64 4586358442 to ptr), align 2
  %cnd8907.i.in = select i1 %cmp8891.i, i32 %.val3118, i32 %.val3119
  store i32 %cnd8907.i.in, ptr inttoptr (i64 4586358490 to ptr), align 2
  store i32 %cnd8907.i.in, ptr inttoptr (i64 4586358494 to ptr), align 2
  %ld8925.i = load i8, ptr inttoptr (i64 4586357538 to ptr), align 2
  %311 = and i8 %ld8925.i, 1
  %cmp8931.i = icmp eq i8 %311, 0
  %.val3120 = load i32, ptr inttoptr (i64 4586358490 to ptr), align 2
  %.val3121 = load i32, ptr inttoptr (i64 4586358474 to ptr), align 2
  %cnd8947.i.in = select i1 %cmp8931.i, i32 %.val3120, i32 %.val3121
  store i32 %cnd8947.i.in, ptr inttoptr (i64 4586358498 to ptr), align 2
  store i32 %cnd8947.i.in, ptr inttoptr (i64 4586358502 to ptr), align 2
  %ld8965.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8969.i = load i32, ptr inttoptr (i64 4586357472 to ptr), align 32
  %cmp8972.i = icmp ult i32 %ld8965.i, %ld8969.i
  %t8975.i = zext i1 %cmp8972.i to i8
  store i8 %t8975.i, ptr inttoptr (i64 4586358506 to ptr), align 2
  store i8 %t8975.i, ptr inttoptr (i64 4586358507 to ptr), align 1
  %ld8991.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8995.i = load i32, ptr inttoptr (i64 4586357472 to ptr), align 32
  %cmp9004.i = icmp slt i32 %ld8991.i, %ld8995.i
  %t9007.i = zext i1 %cmp9004.i to i8
  store i8 %t9007.i, ptr inttoptr (i64 4586358508 to ptr), align 4
  store i8 %t9007.i, ptr inttoptr (i64 4586358509 to ptr), align 1
  %ld9023.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %312 = and i8 %ld9023.i, 1
  %cmp9029.i = icmp eq i8 %312, 0
  %.val3122 = load i8, ptr inttoptr (i64 4586358508 to ptr), align 4
  %.val3123 = load i8, ptr inttoptr (i64 4586358506 to ptr), align 2
  %cnd9045.i.in.in = select i1 %cmp9029.i, i8 %.val3122, i8 %.val3123
  %cnd9045.i.in = and i8 %cnd9045.i.in.in, 1
  %t9047.i = zext nneg i8 %cnd9045.i.in to i32
  store i32 %t9047.i, ptr inttoptr (i64 4586358510 to ptr), align 2
  store i32 %t9047.i, ptr inttoptr (i64 4586358514 to ptr), align 2
  %ld9063.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9069.i = load i32, ptr inttoptr (i64 4586357472 to ptr), align 32
  %add.narrowed2942 = add i32 %ld9069.i, %ld9063.i
  %add.narrowed.overflow2943 = icmp ult i32 %add.narrowed2942, %ld9063.i
  store i32 %add.narrowed2942, ptr inttoptr (i64 4586358518 to ptr), align 2
  store i32 %add.narrowed2942, ptr inttoptr (i64 4586358522 to ptr), align 2
  %t9112.i = zext i1 %add.narrowed.overflow2943 to i8
  store i8 %t9112.i, ptr inttoptr (i64 4586359008 to ptr), align 32
  %ld9114.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %313 = and i8 %ld9114.i, 1
  %cmp9120.i = icmp eq i8 %313, 0
  %.val3124 = load i32, ptr inttoptr (i64 4586358518 to ptr), align 2
  %.val3125 = load i32, ptr inttoptr (i64 4586358450 to ptr), align 2
  %cnd9136.i.in = select i1 %cmp9120.i, i32 %.val3124, i32 %.val3125
  store i32 %cnd9136.i.in, ptr inttoptr (i64 4586358526 to ptr), align 2
  store i32 %cnd9136.i.in, ptr inttoptr (i64 4586358530 to ptr), align 2
  %ld9154.i = load i8, ptr inttoptr (i64 4586357538 to ptr), align 2
  %314 = and i8 %ld9154.i, 1
  %cmp9160.i = icmp eq i8 %314, 0
  %.val3126 = load i32, ptr inttoptr (i64 4586358526 to ptr), align 2
  %.val3127 = load i32, ptr inttoptr (i64 4586358510 to ptr), align 2
  %cnd9176.i.in = select i1 %cmp9160.i, i32 %.val3126, i32 %.val3127
  store i32 %cnd9176.i.in, ptr inttoptr (i64 4586358534 to ptr), align 2
  store i32 %cnd9176.i.in, ptr inttoptr (i64 4586358538 to ptr), align 2
  %ld9194.i = load i8, ptr inttoptr (i64 4586357540 to ptr), align 4
  %315 = and i8 %ld9194.i, 1
  %cmp9200.i = icmp eq i8 %315, 0
  %.val3128 = load i32, ptr inttoptr (i64 4586358534 to ptr), align 2
  %.val3129 = load i32, ptr inttoptr (i64 4586358498 to ptr), align 2
  %cnd9216.i.in = select i1 %cmp9200.i, i32 %.val3128, i32 %.val3129
  store i32 %cnd9216.i.in, ptr inttoptr (i64 4586358542 to ptr), align 2
  store i32 %cnd9216.i.in, ptr inttoptr (i64 4586358546 to ptr), align 2
  %ld9234.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9238.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %op9243.i2944 = and i32 %ld9238.i, %ld9234.i
  store i32 %op9243.i2944, ptr inttoptr (i64 4586358550 to ptr), align 2
  store i32 %op9243.i2944, ptr inttoptr (i64 4586358554 to ptr), align 2
  %ld9262.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9266.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %op9271.i2945 = or i32 %ld9266.i, %ld9262.i
  store i32 %op9271.i2945, ptr inttoptr (i64 4586358558 to ptr), align 2
  store i32 %op9271.i2945, ptr inttoptr (i64 4586358562 to ptr), align 2
  %ld9290.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %316 = and i8 %ld9290.i, 1
  %cmp9296.i = icmp eq i8 %316, 0
  %.val3130 = load i32, ptr inttoptr (i64 4586358558 to ptr), align 2
  %.val3131 = load i32, ptr inttoptr (i64 4586358550 to ptr), align 2
  %cnd9312.i.in = select i1 %cmp9296.i, i32 %.val3130, i32 %.val3131
  store i32 %cnd9312.i.in, ptr inttoptr (i64 4586358566 to ptr), align 2
  store i32 %cnd9312.i.in, ptr inttoptr (i64 4586358570 to ptr), align 2
  %ld9330.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9335.i = load i8, ptr inttoptr (i64 4586357796 to ptr), align 4
  %317 = and i8 %ld9335.i, 31
  %m9337.i = zext nneg i8 %317 to i32
  %asr9343.i = ashr i32 %ld9330.i, %m9337.i
  store i32 %asr9343.i, ptr inttoptr (i64 4586358574 to ptr), align 2
  store i32 %asr9343.i, ptr inttoptr (i64 4586358578 to ptr), align 2
  %ld9362.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9366.i = load i8, ptr inttoptr (i64 4586357796 to ptr), align 4
  %318 = and i8 %ld9366.i, 31
  %m9368.i = zext nneg i8 %318 to i32
  %shr9372.i = lshr i32 %ld9362.i, %m9368.i
  store i32 %shr9372.i, ptr inttoptr (i64 4586358582 to ptr), align 2
  store i32 %shr9372.i, ptr inttoptr (i64 4586358586 to ptr), align 2
  %ld9391.i = load i8, ptr inttoptr (i64 4586357492 to ptr), align 4
  %319 = and i8 %ld9391.i, 1
  %cmp9397.i = icmp eq i8 %319, 0
  %.val3132 = load i32, ptr inttoptr (i64 4586358582 to ptr), align 2
  %.val3133 = load i32, ptr inttoptr (i64 4586358574 to ptr), align 2
  %cnd9413.i.in = select i1 %cmp9397.i, i32 %.val3132, i32 %.val3133
  store i32 %cnd9413.i.in, ptr inttoptr (i64 4586358590 to ptr), align 2
  store i32 %cnd9413.i.in, ptr inttoptr (i64 4586358594 to ptr), align 2
  %ld9431.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9435.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %op9440.i2946 = xor i32 %ld9435.i, %ld9431.i
  store i32 %op9440.i2946, ptr inttoptr (i64 4586358598 to ptr), align 2
  store i32 %op9440.i2946, ptr inttoptr (i64 4586358602 to ptr), align 2
  %ld9459.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %320 = and i8 %ld9459.i, 1
  %cmp9465.i = icmp eq i8 %320, 0
  %.val3134 = load i32, ptr inttoptr (i64 4586358598 to ptr), align 2
  %.val3135 = load i32, ptr inttoptr (i64 4586358590 to ptr), align 2
  %cnd9481.i.in = select i1 %cmp9465.i, i32 %.val3134, i32 %.val3135
  store i32 %cnd9481.i.in, ptr inttoptr (i64 4586358606 to ptr), align 2
  store i32 %cnd9481.i.in, ptr inttoptr (i64 4586358610 to ptr), align 2
  %ld9499.i = load i8, ptr inttoptr (i64 4586357538 to ptr), align 2
  %321 = and i8 %ld9499.i, 1
  %cmp9505.i = icmp eq i8 %321, 0
  %.val3136 = load i32, ptr inttoptr (i64 4586358606 to ptr), align 2
  %.val3137 = load i32, ptr inttoptr (i64 4586358566 to ptr), align 2
  %cnd9521.i.in = select i1 %cmp9505.i, i32 %.val3136, i32 %.val3137
  store i32 %cnd9521.i.in, ptr inttoptr (i64 4586358614 to ptr), align 2
  store i32 %cnd9521.i.in, ptr inttoptr (i64 4586358618 to ptr), align 2
  %ld9539.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9543.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %cmp9546.i = icmp ult i32 %ld9539.i, %ld9543.i
  %t9549.i = zext i1 %cmp9546.i to i8
  store i8 %t9549.i, ptr inttoptr (i64 4586358622 to ptr), align 2
  store i8 %t9549.i, ptr inttoptr (i64 4586358623 to ptr), align 1
  %ld9565.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9569.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %cmp9578.i = icmp slt i32 %ld9565.i, %ld9569.i
  %t9581.i = zext i1 %cmp9578.i to i8
  store i8 %t9581.i, ptr inttoptr (i64 4586358624 to ptr), align 32
  store i8 %t9581.i, ptr inttoptr (i64 4586358625 to ptr), align 1
  %ld9597.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %322 = and i8 %ld9597.i, 1
  %cmp9603.i = icmp eq i8 %322, 0
  %.val3138 = load i8, ptr inttoptr (i64 4586358624 to ptr), align 32
  %.val3139 = load i8, ptr inttoptr (i64 4586358622 to ptr), align 2
  %cnd9619.i.in.in = select i1 %cmp9603.i, i8 %.val3138, i8 %.val3139
  %cnd9619.i.in = and i8 %cnd9619.i.in.in, 1
  %t9621.i = zext nneg i8 %cnd9619.i.in to i32
  store i32 %t9621.i, ptr inttoptr (i64 4586358626 to ptr), align 2
  store i32 %t9621.i, ptr inttoptr (i64 4586358630 to ptr), align 2
  %ld9637.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9641.i = load i8, ptr inttoptr (i64 4586357798 to ptr), align 2
  %323 = and i8 %ld9641.i, 31
  %m9643.i = zext nneg i8 %323 to i32
  %shl9647.i = shl i32 %ld9637.i, %m9643.i
  store i32 %shl9647.i, ptr inttoptr (i64 4586358634 to ptr), align 2
  store i32 %shl9647.i, ptr inttoptr (i64 4586358638 to ptr), align 2
  %ld9666.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9672.i = load i32, ptr inttoptr (i64 4586357808 to ptr), align 16
  %add.narrowed2947 = add i32 %ld9672.i, %ld9666.i
  %add.narrowed.overflow2948 = icmp ult i32 %add.narrowed2947, %ld9666.i
  store i32 %add.narrowed2947, ptr inttoptr (i64 4586358642 to ptr), align 2
  store i32 %add.narrowed2947, ptr inttoptr (i64 4586358646 to ptr), align 2
  %t9715.i = zext i1 %add.narrowed.overflow2948 to i8
  store i8 %t9715.i, ptr inttoptr (i64 4586359007 to ptr), align 1
  %ld9717.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %324 = and i8 %ld9717.i, 1
  %cmp9723.i = icmp eq i8 %324, 0
  %.val3140 = load i32, ptr inttoptr (i64 4586358642 to ptr), align 2
  %.val3141 = load i32, ptr inttoptr (i64 4586358634 to ptr), align 2
  %cnd9739.i.in = select i1 %cmp9723.i, i32 %.val3140, i32 %.val3141
  store i32 %cnd9739.i.in, ptr inttoptr (i64 4586358650 to ptr), align 2
  store i32 %cnd9739.i.in, ptr inttoptr (i64 4586358654 to ptr), align 2
  %ld9757.i = load i8, ptr inttoptr (i64 4586357538 to ptr), align 2
  %325 = and i8 %ld9757.i, 1
  %cmp9763.i = icmp eq i8 %325, 0
  %.val3142 = load i32, ptr inttoptr (i64 4586358650 to ptr), align 2
  %.val3143 = load i32, ptr inttoptr (i64 4586358626 to ptr), align 2
  %cnd9779.i.in = select i1 %cmp9763.i, i32 %.val3142, i32 %.val3143
  store i32 %cnd9779.i.in, ptr inttoptr (i64 4586358658 to ptr), align 2
  store i32 %cnd9779.i.in, ptr inttoptr (i64 4586358662 to ptr), align 2
  %ld9797.i = load i8, ptr inttoptr (i64 4586357540 to ptr), align 4
  %326 = and i8 %ld9797.i, 1
  %cmp9803.i = icmp eq i8 %326, 0
  %.val3144 = load i32, ptr inttoptr (i64 4586358658 to ptr), align 2
  %.val3145 = load i32, ptr inttoptr (i64 4586358614 to ptr), align 2
  %cnd9819.i.in = select i1 %cmp9803.i, i32 %.val3144, i32 %.val3145
  store i32 %cnd9819.i.in, ptr inttoptr (i64 4586358666 to ptr), align 2
  store i32 %cnd9819.i.in, ptr inttoptr (i64 4586358670 to ptr), align 2
  %ld9837.i = load i8, ptr inttoptr (i64 4586357628 to ptr), align 4
  %327 = and i8 %ld9837.i, 1
  %cmp9843.i = icmp eq i8 %327, 0
  %.val3146 = load i32, ptr inttoptr (i64 4586358666 to ptr), align 2
  %.val3147 = load i32, ptr inttoptr (i64 4586358542 to ptr), align 2
  %cnd9859.i.in = select i1 %cmp9843.i, i32 %.val3146, i32 %.val3147
  store i32 %cnd9859.i.in, ptr inttoptr (i64 4586358674 to ptr), align 2
  store i32 %cnd9859.i.in, ptr inttoptr (i64 4586358678 to ptr), align 2
  %ld9877.i = load i8, ptr inttoptr (i64 4586357630 to ptr), align 2
  %328 = and i8 %ld9877.i, 1
  %cmp9880.i.not = icmp eq i8 %328, 0
  br i1 %cmp9880.i.not, label %mode_refresh.exit, label %then9883.i

then9883.i:                                       ; preds = %ifend8524.i
  %ld9886.i = load i32, ptr inttoptr (i64 4586358674 to ptr), align 2
  %cmp9894.i.not = icmp eq i64 %component_id_id1947.i.2, 0
  %cmp9907.i.not = icmp eq i32 %vid1947.i.2, %ld9886.i
  %or.cond3041 = select i1 %cmp9894.i.not, i1 true, i1 %cmp9907.i.not
  br i1 %or.cond3041, label %ifend9924.i, label %then9913.i

then9913.i:                                       ; preds = %then9883.i
  %z9903.i = zext i32 %ld9886.i to i64
  %z9900.i = zext i32 %vid1947.i.2 to i64
  store i64 %component_id_id1947.i.2, ptr inttoptr (i64 4476665896 to ptr), align 8
  store i64 105, ptr inttoptr (i64 4476665904 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4476665912 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665920 to ptr), align 64
  store i64 %component_top_id_id1947.i.2, ptr inttoptr (i64 4476665928 to ptr), align 8
  store i64 2255166157509330082, ptr inttoptr (i64 4476665936 to ptr), align 16
  store i64 132, ptr inttoptr (i64 4476665960 to ptr), align 8
  store i64 %z9900.i, ptr inttoptr (i64 4476665944 to ptr), align 8
  store i64 %z9903.i, ptr inttoptr (i64 4476665952 to ptr), align 32
  br label %ifend9924.i

ifend9924.i:                                      ; preds = %then9883.i, %then9913.i
  store i32 %ld9886.i, ptr inttoptr (i64 4586358683 to ptr), align 1
  store i32 %ld9886.i, ptr inttoptr (i64 4586358688 to ptr), align 32
  store i8 1, ptr inttoptr (i64 4586358682 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358687 to ptr), align 1
  br label %mode_refresh.exit

mode_refresh.exit:                                ; preds = %ifend8524.i, %ifend9924.i
  %ld9967.i = load i32, ptr inttoptr (i64 4586358683 to ptr), align 1
  %ld9971.i = load i32, ptr inttoptr (i64 4586358033 to ptr), align 1
  %op9976.i2949 = or i32 %ld9971.i, %ld9967.i
  store i32 %op9976.i2949, ptr inttoptr (i64 4586358707 to ptr), align 1
  store i32 %op9976.i2949, ptr inttoptr (i64 4586358711 to ptr), align 1
  %ld2.i953240 = load i64, ptr inttoptr (i64 4476649480 to ptr), align 8
  %cmp3241 = icmp eq i64 %ld2.i953240, %g.last_command_id.1
  br i1 %cmp3241, label %body20, label %ifend

body20:                                           ; preds = %mode_refresh.exit, %body20
  tail call void @nanosleep(i64 0, i64 1000000)
  %ld2.i95 = load i64, ptr inttoptr (i64 4476649480 to ptr), align 8
  %cmp = icmp eq i64 %ld2.i95, %g.last_command_id.1
  br i1 %cmp, label %body20, label %ifend

ifend:                                            ; preds = %body20, %mode_refresh.exit
  %ld2.i95.lcssa = phi i64 [ %ld2.i953240, %mode_refresh.exit ], [ %ld2.i95, %body20 ]
  store i64 %ld2.i95.lcssa, ptr inttoptr (i64 4476665880 to ptr), align 8
  %ld2.i81 = load i64, ptr inttoptr (i64 4476649472 to ptr), align 16384
  switch i64 %ld2.i81, label %loop16 [
    i64 0, label %case
    i64 3, label %case50
    i64 2, label %vector.body
  ]

vector.body:                                      ; preds = %ifend, %vector.body
  %index = phi i64 [ %index.next, %vector.body ], [ 0, %ifend ]
  %329 = shl nuw nsw i64 %index, 3
  %330 = getelementptr i8, ptr inttoptr (i64 4476698624 to ptr), i64 %329
  %331 = getelementptr i8, ptr inttoptr (i64 4477763584 to ptr), i64 %329
  %332 = getelementptr i8, ptr %331, i64 16
  %wide.load = load <2 x i64>, ptr %331, align 32
  %wide.load3290 = load <2 x i64>, ptr %332, align 16
  %333 = getelementptr i8, ptr %330, i64 16
  store <2 x i64> %wide.load, ptr %330, align 32
  store <2 x i64> %wide.load3290, ptr %333, align 16
  %index.next = add nuw i64 %index, 4
  %334 = icmp eq i64 %index.next, 1024
  br i1 %334, label %loop.loopexit, label %vector.body, !llvm.loop !0

case:                                             ; preds = %ifend
  %ld2.i379 = load i64, ptr inttoptr (i64 4476665864 to ptr), align 8
  store i64 1, ptr inttoptr (i64 4476665968 to ptr), align 16
  %ld2.i5269.i = load i64, ptr inttoptr (i64 4476665872 to ptr), align 16
  switch i64 %ld2.i5269.i, label %next9.i [
    i64 1, label %mode_run.exit
    i64 2, label %rhs.i1138
  ]

rhs.i1138:                                        ; preds = %case
  %op.i1140 = add i64 %g.cycle.0.ph, 1
  %cmp4.i = icmp sgt i64 %op.i1140, -1
  br i1 %cmp4.i, label %mode_run.exit, label %next9.i

next9.i:                                          ; preds = %case, %rhs.i1138
  %ld2.i5255.i = load i64, ptr inttoptr (i64 4476665896 to ptr), align 8
  %cmp12.i458.not = icmp eq i64 %ld2.i5255.i, 0
  br i1 %cmp12.i458.not, label %loop.i462.preheader, label %mode_run.exit

loop.i462.preheader:                              ; preds = %next9.i
  %ld2.i5230.i3255 = load i64, ptr inttoptr (i64 4476649480 to ptr), align 8
  %cmp22.i3256 = icmp eq i64 %ld2.i5230.i3255, %ld2.i95.lcssa
  %cmp36.i3257 = icmp sgt i64 %ld2.i379, %g.cycle.0.ph
  %or.cond30423258 = select i1 %cmp22.i3256, i1 %cmp36.i3257, i1 false
  br i1 %or.cond30423258, label %body.i465, label %mode_run.exit

loop.i462.loopexit:                               ; preds = %mode_refresh.exit.i, %rhs5197.i, %exit71.i
  %ld2.i5230.i = load i64, ptr inttoptr (i64 4476649480 to ptr), align 8
  %cmp22.i = icmp eq i64 %ld2.i5230.i, %ld2.i95.lcssa
  %cmp36.i = icmp sgt i64 %ld2.i379, %g.cycle.2.lcssa
  %or.cond3042 = select i1 %cmp22.i, i1 %cmp36.i, i1 false
  br i1 %or.cond3042, label %body.i465, label %mode_run.exit

body.i465:                                        ; preds = %loop.i462.preheader, %loop.i462.loopexit
  %g.cycle.13268 = phi i64 [ %g.cycle.2.lcssa, %loop.i462.loopexit ], [ %g.cycle.0.ph, %loop.i462.preheader ]
  %g.time_component_last.13267 = phi i64 [ %g.time_component_last.2.lcssa, %loop.i462.loopexit ], [ %g.time_component_last.0.ph, %loop.i462.preheader ]
  %speed.i.03266 = phi i64 [ %speed.i.1, %loop.i462.loopexit ], [ 1, %loop.i462.preheader ]
  %last_target_speed.i.03265 = phi i64 [ %last_target_speed.i.1, %loop.i462.loopexit ], [ 0, %loop.i462.preheader ]
  %nanos_per_cycle.i.03263 = phi i64 [ %qz5171.i, %loop.i462.loopexit ], [ 0, %loop.i462.preheader ]
  %burst_cycles.i.03262 = phi i64 [ %burst_cycles.i.1, %loop.i462.loopexit ], [ 1, %loop.i462.preheader ]
  %last_time.i.03261 = phi i64 [ %359, %loop.i462.loopexit ], [ 0, %loop.i462.preheader ]
  %orig_start_cycle.i.03260 = phi i64 [ %orig_start_cycle.i.1, %loop.i462.loopexit ], [ %g.cycle.0.ph, %loop.i462.preheader ]
  %original_start_time.i.03259 = phi i64 [ %original_start_time.i.1, %loop.i462.loopexit ], [ 0, %loop.i462.preheader ]
  %ld2.i5223.i = load i64, ptr inttoptr (i64 4476649488 to ptr), align 16
  %mmv.i = tail call i64 @llvm.smax.i64(i64 %ld2.i5223.i, i64 1)
  %cmp46.i.not = icmp eq i64 %mmv.i, %last_target_speed.i.03265
  br i1 %cmp46.i.not, label %ifend56.i, label %then49.i

then49.i:                                         ; preds = %body.i465
  %335 = tail call i64 @clock_gettime()
  %ld2.i5216.i = load i64, ptr inttoptr (i64 4476649488 to ptr), align 16
  %mmv54.i = tail call i64 @llvm.umin.i64(i64 %ld2.i5216.i, i64 10000000000000)
  br label %ifend56.i

ifend56.i:                                        ; preds = %body.i465, %then49.i
  %original_start_time.i.1 = phi i64 [ %335, %then49.i ], [ %original_start_time.i.03259, %body.i465 ]
  %orig_start_cycle.i.1 = phi i64 [ %g.cycle.13268, %then49.i ], [ %orig_start_cycle.i.03260, %body.i465 ]
  %last_time.i.1 = phi i64 [ %335, %then49.i ], [ %last_time.i.03261, %body.i465 ]
  %last_target_speed.i.1 = phi i64 [ %mmv.i, %then49.i ], [ %last_target_speed.i.03265, %body.i465 ]
  %speed.i.1 = phi i64 [ %mmv54.i, %then49.i ], [ %speed.i.03266, %body.i465 ]
  %op60.i = add i64 %g.cycle.13268, %burst_cycles.i.03262
  %mmv64.i = tail call i64 @llvm.smin.i64(i64 %ld2.i379, i64 %op60.i)
  %ld65.i = load i32, ptr inttoptr (i64 4586358997 to ptr), align 1
  %cmp74.i3242 = icmp slt i64 %g.cycle.13268, %mmv64.i, !annotation !7
  br i1 %cmp74.i3242, label %body70.i, label %exit71.i, !annotation !7

body70.i:                                         ; preds = %ifend56.i, %ifend5153.i
  %g.cycle.23245 = phi i64 [ %op5155.i, %ifend5153.i ], [ %g.cycle.13268, %ifend56.i ]
  %g.time_component_last.23244 = phi i64 [ %mmv112.i, %ifend5153.i ], [ %g.time_component_last.13267, %ifend56.i ]
  %__stv_2261.i.03243 = phi i32 [ %cnd4355.i.v, %ifend5153.i ], [ %ld65.i, %ifend56.i ]
  %op107.i = sub i64 %g.cycle.23245, %g.cycle.13268, !annotation !7
  %op109.i = mul i64 %op107.i, %nanos_per_cycle.i.03263, !annotation !7
  %op110.i = add i64 %op109.i, %last_time.i.1, !annotation !7
  %mmv112.i = tail call i64 @llvm.umax.i64(i64 %g.time_component_last.23244, i64 %op110.i), !annotation !7
  %op168.i = add i32 %__stv_2261.i.03243, 4
  %336 = and i32 %__stv_2261.i.03243, 536870911, !annotation !7
  %op231.i = zext nneg i32 %336 to i64, !annotation !7
  %pa.i495 = add nuw nsw i64 %op231.i, 5190797312, !annotation !7
  %p233.i = inttoptr i64 %pa.i495 to ptr, !annotation !7
  %ld234.i = load i32, ptr %p233.i, align 1, !annotation !7
  %z288.i = zext i32 %ld234.i to i64, !annotation !7
  %shr297.i = lshr i64 %z288.i, 20
  %shr306.i = lshr i64 %z288.i, 7, !annotation !7
  %t346.i = and i64 %shr306.i, 31
  %shl.i515 = and i32 %ld234.i, -4096
  %cmp389.i = icmp sgt i32 %ld234.i, -1, !annotation !7
  %z403.i521 = select i1 %cmp389.i, i64 0, i64 4294963200, !annotation !7
  %op411.i = or disjoint i64 %shr297.i, %z403.i521, !annotation !7
  %shl425.i = and i64 %shr306.i, 30, !annotation !7
  %t319.i = and i64 %shr297.i, 4064, !annotation !7
  %shl436.i = and i64 %shr297.i, 2016, !annotation !7
  %t310.i = shl nuw nsw i64 %shr306.i, 11, !annotation !7
  %shl447.i = and i64 %t310.i, 2048, !annotation !7
  %337 = or disjoint i64 %shl436.i, %shl425.i, !annotation !7
  %338 = or disjoint i64 %337, %shl447.i, !annotation !7
  %op462.i = or disjoint i64 %338, %z403.i521, !annotation !7
  %339 = or disjoint i64 %t319.i, %t346.i, !annotation !7
  %op503.i = or disjoint i64 %339, %z403.i521, !annotation !7
  %340 = lshr i32 %ld234.i, 20, !annotation !7
  %341 = and i32 %340, 2046, !annotation !7
  %shl564.i = zext nneg i32 %341 to i64, !annotation !7
  %t545.i = shl nuw nsw i64 %shr297.i, 11, !annotation !7
  %shl575.i = and i64 %t545.i, 2048, !annotation !7
  %z582.i = and i64 %z288.i, 1044480, !annotation !7
  %z596.i = select i1 %cmp389.i, i64 0, i64 4293918720, !annotation !7
  %op579.i = or disjoint i64 %z596.i, %z582.i, !annotation !7
  %op590.i = or disjoint i64 %op579.i, %shl564.i, !annotation !7
  %op604.i = or disjoint i64 %op590.i, %shl575.i, !annotation !7
  %342 = and i32 %ld234.i, 127
  %cmp659.i = icmp ne i32 %342, 103, !annotation !7
  %343 = and i32 %ld234.i, 111, !annotation !7
  %344 = icmp ne i32 %343, 3, !annotation !7
  %op679.i3016.not = and i1 %cmp659.i, %344, !annotation !7
  %cmp691.i.not = icmp eq i32 %342, 99, !annotation !7
  %cmp704.i.not = icmp eq i32 %342, 35, !annotation !7
  %345 = and i32 %ld234.i, 95, !annotation !7
  %op743.i3017.not = icmp eq i32 %345, 23, !annotation !7
  %cmp755.i.not = icmp eq i32 %342, 111, !annotation !7
  %346 = trunc nuw i64 %op604.i to i32, !annotation !7
  %347 = select i1 %cmp755.i.not, i32 %346, i32 0, !annotation !7
  %t803.i = select i1 %op743.i3017.not, i32 %shl.i515, i32 %347, !annotation !7
  %348 = trunc nuw i64 %op503.i to i32, !annotation !7
  %t827.i = select i1 %cmp704.i.not, i32 %348, i32 %t803.i, !annotation !7
  %349 = trunc nuw i64 %op462.i to i32, !annotation !7
  %t851.i = select i1 %cmp691.i.not, i32 %349, i32 %t827.i, !annotation !7
  %350 = zext i32 %t851.i to i64, !annotation !7
  %z889.i = select i1 %op679.i3016.not, i64 %350, i64 %op411.i, !annotation !7
  %z889.i.tr = trunc nuw i64 %z889.i to i32, !annotation !7
  %op909.i.narrow = add i32 %__stv_2261.i.03243, %z889.i.tr, !annotation !7
  %t1026.i = and i64 %z889.i, 31
  %shr1031.i.mask = and i64 %z288.i, 4261412864, !annotation !7
  %cmp1050.i = icmp eq i64 %shr1031.i.mask, 33554432, !annotation !7
  %351 = and i64 %z288.i, 1040187392, !annotation !7
  %cmp1065.i = icmp eq i64 %351, 0, !annotation !7
  %shr1083.i = lshr i64 %z288.i, 12, !annotation !7
  %t1106.i = and i64 %shr1083.i, 1
  %shr1111.i = lshr i64 %z288.i, 13, !annotation !7
  %t1117.i = and i64 %shr1111.i, 1
  %t1087.i = lshr i64 %z288.i, 14, !annotation !7
  %t1128.i = and i64 %t1087.i, 1
  %t1209.i = and i64 %shr1083.i, 3
  %t1264.i = xor i64 %t1128.i, 1
  %cmp1393.i = icmp eq i32 %342, 51, !annotation !7
  %op1406.i3018 = and i1 %cmp1393.i, %cmp1050.i, !annotation !7
  %cmp1467.i = icmp eq i32 %342, 3, !annotation !7
  %shl1494.i = select i1 %cmp704.i.not, i64 4, i64 0, !annotation !7
  %op1498.i = or disjoint i64 %t1209.i, %shl1494.i
  %op1511.i3019 = or i1 %cmp704.i.not, %cmp1467.i, !annotation !7
  %z1516.i661 = zext i1 %op1511.i3019 to i64, !annotation !7
  %shl1525.i = shl nuw nsw i64 %z1516.i661, %op1498.i, !annotation !7
  %352 = and i32 %ld234.i, 32, !annotation !7
  %cmp1658.i = icmp eq i32 %352, 0, !annotation !7
  %t1674.i = select i1 %cmp1658.i, i32 %op909.i.narrow, i32 %z889.i.tr, !annotation !7
  %vid1947.i422.0 = select i1 %op743.i3017.not, i32 %t1674.i, i32 0
  %cmp1719.i = icmp eq i32 %342, 103, !annotation !7
  %op1732.i3021 = or i1 %cmp1719.i, %cmp755.i.not, !annotation !7
  %z1744.i = zext i1 %op1732.i3021 to i64, !annotation !7
  %narrow3210 = select i1 %op1732.i3021, i1 true, i1 %op1406.i3018
  %vid1947.i422.1 = select i1 %op1732.i3021, i32 %op168.i, i32 %vid1947.i422.0
  %vid877.i419.0 = select i1 %cmp691.i.not, i32 %op909.i.narrow, i32 0
  %op1904.i3022 = and i1 %cmp1393.i, %cmp1065.i, !annotation !7
  %cmp1916.i = icmp eq i32 %342, 19, !annotation !7
  %op1929.i3023 = or i1 %cmp1916.i, %op1904.i3022, !annotation !7
  %narrow3211 = select i1 %op1929.i3023, i1 true, i1 %op743.i3017.not
  %353 = or i1 %narrow3210, %narrow3211, !annotation !7
  %354 = lshr i64 %z288.i, 5, !annotation !7
  %t2013.i = and i64 %354, 124
  %cmp2018.i.not = icmp ne i64 %t2013.i, 0, !annotation !7
  %355 = or i1 %cmp1467.i, %353, !annotation !7
  %356 = lshr i64 %z288.i, 18, !annotation !7
  %t2062.i = and i64 %356, 124
  %pa2070.i = sub nuw nsw i64 5055875324, %t2062.i, !annotation !7
  %p2071.i = inttoptr i64 %pa2070.i to ptr, !annotation !7
  %ld2072.i = load i32, ptr %p2071.i, align 4, !annotation !7
  %neg.i726 = sub i32 0, %ld2072.i
  %cmp2230.i = trunc i64 %shr1083.i to i1, !annotation !7
  %cnd2314.i.v.v = select i1 %cmp2230.i, i32 65535, i32 255
  %cmp2324.i = icmp eq i64 %t1117.i, 0, !annotation !7
  %cnd2314.i.v = select i1 %cmp2324.i, i32 %cnd2314.i.v.v, i32 -1, !annotation !7
  %t2340.i = and i32 %cnd2314.i.v, %ld2072.i, !annotation !7
  %357 = and i32 %ld2072.i, 31
  %358 = and i64 %z288.i, 1073741824, !annotation !7
  %cmp2395.i = icmp eq i64 %358, 0, !annotation !7
  %t2411.i = select i1 %cmp2395.i, i32 %ld2072.i, i32 %neg.i726, !annotation !7
  %t2430.i = and i64 %shr1111.i, 124
  %pa2438.i = sub nuw nsw i64 5055875324, %t2430.i, !annotation !7
  %p2439.i = inttoptr i64 %pa2438.i to ptr, !annotation !7
  %ld2440.i = load i32, ptr %p2439.i, align 4, !annotation !7
  %z2495.i = zext i32 %ld2440.i to i64, !annotation !7
  %cmp2878.i = icmp eq i64 %t1128.i, 0, !annotation !7
  br i1 %op1406.i3018, label %ifend2937.i.thread, label %ifend2937.i, !annotation !7

exit71.i:                                         ; preds = %ifend5153.i, %ifend56.i
  %__stv_2261.i.0.lcssa = phi i32 [ %ld65.i, %ifend56.i ], [ %cnd4355.i.v, %ifend5153.i ]
  %g.time_component_last.2.lcssa = phi i64 [ %g.time_component_last.13267, %ifend56.i ], [ %mmv112.i, %ifend5153.i ]
  %g.cycle.2.lcssa = phi i64 [ %g.cycle.13268, %ifend56.i ], [ %mmv64.i, %ifend5153.i ]
  store i32 %__stv_2261.i.0.lcssa, ptr inttoptr (i64 4586358997 to ptr), align 1
  store i64 %g.cycle.2.lcssa, ptr inttoptr (i64 4476665856 to ptr), align 32768
  %359 = tail call i64 @clock_gettime()
  %op5165.i = sub i64 %359, %last_time.i.1
  %bz5168.i = icmp eq i64 %burst_cycles.i.03262, 0
  %sb5169.i = tail call i64 @llvm.umax.i64(i64 %burst_cycles.i.03262, i64 1)
  %q5170.i = udiv i64 %op5165.i, %sb5169.i
  %qz5171.i = select i1 %bz5168.i, i64 0, i64 %q5170.i
  %cmp5175.i = icmp ugt i64 %op5165.i, 33000000
  %op5181.i = add i64 %burst_cycles.i.03262, -1
  %mmv5183.i = tail call i64 @llvm.smax.i64(i64 %op5181.i, i64 1)
  %op5186.i = add i64 %burst_cycles.i.03262, 1
  %burst_cycles.i.1 = select i1 %cmp5175.i, i64 %mmv5183.i, i64 %op5186.i
  %q.i1159.pn.in3249 = sub i64 %359, %original_start_time.i.1
  %q.i1159.pn3250 = udiv i64 %q.i1159.pn.in3249, 1000000
  %q6.i1163.pn.in3251 = mul i64 %q.i1159.pn3250, %speed.i.1
  %q6.i1163.pn3252 = udiv i64 %q6.i1163.pn.in3251, 1000000
  %run_target_cycle.i.03253 = add i64 %q6.i1163.pn3252, %orig_start_cycle.i.1
  %cmp5194.i3254 = icmp sgt i64 %g.cycle.2.lcssa, %run_target_cycle.i.03253
  br i1 %cmp5194.i3254, label %rhs5197.i, label %loop.i462.loopexit

ifend2937.i.thread:                               ; preds = %body70.i
  %cmp2251.i.not = icmp eq i32 %ld2072.i, 0, !annotation !7
  %z2127.i = zext i32 %ld2072.i to i64, !annotation !7
  %shr2130.i = lshr i64 %z2127.i, 31, !annotation !7
  %cmp2151.i.not = icmp eq i64 %shr2130.i, 0, !annotation !7
  %.not = select i1 %cmp2230.i, i1 true, i1 %cmp2151.i.not, !annotation !7
  %t2246.i = select i1 %.not, i32 %ld2072.i, i32 %neg.i726, !annotation !7
  %t1148.i = xor i64 %t1117.i, 1
  %op1157.i = and i64 %t1148.i, %shr1083.i, !annotation !7
  %cmp2179.i = icmp eq i64 %op1157.i, 0, !annotation !7
  %360 = select i1 %cmp2179.i, i1 true, i1 %cmp2151.i.not
  %op2173.i = select i1 %360, i64 0, i64 -4294967296
  %cnd2190.i = or disjoint i64 %op2173.i, %z2127.i
  %t1193.i = xor i64 %t1106.i, 1
  %op1181.i = or i64 %t1106.i, %t1117.i, !annotation !7
  %shr2498.i = lshr i64 %z2495.i, 31, !annotation !7
  %op2783.i = xor i64 %shr2498.i, %shr2130.i, !annotation !7
  %op2795.i = and i64 %op2783.i, %t1193.i, !annotation !7
  %cmp2806.i = icmp eq i64 %op2795.i, 0, !annotation !7
  %bz.i786 = icmp eq i32 %t2246.i, 0, !annotation !7
  %cmp2519.i.not = icmp eq i64 %shr2498.i, 0, !annotation !7
  %361 = select i1 %cmp2230.i, i1 true, i1 %cmp2519.i.not, !annotation !7
  %neg2601.i = sub i32 0, %ld2440.i
  %t2653.i = select i1 %361, i32 %ld2440.i, i32 %neg2601.i, !annotation !7
  %narrow3024 = tail call i32 @llvm.umax.i32(i32 %t2246.i, i32 1), !annotation !7
  %t2653.i.frozen = freeze i32 %t2653.i
  %narrow3024.frozen = freeze i32 %narrow3024
  %q.i788 = udiv i32 %t2653.i.frozen, %narrow3024.frozen
  %t2675.i = select i1 %bz.i786, i32 0, i32 %q.i788, !annotation !7
  %neg2686.i = sub i32 0, %t2675.i
  %cnd2820.i.v = select i1 %cmp2806.i, i32 %t2675.i, i32 %neg2686.i
  %narrow3025 = select i1 %cmp2251.i.not, i32 -1, i32 %cnd2820.i.v
  %op2747.i = and i64 %shr2498.i, %t1193.i, !annotation !7
  %cmp2758.i = icmp eq i64 %op2747.i, 0, !annotation !7
  %362 = mul i32 %q.i788, %narrow3024.frozen
  %.decomposed = sub i32 %t2653.i.frozen, %362
  %rz.i799.v = select i1 %bz.i786, i32 %t2653.i, i32 %.decomposed, !annotation !7
  %neg2725.i = sub i32 0, %rz.i799.v
  %cnd2772.i.v = select i1 %cmp2758.i, i32 %rz.i799.v, i32 %neg2725.i
  %cnd2868.i.v = select i1 %cmp2324.i, i32 %narrow3025, i32 %cnd2772.i.v
  %cmp2580.i = icmp eq i64 %op1181.i, 0, !annotation !7
  %cmp2547.i = icmp eq i64 %t1106.i, %t1117.i, !annotation !7
  %363 = select i1 %cmp2547.i, i1 true, i1 %cmp2519.i.not
  %op2541.i = select i1 %363, i64 0, i64 -4294967296
  %cnd2558.i = or disjoint i64 %op2541.i, %z2495.i
  %op2561.i = mul i64 %cnd2190.i, %cnd2558.i, !annotation !7
  %shr2567.i = lshr i64 %op2561.i, 32, !annotation !7
  %z2885.i = select i1 %cmp2580.i, i64 %op2561.i, i64 %shr2567.i, !annotation !7
  %364 = trunc i64 %z2885.i to i32, !annotation !7
  %t2894.i817 = select i1 %cmp2878.i, i32 %364, i32 %cnd2868.i.v, !annotation !7
  %t2972.i3059 = add i32 %ld2440.i, %z889.i.tr, !annotation !7
  br label %ifend3023.i.thread

ifend2937.i:                                      ; preds = %body70.i
  %t2972.i = add i32 %ld2440.i, %z889.i.tr, !annotation !7
  %t2972.i.fr = freeze i32 %t2972.i
  switch i32 %342, label %ifend3023.i.thread [
    i32 35, label %ifend3023.i
    i32 3, label %ifend3023.i
  ]

ifend3023.i:                                      ; preds = %ifend2937.i, %ifend2937.i
  %365 = zext i32 %t2972.i.fr to i64, !annotation !7
  %cmp3060.i832 = icmp eq i32 %t2972.i.fr, -131060, !annotation !7
  %spec.select = select i1 %cmp3060.i832, i64 4294967296, i64 0
  br label %ifend3023.i.thread

ifend3023.i.thread:                               ; preds = %ifend2937.i.thread, %ifend2937.i, %ifend3023.i
  %vid1323.i400.03070 = phi i64 [ %365, %ifend3023.i ], [ 0, %ifend2937.i ], [ 0, %ifend2937.i.thread ]
  %vid1297.i405.030603069 = phi i32 [ 0, %ifend3023.i ], [ 0, %ifend2937.i ], [ %t2894.i817, %ifend2937.i.thread ]
  %t2972.i30613068 = phi i32 [ %t2972.i.fr, %ifend3023.i ], [ %t2972.i.fr, %ifend2937.i ], [ %t2972.i3059, %ifend2937.i.thread ]
  %366 = phi i64 [ %spec.select, %ifend3023.i ], [ 0, %ifend2937.i ], [ 0, %ifend2937.i.thread ]
  %z3066.i8363071 = zext i32 %t2340.i to i64
  %op3078.i = or disjoint i64 %366, %z3066.i8363071, !annotation !7
  %shr3089.i = lshr i64 %op3078.i, 31, !annotation !7
  %shr3135.i = lshr i64 %z3066.i8363071, 29, !annotation !7
  %m3143.i847 = and i32 %t2340.i, 536870911
  switch i64 %shr3089.i, label %ifend3194.i [
    i64 3, label %then3156.i
    i64 2, label %then3179.i
  ]

then3156.i:                                       ; preds = %ifend3023.i.thread
  %z3159.i = shl nuw nsw i64 %shr3135.i, 3, !annotation !7
  %op3164.i1074 = and i64 %z3159.i, 24, !annotation !7
  %pa3165.i = add nuw nsw i64 %op3164.i1074, 4586358869, !annotation !7
  br label %ifend3194.i.sink.split

then3179.i:                                       ; preds = %ifend3023.i.thread
  %t3139.i846 = shl nuw nsw i64 %shr3135.i, 3, !annotation !7
  %pa3188.i = or i64 %t3139.i846, 4586358757, !annotation !7
  br label %ifend3194.i.sink.split, !annotation !7

ifend3194.i.sink.split:                           ; preds = %then3179.i, %then3156.i
  %pa3165.i.sink = phi i64 [ %pa3165.i, %then3156.i ], [ %pa3188.i, %then3179.i ]
  %p3166.i = inttoptr i64 %pa3165.i.sink to ptr
  %z3168.i = zext nneg i32 %m3143.i847 to i64
  store i64 %z3168.i, ptr %p3166.i, align 1
  br label %ifend3194.i

ifend3194.i:                                      ; preds = %ifend3194.i.sink.split, %ifend3023.i.thread
  %ld3220.i = load i16, ptr inttoptr (i64 4480962608 to ptr), align 16, !annotation !7
  %367 = and i16 %ld3220.i, 4095, !annotation !7
  %ld3229.i = load i16, ptr inttoptr (i64 4480962610 to ptr), align 2
  %368 = and i16 %ld3229.i, 4095, !annotation !7
  %cmp3245.i.not = icmp ne i16 %367, %368, !annotation !7
  %cmp3212.i = icmp eq i64 %vid1323.i400.03070, 4294836232, !annotation !7
  %or.cond3043 = and i1 %cmp3212.i, %cmp3245.i.not, !annotation !7
  br i1 %or.cond3043, label %then3265.i, label %next3266.i, !annotation !7

then3265.i:                                       ; preds = %ifend3194.i
  %z3238.i849 = zext nneg i16 %367 to i64, !annotation !7
  %pa3270.i = add nuw nsw i64 %z3238.i849, 4480958512, !annotation !7
  %p3271.i = inttoptr i64 %pa3270.i to ptr, !annotation !7
  %ld3272.i = load i16, ptr %p3271.i, align 1, !annotation !7
  %369 = lshr i16 %ld3272.i, 8, !annotation !7
  %t3300.i = zext nneg i16 %369 to i64
  %op3306.i = add nuw nsw i16 %367, 8
  store i16 %op3306.i, ptr inttoptr (i64 4480962608 to ptr), align 16, !annotation !7
  %370 = shl i16 %ld3272.i, 8, !annotation !7
  %371 = and i16 %370, 256, !annotation !7
  %372 = or disjoint i16 %371, 1, !annotation !7
  %373 = shl nuw nsw i64 %t3300.i, 16
  br label %ifend3311.i, !annotation !7

next3266.i:                                       ; preds = %ifend3194.i
  %cmp3321.i = icmp ne i16 %367, %ld3229.i, !annotation !7
  %374 = zext i1 %cmp3321.i to i16, !annotation !7
  br label %ifend3311.i, !annotation !7

ifend3311.i:                                      ; preds = %next3266.i, %then3265.i
  %vid1398.i.0 = phi i16 [ %372, %then3265.i ], [ %374, %next3266.i ]
  %vid1402.i.0 = phi i64 [ %373, %then3265.i ], [ 0, %next3266.i ]
  %z3348.i = zext nneg i16 %vid1398.i.0 to i64
  %375 = shl nuw nsw i64 %vid1323.i400.03070, 3
  %376 = and i64 %375, 32
  %cnd3402.i = lshr i64 %mmv112.i, %376
  %377 = and i64 %vid1323.i400.03070, 8, !annotation !7
  %cmp3412.i = icmp eq i64 %377, 0, !annotation !7
  %z3422.i865 = or disjoint i64 %vid1402.i.0, %z3348.i, !annotation !7
  %cnd3426.i = select i1 %cmp3412.i, i64 %cnd3402.i, i64 %z3422.i865
  %378 = and i64 %vid1323.i400.03070, 4294901760, !annotation !7
  %op3450.i3026 = icmp eq i64 %378, 4294836224, !annotation !7
  %z3475.i = select i1 %op3450.i3026, i64 0, i64 %shl1525.i, !annotation !7
  %op3487.i = and i64 %vid1323.i400.03070, 536870911, !annotation !7
  %pa3489.i = add nuw nsw i64 %op3487.i, 5190797312, !annotation !7
  %p3490.i = inttoptr i64 %pa3489.i to ptr, !annotation !7
  %379 = and i64 %z3475.i, 4, !annotation !7
  %cmp3507.i.not = icmp eq i64 %379, 0, !annotation !7
  br i1 %cmp3507.i.not, label %ifend3538.i, label %then3510.i, !annotation !7

then3510.i:                                       ; preds = %ifend3311.i
  %ld3491.i = load i32, ptr %p3490.i, align 1, !annotation !7
  br label %ifend3538.i, !annotation !7

ifend3538.i:                                      ; preds = %ifend3311.i, %then3510.i
  %vid1461.i396.0 = phi i32 [ %ld3491.i, %then3510.i ], [ 0, %ifend3311.i ]
  %t3548.i = and i64 %z3475.i, 1
  %cmp3566.i.not = icmp eq i64 %t3548.i, 0, !annotation !7
  br i1 %cmp3566.i.not, label %ifend3599.i, label %then3569.i, !annotation !7

then3569.i:                                       ; preds = %ifend3538.i
  %ld3557.i = load i8, ptr %p3490.i, align 1, !annotation !7
  %380 = zext i8 %ld3557.i to i32, !annotation !7
  %op3580.i3027 = or i32 %vid1461.i396.0, %380, !annotation !7
  br label %ifend3599.i, !annotation !7

ifend3599.i:                                      ; preds = %ifend3538.i, %then3569.i
  %vid1461.i396.1 = phi i32 [ %op3580.i3027, %then3569.i ], [ %vid1461.i396.0, %ifend3538.i ]
  %381 = and i64 %z3475.i, 2, !annotation !7
  %cmp3653.i.not = icmp eq i64 %381, 0, !annotation !7
  br i1 %cmp3653.i.not, label %ifend3686.i, label %then3656.i, !annotation !7

then3656.i:                                       ; preds = %ifend3599.i
  %ld3644.i = load i16, ptr %p3490.i, align 1, !annotation !7
  %382 = zext i16 %ld3644.i to i32, !annotation !7
  %op3667.i3028 = or i32 %vid1461.i396.1, %382, !annotation !7
  br label %ifend3686.i, !annotation !7

ifend3686.i:                                      ; preds = %ifend3599.i, %then3656.i
  %vid1461.i396.2 = phi i32 [ %op3667.i3028, %then3656.i ], [ %vid1461.i396.1, %ifend3599.i ]
  %383 = and i64 %z3475.i, 16, !annotation !7
  %c3692.i.not = icmp eq i64 %383, 0, !annotation !7
  br i1 %c3692.i.not, label %ifend3709.i, label %then3693.i1058, !annotation !7

then3693.i1058:                                   ; preds = %ifend3686.i
  %t3708.i = trunc i32 %ld2072.i to i8, !annotation !7
  store i8 %t3708.i, ptr %p3490.i, align 1, !annotation !7
  br label %ifend3709.i, !annotation !7

ifend3709.i:                                      ; preds = %ifend3686.i, %then3693.i1058
  %384 = and i64 %z3475.i, 32, !annotation !7
  %c3715.i.not = icmp eq i64 %384, 0, !annotation !7
  br i1 %c3715.i.not, label %ifend3735.i, label %then3716.i, !annotation !7

then3716.i:                                       ; preds = %ifend3709.i
  %t3731.i = trunc i32 %t2340.i to i16, !annotation !7
  store i16 %t3731.i, ptr %p3490.i, align 1, !annotation !7
  store i16 0, ptr inttoptr (i64 5727668224 to ptr), align 2048, !annotation !7
  br label %ifend3735.i, !annotation !7

ifend3735.i:                                      ; preds = %ifend3709.i, %then3716.i
  %385 = and i64 %z3475.i, 64, !annotation !7
  %c3741.i.not = icmp eq i64 %385, 0, !annotation !7
  br i1 %c3741.i.not, label %ifend3759.i, label %then3742.i, !annotation !7

then3742.i:                                       ; preds = %ifend3735.i
  store i32 %t2340.i, ptr %p3490.i, align 1, !annotation !7
  store i32 0, ptr inttoptr (i64 5727668224 to ptr), align 2048, !annotation !7
  br label %ifend3759.i, !annotation !7

ifend3759.i:                                      ; preds = %ifend3735.i, %then3742.i
  br i1 %cmp1467.i, label %ifend4041.i.thread, label %ifend4041.i, !annotation !7

ifend4041.i.thread:                               ; preds = %ifend3759.i
  %386 = lshr i32 %vid1461.i396.2, 15, !annotation !7
  %387 = trunc nuw nsw i64 %t1264.i to i32, !annotation !7
  %388 = and i32 %386, %387, !annotation !7
  %389 = mul nuw nsw i32 %388, -65536, !annotation !7
  %390 = and i32 %vid1461.i396.2, 65535, !annotation !7
  %t3903.i = or disjoint i32 %389, %390
  %391 = lshr i32 %vid1461.i396.2, 7
  %392 = and i32 %391, 1, !annotation !7
  %z3817.i = zext nneg i32 %392 to i64, !annotation !7
  %op3824.i = and i64 %t1264.i, %z3817.i, !annotation !7
  %cmp3835.i = icmp eq i64 %op3824.i, 0, !annotation !7
  %cnd3845.i = select i1 %cmp3835.i, i32 0, i32 -256
  %393 = and i32 %vid1461.i396.2, 255, !annotation !7
  %op3871.i = or disjoint i32 %cnd3845.i, %393
  %cnd3925.i.v = select i1 %cmp2230.i, i32 %t3903.i, i32 %op3871.i
  %t3951.i = select i1 %cmp2324.i, i32 %cnd3925.i.v, i32 %vid1461.i396.2, !annotation !7
  %394 = trunc i64 %cnd3426.i to i32, !annotation !7
  %t4024.i = select i1 %op3450.i3026, i32 %394, i32 %t3951.i, !annotation !7
  %cmp4175.i3077 = icmp ult i32 %ld2440.i, %ld2072.i, !annotation !7
  %cmp4192.i3079 = icmp slt i32 %ld2440.i, %ld2072.i, !annotation !7
  %z4211.i10473080 = zext i1 %cmp4192.i3079 to i64, !annotation !7
  %z4215.i3081 = zext i1 %cmp4175.i3077 to i64, !annotation !7
  br label %ifend4315.i

ifend4041.i:                                      ; preds = %ifend3759.i
  %op4093.i = and i32 %t2972.i30613068, -2
  %cnd4119.i.v = select i1 %cmp1719.i, i32 %op4093.i, i32 0, !annotation !7
  %t4141.i = select i1 %cmp755.i.not, i32 %op909.i.narrow, i32 %cnd4119.i.v, !annotation !7
  %op4150.i = or i32 %t4141.i, %vid877.i419.0
  %cmp4175.i = icmp ult i32 %ld2440.i, %ld2072.i, !annotation !7
  %cmp4192.i = icmp slt i32 %ld2440.i, %ld2072.i, !annotation !7
  %z4211.i1047 = zext i1 %cmp4192.i to i64, !annotation !7
  %z4215.i = zext i1 %cmp4175.i to i64, !annotation !7
  br i1 %cmp691.i.not, label %then4287.i, label %ifend4315.i, !annotation !7

then4287.i:                                       ; preds = %ifend4041.i
  %cmp4231.i = icmp eq i32 %ld2440.i, %ld2072.i, !annotation !7
  %z4250.i1044 = zext i1 %cmp4231.i to i64, !annotation !7
  %cnd4220.i = select i1 %cmp2324.i, i64 %z4211.i1047, i64 %z4215.i
  %cnd4258.i = select i1 %cmp2878.i, i64 %z4250.i1044, i64 %cnd4220.i
  %op4269.i = xor i64 %cnd4258.i, %t1106.i, !annotation !7
  %395 = or i64 %op4269.i, %z1744.i, !annotation !7
  br label %ifend4315.i, !annotation !7

ifend4315.i:                                      ; preds = %ifend4041.i.thread, %ifend4041.i, %then4287.i
  %z4215.i3086 = phi i64 [ %z4215.i, %then4287.i ], [ %z4215.i, %ifend4041.i ], [ %z4215.i3081, %ifend4041.i.thread ]
  %z4211.i10473085 = phi i64 [ %z4211.i1047, %then4287.i ], [ %z4211.i1047, %ifend4041.i ], [ %z4211.i10473080, %ifend4041.i.thread ]
  %op4150.i3083 = phi i32 [ %op4150.i, %then4287.i ], [ %op4150.i, %ifend4041.i ], [ 0, %ifend4041.i.thread ]
  %vid1947.i422.23082 = phi i32 [ %vid1947.i422.1, %then4287.i ], [ %vid1947.i422.1, %ifend4041.i ], [ %t4024.i, %ifend4041.i.thread ]
  %vid1667.i389.0 = phi i64 [ %395, %then4287.i ], [ %z1744.i, %ifend4041.i ], [ %z1744.i, %ifend4041.i.thread ]
  %cmp4341.i = icmp eq i64 %vid1667.i389.0, 0, !annotation !7
  %cnd4355.i.v = select i1 %cmp4341.i, i32 %op168.i, i32 %op4150.i3083
  br i1 %op1929.i3023, label %then5101.i, label %ifend5110.i, !annotation !7

then5101.i:                                       ; preds = %ifend4315.i
  %sa.i9293084 = sext i32 %ld2440.i to i64
  %shl4436.i = shl nuw nsw i64 %z2495.i, %t1026.i, !annotation !7
  %396 = trunc i64 %shl4436.i to i32, !annotation !7
  %t4670.i = select i1 %cmp2230.i, i32 %396, i32 %t2972.i30613068, !annotation !7
  %cmp4560.i = icmp samesign ugt i64 %z889.i, %z2495.i, !annotation !7
  %sh4577.i = shl nuw i64 %z889.i, 32, !annotation !7
  %sa4578.i = ashr exact i64 %sh4577.i, 32, !annotation !7
  %cmp4579.i = icmp sgt i64 %sa4578.i, %sa.i9293084, !annotation !7
  %cnd4607.i.v = select i1 %cmp2230.i, i1 %cmp4560.i, i1 %cmp4579.i
  %397 = zext i1 %cnd4607.i.v to i32, !annotation !7
  %t4694.i = select i1 %cmp2324.i, i32 %t4670.i, i32 %397, !annotation !7
  %shr4397.i = lshr i64 %z2495.i, %t1026.i, !annotation !7
  %asr.i942 = ashr i64 %sa.i9293084, %t1026.i, !annotation !7
  %cnd4423.i = select i1 %cmp2395.i, i64 %shr4397.i, i64 %asr.i942
  %z4518.i = xor i64 %z889.i, %z2495.i, !annotation !7
  %cnd4525.i = select i1 %cmp2230.i, i64 %cnd4423.i, i64 %z4518.i
  %z4484.i = and i64 %z889.i, %z2495.i, !annotation !7
  %z4481.i1036 = or i64 %z889.i, %z2495.i, !annotation !7
  %cnd4488.i = select i1 %cmp2230.i, i64 %z4484.i, i64 %z4481.i1036
  %cnd4549.i = select i1 %cmp2324.i, i64 %cnd4525.i, i64 %cnd4488.i
  %398 = trunc i64 %cnd4549.i to i32, !annotation !7
  %t4718.i = select i1 %cmp2878.i, i32 %t4694.i, i32 %398, !annotation !7
  %shl4956.i = shl i32 %ld2440.i, %357
  %op4982.i.narrow = add i32 %t2411.i, %ld2440.i, !annotation !7
  %cnd5019.i.v = select i1 %cmp2230.i, i32 %shl4956.i, i32 %op4982.i.narrow
  %cnd4943.i = select i1 %cmp2230.i, i64 %z4215.i3086, i64 %z4211.i10473085
  %399 = trunc nuw nsw i64 %cnd4943.i to i32, !annotation !7
  %400 = select i1 %cmp2324.i, i32 %cnd5019.i.v, i32 %399, !annotation !7
  %shr4798.i = lshr i32 %ld2440.i, %357
  %asr4783.i = ashr i32 %ld2440.i, %357
  %cnd4824.i.v = select i1 %cmp2395.i, i32 %shr4798.i, i32 %asr4783.i
  %op4835.i = xor i32 %ld2440.i, %ld2072.i
  %cnd4861.i.v = select i1 %cmp2230.i, i32 %cnd4824.i.v, i32 %op4835.i
  %op4727.i = and i32 %ld2440.i, %ld2072.i
  %op4740.i = or i32 %ld2440.i, %ld2072.i
  %cnd4766.i.v = select i1 %cmp2230.i, i32 %op4727.i, i32 %op4740.i
  %cnd4885.i.v = select i1 %cmp2324.i, i32 %cnd4861.i.v, i32 %cnd4766.i.v
  %t5069.i = select i1 %cmp2878.i, i32 %400, i32 %cnd4885.i.v, !annotation !7
  %cnd5091.i.v = select i1 %cmp1916.i, i32 %t4718.i, i32 %t5069.i
  br label %ifend5110.i, !annotation !7

ifend5110.i:                                      ; preds = %ifend4315.i, %then5101.i
  %vid1947.i422.3 = phi i32 [ %cnd5091.i.v, %then5101.i ], [ %vid1947.i422.23082, %ifend4315.i ]
  %c5129.i.not.not = and i1 %cmp2018.i.not, %355, !annotation !7
  br i1 %c5129.i.not.not, label %then5130.i, label %ifend5153.i, !annotation !7

then5130.i:                                       ; preds = %ifend5110.i
  %op5119.i = or i32 %vid1947.i422.3, %vid1297.i405.030603069
  %pa5142.i = sub nuw nsw i64 5055875324, %t2013.i, !annotation !7
  %p5143.i = inttoptr i64 %pa5142.i to ptr, !annotation !7
  store i32 %op5119.i, ptr %p5143.i, align 4, !annotation !7
  store i32 0, ptr inttoptr (i64 5055875068 to ptr), align 4, !annotation !7
  br label %ifend5153.i, !annotation !7

ifend5153.i:                                      ; preds = %ifend5110.i, %then5130.i
  %op5155.i = add nsw i64 %g.cycle.23245, 1, !annotation !7
  %exitcond.not = icmp eq i64 %op5155.i, %mmv64.i
  br i1 %exitcond.not, label %exit71.i, label %body70.i, !annotation !7

body5190.i:                                       ; preds = %rhs5197.i
  tail call void @nanosleep(i64 0, i64 1000000)
  store i8 0, ptr inttoptr (i64 4586356992 to ptr), align 256
  store i8 0, ptr inttoptr (i64 4586356993 to ptr), align 1
  store i8 19, ptr inttoptr (i64 4586356994 to ptr), align 2
  store i8 19, ptr inttoptr (i64 4586356995 to ptr), align 1
  store i24 1048575, ptr inttoptr (i64 4586356996 to ptr), align 4
  store i24 1048575, ptr inttoptr (i64 4586357000 to ptr), align 8
  store i8 3, ptr inttoptr (i64 4586357004 to ptr), align 4
  store i8 3, ptr inttoptr (i64 4586357005 to ptr), align 1
  store i16 4095, ptr inttoptr (i64 4586357006 to ptr), align 2
  store i16 4095, ptr inttoptr (i64 4586357008 to ptr), align 16
  store i8 0, ptr inttoptr (i64 4586357010 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4586357011 to ptr), align 1
  store i8 103, ptr inttoptr (i64 4586357012 to ptr), align 4
  store i8 103, ptr inttoptr (i64 4586357013 to ptr), align 1
  store i8 99, ptr inttoptr (i64 4586357014 to ptr), align 2
  store i8 99, ptr inttoptr (i64 4586357015 to ptr), align 1
  store i8 35, ptr inttoptr (i64 4586357016 to ptr), align 8
  store i8 35, ptr inttoptr (i64 4586357017 to ptr), align 1
  store i16 0, ptr inttoptr (i64 4586357018 to ptr), align 2
  store i16 0, ptr inttoptr (i64 4586357020 to ptr), align 4
  store i8 23, ptr inttoptr (i64 4586357022 to ptr), align 2
  store i8 23, ptr inttoptr (i64 4586357023 to ptr), align 1
  store i8 55, ptr inttoptr (i64 4586357024 to ptr), align 32
  store i8 55, ptr inttoptr (i64 4586357025 to ptr), align 1
  store i8 111, ptr inttoptr (i64 4586357026 to ptr), align 2
  store i8 111, ptr inttoptr (i64 4586357027 to ptr), align 1
  store i32 -1, ptr inttoptr (i64 4586357028 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 4586357032 to ptr), align 8
  store i32 -1, ptr inttoptr (i64 4586357036 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 4586357040 to ptr), align 16
  store i32 -1, ptr inttoptr (i64 4586357044 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 4586357048 to ptr), align 8
  store i8 1, ptr inttoptr (i64 4586357052 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586357053 to ptr), align 1
  store i8 51, ptr inttoptr (i64 4586357054 to ptr), align 2
  store i8 51, ptr inttoptr (i64 4586357055 to ptr), align 1
  store i16 -1, ptr inttoptr (i64 4586357056 to ptr), align 64
  store i16 -1, ptr inttoptr (i64 4586357058 to ptr), align 2
  store i24 -1, ptr inttoptr (i64 4586357060 to ptr), align 4
  store i24 -1, ptr inttoptr (i64 4586357064 to ptr), align 8
  store i8 3, ptr inttoptr (i64 4586357068 to ptr), align 4
  store i8 3, ptr inttoptr (i64 4586357069 to ptr), align 1
  store i8 35, ptr inttoptr (i64 4586357070 to ptr), align 2
  store i8 35, ptr inttoptr (i64 4586357071 to ptr), align 1
  store i32 -65536, ptr inttoptr (i64 4586357072 to ptr), align 16
  store i32 -65536, ptr inttoptr (i64 4586357076 to ptr), align 4
  store i8 3, ptr inttoptr (i64 4586357080 to ptr), align 8
  store i8 3, ptr inttoptr (i64 4586357081 to ptr), align 1
  store i32 12, ptr inttoptr (i64 4586357082 to ptr), align 2
  store i32 12, ptr inttoptr (i64 4586357086 to ptr), align 2
  store i32 8, ptr inttoptr (i64 4586357090 to ptr), align 2
  store i32 8, ptr inttoptr (i64 4586357094 to ptr), align 2
  store i32 -131072, ptr inttoptr (i64 4586357098 to ptr), align 2
  store i32 -131072, ptr inttoptr (i64 4586357102 to ptr), align 2
  %ld.i5240.i = load i32, ptr inttoptr (i64 4586357082 to ptr), align 2
  %ld56.i.i = load i32, ptr inttoptr (i64 4586357098 to ptr), align 2
  %op.i5241.i2950 = or i32 %ld56.i.i, %ld.i5240.i
  store i32 %op.i5241.i2950, ptr inttoptr (i64 4586357106 to ptr), align 2
  store i32 %op.i5241.i2950, ptr inttoptr (i64 4586357110 to ptr), align 2
  %ld78.i.i = load i32, ptr inttoptr (i64 4586357090 to ptr), align 2
  %ld82.i.i = load i32, ptr inttoptr (i64 4586357098 to ptr), align 2
  %op87.i.i2951 = or i32 %ld82.i.i, %ld78.i.i
  store i32 %op87.i.i2951, ptr inttoptr (i64 4586357114 to ptr), align 2
  store i32 %op87.i.i2951, ptr inttoptr (i64 4586357118 to ptr), align 2
  store i64 %g.time_component_last.2.lcssa, ptr inttoptr (i64 4586357122 to ptr), align 2
  store i64 %g.time_component_last.2.lcssa, ptr inttoptr (i64 4586357130 to ptr), align 2
  %ld111.i.i = load i64, ptr inttoptr (i64 4586357122 to ptr), align 2
  %t114.i.i = trunc i64 %ld111.i.i to i32
  store i32 %t114.i.i, ptr inttoptr (i64 4586357138 to ptr), align 2
  store i32 %t114.i.i, ptr inttoptr (i64 4586357142 to ptr), align 2
  %ld130.i.i = load i64, ptr inttoptr (i64 4586357122 to ptr), align 2
  %shr.i.i = lshr i64 %ld130.i.i, 32
  %t135.i.i = trunc nuw i64 %shr.i.i to i32
  store i32 %t135.i.i, ptr inttoptr (i64 4586357146 to ptr), align 2
  store i32 %t135.i.i, ptr inttoptr (i64 4586357150 to ptr), align 2
  store i8 55, ptr inttoptr (i64 4586357154 to ptr), align 2
  store i8 55, ptr inttoptr (i64 4586357155 to ptr), align 1
  store i8 23, ptr inttoptr (i64 4586357156 to ptr), align 4
  store i8 23, ptr inttoptr (i64 4586357157 to ptr), align 1
  store i32 -2, ptr inttoptr (i64 4586357158 to ptr), align 2
  store i32 -2, ptr inttoptr (i64 4586357162 to ptr), align 2
  store i32 4, ptr inttoptr (i64 4586357166 to ptr), align 2
  store i32 4, ptr inttoptr (i64 4586357170 to ptr), align 2
  store i8 111, ptr inttoptr (i64 4586357174 to ptr), align 2
  store i8 111, ptr inttoptr (i64 4586357175 to ptr), align 1
  store i8 103, ptr inttoptr (i64 4586357176 to ptr), align 8
  store i8 103, ptr inttoptr (i64 4586357177 to ptr), align 1
  store i8 99, ptr inttoptr (i64 4586357178 to ptr), align 2
  store i8 99, ptr inttoptr (i64 4586357179 to ptr), align 1
  store i8 51, ptr inttoptr (i64 4586357180 to ptr), align 4
  store i8 51, ptr inttoptr (i64 4586357181 to ptr), align 1
  store i8 19, ptr inttoptr (i64 4586357182 to ptr), align 2
  store i8 19, ptr inttoptr (i64 4586357183 to ptr), align 1
  store i32 4, ptr inttoptr (i64 4586357184 to ptr), align 64
  store i32 4, ptr inttoptr (i64 4586357188 to ptr), align 4
  %ld171.i.i = load i32, ptr inttoptr (i64 4586359001 to ptr), align 1
  store i32 %ld171.i.i, ptr inttoptr (i64 4586357192 to ptr), align 8
  store i32 %ld171.i.i, ptr inttoptr (i64 4586357196 to ptr), align 4
  %ld191.i.i = load i32, ptr inttoptr (i64 4586357192 to ptr), align 8
  store i32 %ld191.i.i, ptr inttoptr (i64 4586357200 to ptr), align 16
  store i32 %ld191.i.i, ptr inttoptr (i64 4586357204 to ptr), align 4
  %ld211.i.i = load i32, ptr inttoptr (i64 4586357192 to ptr), align 8
  store i32 %ld211.i.i, ptr inttoptr (i64 4586357208 to ptr), align 8
  store i32 %ld211.i.i, ptr inttoptr (i64 4586357212 to ptr), align 4
  %ld231.i.i = load i32, ptr inttoptr (i64 4586357208 to ptr), align 8
  %ld237.i.i = load i32, ptr inttoptr (i64 4586357166 to ptr), align 2
  %add.narrowed2952 = add i32 %ld237.i.i, %ld231.i.i
  %add.narrowed.overflow2953 = icmp ult i32 %add.narrowed2952, %ld231.i.i
  store i32 %add.narrowed2952, ptr inttoptr (i64 4586357216 to ptr), align 32
  store i32 %add.narrowed2952, ptr inttoptr (i64 4586357220 to ptr), align 4
  %t280.i.i = zext i1 %add.narrowed.overflow2953 to i8
  store i8 %t280.i.i, ptr inttoptr (i64 4586359011 to ptr), align 1
  %ld282.i.i = load i32, ptr inttoptr (i64 4586357192 to ptr), align 8
  store i32 %ld282.i.i, ptr inttoptr (i64 4586357224 to ptr), align 8
  store i32 %ld282.i.i, ptr inttoptr (i64 4586357228 to ptr), align 4
  %ld302.i.i = load i32, ptr inttoptr (i64 4586357184 to ptr), align 64
  %ld308.i.i = load i32, ptr inttoptr (i64 4586357192 to ptr), align 8
  %add.narrowed2954 = add i32 %ld308.i.i, %ld302.i.i
  %add.narrowed.overflow2955 = icmp ult i32 %add.narrowed2954, %ld302.i.i
  store i32 %add.narrowed2954, ptr inttoptr (i64 4586357232 to ptr), align 16
  store i32 %add.narrowed2954, ptr inttoptr (i64 4586357236 to ptr), align 4
  %t351.i.i = zext i1 %add.narrowed.overflow2955 to i8
  store i8 %t351.i.i, ptr inttoptr (i64 4586359005 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357240 to ptr), align 8
  store i8 1, ptr inttoptr (i64 4586357241 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357242 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586357243 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4586357245 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357244 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4586357249 to ptr), align 1
  %ld371.i.i = load i8, ptr inttoptr (i64 4586357242 to ptr), align 2
  %401 = and i8 %ld371.i.i, 1
  %cmp.i.i.not = icmp eq i8 %401, 0
  br i1 %cmp.i.i.not, label %ifend448.i.i, label %ifend.i.i

ifend.i.i:                                        ; preds = %body5190.i
  %ld375.i.i = load i32, ptr inttoptr (i64 4586358719 to ptr), align 1
  store i32 %ld375.i.i, ptr inttoptr (i64 4586357245 to ptr), align 1
  store i32 %ld375.i.i, ptr inttoptr (i64 4586357250 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586357244 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586357249 to ptr), align 1
  br label %ifend448.i.i

ifend448.i.i:                                     ; preds = %body5190.i, %ifend.i.i
  %ld450.i.i = load i32, ptr inttoptr (i64 4586357245 to ptr), align 1
  store i32 %ld450.i.i, ptr inttoptr (i64 4586357254 to ptr), align 2
  store i32 %ld450.i.i, ptr inttoptr (i64 4586357258 to ptr), align 2
  %ld470.i.i = load i32, ptr inttoptr (i64 4586357254 to ptr), align 2
  store i32 %ld470.i.i, ptr inttoptr (i64 4586357262 to ptr), align 2
  store i32 %ld470.i.i, ptr inttoptr (i64 4586357266 to ptr), align 2
  %ld490.i.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %402 = lshr i32 %ld490.i.i, 20
  %t498.i.i = trunc nuw nsw i32 %402 to i16
  store i16 %t498.i.i, ptr inttoptr (i64 4586357270 to ptr), align 2
  store i16 %t498.i.i, ptr inttoptr (i64 4586357272 to ptr), align 8
  %ld514.i.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %403 = trunc i32 %ld514.i.i to i8
  %404 = lshr i8 %403, 7
  store i8 %404, ptr inttoptr (i64 4586357274 to ptr), align 2
  store i8 %404, ptr inttoptr (i64 4586357275 to ptr), align 1
  %ld538.i.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %405 = lshr i32 %ld538.i.i, 25
  %406 = trunc nuw nsw i32 %405 to i8
  %t546.i.i = and i8 %406, 63
  store i8 %t546.i.i, ptr inttoptr (i64 4586357276 to ptr), align 4
  store i8 %t546.i.i, ptr inttoptr (i64 4586357277 to ptr), align 1
  %ld562.i.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %407 = lshr i32 %ld562.i.i, 8
  %408 = trunc i32 %407 to i8
  %t570.i.i = and i8 %408, 15
  store i8 %t570.i.i, ptr inttoptr (i64 4586357278 to ptr), align 2
  store i8 %t570.i.i, ptr inttoptr (i64 4586357279 to ptr), align 1
  %ld586.i.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %409 = lshr i32 %ld586.i.i, 25
  %t594.i.i = trunc nuw nsw i32 %409 to i8
  store i8 %t594.i.i, ptr inttoptr (i64 4586357280 to ptr), align 32
  store i8 %t594.i.i, ptr inttoptr (i64 4586357281 to ptr), align 1
  %ld610.i.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %410 = lshr i32 %ld610.i.i, 7
  %411 = trunc i32 %410 to i8
  %t618.i.i = and i8 %411, 31
  store i8 %t618.i.i, ptr inttoptr (i64 4586357282 to ptr), align 2
  store i8 %t618.i.i, ptr inttoptr (i64 4586357283 to ptr), align 1
  %ld634.i.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %412 = lshr i32 %ld634.i.i, 12
  %t642.i.i = trunc nuw nsw i32 %412 to i24
  store i24 %t642.i.i, ptr inttoptr (i64 4586357284 to ptr), align 4
  store i24 %t642.i.i, ptr inttoptr (i64 4586357288 to ptr), align 8
  %ld658.i.i = load i16, ptr inttoptr (i64 4586357018 to ptr), align 2
  %413 = and i16 %ld658.i.i, 4095
  %m660.i.i = zext nneg i16 %413 to i32
  %ld662.i.i = load i24, ptr inttoptr (i64 4586357284 to ptr), align 4
  %m664.i.i = zext i24 %ld662.i.i to i32
  %shl.i.i = shl i32 %m664.i.i, 12
  %op669.i.i = or disjoint i32 %shl.i.i, %m660.i.i
  store i32 %op669.i.i, ptr inttoptr (i64 4586357292 to ptr), align 4
  store i32 %op669.i.i, ptr inttoptr (i64 4586357296 to ptr), align 16
  %ld688.i.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %414 = lshr i32 %ld688.i.i, 31
  %t696.i.i = trunc nuw nsw i32 %414 to i8
  store i8 %t696.i.i, ptr inttoptr (i64 4586357300 to ptr), align 4
  store i8 %t696.i.i, ptr inttoptr (i64 4586357301 to ptr), align 1
  %ld712.i.i = load i8, ptr inttoptr (i64 4586357300 to ptr), align 4
  %415 = and i8 %ld712.i.i, 1
  %cmp718.i.i = icmp eq i8 %415, 0
  br i1 %cmp718.i.i, label %t_end.i.i, label %t_else.i.i

t_else.i.i:                                       ; preds = %ifend448.i.i
  %ld722.i.i = load i24, ptr inttoptr (i64 4586356996 to ptr), align 4
  %416 = and i24 %ld722.i.i, 1048575
  %m724.i.i = zext nneg i24 %416 to i64
  br label %t_end.i.i

t_end.i.i:                                        ; preds = %ifend448.i.i, %t_else.i.i
  %cnd.i.i = phi i64 [ %m724.i.i, %t_else.i.i ], [ 0, %ifend448.i.i ]
  %t727.i.i = trunc nuw nsw i64 %cnd.i.i to i24
  store i24 %t727.i.i, ptr inttoptr (i64 4586357302 to ptr), align 2
  store i24 %t727.i.i, ptr inttoptr (i64 4586357306 to ptr), align 2
  %ld743.i.i = load i16, ptr inttoptr (i64 4586357270 to ptr), align 2
  %417 = and i16 %ld743.i.i, 4095
  %m745.i.i = zext nneg i16 %417 to i32
  %ld747.i.i = load i24, ptr inttoptr (i64 4586357302 to ptr), align 2
  %m749.i.i = zext i24 %ld747.i.i to i32
  %shl751.i.i = shl i32 %m749.i.i, 12
  %op755.i.i = or disjoint i32 %shl751.i.i, %m745.i.i
  store i32 %op755.i.i, ptr inttoptr (i64 4586357310 to ptr), align 2
  store i32 %op755.i.i, ptr inttoptr (i64 4586357314 to ptr), align 2
  %ld774.i.i = load i8, ptr inttoptr (i64 4586357010 to ptr), align 2
  %418 = and i8 %ld774.i.i, 1
  %ld778.i.i = load i8, ptr inttoptr (i64 4586357278 to ptr), align 2
  %419 = shl i8 %ld778.i.i, 1
  %420 = and i8 %419, 30
  %op786.i.i2956 = or disjoint i8 %420, %418
  %op786.i.i = zext nneg i8 %op786.i.i2956 to i32
  %ld789.i.i = load i8, ptr inttoptr (i64 4586357276 to ptr), align 4
  %421 = and i8 %ld789.i.i, 63
  %m791.i.i = zext nneg i8 %421 to i32
  %shl793.i.i = shl nuw nsw i32 %m791.i.i, 5
  %op797.i.i = or disjoint i32 %shl793.i.i, %op786.i.i
  %ld800.i.i = load i8, ptr inttoptr (i64 4586357274 to ptr), align 2
  %422 = and i8 %ld800.i.i, 1
  %m802.i.i = zext nneg i8 %422 to i32
  %shl804.i.i = shl nuw nsw i32 %m802.i.i, 11
  %op808.i.i = or disjoint i32 %op797.i.i, %shl804.i.i
  %ld811.i.i = load i24, ptr inttoptr (i64 4586357302 to ptr), align 2
  %m813.i.i = zext i24 %ld811.i.i to i32
  %shl815.i.i = shl i32 %m813.i.i, 12
  %op819.i.i = or disjoint i32 %op808.i.i, %shl815.i.i
  store i32 %op819.i.i, ptr inttoptr (i64 4586357318 to ptr), align 2
  store i32 %op819.i.i, ptr inttoptr (i64 4586357322 to ptr), align 2
  %ld847.i.i = load i8, ptr inttoptr (i64 4586357282 to ptr), align 2
  %423 = and i8 %ld847.i.i, 31
  %m849.i.i = zext nneg i8 %423 to i32
  %ld851.i.i = load i8, ptr inttoptr (i64 4586357280 to ptr), align 32
  %424 = and i8 %ld851.i.i, 127
  %m853.i.i = zext nneg i8 %424 to i32
  %shl855.i.i = shl nuw nsw i32 %m853.i.i, 5
  %op859.i.i = or disjoint i32 %shl855.i.i, %m849.i.i
  %ld865.i.i = load i24, ptr inttoptr (i64 4586357302 to ptr), align 2
  %m867.i.i = zext i24 %ld865.i.i to i32
  %shl869.i.i = shl i32 %m867.i.i, 12
  %op873.i.i = or disjoint i32 %op859.i.i, %shl869.i.i
  store i32 %op873.i.i, ptr inttoptr (i64 4586357326 to ptr), align 2
  store i32 %op873.i.i, ptr inttoptr (i64 4586357330 to ptr), align 2
  %ld892.i.i = load i8, ptr inttoptr (i64 4586357300 to ptr), align 4
  %425 = and i8 %ld892.i.i, 1
  %cmp898.i.i = icmp eq i8 %425, 0
  br i1 %cmp898.i.i, label %t_end903.i.i, label %t_else902.i.i

t_else902.i.i:                                    ; preds = %t_end.i.i
  %ld905.i.i = load i16, ptr inttoptr (i64 4586357006 to ptr), align 2
  %426 = and i16 %ld905.i.i, 4095
  br label %t_end903.i.i

t_end903.i.i:                                     ; preds = %t_end.i.i, %t_else902.i.i
  %cnd909.i.i = phi i16 [ %426, %t_else902.i.i ], [ 0, %t_end.i.i ]
  store i16 %cnd909.i.i, ptr inttoptr (i64 4586357334 to ptr), align 2
  store i16 %cnd909.i.i, ptr inttoptr (i64 4586357336 to ptr), align 8
  %ld927.i.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %427 = lshr i32 %ld927.i.i, 12
  %t935.i.i = trunc i32 %427 to i8
  store i8 %t935.i.i, ptr inttoptr (i64 4586357338 to ptr), align 2
  store i8 %t935.i.i, ptr inttoptr (i64 4586357339 to ptr), align 1
  %ld951.i.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %428 = lshr i32 %ld951.i.i, 20
  %429 = trunc i32 %428 to i8
  %t959.i.i = and i8 %429, 1
  store i8 %t959.i.i, ptr inttoptr (i64 4586357340 to ptr), align 4
  store i8 %t959.i.i, ptr inttoptr (i64 4586357341 to ptr), align 1
  %ld975.i.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %430 = lshr i32 %ld975.i.i, 21
  %431 = trunc nuw nsw i32 %430 to i16
  %t983.i.i = and i16 %431, 1023
  store i16 %t983.i.i, ptr inttoptr (i64 4586357342 to ptr), align 2
  store i16 %t983.i.i, ptr inttoptr (i64 4586357344 to ptr), align 32
  %ld999.i.i = load i8, ptr inttoptr (i64 4586356992 to ptr), align 256
  %432 = and i8 %ld999.i.i, 1
  %ld1003.i.i = load i16, ptr inttoptr (i64 4586357342 to ptr), align 2
  %433 = shl i16 %ld1003.i.i, 1
  %434 = and i16 %433, 2046
  %435 = zext nneg i8 %432 to i16
  %op1011.i.i2957 = or disjoint i16 %434, %435
  %op1011.i.i = zext nneg i16 %op1011.i.i2957 to i32
  %ld1014.i.i = load i8, ptr inttoptr (i64 4586357340 to ptr), align 4
  %436 = and i8 %ld1014.i.i, 1
  %m1016.i.i = zext nneg i8 %436 to i32
  %shl1018.i.i = shl nuw nsw i32 %m1016.i.i, 11
  %op1022.i.i = or disjoint i32 %shl1018.i.i, %op1011.i.i
  %ld1025.i.i = load i8, ptr inttoptr (i64 4586357338 to ptr), align 2
  %z1026.i.i = zext i8 %ld1025.i.i to i32
  %shl1029.i.i = shl nuw nsw i32 %z1026.i.i, 12
  %op1033.i.i = or disjoint i32 %op1022.i.i, %shl1029.i.i
  %ld1039.i.i = load i16, ptr inttoptr (i64 4586357334 to ptr), align 2
  %m1041.i.i = zext i16 %ld1039.i.i to i32
  %shl1043.i.i = shl i32 %m1041.i.i, 20
  %op1047.i.i = or disjoint i32 %op1033.i.i, %shl1043.i.i
  store i32 %op1047.i.i, ptr inttoptr (i64 4586357346 to ptr), align 2
  store i32 %op1047.i.i, ptr inttoptr (i64 4586357350 to ptr), align 2
  %ld1072.i.i = load i32, ptr inttoptr (i64 4586357262 to ptr), align 2
  %437 = trunc i32 %ld1072.i.i to i8
  %t1079.i.i = and i8 %437, 127
  store i8 %t1079.i.i, ptr inttoptr (i64 4586357354 to ptr), align 2
  store i8 %t1079.i.i, ptr inttoptr (i64 4586357355 to ptr), align 1
  %ld1095.i.i = load i8, ptr inttoptr (i64 4586356994 to ptr), align 2
  %ld1099.i.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %438 = xor i8 %ld1099.i.i, %ld1095.i.i
  %439 = and i8 %438, 127
  %cmp1104.i.i = icmp eq i8 %439, 0
  %t1107.i.i = zext i1 %cmp1104.i.i to i8
  store i8 %t1107.i.i, ptr inttoptr (i64 4586357356 to ptr), align 4
  store i8 %t1107.i.i, ptr inttoptr (i64 4586357357 to ptr), align 1
  %ld1123.i.i = load i8, ptr inttoptr (i64 4586357004 to ptr), align 4
  %ld1127.i.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %440 = xor i8 %ld1127.i.i, %ld1123.i.i
  %441 = and i8 %440, 127
  %cmp1132.i.i = icmp eq i8 %441, 0
  %t1135.i.i = zext i1 %cmp1132.i.i to i8
  store i8 %t1135.i.i, ptr inttoptr (i64 4586357358 to ptr), align 2
  store i8 %t1135.i.i, ptr inttoptr (i64 4586357359 to ptr), align 1
  %ld1151.i.i = load i8, ptr inttoptr (i64 4586357012 to ptr), align 4
  %ld1155.i.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %442 = xor i8 %ld1155.i.i, %ld1151.i.i
  %443 = and i8 %442, 127
  %cmp1160.i.i = icmp eq i8 %443, 0
  %t1163.i.i = zext i1 %cmp1160.i.i to i8
  store i8 %t1163.i.i, ptr inttoptr (i64 4586357360 to ptr), align 16
  store i8 %t1163.i.i, ptr inttoptr (i64 4586357361 to ptr), align 1
  %ld1179.i.i = load i8, ptr inttoptr (i64 4586357360 to ptr), align 16
  %ld1183.i.i = load i8, ptr inttoptr (i64 4586357358 to ptr), align 2
  %444 = or i8 %ld1183.i.i, %ld1179.i.i
  %ld1191.i.i = load i8, ptr inttoptr (i64 4586357356 to ptr), align 4
  %op1188.i.i29582960 = or i8 %444, %ld1191.i.i
  %op1196.i.i2959 = and i8 %op1188.i.i29582960, 1
  store i8 %op1196.i.i2959, ptr inttoptr (i64 4586357362 to ptr), align 2
  store i8 %op1196.i.i2959, ptr inttoptr (i64 4586357363 to ptr), align 1
  %ld1215.i.i = load i8, ptr inttoptr (i64 4586357014 to ptr), align 2
  %ld1219.i.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %445 = xor i8 %ld1219.i.i, %ld1215.i.i
  %446 = and i8 %445, 127
  %cmp1224.i.i = icmp eq i8 %446, 0
  %t1227.i.i = zext i1 %cmp1224.i.i to i8
  store i8 %t1227.i.i, ptr inttoptr (i64 4586357364 to ptr), align 4
  store i8 %t1227.i.i, ptr inttoptr (i64 4586357365 to ptr), align 1
  %ld1243.i.i = load i8, ptr inttoptr (i64 4586357016 to ptr), align 8
  %ld1247.i.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %447 = xor i8 %ld1247.i.i, %ld1243.i.i
  %448 = and i8 %447, 127
  %cmp1252.i.i = icmp eq i8 %448, 0
  %t1255.i.i = zext i1 %cmp1252.i.i to i8
  store i8 %t1255.i.i, ptr inttoptr (i64 4586357366 to ptr), align 2
  store i8 %t1255.i.i, ptr inttoptr (i64 4586357367 to ptr), align 1
  %ld1271.i.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %ld1275.i.i = load i8, ptr inttoptr (i64 4586357022 to ptr), align 2
  %449 = xor i8 %ld1275.i.i, %ld1271.i.i
  %450 = and i8 %449, 127
  %cmp1280.i.i = icmp eq i8 %450, 0
  %t1283.i.i = zext i1 %cmp1280.i.i to i8
  store i8 %t1283.i.i, ptr inttoptr (i64 4586357368 to ptr), align 8
  store i8 %t1283.i.i, ptr inttoptr (i64 4586357369 to ptr), align 1
  %ld1299.i.i = load i8, ptr inttoptr (i64 4586357024 to ptr), align 32
  %ld1303.i.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %451 = xor i8 %ld1303.i.i, %ld1299.i.i
  %452 = and i8 %451, 127
  %cmp1308.i.i = icmp eq i8 %452, 0
  %t1311.i.i = zext i1 %cmp1308.i.i to i8
  store i8 %t1311.i.i, ptr inttoptr (i64 4586357370 to ptr), align 2
  store i8 %t1311.i.i, ptr inttoptr (i64 4586357371 to ptr), align 1
  %ld1327.i.i = load i8, ptr inttoptr (i64 4586357370 to ptr), align 2
  %ld1331.i.i = load i8, ptr inttoptr (i64 4586357368 to ptr), align 8
  %453 = or i8 %ld1331.i.i, %ld1327.i.i
  %op1336.i.i2961 = and i8 %453, 1
  store i8 %op1336.i.i2961, ptr inttoptr (i64 4586357372 to ptr), align 4
  store i8 %op1336.i.i2961, ptr inttoptr (i64 4586357373 to ptr), align 1
  %ld1355.i.i = load i8, ptr inttoptr (i64 4586357026 to ptr), align 2
  %ld1359.i.i = load i8, ptr inttoptr (i64 4586357354 to ptr), align 2
  %454 = xor i8 %ld1359.i.i, %ld1355.i.i
  %455 = and i8 %454, 127
  %cmp1364.i.i = icmp eq i8 %455, 0
  %t1367.i.i = zext i1 %cmp1364.i.i to i8
  store i8 %t1367.i.i, ptr inttoptr (i64 4586357374 to ptr), align 2
  store i8 %t1367.i.i, ptr inttoptr (i64 4586357375 to ptr), align 1
  %ld1383.i.i = load i8, ptr inttoptr (i64 4586357374 to ptr), align 2
  %456 = and i8 %ld1383.i.i, 1
  %cmp1389.i.i = icmp eq i8 %456, 0
  br i1 %cmp1389.i.i, label %t_end1394.i.i, label %t_else1393.i.i

t_else1393.i.i:                                   ; preds = %t_end903.i.i
  %ld1396.i.i = load i32, ptr inttoptr (i64 4586357346 to ptr), align 2
  br label %t_end1394.i.i

t_end1394.i.i:                                    ; preds = %t_end903.i.i, %t_else1393.i.i
  %cnd1400.i.i = phi i32 [ %ld1396.i.i, %t_else1393.i.i ], [ 0, %t_end903.i.i ]
  store i32 %cnd1400.i.i, ptr inttoptr (i64 4586357376 to ptr), align 128
  store i32 %cnd1400.i.i, ptr inttoptr (i64 4586357380 to ptr), align 4
  %ld1418.i.i = load i8, ptr inttoptr (i64 4586357372 to ptr), align 4
  %457 = and i8 %ld1418.i.i, 1
  %cmp1424.i.i = icmp eq i8 %457, 0
  %.3044 = select i1 %cmp1424.i.i, ptr inttoptr (i64 4586357376 to ptr), ptr inttoptr (i64 4586357292 to ptr)
  %cnd1440.i.i.in = load i32, ptr %.3044, align 4
  store i32 %cnd1440.i.i.in, ptr inttoptr (i64 4586357384 to ptr), align 8
  store i32 %cnd1440.i.i.in, ptr inttoptr (i64 4586357388 to ptr), align 4
  %ld1458.i.i = load i8, ptr inttoptr (i64 4586357366 to ptr), align 2
  %458 = and i8 %ld1458.i.i, 1
  %cmp1464.i.i = icmp eq i8 %458, 0
  %cnd1480.i.i.in.in = select i1 %cmp1464.i.i, ptr inttoptr (i64 4586357384 to ptr), ptr inttoptr (i64 4586357326 to ptr)
  %cnd1480.i.i.in = load i32, ptr %cnd1480.i.i.in.in, align 2
  store i32 %cnd1480.i.i.in, ptr inttoptr (i64 4586357392 to ptr), align 16
  store i32 %cnd1480.i.i.in, ptr inttoptr (i64 4586357396 to ptr), align 4
  %ld1498.i.i = load i8, ptr inttoptr (i64 4586357364 to ptr), align 4
  %459 = and i8 %ld1498.i.i, 1
  %cmp1504.i.i = icmp eq i8 %459, 0
  %cnd1520.i.i.in.in = select i1 %cmp1504.i.i, ptr inttoptr (i64 4586357392 to ptr), ptr inttoptr (i64 4586357318 to ptr)
  %cnd1520.i.i.in = load i32, ptr %cnd1520.i.i.in.in, align 2
  store i32 %cnd1520.i.i.in, ptr inttoptr (i64 4586357400 to ptr), align 8
  store i32 %cnd1520.i.i.in, ptr inttoptr (i64 4586357404 to ptr), align 4
  %ld1538.i.i = load i8, ptr inttoptr (i64 4586357362 to ptr), align 2
  %460 = and i8 %ld1538.i.i, 1
  %cmp1544.i.i = icmp eq i8 %460, 0
  %cnd1560.i.i.in.in = select i1 %cmp1544.i.i, ptr inttoptr (i64 4586357400 to ptr), ptr inttoptr (i64 4586357310 to ptr)
  %cnd1560.i.i.in = load i32, ptr %cnd1560.i.i.in.in, align 2
  store i32 %cnd1560.i.i.in, ptr inttoptr (i64 4586357408 to ptr), align 32
  store i32 %cnd1560.i.i.in, ptr inttoptr (i64 4586357412 to ptr), align 4
  %ld1578.i.i = load i32, ptr inttoptr (i64 4586357408 to ptr), align 32
  store i32 %ld1578.i.i, ptr inttoptr (i64 4586357416 to ptr), align 8
  store i32 %ld1578.i.i, ptr inttoptr (i64 4586357420 to ptr), align 4
  %ld1598.i.i = load i32, ptr inttoptr (i64 4586357408 to ptr), align 32
  store i32 %ld1598.i.i, ptr inttoptr (i64 4586357424 to ptr), align 16
  store i32 %ld1598.i.i, ptr inttoptr (i64 4586357428 to ptr), align 4
  %ld1618.i.i = load i32, ptr inttoptr (i64 4586357424 to ptr), align 16
  %ld1624.i.i = load i32, ptr inttoptr (i64 4586357200 to ptr), align 16
  %add.narrowed2962 = add i32 %ld1624.i.i, %ld1618.i.i
  %add.narrowed.overflow2963 = icmp ult i32 %add.narrowed2962, %ld1618.i.i
  store i32 %add.narrowed2962, ptr inttoptr (i64 4586357432 to ptr), align 8
  store i32 %add.narrowed2962, ptr inttoptr (i64 4586357436 to ptr), align 4
  %t1667.i.i = zext i1 %add.narrowed.overflow2963 to i8
  store i8 %t1667.i.i, ptr inttoptr (i64 4586359016 to ptr), align 8
  %ld1669.i.i = load i32, ptr inttoptr (i64 4586357408 to ptr), align 32
  store i32 %ld1669.i.i, ptr inttoptr (i64 4586357440 to ptr), align 64
  store i32 %ld1669.i.i, ptr inttoptr (i64 4586357444 to ptr), align 4
  %ld1689.i.i = load i32, ptr inttoptr (i64 4586357440 to ptr), align 64
  %ld1695.i.i = load i32, ptr inttoptr (i64 4586357208 to ptr), align 8
  %add.narrowed2964 = add i32 %ld1695.i.i, %ld1689.i.i
  %add.narrowed.overflow2965 = icmp ult i32 %add.narrowed2964, %ld1689.i.i
  store i32 %add.narrowed2964, ptr inttoptr (i64 4586357448 to ptr), align 8
  store i32 %add.narrowed2964, ptr inttoptr (i64 4586357452 to ptr), align 4
  %t1738.i.i = zext i1 %add.narrowed.overflow2965 to i8
  store i8 %t1738.i.i, ptr inttoptr (i64 4586359013 to ptr), align 1
  %ld1740.i.i = load i32, ptr inttoptr (i64 4586357408 to ptr), align 32
  store i32 %ld1740.i.i, ptr inttoptr (i64 4586357456 to ptr), align 16
  store i32 %ld1740.i.i, ptr inttoptr (i64 4586357460 to ptr), align 4
  %ld1760.i.i = load i32, ptr inttoptr (i64 4586357456 to ptr), align 16
  %ld1766.i.i = load i32, ptr inttoptr (i64 4586357224 to ptr), align 8
  %add.narrowed2966 = add i32 %ld1766.i.i, %ld1760.i.i
  %add.narrowed.overflow2967 = icmp ult i32 %add.narrowed2966, %ld1760.i.i
  store i32 %add.narrowed2966, ptr inttoptr (i64 4586357464 to ptr), align 8
  store i32 %add.narrowed2966, ptr inttoptr (i64 4586357468 to ptr), align 4
  %t1809.i.i = zext i1 %add.narrowed.overflow2967 to i8
  store i8 %t1809.i.i, ptr inttoptr (i64 4586359010 to ptr), align 2
  %ld1811.i.i = load i32, ptr inttoptr (i64 4586357408 to ptr), align 32
  store i32 %ld1811.i.i, ptr inttoptr (i64 4586357472 to ptr), align 32
  store i32 %ld1811.i.i, ptr inttoptr (i64 4586357476 to ptr), align 4
  %ld1831.i.i = load i32, ptr inttoptr (i64 4586357472 to ptr), align 32
  %461 = trunc i32 %ld1831.i.i to i8
  %t1838.i.i = and i8 %461, 31
  store i8 %t1838.i.i, ptr inttoptr (i64 4586357480 to ptr), align 8
  store i8 %t1838.i.i, ptr inttoptr (i64 4586357481 to ptr), align 1
  %ld1854.i.i = load i32, ptr inttoptr (i64 4586357254 to ptr), align 2
  %462 = lshr i32 %ld1854.i.i, 25
  %t1862.i.i = trunc nuw nsw i32 %462 to i8
  store i8 %t1862.i.i, ptr inttoptr (i64 4586357482 to ptr), align 2
  store i8 %t1862.i.i, ptr inttoptr (i64 4586357483 to ptr), align 1
  %ld1878.i.i = load i8, ptr inttoptr (i64 4586357482 to ptr), align 2
  %463 = and i8 %ld1878.i.i, 127
  store i8 %463, ptr inttoptr (i64 4586357484 to ptr), align 4
  store i8 %463, ptr inttoptr (i64 4586357485 to ptr), align 1
  %ld1898.i.i = load i8, ptr inttoptr (i64 4586357052 to ptr), align 4
  %ld1902.i.i = load i8, ptr inttoptr (i64 4586357484 to ptr), align 4
  %464 = xor i8 %ld1902.i.i, %ld1898.i.i
  %465 = and i8 %464, 127
  %cmp1907.i.i = icmp eq i8 %465, 0
  %t1910.i.i = zext i1 %cmp1907.i.i to i8
  store i8 %t1910.i.i, ptr inttoptr (i64 4586357486 to ptr), align 2
  store i8 %t1910.i.i, ptr inttoptr (i64 4586357487 to ptr), align 1
  %ld1926.i.i = load i8, ptr inttoptr (i64 4586357482 to ptr), align 2
  %466 = and i8 %ld1926.i.i, 127
  store i8 %466, ptr inttoptr (i64 4586357488 to ptr), align 16
  store i8 %466, ptr inttoptr (i64 4586357489 to ptr), align 1
  %ld1946.i.i = load i8, ptr inttoptr (i64 4586357488 to ptr), align 16
  %467 = and i8 %ld1946.i.i, 31
  %cmp1950.i.i = icmp eq i8 %467, 0
  %t1953.i.i = zext i1 %cmp1950.i.i to i8
  store i8 %t1953.i.i, ptr inttoptr (i64 4586357490 to ptr), align 2
  store i8 %t1953.i.i, ptr inttoptr (i64 4586357491 to ptr), align 1
  %ld1969.i.i = load i8, ptr inttoptr (i64 4586357488 to ptr), align 16
  %468 = lshr i8 %ld1969.i.i, 5
  %469 = and i8 %468, 1
  store i8 %469, ptr inttoptr (i64 4586357492 to ptr), align 4
  store i8 %469, ptr inttoptr (i64 4586357493 to ptr), align 1
  %ld1993.i.i = load i32, ptr inttoptr (i64 4586357254 to ptr), align 2
  %470 = lshr i32 %ld1993.i.i, 12
  %471 = trunc i32 %470 to i8
  %t2001.i.i = and i8 %471, 7
  store i8 %t2001.i.i, ptr inttoptr (i64 4586357494 to ptr), align 2
  store i8 %t2001.i.i, ptr inttoptr (i64 4586357495 to ptr), align 1
  %ld2017.i.i = load i8, ptr inttoptr (i64 4586357494 to ptr), align 2
  %472 = and i8 %ld2017.i.i, 7
  store i8 %472, ptr inttoptr (i64 4586357496 to ptr), align 8
  store i8 %472, ptr inttoptr (i64 4586357497 to ptr), align 1
  %ld2037.i.i = load i8, ptr inttoptr (i64 4586357496 to ptr), align 8
  %473 = and i8 %ld2037.i.i, 1
  store i8 %473, ptr inttoptr (i64 4586357498 to ptr), align 2
  store i8 %473, ptr inttoptr (i64 4586357499 to ptr), align 1
  %shr2066.i.i = lshr i8 %ld2037.i.i, 1
  %op2069.i.i = and i8 %shr2066.i.i, 1
  store i8 %op2069.i.i, ptr inttoptr (i64 4586357500 to ptr), align 4
  store i8 %op2069.i.i, ptr inttoptr (i64 4586357501 to ptr), align 1
  %474 = lshr i8 %ld2037.i.i, 2
  %475 = and i8 %474, 1
  store i8 %475, ptr inttoptr (i64 4586357502 to ptr), align 2
  store i8 %475, ptr inttoptr (i64 4586357503 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586359035 to ptr), align 1
  %ld2131.i.i = load i8, ptr inttoptr (i64 4586357500 to ptr), align 4
  %476 = and i8 %ld2131.i.i, 1
  %477 = xor i8 %476, 1
  store i8 %477, ptr inttoptr (i64 4586357504 to ptr), align 256
  store i8 %477, ptr inttoptr (i64 4586357505 to ptr), align 1
  %ld2154.i.i = load i8, ptr inttoptr (i64 4586357498 to ptr), align 2
  %ld2158.i.i = load i8, ptr inttoptr (i64 4586357504 to ptr), align 256
  %478 = and i8 %ld2154.i.i, 1
  %op2163.i.i2968 = and i8 %478, %ld2158.i.i
  store i8 %op2163.i.i2968, ptr inttoptr (i64 4586357506 to ptr), align 2
  store i8 %op2163.i.i2968, ptr inttoptr (i64 4586357507 to ptr), align 1
  %ld2182.i.i = load i8, ptr inttoptr (i64 4586357498 to ptr), align 2
  %ld2186.i.i = load i8, ptr inttoptr (i64 4586357500 to ptr), align 4
  %479 = xor i8 %ld2186.i.i, %ld2182.i.i
  %op2191.i.i2969 = and i8 %479, 1
  store i8 %op2191.i.i2969, ptr inttoptr (i64 4586357508 to ptr), align 4
  store i8 %op2191.i.i2969, ptr inttoptr (i64 4586357509 to ptr), align 1
  %ld2210.i.i = load i8, ptr inttoptr (i64 4586357498 to ptr), align 2
  %ld2214.i.i = load i8, ptr inttoptr (i64 4586357500 to ptr), align 4
  %480 = or i8 %ld2214.i.i, %ld2210.i.i
  %op2219.i.i2970 = and i8 %480, 1
  store i8 %op2219.i.i2970, ptr inttoptr (i64 4586357510 to ptr), align 2
  store i8 %op2219.i.i2970, ptr inttoptr (i64 4586357511 to ptr), align 1
  %ld2238.i.i = load i8, ptr inttoptr (i64 4586357498 to ptr), align 2
  %481 = and i8 %ld2238.i.i, 1
  %482 = xor i8 %481, 1
  store i8 %482, ptr inttoptr (i64 4586357512 to ptr), align 8
  store i8 %482, ptr inttoptr (i64 4586357513 to ptr), align 1
  %ld2261.i.i = load i8, ptr inttoptr (i64 4586357494 to ptr), align 2
  %483 = and i8 %ld2261.i.i, 7
  store i8 %483, ptr inttoptr (i64 4586357514 to ptr), align 2
  store i8 %483, ptr inttoptr (i64 4586357515 to ptr), align 1
  %ld2281.i.i = load i8, ptr inttoptr (i64 4586357514 to ptr), align 2
  %484 = and i8 %ld2281.i.i, 3
  store i8 %484, ptr inttoptr (i64 4586357516 to ptr), align 4
  store i8 %484, ptr inttoptr (i64 4586357517 to ptr), align 1
  %ld2304.i.i = load i8, ptr inttoptr (i64 4586357514 to ptr), align 2
  %485 = and i8 %ld2304.i.i, 1
  store i8 %485, ptr inttoptr (i64 4586357518 to ptr), align 2
  store i8 %485, ptr inttoptr (i64 4586357519 to ptr), align 1
  %shr2333.i.i = lshr i8 %ld2304.i.i, 1
  %op2336.i.i = and i8 %shr2333.i.i, 1
  store i8 %op2336.i.i, ptr inttoptr (i64 4586357520 to ptr), align 16
  store i8 %op2336.i.i, ptr inttoptr (i64 4586357521 to ptr), align 1
  %486 = lshr i8 %ld2304.i.i, 2
  %487 = and i8 %486, 1
  store i8 %487, ptr inttoptr (i64 4586357522 to ptr), align 2
  store i8 %487, ptr inttoptr (i64 4586357523 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586359034 to ptr), align 2
  %ld2398.i.i = load i8, ptr inttoptr (i64 4586357522 to ptr), align 2
  %488 = and i8 %ld2398.i.i, 1
  %489 = xor i8 %488, 1
  store i8 %489, ptr inttoptr (i64 4586357524 to ptr), align 4
  store i8 %489, ptr inttoptr (i64 4586357525 to ptr), align 1
  %ld2421.i.i = load i8, ptr inttoptr (i64 4586357494 to ptr), align 2
  %490 = and i8 %ld2421.i.i, 7
  store i8 %490, ptr inttoptr (i64 4586357526 to ptr), align 2
  store i8 %490, ptr inttoptr (i64 4586357527 to ptr), align 1
  %ld2441.i.i = load i8, ptr inttoptr (i64 4586357526 to ptr), align 2
  %491 = and i8 %ld2441.i.i, 1
  store i8 %491, ptr inttoptr (i64 4586357528 to ptr), align 8
  store i8 %491, ptr inttoptr (i64 4586357529 to ptr), align 1
  %shr2470.i.i = lshr i8 %ld2441.i.i, 1
  %op2473.i.i = and i8 %shr2470.i.i, 1
  store i8 %op2473.i.i, ptr inttoptr (i64 4586357530 to ptr), align 2
  store i8 %op2473.i.i, ptr inttoptr (i64 4586357531 to ptr), align 1
  %492 = lshr i8 %ld2441.i.i, 2
  %493 = and i8 %492, 1
  store i8 %493, ptr inttoptr (i64 4586357532 to ptr), align 4
  store i8 %493, ptr inttoptr (i64 4586357533 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586359009 to ptr), align 1
  %ld2535.i.i = load i8, ptr inttoptr (i64 4586357494 to ptr), align 2
  %494 = and i8 %ld2535.i.i, 7
  store i8 %494, ptr inttoptr (i64 4586357534 to ptr), align 2
  store i8 %494, ptr inttoptr (i64 4586357535 to ptr), align 1
  %ld2555.i.i = load i8, ptr inttoptr (i64 4586357534 to ptr), align 2
  %495 = and i8 %ld2555.i.i, 1
  store i8 %495, ptr inttoptr (i64 4586357536 to ptr), align 32
  store i8 %495, ptr inttoptr (i64 4586357537 to ptr), align 1
  %shr2584.i.i = lshr i8 %ld2555.i.i, 1
  %op2587.i.i = and i8 %shr2584.i.i, 1
  store i8 %op2587.i.i, ptr inttoptr (i64 4586357538 to ptr), align 2
  store i8 %op2587.i.i, ptr inttoptr (i64 4586357539 to ptr), align 1
  %496 = lshr i8 %ld2555.i.i, 2
  %497 = and i8 %496, 1
  store i8 %497, ptr inttoptr (i64 4586357540 to ptr), align 4
  store i8 %497, ptr inttoptr (i64 4586357541 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586359006 to ptr), align 2
  %ld2649.i.i = load i32, ptr inttoptr (i64 4586357254 to ptr), align 2
  %498 = trunc i32 %ld2649.i.i to i8
  %t2656.i.i = and i8 %498, 127
  store i8 %t2656.i.i, ptr inttoptr (i64 4586357542 to ptr), align 2
  store i8 %t2656.i.i, ptr inttoptr (i64 4586357543 to ptr), align 1
  %ld2672.i.i = load i8, ptr inttoptr (i64 4586357542 to ptr), align 2
  %499 = and i8 %ld2672.i.i, 127
  store i8 %499, ptr inttoptr (i64 4586357544 to ptr), align 8
  store i8 %499, ptr inttoptr (i64 4586357545 to ptr), align 1
  %ld2692.i.i = load i8, ptr inttoptr (i64 4586357054 to ptr), align 2
  %ld2696.i.i = load i8, ptr inttoptr (i64 4586357544 to ptr), align 8
  %500 = xor i8 %ld2696.i.i, %ld2692.i.i
  %501 = and i8 %500, 127
  %cmp2701.i.i = icmp eq i8 %501, 0
  %t2704.i.i = zext i1 %cmp2701.i.i to i8
  store i8 %t2704.i.i, ptr inttoptr (i64 4586357546 to ptr), align 2
  store i8 %t2704.i.i, ptr inttoptr (i64 4586357547 to ptr), align 1
  %ld2720.i.i = load i8, ptr inttoptr (i64 4586357546 to ptr), align 2
  %ld2724.i.i = load i8, ptr inttoptr (i64 4586357486 to ptr), align 2
  %502 = and i8 %ld2720.i.i, 1
  %op2729.i.i2971 = and i8 %502, %ld2724.i.i
  store i8 %op2729.i.i2971, ptr inttoptr (i64 4586357548 to ptr), align 4
  store i8 %op2729.i.i2971, ptr inttoptr (i64 4586357549 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357551 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357550 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4586357552 to ptr), align 16
  %ld2758.i.i = load i8, ptr inttoptr (i64 4586357548 to ptr), align 4
  %503 = and i8 %ld2758.i.i, 1
  %cmp2761.i.i.not = icmp eq i8 %503, 0
  br i1 %cmp2761.i.i.not, label %ifend2846.i.i, label %ifend2805.i.i

ifend2805.i.i:                                    ; preds = %t_end1394.i.i
  store i8 1, ptr inttoptr (i64 4586357551 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357553 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357550 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586357552 to ptr), align 16
  br label %ifend2846.i.i

ifend2846.i.i:                                    ; preds = %t_end1394.i.i, %ifend2805.i.i
  %ld2848.i.i = load i8, ptr inttoptr (i64 4586357542 to ptr), align 2
  %504 = and i8 %ld2848.i.i, 127
  store i8 %504, ptr inttoptr (i64 4586357554 to ptr), align 2
  store i8 %504, ptr inttoptr (i64 4586357555 to ptr), align 1
  %ld2868.i.i = load i8, ptr inttoptr (i64 4586357554 to ptr), align 2
  %ld2872.i.i = load i8, ptr inttoptr (i64 4586357068 to ptr), align 4
  %505 = xor i8 %ld2872.i.i, %ld2868.i.i
  %506 = and i8 %505, 127
  %cmp2877.i.i = icmp eq i8 %506, 0
  %t2880.i.i = zext i1 %cmp2877.i.i to i8
  store i8 %t2880.i.i, ptr inttoptr (i64 4586357556 to ptr), align 4
  store i8 %t2880.i.i, ptr inttoptr (i64 4586357557 to ptr), align 1
  %ld2896.i.i = load i8, ptr inttoptr (i64 4586357070 to ptr), align 2
  %ld2900.i.i = load i8, ptr inttoptr (i64 4586357554 to ptr), align 2
  %507 = xor i8 %ld2900.i.i, %ld2896.i.i
  %508 = and i8 %507, 127
  %cmp2905.i.i = icmp eq i8 %508, 0
  %t2908.i.i = zext i1 %cmp2905.i.i to i8
  store i8 %t2908.i.i, ptr inttoptr (i64 4586357558 to ptr), align 2
  store i8 %t2908.i.i, ptr inttoptr (i64 4586357559 to ptr), align 1
  %ld2924.i.i = load i8, ptr inttoptr (i64 4586357516 to ptr), align 4
  %509 = and i8 %ld2924.i.i, 3
  %ld2928.i.i = load i8, ptr inttoptr (i64 4586357558 to ptr), align 2
  %510 = shl i8 %ld2928.i.i, 2
  %511 = and i8 %510, 4
  %op2936.i.i2972 = or disjoint i8 %511, %509
  store i8 %op2936.i.i2972, ptr inttoptr (i64 4586357560 to ptr), align 8
  store i8 %op2936.i.i2972, ptr inttoptr (i64 4586357561 to ptr), align 1
  %ld2955.i.i = load i8, ptr inttoptr (i64 4586357558 to ptr), align 2
  %ld2959.i.i = load i8, ptr inttoptr (i64 4586357556 to ptr), align 4
  %512 = or i8 %ld2959.i.i, %ld2955.i.i
  %op2964.i.i2973 = and i8 %512, 1
  store i8 %op2964.i.i2973, ptr inttoptr (i64 4586357562 to ptr), align 2
  store i8 %op2964.i.i2973, ptr inttoptr (i64 4586357563 to ptr), align 1
  %ld2983.i.i = load i8, ptr inttoptr (i64 4586357562 to ptr), align 2
  %513 = and i8 %ld2983.i.i, 1
  %ld2987.i.i = load i8, ptr inttoptr (i64 4586357560 to ptr), align 8
  %514 = and i8 %ld2987.i.i, 7
  %shl2992.i.i = shl nuw i8 %513, %514
  store i8 %shl2992.i.i, ptr inttoptr (i64 4586357564 to ptr), align 4
  store i8 %shl2992.i.i, ptr inttoptr (i64 4586357565 to ptr), align 1
  %ld3011.i.i = load i8, ptr inttoptr (i64 4586357564 to ptr), align 4
  store i8 %ld3011.i.i, ptr inttoptr (i64 4586357566 to ptr), align 2
  store i8 %ld3011.i.i, ptr inttoptr (i64 4586357567 to ptr), align 1
  %ld3031.i.i = load i8, ptr inttoptr (i64 4586357542 to ptr), align 2
  %515 = and i8 %ld3031.i.i, 127
  store i8 %515, ptr inttoptr (i64 4586357568 to ptr), align 64
  store i8 %515, ptr inttoptr (i64 4586357569 to ptr), align 1
  %ld3051.i.i = load i8, ptr inttoptr (i64 4586357568 to ptr), align 64
  %ld3055.i.i = load i8, ptr inttoptr (i64 4586357080 to ptr), align 8
  %516 = xor i8 %ld3055.i.i, %ld3051.i.i
  %517 = and i8 %516, 127
  %cmp3060.i.i = icmp eq i8 %517, 0
  %t3063.i.i = zext i1 %cmp3060.i.i to i8
  store i8 %t3063.i.i, ptr inttoptr (i64 4586357570 to ptr), align 2
  store i8 %t3063.i.i, ptr inttoptr (i64 4586357571 to ptr), align 1
  %ld3079.i.i = load i8, ptr inttoptr (i64 4586357542 to ptr), align 2
  %518 = and i8 %ld3079.i.i, 127
  store i8 %518, ptr inttoptr (i64 4586357572 to ptr), align 4
  store i8 %518, ptr inttoptr (i64 4586357573 to ptr), align 1
  %ld3099.i.i = load i8, ptr inttoptr (i64 4586357154 to ptr), align 2
  %ld3103.i.i = load i8, ptr inttoptr (i64 4586357572 to ptr), align 4
  %519 = xor i8 %ld3103.i.i, %ld3099.i.i
  %520 = and i8 %519, 127
  %cmp3108.i.i = icmp eq i8 %520, 0
  %t3111.i.i = zext i1 %cmp3108.i.i to i8
  store i8 %t3111.i.i, ptr inttoptr (i64 4586357574 to ptr), align 2
  store i8 %t3111.i.i, ptr inttoptr (i64 4586357575 to ptr), align 1
  %ld3127.i.i = load i8, ptr inttoptr (i64 4586357572 to ptr), align 4
  %ld3131.i.i = load i8, ptr inttoptr (i64 4586357156 to ptr), align 4
  %521 = xor i8 %ld3131.i.i, %ld3127.i.i
  %522 = and i8 %521, 127
  %cmp3136.i.i = icmp eq i8 %522, 0
  %t3139.i.i = zext i1 %cmp3136.i.i to i8
  store i8 %t3139.i.i, ptr inttoptr (i64 4586357576 to ptr), align 8
  store i8 %t3139.i.i, ptr inttoptr (i64 4586357577 to ptr), align 1
  %ld3155.i.i = load i8, ptr inttoptr (i64 4586357574 to ptr), align 2
  %ld3159.i.i = load i8, ptr inttoptr (i64 4586357576 to ptr), align 8
  %523 = or i8 %ld3159.i.i, %ld3155.i.i
  %op3164.i.i2974 = and i8 %523, 1
  store i8 %op3164.i.i2974, ptr inttoptr (i64 4586357578 to ptr), align 2
  store i8 %op3164.i.i2974, ptr inttoptr (i64 4586357579 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357581 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357580 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4586357582 to ptr), align 2
  %ld3193.i.i = load i8, ptr inttoptr (i64 4586357578 to ptr), align 2
  %524 = and i8 %ld3193.i.i, 1
  %cmp3196.i.i.not = icmp eq i8 %524, 0
  br i1 %cmp3196.i.i.not, label %ifend3281.i.i, label %ifend3240.i.i

ifend3240.i.i:                                    ; preds = %ifend2846.i.i
  store i8 1, ptr inttoptr (i64 4586357581 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357583 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357580 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586357582 to ptr), align 2
  br label %ifend3281.i.i

ifend3281.i.i:                                    ; preds = %ifend2846.i.i, %ifend3240.i.i
  %ld3283.i.i = load i8, ptr inttoptr (i64 4586357572 to ptr), align 4
  %525 = lshr i8 %ld3283.i.i, 5
  %526 = and i8 %525, 1
  store i8 %526, ptr inttoptr (i64 4586357584 to ptr), align 16
  store i8 %526, ptr inttoptr (i64 4586357585 to ptr), align 1
  %ld3307.i.i = load i8, ptr inttoptr (i64 4586357584 to ptr), align 16
  %527 = and i8 %ld3307.i.i, 1
  %cmp3313.i.i = icmp eq i8 %527, 0
  %.3045 = select i1 %cmp3313.i.i, ptr inttoptr (i64 4586357432 to ptr), ptr inttoptr (i64 4586357424 to ptr)
  %cnd3329.i.i.in = load i32, ptr %.3045, align 8
  store i32 %cnd3329.i.i.in, ptr inttoptr (i64 4586357586 to ptr), align 2
  store i32 %cnd3329.i.i.in, ptr inttoptr (i64 4586357590 to ptr), align 2
  store i32 0, ptr inttoptr (i64 4586358683 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586358682 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4586358692 to ptr), align 4
  %ld3357.i.i = load i8, ptr inttoptr (i64 4586357578 to ptr), align 2
  %528 = and i8 %ld3357.i.i, 1
  %cmp3360.i.i.not = icmp eq i8 %528, 0
  br i1 %cmp3360.i.i.not, label %ifend3445.i.i, label %ifend3404.i.i

ifend3404.i.i:                                    ; preds = %ifend3281.i.i
  %ld3366.i.i = load i32, ptr inttoptr (i64 4586357586 to ptr), align 2
  store i32 %ld3366.i.i, ptr inttoptr (i64 4586358683 to ptr), align 1
  store i32 %ld3366.i.i, ptr inttoptr (i64 4586358693 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586358682 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358692 to ptr), align 4
  br label %ifend3445.i.i

ifend3445.i.i:                                    ; preds = %ifend3281.i.i, %ifend3404.i.i
  %vid1947.i.i.0 = phi i32 [ %ld3366.i.i, %ifend3404.i.i ], [ 0, %ifend3281.i.i ]
  %component_id_id1947.i.i.0 = phi i64 [ 160, %ifend3404.i.i ], [ 0, %ifend3281.i.i ]
  %component_top_id_id1947.i.i.0 = phi i64 [ 2315099362905850646, %ifend3404.i.i ], [ 0, %ifend3281.i.i ]
  %ld3447.i.i = load i8, ptr inttoptr (i64 4586357542 to ptr), align 2
  %529 = and i8 %ld3447.i.i, 127
  store i8 %529, ptr inttoptr (i64 4586357594 to ptr), align 2
  store i8 %529, ptr inttoptr (i64 4586357595 to ptr), align 1
  %ld3467.i.i = load i8, ptr inttoptr (i64 4586357594 to ptr), align 2
  %ld3471.i.i = load i8, ptr inttoptr (i64 4586357174 to ptr), align 2
  %530 = xor i8 %ld3471.i.i, %ld3467.i.i
  %531 = and i8 %530, 127
  %cmp3476.i.i = icmp eq i8 %531, 0
  %t3479.i.i = zext i1 %cmp3476.i.i to i8
  store i8 %t3479.i.i, ptr inttoptr (i64 4586357596 to ptr), align 4
  store i8 %t3479.i.i, ptr inttoptr (i64 4586357597 to ptr), align 1
  %ld3495.i.i = load i8, ptr inttoptr (i64 4586357176 to ptr), align 8
  %ld3499.i.i = load i8, ptr inttoptr (i64 4586357594 to ptr), align 2
  %532 = xor i8 %ld3499.i.i, %ld3495.i.i
  %533 = and i8 %532, 127
  %cmp3504.i.i = icmp eq i8 %533, 0
  %t3507.i.i = zext i1 %cmp3504.i.i to i8
  store i8 %t3507.i.i, ptr inttoptr (i64 4586357598 to ptr), align 2
  store i8 %t3507.i.i, ptr inttoptr (i64 4586357599 to ptr), align 1
  %ld3523.i.i = load i8, ptr inttoptr (i64 4586357598 to ptr), align 2
  %ld3527.i.i = load i8, ptr inttoptr (i64 4586357596 to ptr), align 4
  %534 = or i8 %ld3527.i.i, %ld3523.i.i
  %op3532.i.i2975 = and i8 %534, 1
  store i8 %op3532.i.i2975, ptr inttoptr (i64 4586357600 to ptr), align 32
  store i8 %op3532.i.i2975, ptr inttoptr (i64 4586357601 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357603 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357602 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4586357604 to ptr), align 4
  %ld3561.i.i = load i8, ptr inttoptr (i64 4586357600 to ptr), align 32
  %535 = and i8 %ld3561.i.i, 1
  %cmp3564.i.i.not = icmp eq i8 %535, 0
  br i1 %cmp3564.i.i.not, label %ifend3649.i.i, label %ifend3608.i.i

ifend3608.i.i:                                    ; preds = %ifend3445.i.i
  store i8 1, ptr inttoptr (i64 4586357603 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357605 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357602 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586357604 to ptr), align 4
  br label %ifend3649.i.i

ifend3649.i.i:                                    ; preds = %ifend3445.i.i, %ifend3608.i.i
  %ld3651.i.i = load i8, ptr inttoptr (i64 4586357551 to ptr), align 1
  %ld3655.i.i = load i8, ptr inttoptr (i64 4586357603 to ptr), align 1
  %536 = or i8 %ld3655.i.i, %ld3651.i.i
  %ld3663.i.i = load i8, ptr inttoptr (i64 4586357556 to ptr), align 4
  %op3660.i.i29762978 = or i8 %536, %ld3663.i.i
  %op3668.i.i2977 = and i8 %op3660.i.i29762978, 1
  store i8 %op3668.i.i2977, ptr inttoptr (i64 4586357606 to ptr), align 2
  store i8 %op3668.i.i2977, ptr inttoptr (i64 4586357607 to ptr), align 1
  %ld3687.i.i = load i8, ptr inttoptr (i64 4586357600 to ptr), align 32
  %537 = and i8 %ld3687.i.i, 1
  %cmp3690.i.i.not = icmp eq i8 %537, 0
  br i1 %cmp3690.i.i.not, label %ifend3775.i.i, label %then3693.i.i

then3693.i.i:                                     ; preds = %ifend3649.i.i
  %ld3696.i.i = load i32, ptr inttoptr (i64 4586357216 to ptr), align 32
  %cmp3717.i.i.not = icmp eq i32 %vid1947.i.i.0, %ld3696.i.i
  %or.cond3046 = select i1 %cmp3360.i.i.not, i1 true, i1 %cmp3717.i.i.not
  br i1 %or.cond3046, label %ifend3734.i.i, label %then3723.i.i

then3723.i.i:                                     ; preds = %then3693.i.i
  %z3713.i.i = zext i32 %ld3696.i.i to i64
  %z3710.i.i = zext i32 %vid1947.i.i.0 to i64
  store i64 %component_id_id1947.i.i.0, ptr inttoptr (i64 4476665896 to ptr), align 8
  store i64 141, ptr inttoptr (i64 4476665904 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4476665912 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665920 to ptr), align 64
  store i64 %component_top_id_id1947.i.i.0, ptr inttoptr (i64 4476665928 to ptr), align 8
  store i64 3150318956804994448, ptr inttoptr (i64 4476665936 to ptr), align 16
  store i64 132, ptr inttoptr (i64 4476665960 to ptr), align 8
  store i64 %z3710.i.i, ptr inttoptr (i64 4476665944 to ptr), align 8
  store i64 %z3713.i.i, ptr inttoptr (i64 4476665952 to ptr), align 32
  br label %ifend3734.i.i

ifend3734.i.i:                                    ; preds = %then3693.i.i, %then3723.i.i
  %op3743.i.i2979 = or i32 %ld3696.i.i, %vid1947.i.i.0
  store i32 %ld3696.i.i, ptr inttoptr (i64 4586358683 to ptr), align 1
  store i32 %ld3696.i.i, ptr inttoptr (i64 4586358698 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358682 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358697 to ptr), align 1
  br label %ifend3775.i.i

ifend3775.i.i:                                    ; preds = %ifend3649.i.i, %ifend3734.i.i
  %vid1947.i.i.1 = phi i32 [ %op3743.i.i2979, %ifend3734.i.i ], [ %vid1947.i.i.0, %ifend3649.i.i ]
  %component_id_id1947.i.i.1 = phi i64 [ 141, %ifend3734.i.i ], [ %component_id_id1947.i.i.0, %ifend3649.i.i ]
  %component_top_id_id1947.i.i.1 = phi i64 [ 3150318956804994448, %ifend3734.i.i ], [ %component_top_id_id1947.i.i.0, %ifend3649.i.i ]
  %ld3777.i.i = load i8, ptr inttoptr (i64 4586357542 to ptr), align 2
  %538 = and i8 %ld3777.i.i, 127
  store i8 %538, ptr inttoptr (i64 4586357608 to ptr), align 8
  store i8 %538, ptr inttoptr (i64 4586357609 to ptr), align 1
  %ld3797.i.i = load i8, ptr inttoptr (i64 4586357178 to ptr), align 2
  %ld3801.i.i = load i8, ptr inttoptr (i64 4586357608 to ptr), align 8
  %539 = xor i8 %ld3801.i.i, %ld3797.i.i
  %540 = and i8 %539, 127
  %cmp3806.i.i = icmp eq i8 %540, 0
  %t3809.i.i = zext i1 %cmp3806.i.i to i8
  store i8 %t3809.i.i, ptr inttoptr (i64 4586357610 to ptr), align 2
  store i8 %t3809.i.i, ptr inttoptr (i64 4586357611 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4586357613 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357612 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4586357617 to ptr), align 1
  %ld3835.i.i = load i8, ptr inttoptr (i64 4586357610 to ptr), align 2
  %541 = and i8 %ld3835.i.i, 1
  %cmp3838.i.i.not = icmp eq i8 %541, 0
  br i1 %cmp3838.i.i.not, label %ifend3923.i.i, label %ifend3882.i.i

ifend3882.i.i:                                    ; preds = %ifend3775.i.i
  %ld3844.i.i = load i32, ptr inttoptr (i64 4586357464 to ptr), align 8
  store i32 %ld3844.i.i, ptr inttoptr (i64 4586357613 to ptr), align 1
  store i32 %ld3844.i.i, ptr inttoptr (i64 4586357618 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586357612 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586357617 to ptr), align 1
  br label %ifend3923.i.i

ifend3923.i.i:                                    ; preds = %ifend3775.i.i, %ifend3882.i.i
  %ld3925.i.i = load i8, ptr inttoptr (i64 4586357542 to ptr), align 2
  %542 = and i8 %ld3925.i.i, 127
  store i8 %542, ptr inttoptr (i64 4586357622 to ptr), align 2
  store i8 %542, ptr inttoptr (i64 4586357623 to ptr), align 1
  %ld3945.i.i = load i8, ptr inttoptr (i64 4586357180 to ptr), align 4
  %ld3949.i.i = load i8, ptr inttoptr (i64 4586357622 to ptr), align 2
  %543 = xor i8 %ld3949.i.i, %ld3945.i.i
  %544 = and i8 %543, 127
  %cmp3954.i.i = icmp eq i8 %544, 0
  %t3957.i.i = zext i1 %cmp3954.i.i to i8
  store i8 %t3957.i.i, ptr inttoptr (i64 4586357624 to ptr), align 8
  store i8 %t3957.i.i, ptr inttoptr (i64 4586357625 to ptr), align 1
  %ld3973.i.i = load i8, ptr inttoptr (i64 4586357624 to ptr), align 8
  %ld3977.i.i = load i8, ptr inttoptr (i64 4586357490 to ptr), align 2
  %545 = and i8 %ld3973.i.i, 1
  %op3982.i.i2980 = and i8 %545, %ld3977.i.i
  store i8 %op3982.i.i2980, ptr inttoptr (i64 4586357626 to ptr), align 2
  store i8 %op3982.i.i2980, ptr inttoptr (i64 4586357627 to ptr), align 1
  %ld4001.i.i = load i8, ptr inttoptr (i64 4586357622 to ptr), align 2
  %ld4005.i.i = load i8, ptr inttoptr (i64 4586357182 to ptr), align 2
  %546 = xor i8 %ld4005.i.i, %ld4001.i.i
  %547 = and i8 %546, 127
  %cmp4010.i.i = icmp eq i8 %547, 0
  %t4013.i.i = zext i1 %cmp4010.i.i to i8
  store i8 %t4013.i.i, ptr inttoptr (i64 4586357628 to ptr), align 4
  store i8 %t4013.i.i, ptr inttoptr (i64 4586357629 to ptr), align 1
  %ld4029.i.i = load i8, ptr inttoptr (i64 4586357626 to ptr), align 2
  %ld4033.i.i = load i8, ptr inttoptr (i64 4586357628 to ptr), align 4
  %548 = or i8 %ld4033.i.i, %ld4029.i.i
  %op4038.i.i2981 = and i8 %548, 1
  store i8 %op4038.i.i2981, ptr inttoptr (i64 4586357630 to ptr), align 2
  store i8 %op4038.i.i2981, ptr inttoptr (i64 4586357631 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357633 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357632 to ptr), align 128
  store i8 0, ptr inttoptr (i64 4586357634 to ptr), align 2
  %ld4067.i.i = load i8, ptr inttoptr (i64 4586357630 to ptr), align 2
  %549 = and i8 %ld4067.i.i, 1
  %cmp4070.i.i.not = icmp eq i8 %549, 0
  br i1 %cmp4070.i.i.not, label %ifend4155.i.i, label %ifend4114.i.i

ifend4114.i.i:                                    ; preds = %ifend3923.i.i
  store i8 1, ptr inttoptr (i64 4586357633 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357635 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586357632 to ptr), align 128
  store i8 1, ptr inttoptr (i64 4586357634 to ptr), align 2
  br label %ifend4155.i.i

ifend4155.i.i:                                    ; preds = %ifend3923.i.i, %ifend4114.i.i
  %ld4157.i.i = load i8, ptr inttoptr (i64 4586357633 to ptr), align 1
  %ld4161.i.i = load i8, ptr inttoptr (i64 4586357581 to ptr), align 1
  %550 = or i8 %ld4161.i.i, %ld4157.i.i
  %ld4169.i.i = load i8, ptr inttoptr (i64 4586357606 to ptr), align 2
  %op4166.i.i29822984 = or i8 %550, %ld4169.i.i
  %op4174.i.i2983 = and i8 %op4166.i.i29822984, 1
  store i8 %op4174.i.i2983, ptr inttoptr (i64 4586357636 to ptr), align 4
  store i8 %op4174.i.i2983, ptr inttoptr (i64 4586357637 to ptr), align 1
  %ld4193.i.i = load i32, ptr inttoptr (i64 4586357254 to ptr), align 2
  %551 = lshr i32 %ld4193.i.i, 7
  %552 = trunc i32 %551 to i8
  %t4201.i.i = and i8 %552, 31
  store i8 %t4201.i.i, ptr inttoptr (i64 4586357638 to ptr), align 2
  store i8 %t4201.i.i, ptr inttoptr (i64 4586357639 to ptr), align 1
  %ld4217.i.i = load i8, ptr inttoptr (i64 4586357638 to ptr), align 2
  %553 = shl i8 %ld4217.i.i, 2
  %554 = and i8 %553, 124
  store i8 %554, ptr inttoptr (i64 4586357640 to ptr), align 8
  store i8 %554, ptr inttoptr (i64 4586357641 to ptr), align 1
  %ld4240.i.i = load i8, ptr inttoptr (i64 4586357640 to ptr), align 8
  %555 = and i8 %ld4240.i.i, 127
  %cmp4244.i.i = icmp eq i8 %555, 0
  %t4247.i.i = zext i1 %cmp4244.i.i to i8
  store i8 %t4247.i.i, ptr inttoptr (i64 4586357642 to ptr), align 2
  store i8 %t4247.i.i, ptr inttoptr (i64 4586357643 to ptr), align 1
  %ld4263.i.i = load i8, ptr inttoptr (i64 4586357642 to ptr), align 2
  %556 = and i8 %ld4263.i.i, 1
  %557 = xor i8 %556, 1
  store i8 %557, ptr inttoptr (i64 4586357644 to ptr), align 4
  store i8 %557, ptr inttoptr (i64 4586357645 to ptr), align 1
  %ld4286.i.i = load i8, ptr inttoptr (i64 4586357636 to ptr), align 4
  %ld4290.i.i = load i8, ptr inttoptr (i64 4586357644 to ptr), align 4
  %558 = and i8 %ld4286.i.i, 1
  %op4295.i.i2985 = and i8 %558, %ld4290.i.i
  store i8 %op4295.i.i2985, ptr inttoptr (i64 4586357646 to ptr), align 2
  store i8 %op4295.i.i2985, ptr inttoptr (i64 4586357647 to ptr), align 1
  %ld4314.i.i = load i32, ptr inttoptr (i64 4586357254 to ptr), align 2
  %559 = lshr i32 %ld4314.i.i, 20
  %560 = trunc i32 %559 to i8
  %t4322.i.i = and i8 %560, 31
  store i8 %t4322.i.i, ptr inttoptr (i64 4586357648 to ptr), align 16
  store i8 %t4322.i.i, ptr inttoptr (i64 4586357649 to ptr), align 1
  %ld4338.i.i = load i8, ptr inttoptr (i64 4586357648 to ptr), align 16
  %561 = shl i8 %ld4338.i.i, 2
  %562 = and i8 %561, 124
  store i8 %562, ptr inttoptr (i64 4586357650 to ptr), align 2
  store i8 %562, ptr inttoptr (i64 4586357651 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4586357653 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357652 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4586357657 to ptr), align 1
  %ld4377.i.i = load i8, ptr inttoptr (i64 4586357240 to ptr), align 8
  %563 = and i8 %ld4377.i.i, 1
  %cmp4380.i.i.not = icmp eq i8 %563, 0
  br i1 %cmp4380.i.i.not, label %ifend4465.i.i, label %ifend4424.i.i

ifend4424.i.i:                                    ; preds = %ifend4155.i.i
  %ld4386.i.i = load i32, ptr inttoptr (i64 4586358745 to ptr), align 1
  store i32 %ld4386.i.i, ptr inttoptr (i64 4586357653 to ptr), align 1
  store i32 %ld4386.i.i, ptr inttoptr (i64 4586357658 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586357652 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586357657 to ptr), align 1
  br label %ifend4465.i.i

ifend4465.i.i:                                    ; preds = %ifend4155.i.i, %ifend4424.i.i
  %ld4467.i.i = load i32, ptr inttoptr (i64 4586357653 to ptr), align 1
  store i32 %ld4467.i.i, ptr inttoptr (i64 4586357662 to ptr), align 2
  store i32 %ld4467.i.i, ptr inttoptr (i64 4586357666 to ptr), align 2
  %ld4487.i.i = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %564 = lshr i32 %ld4487.i.i, 31
  %t4495.i.i = trunc nuw nsw i32 %564 to i8
  store i8 %t4495.i.i, ptr inttoptr (i64 4586357670 to ptr), align 2
  store i8 %t4495.i.i, ptr inttoptr (i64 4586357671 to ptr), align 1
  %ld4511.i.i = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %565 = lshr i32 %ld4511.i.i, 31
  %t4519.i.i = trunc nuw nsw i32 %565 to i8
  store i8 %t4519.i.i, ptr inttoptr (i64 4586357672 to ptr), align 8
  store i8 %t4519.i.i, ptr inttoptr (i64 4586357673 to ptr), align 1
  %ld4535.i.i = load i8, ptr inttoptr (i64 4586357672 to ptr), align 8
  %566 = and i8 %ld4535.i.i, 1
  %cmp4541.i.i = icmp eq i8 %566, 0
  br i1 %cmp4541.i.i, label %t_end4546.i.i, label %t_else4545.i.i

t_else4545.i.i:                                   ; preds = %ifend4465.i.i
  %ld4548.i.i = load i32, ptr inttoptr (i64 4586357028 to ptr), align 4
  br label %t_end4546.i.i

t_end4546.i.i:                                    ; preds = %ifend4465.i.i, %t_else4545.i.i
  %cnd4552.i.i = phi i32 [ %ld4548.i.i, %t_else4545.i.i ], [ 0, %ifend4465.i.i ]
  store i32 %cnd4552.i.i, ptr inttoptr (i64 4586357674 to ptr), align 2
  store i32 %cnd4552.i.i, ptr inttoptr (i64 4586357678 to ptr), align 2
  %ld4570.i.i = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %z4571.i.i = zext i32 %ld4570.i.i to i64
  %ld4574.i.i = load i32, ptr inttoptr (i64 4586357674 to ptr), align 2
  %z4575.i.i = zext i32 %ld4574.i.i to i64
  %shl4577.i.i = shl nuw i64 %z4575.i.i, 32
  %op4578.i.i = or disjoint i64 %shl4577.i.i, %z4571.i.i
  store i64 %op4578.i.i, ptr inttoptr (i64 4586357682 to ptr), align 2
  store i64 %op4578.i.i, ptr inttoptr (i64 4586357690 to ptr), align 2
  %ld4584.i.i = load i8, ptr inttoptr (i64 4586357506 to ptr), align 2
  %567 = and i8 %ld4584.i.i, 1
  %cmp4590.i.i = icmp eq i8 %567, 0
  br i1 %cmp4590.i.i, label %t_then4593.i.i, label %t_else4594.i.i

t_then4593.i.i:                                   ; preds = %t_end4546.i.i
  %ld4597.i.i = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %z4598.i.i = zext i32 %ld4597.i.i to i64
  br label %t_end4595.i.i

t_else4594.i.i:                                   ; preds = %t_end4546.i.i
  %ld4601.i.i = load i64, ptr inttoptr (i64 4586357682 to ptr), align 2
  br label %t_end4595.i.i

t_end4595.i.i:                                    ; preds = %t_else4594.i.i, %t_then4593.i.i
  %cnd4602.i.i = phi i64 [ %z4598.i.i, %t_then4593.i.i ], [ %ld4601.i.i, %t_else4594.i.i ]
  store i64 %cnd4602.i.i, ptr inttoptr (i64 4586357698 to ptr), align 2
  store i64 %cnd4602.i.i, ptr inttoptr (i64 4586357706 to ptr), align 2
  %ld4608.i.i = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %568 = sub i32 0, %ld4608.i.i
  store i32 %568, ptr inttoptr (i64 4586357714 to ptr), align 2
  store i32 %568, ptr inttoptr (i64 4586357718 to ptr), align 2
  %ld4629.i.i = load i8, ptr inttoptr (i64 4586357670 to ptr), align 2
  %569 = and i8 %ld4629.i.i, 1
  %cmp4635.i.i = icmp eq i8 %569, 0
  %.val3148 = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %.val3149 = load i32, ptr inttoptr (i64 4586357714 to ptr), align 2
  %cnd4651.i.i.in = select i1 %cmp4635.i.i, i32 %.val3148, i32 %.val3149
  store i32 %cnd4651.i.i.in, ptr inttoptr (i64 4586357722 to ptr), align 2
  store i32 %cnd4651.i.i.in, ptr inttoptr (i64 4586357726 to ptr), align 2
  %ld4669.i.i = load i8, ptr inttoptr (i64 4586357498 to ptr), align 2
  %570 = and i8 %ld4669.i.i, 1
  %cmp4675.i.i = icmp eq i8 %570, 0
  %.val3150 = load i32, ptr inttoptr (i64 4586357722 to ptr), align 2
  %.val3151 = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %cnd4691.i.i.in = select i1 %cmp4675.i.i, i32 %.val3150, i32 %.val3151
  store i32 %cnd4691.i.i.in, ptr inttoptr (i64 4586357730 to ptr), align 2
  store i32 %cnd4691.i.i.in, ptr inttoptr (i64 4586357734 to ptr), align 2
  %ld4709.i.i = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %cmp4713.i.i = icmp eq i32 %ld4709.i.i, 0
  %t4716.i.i = zext i1 %cmp4713.i.i to i8
  store i8 %t4716.i.i, ptr inttoptr (i64 4586357738 to ptr), align 2
  store i8 %t4716.i.i, ptr inttoptr (i64 4586357739 to ptr), align 1
  %ld4732.i.i = load i32, ptr inttoptr (i64 4586357662 to ptr), align 2
  %571 = lshr i32 %ld4732.i.i, 31
  %t4740.i.i = trunc nuw nsw i32 %571 to i8
  store i8 %t4740.i.i, ptr inttoptr (i64 4586357740 to ptr), align 4
  store i8 %t4740.i.i, ptr inttoptr (i64 4586357741 to ptr), align 1
  %ld4756.i.i = load i32, ptr inttoptr (i64 4586357653 to ptr), align 1
  store i32 %ld4756.i.i, ptr inttoptr (i64 4586357742 to ptr), align 2
  store i32 %ld4756.i.i, ptr inttoptr (i64 4586357746 to ptr), align 2
  %ld4776.i.i = load i32, ptr inttoptr (i64 4586357742 to ptr), align 2
  %t4783.i.i = trunc i32 %ld4776.i.i to i8
  store i8 %t4783.i.i, ptr inttoptr (i64 4586357750 to ptr), align 2
  store i8 %t4783.i.i, ptr inttoptr (i64 4586357751 to ptr), align 1
  %ld4799.i.i = load i32, ptr inttoptr (i64 4586357742 to ptr), align 2
  %t4806.i.i = trunc i32 %ld4799.i.i to i16
  store i16 %t4806.i.i, ptr inttoptr (i64 4586357752 to ptr), align 8
  store i16 %t4806.i.i, ptr inttoptr (i64 4586357754 to ptr), align 2
  %ld4822.i.i = load i8, ptr inttoptr (i64 4586357518 to ptr), align 2
  %572 = and i8 %ld4822.i.i, 1
  %cmp4828.i.i = icmp eq i8 %572, 0
  br i1 %cmp4828.i.i, label %t_then4831.i.i, label %t_else4832.i.i

t_then4831.i.i:                                   ; preds = %t_end4595.i.i
  %ld4835.i.i = load i8, ptr inttoptr (i64 4586357750 to ptr), align 2
  %z4836.i.i = zext i8 %ld4835.i.i to i32
  br label %t_end4833.i.i

t_else4832.i.i:                                   ; preds = %t_end4595.i.i
  %ld4839.i.i = load i16, ptr inttoptr (i64 4586357752 to ptr), align 8
  %z4840.i.i = zext i16 %ld4839.i.i to i32
  br label %t_end4833.i.i

t_end4833.i.i:                                    ; preds = %t_else4832.i.i, %t_then4831.i.i
  %cnd4844.i.i = phi i32 [ %z4836.i.i, %t_then4831.i.i ], [ %z4840.i.i, %t_else4832.i.i ]
  store i32 %cnd4844.i.i, ptr inttoptr (i64 4586357756 to ptr), align 4
  store i32 %cnd4844.i.i, ptr inttoptr (i64 4586357760 to ptr), align 1024
  %ld4862.i.i = load i8, ptr inttoptr (i64 4586357520 to ptr), align 16
  %573 = and i8 %ld4862.i.i, 1
  %cmp4868.i.i = icmp eq i8 %573, 0
  %.3048 = select i1 %cmp4868.i.i, ptr inttoptr (i64 4586357756 to ptr), ptr inttoptr (i64 4586357742 to ptr)
  %cnd4884.i.i.in = load i32, ptr %.3048, align 2
  store i32 %cnd4884.i.i.in, ptr inttoptr (i64 4586357764 to ptr), align 4
  store i32 %cnd4884.i.i.in, ptr inttoptr (i64 4586357768 to ptr), align 8
  %ld4902.i.i = load i32, ptr inttoptr (i64 4586357764 to ptr), align 4
  store i32 %ld4902.i.i, ptr inttoptr (i64 4586357772 to ptr), align 4
  store i32 %ld4902.i.i, ptr inttoptr (i64 4586357776 to ptr), align 16
  %ld4922.i.i = load i32, ptr inttoptr (i64 4586357653 to ptr), align 1
  store i32 %ld4922.i.i, ptr inttoptr (i64 4586357780 to ptr), align 4
  store i32 %ld4922.i.i, ptr inttoptr (i64 4586357784 to ptr), align 8
  %ld4942.i.i = load i32, ptr inttoptr (i64 4586357653 to ptr), align 1
  store i32 %ld4942.i.i, ptr inttoptr (i64 4586357788 to ptr), align 4
  store i32 %ld4942.i.i, ptr inttoptr (i64 4586357792 to ptr), align 32
  %ld4962.i.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %574 = trunc i32 %ld4962.i.i to i8
  %t4969.i.i = and i8 %574, 31
  store i8 %t4969.i.i, ptr inttoptr (i64 4586357796 to ptr), align 4
  store i8 %t4969.i.i, ptr inttoptr (i64 4586357797 to ptr), align 1
  %ld4985.i.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %575 = trunc i32 %ld4985.i.i to i8
  %t4992.i.i = and i8 %575, 31
  store i8 %t4992.i.i, ptr inttoptr (i64 4586357798 to ptr), align 2
  store i8 %t4992.i.i, ptr inttoptr (i64 4586357799 to ptr), align 1
  %ld5008.i.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %576 = sub i32 0, %ld5008.i.i
  store i32 %576, ptr inttoptr (i64 4586357800 to ptr), align 8
  store i32 %576, ptr inttoptr (i64 4586357804 to ptr), align 4
  %ld5030.i.i = load i8, ptr inttoptr (i64 4586357492 to ptr), align 4
  %577 = and i8 %ld5030.i.i, 1
  %cmp5036.i.i = icmp eq i8 %577, 0
  %.val3152 = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %.val3153 = load i32, ptr inttoptr (i64 4586357800 to ptr), align 8
  %cnd5052.i.i.in = select i1 %cmp5036.i.i, i32 %.val3152, i32 %.val3153
  store i32 %cnd5052.i.i.in, ptr inttoptr (i64 4586357808 to ptr), align 16
  store i32 %cnd5052.i.i.in, ptr inttoptr (i64 4586357812 to ptr), align 4
  %ld5070.i.i = load i32, ptr inttoptr (i64 4586357254 to ptr), align 2
  %578 = lshr i32 %ld5070.i.i, 15
  %579 = trunc i32 %578 to i8
  %t5078.i.i = and i8 %579, 31
  store i8 %t5078.i.i, ptr inttoptr (i64 4586357816 to ptr), align 8
  store i8 %t5078.i.i, ptr inttoptr (i64 4586357817 to ptr), align 1
  %ld5094.i.i = load i8, ptr inttoptr (i64 4586357816 to ptr), align 8
  %580 = shl i8 %ld5094.i.i, 2
  %581 = and i8 %580, 124
  store i8 %581, ptr inttoptr (i64 4586357818 to ptr), align 2
  store i8 %581, ptr inttoptr (i64 4586357819 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4586357821 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586357820 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4586357825 to ptr), align 1
  %ld5133.i.i = load i8, ptr inttoptr (i64 4586357240 to ptr), align 8
  %582 = and i8 %ld5133.i.i, 1
  %cmp5136.i.i.not = icmp eq i8 %582, 0
  br i1 %cmp5136.i.i.not, label %ifend5221.i.i, label %ifend5180.i.i

ifend5180.i.i:                                    ; preds = %t_end4833.i.i
  %ld5142.i.i = load i32, ptr inttoptr (i64 4586358753 to ptr), align 1
  store i32 %ld5142.i.i, ptr inttoptr (i64 4586357821 to ptr), align 1
  store i32 %ld5142.i.i, ptr inttoptr (i64 4586357826 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586357820 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586357825 to ptr), align 1
  br label %ifend5221.i.i

ifend5221.i.i:                                    ; preds = %t_end4833.i.i, %ifend5180.i.i
  %ld5223.i.i = load i32, ptr inttoptr (i64 4586357821 to ptr), align 1
  store i32 %ld5223.i.i, ptr inttoptr (i64 4586357836 to ptr), align 4
  store i32 %ld5223.i.i, ptr inttoptr (i64 4586357840 to ptr), align 16
  %ld5243.i.i = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %583 = lshr i32 %ld5243.i.i, 31
  %t5251.i.i = trunc nuw nsw i32 %583 to i8
  store i8 %t5251.i.i, ptr inttoptr (i64 4586357844 to ptr), align 4
  store i8 %t5251.i.i, ptr inttoptr (i64 4586357845 to ptr), align 1
  %ld5267.i.i = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %584 = lshr i32 %ld5267.i.i, 31
  %t5275.i.i = trunc nuw nsw i32 %584 to i8
  store i8 %t5275.i.i, ptr inttoptr (i64 4586357846 to ptr), align 2
  store i8 %t5275.i.i, ptr inttoptr (i64 4586357847 to ptr), align 1
  %ld5291.i.i = load i8, ptr inttoptr (i64 4586357846 to ptr), align 2
  %585 = and i8 %ld5291.i.i, 1
  %cmp5297.i.i = icmp eq i8 %585, 0
  br i1 %cmp5297.i.i, label %t_end5302.i.i, label %t_else5301.i.i

t_else5301.i.i:                                   ; preds = %ifend5221.i.i
  %ld5304.i.i = load i32, ptr inttoptr (i64 4586357044 to ptr), align 4
  br label %t_end5302.i.i

t_end5302.i.i:                                    ; preds = %ifend5221.i.i, %t_else5301.i.i
  %cnd5308.i.i = phi i32 [ %ld5304.i.i, %t_else5301.i.i ], [ 0, %ifend5221.i.i ]
  store i32 %cnd5308.i.i, ptr inttoptr (i64 4586357848 to ptr), align 8
  store i32 %cnd5308.i.i, ptr inttoptr (i64 4586357852 to ptr), align 4
  %ld5326.i.i = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %z5327.i.i = zext i32 %ld5326.i.i to i64
  %ld5330.i.i = load i32, ptr inttoptr (i64 4586357848 to ptr), align 8
  %z5331.i.i = zext i32 %ld5330.i.i to i64
  %shl5333.i.i = shl nuw i64 %z5331.i.i, 32
  %op5334.i.i = or disjoint i64 %shl5333.i.i, %z5327.i.i
  store i64 %op5334.i.i, ptr inttoptr (i64 4586357856 to ptr), align 32
  store i64 %op5334.i.i, ptr inttoptr (i64 4586357864 to ptr), align 8
  %ld5340.i.i = load i8, ptr inttoptr (i64 4586357508 to ptr), align 4
  %586 = and i8 %ld5340.i.i, 1
  %cmp5346.i.i = icmp eq i8 %586, 0
  br i1 %cmp5346.i.i, label %t_then5349.i.i, label %t_else5350.i.i

t_then5349.i.i:                                   ; preds = %t_end5302.i.i
  %ld5353.i.i = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %z5354.i.i = zext i32 %ld5353.i.i to i64
  br label %t_end5351.i.i

t_else5350.i.i:                                   ; preds = %t_end5302.i.i
  %ld5357.i.i = load i64, ptr inttoptr (i64 4586357856 to ptr), align 32
  br label %t_end5351.i.i

t_end5351.i.i:                                    ; preds = %t_else5350.i.i, %t_then5349.i.i
  %cnd5358.i.i = phi i64 [ %z5354.i.i, %t_then5349.i.i ], [ %ld5357.i.i, %t_else5350.i.i ]
  store i64 %cnd5358.i.i, ptr inttoptr (i64 4586357872 to ptr), align 16
  store i64 %cnd5358.i.i, ptr inttoptr (i64 4586357880 to ptr), align 8
  %ld5364.i.i = load i64, ptr inttoptr (i64 4586357872 to ptr), align 16
  %ld5366.i.i = load i64, ptr inttoptr (i64 4586357698 to ptr), align 2
  %op5367.i.i = mul i64 %ld5366.i.i, %ld5364.i.i
  store i64 %op5367.i.i, ptr inttoptr (i64 4586357888 to ptr), align 128
  store i64 %op5367.i.i, ptr inttoptr (i64 4586357896 to ptr), align 8
  %ld5373.i.i = load i64, ptr inttoptr (i64 4586357888 to ptr), align 128
  %t5376.i.i = trunc i64 %ld5373.i.i to i32
  store i32 %t5376.i.i, ptr inttoptr (i64 4586357904 to ptr), align 16
  store i32 %t5376.i.i, ptr inttoptr (i64 4586357908 to ptr), align 4
  %ld5392.i.i = load i64, ptr inttoptr (i64 4586357888 to ptr), align 128
  %shr5393.i.i = lshr i64 %ld5392.i.i, 32
  %t5398.i.i = trunc nuw i64 %shr5393.i.i to i32
  store i32 %t5398.i.i, ptr inttoptr (i64 4586357912 to ptr), align 8
  store i32 %t5398.i.i, ptr inttoptr (i64 4586357916 to ptr), align 4
  %ld5414.i.i = load i8, ptr inttoptr (i64 4586357510 to ptr), align 2
  %587 = and i8 %ld5414.i.i, 1
  %cmp5420.i.i = icmp eq i8 %587, 0
  %.val3154 = load i32, ptr inttoptr (i64 4586357904 to ptr), align 16
  %.val3155 = load i32, ptr inttoptr (i64 4586357912 to ptr), align 8
  %cnd5436.i.i.in = select i1 %cmp5420.i.i, i32 %.val3154, i32 %.val3155
  store i32 %cnd5436.i.i.in, ptr inttoptr (i64 4586357920 to ptr), align 32
  store i32 %cnd5436.i.i.in, ptr inttoptr (i64 4586357924 to ptr), align 4
  %ld5454.i.i = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %588 = sub i32 0, %ld5454.i.i
  store i32 %588, ptr inttoptr (i64 4586357928 to ptr), align 8
  store i32 %588, ptr inttoptr (i64 4586357932 to ptr), align 4
  %ld5476.i.i = load i8, ptr inttoptr (i64 4586357844 to ptr), align 4
  %589 = and i8 %ld5476.i.i, 1
  %cmp5482.i.i = icmp eq i8 %589, 0
  %.val3156 = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %.val3157 = load i32, ptr inttoptr (i64 4586357928 to ptr), align 8
  %cnd5498.i.i.in = select i1 %cmp5482.i.i, i32 %.val3156, i32 %.val3157
  store i32 %cnd5498.i.i.in, ptr inttoptr (i64 4586357936 to ptr), align 16
  store i32 %cnd5498.i.i.in, ptr inttoptr (i64 4586357940 to ptr), align 4
  %ld5516.i.i = load i8, ptr inttoptr (i64 4586357498 to ptr), align 2
  %590 = and i8 %ld5516.i.i, 1
  %cmp5522.i.i = icmp eq i8 %590, 0
  %.val3158 = load i32, ptr inttoptr (i64 4586357936 to ptr), align 16
  %.val3159 = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %cnd5538.i.i.in = select i1 %cmp5522.i.i, i32 %.val3158, i32 %.val3159
  store i32 %cnd5538.i.i.in, ptr inttoptr (i64 4586357944 to ptr), align 8
  store i32 %cnd5538.i.i.in, ptr inttoptr (i64 4586357948 to ptr), align 4
  %ld5556.i.i = load i32, ptr inttoptr (i64 4586357944 to ptr), align 8
  %ld5562.i.i = load i32, ptr inttoptr (i64 4586357730 to ptr), align 2
  %bz.i.i = icmp eq i32 %ld5562.i.i, 0
  %narrow2986 = tail call i32 @llvm.umax.i32(i32 %ld5562.i.i, i32 1)
  %591 = udiv i32 %ld5556.i.i, %narrow2986
  %narrow2987 = select i1 %bz.i.i, i32 0, i32 %591
  store i32 %narrow2987, ptr inttoptr (i64 4586357952 to ptr), align 64
  store i32 %narrow2987, ptr inttoptr (i64 4586357956 to ptr), align 4
  %ld5597.i.i = load i32, ptr inttoptr (i64 4586357952 to ptr), align 64
  %592 = sub i32 0, %ld5597.i.i
  store i32 %592, ptr inttoptr (i64 4586357960 to ptr), align 8
  store i32 %592, ptr inttoptr (i64 4586357964 to ptr), align 4
  %ld5619.i.i = load i32, ptr inttoptr (i64 4586357944 to ptr), align 8
  %ld5625.i.i = load i32, ptr inttoptr (i64 4586357730 to ptr), align 2
  %bz5638.i.i = icmp eq i32 %ld5625.i.i, 0
  %narrow2988 = tail call i32 @llvm.umax.i32(i32 %ld5625.i.i, i32 1)
  %593 = urem i32 %ld5619.i.i, %narrow2988
  %rz.i.i.v = select i1 %bz5638.i.i, i32 %ld5619.i.i, i32 %593
  store i32 %rz.i.i.v, ptr inttoptr (i64 4586357968 to ptr), align 16
  store i32 %rz.i.i.v, ptr inttoptr (i64 4586357972 to ptr), align 4
  %ld5662.i.i = load i32, ptr inttoptr (i64 4586357968 to ptr), align 16
  %594 = sub i32 0, %ld5662.i.i
  store i32 %594, ptr inttoptr (i64 4586357976 to ptr), align 8
  store i32 %594, ptr inttoptr (i64 4586357980 to ptr), align 4
  %ld5684.i.i = load i32, ptr inttoptr (i64 4586357836 to ptr), align 4
  %595 = lshr i32 %ld5684.i.i, 31
  %t5692.i.i = trunc nuw nsw i32 %595 to i8
  store i8 %t5692.i.i, ptr inttoptr (i64 4586357984 to ptr), align 32
  store i8 %t5692.i.i, ptr inttoptr (i64 4586357985 to ptr), align 1
  %ld5708.i.i = load i8, ptr inttoptr (i64 4586357984 to ptr), align 32
  %ld5712.i.i = load i8, ptr inttoptr (i64 4586357512 to ptr), align 8
  %596 = and i8 %ld5708.i.i, 1
  %op5717.i.i2989 = and i8 %596, %ld5712.i.i
  store i8 %op5717.i.i2989, ptr inttoptr (i64 4586357986 to ptr), align 2
  store i8 %op5717.i.i2989, ptr inttoptr (i64 4586357987 to ptr), align 1
  %ld5736.i.i = load i8, ptr inttoptr (i64 4586357986 to ptr), align 2
  %597 = and i8 %ld5736.i.i, 1
  %cmp5742.i.i = icmp eq i8 %597, 0
  %.val3160 = load i32, ptr inttoptr (i64 4586357968 to ptr), align 16
  %.val3161 = load i32, ptr inttoptr (i64 4586357976 to ptr), align 8
  %cnd5758.i.i.in = select i1 %cmp5742.i.i, i32 %.val3160, i32 %.val3161
  store i32 %cnd5758.i.i.in, ptr inttoptr (i64 4586357988 to ptr), align 4
  store i32 %cnd5758.i.i.in, ptr inttoptr (i64 4586357992 to ptr), align 8
  %ld5776.i.i = load i8, ptr inttoptr (i64 4586357740 to ptr), align 4
  %ld5780.i.i = load i8, ptr inttoptr (i64 4586357984 to ptr), align 32
  %598 = xor i8 %ld5780.i.i, %ld5776.i.i
  %op5785.i.i2990 = and i8 %598, 1
  store i8 %op5785.i.i2990, ptr inttoptr (i64 4586357996 to ptr), align 4
  store i8 %op5785.i.i2990, ptr inttoptr (i64 4586357997 to ptr), align 1
  %ld5804.i.i = load i8, ptr inttoptr (i64 4586357512 to ptr), align 8
  %ld5808.i.i = load i8, ptr inttoptr (i64 4586357996 to ptr), align 4
  %599 = and i8 %ld5804.i.i, 1
  %op5813.i.i2991 = and i8 %599, %ld5808.i.i
  store i8 %op5813.i.i2991, ptr inttoptr (i64 4586357998 to ptr), align 2
  store i8 %op5813.i.i2991, ptr inttoptr (i64 4586357999 to ptr), align 1
  %ld5832.i.i = load i8, ptr inttoptr (i64 4586357998 to ptr), align 2
  %600 = and i8 %ld5832.i.i, 1
  %cmp5838.i.i = icmp eq i8 %600, 0
  %.val3162 = load i32, ptr inttoptr (i64 4586357952 to ptr), align 64
  %.val3163 = load i32, ptr inttoptr (i64 4586357960 to ptr), align 8
  %cnd5854.i.i.in = select i1 %cmp5838.i.i, i32 %.val3162, i32 %.val3163
  store i32 %cnd5854.i.i.in, ptr inttoptr (i64 4586358000 to ptr), align 16
  store i32 %cnd5854.i.i.in, ptr inttoptr (i64 4586358004 to ptr), align 4
  %ld5872.i.i = load i8, ptr inttoptr (i64 4586357738 to ptr), align 2
  %601 = and i8 %ld5872.i.i, 1
  %cmp5878.i.i = icmp eq i8 %601, 0
  %cnd5894.i.i.in.in = select i1 %cmp5878.i.i, ptr inttoptr (i64 4586358000 to ptr), ptr inttoptr (i64 4586357036 to ptr)
  %cnd5894.i.i.in = load i32, ptr %cnd5894.i.i.in.in, align 4
  store i32 %cnd5894.i.i.in, ptr inttoptr (i64 4586358008 to ptr), align 8
  store i32 %cnd5894.i.i.in, ptr inttoptr (i64 4586358012 to ptr), align 4
  %ld5912.i.i = load i8, ptr inttoptr (i64 4586357500 to ptr), align 4
  %602 = and i8 %ld5912.i.i, 1
  %cmp5918.i.i = icmp eq i8 %602, 0
  %.val3164 = load i32, ptr inttoptr (i64 4586358008 to ptr), align 8
  %.val3165 = load i32, ptr inttoptr (i64 4586357988 to ptr), align 4
  %cnd5934.i.i.in = select i1 %cmp5918.i.i, i32 %.val3164, i32 %.val3165
  store i32 %cnd5934.i.i.in, ptr inttoptr (i64 4586358016 to ptr), align 256
  store i32 %cnd5934.i.i.in, ptr inttoptr (i64 4586358020 to ptr), align 4
  %ld5952.i.i = load i8, ptr inttoptr (i64 4586357502 to ptr), align 2
  %603 = and i8 %ld5952.i.i, 1
  %cmp5958.i.i = icmp eq i8 %603, 0
  %.val3166 = load i32, ptr inttoptr (i64 4586357920 to ptr), align 32
  %.val3167 = load i32, ptr inttoptr (i64 4586358016 to ptr), align 256
  %cnd5974.i.i.in = select i1 %cmp5958.i.i, i32 %.val3166, i32 %.val3167
  store i32 %cnd5974.i.i.in, ptr inttoptr (i64 4586358024 to ptr), align 8
  store i32 %cnd5974.i.i.in, ptr inttoptr (i64 4586358028 to ptr), align 4
  store i32 0, ptr inttoptr (i64 4586358033 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586358032 to ptr), align 16
  store i8 0, ptr inttoptr (i64 4586358037 to ptr), align 1
  %ld6002.i.i = load i8, ptr inttoptr (i64 4586357548 to ptr), align 4
  %604 = and i8 %ld6002.i.i, 1
  %cmp6005.i.i.not = icmp eq i8 %604, 0
  br i1 %cmp6005.i.i.not, label %ifend6090.i.i, label %ifend6049.i.i

ifend6049.i.i:                                    ; preds = %t_end5351.i.i
  %ld6011.i.i = load i32, ptr inttoptr (i64 4586358024 to ptr), align 8
  store i32 %ld6011.i.i, ptr inttoptr (i64 4586358033 to ptr), align 1
  store i32 %ld6011.i.i, ptr inttoptr (i64 4586358038 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358032 to ptr), align 16
  store i8 1, ptr inttoptr (i64 4586358037 to ptr), align 1
  br label %ifend6090.i.i

ifend6090.i.i:                                    ; preds = %t_end5351.i.i, %ifend6049.i.i
  %ld6092.i.i = load i32, ptr inttoptr (i64 4586357821 to ptr), align 1
  store i32 %ld6092.i.i, ptr inttoptr (i64 4586358042 to ptr), align 2
  store i32 %ld6092.i.i, ptr inttoptr (i64 4586358046 to ptr), align 2
  %ld6112.i.i = load i32, ptr inttoptr (i64 4586358042 to ptr), align 2
  %ld6118.i.i = load i32, ptr inttoptr (i64 4586357416 to ptr), align 8
  %add.narrowed2992 = add i32 %ld6118.i.i, %ld6112.i.i
  %add.narrowed.overflow2993 = icmp ult i32 %add.narrowed2992, %ld6112.i.i
  store i32 %add.narrowed2992, ptr inttoptr (i64 4586358050 to ptr), align 2
  store i32 %add.narrowed2992, ptr inttoptr (i64 4586358054 to ptr), align 2
  %t6161.i.i = zext i1 %add.narrowed.overflow2993 to i8
  store i8 %t6161.i.i, ptr inttoptr (i64 4586359033 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4586358059 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586358058 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4586358063 to ptr), align 1
  %ld6173.i.i = load i8, ptr inttoptr (i64 4586357562 to ptr), align 2
  %605 = and i8 %ld6173.i.i, 1
  %cmp6176.i.i.not = icmp eq i8 %605, 0
  br i1 %cmp6176.i.i.not, label %ifend6261.i.i, label %ifend6220.i.i

ifend6220.i.i:                                    ; preds = %ifend6090.i.i
  %ld6182.i.i = load i32, ptr inttoptr (i64 4586358050 to ptr), align 2
  store i32 %ld6182.i.i, ptr inttoptr (i64 4586358059 to ptr), align 1
  store i32 %ld6182.i.i, ptr inttoptr (i64 4586358064 to ptr), align 16
  store i8 1, ptr inttoptr (i64 4586358058 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358063 to ptr), align 1
  br label %ifend6261.i.i

ifend6261.i.i:                                    ; preds = %ifend6090.i.i, %ifend6220.i.i
  %ld6263.i.i = load i32, ptr inttoptr (i64 4586358059 to ptr), align 1
  store i32 %ld6263.i.i, ptr inttoptr (i64 4586358068 to ptr), align 4
  store i32 %ld6263.i.i, ptr inttoptr (i64 4586358072 to ptr), align 8
  %ld6283.i.i = load i32, ptr inttoptr (i64 4586358068 to ptr), align 4
  %ld6287.i.i = load i32, ptr inttoptr (i64 4586357072 to ptr), align 16
  %cmp6290.i.i = icmp ult i32 %ld6283.i.i, %ld6287.i.i
  %t6293.i.i = zext i1 %cmp6290.i.i to i8
  store i8 %t6293.i.i, ptr inttoptr (i64 4586358076 to ptr), align 4
  store i8 %t6293.i.i, ptr inttoptr (i64 4586358077 to ptr), align 1
  %ld6309.i.i = load i8, ptr inttoptr (i64 4586358076 to ptr), align 4
  %606 = and i8 %ld6309.i.i, 1
  %607 = xor i8 %606, 1
  store i8 %607, ptr inttoptr (i64 4586358078 to ptr), align 2
  store i8 %607, ptr inttoptr (i64 4586358079 to ptr), align 1
  %ld6332.i.i = load i32, ptr inttoptr (i64 4586357106 to ptr), align 2
  %ld6336.i.i = load i32, ptr inttoptr (i64 4586358068 to ptr), align 4
  %cmp6341.i.i = icmp eq i32 %ld6332.i.i, %ld6336.i.i
  %t6344.i.i = zext i1 %cmp6341.i.i to i8
  store i8 %t6344.i.i, ptr inttoptr (i64 4586358080 to ptr), align 64
  store i8 %t6344.i.i, ptr inttoptr (i64 4586358081 to ptr), align 1
  %ld6360.i.i = load i32, ptr inttoptr (i64 4586357772 to ptr), align 4
  %z6361.i.i = zext i32 %ld6360.i.i to i64
  %ld6364.i.i = load i8, ptr inttoptr (i64 4586358080 to ptr), align 64
  %608 = and i8 %ld6364.i.i, 1
  %m6366.i.i = zext nneg i8 %608 to i64
  %shl6368.i.i = shl nuw nsw i64 %m6366.i.i, 32
  %op6372.i.i = or disjoint i64 %shl6368.i.i, %z6361.i.i
  store i64 %op6372.i.i, ptr inttoptr (i64 4586358082 to ptr), align 2
  store i64 %op6372.i.i, ptr inttoptr (i64 4586358090 to ptr), align 2
  %ld6386.i.i = load i64, ptr inttoptr (i64 4586358082 to ptr), align 2
  %m6387.i.i = and i64 %ld6386.i.i, 8589934591
  store i64 %m6387.i.i, ptr inttoptr (i64 4586358098 to ptr), align 2
  store i64 %m6387.i.i, ptr inttoptr (i64 4586358106 to ptr), align 2
  %ld6400.i.i = load i64, ptr inttoptr (i64 4586358098 to ptr), align 2
  %m6401.i.i = lshr i64 %ld6400.i.i, 31
  %609 = trunc i64 %m6401.i.i to i8
  %t6407.i.i = and i8 %609, 3
  store i8 %t6407.i.i, ptr inttoptr (i64 4586358114 to ptr), align 2
  store i8 %t6407.i.i, ptr inttoptr (i64 4586358115 to ptr), align 1
  %ld6423.i.i = load i8, ptr inttoptr (i64 4586358114 to ptr), align 2
  %610 = and i8 %ld6423.i.i, 3
  %cmp6431.i.i = icmp eq i8 %610, 0
  %t6437.i.i = zext i1 %cmp6431.i.i to i8
  store i8 %t6437.i.i, ptr inttoptr (i64 4586359014 to ptr), align 2
  %cmp6441.i.i = icmp eq i8 %610, 1
  %t6447.i.i = zext i1 %cmp6441.i.i to i8
  store i8 %t6447.i.i, ptr inttoptr (i64 4586359015 to ptr), align 1
  %cmp6451.i.i = icmp eq i8 %610, 2
  %t6457.i.i = zext i1 %cmp6451.i.i to i8
  store i8 %t6457.i.i, ptr inttoptr (i64 4586358116 to ptr), align 4
  store i8 %t6457.i.i, ptr inttoptr (i64 4586358117 to ptr), align 1
  %cmp6466.i.i = icmp eq i8 %610, 3
  %t6472.i.i = zext i1 %cmp6466.i.i to i8
  store i8 %t6472.i.i, ptr inttoptr (i64 4586358118 to ptr), align 2
  store i8 %t6472.i.i, ptr inttoptr (i64 4586358119 to ptr), align 1
  %ld6479.i.i = load i64, ptr inttoptr (i64 4586358098 to ptr), align 2
  %m6480.i.i = lshr i64 %ld6479.i.i, 29
  %611 = trunc i64 %m6480.i.i to i8
  %t6486.i.i = and i8 %611, 3
  store i8 %t6486.i.i, ptr inttoptr (i64 4586358120 to ptr), align 8
  store i8 %t6486.i.i, ptr inttoptr (i64 4586358121 to ptr), align 1
  %ld6502.i.i = load i64, ptr inttoptr (i64 4586358098 to ptr), align 2
  %612 = trunc i64 %ld6502.i.i to i32
  %t6508.i.i = and i32 %612, 536870911
  store i32 %t6508.i.i, ptr inttoptr (i64 4586358122 to ptr), align 2
  store i32 %t6508.i.i, ptr inttoptr (i64 4586358126 to ptr), align 2
  %ld6524.i.i = load i32, ptr inttoptr (i64 4586358068 to ptr), align 4
  %613 = trunc i32 %ld6524.i.i to i8
  %614 = lshr i8 %613, 3
  %t6532.i.i = and i8 %614, 1
  store i8 %t6532.i.i, ptr inttoptr (i64 4586358130 to ptr), align 2
  store i8 %t6532.i.i, ptr inttoptr (i64 4586358131 to ptr), align 1
  %ld6548.i.i = load i32, ptr inttoptr (i64 4586357114 to ptr), align 2
  %ld6552.i.i = load i32, ptr inttoptr (i64 4586358068 to ptr), align 4
  %cmp6557.i.i = icmp eq i32 %ld6548.i.i, %ld6552.i.i
  %t6560.i.i = zext i1 %cmp6557.i.i to i8
  store i8 %t6560.i.i, ptr inttoptr (i64 4586358132 to ptr), align 4
  store i8 %t6560.i.i, ptr inttoptr (i64 4586358133 to ptr), align 1
  %ld6576.i.i = load i32, ptr inttoptr (i64 4586358989 to ptr), align 1
  %615 = lshr i32 %ld6576.i.i, 16
  %616 = trunc i32 %615 to i8
  %t6590.i.i = and i8 %616, 1
  store i8 %t6590.i.i, ptr inttoptr (i64 4586358134 to ptr), align 2
  store i8 %t6590.i.i, ptr inttoptr (i64 4586358135 to ptr), align 1
  %ld6599.i.i = load i8, ptr inttoptr (i64 4586358989 to ptr), align 1
  %617 = and i8 %ld6599.i.i, 1
  store i8 %617, ptr inttoptr (i64 4586358136 to ptr), align 8
  store i8 %617, ptr inttoptr (i64 4586358137 to ptr), align 1
  %ld6619.i.i = load i16, ptr inttoptr (i64 4586358989 to ptr), align 1
  %618 = lshr i16 %ld6619.i.i, 8
  %t6633.i.i = trunc nuw i16 %618 to i8
  store i8 %t6633.i.i, ptr inttoptr (i64 4586358138 to ptr), align 2
  store i8 %t6633.i.i, ptr inttoptr (i64 4586358139 to ptr), align 1
  %ld6642.i.i = load i8, ptr inttoptr (i64 4586358134 to ptr), align 2
  %619 = and i8 %ld6642.i.i, 1
  %m6644.i.i = zext nneg i8 %619 to i16
  %ld6647.i.i = load i8, ptr inttoptr (i64 4586358136 to ptr), align 8
  %620 = and i8 %ld6647.i.i, 1
  %m6649.i.i = zext nneg i8 %620 to i16
  %shl6652.i.i = shl nuw nsw i16 %m6649.i.i, 8
  %op6656.i.i = or disjoint i16 %shl6652.i.i, %m6644.i.i
  store i16 %op6656.i.i, ptr inttoptr (i64 4586358140 to ptr), align 4
  store i16 %op6656.i.i, ptr inttoptr (i64 4586358142 to ptr), align 2
  %ld6675.i.i = load i16, ptr inttoptr (i64 4586358140 to ptr), align 4
  %z6676.i.i = zext i16 %ld6675.i.i to i32
  %ld6679.i.i = load i8, ptr inttoptr (i64 4586358138 to ptr), align 2
  %z6680.i.i = zext i8 %ld6679.i.i to i32
  %shl6684.i.i = shl nuw nsw i32 %z6680.i.i, 16
  %op6688.i.i = or disjoint i32 %shl6684.i.i, %z6676.i.i
  store i32 %op6688.i.i, ptr inttoptr (i64 4586358144 to ptr), align 128
  store i32 %op6688.i.i, ptr inttoptr (i64 4586358148 to ptr), align 4
  %ld6707.i.i = load i32, ptr inttoptr (i64 4586358144 to ptr), align 128
  store i32 %ld6707.i.i, ptr inttoptr (i64 4586358152 to ptr), align 8
  store i32 %ld6707.i.i, ptr inttoptr (i64 4586358156 to ptr), align 4
  %ld6727.i.i = load i32, ptr inttoptr (i64 4586358068 to ptr), align 4
  %621 = trunc i32 %ld6727.i.i to i8
  %622 = lshr i8 %621, 2
  %t6735.i.i = and i8 %622, 1
  store i8 %t6735.i.i, ptr inttoptr (i64 4586358160 to ptr), align 16
  store i8 %t6735.i.i, ptr inttoptr (i64 4586358161 to ptr), align 1
  %ld6751.i.i = load i8, ptr inttoptr (i64 4586358160 to ptr), align 16
  %623 = and i8 %ld6751.i.i, 1
  %cmp6757.i.i = icmp eq i8 %623, 0
  %.3050 = select i1 %cmp6757.i.i, ptr inttoptr (i64 4586357138 to ptr), ptr inttoptr (i64 4586357146 to ptr)
  %cnd6773.i.i.in = load i32, ptr %.3050, align 2
  store i32 %cnd6773.i.i.in, ptr inttoptr (i64 4586358162 to ptr), align 2
  store i32 %cnd6773.i.i.in, ptr inttoptr (i64 4586358166 to ptr), align 2
  %ld6791.i.i = load i8, ptr inttoptr (i64 4586358130 to ptr), align 2
  %624 = and i8 %ld6791.i.i, 1
  %cmp6797.i.i = icmp eq i8 %624, 0
  %.val3168 = load i32, ptr inttoptr (i64 4586358162 to ptr), align 2
  %.val3169 = load i32, ptr inttoptr (i64 4586358152 to ptr), align 8
  %cnd6813.i.i.in = select i1 %cmp6797.i.i, i32 %.val3168, i32 %.val3169
  store i32 %cnd6813.i.i.in, ptr inttoptr (i64 4586358170 to ptr), align 2
  store i32 %cnd6813.i.i.in, ptr inttoptr (i64 4586358174 to ptr), align 2
  %ld6831.i.i = load i32, ptr inttoptr (i64 4586358068 to ptr), align 4
  %ld6835.i.i = load i32, ptr inttoptr (i64 4586357098 to ptr), align 2
  %cmp6838.i.i = icmp ult i32 %ld6831.i.i, %ld6835.i.i
  %t6841.i.i = zext i1 %cmp6838.i.i to i8
  store i8 %t6841.i.i, ptr inttoptr (i64 4586358178 to ptr), align 2
  store i8 %t6841.i.i, ptr inttoptr (i64 4586358179 to ptr), align 1
  %ld6857.i.i = load i8, ptr inttoptr (i64 4586358078 to ptr), align 2
  %ld6861.i.i = load i8, ptr inttoptr (i64 4586358178 to ptr), align 2
  %625 = or i8 %ld6861.i.i, %ld6857.i.i
  %op6866.i.i2994 = and i8 %625, 1
  store i8 %op6866.i.i2994, ptr inttoptr (i64 4586358180 to ptr), align 4
  store i8 %op6866.i.i2994, ptr inttoptr (i64 4586358181 to ptr), align 1
  %ld6885.i.i = load i8, ptr inttoptr (i64 4586358180 to ptr), align 4
  %626 = and i8 %ld6885.i.i, 1
  %cmp6891.i.i = icmp eq i8 %626, 0
  br i1 %cmp6891.i.i, label %t_end6896.i.i, label %t_else6895.i.i

t_else6895.i.i:                                   ; preds = %ifend6261.i.i
  %ld6898.i.i = load i8, ptr inttoptr (i64 4586357566 to ptr), align 2
  br label %t_end6896.i.i

t_end6896.i.i:                                    ; preds = %ifend6261.i.i, %t_else6895.i.i
  %cnd6902.i.i = phi i8 [ %ld6898.i.i, %t_else6895.i.i ], [ 0, %ifend6261.i.i ]
  store i8 %cnd6902.i.i, ptr inttoptr (i64 4586358182 to ptr), align 2
  store i8 %cnd6902.i.i, ptr inttoptr (i64 4586358183 to ptr), align 1
  %ld6920.i.i = load i8, ptr inttoptr (i64 4586358182 to ptr), align 2
  %627 = lshr i8 %ld6920.i.i, 2
  %628 = and i8 %627, 1
  store i8 %628, ptr inttoptr (i64 4586358184 to ptr), align 8
  store i8 %628, ptr inttoptr (i64 4586358185 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4586358197 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586358196 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4586358211 to ptr), align 1
  %ld6959.i.i = load i8, ptr inttoptr (i64 4586358184 to ptr), align 8
  %629 = and i8 %ld6959.i.i, 1
  %cmp6962.i.i.not = icmp eq i8 %629, 0
  br i1 %cmp6962.i.i.not, label %ifend7047.i.i, label %ifend7006.i.i

ifend7006.i.i:                                    ; preds = %t_end6896.i.i
  %ld6968.i.i = load i32, ptr inttoptr (i64 4586358733 to ptr), align 1
  store i32 %ld6968.i.i, ptr inttoptr (i64 4586358197 to ptr), align 1
  store i32 %ld6968.i.i, ptr inttoptr (i64 4586358212 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586358196 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586358211 to ptr), align 1
  br label %ifend7047.i.i

ifend7047.i.i:                                    ; preds = %t_end6896.i.i, %ifend7006.i.i
  %vid1461.i.i.0 = phi i32 [ %ld6968.i.i, %ifend7006.i.i ], [ 0, %t_end6896.i.i ]
  %component_id_id1461.i.i.0 = phi i64 [ 6, %ifend7006.i.i ], [ 0, %t_end6896.i.i ]
  %ld7049.i.i = load i8, ptr inttoptr (i64 4586358182 to ptr), align 2
  %630 = and i8 %ld7049.i.i, 1
  store i8 %630, ptr inttoptr (i64 4586358186 to ptr), align 2
  store i8 %630, ptr inttoptr (i64 4586358187 to ptr), align 1
  %ld7077.i.i = load i8, ptr inttoptr (i64 4586358186 to ptr), align 2
  %631 = and i8 %ld7077.i.i, 1
  %cmp7080.i.i.not = icmp eq i8 %631, 0
  br i1 %cmp7080.i.i.not, label %ifend7166.i.i, label %then7083.i.i

then7083.i.i:                                     ; preds = %ifend7047.i.i
  %ld7086.i.i = load i8, ptr inttoptr (i64 4586358724 to ptr), align 4
  br i1 %cmp6962.i.i.not, label %ifend7125.i.i, label %rhs7098.i.i

rhs7098.i.i:                                      ; preds = %then7083.i.i
  %z7101.i.i = zext i32 %vid1461.i.i.0 to i64
  %z7104.i.i = zext i8 %ld7086.i.i to i64
  %cmp7108.i.i.not = icmp eq i64 %z7101.i.i, %z7104.i.i
  br i1 %cmp7108.i.i.not, label %ifend7125.i.i, label %then7114.i.i

then7114.i.i:                                     ; preds = %rhs7098.i.i
  store i64 %component_id_id1461.i.i.0, ptr inttoptr (i64 4476665896 to ptr), align 8
  store i64 4, ptr inttoptr (i64 4476665904 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4476665912 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665920 to ptr), align 64
  store i64 0, ptr inttoptr (i64 4476665928 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665936 to ptr), align 16
  store i64 145, ptr inttoptr (i64 4476665960 to ptr), align 8
  store i64 %z7101.i.i, ptr inttoptr (i64 4476665944 to ptr), align 8
  store i64 %z7104.i.i, ptr inttoptr (i64 4476665952 to ptr), align 32
  br label %ifend7125.i.i

ifend7125.i.i:                                    ; preds = %rhs7098.i.i, %then7083.i.i, %then7114.i.i
  %632 = zext i8 %ld7086.i.i to i32
  %t7138.i.i = or i32 %vid1461.i.i.0, %632
  store i32 %632, ptr inttoptr (i64 4586358197 to ptr), align 1
  store i32 %632, ptr inttoptr (i64 4586358202 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358196 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586358201 to ptr), align 1
  br label %ifend7166.i.i

ifend7166.i.i:                                    ; preds = %ifend7047.i.i, %ifend7125.i.i
  %vid1461.i.i.1 = phi i32 [ %t7138.i.i, %ifend7125.i.i ], [ %vid1461.i.i.0, %ifend7047.i.i ]
  %component_id_id1461.i.i.1 = phi i64 [ 4, %ifend7125.i.i ], [ %component_id_id1461.i.i.0, %ifend7047.i.i ]
  %ld7168.i.i = load i8, ptr inttoptr (i64 4586358182 to ptr), align 2
  %633 = lshr i8 %ld7168.i.i, 6
  %634 = and i8 %633, 1
  store i8 %634, ptr inttoptr (i64 4586358188 to ptr), align 4
  store i8 %634, ptr inttoptr (i64 4586358189 to ptr), align 1
  %ld7192.i.i = load i8, ptr inttoptr (i64 4586358182 to ptr), align 2
  %635 = lshr i8 %ld7192.i.i, 5
  %636 = and i8 %635, 1
  store i8 %636, ptr inttoptr (i64 4586358190 to ptr), align 2
  store i8 %636, ptr inttoptr (i64 4586358191 to ptr), align 1
  %ld7216.i.i = load i8, ptr inttoptr (i64 4586358182 to ptr), align 2
  %637 = lshr i8 %ld7216.i.i, 4
  %638 = and i8 %637, 1
  store i8 %638, ptr inttoptr (i64 4586358192 to ptr), align 16
  store i8 %638, ptr inttoptr (i64 4586358193 to ptr), align 1
  %ld7240.i.i = load i8, ptr inttoptr (i64 4586358182 to ptr), align 2
  %639 = lshr i8 %ld7240.i.i, 1
  %640 = and i8 %639, 1
  store i8 %640, ptr inttoptr (i64 4586358194 to ptr), align 2
  store i8 %640, ptr inttoptr (i64 4586358195 to ptr), align 1
  %ld7269.i.i = load i8, ptr inttoptr (i64 4586358194 to ptr), align 2
  %641 = and i8 %ld7269.i.i, 1
  %cmp7272.i.i.not = icmp eq i8 %641, 0
  br i1 %cmp7272.i.i.not, label %ifend7358.i.i, label %then7275.i.i

then7275.i.i:                                     ; preds = %ifend7166.i.i
  %ld7278.i.i = load i16, ptr inttoptr (i64 4586358727 to ptr), align 1
  %t7285.i.i = zext i16 %ld7278.i.i to i32
  %cmp7287.i.i.not = icmp eq i64 %component_id_id1461.i.i.1, 0
  br i1 %cmp7287.i.i.not, label %ifend7317.i.i, label %rhs7290.i.i

rhs7290.i.i:                                      ; preds = %then7275.i.i
  %z7293.i.i = zext i32 %vid1461.i.i.1 to i64
  %z7296.i.i = zext i16 %ld7278.i.i to i64
  %cmp7300.i.i.not = icmp eq i64 %z7293.i.i, %z7296.i.i
  br i1 %cmp7300.i.i.not, label %ifend7317.i.i, label %then7306.i.i

then7306.i.i:                                     ; preds = %rhs7290.i.i
  store i64 %component_id_id1461.i.i.1, ptr inttoptr (i64 4476665896 to ptr), align 8
  store i64 5, ptr inttoptr (i64 4476665904 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4476665912 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665920 to ptr), align 64
  store i64 0, ptr inttoptr (i64 4476665928 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665936 to ptr), align 16
  store i64 145, ptr inttoptr (i64 4476665960 to ptr), align 8
  store i64 %z7293.i.i, ptr inttoptr (i64 4476665944 to ptr), align 8
  store i64 %z7296.i.i, ptr inttoptr (i64 4476665952 to ptr), align 32
  br label %ifend7317.i.i

ifend7317.i.i:                                    ; preds = %rhs7290.i.i, %then7275.i.i, %then7306.i.i
  store i32 %t7285.i.i, ptr inttoptr (i64 4586358197 to ptr), align 1
  store i32 %t7285.i.i, ptr inttoptr (i64 4586358207 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586358196 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586358206 to ptr), align 2
  br label %ifend7358.i.i

ifend7358.i.i:                                    ; preds = %ifend7166.i.i, %ifend7317.i.i
  %ld7360.i.i = load i32, ptr inttoptr (i64 4586358197 to ptr), align 1
  store i32 %ld7360.i.i, ptr inttoptr (i64 4586358234 to ptr), align 2
  store i32 %ld7360.i.i, ptr inttoptr (i64 4586358238 to ptr), align 2
  %ld7380.i.i = load i32, ptr inttoptr (i64 4586358234 to ptr), align 2
  %642 = lshr i32 %ld7380.i.i, 15
  %643 = trunc i32 %642 to i8
  %t7388.i.i = and i8 %643, 1
  store i8 %t7388.i.i, ptr inttoptr (i64 4586358242 to ptr), align 2
  store i8 %t7388.i.i, ptr inttoptr (i64 4586358243 to ptr), align 1
  %ld7404.i.i = load i8, ptr inttoptr (i64 4586357524 to ptr), align 4
  %ld7408.i.i = load i8, ptr inttoptr (i64 4586358242 to ptr), align 2
  %644 = and i8 %ld7404.i.i, 1
  %op7413.i.i2995 = and i8 %644, %ld7408.i.i
  store i8 %op7413.i.i2995, ptr inttoptr (i64 4586358244 to ptr), align 4
  store i8 %op7413.i.i2995, ptr inttoptr (i64 4586358245 to ptr), align 1
  %ld7432.i.i = load i8, ptr inttoptr (i64 4586358244 to ptr), align 4
  %645 = and i8 %ld7432.i.i, 1
  %cmp7438.i.i = icmp eq i8 %645, 0
  br i1 %cmp7438.i.i, label %t_end7443.i.i, label %t_else7442.i.i

t_else7442.i.i:                                   ; preds = %ifend7358.i.i
  %ld7445.i.i = load i16, ptr inttoptr (i64 4586357056 to ptr), align 64
  br label %t_end7443.i.i

t_end7443.i.i:                                    ; preds = %ifend7358.i.i, %t_else7442.i.i
  %cnd7449.i.i = phi i16 [ %ld7445.i.i, %t_else7442.i.i ], [ 0, %ifend7358.i.i ]
  store i16 %cnd7449.i.i, ptr inttoptr (i64 4586358246 to ptr), align 2
  store i16 %cnd7449.i.i, ptr inttoptr (i64 4586358248 to ptr), align 8
  %ld7467.i.i = load i32, ptr inttoptr (i64 4586358234 to ptr), align 2
  %646 = trunc i32 %ld7467.i.i to i8
  %647 = lshr i8 %646, 7
  store i8 %647, ptr inttoptr (i64 4586358250 to ptr), align 2
  store i8 %647, ptr inttoptr (i64 4586358251 to ptr), align 1
  %ld7491.i.i = load i8, ptr inttoptr (i64 4586358250 to ptr), align 2
  %ld7495.i.i = load i8, ptr inttoptr (i64 4586357524 to ptr), align 4
  %648 = and i8 %ld7491.i.i, 1
  %op7500.i.i2996 = and i8 %648, %ld7495.i.i
  store i8 %op7500.i.i2996, ptr inttoptr (i64 4586358252 to ptr), align 4
  store i8 %op7500.i.i2996, ptr inttoptr (i64 4586358253 to ptr), align 1
  %ld7519.i.i = load i8, ptr inttoptr (i64 4586358252 to ptr), align 4
  %649 = and i8 %ld7519.i.i, 1
  %cmp7525.i.i = icmp eq i8 %649, 0
  br i1 %cmp7525.i.i, label %t_end7530.i.i, label %t_else7529.i.i

t_else7529.i.i:                                   ; preds = %t_end7443.i.i
  %ld7532.i.i = load i24, ptr inttoptr (i64 4586357060 to ptr), align 4
  %z7533.i.i = zext i24 %ld7532.i.i to i64
  br label %t_end7530.i.i

t_end7530.i.i:                                    ; preds = %t_end7443.i.i, %t_else7529.i.i
  %cnd7536.i.i = phi i64 [ %z7533.i.i, %t_else7529.i.i ], [ 0, %t_end7443.i.i ]
  %t7538.i.i = trunc nuw i64 %cnd7536.i.i to i24
  store i24 %t7538.i.i, ptr inttoptr (i64 4586358254 to ptr), align 2
  store i24 %t7538.i.i, ptr inttoptr (i64 4586358258 to ptr), align 2
  %ld7554.i.i = load i32, ptr inttoptr (i64 4586358234 to ptr), align 2
  %t7561.i.i = trunc i32 %ld7554.i.i to i8
  store i8 %t7561.i.i, ptr inttoptr (i64 4586358262 to ptr), align 2
  store i8 %t7561.i.i, ptr inttoptr (i64 4586358263 to ptr), align 1
  %ld7577.i.i = load i8, ptr inttoptr (i64 4586358262 to ptr), align 2
  %z7578.i.i = zext i8 %ld7577.i.i to i32
  %ld7581.i.i = load i24, ptr inttoptr (i64 4586358254 to ptr), align 2
  %z7582.i.i = zext i24 %ld7581.i.i to i32
  %shl7585.i.i = shl nuw i32 %z7582.i.i, 8
  %op7589.i.i = or disjoint i32 %shl7585.i.i, %z7578.i.i
  store i32 %op7589.i.i, ptr inttoptr (i64 4586358264 to ptr), align 8
  store i32 %op7589.i.i, ptr inttoptr (i64 4586358268 to ptr), align 4
  %ld7608.i.i = load i32, ptr inttoptr (i64 4586358234 to ptr), align 2
  %t7615.i.i = trunc i32 %ld7608.i.i to i16
  store i16 %t7615.i.i, ptr inttoptr (i64 4586358272 to ptr), align 512
  store i16 %t7615.i.i, ptr inttoptr (i64 4586358274 to ptr), align 2
  %ld7631.i.i = load i16, ptr inttoptr (i64 4586358272 to ptr), align 512
  %z7632.i.i = zext i16 %ld7631.i.i to i32
  %ld7635.i.i = load i16, ptr inttoptr (i64 4586358246 to ptr), align 2
  %z7636.i.i = zext i16 %ld7635.i.i to i32
  %shl7639.i.i = shl nuw i32 %z7636.i.i, 16
  %op7643.i.i = or disjoint i32 %shl7639.i.i, %z7632.i.i
  store i32 %op7643.i.i, ptr inttoptr (i64 4586358276 to ptr), align 4
  store i32 %op7643.i.i, ptr inttoptr (i64 4586358280 to ptr), align 8
  %ld7662.i.i = load i8, ptr inttoptr (i64 4586357518 to ptr), align 2
  %650 = and i8 %ld7662.i.i, 1
  %cmp7668.i.i = icmp eq i8 %650, 0
  %.val3170 = load i32, ptr inttoptr (i64 4586358264 to ptr), align 8
  %.val3171 = load i32, ptr inttoptr (i64 4586358276 to ptr), align 4
  %cnd7684.i.i.in = select i1 %cmp7668.i.i, i32 %.val3170, i32 %.val3171
  store i32 %cnd7684.i.i.in, ptr inttoptr (i64 4586358284 to ptr), align 4
  store i32 %cnd7684.i.i.in, ptr inttoptr (i64 4586358288 to ptr), align 16
  %ld7702.i.i = load i8, ptr inttoptr (i64 4586357520 to ptr), align 16
  %651 = and i8 %ld7702.i.i, 1
  %cmp7708.i.i = icmp eq i8 %651, 0
  %.val3172 = load i32, ptr inttoptr (i64 4586358284 to ptr), align 4
  %.val3173 = load i32, ptr inttoptr (i64 4586358234 to ptr), align 2
  %cnd7724.i.i.in = select i1 %cmp7708.i.i, i32 %.val3172, i32 %.val3173
  store i32 %cnd7724.i.i.in, ptr inttoptr (i64 4586358292 to ptr), align 4
  store i32 %cnd7724.i.i.in, ptr inttoptr (i64 4586358296 to ptr), align 8
  store i32 0, ptr inttoptr (i64 4586358301 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586358300 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4586358305 to ptr), align 1
  %ld7752.i.i = load i8, ptr inttoptr (i64 4586357556 to ptr), align 4
  %652 = and i8 %ld7752.i.i, 1
  %cmp7755.i.i.not = icmp eq i8 %652, 0
  br i1 %cmp7755.i.i.not, label %ifend7840.i.i, label %ifend7799.i.i

ifend7799.i.i:                                    ; preds = %t_end7530.i.i
  %ld7761.i.i = load i32, ptr inttoptr (i64 4586358292 to ptr), align 4
  store i32 %ld7761.i.i, ptr inttoptr (i64 4586358301 to ptr), align 1
  store i32 %ld7761.i.i, ptr inttoptr (i64 4586358306 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358300 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4586358305 to ptr), align 1
  br label %ifend7840.i.i

ifend7840.i.i:                                    ; preds = %t_end7530.i.i, %ifend7799.i.i
  %ld7842.i.i = load i32, ptr inttoptr (i64 4586358301 to ptr), align 1
  store i32 %ld7842.i.i, ptr inttoptr (i64 4586358310 to ptr), align 2
  store i32 %ld7842.i.i, ptr inttoptr (i64 4586358314 to ptr), align 2
  %ld7862.i.i = load i8, ptr inttoptr (i64 4586358180 to ptr), align 4
  %653 = and i8 %ld7862.i.i, 1
  %cmp7868.i.i = icmp eq i8 %653, 0
  %.3052 = select i1 %cmp7868.i.i, ptr inttoptr (i64 4586358170 to ptr), ptr inttoptr (i64 4586358310 to ptr)
  %cnd7884.i.i.in = load i32, ptr %.3052, align 2
  store i32 %cnd7884.i.i.in, ptr inttoptr (i64 4586358318 to ptr), align 2
  store i32 %cnd7884.i.i.in, ptr inttoptr (i64 4586358322 to ptr), align 2
  %ld7902.i.i = load i8, ptr inttoptr (i64 4586357570 to ptr), align 2
  %654 = and i8 %ld7902.i.i, 1
  %cmp7905.i.i.not = icmp eq i8 %654, 0
  br i1 %cmp7905.i.i.not, label %ifend7990.i.i, label %then7908.i.i

then7908.i.i:                                     ; preds = %ifend7840.i.i
  %ld7911.i.i = load i32, ptr inttoptr (i64 4586358318 to ptr), align 2
  %cmp7919.i.i.not = icmp eq i64 %component_id_id1947.i.i.1, 0
  %cmp7932.i.i.not = icmp eq i32 %vid1947.i.i.1, %ld7911.i.i
  %or.cond3053 = select i1 %cmp7919.i.i.not, i1 true, i1 %cmp7932.i.i.not
  br i1 %or.cond3053, label %ifend7949.i.i, label %then7938.i.i

then7938.i.i:                                     ; preds = %then7908.i.i
  %z7928.i.i = zext i32 %ld7911.i.i to i64
  %z7925.i.i = zext i32 %vid1947.i.i.1 to i64
  store i64 %component_id_id1947.i.i.1, ptr inttoptr (i64 4476665896 to ptr), align 8
  store i64 187, ptr inttoptr (i64 4476665904 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4476665912 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665920 to ptr), align 64
  store i64 %component_top_id_id1947.i.i.1, ptr inttoptr (i64 4476665928 to ptr), align 8
  store i64 4811601840093037108, ptr inttoptr (i64 4476665936 to ptr), align 16
  store i64 132, ptr inttoptr (i64 4476665960 to ptr), align 8
  store i64 %z7925.i.i, ptr inttoptr (i64 4476665944 to ptr), align 8
  store i64 %z7928.i.i, ptr inttoptr (i64 4476665952 to ptr), align 32
  br label %ifend7949.i.i

ifend7949.i.i:                                    ; preds = %then7908.i.i, %then7938.i.i
  %op7958.i.i2997 = or i32 %ld7911.i.i, %vid1947.i.i.1
  store i32 %ld7911.i.i, ptr inttoptr (i64 4586358683 to ptr), align 1
  store i32 %ld7911.i.i, ptr inttoptr (i64 4586358703 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586358682 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358702 to ptr), align 2
  br label %ifend7990.i.i

ifend7990.i.i:                                    ; preds = %ifend7840.i.i, %ifend7949.i.i
  %vid1947.i.i.2 = phi i32 [ %op7958.i.i2997, %ifend7949.i.i ], [ %vid1947.i.i.1, %ifend7840.i.i ]
  %component_id_id1947.i.i.2 = phi i64 [ 187, %ifend7949.i.i ], [ %component_id_id1947.i.i.1, %ifend7840.i.i ]
  %component_top_id_id1947.i.i.2 = phi i64 [ 4811601840093037108, %ifend7949.i.i ], [ %component_top_id_id1947.i.i.1, %ifend7840.i.i ]
  %ld7992.i.i = load i32, ptr inttoptr (i64 4586357821 to ptr), align 1
  store i32 %ld7992.i.i, ptr inttoptr (i64 4586358326 to ptr), align 2
  store i32 %ld7992.i.i, ptr inttoptr (i64 4586358330 to ptr), align 2
  %ld8012.i.i = load i32, ptr inttoptr (i64 4586358326 to ptr), align 2
  %ld8018.i.i = load i32, ptr inttoptr (i64 4586357440 to ptr), align 64
  %add.narrowed2998 = add i32 %ld8018.i.i, %ld8012.i.i
  %add.narrowed.overflow2999 = icmp ult i32 %add.narrowed2998, %ld8012.i.i
  store i32 %add.narrowed2998, ptr inttoptr (i64 4586358334 to ptr), align 2
  store i32 %add.narrowed2998, ptr inttoptr (i64 4586358338 to ptr), align 2
  %t8061.i.i = zext i1 %add.narrowed.overflow2999 to i8
  store i8 %t8061.i.i, ptr inttoptr (i64 4586359012 to ptr), align 4
  %ld8063.i.i = load i32, ptr inttoptr (i64 4586357158 to ptr), align 2
  %ld8067.i.i = load i32, ptr inttoptr (i64 4586358334 to ptr), align 2
  %op8072.i.i3000 = and i32 %ld8067.i.i, %ld8063.i.i
  store i32 %op8072.i.i3000, ptr inttoptr (i64 4586358342 to ptr), align 2
  store i32 %op8072.i.i3000, ptr inttoptr (i64 4586358346 to ptr), align 2
  %ld8091.i.i = load i8, ptr inttoptr (i64 4586357596 to ptr), align 4
  %655 = and i8 %ld8091.i.i, 1
  %cmp8097.i.i = icmp eq i8 %655, 0
  %.3054 = select i1 %cmp8097.i.i, ptr inttoptr (i64 4586358342 to ptr), ptr inttoptr (i64 4586357448 to ptr)
  %cnd8113.i.i.in = load i32, ptr %.3054, align 2
  store i32 %cnd8113.i.i.in, ptr inttoptr (i64 4586358350 to ptr), align 2
  store i32 %cnd8113.i.i.in, ptr inttoptr (i64 4586358354 to ptr), align 2
  %ld8131.i.i = load i8, ptr inttoptr (i64 4586357600 to ptr), align 32
  %656 = and i8 %ld8131.i.i, 1
  %cmp8137.i.i = icmp eq i8 %656, 0
  br i1 %cmp8137.i.i, label %t_end8142.i.i, label %t_else8141.i.i

t_else8141.i.i:                                   ; preds = %ifend7990.i.i
  %ld8144.i.i = load i32, ptr inttoptr (i64 4586358350 to ptr), align 2
  br label %t_end8142.i.i

t_end8142.i.i:                                    ; preds = %ifend7990.i.i, %t_else8141.i.i
  %cnd8148.i.i = phi i32 [ %ld8144.i.i, %t_else8141.i.i ], [ 0, %ifend7990.i.i ]
  store i32 %cnd8148.i.i, ptr inttoptr (i64 4586358358 to ptr), align 2
  store i32 %cnd8148.i.i, ptr inttoptr (i64 4586358362 to ptr), align 2
  %ld8166.i.i = load i32, ptr inttoptr (i64 4586358358 to ptr), align 2
  %ld8170.i.i = load i32, ptr inttoptr (i64 4586357613 to ptr), align 1
  %op8175.i.i3001 = or i32 %ld8170.i.i, %ld8166.i.i
  store i32 %op8175.i.i3001, ptr inttoptr (i64 4586358366 to ptr), align 2
  store i32 %op8175.i.i3001, ptr inttoptr (i64 4586358370 to ptr), align 2
  %ld8194.i.i = load i32, ptr inttoptr (i64 4586358366 to ptr), align 2
  store i32 %ld8194.i.i, ptr inttoptr (i64 4586358374 to ptr), align 2
  store i32 %ld8194.i.i, ptr inttoptr (i64 4586358378 to ptr), align 2
  %ld8214.i.i = load i32, ptr inttoptr (i64 4586357821 to ptr), align 1
  store i32 %ld8214.i.i, ptr inttoptr (i64 4586358382 to ptr), align 2
  store i32 %ld8214.i.i, ptr inttoptr (i64 4586358386 to ptr), align 2
  %ld8234.i.i = load i32, ptr inttoptr (i64 4586358382 to ptr), align 2
  %ld8238.i.i = load i32, ptr inttoptr (i64 4586357780 to ptr), align 4
  %cmp8241.i.i = icmp ult i32 %ld8234.i.i, %ld8238.i.i
  %t8244.i.i = zext i1 %cmp8241.i.i to i8
  store i8 %t8244.i.i, ptr inttoptr (i64 4586358390 to ptr), align 2
  store i8 %t8244.i.i, ptr inttoptr (i64 4586358391 to ptr), align 1
  %ld8260.i.i = load i32, ptr inttoptr (i64 4586358382 to ptr), align 2
  %ld8264.i.i = load i32, ptr inttoptr (i64 4586357780 to ptr), align 4
  %cmp8271.i.i = icmp slt i32 %ld8260.i.i, %ld8264.i.i
  %t8274.i.i = zext i1 %cmp8271.i.i to i8
  store i8 %t8274.i.i, ptr inttoptr (i64 4586358392 to ptr), align 8
  store i8 %t8274.i.i, ptr inttoptr (i64 4586358393 to ptr), align 1
  %ld8290.i.i = load i8, ptr inttoptr (i64 4586357530 to ptr), align 2
  %657 = and i8 %ld8290.i.i, 1
  %cmp8296.i.i = icmp eq i8 %657, 0
  %.val3174 = load i8, ptr inttoptr (i64 4586358392 to ptr), align 8
  %.val3175 = load i8, ptr inttoptr (i64 4586358390 to ptr), align 2
  %cnd8312.i.i.in.in = select i1 %cmp8296.i.i, i8 %.val3174, i8 %.val3175
  %cnd8312.i.i.in = and i8 %cnd8312.i.i.in.in, 1
  store i8 %cnd8312.i.i.in, ptr inttoptr (i64 4586358394 to ptr), align 2
  store i8 %cnd8312.i.i.in, ptr inttoptr (i64 4586358395 to ptr), align 1
  %ld8330.i.i = load i32, ptr inttoptr (i64 4586358382 to ptr), align 2
  %ld8334.i.i = load i32, ptr inttoptr (i64 4586357780 to ptr), align 4
  %cmp8339.i.i = icmp eq i32 %ld8330.i.i, %ld8334.i.i
  %t8342.i.i = zext i1 %cmp8339.i.i to i8
  store i8 %t8342.i.i, ptr inttoptr (i64 4586358396 to ptr), align 4
  store i8 %t8342.i.i, ptr inttoptr (i64 4586358397 to ptr), align 1
  %ld8358.i.i = load i8, ptr inttoptr (i64 4586357532 to ptr), align 4
  %658 = and i8 %ld8358.i.i, 1
  %cmp8364.i.i = icmp eq i8 %658, 0
  %.3283 = select i1 %cmp8364.i.i, i8 1, i8 3
  %.val3286 = load i8, ptr inttoptr (i64 4586358396 to ptr), align 4
  %.val3287 = load i8, ptr inttoptr (i64 4586358394 to ptr), align 2
  %ld8375.i.i = select i1 %cmp8364.i.i, i8 %.val3286, i8 %.val3287
  %659 = and i8 %ld8375.i.i, %.3283
  store i8 %659, ptr inttoptr (i64 4586358398 to ptr), align 2
  store i8 %659, ptr inttoptr (i64 4586358399 to ptr), align 1
  %ld8398.i.i = load i8, ptr inttoptr (i64 4586357528 to ptr), align 8
  %ld8402.i.i = load i8, ptr inttoptr (i64 4586358398 to ptr), align 2
  %660 = xor i8 %ld8402.i.i, %ld8398.i.i
  %op8407.i.i3002 = and i8 %660, 1
  store i8 %op8407.i.i3002, ptr inttoptr (i64 4586358400 to ptr), align 128
  store i8 %op8407.i.i3002, ptr inttoptr (i64 4586358401 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586358403 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4586358402 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4586358404 to ptr), align 4
  %ld8436.i.i = load i8, ptr inttoptr (i64 4586357610 to ptr), align 2
  %661 = and i8 %ld8436.i.i, 1
  %cmp8439.i.i.not = icmp eq i8 %661, 0
  br i1 %cmp8439.i.i.not, label %ifend8524.i.i, label %ifend8483.i.i

ifend8483.i.i:                                    ; preds = %t_end8142.i.i
  %ld8445.i.i = load i8, ptr inttoptr (i64 4586358400 to ptr), align 128
  %662 = and i8 %ld8445.i.i, 1
  store i8 %662, ptr inttoptr (i64 4586358403 to ptr), align 1
  store i8 %662, ptr inttoptr (i64 4586358405 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4586358402 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358404 to ptr), align 4
  br label %ifend8524.i.i

ifend8524.i.i:                                    ; preds = %t_end8142.i.i, %ifend8483.i.i
  %ld8526.i.i = load i8, ptr inttoptr (i64 4586357600 to ptr), align 32
  %ld8530.i.i = load i8, ptr inttoptr (i64 4586358403 to ptr), align 1
  %663 = or i8 %ld8530.i.i, %ld8526.i.i
  %op8535.i.i3003 = and i8 %663, 1
  store i8 %op8535.i.i3003, ptr inttoptr (i64 4586358406 to ptr), align 2
  store i8 %op8535.i.i3003, ptr inttoptr (i64 4586358407 to ptr), align 1
  %ld8554.i.i = load i8, ptr inttoptr (i64 4586358406 to ptr), align 2
  %664 = and i8 %ld8554.i.i, 1
  store i8 %664, ptr inttoptr (i64 4586358408 to ptr), align 8
  store i8 %664, ptr inttoptr (i64 4586358409 to ptr), align 1
  %ld8574.i.i = load i8, ptr inttoptr (i64 4586358408 to ptr), align 8
  %665 = and i8 %ld8574.i.i, 1
  %cmp8580.i.i = icmp eq i8 %665, 0
  %.3056 = select i1 %cmp8580.i.i, ptr inttoptr (i64 4586357232 to ptr), ptr inttoptr (i64 4586358374 to ptr)
  %cnd8596.i.i.in = load i32, ptr %.3056, align 2
  store i32 %cnd8596.i.i.in, ptr inttoptr (i64 4586358410 to ptr), align 2
  store i32 %cnd8596.i.i.in, ptr inttoptr (i64 4586358414 to ptr), align 2
  %ld8614.i.i = load i32, ptr inttoptr (i64 4586357821 to ptr), align 1
  store i32 %ld8614.i.i, ptr inttoptr (i64 4586358418 to ptr), align 2
  store i32 %ld8614.i.i, ptr inttoptr (i64 4586358422 to ptr), align 2
  %ld8634.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8639.i.i = load i8, ptr inttoptr (i64 4586357480 to ptr), align 8
  %666 = and i8 %ld8639.i.i, 31
  %m8641.i.i = zext nneg i8 %666 to i32
  %asr.i.i = ashr i32 %ld8634.i.i, %m8641.i.i
  store i32 %asr.i.i, ptr inttoptr (i64 4586358426 to ptr), align 2
  store i32 %asr.i.i, ptr inttoptr (i64 4586358430 to ptr), align 2
  %ld8663.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8667.i.i = load i8, ptr inttoptr (i64 4586357480 to ptr), align 8
  %667 = and i8 %ld8667.i.i, 31
  %m8669.i.i = zext nneg i8 %667 to i32
  %shr8673.i.i = lshr i32 %ld8663.i.i, %m8669.i.i
  store i32 %shr8673.i.i, ptr inttoptr (i64 4586358434 to ptr), align 2
  store i32 %shr8673.i.i, ptr inttoptr (i64 4586358438 to ptr), align 2
  %ld8692.i.i = load i8, ptr inttoptr (i64 4586357492 to ptr), align 4
  %668 = and i8 %ld8692.i.i, 1
  %cmp8698.i.i = icmp eq i8 %668, 0
  %.val3176 = load i32, ptr inttoptr (i64 4586358434 to ptr), align 2
  %.val3177 = load i32, ptr inttoptr (i64 4586358426 to ptr), align 2
  %cnd8714.i.i.in = select i1 %cmp8698.i.i, i32 %.val3176, i32 %.val3177
  store i32 %cnd8714.i.i.in, ptr inttoptr (i64 4586358442 to ptr), align 2
  store i32 %cnd8714.i.i.in, ptr inttoptr (i64 4586358446 to ptr), align 2
  %ld8732.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8736.i.i = load i8, ptr inttoptr (i64 4586357480 to ptr), align 8
  %669 = and i8 %ld8736.i.i, 31
  %m8738.i.i = zext nneg i8 %669 to i32
  %shl8742.i.i = shl i32 %ld8732.i.i, %m8738.i.i
  store i32 %shl8742.i.i, ptr inttoptr (i64 4586358450 to ptr), align 2
  store i32 %shl8742.i.i, ptr inttoptr (i64 4586358454 to ptr), align 2
  %ld8761.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8765.i.i = load i32, ptr inttoptr (i64 4586357472 to ptr), align 32
  %op8770.i.i3004 = and i32 %ld8765.i.i, %ld8761.i.i
  store i32 %op8770.i.i3004, ptr inttoptr (i64 4586358458 to ptr), align 2
  store i32 %op8770.i.i3004, ptr inttoptr (i64 4586358462 to ptr), align 2
  %ld8789.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8793.i.i = load i32, ptr inttoptr (i64 4586357472 to ptr), align 32
  %op8798.i.i3005 = or i32 %ld8793.i.i, %ld8789.i.i
  store i32 %op8798.i.i3005, ptr inttoptr (i64 4586358466 to ptr), align 2
  store i32 %op8798.i.i3005, ptr inttoptr (i64 4586358470 to ptr), align 2
  %ld8817.i.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %670 = and i8 %ld8817.i.i, 1
  %cmp8823.i.i = icmp eq i8 %670, 0
  %.val3178 = load i32, ptr inttoptr (i64 4586358466 to ptr), align 2
  %.val3179 = load i32, ptr inttoptr (i64 4586358458 to ptr), align 2
  %cnd8839.i.i.in = select i1 %cmp8823.i.i, i32 %.val3178, i32 %.val3179
  store i32 %cnd8839.i.i.in, ptr inttoptr (i64 4586358474 to ptr), align 2
  store i32 %cnd8839.i.i.in, ptr inttoptr (i64 4586358478 to ptr), align 2
  %ld8857.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8861.i.i = load i32, ptr inttoptr (i64 4586357472 to ptr), align 32
  %op8866.i.i3006 = xor i32 %ld8861.i.i, %ld8857.i.i
  store i32 %op8866.i.i3006, ptr inttoptr (i64 4586358482 to ptr), align 2
  store i32 %op8866.i.i3006, ptr inttoptr (i64 4586358486 to ptr), align 2
  %ld8885.i.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %671 = and i8 %ld8885.i.i, 1
  %cmp8891.i.i = icmp eq i8 %671, 0
  %.val3180 = load i32, ptr inttoptr (i64 4586358482 to ptr), align 2
  %.val3181 = load i32, ptr inttoptr (i64 4586358442 to ptr), align 2
  %cnd8907.i.i.in = select i1 %cmp8891.i.i, i32 %.val3180, i32 %.val3181
  store i32 %cnd8907.i.i.in, ptr inttoptr (i64 4586358490 to ptr), align 2
  store i32 %cnd8907.i.i.in, ptr inttoptr (i64 4586358494 to ptr), align 2
  %ld8925.i.i = load i8, ptr inttoptr (i64 4586357538 to ptr), align 2
  %672 = and i8 %ld8925.i.i, 1
  %cmp8931.i.i = icmp eq i8 %672, 0
  %.val3182 = load i32, ptr inttoptr (i64 4586358490 to ptr), align 2
  %.val3183 = load i32, ptr inttoptr (i64 4586358474 to ptr), align 2
  %cnd8947.i.i.in = select i1 %cmp8931.i.i, i32 %.val3182, i32 %.val3183
  store i32 %cnd8947.i.i.in, ptr inttoptr (i64 4586358498 to ptr), align 2
  store i32 %cnd8947.i.i.in, ptr inttoptr (i64 4586358502 to ptr), align 2
  %ld8965.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8969.i.i = load i32, ptr inttoptr (i64 4586357472 to ptr), align 32
  %cmp8972.i.i = icmp ult i32 %ld8965.i.i, %ld8969.i.i
  %t8975.i.i = zext i1 %cmp8972.i.i to i8
  store i8 %t8975.i.i, ptr inttoptr (i64 4586358506 to ptr), align 2
  store i8 %t8975.i.i, ptr inttoptr (i64 4586358507 to ptr), align 1
  %ld8991.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld8995.i.i = load i32, ptr inttoptr (i64 4586357472 to ptr), align 32
  %cmp9004.i.i = icmp slt i32 %ld8991.i.i, %ld8995.i.i
  %t9007.i.i = zext i1 %cmp9004.i.i to i8
  store i8 %t9007.i.i, ptr inttoptr (i64 4586358508 to ptr), align 4
  store i8 %t9007.i.i, ptr inttoptr (i64 4586358509 to ptr), align 1
  %ld9023.i.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %673 = and i8 %ld9023.i.i, 1
  %cmp9029.i.i = icmp eq i8 %673, 0
  %.val3184 = load i8, ptr inttoptr (i64 4586358508 to ptr), align 4
  %.val3185 = load i8, ptr inttoptr (i64 4586358506 to ptr), align 2
  %cnd9045.i.i.in.in = select i1 %cmp9029.i.i, i8 %.val3184, i8 %.val3185
  %cnd9045.i.i.in = and i8 %cnd9045.i.i.in.in, 1
  %t9047.i.i = zext nneg i8 %cnd9045.i.i.in to i32
  store i32 %t9047.i.i, ptr inttoptr (i64 4586358510 to ptr), align 2
  store i32 %t9047.i.i, ptr inttoptr (i64 4586358514 to ptr), align 2
  %ld9063.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9069.i.i = load i32, ptr inttoptr (i64 4586357472 to ptr), align 32
  %add.narrowed3007 = add i32 %ld9069.i.i, %ld9063.i.i
  %add.narrowed.overflow3008 = icmp ult i32 %add.narrowed3007, %ld9063.i.i
  store i32 %add.narrowed3007, ptr inttoptr (i64 4586358518 to ptr), align 2
  store i32 %add.narrowed3007, ptr inttoptr (i64 4586358522 to ptr), align 2
  %t9112.i.i = zext i1 %add.narrowed.overflow3008 to i8
  store i8 %t9112.i.i, ptr inttoptr (i64 4586359008 to ptr), align 32
  %ld9114.i.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %674 = and i8 %ld9114.i.i, 1
  %cmp9120.i.i = icmp eq i8 %674, 0
  %.val3186 = load i32, ptr inttoptr (i64 4586358518 to ptr), align 2
  %.val3187 = load i32, ptr inttoptr (i64 4586358450 to ptr), align 2
  %cnd9136.i.i.in = select i1 %cmp9120.i.i, i32 %.val3186, i32 %.val3187
  store i32 %cnd9136.i.i.in, ptr inttoptr (i64 4586358526 to ptr), align 2
  store i32 %cnd9136.i.i.in, ptr inttoptr (i64 4586358530 to ptr), align 2
  %ld9154.i.i = load i8, ptr inttoptr (i64 4586357538 to ptr), align 2
  %675 = and i8 %ld9154.i.i, 1
  %cmp9160.i.i = icmp eq i8 %675, 0
  %.val3188 = load i32, ptr inttoptr (i64 4586358526 to ptr), align 2
  %.val3189 = load i32, ptr inttoptr (i64 4586358510 to ptr), align 2
  %cnd9176.i.i.in = select i1 %cmp9160.i.i, i32 %.val3188, i32 %.val3189
  store i32 %cnd9176.i.i.in, ptr inttoptr (i64 4586358534 to ptr), align 2
  store i32 %cnd9176.i.i.in, ptr inttoptr (i64 4586358538 to ptr), align 2
  %ld9194.i.i = load i8, ptr inttoptr (i64 4586357540 to ptr), align 4
  %676 = and i8 %ld9194.i.i, 1
  %cmp9200.i.i = icmp eq i8 %676, 0
  %.val3190 = load i32, ptr inttoptr (i64 4586358534 to ptr), align 2
  %.val3191 = load i32, ptr inttoptr (i64 4586358498 to ptr), align 2
  %cnd9216.i.i.in = select i1 %cmp9200.i.i, i32 %.val3190, i32 %.val3191
  store i32 %cnd9216.i.i.in, ptr inttoptr (i64 4586358542 to ptr), align 2
  store i32 %cnd9216.i.i.in, ptr inttoptr (i64 4586358546 to ptr), align 2
  %ld9234.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9238.i.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %op9243.i.i3009 = and i32 %ld9238.i.i, %ld9234.i.i
  store i32 %op9243.i.i3009, ptr inttoptr (i64 4586358550 to ptr), align 2
  store i32 %op9243.i.i3009, ptr inttoptr (i64 4586358554 to ptr), align 2
  %ld9262.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9266.i.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %op9271.i.i3010 = or i32 %ld9266.i.i, %ld9262.i.i
  store i32 %op9271.i.i3010, ptr inttoptr (i64 4586358558 to ptr), align 2
  store i32 %op9271.i.i3010, ptr inttoptr (i64 4586358562 to ptr), align 2
  %ld9290.i.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %677 = and i8 %ld9290.i.i, 1
  %cmp9296.i.i = icmp eq i8 %677, 0
  %.val3192 = load i32, ptr inttoptr (i64 4586358558 to ptr), align 2
  %.val3193 = load i32, ptr inttoptr (i64 4586358550 to ptr), align 2
  %cnd9312.i.i.in = select i1 %cmp9296.i.i, i32 %.val3192, i32 %.val3193
  store i32 %cnd9312.i.i.in, ptr inttoptr (i64 4586358566 to ptr), align 2
  store i32 %cnd9312.i.i.in, ptr inttoptr (i64 4586358570 to ptr), align 2
  %ld9330.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9335.i.i = load i8, ptr inttoptr (i64 4586357796 to ptr), align 4
  %678 = and i8 %ld9335.i.i, 31
  %m9337.i.i = zext nneg i8 %678 to i32
  %asr9343.i.i = ashr i32 %ld9330.i.i, %m9337.i.i
  store i32 %asr9343.i.i, ptr inttoptr (i64 4586358574 to ptr), align 2
  store i32 %asr9343.i.i, ptr inttoptr (i64 4586358578 to ptr), align 2
  %ld9362.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9366.i.i = load i8, ptr inttoptr (i64 4586357796 to ptr), align 4
  %679 = and i8 %ld9366.i.i, 31
  %m9368.i.i = zext nneg i8 %679 to i32
  %shr9372.i.i = lshr i32 %ld9362.i.i, %m9368.i.i
  store i32 %shr9372.i.i, ptr inttoptr (i64 4586358582 to ptr), align 2
  store i32 %shr9372.i.i, ptr inttoptr (i64 4586358586 to ptr), align 2
  %ld9391.i.i = load i8, ptr inttoptr (i64 4586357492 to ptr), align 4
  %680 = and i8 %ld9391.i.i, 1
  %cmp9397.i.i = icmp eq i8 %680, 0
  %.val3194 = load i32, ptr inttoptr (i64 4586358582 to ptr), align 2
  %.val3195 = load i32, ptr inttoptr (i64 4586358574 to ptr), align 2
  %cnd9413.i.i.in = select i1 %cmp9397.i.i, i32 %.val3194, i32 %.val3195
  store i32 %cnd9413.i.i.in, ptr inttoptr (i64 4586358590 to ptr), align 2
  store i32 %cnd9413.i.i.in, ptr inttoptr (i64 4586358594 to ptr), align 2
  %ld9431.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9435.i.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %op9440.i.i3011 = xor i32 %ld9435.i.i, %ld9431.i.i
  store i32 %op9440.i.i3011, ptr inttoptr (i64 4586358598 to ptr), align 2
  store i32 %op9440.i.i3011, ptr inttoptr (i64 4586358602 to ptr), align 2
  %ld9459.i.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %681 = and i8 %ld9459.i.i, 1
  %cmp9465.i.i = icmp eq i8 %681, 0
  %.val3196 = load i32, ptr inttoptr (i64 4586358598 to ptr), align 2
  %.val3197 = load i32, ptr inttoptr (i64 4586358590 to ptr), align 2
  %cnd9481.i.i.in = select i1 %cmp9465.i.i, i32 %.val3196, i32 %.val3197
  store i32 %cnd9481.i.i.in, ptr inttoptr (i64 4586358606 to ptr), align 2
  store i32 %cnd9481.i.i.in, ptr inttoptr (i64 4586358610 to ptr), align 2
  %ld9499.i.i = load i8, ptr inttoptr (i64 4586357538 to ptr), align 2
  %682 = and i8 %ld9499.i.i, 1
  %cmp9505.i.i = icmp eq i8 %682, 0
  %.val3198 = load i32, ptr inttoptr (i64 4586358606 to ptr), align 2
  %.val3199 = load i32, ptr inttoptr (i64 4586358566 to ptr), align 2
  %cnd9521.i.i.in = select i1 %cmp9505.i.i, i32 %.val3198, i32 %.val3199
  store i32 %cnd9521.i.i.in, ptr inttoptr (i64 4586358614 to ptr), align 2
  store i32 %cnd9521.i.i.in, ptr inttoptr (i64 4586358618 to ptr), align 2
  %ld9539.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9543.i.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %cmp9546.i.i = icmp ult i32 %ld9539.i.i, %ld9543.i.i
  %t9549.i.i = zext i1 %cmp9546.i.i to i8
  store i8 %t9549.i.i, ptr inttoptr (i64 4586358622 to ptr), align 2
  store i8 %t9549.i.i, ptr inttoptr (i64 4586358623 to ptr), align 1
  %ld9565.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9569.i.i = load i32, ptr inttoptr (i64 4586357788 to ptr), align 4
  %cmp9578.i.i = icmp slt i32 %ld9565.i.i, %ld9569.i.i
  %t9581.i.i = zext i1 %cmp9578.i.i to i8
  store i8 %t9581.i.i, ptr inttoptr (i64 4586358624 to ptr), align 32
  store i8 %t9581.i.i, ptr inttoptr (i64 4586358625 to ptr), align 1
  %ld9597.i.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %683 = and i8 %ld9597.i.i, 1
  %cmp9603.i.i = icmp eq i8 %683, 0
  %.val3200 = load i8, ptr inttoptr (i64 4586358624 to ptr), align 32
  %.val3201 = load i8, ptr inttoptr (i64 4586358622 to ptr), align 2
  %cnd9619.i.i.in.in = select i1 %cmp9603.i.i, i8 %.val3200, i8 %.val3201
  %cnd9619.i.i.in = and i8 %cnd9619.i.i.in.in, 1
  %t9621.i.i = zext nneg i8 %cnd9619.i.i.in to i32
  store i32 %t9621.i.i, ptr inttoptr (i64 4586358626 to ptr), align 2
  store i32 %t9621.i.i, ptr inttoptr (i64 4586358630 to ptr), align 2
  %ld9637.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9641.i.i = load i8, ptr inttoptr (i64 4586357798 to ptr), align 2
  %684 = and i8 %ld9641.i.i, 31
  %m9643.i.i = zext nneg i8 %684 to i32
  %shl9647.i.i = shl i32 %ld9637.i.i, %m9643.i.i
  store i32 %shl9647.i.i, ptr inttoptr (i64 4586358634 to ptr), align 2
  store i32 %shl9647.i.i, ptr inttoptr (i64 4586358638 to ptr), align 2
  %ld9666.i.i = load i32, ptr inttoptr (i64 4586358418 to ptr), align 2
  %ld9672.i.i = load i32, ptr inttoptr (i64 4586357808 to ptr), align 16
  %add.narrowed3012 = add i32 %ld9672.i.i, %ld9666.i.i
  %add.narrowed.overflow3013 = icmp ult i32 %add.narrowed3012, %ld9666.i.i
  store i32 %add.narrowed3012, ptr inttoptr (i64 4586358642 to ptr), align 2
  store i32 %add.narrowed3012, ptr inttoptr (i64 4586358646 to ptr), align 2
  %t9715.i.i = zext i1 %add.narrowed.overflow3013 to i8
  store i8 %t9715.i.i, ptr inttoptr (i64 4586359007 to ptr), align 1
  %ld9717.i.i = load i8, ptr inttoptr (i64 4586357536 to ptr), align 32
  %685 = and i8 %ld9717.i.i, 1
  %cmp9723.i.i = icmp eq i8 %685, 0
  %.val3202 = load i32, ptr inttoptr (i64 4586358642 to ptr), align 2
  %.val3203 = load i32, ptr inttoptr (i64 4586358634 to ptr), align 2
  %cnd9739.i.i.in = select i1 %cmp9723.i.i, i32 %.val3202, i32 %.val3203
  store i32 %cnd9739.i.i.in, ptr inttoptr (i64 4586358650 to ptr), align 2
  store i32 %cnd9739.i.i.in, ptr inttoptr (i64 4586358654 to ptr), align 2
  %ld9757.i.i = load i8, ptr inttoptr (i64 4586357538 to ptr), align 2
  %686 = and i8 %ld9757.i.i, 1
  %cmp9763.i.i = icmp eq i8 %686, 0
  %.val3204 = load i32, ptr inttoptr (i64 4586358650 to ptr), align 2
  %.val3205 = load i32, ptr inttoptr (i64 4586358626 to ptr), align 2
  %cnd9779.i.i.in = select i1 %cmp9763.i.i, i32 %.val3204, i32 %.val3205
  store i32 %cnd9779.i.i.in, ptr inttoptr (i64 4586358658 to ptr), align 2
  store i32 %cnd9779.i.i.in, ptr inttoptr (i64 4586358662 to ptr), align 2
  %ld9797.i.i = load i8, ptr inttoptr (i64 4586357540 to ptr), align 4
  %687 = and i8 %ld9797.i.i, 1
  %cmp9803.i.i = icmp eq i8 %687, 0
  %.val3206 = load i32, ptr inttoptr (i64 4586358658 to ptr), align 2
  %.val3207 = load i32, ptr inttoptr (i64 4586358614 to ptr), align 2
  %cnd9819.i.i.in = select i1 %cmp9803.i.i, i32 %.val3206, i32 %.val3207
  store i32 %cnd9819.i.i.in, ptr inttoptr (i64 4586358666 to ptr), align 2
  store i32 %cnd9819.i.i.in, ptr inttoptr (i64 4586358670 to ptr), align 2
  %ld9837.i.i = load i8, ptr inttoptr (i64 4586357628 to ptr), align 4
  %688 = and i8 %ld9837.i.i, 1
  %cmp9843.i.i = icmp eq i8 %688, 0
  %.val3208 = load i32, ptr inttoptr (i64 4586358666 to ptr), align 2
  %.val3209 = load i32, ptr inttoptr (i64 4586358542 to ptr), align 2
  %cnd9859.i.i.in = select i1 %cmp9843.i.i, i32 %.val3208, i32 %.val3209
  store i32 %cnd9859.i.i.in, ptr inttoptr (i64 4586358674 to ptr), align 2
  store i32 %cnd9859.i.i.in, ptr inttoptr (i64 4586358678 to ptr), align 2
  %ld9877.i.i = load i8, ptr inttoptr (i64 4586357630 to ptr), align 2
  %689 = and i8 %ld9877.i.i, 1
  %cmp9880.i.i.not = icmp eq i8 %689, 0
  br i1 %cmp9880.i.i.not, label %mode_refresh.exit.i, label %then9883.i.i

then9883.i.i:                                     ; preds = %ifend8524.i.i
  %ld9886.i.i = load i32, ptr inttoptr (i64 4586358674 to ptr), align 2
  %cmp9894.i.i.not = icmp eq i64 %component_id_id1947.i.i.2, 0
  %cmp9907.i.i.not = icmp eq i32 %vid1947.i.i.2, %ld9886.i.i
  %or.cond3057 = select i1 %cmp9894.i.i.not, i1 true, i1 %cmp9907.i.i.not
  br i1 %or.cond3057, label %ifend9924.i.i, label %then9913.i.i

then9913.i.i:                                     ; preds = %then9883.i.i
  %z9903.i.i = zext i32 %ld9886.i.i to i64
  %z9900.i.i = zext i32 %vid1947.i.i.2 to i64
  store i64 %component_id_id1947.i.i.2, ptr inttoptr (i64 4476665896 to ptr), align 8
  store i64 105, ptr inttoptr (i64 4476665904 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4476665912 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4476665920 to ptr), align 64
  store i64 %component_top_id_id1947.i.i.2, ptr inttoptr (i64 4476665928 to ptr), align 8
  store i64 2255166157509330082, ptr inttoptr (i64 4476665936 to ptr), align 16
  store i64 132, ptr inttoptr (i64 4476665960 to ptr), align 8
  store i64 %z9900.i.i, ptr inttoptr (i64 4476665944 to ptr), align 8
  store i64 %z9903.i.i, ptr inttoptr (i64 4476665952 to ptr), align 32
  br label %ifend9924.i.i

ifend9924.i.i:                                    ; preds = %then9883.i.i, %then9913.i.i
  store i32 %ld9886.i.i, ptr inttoptr (i64 4586358683 to ptr), align 1
  store i32 %ld9886.i.i, ptr inttoptr (i64 4586358688 to ptr), align 32
  store i8 1, ptr inttoptr (i64 4586358682 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4586358687 to ptr), align 1
  br label %mode_refresh.exit.i

mode_refresh.exit.i:                              ; preds = %ifend8524.i.i, %ifend9924.i.i
  %ld9967.i.i = load i32, ptr inttoptr (i64 4586358683 to ptr), align 1
  %ld9971.i.i = load i32, ptr inttoptr (i64 4586358033 to ptr), align 1
  %op9976.i.i3014 = or i32 %ld9971.i.i, %ld9967.i.i
  store i32 %op9976.i.i3014, ptr inttoptr (i64 4586358707 to ptr), align 1
  store i32 %op9976.i.i3014, ptr inttoptr (i64 4586358711 to ptr), align 1
  %690 = tail call i64 @clock_gettime()
  %q.i1159.pn.in = sub i64 %690, %original_start_time.i.1
  %q.i1159.pn = udiv i64 %q.i1159.pn.in, 1000000
  %q6.i1163.pn.in = mul i64 %q.i1159.pn, %speed.i.1
  %q6.i1163.pn = udiv i64 %q6.i1163.pn.in, 1000000
  %run_target_cycle.i.0 = add i64 %q6.i1163.pn, %orig_start_cycle.i.1
  %cmp5194.i = icmp sgt i64 %g.cycle.2.lcssa, %run_target_cycle.i.0
  br i1 %cmp5194.i, label %rhs5197.i, label %loop.i462.loopexit

rhs5197.i:                                        ; preds = %exit71.i, %mode_refresh.exit.i
  %ld2.i.i477 = load i64, ptr inttoptr (i64 4476649480 to ptr), align 8
  %cmp5200.i = icmp eq i64 %ld2.i.i477, %ld2.i95.lcssa
  br i1 %cmp5200.i, label %body5190.i, label %loop.i462.loopexit

mode_run.exit:                                    ; preds = %loop.i462.loopexit, %loop.i462.preheader, %next9.i, %rhs.i1138, %case
  %g.time_component_last.3 = phi i64 [ %g.time_component_last.0.ph, %next9.i ], [ %g.time_component_last.0.ph, %case ], [ %g.time_component_last.0.ph, %rhs.i1138 ], [ %g.time_component_last.0.ph, %loop.i462.preheader ], [ %g.time_component_last.2.lcssa, %loop.i462.loopexit ]
  %g.cycle.4 = phi i64 [ %g.cycle.0.ph, %next9.i ], [ %g.cycle.0.ph, %case ], [ %g.cycle.0.ph, %rhs.i1138 ], [ %g.cycle.0.ph, %loop.i462.preheader ], [ %g.cycle.2.lcssa, %loop.i462.loopexit ]
  store i64 0, ptr inttoptr (i64 4476665968 to ptr), align 16
  br label %loop16.outer

case50:                                           ; preds = %ifend
  store i64 %ld2.i95.lcssa, ptr @last_command_id, align 8
  tail call void @thread_exit()
  ret void
}

declare void @nanosleep(i64, i64) local_unnamed_addr

declare i64 @clock_gettime() local_unnamed_addr

declare void @thread_exit() local_unnamed_addr

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #1

attributes #0 = { nobuiltin }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }

!0 = distinct !{!0, !1, !2}
!1 = !{!"llvm.loop.isvectorized", i32 1}
!2 = !{!"llvm.loop.unroll.runtime.disable"}
!3 = distinct !{!3, !1, !2}
!4 = distinct !{!4, !1, !2}
!5 = distinct !{!5, !1, !2}
!6 = distinct !{!6, !1, !2}
!7 = !{!"tc.hotcycle"}
