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

loop:                                             ; preds = %middle.block, %entry
  %g.last_command_id.0 = phi i64 [ %g.init12, %entry ], [ %ld2.i102.lcssa, %middle.block ]
  store i16 0, ptr inttoptr (i64 4466130944 to ptr), align 16384
  store i64 -1, ptr inttoptr (i64 4466065408 to ptr), align 16384
  store i64 0, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 0, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065416 to ptr), align 8
  br label %vector.body3417

vector.body3417:                                  ; preds = %vector.body3417, %loop
  %index3418 = phi i64 [ 0, %loop ], [ %index.next3419, %vector.body3417 ]
  %0 = shl i64 %index3418, 3
  %1 = add nuw nsw i64 %0, 4467556400
  %2 = add nuw nsw i64 %0, 4467556408
  %3 = add nuw nsw i64 %0, 4467556416
  %4 = add nuw nsw i64 %0, 4467556424
  %5 = inttoptr i64 %1 to ptr
  %6 = inttoptr i64 %2 to ptr
  %7 = inttoptr i64 %3 to ptr
  %8 = inttoptr i64 %4 to ptr
  store i64 0, ptr %5, align 16
  store i64 0, ptr %6, align 8
  store i64 0, ptr %7, align 32
  store i64 0, ptr %8, align 8
  %index.next3419 = add nuw i64 %index3418, 4
  %9 = icmp eq i64 %index.next3419, 1020
  br i1 %9, label %body.i238, label %vector.body3417, !llvm.loop !0

body.i238:                                        ; preds = %vector.body3417
  store i64 0, ptr inttoptr (i64 4467564560 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4467564568 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4467564576 to ptr), align 32
  store i8 0, ptr inttoptr (i64 4467564584 to ptr), align 8
  store i8 0, ptr inttoptr (i64 4467564585 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4467564586 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4467564587 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4467564588 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4467564589 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4467564590 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4467564591 to ptr), align 1
  br label %vector.body3411

vector.body3411:                                  ; preds = %vector.body3411, %body.i238
  %index3412 = phi i64 [ 0, %body.i238 ], [ %index.next3413, %vector.body3411 ]
  %10 = shl i64 %index3412, 3
  %11 = add nuw nsw i64 %10, 4576952320
  %12 = add nuw nsw i64 %10, 4576952328
  %13 = add nuw nsw i64 %10, 4576952336
  %14 = add nuw nsw i64 %10, 4576952344
  %15 = inttoptr i64 %11 to ptr
  %16 = inttoptr i64 %12 to ptr
  %17 = inttoptr i64 %13 to ptr
  %18 = inttoptr i64 %14 to ptr
  store i64 0, ptr %15, align 32
  store i64 0, ptr %16, align 8
  store i64 0, ptr %17, align 16
  store i64 0, ptr %18, align 8
  %index.next3413 = add nuw i64 %index3412, 4
  %19 = icmp eq i64 %index.next3413, 280
  br i1 %19, label %body9.i195.preheader, label %vector.body3411, !llvm.loop !3

body9.i195.preheader:                             ; preds = %vector.body3411
  store i8 0, ptr inttoptr (i64 4576954560 to ptr), align 64
  store i8 0, ptr inttoptr (i64 4576954561 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576954562 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576954563 to ptr), align 1
  br label %body.i313

body.i313:                                        ; preds = %body9.i195.preheader, %body.i313
  %length_left.i278.03317 = phi i64 [ %op.i315, %body.i313 ], [ 536875008, %body9.i195.preheader ]
  %i.i277.03316 = phi i64 [ %op12.i327, %body.i313 ], [ 0, %body9.i195.preheader ]
  %op.i315 = add nsw i64 %length_left.i278.03317, -8
  %pa.i318 = add nuw nsw i64 %i.i277.03316, 12884901888
  %p.i319 = inttoptr i64 %pa.i318 to ptr
  %ld5.i320 = load i64, ptr %p.i319, align 8
  %pa8.i323 = add nuw nsw i64 %i.i277.03316, 5263638528
  %p9.i324 = inttoptr i64 %pa8.i323 to ptr
  store i64 %ld5.i320, ptr %p9.i324, align 8
  %op12.i327 = add nuw nsw i64 %i.i277.03316, 8
  %cmp.i285 = icmp samesign ugt i64 %length_left.i278.03317, 15
  br i1 %cmp.i285, label %body.i313, label %vector.body3405

vector.body3405:                                  ; preds = %body.i313, %vector.body3405
  %index3406 = phi i64 [ %index.next3407, %vector.body3405 ], [ 0, %body.i313 ]
  %20 = shl i64 %index3406, 3
  %21 = add nuw nsw i64 %20, 5139988480
  %22 = add nuw nsw i64 %20, 5139988488
  %23 = add nuw nsw i64 %20, 5139988496
  %24 = add nuw nsw i64 %20, 5139988504
  %25 = inttoptr i64 %21 to ptr
  %26 = inttoptr i64 %22 to ptr
  %27 = inttoptr i64 %23 to ptr
  %28 = inttoptr i64 %24 to ptr
  store i64 0, ptr %25, align 32
  store i64 0, ptr %26, align 8
  store i64 0, ptr %27, align 16
  store i64 0, ptr %28, align 8
  %index.next3407 = add nuw i64 %index3406, 4
  %29 = icmp eq i64 %index.next3407, 540
  br i1 %29, label %body.i174, label %vector.body3405, !llvm.loop !4

body.i174:                                        ; preds = %vector.body3405
  store i64 0, ptr inttoptr (i64 5139992800 to ptr), align 32
  store i64 0, ptr inttoptr (i64 5139992808 to ptr), align 8
  store i64 0, ptr inttoptr (i64 5139992816 to ptr), align 16
  store i8 0, ptr inttoptr (i64 5139992824 to ptr), align 8
  store i8 0, ptr inttoptr (i64 5139992825 to ptr), align 1
  store i8 0, ptr inttoptr (i64 5139992826 to ptr), align 2
  store i8 0, ptr inttoptr (i64 5139992827 to ptr), align 1
  store i8 0, ptr inttoptr (i64 5139992828 to ptr), align 4
  store i8 0, ptr inttoptr (i64 5139992829 to ptr), align 1
  store i8 0, ptr inttoptr (i64 5139992830 to ptr), align 2
  store i8 0, ptr inttoptr (i64 5139992831 to ptr), align 1
  br label %body.i264

body.i264:                                        ; preds = %body.i174, %body.i264
  %length_left.i250.03326 = phi i64 [ %op.i266, %body.i264 ], [ 4352, %body.i174 ]
  %i.i249.03325 = phi i64 [ %op12.i, %body.i264 ], [ 0, %body.i174 ]
  %op.i266 = add nsw i64 %length_left.i250.03326, -8
  %pa.i269 = add nuw nsw i64 %i.i249.03325, 5177114624
  %p.i270 = inttoptr i64 %pa.i269 to ptr
  %ld5.i271 = load i64, ptr %p.i270, align 8
  %pa8.i = add nuw nsw i64 %i.i249.03325, 5139988480
  %p9.i = inttoptr i64 %pa8.i to ptr
  store i64 %ld5.i271, ptr %p9.i, align 8
  %op12.i = add nuw nsw i64 %i.i249.03325, 8
  %cmp.i256 = icmp samesign ugt i64 %length_left.i250.03326, 15
  br i1 %cmp.i256, label %body.i264, label %memory_copy.exit

memory_copy.exit:                                 ; preds = %body.i264
  store i64 16777200, ptr inttoptr (i64 4576954301 to ptr), align 1
  store i64 16777200, ptr inttoptr (i64 4576954413 to ptr), align 1
  store i64 1, ptr inttoptr (i64 4576954509 to ptr), align 1
  br label %loop16

loop16:                                           ; preds = %swend, %memory_copy.exit
  %g.time_component_last.0 = phi i64 [ 1796127300000000000, %memory_copy.exit ], [ %g.time_component_last.3, %swend ]
  %g.last_command_id.1 = phi i64 [ %g.last_command_id.0, %memory_copy.exit ], [ %ld2.i102.lcssa, %swend ]
  %g.cycle.0 = phi i64 [ -1, %memory_copy.exit ], [ %g.cycle.4, %swend ]
  store i8 0, ptr inttoptr (i64 4576952576 to ptr), align 256
  store i8 0, ptr inttoptr (i64 4576952577 to ptr), align 1
  store i8 19, ptr inttoptr (i64 4576952578 to ptr), align 2
  store i8 19, ptr inttoptr (i64 4576952579 to ptr), align 1
  store i24 1048575, ptr inttoptr (i64 4576952580 to ptr), align 4
  store i24 1048575, ptr inttoptr (i64 4576952584 to ptr), align 8
  store i8 3, ptr inttoptr (i64 4576952588 to ptr), align 4
  store i8 3, ptr inttoptr (i64 4576952589 to ptr), align 1
  store i16 4095, ptr inttoptr (i64 4576952590 to ptr), align 2
  store i16 4095, ptr inttoptr (i64 4576952592 to ptr), align 16
  store i8 0, ptr inttoptr (i64 4576952594 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576952595 to ptr), align 1
  store i8 103, ptr inttoptr (i64 4576952596 to ptr), align 4
  store i8 103, ptr inttoptr (i64 4576952597 to ptr), align 1
  store i8 99, ptr inttoptr (i64 4576952598 to ptr), align 2
  store i8 99, ptr inttoptr (i64 4576952599 to ptr), align 1
  store i8 35, ptr inttoptr (i64 4576952600 to ptr), align 8
  store i8 35, ptr inttoptr (i64 4576952601 to ptr), align 1
  store i16 0, ptr inttoptr (i64 4576952602 to ptr), align 2
  store i16 0, ptr inttoptr (i64 4576952604 to ptr), align 4
  store i8 23, ptr inttoptr (i64 4576952606 to ptr), align 2
  store i8 23, ptr inttoptr (i64 4576952607 to ptr), align 1
  store i8 55, ptr inttoptr (i64 4576952608 to ptr), align 32
  store i8 55, ptr inttoptr (i64 4576952609 to ptr), align 1
  store i8 111, ptr inttoptr (i64 4576952610 to ptr), align 2
  store i8 111, ptr inttoptr (i64 4576952611 to ptr), align 1
  store i32 -1, ptr inttoptr (i64 4576952612 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 4576952616 to ptr), align 8
  store i32 -1, ptr inttoptr (i64 4576952620 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 4576952624 to ptr), align 16
  store i32 -1, ptr inttoptr (i64 4576952628 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 4576952632 to ptr), align 8
  store i8 1, ptr inttoptr (i64 4576952636 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4576952637 to ptr), align 1
  store i8 51, ptr inttoptr (i64 4576952638 to ptr), align 2
  store i8 51, ptr inttoptr (i64 4576952639 to ptr), align 1
  store i16 -1, ptr inttoptr (i64 4576952640 to ptr), align 64
  store i16 -1, ptr inttoptr (i64 4576952642 to ptr), align 2
  store i24 -1, ptr inttoptr (i64 4576952644 to ptr), align 4
  store i24 -1, ptr inttoptr (i64 4576952648 to ptr), align 8
  store i8 3, ptr inttoptr (i64 4576952652 to ptr), align 4
  store i8 3, ptr inttoptr (i64 4576952653 to ptr), align 1
  store i8 35, ptr inttoptr (i64 4576952654 to ptr), align 2
  store i8 35, ptr inttoptr (i64 4576952655 to ptr), align 1
  store i32 -65536, ptr inttoptr (i64 4576952656 to ptr), align 16
  store i32 -65536, ptr inttoptr (i64 4576952660 to ptr), align 4
  store i8 3, ptr inttoptr (i64 4576952664 to ptr), align 8
  store i8 3, ptr inttoptr (i64 4576952665 to ptr), align 1
  store i32 -131064, ptr inttoptr (i64 4576952666 to ptr), align 2
  store i32 -131064, ptr inttoptr (i64 4576952670 to ptr), align 2
  store i32 -131056, ptr inttoptr (i64 4576952674 to ptr), align 2
  store i32 -131056, ptr inttoptr (i64 4576952678 to ptr), align 2
  store i32 -131060, ptr inttoptr (i64 4576952682 to ptr), align 2
  store i32 -131060, ptr inttoptr (i64 4576952686 to ptr), align 2
  store i32 -131072, ptr inttoptr (i64 4576952690 to ptr), align 2
  store i32 -131072, ptr inttoptr (i64 4576952694 to ptr), align 2
  store i64 %g.time_component_last.0, ptr inttoptr (i64 4576952698 to ptr), align 2
  store i64 %g.time_component_last.0, ptr inttoptr (i64 4576952706 to ptr), align 2
  %ld61.i = load i64, ptr inttoptr (i64 4576952698 to ptr), align 2
  %t.i342 = trunc i64 %ld61.i to i32
  store i32 %t.i342, ptr inttoptr (i64 4576952714 to ptr), align 2
  store i32 %t.i342, ptr inttoptr (i64 4576952718 to ptr), align 2
  %ld77.i = load i64, ptr inttoptr (i64 4576952698 to ptr), align 2
  %shr.i = lshr i64 %ld77.i, 32
  %t81.i = trunc nuw i64 %shr.i to i32
  store i32 %t81.i, ptr inttoptr (i64 4576952722 to ptr), align 2
  store i32 %t81.i, ptr inttoptr (i64 4576952726 to ptr), align 2
  store i8 55, ptr inttoptr (i64 4576952730 to ptr), align 2
  store i8 55, ptr inttoptr (i64 4576952731 to ptr), align 1
  store i8 23, ptr inttoptr (i64 4576952732 to ptr), align 4
  store i8 23, ptr inttoptr (i64 4576952733 to ptr), align 1
  store i32 -2, ptr inttoptr (i64 4576952734 to ptr), align 2
  store i32 -2, ptr inttoptr (i64 4576952738 to ptr), align 2
  store i32 4, ptr inttoptr (i64 4576952742 to ptr), align 2
  store i32 4, ptr inttoptr (i64 4576952746 to ptr), align 2
  store i8 111, ptr inttoptr (i64 4576952750 to ptr), align 2
  store i8 111, ptr inttoptr (i64 4576952751 to ptr), align 1
  store i8 103, ptr inttoptr (i64 4576952752 to ptr), align 16
  store i8 103, ptr inttoptr (i64 4576952753 to ptr), align 1
  store i8 99, ptr inttoptr (i64 4576952754 to ptr), align 2
  store i8 99, ptr inttoptr (i64 4576952755 to ptr), align 1
  store i8 51, ptr inttoptr (i64 4576952756 to ptr), align 4
  store i8 51, ptr inttoptr (i64 4576952757 to ptr), align 1
  store i8 19, ptr inttoptr (i64 4576952758 to ptr), align 2
  store i8 19, ptr inttoptr (i64 4576952759 to ptr), align 1
  store i32 4, ptr inttoptr (i64 4576952760 to ptr), align 8
  store i32 4, ptr inttoptr (i64 4576952764 to ptr), align 4
  %ld117.i = load i32, ptr inttoptr (i64 4576954530 to ptr), align 2
  store i32 %ld117.i, ptr inttoptr (i64 4576952768 to ptr), align 64
  store i32 %ld117.i, ptr inttoptr (i64 4576952772 to ptr), align 4
  %ld137.i = load i32, ptr inttoptr (i64 4576952768 to ptr), align 64
  store i32 %ld137.i, ptr inttoptr (i64 4576952776 to ptr), align 8
  store i32 %ld137.i, ptr inttoptr (i64 4576952780 to ptr), align 4
  %ld157.i = load i32, ptr inttoptr (i64 4576952768 to ptr), align 64
  store i32 %ld157.i, ptr inttoptr (i64 4576952784 to ptr), align 16
  store i32 %ld157.i, ptr inttoptr (i64 4576952788 to ptr), align 4
  %ld177.i = load i32, ptr inttoptr (i64 4576952742 to ptr), align 2
  %ld183.i = load i32, ptr inttoptr (i64 4576952784 to ptr), align 16
  %add.narrowed = add i32 %ld183.i, %ld177.i
  %add.narrowed.overflow = icmp ult i32 %add.narrowed, %ld177.i
  store i32 %add.narrowed, ptr inttoptr (i64 4576952792 to ptr), align 8
  store i32 %add.narrowed, ptr inttoptr (i64 4576952796 to ptr), align 4
  %t226.i = zext i1 %add.narrowed.overflow to i8
  store i8 %t226.i, ptr inttoptr (i64 4576954540 to ptr), align 4
  %ld228.i = load i32, ptr inttoptr (i64 4576952768 to ptr), align 64
  store i32 %ld228.i, ptr inttoptr (i64 4576952800 to ptr), align 32
  store i32 %ld228.i, ptr inttoptr (i64 4576952804 to ptr), align 4
  %ld248.i = load i32, ptr inttoptr (i64 4576952760 to ptr), align 8
  %ld254.i = load i32, ptr inttoptr (i64 4576952768 to ptr), align 64
  %add.narrowed3003 = add i32 %ld254.i, %ld248.i
  %add.narrowed.overflow3004 = icmp ult i32 %add.narrowed3003, %ld248.i
  store i32 %add.narrowed3003, ptr inttoptr (i64 4576952808 to ptr), align 8
  store i32 %add.narrowed3003, ptr inttoptr (i64 4576952812 to ptr), align 4
  %t297.i = zext i1 %add.narrowed.overflow3004 to i8
  store i8 %t297.i, ptr inttoptr (i64 4576954534 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576952816 to ptr), align 16
  store i8 1, ptr inttoptr (i64 4576952817 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576952818 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576952819 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4576952821 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576952820 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4576952825 to ptr), align 1
  %ld317.i = load i8, ptr inttoptr (i64 4576952818 to ptr), align 2
  %30 = and i8 %ld317.i, 1
  %cmp.i345.not = icmp eq i8 %30, 0
  br i1 %cmp.i345.not, label %ifend394.i, label %ifend.i

ifend.i:                                          ; preds = %loop16
  %ld321.i = load i32, ptr inttoptr (i64 4576954247 to ptr), align 1
  store i32 %ld321.i, ptr inttoptr (i64 4576952821 to ptr), align 1
  store i32 %ld321.i, ptr inttoptr (i64 4576952826 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576952820 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4576952825 to ptr), align 1
  br label %ifend394.i

ifend394.i:                                       ; preds = %loop16, %ifend.i
  %ld396.i = load i32, ptr inttoptr (i64 4576952821 to ptr), align 1
  store i32 %ld396.i, ptr inttoptr (i64 4576952830 to ptr), align 2
  store i32 %ld396.i, ptr inttoptr (i64 4576952834 to ptr), align 2
  %ld416.i = load i32, ptr inttoptr (i64 4576952830 to ptr), align 2
  store i32 %ld416.i, ptr inttoptr (i64 4576952838 to ptr), align 2
  store i32 %ld416.i, ptr inttoptr (i64 4576952842 to ptr), align 2
  %ld436.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %31 = lshr i32 %ld436.i, 20
  %t444.i = trunc nuw nsw i32 %31 to i16
  store i16 %t444.i, ptr inttoptr (i64 4576952846 to ptr), align 2
  store i16 %t444.i, ptr inttoptr (i64 4576952848 to ptr), align 16
  %ld460.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %32 = trunc i32 %ld460.i to i8
  %33 = lshr i8 %32, 7
  store i8 %33, ptr inttoptr (i64 4576952850 to ptr), align 2
  store i8 %33, ptr inttoptr (i64 4576952851 to ptr), align 1
  %ld484.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %34 = lshr i32 %ld484.i, 25
  %35 = trunc nuw nsw i32 %34 to i8
  %t492.i = and i8 %35, 63
  store i8 %t492.i, ptr inttoptr (i64 4576952852 to ptr), align 4
  store i8 %t492.i, ptr inttoptr (i64 4576952853 to ptr), align 1
  %ld508.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %36 = lshr i32 %ld508.i, 8
  %37 = trunc i32 %36 to i8
  %t516.i = and i8 %37, 15
  store i8 %t516.i, ptr inttoptr (i64 4576952854 to ptr), align 2
  store i8 %t516.i, ptr inttoptr (i64 4576952855 to ptr), align 1
  %ld532.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %38 = lshr i32 %ld532.i, 25
  %t540.i = trunc nuw nsw i32 %38 to i8
  store i8 %t540.i, ptr inttoptr (i64 4576952856 to ptr), align 8
  store i8 %t540.i, ptr inttoptr (i64 4576952857 to ptr), align 1
  %ld556.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %39 = lshr i32 %ld556.i, 7
  %40 = trunc i32 %39 to i8
  %t564.i = and i8 %40, 31
  store i8 %t564.i, ptr inttoptr (i64 4576952858 to ptr), align 2
  store i8 %t564.i, ptr inttoptr (i64 4576952859 to ptr), align 1
  %ld580.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %41 = lshr i32 %ld580.i, 12
  %t588.i = trunc nuw nsw i32 %41 to i24
  store i24 %t588.i, ptr inttoptr (i64 4576952860 to ptr), align 4
  store i24 %t588.i, ptr inttoptr (i64 4576952864 to ptr), align 32
  %ld604.i = load i16, ptr inttoptr (i64 4576952602 to ptr), align 2
  %42 = and i16 %ld604.i, 4095
  %m606.i = zext nneg i16 %42 to i32
  %ld608.i = load i24, ptr inttoptr (i64 4576952860 to ptr), align 4
  %m610.i = zext i24 %ld608.i to i32
  %shl.i = shl i32 %m610.i, 12
  %op615.i = or disjoint i32 %shl.i, %m606.i
  store i32 %op615.i, ptr inttoptr (i64 4576952868 to ptr), align 4
  store i32 %op615.i, ptr inttoptr (i64 4576952872 to ptr), align 8
  %ld634.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %43 = lshr i32 %ld634.i, 31
  %t642.i = trunc nuw nsw i32 %43 to i8
  store i8 %t642.i, ptr inttoptr (i64 4576952876 to ptr), align 4
  store i8 %t642.i, ptr inttoptr (i64 4576952877 to ptr), align 1
  %ld658.i = load i8, ptr inttoptr (i64 4576952876 to ptr), align 4
  %44 = and i8 %ld658.i, 1
  %cmp664.i = icmp eq i8 %44, 0
  br i1 %cmp664.i, label %t_end.i, label %t_else.i

t_else.i:                                         ; preds = %ifend394.i
  %ld668.i = load i24, ptr inttoptr (i64 4576952580 to ptr), align 4
  %45 = and i24 %ld668.i, 1048575
  %m670.i = zext nneg i24 %45 to i64
  br label %t_end.i

t_end.i:                                          ; preds = %ifend394.i, %t_else.i
  %cnd.i = phi i64 [ %m670.i, %t_else.i ], [ 0, %ifend394.i ]
  %t673.i = trunc nuw nsw i64 %cnd.i to i24
  store i24 %t673.i, ptr inttoptr (i64 4576952878 to ptr), align 2
  store i24 %t673.i, ptr inttoptr (i64 4576952882 to ptr), align 2
  %ld689.i = load i16, ptr inttoptr (i64 4576952846 to ptr), align 2
  %46 = and i16 %ld689.i, 4095
  %m691.i = zext nneg i16 %46 to i32
  %ld693.i = load i24, ptr inttoptr (i64 4576952878 to ptr), align 2
  %m695.i = zext i24 %ld693.i to i32
  %shl697.i = shl i32 %m695.i, 12
  %op701.i = or disjoint i32 %shl697.i, %m691.i
  store i32 %op701.i, ptr inttoptr (i64 4576952886 to ptr), align 2
  store i32 %op701.i, ptr inttoptr (i64 4576952890 to ptr), align 2
  %ld720.i = load i8, ptr inttoptr (i64 4576952594 to ptr), align 2
  %47 = and i8 %ld720.i, 1
  %ld724.i = load i8, ptr inttoptr (i64 4576952854 to ptr), align 2
  %48 = shl i8 %ld724.i, 1
  %49 = and i8 %48, 30
  %op732.i3005 = or disjoint i8 %49, %47
  %op732.i = zext nneg i8 %op732.i3005 to i32
  %ld735.i = load i8, ptr inttoptr (i64 4576952852 to ptr), align 4
  %50 = and i8 %ld735.i, 63
  %m737.i = zext nneg i8 %50 to i32
  %shl739.i = shl nuw nsw i32 %m737.i, 5
  %op743.i = or disjoint i32 %shl739.i, %op732.i
  %ld746.i = load i8, ptr inttoptr (i64 4576952850 to ptr), align 2
  %51 = and i8 %ld746.i, 1
  %m748.i = zext nneg i8 %51 to i32
  %shl750.i = shl nuw nsw i32 %m748.i, 11
  %op754.i = or disjoint i32 %op743.i, %shl750.i
  %ld757.i = load i24, ptr inttoptr (i64 4576952878 to ptr), align 2
  %m759.i = zext i24 %ld757.i to i32
  %shl761.i = shl i32 %m759.i, 12
  %op765.i = or disjoint i32 %op754.i, %shl761.i
  store i32 %op765.i, ptr inttoptr (i64 4576952894 to ptr), align 2
  store i32 %op765.i, ptr inttoptr (i64 4576952898 to ptr), align 2
  %ld793.i = load i8, ptr inttoptr (i64 4576952858 to ptr), align 2
  %52 = and i8 %ld793.i, 31
  %m795.i = zext nneg i8 %52 to i32
  %ld797.i = load i8, ptr inttoptr (i64 4576952856 to ptr), align 8
  %53 = and i8 %ld797.i, 127
  %m799.i = zext nneg i8 %53 to i32
  %shl801.i = shl nuw nsw i32 %m799.i, 5
  %op805.i = or disjoint i32 %shl801.i, %m795.i
  %ld811.i = load i24, ptr inttoptr (i64 4576952878 to ptr), align 2
  %m813.i = zext i24 %ld811.i to i32
  %shl815.i = shl i32 %m813.i, 12
  %op819.i = or disjoint i32 %op805.i, %shl815.i
  store i32 %op819.i, ptr inttoptr (i64 4576952902 to ptr), align 2
  store i32 %op819.i, ptr inttoptr (i64 4576952906 to ptr), align 2
  %ld838.i = load i8, ptr inttoptr (i64 4576952876 to ptr), align 4
  %54 = and i8 %ld838.i, 1
  %cmp844.i = icmp eq i8 %54, 0
  br i1 %cmp844.i, label %t_end849.i, label %t_else848.i

t_else848.i:                                      ; preds = %t_end.i
  %ld851.i = load i16, ptr inttoptr (i64 4576952590 to ptr), align 2
  %55 = and i16 %ld851.i, 4095
  br label %t_end849.i

t_end849.i:                                       ; preds = %t_end.i, %t_else848.i
  %cnd855.i = phi i16 [ %55, %t_else848.i ], [ 0, %t_end.i ]
  store i16 %cnd855.i, ptr inttoptr (i64 4576952910 to ptr), align 2
  store i16 %cnd855.i, ptr inttoptr (i64 4576952912 to ptr), align 16
  %ld873.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %56 = lshr i32 %ld873.i, 12
  %t881.i = trunc i32 %56 to i8
  store i8 %t881.i, ptr inttoptr (i64 4576952914 to ptr), align 2
  store i8 %t881.i, ptr inttoptr (i64 4576952915 to ptr), align 1
  %ld897.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %57 = lshr i32 %ld897.i, 20
  %58 = trunc i32 %57 to i8
  %t905.i = and i8 %58, 1
  store i8 %t905.i, ptr inttoptr (i64 4576952916 to ptr), align 4
  store i8 %t905.i, ptr inttoptr (i64 4576952917 to ptr), align 1
  %ld921.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %59 = lshr i32 %ld921.i, 21
  %60 = trunc nuw nsw i32 %59 to i16
  %t929.i = and i16 %60, 1023
  store i16 %t929.i, ptr inttoptr (i64 4576952918 to ptr), align 2
  store i16 %t929.i, ptr inttoptr (i64 4576952920 to ptr), align 8
  %ld945.i = load i8, ptr inttoptr (i64 4576952576 to ptr), align 256
  %61 = and i8 %ld945.i, 1
  %ld949.i = load i16, ptr inttoptr (i64 4576952918 to ptr), align 2
  %62 = shl i16 %ld949.i, 1
  %63 = and i16 %62, 2046
  %64 = zext nneg i8 %61 to i16
  %op957.i3006 = or disjoint i16 %63, %64
  %op957.i = zext nneg i16 %op957.i3006 to i32
  %ld960.i = load i8, ptr inttoptr (i64 4576952916 to ptr), align 4
  %65 = and i8 %ld960.i, 1
  %m962.i = zext nneg i8 %65 to i32
  %shl964.i = shl nuw nsw i32 %m962.i, 11
  %op968.i = or disjoint i32 %shl964.i, %op957.i
  %ld971.i = load i8, ptr inttoptr (i64 4576952914 to ptr), align 2
  %z972.i = zext i8 %ld971.i to i32
  %shl975.i = shl nuw nsw i32 %z972.i, 12
  %op979.i = or disjoint i32 %op968.i, %shl975.i
  %ld985.i = load i16, ptr inttoptr (i64 4576952910 to ptr), align 2
  %m987.i = zext i16 %ld985.i to i32
  %shl989.i = shl i32 %m987.i, 20
  %op993.i = or disjoint i32 %op979.i, %shl989.i
  store i32 %op993.i, ptr inttoptr (i64 4576952922 to ptr), align 2
  store i32 %op993.i, ptr inttoptr (i64 4576952926 to ptr), align 2
  %ld1018.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %66 = trunc i32 %ld1018.i to i8
  %t1025.i = and i8 %66, 127
  store i8 %t1025.i, ptr inttoptr (i64 4576952930 to ptr), align 2
  store i8 %t1025.i, ptr inttoptr (i64 4576952931 to ptr), align 1
  %ld1041.i = load i8, ptr inttoptr (i64 4576952578 to ptr), align 2
  %ld1045.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %67 = xor i8 %ld1045.i, %ld1041.i
  %68 = and i8 %67, 127
  %cmp1050.i = icmp eq i8 %68, 0
  %t1053.i = zext i1 %cmp1050.i to i8
  store i8 %t1053.i, ptr inttoptr (i64 4576952932 to ptr), align 4
  store i8 %t1053.i, ptr inttoptr (i64 4576952933 to ptr), align 1
  %ld1069.i = load i8, ptr inttoptr (i64 4576952588 to ptr), align 4
  %ld1073.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %69 = xor i8 %ld1073.i, %ld1069.i
  %70 = and i8 %69, 127
  %cmp1078.i = icmp eq i8 %70, 0
  %t1081.i = zext i1 %cmp1078.i to i8
  store i8 %t1081.i, ptr inttoptr (i64 4576952934 to ptr), align 2
  store i8 %t1081.i, ptr inttoptr (i64 4576952935 to ptr), align 1
  %ld1097.i = load i8, ptr inttoptr (i64 4576952596 to ptr), align 4
  %ld1101.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %71 = xor i8 %ld1101.i, %ld1097.i
  %72 = and i8 %71, 127
  %cmp1106.i = icmp eq i8 %72, 0
  %t1109.i = zext i1 %cmp1106.i to i8
  store i8 %t1109.i, ptr inttoptr (i64 4576952936 to ptr), align 8
  store i8 %t1109.i, ptr inttoptr (i64 4576952937 to ptr), align 1
  %ld1125.i = load i8, ptr inttoptr (i64 4576952936 to ptr), align 8
  %ld1129.i = load i8, ptr inttoptr (i64 4576952934 to ptr), align 2
  %73 = or i8 %ld1129.i, %ld1125.i
  %ld1137.i = load i8, ptr inttoptr (i64 4576952932 to ptr), align 4
  %op1134.i30073009 = or i8 %73, %ld1137.i
  %op1142.i3008 = and i8 %op1134.i30073009, 1
  store i8 %op1142.i3008, ptr inttoptr (i64 4576952938 to ptr), align 2
  store i8 %op1142.i3008, ptr inttoptr (i64 4576952939 to ptr), align 1
  %ld1161.i = load i8, ptr inttoptr (i64 4576952598 to ptr), align 2
  %ld1165.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %74 = xor i8 %ld1165.i, %ld1161.i
  %75 = and i8 %74, 127
  %cmp1170.i = icmp eq i8 %75, 0
  %t1173.i = zext i1 %cmp1170.i to i8
  store i8 %t1173.i, ptr inttoptr (i64 4576952940 to ptr), align 4
  store i8 %t1173.i, ptr inttoptr (i64 4576952941 to ptr), align 1
  %ld1189.i = load i8, ptr inttoptr (i64 4576952600 to ptr), align 8
  %ld1193.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %76 = xor i8 %ld1193.i, %ld1189.i
  %77 = and i8 %76, 127
  %cmp1198.i = icmp eq i8 %77, 0
  %t1201.i = zext i1 %cmp1198.i to i8
  store i8 %t1201.i, ptr inttoptr (i64 4576952942 to ptr), align 2
  store i8 %t1201.i, ptr inttoptr (i64 4576952943 to ptr), align 1
  %ld1217.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %ld1221.i = load i8, ptr inttoptr (i64 4576952606 to ptr), align 2
  %78 = xor i8 %ld1221.i, %ld1217.i
  %79 = and i8 %78, 127
  %cmp1226.i = icmp eq i8 %79, 0
  %t1229.i = zext i1 %cmp1226.i to i8
  store i8 %t1229.i, ptr inttoptr (i64 4576952944 to ptr), align 16
  store i8 %t1229.i, ptr inttoptr (i64 4576952945 to ptr), align 1
  %ld1245.i = load i8, ptr inttoptr (i64 4576952608 to ptr), align 32
  %ld1249.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %80 = xor i8 %ld1249.i, %ld1245.i
  %81 = and i8 %80, 127
  %cmp1254.i = icmp eq i8 %81, 0
  %t1257.i = zext i1 %cmp1254.i to i8
  store i8 %t1257.i, ptr inttoptr (i64 4576952946 to ptr), align 2
  store i8 %t1257.i, ptr inttoptr (i64 4576952947 to ptr), align 1
  %ld1273.i = load i8, ptr inttoptr (i64 4576952946 to ptr), align 2
  %ld1277.i = load i8, ptr inttoptr (i64 4576952944 to ptr), align 16
  %82 = or i8 %ld1277.i, %ld1273.i
  %op1282.i3010 = and i8 %82, 1
  store i8 %op1282.i3010, ptr inttoptr (i64 4576952948 to ptr), align 4
  store i8 %op1282.i3010, ptr inttoptr (i64 4576952949 to ptr), align 1
  %ld1301.i = load i8, ptr inttoptr (i64 4576952610 to ptr), align 2
  %ld1305.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %83 = xor i8 %ld1305.i, %ld1301.i
  %84 = and i8 %83, 127
  %cmp1310.i = icmp eq i8 %84, 0
  %t1313.i = zext i1 %cmp1310.i to i8
  store i8 %t1313.i, ptr inttoptr (i64 4576952950 to ptr), align 2
  store i8 %t1313.i, ptr inttoptr (i64 4576952951 to ptr), align 1
  %ld1329.i = load i8, ptr inttoptr (i64 4576952950 to ptr), align 2
  %85 = and i8 %ld1329.i, 1
  %cmp1335.i = icmp eq i8 %85, 0
  br i1 %cmp1335.i, label %t_end1340.i, label %t_else1339.i

t_else1339.i:                                     ; preds = %t_end849.i
  %ld1342.i = load i32, ptr inttoptr (i64 4576952922 to ptr), align 2
  br label %t_end1340.i

t_end1340.i:                                      ; preds = %t_end849.i, %t_else1339.i
  %cnd1346.i = phi i32 [ %ld1342.i, %t_else1339.i ], [ 0, %t_end849.i ]
  store i32 %cnd1346.i, ptr inttoptr (i64 4576952952 to ptr), align 8
  store i32 %cnd1346.i, ptr inttoptr (i64 4576952956 to ptr), align 4
  %ld1364.i = load i8, ptr inttoptr (i64 4576952948 to ptr), align 4
  %86 = and i8 %ld1364.i, 1
  %cmp1370.i = icmp eq i8 %86, 0
  %. = select i1 %cmp1370.i, ptr inttoptr (i64 4576952952 to ptr), ptr inttoptr (i64 4576952868 to ptr)
  %cnd1386.i.in = load i32, ptr %., align 4
  store i32 %cnd1386.i.in, ptr inttoptr (i64 4576952960 to ptr), align 128
  store i32 %cnd1386.i.in, ptr inttoptr (i64 4576952964 to ptr), align 4
  %ld1404.i = load i8, ptr inttoptr (i64 4576952942 to ptr), align 2
  %87 = and i8 %ld1404.i, 1
  %cmp1410.i = icmp eq i8 %87, 0
  %cnd1426.i.in.in = select i1 %cmp1410.i, ptr inttoptr (i64 4576952960 to ptr), ptr inttoptr (i64 4576952902 to ptr)
  %cnd1426.i.in = load i32, ptr %cnd1426.i.in.in, align 2
  store i32 %cnd1426.i.in, ptr inttoptr (i64 4576952968 to ptr), align 8
  store i32 %cnd1426.i.in, ptr inttoptr (i64 4576952972 to ptr), align 4
  %ld1444.i = load i8, ptr inttoptr (i64 4576952940 to ptr), align 4
  %88 = and i8 %ld1444.i, 1
  %cmp1450.i = icmp eq i8 %88, 0
  %cnd1466.i.in.in = select i1 %cmp1450.i, ptr inttoptr (i64 4576952968 to ptr), ptr inttoptr (i64 4576952894 to ptr)
  %cnd1466.i.in = load i32, ptr %cnd1466.i.in.in, align 2
  store i32 %cnd1466.i.in, ptr inttoptr (i64 4576952976 to ptr), align 16
  store i32 %cnd1466.i.in, ptr inttoptr (i64 4576952980 to ptr), align 4
  %ld1484.i = load i8, ptr inttoptr (i64 4576952938 to ptr), align 2
  %89 = and i8 %ld1484.i, 1
  %cmp1490.i = icmp eq i8 %89, 0
  %cnd1506.i.in.in = select i1 %cmp1490.i, ptr inttoptr (i64 4576952976 to ptr), ptr inttoptr (i64 4576952886 to ptr)
  %cnd1506.i.in = load i32, ptr %cnd1506.i.in.in, align 2
  store i32 %cnd1506.i.in, ptr inttoptr (i64 4576952984 to ptr), align 8
  store i32 %cnd1506.i.in, ptr inttoptr (i64 4576952988 to ptr), align 4
  %ld1524.i = load i32, ptr inttoptr (i64 4576952984 to ptr), align 8
  store i32 %ld1524.i, ptr inttoptr (i64 4576952992 to ptr), align 32
  store i32 %ld1524.i, ptr inttoptr (i64 4576952996 to ptr), align 4
  %ld1544.i = load i32, ptr inttoptr (i64 4576952984 to ptr), align 8
  store i32 %ld1544.i, ptr inttoptr (i64 4576953000 to ptr), align 8
  store i32 %ld1544.i, ptr inttoptr (i64 4576953004 to ptr), align 4
  %ld1564.i = load i32, ptr inttoptr (i64 4576953000 to ptr), align 8
  %ld1570.i = load i32, ptr inttoptr (i64 4576952776 to ptr), align 8
  %add.narrowed3011 = add i32 %ld1570.i, %ld1564.i
  %add.narrowed.overflow3012 = icmp ult i32 %add.narrowed3011, %ld1564.i
  store i32 %add.narrowed3011, ptr inttoptr (i64 4576953008 to ptr), align 16
  store i32 %add.narrowed3011, ptr inttoptr (i64 4576953012 to ptr), align 4
  %t1613.i = zext i1 %add.narrowed.overflow3012 to i8
  store i8 %t1613.i, ptr inttoptr (i64 4576954543 to ptr), align 1
  %ld1615.i = load i32, ptr inttoptr (i64 4576952984 to ptr), align 8
  store i32 %ld1615.i, ptr inttoptr (i64 4576953016 to ptr), align 8
  store i32 %ld1615.i, ptr inttoptr (i64 4576953020 to ptr), align 4
  %ld1635.i = load i32, ptr inttoptr (i64 4576953016 to ptr), align 8
  %ld1641.i = load i32, ptr inttoptr (i64 4576952784 to ptr), align 16
  %add.narrowed3013 = add i32 %ld1641.i, %ld1635.i
  %add.narrowed.overflow3014 = icmp ult i32 %add.narrowed3013, %ld1635.i
  store i32 %add.narrowed3013, ptr inttoptr (i64 4576953024 to ptr), align 64
  store i32 %add.narrowed3013, ptr inttoptr (i64 4576953028 to ptr), align 4
  %t1684.i = zext i1 %add.narrowed.overflow3014 to i8
  store i8 %t1684.i, ptr inttoptr (i64 4576954542 to ptr), align 2
  %ld1686.i = load i32, ptr inttoptr (i64 4576952984 to ptr), align 8
  store i32 %ld1686.i, ptr inttoptr (i64 4576953032 to ptr), align 8
  store i32 %ld1686.i, ptr inttoptr (i64 4576953036 to ptr), align 4
  %ld1706.i = load i32, ptr inttoptr (i64 4576952800 to ptr), align 32
  %ld1712.i = load i32, ptr inttoptr (i64 4576953032 to ptr), align 8
  %add.narrowed3015 = add i32 %ld1712.i, %ld1706.i
  %add.narrowed.overflow3016 = icmp ult i32 %add.narrowed3015, %ld1706.i
  store i32 %add.narrowed3015, ptr inttoptr (i64 4576953040 to ptr), align 16
  store i32 %add.narrowed3015, ptr inttoptr (i64 4576953044 to ptr), align 4
  %t1755.i = zext i1 %add.narrowed.overflow3016 to i8
  store i8 %t1755.i, ptr inttoptr (i64 4576954539 to ptr), align 1
  %ld1757.i = load i32, ptr inttoptr (i64 4576952984 to ptr), align 8
  store i32 %ld1757.i, ptr inttoptr (i64 4576953048 to ptr), align 8
  store i32 %ld1757.i, ptr inttoptr (i64 4576953052 to ptr), align 4
  %ld1777.i = load i32, ptr inttoptr (i64 4576953048 to ptr), align 8
  %90 = trunc i32 %ld1777.i to i8
  %t1784.i = and i8 %90, 31
  store i8 %t1784.i, ptr inttoptr (i64 4576953056 to ptr), align 32
  store i8 %t1784.i, ptr inttoptr (i64 4576953057 to ptr), align 1
  %ld1800.i = load i32, ptr inttoptr (i64 4576952830 to ptr), align 2
  %91 = lshr i32 %ld1800.i, 25
  %t1808.i = trunc nuw nsw i32 %91 to i8
  store i8 %t1808.i, ptr inttoptr (i64 4576953058 to ptr), align 2
  store i8 %t1808.i, ptr inttoptr (i64 4576953059 to ptr), align 1
  %ld1824.i = load i8, ptr inttoptr (i64 4576953058 to ptr), align 2
  %92 = and i8 %ld1824.i, 127
  store i8 %92, ptr inttoptr (i64 4576953060 to ptr), align 4
  store i8 %92, ptr inttoptr (i64 4576953061 to ptr), align 1
  %ld1844.i = load i8, ptr inttoptr (i64 4576952636 to ptr), align 4
  %ld1848.i = load i8, ptr inttoptr (i64 4576953060 to ptr), align 4
  %93 = xor i8 %ld1848.i, %ld1844.i
  %94 = and i8 %93, 127
  %cmp1853.i = icmp eq i8 %94, 0
  %t1856.i = zext i1 %cmp1853.i to i8
  store i8 %t1856.i, ptr inttoptr (i64 4576953062 to ptr), align 2
  store i8 %t1856.i, ptr inttoptr (i64 4576953063 to ptr), align 1
  %ld1872.i = load i8, ptr inttoptr (i64 4576953058 to ptr), align 2
  %95 = and i8 %ld1872.i, 127
  store i8 %95, ptr inttoptr (i64 4576953064 to ptr), align 8
  store i8 %95, ptr inttoptr (i64 4576953065 to ptr), align 1
  %ld1892.i = load i8, ptr inttoptr (i64 4576953064 to ptr), align 8
  %96 = and i8 %ld1892.i, 31
  %cmp1896.i = icmp eq i8 %96, 0
  %t1899.i = zext i1 %cmp1896.i to i8
  store i8 %t1899.i, ptr inttoptr (i64 4576953066 to ptr), align 2
  store i8 %t1899.i, ptr inttoptr (i64 4576953067 to ptr), align 1
  %ld1915.i = load i8, ptr inttoptr (i64 4576953064 to ptr), align 8
  %97 = lshr i8 %ld1915.i, 5
  %98 = and i8 %97, 1
  store i8 %98, ptr inttoptr (i64 4576953068 to ptr), align 4
  store i8 %98, ptr inttoptr (i64 4576953069 to ptr), align 1
  %ld1939.i = load i32, ptr inttoptr (i64 4576952830 to ptr), align 2
  %99 = lshr i32 %ld1939.i, 12
  %100 = trunc i32 %99 to i8
  %t1947.i = and i8 %100, 7
  store i8 %t1947.i, ptr inttoptr (i64 4576953070 to ptr), align 2
  store i8 %t1947.i, ptr inttoptr (i64 4576953071 to ptr), align 1
  %ld1963.i = load i8, ptr inttoptr (i64 4576953070 to ptr), align 2
  %101 = and i8 %ld1963.i, 7
  store i8 %101, ptr inttoptr (i64 4576953072 to ptr), align 16
  store i8 %101, ptr inttoptr (i64 4576953073 to ptr), align 1
  %ld1983.i = load i8, ptr inttoptr (i64 4576953072 to ptr), align 16
  %102 = and i8 %ld1983.i, 1
  store i8 %102, ptr inttoptr (i64 4576953074 to ptr), align 2
  store i8 %102, ptr inttoptr (i64 4576953075 to ptr), align 1
  %shr2012.i = lshr i8 %ld1983.i, 1
  %op2015.i = and i8 %shr2012.i, 1
  store i8 %op2015.i, ptr inttoptr (i64 4576953076 to ptr), align 4
  store i8 %op2015.i, ptr inttoptr (i64 4576953077 to ptr), align 1
  %103 = lshr i8 %ld1983.i, 2
  %104 = and i8 %103, 1
  store i8 %104, ptr inttoptr (i64 4576953078 to ptr), align 2
  store i8 %104, ptr inttoptr (i64 4576953079 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576954562 to ptr), align 2
  %ld2077.i = load i8, ptr inttoptr (i64 4576953076 to ptr), align 4
  %105 = and i8 %ld2077.i, 1
  %106 = xor i8 %105, 1
  store i8 %106, ptr inttoptr (i64 4576953080 to ptr), align 8
  store i8 %106, ptr inttoptr (i64 4576953081 to ptr), align 1
  %ld2100.i = load i8, ptr inttoptr (i64 4576953074 to ptr), align 2
  %ld2104.i = load i8, ptr inttoptr (i64 4576953080 to ptr), align 8
  %107 = and i8 %ld2100.i, 1
  %op2109.i3017 = and i8 %107, %ld2104.i
  store i8 %op2109.i3017, ptr inttoptr (i64 4576953082 to ptr), align 2
  store i8 %op2109.i3017, ptr inttoptr (i64 4576953083 to ptr), align 1
  %ld2128.i = load i8, ptr inttoptr (i64 4576953074 to ptr), align 2
  %ld2132.i = load i8, ptr inttoptr (i64 4576953076 to ptr), align 4
  %108 = xor i8 %ld2132.i, %ld2128.i
  %op2137.i3018 = and i8 %108, 1
  store i8 %op2137.i3018, ptr inttoptr (i64 4576953084 to ptr), align 4
  store i8 %op2137.i3018, ptr inttoptr (i64 4576953085 to ptr), align 1
  %ld2156.i = load i8, ptr inttoptr (i64 4576953074 to ptr), align 2
  %ld2160.i = load i8, ptr inttoptr (i64 4576953076 to ptr), align 4
  %109 = or i8 %ld2160.i, %ld2156.i
  %op2165.i3019 = and i8 %109, 1
  store i8 %op2165.i3019, ptr inttoptr (i64 4576953086 to ptr), align 2
  store i8 %op2165.i3019, ptr inttoptr (i64 4576953087 to ptr), align 1
  %ld2184.i = load i8, ptr inttoptr (i64 4576953074 to ptr), align 2
  %110 = and i8 %ld2184.i, 1
  %111 = xor i8 %110, 1
  store i8 %111, ptr inttoptr (i64 4576953088 to ptr), align 256
  store i8 %111, ptr inttoptr (i64 4576953089 to ptr), align 1
  %ld2207.i = load i8, ptr inttoptr (i64 4576953070 to ptr), align 2
  %112 = and i8 %ld2207.i, 7
  store i8 %112, ptr inttoptr (i64 4576953090 to ptr), align 2
  store i8 %112, ptr inttoptr (i64 4576953091 to ptr), align 1
  %ld2227.i = load i8, ptr inttoptr (i64 4576953090 to ptr), align 2
  %113 = and i8 %ld2227.i, 3
  store i8 %113, ptr inttoptr (i64 4576953092 to ptr), align 4
  store i8 %113, ptr inttoptr (i64 4576953093 to ptr), align 1
  %ld2250.i = load i8, ptr inttoptr (i64 4576953090 to ptr), align 2
  %114 = and i8 %ld2250.i, 1
  store i8 %114, ptr inttoptr (i64 4576953094 to ptr), align 2
  store i8 %114, ptr inttoptr (i64 4576953095 to ptr), align 1
  %shr2279.i = lshr i8 %ld2250.i, 1
  %op2282.i = and i8 %shr2279.i, 1
  store i8 %op2282.i, ptr inttoptr (i64 4576953096 to ptr), align 8
  store i8 %op2282.i, ptr inttoptr (i64 4576953097 to ptr), align 1
  %115 = lshr i8 %ld2250.i, 2
  %116 = and i8 %115, 1
  store i8 %116, ptr inttoptr (i64 4576953098 to ptr), align 2
  store i8 %116, ptr inttoptr (i64 4576953099 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576954561 to ptr), align 1
  %ld2344.i = load i8, ptr inttoptr (i64 4576953098 to ptr), align 2
  %117 = and i8 %ld2344.i, 1
  %118 = xor i8 %117, 1
  store i8 %118, ptr inttoptr (i64 4576953100 to ptr), align 4
  store i8 %118, ptr inttoptr (i64 4576953101 to ptr), align 1
  %ld2367.i = load i8, ptr inttoptr (i64 4576953070 to ptr), align 2
  %119 = and i8 %ld2367.i, 7
  store i8 %119, ptr inttoptr (i64 4576953102 to ptr), align 2
  store i8 %119, ptr inttoptr (i64 4576953103 to ptr), align 1
  %ld2387.i = load i8, ptr inttoptr (i64 4576953102 to ptr), align 2
  %120 = and i8 %ld2387.i, 1
  store i8 %120, ptr inttoptr (i64 4576953104 to ptr), align 16
  store i8 %120, ptr inttoptr (i64 4576953105 to ptr), align 1
  %shr2416.i = lshr i8 %ld2387.i, 1
  %op2419.i = and i8 %shr2416.i, 1
  store i8 %op2419.i, ptr inttoptr (i64 4576953106 to ptr), align 2
  store i8 %op2419.i, ptr inttoptr (i64 4576953107 to ptr), align 1
  %121 = lshr i8 %ld2387.i, 2
  %122 = and i8 %121, 1
  store i8 %122, ptr inttoptr (i64 4576953108 to ptr), align 4
  store i8 %122, ptr inttoptr (i64 4576953109 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576954538 to ptr), align 2
  %ld2481.i = load i8, ptr inttoptr (i64 4576953070 to ptr), align 2
  %123 = and i8 %ld2481.i, 7
  store i8 %123, ptr inttoptr (i64 4576953110 to ptr), align 2
  store i8 %123, ptr inttoptr (i64 4576953111 to ptr), align 1
  %ld2501.i = load i8, ptr inttoptr (i64 4576953110 to ptr), align 2
  %124 = and i8 %ld2501.i, 1
  store i8 %124, ptr inttoptr (i64 4576953112 to ptr), align 8
  store i8 %124, ptr inttoptr (i64 4576953113 to ptr), align 1
  %shr2530.i = lshr i8 %ld2501.i, 1
  %op2533.i = and i8 %shr2530.i, 1
  store i8 %op2533.i, ptr inttoptr (i64 4576953114 to ptr), align 2
  store i8 %op2533.i, ptr inttoptr (i64 4576953115 to ptr), align 1
  %125 = lshr i8 %ld2501.i, 2
  %126 = and i8 %125, 1
  store i8 %126, ptr inttoptr (i64 4576953116 to ptr), align 4
  store i8 %126, ptr inttoptr (i64 4576953117 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576954535 to ptr), align 1
  %ld2595.i = load i32, ptr inttoptr (i64 4576952830 to ptr), align 2
  %127 = trunc i32 %ld2595.i to i8
  %t2602.i = and i8 %127, 127
  store i8 %t2602.i, ptr inttoptr (i64 4576953118 to ptr), align 2
  store i8 %t2602.i, ptr inttoptr (i64 4576953119 to ptr), align 1
  %ld2618.i = load i8, ptr inttoptr (i64 4576953118 to ptr), align 2
  %128 = and i8 %ld2618.i, 127
  store i8 %128, ptr inttoptr (i64 4576953120 to ptr), align 32
  store i8 %128, ptr inttoptr (i64 4576953121 to ptr), align 1
  %ld2638.i = load i8, ptr inttoptr (i64 4576952638 to ptr), align 2
  %ld2642.i = load i8, ptr inttoptr (i64 4576953120 to ptr), align 32
  %129 = xor i8 %ld2642.i, %ld2638.i
  %130 = and i8 %129, 127
  %cmp2647.i = icmp eq i8 %130, 0
  %t2650.i = zext i1 %cmp2647.i to i8
  store i8 %t2650.i, ptr inttoptr (i64 4576953122 to ptr), align 2
  store i8 %t2650.i, ptr inttoptr (i64 4576953123 to ptr), align 1
  %ld2666.i = load i8, ptr inttoptr (i64 4576953122 to ptr), align 2
  %ld2670.i = load i8, ptr inttoptr (i64 4576953062 to ptr), align 2
  %131 = and i8 %ld2666.i, 1
  %op2675.i3020 = and i8 %131, %ld2670.i
  store i8 %op2675.i3020, ptr inttoptr (i64 4576953124 to ptr), align 4
  store i8 %op2675.i3020, ptr inttoptr (i64 4576953125 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953185 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953184 to ptr), align 32
  store i8 0, ptr inttoptr (i64 4576953190 to ptr), align 2
  %ld2704.i = load i8, ptr inttoptr (i64 4576953124 to ptr), align 4
  %132 = and i8 %ld2704.i, 1
  %cmp2707.i.not = icmp eq i8 %132, 0
  br i1 %cmp2707.i.not, label %ifend2792.i, label %ifend2751.i

ifend2751.i:                                      ; preds = %t_end1340.i
  store i8 1, ptr inttoptr (i64 4576953185 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953191 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953184 to ptr), align 32
  store i8 1, ptr inttoptr (i64 4576953190 to ptr), align 2
  br label %ifend2792.i

ifend2792.i:                                      ; preds = %t_end1340.i, %ifend2751.i
  %vid865.i.0 = phi i8 [ 1, %ifend2751.i ], [ 0, %t_end1340.i ]
  %component_id_id865.i.0 = phi i64 [ 281, %ifend2751.i ], [ 0, %t_end1340.i ]
  %component_top_id_id865.i.0 = phi i64 [ 627222406679762529, %ifend2751.i ], [ 0, %t_end1340.i ]
  %ld2794.i = load i8, ptr inttoptr (i64 4576953118 to ptr), align 2
  %133 = and i8 %ld2794.i, 127
  store i8 %133, ptr inttoptr (i64 4576953126 to ptr), align 2
  store i8 %133, ptr inttoptr (i64 4576953127 to ptr), align 1
  %ld2814.i = load i8, ptr inttoptr (i64 4576953126 to ptr), align 2
  %ld2818.i = load i8, ptr inttoptr (i64 4576952652 to ptr), align 4
  %134 = xor i8 %ld2818.i, %ld2814.i
  %135 = and i8 %134, 127
  %cmp2823.i = icmp eq i8 %135, 0
  %t2826.i = zext i1 %cmp2823.i to i8
  store i8 %t2826.i, ptr inttoptr (i64 4576953128 to ptr), align 8
  store i8 %t2826.i, ptr inttoptr (i64 4576953129 to ptr), align 1
  %ld2842.i = load i8, ptr inttoptr (i64 4576953128 to ptr), align 8
  %136 = and i8 %ld2842.i, 1
  %cmp2845.i.not = icmp eq i8 %136, 0
  br i1 %cmp2845.i.not, label %ifend2930.i, label %then2848.i

then2848.i:                                       ; preds = %ifend2792.i
  store i8 1, ptr inttoptr (i64 4576953185 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953195 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953184 to ptr), align 32
  store i8 1, ptr inttoptr (i64 4576953194 to ptr), align 2
  br label %ifend2930.i

ifend2930.i:                                      ; preds = %ifend2792.i, %then2848.i
  %vid865.i.1 = phi i8 [ 1, %then2848.i ], [ %vid865.i.0, %ifend2792.i ]
  %component_id_id865.i.1 = phi i64 [ 226, %then2848.i ], [ %component_id_id865.i.0, %ifend2792.i ]
  %component_top_id_id865.i.1 = phi i64 [ 4543289715153183163, %then2848.i ], [ %component_top_id_id865.i.0, %ifend2792.i ]
  %ld2932.i = load i8, ptr inttoptr (i64 4576952654 to ptr), align 2
  %ld2936.i = load i8, ptr inttoptr (i64 4576953126 to ptr), align 2
  %137 = xor i8 %ld2936.i, %ld2932.i
  %138 = and i8 %137, 127
  %cmp2941.i = icmp eq i8 %138, 0
  %t2944.i = zext i1 %cmp2941.i to i8
  store i8 %t2944.i, ptr inttoptr (i64 4576953130 to ptr), align 2
  store i8 %t2944.i, ptr inttoptr (i64 4576953131 to ptr), align 1
  %ld2960.i = load i8, ptr inttoptr (i64 4576953092 to ptr), align 4
  %139 = and i8 %ld2960.i, 3
  %ld2964.i = load i8, ptr inttoptr (i64 4576953130 to ptr), align 2
  %140 = shl i8 %ld2964.i, 2
  %141 = and i8 %140, 4
  %op2972.i3021 = or disjoint i8 %141, %139
  store i8 %op2972.i3021, ptr inttoptr (i64 4576953132 to ptr), align 4
  store i8 %op2972.i3021, ptr inttoptr (i64 4576953133 to ptr), align 1
  %ld2991.i = load i8, ptr inttoptr (i64 4576953130 to ptr), align 2
  %ld2995.i = load i8, ptr inttoptr (i64 4576953128 to ptr), align 8
  %142 = or i8 %ld2995.i, %ld2991.i
  %op3000.i3022 = and i8 %142, 1
  store i8 %op3000.i3022, ptr inttoptr (i64 4576953134 to ptr), align 2
  store i8 %op3000.i3022, ptr inttoptr (i64 4576953135 to ptr), align 1
  %ld3019.i = load i8, ptr inttoptr (i64 4576953134 to ptr), align 2
  %143 = and i8 %ld3019.i, 1
  %ld3023.i = load i8, ptr inttoptr (i64 4576953132 to ptr), align 4
  %144 = and i8 %ld3023.i, 7
  %shl3028.i = shl nuw i8 %143, %144
  store i8 %shl3028.i, ptr inttoptr (i64 4576953136 to ptr), align 16
  store i8 %shl3028.i, ptr inttoptr (i64 4576953137 to ptr), align 1
  %ld3047.i = load i8, ptr inttoptr (i64 4576953136 to ptr), align 16
  store i8 %ld3047.i, ptr inttoptr (i64 4576953138 to ptr), align 2
  store i8 %ld3047.i, ptr inttoptr (i64 4576953139 to ptr), align 1
  %ld3067.i = load i8, ptr inttoptr (i64 4576953118 to ptr), align 2
  %145 = and i8 %ld3067.i, 127
  store i8 %145, ptr inttoptr (i64 4576953140 to ptr), align 4
  store i8 %145, ptr inttoptr (i64 4576953141 to ptr), align 1
  %ld3087.i = load i8, ptr inttoptr (i64 4576953140 to ptr), align 4
  %ld3091.i = load i8, ptr inttoptr (i64 4576952664 to ptr), align 8
  %146 = xor i8 %ld3091.i, %ld3087.i
  %147 = and i8 %146, 127
  %cmp3096.i = icmp eq i8 %147, 0
  %t3099.i = zext i1 %cmp3096.i to i8
  store i8 %t3099.i, ptr inttoptr (i64 4576953142 to ptr), align 2
  store i8 %t3099.i, ptr inttoptr (i64 4576953143 to ptr), align 1
  %ld3115.i = load i8, ptr inttoptr (i64 4576953118 to ptr), align 2
  %148 = and i8 %ld3115.i, 127
  store i8 %148, ptr inttoptr (i64 4576953144 to ptr), align 8
  store i8 %148, ptr inttoptr (i64 4576953145 to ptr), align 1
  %ld3135.i = load i8, ptr inttoptr (i64 4576952730 to ptr), align 2
  %ld3139.i = load i8, ptr inttoptr (i64 4576953144 to ptr), align 8
  %149 = xor i8 %ld3139.i, %ld3135.i
  %150 = and i8 %149, 127
  %cmp3144.i = icmp eq i8 %150, 0
  %t3147.i = zext i1 %cmp3144.i to i8
  store i8 %t3147.i, ptr inttoptr (i64 4576953146 to ptr), align 2
  store i8 %t3147.i, ptr inttoptr (i64 4576953147 to ptr), align 1
  %ld3163.i = load i8, ptr inttoptr (i64 4576953144 to ptr), align 8
  %ld3167.i = load i8, ptr inttoptr (i64 4576952732 to ptr), align 4
  %151 = xor i8 %ld3167.i, %ld3163.i
  %152 = and i8 %151, 127
  %cmp3172.i = icmp eq i8 %152, 0
  %t3175.i = zext i1 %cmp3172.i to i8
  store i8 %t3175.i, ptr inttoptr (i64 4576953148 to ptr), align 4
  store i8 %t3175.i, ptr inttoptr (i64 4576953149 to ptr), align 1
  %ld3191.i = load i8, ptr inttoptr (i64 4576953146 to ptr), align 2
  %ld3195.i = load i8, ptr inttoptr (i64 4576953148 to ptr), align 4
  %153 = or i8 %ld3195.i, %ld3191.i
  %op3200.i3023 = and i8 %153, 1
  store i8 %op3200.i3023, ptr inttoptr (i64 4576953150 to ptr), align 2
  store i8 %op3200.i3023, ptr inttoptr (i64 4576953151 to ptr), align 1
  %ld3219.i = load i8, ptr inttoptr (i64 4576953150 to ptr), align 2
  %154 = and i8 %ld3219.i, 1
  %cmp3222.i.not = icmp eq i8 %154, 0
  br i1 %cmp3222.i.not, label %ifend3307.i, label %then3225.i

then3225.i:                                       ; preds = %ifend2930.i
  %cmp3236.i.not = icmp eq i64 %component_id_id865.i.1, 0
  %cmp3249.i.not = icmp eq i8 %vid865.i.1, 1
  %or.cond = or i1 %cmp3249.i.not, %cmp3236.i.not
  br i1 %or.cond, label %ifend3266.i, label %then3255.i

then3255.i:                                       ; preds = %then3225.i
  store i64 %component_id_id865.i.1, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 159, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id865.i.1, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 2315099362905850646, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 164, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 0, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 1, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend3266.i

ifend3266.i:                                      ; preds = %then3225.i, %then3255.i
  store i8 1, ptr inttoptr (i64 4576953185 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953187 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953184 to ptr), align 32
  store i8 1, ptr inttoptr (i64 4576953186 to ptr), align 2
  br label %ifend3307.i

ifend3307.i:                                      ; preds = %ifend2930.i, %ifend3266.i
  %vid865.i.2 = phi i8 [ 1, %ifend3266.i ], [ %vid865.i.1, %ifend2930.i ]
  %component_id_id865.i.2 = phi i64 [ 159, %ifend3266.i ], [ %component_id_id865.i.1, %ifend2930.i ]
  %component_top_id_id865.i.2 = phi i64 [ 2315099362905850646, %ifend3266.i ], [ %component_top_id_id865.i.1, %ifend2930.i ]
  %ld3309.i = load i8, ptr inttoptr (i64 4576953144 to ptr), align 8
  %155 = lshr i8 %ld3309.i, 5
  %156 = and i8 %155, 1
  store i8 %156, ptr inttoptr (i64 4576953152 to ptr), align 64
  store i8 %156, ptr inttoptr (i64 4576953153 to ptr), align 1
  %ld3333.i = load i8, ptr inttoptr (i64 4576953152 to ptr), align 64
  %157 = and i8 %ld3333.i, 1
  %cmp3339.i = icmp eq i8 %157, 0
  %.3138 = select i1 %cmp3339.i, ptr inttoptr (i64 4576953008 to ptr), ptr inttoptr (i64 4576953000 to ptr)
  %cnd3355.i.in = load i32, ptr %.3138, align 8
  store i32 %cnd3355.i.in, ptr inttoptr (i64 4576953154 to ptr), align 2
  store i32 %cnd3355.i.in, ptr inttoptr (i64 4576953158 to ptr), align 2
  store i32 0, ptr inttoptr (i64 4576954214 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576954213 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576954223 to ptr), align 1
  %ld3383.i = load i8, ptr inttoptr (i64 4576953150 to ptr), align 2
  %158 = and i8 %ld3383.i, 1
  %cmp3386.i.not = icmp eq i8 %158, 0
  br i1 %cmp3386.i.not, label %ifend3471.i, label %ifend3430.i

ifend3430.i:                                      ; preds = %ifend3307.i
  %ld3392.i = load i32, ptr inttoptr (i64 4576953154 to ptr), align 2
  store i32 %ld3392.i, ptr inttoptr (i64 4576954214 to ptr), align 2
  store i32 %ld3392.i, ptr inttoptr (i64 4576954224 to ptr), align 16
  store i8 1, ptr inttoptr (i64 4576954213 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954223 to ptr), align 1
  br label %ifend3471.i

ifend3471.i:                                      ; preds = %ifend3307.i, %ifend3430.i
  %vid1894.i.0 = phi i32 [ %ld3392.i, %ifend3430.i ], [ 0, %ifend3307.i ]
  %component_id_id1894.i.0 = phi i64 [ 158, %ifend3430.i ], [ 0, %ifend3307.i ]
  %component_top_id_id1894.i.0 = phi i64 [ 2315099362905850646, %ifend3430.i ], [ 0, %ifend3307.i ]
  %ld3473.i = load i8, ptr inttoptr (i64 4576953118 to ptr), align 2
  %159 = and i8 %ld3473.i, 127
  store i8 %159, ptr inttoptr (i64 4576953162 to ptr), align 2
  store i8 %159, ptr inttoptr (i64 4576953163 to ptr), align 1
  %ld3493.i = load i8, ptr inttoptr (i64 4576953162 to ptr), align 2
  %ld3497.i = load i8, ptr inttoptr (i64 4576952750 to ptr), align 2
  %160 = xor i8 %ld3497.i, %ld3493.i
  %161 = and i8 %160, 127
  %cmp3502.i = icmp eq i8 %161, 0
  %t3505.i = zext i1 %cmp3502.i to i8
  store i8 %t3505.i, ptr inttoptr (i64 4576953164 to ptr), align 4
  store i8 %t3505.i, ptr inttoptr (i64 4576953165 to ptr), align 1
  %ld3521.i = load i8, ptr inttoptr (i64 4576952752 to ptr), align 16
  %ld3525.i = load i8, ptr inttoptr (i64 4576953162 to ptr), align 2
  %162 = xor i8 %ld3525.i, %ld3521.i
  %163 = and i8 %162, 127
  %cmp3530.i = icmp eq i8 %163, 0
  %t3533.i = zext i1 %cmp3530.i to i8
  store i8 %t3533.i, ptr inttoptr (i64 4576953166 to ptr), align 2
  store i8 %t3533.i, ptr inttoptr (i64 4576953167 to ptr), align 1
  %ld3549.i = load i8, ptr inttoptr (i64 4576953166 to ptr), align 2
  %ld3553.i = load i8, ptr inttoptr (i64 4576953164 to ptr), align 4
  %164 = or i8 %ld3553.i, %ld3549.i
  %op3558.i3024 = and i8 %164, 1
  store i8 %op3558.i3024, ptr inttoptr (i64 4576953168 to ptr), align 16
  store i8 %op3558.i3024, ptr inttoptr (i64 4576953169 to ptr), align 1
  %ld3577.i = load i8, ptr inttoptr (i64 4576953168 to ptr), align 16
  %165 = and i8 %ld3577.i, 1
  %cmp3580.i.not = icmp eq i8 %165, 0
  br i1 %cmp3580.i.not, label %ifend3665.i, label %then3583.i

then3583.i:                                       ; preds = %ifend3471.i
  %cmp3594.i.not = icmp eq i64 %component_id_id865.i.2, 0
  %cmp3607.i.not = icmp eq i8 %vid865.i.2, 1
  %or.cond3139 = or i1 %cmp3607.i.not, %cmp3594.i.not
  br i1 %or.cond3139, label %ifend3624.i, label %then3613.i

then3613.i:                                       ; preds = %then3583.i
  store i64 %component_id_id865.i.2, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 138, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id865.i.2, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 3150318956804994448, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 164, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 0, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 1, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend3624.i

ifend3624.i:                                      ; preds = %then3583.i, %then3613.i
  store i8 1, ptr inttoptr (i64 4576953185 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953193 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953184 to ptr), align 32
  store i8 1, ptr inttoptr (i64 4576953192 to ptr), align 8
  br label %ifend3665.i

ifend3665.i:                                      ; preds = %ifend3471.i, %ifend3624.i
  %vid865.i.3 = phi i8 [ 1, %ifend3624.i ], [ %vid865.i.2, %ifend3471.i ]
  %component_id_id865.i.3 = phi i64 [ 138, %ifend3624.i ], [ %component_id_id865.i.2, %ifend3471.i ]
  %component_top_id_id865.i.3 = phi i64 [ 3150318956804994448, %ifend3624.i ], [ %component_top_id_id865.i.2, %ifend3471.i ]
  store i8 0, ptr inttoptr (i64 4576953934 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576953933 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953935 to ptr), align 1
  %ld3677.i = load i8, ptr inttoptr (i64 4576953168 to ptr), align 16
  %166 = and i8 %ld3677.i, 1
  %cmp3680.i.not = icmp eq i8 %166, 0
  br i1 %cmp3680.i.not, label %ifend3855.i, label %ifend3765.i

ifend3765.i:                                      ; preds = %ifend3665.i
  store i8 1, ptr inttoptr (i64 4576953934 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953936 to ptr), align 16
  store i8 1, ptr inttoptr (i64 4576953933 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953935 to ptr), align 1
  %ld3767.i.pre = load i8, ptr inttoptr (i64 4576953168 to ptr), align 16
  %.pre = and i8 %ld3767.i.pre, 1
  %167 = icmp eq i8 %.pre, 0
  br i1 %167, label %ifend3855.i, label %then3773.i

then3773.i:                                       ; preds = %ifend3765.i
  %ld3776.i = load i32, ptr inttoptr (i64 4576952792 to ptr), align 8
  %cmp3797.i.not = icmp eq i32 %vid1894.i.0, %ld3776.i
  %or.cond3140 = select i1 %cmp3386.i.not, i1 true, i1 %cmp3797.i.not
  br i1 %or.cond3140, label %ifend3814.i, label %then3803.i

then3803.i:                                       ; preds = %then3773.i
  %z3793.i = zext i32 %ld3776.i to i64
  %z3790.i = zext i32 %vid1894.i.0 to i64
  store i64 %component_id_id1894.i.0, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 135, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id1894.i.0, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 3150318956804994448, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 118, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %z3790.i, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z3793.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend3814.i

ifend3814.i:                                      ; preds = %then3773.i, %then3803.i
  %op3823.i3025 = or i32 %ld3776.i, %vid1894.i.0
  store i32 %ld3776.i, ptr inttoptr (i64 4576954214 to ptr), align 2
  store i32 %ld3776.i, ptr inttoptr (i64 4576954234 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576954213 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954233 to ptr), align 1
  br label %ifend3855.i

ifend3855.i:                                      ; preds = %ifend3665.i, %ifend3765.i, %ifend3814.i
  %component_top_id_id1614.i.03380 = phi i64 [ 3150318956804994448, %ifend3814.i ], [ 3150318956804994448, %ifend3765.i ], [ 0, %ifend3665.i ]
  %component_id_id1614.i.03379 = phi i64 [ 137, %ifend3814.i ], [ 137, %ifend3765.i ], [ 0, %ifend3665.i ]
  %vid1614.i.03378 = phi i64 [ 1, %ifend3814.i ], [ 1, %ifend3765.i ], [ 0, %ifend3665.i ]
  %vid1894.i.1 = phi i32 [ %op3823.i3025, %ifend3814.i ], [ %vid1894.i.0, %ifend3765.i ], [ %vid1894.i.0, %ifend3665.i ]
  %component_id_id1894.i.1 = phi i64 [ 135, %ifend3814.i ], [ %component_id_id1894.i.0, %ifend3765.i ], [ %component_id_id1894.i.0, %ifend3665.i ]
  %component_top_id_id1894.i.1 = phi i64 [ 3150318956804994448, %ifend3814.i ], [ %component_top_id_id1894.i.0, %ifend3765.i ], [ %component_top_id_id1894.i.0, %ifend3665.i ]
  %ld3857.i = load i8, ptr inttoptr (i64 4576953118 to ptr), align 2
  %168 = and i8 %ld3857.i, 127
  store i8 %168, ptr inttoptr (i64 4576953170 to ptr), align 2
  store i8 %168, ptr inttoptr (i64 4576953171 to ptr), align 1
  %ld3877.i = load i8, ptr inttoptr (i64 4576952754 to ptr), align 2
  %ld3881.i = load i8, ptr inttoptr (i64 4576953170 to ptr), align 2
  %169 = xor i8 %ld3881.i, %ld3877.i
  %170 = and i8 %169, 127
  %cmp3886.i = icmp eq i8 %170, 0
  %t3889.i = zext i1 %cmp3886.i to i8
  store i8 %t3889.i, ptr inttoptr (i64 4576953172 to ptr), align 4
  store i8 %t3889.i, ptr inttoptr (i64 4576953173 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4576953891 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953890 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576953900 to ptr), align 4
  %ld3915.i = load i8, ptr inttoptr (i64 4576953172 to ptr), align 4
  %171 = and i8 %ld3915.i, 1
  %cmp3918.i.not = icmp eq i8 %171, 0
  br i1 %cmp3918.i.not, label %ifend4003.i, label %ifend3962.i

ifend3962.i:                                      ; preds = %ifend3855.i
  %ld3924.i = load i32, ptr inttoptr (i64 4576953040 to ptr), align 16
  store i32 %ld3924.i, ptr inttoptr (i64 4576953891 to ptr), align 1
  store i32 %ld3924.i, ptr inttoptr (i64 4576953901 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953890 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953900 to ptr), align 4
  %172 = zext i32 %ld3924.i to i64
  br label %ifend4003.i

ifend4003.i:                                      ; preds = %ifend3855.i, %ifend3962.i
  %vid1571.i.0 = phi i64 [ %172, %ifend3962.i ], [ 0, %ifend3855.i ]
  %component_id_id1571.i.0 = phi i64 [ 118, %ifend3962.i ], [ 0, %ifend3855.i ]
  %component_top_id_id1571.i.0 = phi i64 [ 7929191248966111108, %ifend3962.i ], [ 0, %ifend3855.i ]
  %ld4005.i = load i8, ptr inttoptr (i64 4576953118 to ptr), align 2
  %173 = and i8 %ld4005.i, 127
  store i8 %173, ptr inttoptr (i64 4576953174 to ptr), align 2
  store i8 %173, ptr inttoptr (i64 4576953175 to ptr), align 1
  %ld4025.i = load i8, ptr inttoptr (i64 4576952756 to ptr), align 4
  %ld4029.i = load i8, ptr inttoptr (i64 4576953174 to ptr), align 2
  %174 = xor i8 %ld4029.i, %ld4025.i
  %175 = and i8 %174, 127
  %cmp4034.i = icmp eq i8 %175, 0
  %t4037.i = zext i1 %cmp4034.i to i8
  store i8 %t4037.i, ptr inttoptr (i64 4576953176 to ptr), align 8
  store i8 %t4037.i, ptr inttoptr (i64 4576953177 to ptr), align 1
  %ld4053.i = load i8, ptr inttoptr (i64 4576953176 to ptr), align 8
  %ld4057.i = load i8, ptr inttoptr (i64 4576953066 to ptr), align 2
  %176 = and i8 %ld4053.i, 1
  %op4062.i3026 = and i8 %176, %ld4057.i
  store i8 %op4062.i3026, ptr inttoptr (i64 4576953178 to ptr), align 2
  store i8 %op4062.i3026, ptr inttoptr (i64 4576953179 to ptr), align 1
  %ld4081.i = load i8, ptr inttoptr (i64 4576953174 to ptr), align 2
  %ld4085.i = load i8, ptr inttoptr (i64 4576952758 to ptr), align 2
  %177 = xor i8 %ld4085.i, %ld4081.i
  %178 = and i8 %177, 127
  %cmp4090.i = icmp eq i8 %178, 0
  %t4093.i = zext i1 %cmp4090.i to i8
  store i8 %t4093.i, ptr inttoptr (i64 4576953180 to ptr), align 4
  store i8 %t4093.i, ptr inttoptr (i64 4576953181 to ptr), align 1
  %ld4109.i = load i8, ptr inttoptr (i64 4576953178 to ptr), align 2
  %ld4113.i = load i8, ptr inttoptr (i64 4576953180 to ptr), align 4
  %179 = or i8 %ld4113.i, %ld4109.i
  %op4118.i3027 = and i8 %179, 1
  store i8 %op4118.i3027, ptr inttoptr (i64 4576953182 to ptr), align 2
  store i8 %op4118.i3027, ptr inttoptr (i64 4576953183 to ptr), align 1
  %ld4137.i = load i8, ptr inttoptr (i64 4576953182 to ptr), align 2
  %180 = and i8 %ld4137.i, 1
  %cmp4140.i.not = icmp eq i8 %180, 0
  br i1 %cmp4140.i.not, label %ifend4225.i, label %then4143.i

then4143.i:                                       ; preds = %ifend4003.i
  %cmp4154.i.not = icmp eq i64 %component_id_id865.i.3, 0
  %cmp4167.i.not = icmp eq i8 %vid865.i.3, 1
  %or.cond3141 = or i1 %cmp4167.i.not, %cmp4154.i.not
  br i1 %or.cond3141, label %ifend4184.i, label %then4173.i

then4173.i:                                       ; preds = %then4143.i
  store i64 %component_id_id865.i.3, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 100, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id865.i.3, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 2255166157509330082, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 164, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 0, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 1, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend4184.i

ifend4184.i:                                      ; preds = %then4143.i, %then4173.i
  store i8 1, ptr inttoptr (i64 4576953185 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953189 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953184 to ptr), align 32
  store i8 1, ptr inttoptr (i64 4576953188 to ptr), align 4
  br label %ifend4225.i

ifend4225.i:                                      ; preds = %ifend4003.i, %ifend4184.i
  %ld4227.i = load i32, ptr inttoptr (i64 4576952830 to ptr), align 2
  %181 = lshr i32 %ld4227.i, 7
  %182 = trunc i32 %181 to i8
  %t4235.i = and i8 %182, 31
  store i8 %t4235.i, ptr inttoptr (i64 4576953196 to ptr), align 4
  store i8 %t4235.i, ptr inttoptr (i64 4576953197 to ptr), align 1
  %ld4251.i = load i8, ptr inttoptr (i64 4576953196 to ptr), align 4
  %183 = shl i8 %ld4251.i, 2
  %184 = and i8 %183, 124
  store i8 %184, ptr inttoptr (i64 4576953198 to ptr), align 2
  store i8 %184, ptr inttoptr (i64 4576953199 to ptr), align 1
  %ld4274.i = load i8, ptr inttoptr (i64 4576953198 to ptr), align 2
  %185 = and i8 %ld4274.i, 127
  %cmp4278.i = icmp eq i8 %185, 0
  %t4281.i = zext i1 %cmp4278.i to i8
  store i8 %t4281.i, ptr inttoptr (i64 4576953200 to ptr), align 16
  store i8 %t4281.i, ptr inttoptr (i64 4576953201 to ptr), align 1
  %ld4297.i = load i8, ptr inttoptr (i64 4576953200 to ptr), align 16
  %186 = and i8 %ld4297.i, 1
  %187 = xor i8 %186, 1
  store i8 %187, ptr inttoptr (i64 4576953202 to ptr), align 2
  store i8 %187, ptr inttoptr (i64 4576953203 to ptr), align 1
  %ld4320.i = load i8, ptr inttoptr (i64 4576953185 to ptr), align 1
  %ld4324.i = load i8, ptr inttoptr (i64 4576953202 to ptr), align 2
  %188 = and i8 %ld4320.i, 1
  %op4329.i3028 = and i8 %188, %ld4324.i
  store i8 %op4329.i3028, ptr inttoptr (i64 4576953204 to ptr), align 4
  store i8 %op4329.i3028, ptr inttoptr (i64 4576953205 to ptr), align 1
  %ld4348.i = load i32, ptr inttoptr (i64 4576952830 to ptr), align 2
  %189 = lshr i32 %ld4348.i, 20
  %190 = trunc i32 %189 to i8
  %t4356.i = and i8 %190, 31
  store i8 %t4356.i, ptr inttoptr (i64 4576953206 to ptr), align 2
  store i8 %t4356.i, ptr inttoptr (i64 4576953207 to ptr), align 1
  %ld4372.i = load i8, ptr inttoptr (i64 4576953206 to ptr), align 2
  %191 = shl i8 %ld4372.i, 2
  %192 = and i8 %191, 124
  store i8 %192, ptr inttoptr (i64 4576953208 to ptr), align 8
  store i8 %192, ptr inttoptr (i64 4576953209 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4576953211 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953210 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576953215 to ptr), align 1
  %ld4411.i = load i8, ptr inttoptr (i64 4576952816 to ptr), align 16
  %193 = and i8 %ld4411.i, 1
  %cmp4414.i.not = icmp eq i8 %193, 0
  br i1 %cmp4414.i.not, label %ifend4499.i, label %ifend4458.i

ifend4458.i:                                      ; preds = %ifend4225.i
  %ld4420.i = load i32, ptr inttoptr (i64 4576954273 to ptr), align 1
  store i32 %ld4420.i, ptr inttoptr (i64 4576953211 to ptr), align 1
  store i32 %ld4420.i, ptr inttoptr (i64 4576953216 to ptr), align 128
  store i8 1, ptr inttoptr (i64 4576953210 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953215 to ptr), align 1
  br label %ifend4499.i

ifend4499.i:                                      ; preds = %ifend4225.i, %ifend4458.i
  %ld4501.i = load i32, ptr inttoptr (i64 4576953211 to ptr), align 1
  store i32 %ld4501.i, ptr inttoptr (i64 4576953220 to ptr), align 4
  store i32 %ld4501.i, ptr inttoptr (i64 4576953224 to ptr), align 8
  %ld4521.i = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %194 = lshr i32 %ld4521.i, 31
  %t4529.i = trunc nuw nsw i32 %194 to i8
  store i8 %t4529.i, ptr inttoptr (i64 4576953228 to ptr), align 4
  store i8 %t4529.i, ptr inttoptr (i64 4576953229 to ptr), align 1
  %ld4545.i = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %195 = lshr i32 %ld4545.i, 31
  %t4553.i = trunc nuw nsw i32 %195 to i8
  store i8 %t4553.i, ptr inttoptr (i64 4576953230 to ptr), align 2
  store i8 %t4553.i, ptr inttoptr (i64 4576953231 to ptr), align 1
  %ld4569.i = load i8, ptr inttoptr (i64 4576953230 to ptr), align 2
  %196 = and i8 %ld4569.i, 1
  %cmp4575.i = icmp eq i8 %196, 0
  br i1 %cmp4575.i, label %t_end4580.i, label %t_else4579.i

t_else4579.i:                                     ; preds = %ifend4499.i
  %ld4582.i = load i32, ptr inttoptr (i64 4576952612 to ptr), align 4
  br label %t_end4580.i

t_end4580.i:                                      ; preds = %ifend4499.i, %t_else4579.i
  %cnd4586.i = phi i32 [ %ld4582.i, %t_else4579.i ], [ 0, %ifend4499.i ]
  store i32 %cnd4586.i, ptr inttoptr (i64 4576953232 to ptr), align 16
  store i32 %cnd4586.i, ptr inttoptr (i64 4576953236 to ptr), align 4
  %ld4604.i = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %z4605.i = zext i32 %ld4604.i to i64
  %ld4608.i = load i32, ptr inttoptr (i64 4576953232 to ptr), align 16
  %z4609.i = zext i32 %ld4608.i to i64
  %shl4611.i = shl nuw i64 %z4609.i, 32
  %op4612.i = or disjoint i64 %shl4611.i, %z4605.i
  store i64 %op4612.i, ptr inttoptr (i64 4576953240 to ptr), align 8
  store i64 %op4612.i, ptr inttoptr (i64 4576953248 to ptr), align 32
  %ld4618.i = load i8, ptr inttoptr (i64 4576953082 to ptr), align 2
  %197 = and i8 %ld4618.i, 1
  %cmp4624.i = icmp eq i8 %197, 0
  br i1 %cmp4624.i, label %t_then4627.i, label %t_else4628.i

t_then4627.i:                                     ; preds = %t_end4580.i
  %ld4631.i = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %z4632.i = zext i32 %ld4631.i to i64
  br label %t_end4629.i

t_else4628.i:                                     ; preds = %t_end4580.i
  %ld4635.i = load i64, ptr inttoptr (i64 4576953240 to ptr), align 8
  br label %t_end4629.i

t_end4629.i:                                      ; preds = %t_else4628.i, %t_then4627.i
  %cnd4636.i = phi i64 [ %z4632.i, %t_then4627.i ], [ %ld4635.i, %t_else4628.i ]
  store i64 %cnd4636.i, ptr inttoptr (i64 4576953256 to ptr), align 8
  store i64 %cnd4636.i, ptr inttoptr (i64 4576953264 to ptr), align 16
  %ld4642.i = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %198 = sub i32 0, %ld4642.i
  store i32 %198, ptr inttoptr (i64 4576953272 to ptr), align 8
  store i32 %198, ptr inttoptr (i64 4576953276 to ptr), align 4
  %ld4663.i = load i8, ptr inttoptr (i64 4576953228 to ptr), align 4
  %199 = and i8 %ld4663.i, 1
  %cmp4669.i = icmp eq i8 %199, 0
  %.val = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %.val3184 = load i32, ptr inttoptr (i64 4576953272 to ptr), align 8
  %cnd4685.i.in = select i1 %cmp4669.i, i32 %.val, i32 %.val3184
  store i32 %cnd4685.i.in, ptr inttoptr (i64 4576953280 to ptr), align 64
  store i32 %cnd4685.i.in, ptr inttoptr (i64 4576953284 to ptr), align 4
  %ld4703.i = load i8, ptr inttoptr (i64 4576953074 to ptr), align 2
  %200 = and i8 %ld4703.i, 1
  %cmp4709.i = icmp eq i8 %200, 0
  %.val3185 = load i32, ptr inttoptr (i64 4576953280 to ptr), align 64
  %.val3186 = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %cnd4725.i.in = select i1 %cmp4709.i, i32 %.val3185, i32 %.val3186
  store i32 %cnd4725.i.in, ptr inttoptr (i64 4576953288 to ptr), align 8
  store i32 %cnd4725.i.in, ptr inttoptr (i64 4576953292 to ptr), align 4
  %ld4743.i = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %cmp4747.i = icmp eq i32 %ld4743.i, 0
  %t4750.i = zext i1 %cmp4747.i to i8
  store i8 %t4750.i, ptr inttoptr (i64 4576953296 to ptr), align 16
  store i8 %t4750.i, ptr inttoptr (i64 4576953297 to ptr), align 1
  %ld4766.i = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %201 = lshr i32 %ld4766.i, 31
  %t4774.i = trunc nuw nsw i32 %201 to i8
  store i8 %t4774.i, ptr inttoptr (i64 4576953298 to ptr), align 2
  store i8 %t4774.i, ptr inttoptr (i64 4576953299 to ptr), align 1
  %ld4790.i = load i32, ptr inttoptr (i64 4576953211 to ptr), align 1
  store i32 %ld4790.i, ptr inttoptr (i64 4576953300 to ptr), align 4
  store i32 %ld4790.i, ptr inttoptr (i64 4576953304 to ptr), align 8
  %ld4810.i = load i32, ptr inttoptr (i64 4576953300 to ptr), align 4
  %t4817.i = trunc i32 %ld4810.i to i8
  store i8 %t4817.i, ptr inttoptr (i64 4576953308 to ptr), align 4
  store i8 %t4817.i, ptr inttoptr (i64 4576953309 to ptr), align 1
  %ld4833.i = load i32, ptr inttoptr (i64 4576953300 to ptr), align 4
  %t4840.i = trunc i32 %ld4833.i to i16
  store i16 %t4840.i, ptr inttoptr (i64 4576953310 to ptr), align 2
  store i16 %t4840.i, ptr inttoptr (i64 4576953312 to ptr), align 32
  %ld4856.i = load i8, ptr inttoptr (i64 4576953094 to ptr), align 2
  %202 = and i8 %ld4856.i, 1
  %cmp4862.i = icmp eq i8 %202, 0
  br i1 %cmp4862.i, label %t_then4865.i, label %t_else4866.i

t_then4865.i:                                     ; preds = %t_end4629.i
  %ld4869.i = load i8, ptr inttoptr (i64 4576953308 to ptr), align 4
  %z4870.i = zext i8 %ld4869.i to i32
  br label %t_end4867.i

t_else4866.i:                                     ; preds = %t_end4629.i
  %ld4873.i = load i16, ptr inttoptr (i64 4576953310 to ptr), align 2
  %z4874.i = zext i16 %ld4873.i to i32
  br label %t_end4867.i

t_end4867.i:                                      ; preds = %t_else4866.i, %t_then4865.i
  %cnd4878.i = phi i32 [ %z4870.i, %t_then4865.i ], [ %z4874.i, %t_else4866.i ]
  store i32 %cnd4878.i, ptr inttoptr (i64 4576953314 to ptr), align 2
  store i32 %cnd4878.i, ptr inttoptr (i64 4576953318 to ptr), align 2
  %ld4896.i = load i8, ptr inttoptr (i64 4576953096 to ptr), align 8
  %203 = and i8 %ld4896.i, 1
  %cmp4902.i = icmp eq i8 %203, 0
  %.3143 = select i1 %cmp4902.i, ptr inttoptr (i64 4576953314 to ptr), ptr inttoptr (i64 4576953300 to ptr)
  %cnd4918.i.in = load i32, ptr %.3143, align 2
  store i32 %cnd4918.i.in, ptr inttoptr (i64 4576953322 to ptr), align 2
  store i32 %cnd4918.i.in, ptr inttoptr (i64 4576953326 to ptr), align 2
  %ld4936.i = load i32, ptr inttoptr (i64 4576953322 to ptr), align 2
  store i32 %ld4936.i, ptr inttoptr (i64 4576953330 to ptr), align 2
  store i32 %ld4936.i, ptr inttoptr (i64 4576953334 to ptr), align 2
  %ld4956.i = load i32, ptr inttoptr (i64 4576953330 to ptr), align 2
  store i32 %ld4956.i, ptr inttoptr (i64 4576953338 to ptr), align 2
  store i32 %ld4956.i, ptr inttoptr (i64 4576953342 to ptr), align 2
  %ld4976.i = load i32, ptr inttoptr (i64 4576953338 to ptr), align 2
  %204 = lshr i32 %ld4976.i, 31
  %t4984.i = trunc nuw nsw i32 %204 to i8
  store i8 %t4984.i, ptr inttoptr (i64 4576953346 to ptr), align 2
  store i8 %t4984.i, ptr inttoptr (i64 4576953347 to ptr), align 1
  %ld5000.i = load i8, ptr inttoptr (i64 4576953346 to ptr), align 2
  %205 = and i8 %ld5000.i, 1
  %t5014.i = xor i8 %205, 1
  store i8 %t5014.i, ptr inttoptr (i64 4576953348 to ptr), align 4
  store i8 %t5014.i, ptr inttoptr (i64 4576953349 to ptr), align 1
  store i8 %205, ptr inttoptr (i64 4576953350 to ptr), align 2
  store i8 %205, ptr inttoptr (i64 4576953351 to ptr), align 1
  %ld5036.i = load i32, ptr inttoptr (i64 4576953338 to ptr), align 2
  %206 = lshr i32 %ld5036.i, 29
  %207 = trunc nuw nsw i32 %206 to i8
  %t5044.i = and i8 %207, 3
  store i8 %t5044.i, ptr inttoptr (i64 4576953352 to ptr), align 8
  store i8 %t5044.i, ptr inttoptr (i64 4576953353 to ptr), align 1
  %ld5060.i = load i32, ptr inttoptr (i64 4576953338 to ptr), align 2
  %208 = and i32 %ld5060.i, 536870911
  store i32 %208, ptr inttoptr (i64 4576953354 to ptr), align 2
  store i32 %208, ptr inttoptr (i64 4576953358 to ptr), align 2
  %ld5083.i = load i32, ptr inttoptr (i64 4576953211 to ptr), align 1
  store i32 %ld5083.i, ptr inttoptr (i64 4576953362 to ptr), align 2
  store i32 %ld5083.i, ptr inttoptr (i64 4576953366 to ptr), align 2
  %ld5103.i = load i32, ptr inttoptr (i64 4576953211 to ptr), align 1
  store i32 %ld5103.i, ptr inttoptr (i64 4576953370 to ptr), align 2
  store i32 %ld5103.i, ptr inttoptr (i64 4576953374 to ptr), align 2
  %ld5123.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %209 = trunc i32 %ld5123.i to i8
  %t5130.i = and i8 %209, 31
  store i8 %t5130.i, ptr inttoptr (i64 4576953378 to ptr), align 2
  store i8 %t5130.i, ptr inttoptr (i64 4576953379 to ptr), align 1
  %ld5146.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %210 = trunc i32 %ld5146.i to i8
  %t5153.i = and i8 %210, 31
  store i8 %t5153.i, ptr inttoptr (i64 4576953380 to ptr), align 4
  store i8 %t5153.i, ptr inttoptr (i64 4576953381 to ptr), align 1
  %ld5169.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %211 = sub i32 0, %ld5169.i
  store i32 %211, ptr inttoptr (i64 4576953382 to ptr), align 2
  store i32 %211, ptr inttoptr (i64 4576953386 to ptr), align 2
  %ld5191.i = load i8, ptr inttoptr (i64 4576953068 to ptr), align 4
  %212 = and i8 %ld5191.i, 1
  %cmp5197.i = icmp eq i8 %212, 0
  %.val3187 = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %.val3188 = load i32, ptr inttoptr (i64 4576953382 to ptr), align 2
  %cnd5213.i.in = select i1 %cmp5197.i, i32 %.val3187, i32 %.val3188
  store i32 %cnd5213.i.in, ptr inttoptr (i64 4576953390 to ptr), align 2
  store i32 %cnd5213.i.in, ptr inttoptr (i64 4576953394 to ptr), align 2
  %ld5231.i = load i32, ptr inttoptr (i64 4576952830 to ptr), align 2
  %213 = lshr i32 %ld5231.i, 15
  %214 = trunc i32 %213 to i8
  %t5239.i = and i8 %214, 31
  store i8 %t5239.i, ptr inttoptr (i64 4576953398 to ptr), align 2
  store i8 %t5239.i, ptr inttoptr (i64 4576953399 to ptr), align 1
  %ld5255.i = load i8, ptr inttoptr (i64 4576953398 to ptr), align 2
  %215 = shl i8 %ld5255.i, 2
  %216 = and i8 %215, 124
  store i8 %216, ptr inttoptr (i64 4576953400 to ptr), align 8
  store i8 %216, ptr inttoptr (i64 4576953401 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4576953403 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953402 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576953407 to ptr), align 1
  %ld5294.i = load i8, ptr inttoptr (i64 4576952816 to ptr), align 16
  %217 = and i8 %ld5294.i, 1
  %cmp5297.i.not = icmp eq i8 %217, 0
  br i1 %cmp5297.i.not, label %ifend5382.i, label %ifend5341.i

ifend5341.i:                                      ; preds = %t_end4867.i
  %ld5303.i = load i32, ptr inttoptr (i64 4576954281 to ptr), align 1
  store i32 %ld5303.i, ptr inttoptr (i64 4576953403 to ptr), align 1
  store i32 %ld5303.i, ptr inttoptr (i64 4576953408 to ptr), align 64
  store i8 1, ptr inttoptr (i64 4576953402 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953407 to ptr), align 1
  br label %ifend5382.i

ifend5382.i:                                      ; preds = %t_end4867.i, %ifend5341.i
  %ld5384.i = load i32, ptr inttoptr (i64 4576953403 to ptr), align 1
  store i32 %ld5384.i, ptr inttoptr (i64 4576953418 to ptr), align 2
  store i32 %ld5384.i, ptr inttoptr (i64 4576953422 to ptr), align 2
  %ld5404.i = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %218 = lshr i32 %ld5404.i, 31
  %t5412.i = trunc nuw nsw i32 %218 to i8
  store i8 %t5412.i, ptr inttoptr (i64 4576953426 to ptr), align 2
  store i8 %t5412.i, ptr inttoptr (i64 4576953427 to ptr), align 1
  %ld5428.i = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %219 = lshr i32 %ld5428.i, 31
  %t5436.i = trunc nuw nsw i32 %219 to i8
  store i8 %t5436.i, ptr inttoptr (i64 4576953428 to ptr), align 4
  store i8 %t5436.i, ptr inttoptr (i64 4576953429 to ptr), align 1
  %ld5452.i = load i8, ptr inttoptr (i64 4576953428 to ptr), align 4
  %220 = and i8 %ld5452.i, 1
  %cmp5458.i = icmp eq i8 %220, 0
  br i1 %cmp5458.i, label %t_end5463.i, label %t_else5462.i

t_else5462.i:                                     ; preds = %ifend5382.i
  %ld5465.i = load i32, ptr inttoptr (i64 4576952628 to ptr), align 4
  br label %t_end5463.i

t_end5463.i:                                      ; preds = %ifend5382.i, %t_else5462.i
  %cnd5469.i = phi i32 [ %ld5465.i, %t_else5462.i ], [ 0, %ifend5382.i ]
  store i32 %cnd5469.i, ptr inttoptr (i64 4576953430 to ptr), align 2
  store i32 %cnd5469.i, ptr inttoptr (i64 4576953434 to ptr), align 2
  %ld5487.i = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %z5488.i = zext i32 %ld5487.i to i64
  %ld5491.i = load i32, ptr inttoptr (i64 4576953430 to ptr), align 2
  %z5492.i = zext i32 %ld5491.i to i64
  %shl5494.i = shl nuw i64 %z5492.i, 32
  %op5495.i = or disjoint i64 %shl5494.i, %z5488.i
  store i64 %op5495.i, ptr inttoptr (i64 4576953438 to ptr), align 2
  store i64 %op5495.i, ptr inttoptr (i64 4576953446 to ptr), align 2
  %ld5501.i = load i8, ptr inttoptr (i64 4576953084 to ptr), align 4
  %221 = and i8 %ld5501.i, 1
  %cmp5507.i = icmp eq i8 %221, 0
  br i1 %cmp5507.i, label %t_then5510.i, label %t_else5511.i

t_then5510.i:                                     ; preds = %t_end5463.i
  %ld5514.i = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %z5515.i = zext i32 %ld5514.i to i64
  br label %t_end5512.i

t_else5511.i:                                     ; preds = %t_end5463.i
  %ld5518.i = load i64, ptr inttoptr (i64 4576953438 to ptr), align 2
  br label %t_end5512.i

t_end5512.i:                                      ; preds = %t_else5511.i, %t_then5510.i
  %cnd5519.i = phi i64 [ %z5515.i, %t_then5510.i ], [ %ld5518.i, %t_else5511.i ]
  store i64 %cnd5519.i, ptr inttoptr (i64 4576953454 to ptr), align 2
  store i64 %cnd5519.i, ptr inttoptr (i64 4576953462 to ptr), align 2
  %ld5525.i = load i64, ptr inttoptr (i64 4576953454 to ptr), align 2
  %ld5527.i = load i64, ptr inttoptr (i64 4576953256 to ptr), align 8
  %op5528.i = mul i64 %ld5527.i, %ld5525.i
  store i64 %op5528.i, ptr inttoptr (i64 4576953470 to ptr), align 2
  store i64 %op5528.i, ptr inttoptr (i64 4576953478 to ptr), align 2
  %ld5534.i = load i64, ptr inttoptr (i64 4576953470 to ptr), align 2
  %t5537.i = trunc i64 %ld5534.i to i32
  store i32 %t5537.i, ptr inttoptr (i64 4576953486 to ptr), align 2
  store i32 %t5537.i, ptr inttoptr (i64 4576953490 to ptr), align 2
  %ld5553.i = load i64, ptr inttoptr (i64 4576953470 to ptr), align 2
  %shr5554.i = lshr i64 %ld5553.i, 32
  %t5559.i = trunc nuw i64 %shr5554.i to i32
  store i32 %t5559.i, ptr inttoptr (i64 4576953494 to ptr), align 2
  store i32 %t5559.i, ptr inttoptr (i64 4576953498 to ptr), align 2
  %ld5575.i = load i8, ptr inttoptr (i64 4576953086 to ptr), align 2
  %222 = and i8 %ld5575.i, 1
  %cmp5581.i = icmp eq i8 %222, 0
  %.val3189 = load i32, ptr inttoptr (i64 4576953486 to ptr), align 2
  %.val3190 = load i32, ptr inttoptr (i64 4576953494 to ptr), align 2
  %cnd5597.i.in = select i1 %cmp5581.i, i32 %.val3189, i32 %.val3190
  store i32 %cnd5597.i.in, ptr inttoptr (i64 4576953502 to ptr), align 2
  store i32 %cnd5597.i.in, ptr inttoptr (i64 4576953506 to ptr), align 2
  %ld5615.i = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %223 = sub i32 0, %ld5615.i
  store i32 %223, ptr inttoptr (i64 4576953510 to ptr), align 2
  store i32 %223, ptr inttoptr (i64 4576953514 to ptr), align 2
  %ld5637.i = load i8, ptr inttoptr (i64 4576953426 to ptr), align 2
  %224 = and i8 %ld5637.i, 1
  %cmp5643.i = icmp eq i8 %224, 0
  %.val3191 = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %.val3192 = load i32, ptr inttoptr (i64 4576953510 to ptr), align 2
  %cnd5659.i.in = select i1 %cmp5643.i, i32 %.val3191, i32 %.val3192
  store i32 %cnd5659.i.in, ptr inttoptr (i64 4576953518 to ptr), align 2
  store i32 %cnd5659.i.in, ptr inttoptr (i64 4576953522 to ptr), align 2
  %ld5677.i = load i8, ptr inttoptr (i64 4576953074 to ptr), align 2
  %225 = and i8 %ld5677.i, 1
  %cmp5683.i = icmp eq i8 %225, 0
  %.val3193 = load i32, ptr inttoptr (i64 4576953518 to ptr), align 2
  %.val3194 = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %cnd5699.i.in = select i1 %cmp5683.i, i32 %.val3193, i32 %.val3194
  store i32 %cnd5699.i.in, ptr inttoptr (i64 4576953526 to ptr), align 2
  store i32 %cnd5699.i.in, ptr inttoptr (i64 4576953530 to ptr), align 2
  %ld5717.i = load i32, ptr inttoptr (i64 4576953526 to ptr), align 2
  %ld5723.i = load i32, ptr inttoptr (i64 4576953288 to ptr), align 8
  %bz.i = icmp eq i32 %ld5723.i, 0
  %narrow = tail call i32 @llvm.umax.i32(i32 %ld5723.i, i32 1)
  %226 = udiv i32 %ld5717.i, %narrow
  %narrow3029 = select i1 %bz.i, i32 0, i32 %226
  store i32 %narrow3029, ptr inttoptr (i64 4576953534 to ptr), align 2
  store i32 %narrow3029, ptr inttoptr (i64 4576953538 to ptr), align 2
  %ld5758.i = load i32, ptr inttoptr (i64 4576953534 to ptr), align 2
  %227 = sub i32 0, %ld5758.i
  store i32 %227, ptr inttoptr (i64 4576953542 to ptr), align 2
  store i32 %227, ptr inttoptr (i64 4576953546 to ptr), align 2
  %ld5780.i = load i32, ptr inttoptr (i64 4576953526 to ptr), align 2
  %ld5786.i = load i32, ptr inttoptr (i64 4576953288 to ptr), align 8
  %bz5799.i = icmp eq i32 %ld5786.i, 0
  %narrow3030 = tail call i32 @llvm.umax.i32(i32 %ld5786.i, i32 1)
  %228 = urem i32 %ld5780.i, %narrow3030
  %rz.i.v = select i1 %bz5799.i, i32 %ld5780.i, i32 %228
  store i32 %rz.i.v, ptr inttoptr (i64 4576953550 to ptr), align 2
  store i32 %rz.i.v, ptr inttoptr (i64 4576953554 to ptr), align 2
  %ld5823.i = load i32, ptr inttoptr (i64 4576953550 to ptr), align 2
  %229 = sub i32 0, %ld5823.i
  store i32 %229, ptr inttoptr (i64 4576953558 to ptr), align 2
  store i32 %229, ptr inttoptr (i64 4576953562 to ptr), align 2
  %ld5845.i = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %230 = lshr i32 %ld5845.i, 31
  %t5853.i = trunc nuw nsw i32 %230 to i8
  store i8 %t5853.i, ptr inttoptr (i64 4576953566 to ptr), align 2
  store i8 %t5853.i, ptr inttoptr (i64 4576953567 to ptr), align 1
  %ld5869.i = load i8, ptr inttoptr (i64 4576953566 to ptr), align 2
  %ld5873.i = load i8, ptr inttoptr (i64 4576953088 to ptr), align 256
  %231 = and i8 %ld5869.i, 1
  %op5878.i3031 = and i8 %231, %ld5873.i
  store i8 %op5878.i3031, ptr inttoptr (i64 4576953568 to ptr), align 32
  store i8 %op5878.i3031, ptr inttoptr (i64 4576953569 to ptr), align 1
  %ld5897.i = load i8, ptr inttoptr (i64 4576953568 to ptr), align 32
  %232 = and i8 %ld5897.i, 1
  %cmp5903.i = icmp eq i8 %232, 0
  %.val3195 = load i32, ptr inttoptr (i64 4576953550 to ptr), align 2
  %.val3196 = load i32, ptr inttoptr (i64 4576953558 to ptr), align 2
  %cnd5919.i.in = select i1 %cmp5903.i, i32 %.val3195, i32 %.val3196
  store i32 %cnd5919.i.in, ptr inttoptr (i64 4576953570 to ptr), align 2
  store i32 %cnd5919.i.in, ptr inttoptr (i64 4576953574 to ptr), align 2
  %ld5937.i = load i8, ptr inttoptr (i64 4576953298 to ptr), align 2
  %ld5941.i = load i8, ptr inttoptr (i64 4576953566 to ptr), align 2
  %233 = xor i8 %ld5941.i, %ld5937.i
  %op5946.i3032 = and i8 %233, 1
  store i8 %op5946.i3032, ptr inttoptr (i64 4576953578 to ptr), align 2
  store i8 %op5946.i3032, ptr inttoptr (i64 4576953579 to ptr), align 1
  %ld5965.i = load i8, ptr inttoptr (i64 4576953088 to ptr), align 256
  %ld5969.i = load i8, ptr inttoptr (i64 4576953578 to ptr), align 2
  %234 = and i8 %ld5965.i, 1
  %op5974.i3033 = and i8 %234, %ld5969.i
  store i8 %op5974.i3033, ptr inttoptr (i64 4576953580 to ptr), align 4
  store i8 %op5974.i3033, ptr inttoptr (i64 4576953581 to ptr), align 1
  %ld5993.i = load i8, ptr inttoptr (i64 4576953580 to ptr), align 4
  %235 = and i8 %ld5993.i, 1
  %cmp5999.i = icmp eq i8 %235, 0
  %.val3197 = load i32, ptr inttoptr (i64 4576953534 to ptr), align 2
  %.val3198 = load i32, ptr inttoptr (i64 4576953542 to ptr), align 2
  %cnd6015.i.in = select i1 %cmp5999.i, i32 %.val3197, i32 %.val3198
  store i32 %cnd6015.i.in, ptr inttoptr (i64 4576953582 to ptr), align 2
  store i32 %cnd6015.i.in, ptr inttoptr (i64 4576953586 to ptr), align 2
  %ld6033.i = load i8, ptr inttoptr (i64 4576953296 to ptr), align 16
  %236 = and i8 %ld6033.i, 1
  %cmp6039.i = icmp eq i8 %236, 0
  %cnd6055.i.in.in = select i1 %cmp6039.i, ptr inttoptr (i64 4576953582 to ptr), ptr inttoptr (i64 4576952620 to ptr)
  %cnd6055.i.in = load i32, ptr %cnd6055.i.in.in, align 2
  store i32 %cnd6055.i.in, ptr inttoptr (i64 4576953590 to ptr), align 2
  store i32 %cnd6055.i.in, ptr inttoptr (i64 4576953594 to ptr), align 2
  %ld6073.i = load i8, ptr inttoptr (i64 4576953076 to ptr), align 4
  %237 = and i8 %ld6073.i, 1
  %cmp6079.i = icmp eq i8 %237, 0
  %.val3199 = load i32, ptr inttoptr (i64 4576953590 to ptr), align 2
  %.val3200 = load i32, ptr inttoptr (i64 4576953570 to ptr), align 2
  %cnd6095.i.in = select i1 %cmp6079.i, i32 %.val3199, i32 %.val3200
  store i32 %cnd6095.i.in, ptr inttoptr (i64 4576953598 to ptr), align 2
  store i32 %cnd6095.i.in, ptr inttoptr (i64 4576953602 to ptr), align 2
  %ld6113.i = load i8, ptr inttoptr (i64 4576953078 to ptr), align 2
  %238 = and i8 %ld6113.i, 1
  %cmp6119.i = icmp eq i8 %238, 0
  %.val3201 = load i32, ptr inttoptr (i64 4576953502 to ptr), align 2
  %.val3202 = load i32, ptr inttoptr (i64 4576953598 to ptr), align 2
  %cnd6135.i.in = select i1 %cmp6119.i, i32 %.val3201, i32 %.val3202
  store i32 %cnd6135.i.in, ptr inttoptr (i64 4576953606 to ptr), align 2
  store i32 %cnd6135.i.in, ptr inttoptr (i64 4576953610 to ptr), align 2
  %ld6153.i = load i8, ptr inttoptr (i64 4576953124 to ptr), align 4
  %239 = and i8 %ld6153.i, 1
  %cmp6156.i.not = icmp eq i8 %239, 0
  br i1 %cmp6156.i.not, label %ifend6241.i, label %then6159.i

then6159.i:                                       ; preds = %t_end5512.i
  %ld6162.i = load i32, ptr inttoptr (i64 4576953606 to ptr), align 2
  %cmp6170.i.not = icmp eq i64 %component_id_id1894.i.1, 0
  %cmp6183.i.not = icmp eq i32 %vid1894.i.1, %ld6162.i
  %or.cond3145 = select i1 %cmp6170.i.not, i1 true, i1 %cmp6183.i.not
  br i1 %or.cond3145, label %ifend6200.i, label %then6189.i

then6189.i:                                       ; preds = %then6159.i
  %z6179.i = zext i32 %ld6162.i to i64
  %z6176.i = zext i32 %vid1894.i.1 to i64
  store i64 %component_id_id1894.i.1, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 280, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id1894.i.1, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 627222406679762529, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 118, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %z6176.i, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z6179.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend6200.i

ifend6200.i:                                      ; preds = %then6159.i, %then6189.i
  %op6209.i3034 = or i32 %ld6162.i, %vid1894.i.1
  store i32 %ld6162.i, ptr inttoptr (i64 4576954214 to ptr), align 2
  store i32 %ld6162.i, ptr inttoptr (i64 4576954229 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954213 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954228 to ptr), align 4
  br label %ifend6241.i

ifend6241.i:                                      ; preds = %t_end5512.i, %ifend6200.i
  %vid1894.i.2 = phi i32 [ %op6209.i3034, %ifend6200.i ], [ %vid1894.i.1, %t_end5512.i ]
  %component_id_id1894.i.2 = phi i64 [ 280, %ifend6200.i ], [ %component_id_id1894.i.1, %t_end5512.i ]
  %component_top_id_id1894.i.2 = phi i64 [ 627222406679762529, %ifend6200.i ], [ %component_top_id_id1894.i.1, %t_end5512.i ]
  %ld6243.i = load i32, ptr inttoptr (i64 4576953403 to ptr), align 1
  store i32 %ld6243.i, ptr inttoptr (i64 4576953614 to ptr), align 2
  store i32 %ld6243.i, ptr inttoptr (i64 4576953618 to ptr), align 2
  %ld6263.i = load i32, ptr inttoptr (i64 4576953614 to ptr), align 2
  %ld6269.i = load i32, ptr inttoptr (i64 4576952992 to ptr), align 32
  %add.narrowed3035 = add i32 %ld6269.i, %ld6263.i
  %add.narrowed.overflow3036 = icmp ult i32 %add.narrowed3035, %ld6263.i
  store i32 %add.narrowed3035, ptr inttoptr (i64 4576953622 to ptr), align 2
  store i32 %add.narrowed3035, ptr inttoptr (i64 4576953626 to ptr), align 2
  %t6312.i = zext i1 %add.narrowed.overflow3036 to i8
  store i8 %t6312.i, ptr inttoptr (i64 4576954560 to ptr), align 64
  store i32 0, ptr inttoptr (i64 4576953631 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953630 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576953635 to ptr), align 1
  %ld6324.i = load i8, ptr inttoptr (i64 4576953134 to ptr), align 2
  %240 = and i8 %ld6324.i, 1
  %cmp6327.i.not = icmp eq i8 %240, 0
  br i1 %cmp6327.i.not, label %ifend6412.i, label %ifend6371.i

ifend6371.i:                                      ; preds = %ifend6241.i
  %ld6333.i = load i32, ptr inttoptr (i64 4576953622 to ptr), align 2
  store i32 %ld6333.i, ptr inttoptr (i64 4576953631 to ptr), align 1
  store i32 %ld6333.i, ptr inttoptr (i64 4576953636 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4576953630 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953635 to ptr), align 1
  br label %ifend6412.i

ifend6412.i:                                      ; preds = %ifend6241.i, %ifend6371.i
  %ld6414.i = load i32, ptr inttoptr (i64 4576953631 to ptr), align 1
  store i32 %ld6414.i, ptr inttoptr (i64 4576953640 to ptr), align 8
  store i32 %ld6414.i, ptr inttoptr (i64 4576953644 to ptr), align 4
  %ld6434.i = load i32, ptr inttoptr (i64 4576953640 to ptr), align 8
  %ld6438.i = load i32, ptr inttoptr (i64 4576952656 to ptr), align 16
  %cmp6441.i = icmp ult i32 %ld6434.i, %ld6438.i
  %t6444.i = zext i1 %cmp6441.i to i8
  store i8 %t6444.i, ptr inttoptr (i64 4576953648 to ptr), align 16
  store i8 %t6444.i, ptr inttoptr (i64 4576953649 to ptr), align 1
  %ld6460.i = load i8, ptr inttoptr (i64 4576953648 to ptr), align 16
  %241 = and i8 %ld6460.i, 1
  %242 = xor i8 %241, 1
  store i8 %242, ptr inttoptr (i64 4576953650 to ptr), align 2
  store i8 %242, ptr inttoptr (i64 4576953651 to ptr), align 1
  %ld6483.i = load i32, ptr inttoptr (i64 4576952666 to ptr), align 2
  %ld6487.i = load i32, ptr inttoptr (i64 4576953640 to ptr), align 8
  %cmp6492.i = icmp eq i32 %ld6483.i, %ld6487.i
  %t6495.i = zext i1 %cmp6492.i to i8
  store i8 %t6495.i, ptr inttoptr (i64 4576953652 to ptr), align 4
  store i8 %t6495.i, ptr inttoptr (i64 4576953653 to ptr), align 1
  %ld6511.i = load i32, ptr inttoptr (i64 4576952674 to ptr), align 2
  %ld6515.i = load i32, ptr inttoptr (i64 4576953640 to ptr), align 8
  %cmp6520.i = icmp eq i32 %ld6511.i, %ld6515.i
  %t6523.i = zext i1 %cmp6520.i to i8
  store i8 %t6523.i, ptr inttoptr (i64 4576953654 to ptr), align 2
  store i8 %t6523.i, ptr inttoptr (i64 4576953655 to ptr), align 1
  %ld6539.i = load i8, ptr inttoptr (i64 4576953654 to ptr), align 2
  %243 = and i8 %ld6539.i, 1
  store i8 %243, ptr inttoptr (i64 4576953656 to ptr), align 8
  store i8 %243, ptr inttoptr (i64 4576953657 to ptr), align 1
  %ld6559.i = load i8, ptr inttoptr (i64 4576953350 to ptr), align 2
  %ld6563.i = load i8, ptr inttoptr (i64 4576953656 to ptr), align 8
  %244 = and i8 %ld6559.i, 1
  %op6568.i3037 = and i8 %244, %ld6563.i
  store i8 %op6568.i3037, ptr inttoptr (i64 4576953658 to ptr), align 2
  store i8 %op6568.i3037, ptr inttoptr (i64 4576953659 to ptr), align 1
  %ld6587.i = load i8, ptr inttoptr (i64 4576953348 to ptr), align 4
  %ld6591.i = load i8, ptr inttoptr (i64 4576953656 to ptr), align 8
  %245 = and i8 %ld6587.i, 1
  %op6596.i3038 = and i8 %245, %ld6591.i
  store i8 %op6596.i3038, ptr inttoptr (i64 4576953660 to ptr), align 4
  store i8 %op6596.i3038, ptr inttoptr (i64 4576953661 to ptr), align 1
  %ld6615.i = load i32, ptr inttoptr (i64 4576953640 to ptr), align 8
  %246 = trunc i32 %ld6615.i to i8
  %247 = lshr i8 %246, 3
  %t6623.i = and i8 %247, 1
  store i8 %t6623.i, ptr inttoptr (i64 4576953662 to ptr), align 2
  store i8 %t6623.i, ptr inttoptr (i64 4576953663 to ptr), align 1
  %ld6639.i = load i32, ptr inttoptr (i64 4576952682 to ptr), align 2
  %ld6643.i = load i32, ptr inttoptr (i64 4576953640 to ptr), align 8
  %cmp6648.i = icmp eq i32 %ld6639.i, %ld6643.i
  %t6651.i = zext i1 %cmp6648.i to i8
  store i8 %t6651.i, ptr inttoptr (i64 4576953664 to ptr), align 64
  store i8 %t6651.i, ptr inttoptr (i64 4576953665 to ptr), align 1
  %ld6667.i = load i64, ptr inttoptr (i64 4576954517 to ptr), align 1
  %shr6668.i = lshr i64 %ld6667.i, 40
  %248 = trunc i64 %shr6668.i to i8
  %t6673.i = and i8 %248, 1
  store i8 %t6673.i, ptr inttoptr (i64 4576954525 to ptr), align 1
  %ld6675.i = load i64, ptr inttoptr (i64 4576954517 to ptr), align 1
  %shr6676.i = lshr i64 %ld6675.i, 32
  %t6681.i = trunc i64 %shr6676.i to i8
  store i8 %t6681.i, ptr inttoptr (i64 4576953666 to ptr), align 2
  store i8 %t6681.i, ptr inttoptr (i64 4576953667 to ptr), align 1
  %ld6688.i = load i64, ptr inttoptr (i64 4576954517 to ptr), align 1
  %t6693.i = trunc i64 %ld6688.i to i24
  store i24 %t6693.i, ptr inttoptr (i64 4576953668 to ptr), align 4
  store i24 %t6693.i, ptr inttoptr (i64 4576953672 to ptr), align 8
  %ld6700.i = load i24, ptr inttoptr (i64 4576953668 to ptr), align 4
  %z6701.i = zext i24 %ld6700.i to i32
  %ld6704.i = load i8, ptr inttoptr (i64 4576953666 to ptr), align 2
  %z6705.i = zext i8 %ld6704.i to i32
  %shl6708.i = shl nuw i32 %z6705.i, 24
  %op6712.i = or disjoint i32 %shl6708.i, %z6701.i
  store i32 %op6712.i, ptr inttoptr (i64 4576953676 to ptr), align 4
  store i32 %op6712.i, ptr inttoptr (i64 4576953680 to ptr), align 16
  %ld6731.i = load i32, ptr inttoptr (i64 4576953676 to ptr), align 4
  store i32 %ld6731.i, ptr inttoptr (i64 4576953684 to ptr), align 4
  store i32 %ld6731.i, ptr inttoptr (i64 4576953688 to ptr), align 8
  %ld6751.i = load i32, ptr inttoptr (i64 4576953640 to ptr), align 8
  %249 = trunc i32 %ld6751.i to i8
  %250 = lshr i8 %249, 2
  %t6759.i = and i8 %250, 1
  store i8 %t6759.i, ptr inttoptr (i64 4576953692 to ptr), align 4
  store i8 %t6759.i, ptr inttoptr (i64 4576953693 to ptr), align 1
  %ld6775.i = load i8, ptr inttoptr (i64 4576953692 to ptr), align 4
  %251 = and i8 %ld6775.i, 1
  %cmp6781.i = icmp eq i8 %251, 0
  %.3146 = select i1 %cmp6781.i, ptr inttoptr (i64 4576952714 to ptr), ptr inttoptr (i64 4576952722 to ptr)
  %cnd6797.i.in = load i32, ptr %.3146, align 2
  store i32 %cnd6797.i.in, ptr inttoptr (i64 4576953694 to ptr), align 2
  store i32 %cnd6797.i.in, ptr inttoptr (i64 4576953698 to ptr), align 2
  %ld6815.i = load i8, ptr inttoptr (i64 4576953662 to ptr), align 2
  %252 = and i8 %ld6815.i, 1
  %cmp6821.i = icmp eq i8 %252, 0
  %.val3203 = load i32, ptr inttoptr (i64 4576953694 to ptr), align 2
  %.val3204 = load i32, ptr inttoptr (i64 4576953684 to ptr), align 4
  %cnd6837.i.in = select i1 %cmp6821.i, i32 %.val3203, i32 %.val3204
  store i32 %cnd6837.i.in, ptr inttoptr (i64 4576953702 to ptr), align 2
  store i32 %cnd6837.i.in, ptr inttoptr (i64 4576953706 to ptr), align 2
  %ld6855.i = load i32, ptr inttoptr (i64 4576953640 to ptr), align 8
  %ld6859.i = load i32, ptr inttoptr (i64 4576952690 to ptr), align 2
  %cmp6862.i = icmp ult i32 %ld6855.i, %ld6859.i
  %t6865.i = zext i1 %cmp6862.i to i8
  store i8 %t6865.i, ptr inttoptr (i64 4576953710 to ptr), align 2
  store i8 %t6865.i, ptr inttoptr (i64 4576953711 to ptr), align 1
  %ld6881.i = load i8, ptr inttoptr (i64 4576953650 to ptr), align 2
  %ld6885.i = load i8, ptr inttoptr (i64 4576953710 to ptr), align 2
  %253 = or i8 %ld6885.i, %ld6881.i
  %op6890.i3039 = and i8 %253, 1
  store i8 %op6890.i3039, ptr inttoptr (i64 4576953712 to ptr), align 16
  store i8 %op6890.i3039, ptr inttoptr (i64 4576953713 to ptr), align 1
  %ld6909.i = load i8, ptr inttoptr (i64 4576953712 to ptr), align 16
  %254 = and i8 %ld6909.i, 1
  %cmp6915.i = icmp eq i8 %254, 0
  br i1 %cmp6915.i, label %t_end6920.i, label %t_else6919.i

t_else6919.i:                                     ; preds = %ifend6412.i
  %ld6922.i = load i8, ptr inttoptr (i64 4576953138 to ptr), align 2
  br label %t_end6920.i

t_end6920.i:                                      ; preds = %ifend6412.i, %t_else6919.i
  %cnd6926.i = phi i8 [ %ld6922.i, %t_else6919.i ], [ 0, %ifend6412.i ]
  store i8 %cnd6926.i, ptr inttoptr (i64 4576953714 to ptr), align 2
  store i8 %cnd6926.i, ptr inttoptr (i64 4576953715 to ptr), align 1
  %ld6944.i = load i8, ptr inttoptr (i64 4576953714 to ptr), align 2
  %255 = lshr i8 %ld6944.i, 2
  %256 = and i8 %255, 1
  store i8 %256, ptr inttoptr (i64 4576953716 to ptr), align 4
  store i8 %256, ptr inttoptr (i64 4576953717 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4576953729 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953728 to ptr), align 128
  store i8 0, ptr inttoptr (i64 4576953743 to ptr), align 1
  %ld6983.i = load i8, ptr inttoptr (i64 4576953716 to ptr), align 4
  %257 = and i8 %ld6983.i, 1
  %cmp6986.i.not = icmp eq i8 %257, 0
  br i1 %cmp6986.i.not, label %ifend7071.i, label %ifend7030.i

ifend7030.i:                                      ; preds = %t_end6920.i
  %ld6992.i = load i32, ptr inttoptr (i64 4576954261 to ptr), align 1
  store i32 %ld6992.i, ptr inttoptr (i64 4576953729 to ptr), align 1
  store i32 %ld6992.i, ptr inttoptr (i64 4576953744 to ptr), align 16
  store i8 1, ptr inttoptr (i64 4576953728 to ptr), align 128
  store i8 1, ptr inttoptr (i64 4576953743 to ptr), align 1
  br label %ifend7071.i

ifend7071.i:                                      ; preds = %t_end6920.i, %ifend7030.i
  %vid1409.i.0 = phi i32 [ %ld6992.i, %ifend7030.i ], [ 0, %t_end6920.i ]
  %component_id_id1409.i.0 = phi i64 [ 6, %ifend7030.i ], [ 0, %t_end6920.i ]
  %ld7073.i = load i8, ptr inttoptr (i64 4576953714 to ptr), align 2
  %258 = and i8 %ld7073.i, 1
  store i8 %258, ptr inttoptr (i64 4576953718 to ptr), align 2
  store i8 %258, ptr inttoptr (i64 4576953719 to ptr), align 1
  %ld7101.i = load i8, ptr inttoptr (i64 4576953718 to ptr), align 2
  %259 = and i8 %ld7101.i, 1
  %cmp7104.i.not = icmp eq i8 %259, 0
  br i1 %cmp7104.i.not, label %ifend7190.i, label %then7107.i

then7107.i:                                       ; preds = %ifend7071.i
  %ld7110.i = load i8, ptr inttoptr (i64 4576954252 to ptr), align 4
  br i1 %cmp6986.i.not, label %ifend7149.i, label %rhs7122.i

rhs7122.i:                                        ; preds = %then7107.i
  %z7125.i = zext i32 %vid1409.i.0 to i64
  %z7128.i = zext i8 %ld7110.i to i64
  %cmp7132.i.not = icmp eq i64 %z7125.i, %z7128.i
  br i1 %cmp7132.i.not, label %ifend7149.i, label %then7138.i

then7138.i:                                       ; preds = %rhs7122.i
  store i64 %component_id_id1409.i.0, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 4, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 0, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 131, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %z7125.i, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z7128.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend7149.i

ifend7149.i:                                      ; preds = %rhs7122.i, %then7107.i, %then7138.i
  %260 = zext i8 %ld7110.i to i32
  %t7162.i = or i32 %vid1409.i.0, %260
  store i32 %260, ptr inttoptr (i64 4576953729 to ptr), align 1
  store i32 %260, ptr inttoptr (i64 4576953734 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953728 to ptr), align 128
  store i8 1, ptr inttoptr (i64 4576953733 to ptr), align 1
  br label %ifend7190.i

ifend7190.i:                                      ; preds = %ifend7071.i, %ifend7149.i
  %vid1409.i.1 = phi i32 [ %t7162.i, %ifend7149.i ], [ %vid1409.i.0, %ifend7071.i ]
  %component_id_id1409.i.1 = phi i64 [ 4, %ifend7149.i ], [ %component_id_id1409.i.0, %ifend7071.i ]
  %ld7192.i = load i8, ptr inttoptr (i64 4576953714 to ptr), align 2
  %261 = lshr i8 %ld7192.i, 6
  %262 = and i8 %261, 1
  store i8 %262, ptr inttoptr (i64 4576953720 to ptr), align 8
  store i8 %262, ptr inttoptr (i64 4576953721 to ptr), align 1
  %ld7216.i = load i8, ptr inttoptr (i64 4576953714 to ptr), align 2
  %263 = lshr i8 %ld7216.i, 5
  %264 = and i8 %263, 1
  store i8 %264, ptr inttoptr (i64 4576953722 to ptr), align 2
  store i8 %264, ptr inttoptr (i64 4576953723 to ptr), align 1
  %ld7240.i = load i8, ptr inttoptr (i64 4576953714 to ptr), align 2
  %265 = lshr i8 %ld7240.i, 4
  %266 = and i8 %265, 1
  store i8 %266, ptr inttoptr (i64 4576953724 to ptr), align 4
  store i8 %266, ptr inttoptr (i64 4576953725 to ptr), align 1
  %ld7264.i = load i8, ptr inttoptr (i64 4576953714 to ptr), align 2
  %267 = lshr i8 %ld7264.i, 1
  %268 = and i8 %267, 1
  store i8 %268, ptr inttoptr (i64 4576953726 to ptr), align 2
  store i8 %268, ptr inttoptr (i64 4576953727 to ptr), align 1
  %ld7293.i = load i8, ptr inttoptr (i64 4576953726 to ptr), align 2
  %269 = and i8 %ld7293.i, 1
  %cmp7296.i.not = icmp eq i8 %269, 0
  br i1 %cmp7296.i.not, label %ifend7382.i, label %then7299.i

then7299.i:                                       ; preds = %ifend7190.i
  %ld7302.i = load i16, ptr inttoptr (i64 4576954255 to ptr), align 1
  %t7309.i = zext i16 %ld7302.i to i32
  %cmp7311.i.not = icmp eq i64 %component_id_id1409.i.1, 0
  br i1 %cmp7311.i.not, label %ifend7341.i, label %rhs7314.i

rhs7314.i:                                        ; preds = %then7299.i
  %z7317.i = zext i32 %vid1409.i.1 to i64
  %z7320.i = zext i16 %ld7302.i to i64
  %cmp7324.i.not = icmp eq i64 %z7317.i, %z7320.i
  br i1 %cmp7324.i.not, label %ifend7341.i, label %then7330.i

then7330.i:                                       ; preds = %rhs7314.i
  store i64 %component_id_id1409.i.1, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 5, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 0, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 131, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %z7317.i, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z7320.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend7341.i

ifend7341.i:                                      ; preds = %rhs7314.i, %then7299.i, %then7330.i
  store i32 %t7309.i, ptr inttoptr (i64 4576953729 to ptr), align 1
  store i32 %t7309.i, ptr inttoptr (i64 4576953739 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953728 to ptr), align 128
  store i8 1, ptr inttoptr (i64 4576953738 to ptr), align 2
  br label %ifend7382.i

ifend7382.i:                                      ; preds = %ifend7190.i, %ifend7341.i
  %ld7384.i = load i32, ptr inttoptr (i64 4576953729 to ptr), align 1
  store i32 %ld7384.i, ptr inttoptr (i64 4576953766 to ptr), align 2
  store i32 %ld7384.i, ptr inttoptr (i64 4576953770 to ptr), align 2
  %ld7404.i = load i32, ptr inttoptr (i64 4576953766 to ptr), align 2
  %270 = lshr i32 %ld7404.i, 15
  %271 = trunc i32 %270 to i8
  %t7412.i = and i8 %271, 1
  store i8 %t7412.i, ptr inttoptr (i64 4576953774 to ptr), align 2
  store i8 %t7412.i, ptr inttoptr (i64 4576953775 to ptr), align 1
  %ld7428.i = load i8, ptr inttoptr (i64 4576953100 to ptr), align 4
  %ld7432.i = load i8, ptr inttoptr (i64 4576953774 to ptr), align 2
  %272 = and i8 %ld7428.i, 1
  %op7437.i3040 = and i8 %272, %ld7432.i
  store i8 %op7437.i3040, ptr inttoptr (i64 4576953776 to ptr), align 16
  store i8 %op7437.i3040, ptr inttoptr (i64 4576953777 to ptr), align 1
  %ld7456.i = load i8, ptr inttoptr (i64 4576953776 to ptr), align 16
  %273 = and i8 %ld7456.i, 1
  %cmp7462.i = icmp eq i8 %273, 0
  br i1 %cmp7462.i, label %t_end7467.i, label %t_else7466.i

t_else7466.i:                                     ; preds = %ifend7382.i
  %ld7469.i = load i16, ptr inttoptr (i64 4576952640 to ptr), align 64
  br label %t_end7467.i

t_end7467.i:                                      ; preds = %ifend7382.i, %t_else7466.i
  %cnd7473.i = phi i16 [ %ld7469.i, %t_else7466.i ], [ 0, %ifend7382.i ]
  store i16 %cnd7473.i, ptr inttoptr (i64 4576953778 to ptr), align 2
  store i16 %cnd7473.i, ptr inttoptr (i64 4576953780 to ptr), align 4
  %ld7491.i = load i32, ptr inttoptr (i64 4576953766 to ptr), align 2
  %274 = trunc i32 %ld7491.i to i8
  %275 = lshr i8 %274, 7
  store i8 %275, ptr inttoptr (i64 4576953782 to ptr), align 2
  store i8 %275, ptr inttoptr (i64 4576953783 to ptr), align 1
  %ld7515.i = load i8, ptr inttoptr (i64 4576953782 to ptr), align 2
  %ld7519.i = load i8, ptr inttoptr (i64 4576953100 to ptr), align 4
  %276 = and i8 %ld7515.i, 1
  %op7524.i3041 = and i8 %276, %ld7519.i
  store i8 %op7524.i3041, ptr inttoptr (i64 4576953784 to ptr), align 8
  store i8 %op7524.i3041, ptr inttoptr (i64 4576953785 to ptr), align 1
  %ld7543.i = load i8, ptr inttoptr (i64 4576953784 to ptr), align 8
  %277 = and i8 %ld7543.i, 1
  %cmp7549.i = icmp eq i8 %277, 0
  br i1 %cmp7549.i, label %t_end7554.i, label %t_else7553.i

t_else7553.i:                                     ; preds = %t_end7467.i
  %ld7556.i = load i24, ptr inttoptr (i64 4576952644 to ptr), align 4
  %z7557.i = zext i24 %ld7556.i to i64
  br label %t_end7554.i

t_end7554.i:                                      ; preds = %t_end7467.i, %t_else7553.i
  %cnd7560.i = phi i64 [ %z7557.i, %t_else7553.i ], [ 0, %t_end7467.i ]
  %t7562.i = trunc nuw i64 %cnd7560.i to i24
  store i24 %t7562.i, ptr inttoptr (i64 4576953786 to ptr), align 2
  store i24 %t7562.i, ptr inttoptr (i64 4576953790 to ptr), align 2
  %ld7578.i = load i32, ptr inttoptr (i64 4576953766 to ptr), align 2
  %t7585.i = trunc i32 %ld7578.i to i8
  store i8 %t7585.i, ptr inttoptr (i64 4576953794 to ptr), align 2
  store i8 %t7585.i, ptr inttoptr (i64 4576953795 to ptr), align 1
  %ld7601.i = load i8, ptr inttoptr (i64 4576953794 to ptr), align 2
  %z7602.i = zext i8 %ld7601.i to i32
  %ld7605.i = load i24, ptr inttoptr (i64 4576953786 to ptr), align 2
  %z7606.i = zext i24 %ld7605.i to i32
  %shl7609.i = shl nuw i32 %z7606.i, 8
  %op7613.i = or disjoint i32 %shl7609.i, %z7602.i
  store i32 %op7613.i, ptr inttoptr (i64 4576953796 to ptr), align 4
  store i32 %op7613.i, ptr inttoptr (i64 4576953800 to ptr), align 8
  %ld7632.i = load i32, ptr inttoptr (i64 4576953766 to ptr), align 2
  %t7639.i = trunc i32 %ld7632.i to i16
  store i16 %t7639.i, ptr inttoptr (i64 4576953804 to ptr), align 4
  store i16 %t7639.i, ptr inttoptr (i64 4576953806 to ptr), align 2
  %ld7655.i = load i16, ptr inttoptr (i64 4576953804 to ptr), align 4
  %z7656.i = zext i16 %ld7655.i to i32
  %ld7659.i = load i16, ptr inttoptr (i64 4576953778 to ptr), align 2
  %z7660.i = zext i16 %ld7659.i to i32
  %shl7663.i = shl nuw i32 %z7660.i, 16
  %op7667.i = or disjoint i32 %shl7663.i, %z7656.i
  store i32 %op7667.i, ptr inttoptr (i64 4576953808 to ptr), align 16
  store i32 %op7667.i, ptr inttoptr (i64 4576953812 to ptr), align 4
  %ld7686.i = load i8, ptr inttoptr (i64 4576953094 to ptr), align 2
  %278 = and i8 %ld7686.i, 1
  %cmp7692.i = icmp eq i8 %278, 0
  %.val3205 = load i32, ptr inttoptr (i64 4576953796 to ptr), align 4
  %.val3206 = load i32, ptr inttoptr (i64 4576953808 to ptr), align 16
  %cnd7708.i.in = select i1 %cmp7692.i, i32 %.val3205, i32 %.val3206
  store i32 %cnd7708.i.in, ptr inttoptr (i64 4576953816 to ptr), align 8
  store i32 %cnd7708.i.in, ptr inttoptr (i64 4576953820 to ptr), align 4
  %ld7726.i = load i8, ptr inttoptr (i64 4576953096 to ptr), align 8
  %279 = and i8 %ld7726.i, 1
  %cmp7732.i = icmp eq i8 %279, 0
  %.val3207 = load i32, ptr inttoptr (i64 4576953816 to ptr), align 8
  %.val3208 = load i32, ptr inttoptr (i64 4576953766 to ptr), align 2
  %cnd7748.i.in = select i1 %cmp7732.i, i32 %.val3207, i32 %.val3208
  store i32 %cnd7748.i.in, ptr inttoptr (i64 4576953824 to ptr), align 32
  store i32 %cnd7748.i.in, ptr inttoptr (i64 4576953828 to ptr), align 4
  store i32 0, ptr inttoptr (i64 4576953833 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953832 to ptr), align 8
  store i8 0, ptr inttoptr (i64 4576953837 to ptr), align 1
  %ld7776.i = load i8, ptr inttoptr (i64 4576953128 to ptr), align 8
  %280 = and i8 %ld7776.i, 1
  %cmp7779.i.not = icmp eq i8 %280, 0
  br i1 %cmp7779.i.not, label %ifend7864.i, label %ifend7823.i

ifend7823.i:                                      ; preds = %t_end7554.i
  %ld7785.i = load i32, ptr inttoptr (i64 4576953824 to ptr), align 32
  store i32 %ld7785.i, ptr inttoptr (i64 4576953833 to ptr), align 1
  store i32 %ld7785.i, ptr inttoptr (i64 4576953838 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953832 to ptr), align 8
  store i8 1, ptr inttoptr (i64 4576953837 to ptr), align 1
  br label %ifend7864.i

ifend7864.i:                                      ; preds = %t_end7554.i, %ifend7823.i
  %ld7866.i = load i32, ptr inttoptr (i64 4576953833 to ptr), align 1
  store i32 %ld7866.i, ptr inttoptr (i64 4576953842 to ptr), align 2
  store i32 %ld7866.i, ptr inttoptr (i64 4576953846 to ptr), align 2
  %ld7886.i = load i8, ptr inttoptr (i64 4576953712 to ptr), align 16
  %281 = and i8 %ld7886.i, 1
  %cmp7892.i = icmp eq i8 %281, 0
  %.3148 = select i1 %cmp7892.i, ptr inttoptr (i64 4576953702 to ptr), ptr inttoptr (i64 4576953842 to ptr)
  %cnd7908.i.in = load i32, ptr %.3148, align 2
  store i32 %cnd7908.i.in, ptr inttoptr (i64 4576953850 to ptr), align 2
  store i32 %cnd7908.i.in, ptr inttoptr (i64 4576953854 to ptr), align 2
  %ld7926.i = load i8, ptr inttoptr (i64 4576953142 to ptr), align 2
  %282 = and i8 %ld7926.i, 1
  %cmp7929.i.not = icmp eq i8 %282, 0
  br i1 %cmp7929.i.not, label %ifend8014.i, label %then7932.i

then7932.i:                                       ; preds = %ifend7864.i
  %ld7935.i = load i32, ptr inttoptr (i64 4576953850 to ptr), align 2
  %cmp7943.i.not = icmp eq i64 %component_id_id1894.i.2, 0
  %cmp7956.i.not = icmp eq i32 %vid1894.i.2, %ld7935.i
  %or.cond3149 = select i1 %cmp7943.i.not, i1 true, i1 %cmp7956.i.not
  br i1 %or.cond3149, label %ifend7973.i, label %then7962.i

then7962.i:                                       ; preds = %then7932.i
  %z7952.i = zext i32 %ld7935.i to i64
  %z7949.i = zext i32 %vid1894.i.2 to i64
  store i64 %component_id_id1894.i.2, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 184, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id1894.i.2, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 4811601840093037108, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 118, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %z7949.i, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z7952.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend7973.i

ifend7973.i:                                      ; preds = %then7932.i, %then7962.i
  %op7982.i3042 = or i32 %ld7935.i, %vid1894.i.2
  store i32 %ld7935.i, ptr inttoptr (i64 4576954214 to ptr), align 2
  store i32 %ld7935.i, ptr inttoptr (i64 4576954239 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954213 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954238 to ptr), align 2
  br label %ifend8014.i

ifend8014.i:                                      ; preds = %ifend7864.i, %ifend7973.i
  %vid1894.i.3 = phi i32 [ %op7982.i3042, %ifend7973.i ], [ %vid1894.i.2, %ifend7864.i ]
  %component_id_id1894.i.3 = phi i64 [ 184, %ifend7973.i ], [ %component_id_id1894.i.2, %ifend7864.i ]
  %component_top_id_id1894.i.3 = phi i64 [ 4811601840093037108, %ifend7973.i ], [ %component_top_id_id1894.i.2, %ifend7864.i ]
  %ld8016.i = load i32, ptr inttoptr (i64 4576953403 to ptr), align 1
  store i32 %ld8016.i, ptr inttoptr (i64 4576953858 to ptr), align 2
  store i32 %ld8016.i, ptr inttoptr (i64 4576953862 to ptr), align 2
  %ld8036.i = load i32, ptr inttoptr (i64 4576953858 to ptr), align 2
  %ld8042.i = load i32, ptr inttoptr (i64 4576953016 to ptr), align 8
  %add.narrowed3043 = add i32 %ld8042.i, %ld8036.i
  %add.narrowed.overflow3044 = icmp ult i32 %add.narrowed3043, %ld8036.i
  store i32 %add.narrowed3043, ptr inttoptr (i64 4576953866 to ptr), align 2
  store i32 %add.narrowed3043, ptr inttoptr (i64 4576953870 to ptr), align 2
  %t8085.i = zext i1 %add.narrowed.overflow3044 to i8
  store i8 %t8085.i, ptr inttoptr (i64 4576954541 to ptr), align 1
  %ld8087.i = load i32, ptr inttoptr (i64 4576952734 to ptr), align 2
  %ld8091.i = load i32, ptr inttoptr (i64 4576953866 to ptr), align 2
  %op8096.i3045 = and i32 %ld8091.i, %ld8087.i
  store i32 %op8096.i3045, ptr inttoptr (i64 4576953874 to ptr), align 2
  store i32 %op8096.i3045, ptr inttoptr (i64 4576953878 to ptr), align 2
  %ld8115.i = load i8, ptr inttoptr (i64 4576953164 to ptr), align 4
  %283 = and i8 %ld8115.i, 1
  %cmp8121.i = icmp eq i8 %283, 0
  %.3150 = select i1 %cmp8121.i, ptr inttoptr (i64 4576953874 to ptr), ptr inttoptr (i64 4576953024 to ptr)
  %cnd8137.i.in = load i32, ptr %.3150, align 2
  store i32 %cnd8137.i.in, ptr inttoptr (i64 4576953882 to ptr), align 2
  store i32 %cnd8137.i.in, ptr inttoptr (i64 4576953886 to ptr), align 2
  %ld8155.i = load i8, ptr inttoptr (i64 4576953168 to ptr), align 16
  %284 = and i8 %ld8155.i, 1
  %cmp8158.i.not = icmp eq i8 %284, 0
  br i1 %cmp8158.i.not, label %ifend8243.i, label %then8161.i

then8161.i:                                       ; preds = %ifend8014.i
  %ld8164.i = load i32, ptr inttoptr (i64 4576953882 to ptr), align 2
  br i1 %cmp3918.i.not, label %ifend8202.i, label %rhs8175.i

rhs8175.i:                                        ; preds = %then8161.i
  %z8181.i = zext i32 %ld8164.i to i64
  %cmp8185.i.not = icmp eq i64 %vid1571.i.0, %z8181.i
  br i1 %cmp8185.i.not, label %ifend8202.i, label %then8191.i

then8191.i:                                       ; preds = %rhs8175.i
  store i64 %component_id_id1571.i.0, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 136, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id1571.i.0, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 3150318956804994448, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 87, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %vid1571.i.0, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z8181.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend8202.i

ifend8202.i:                                      ; preds = %rhs8175.i, %then8161.i, %then8191.i
  store i32 %ld8164.i, ptr inttoptr (i64 4576953891 to ptr), align 1
  store i32 %ld8164.i, ptr inttoptr (i64 4576953896 to ptr), align 8
  store i8 1, ptr inttoptr (i64 4576953890 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953895 to ptr), align 1
  br label %ifend8243.i

ifend8243.i:                                      ; preds = %ifend8014.i, %ifend8202.i
  %ld8245.i = load i32, ptr inttoptr (i64 4576953891 to ptr), align 1
  store i32 %ld8245.i, ptr inttoptr (i64 4576953905 to ptr), align 1
  store i32 %ld8245.i, ptr inttoptr (i64 4576953909 to ptr), align 1
  %ld8265.i = load i32, ptr inttoptr (i64 4576953403 to ptr), align 1
  store i32 %ld8265.i, ptr inttoptr (i64 4576953913 to ptr), align 1
  store i32 %ld8265.i, ptr inttoptr (i64 4576953917 to ptr), align 1
  %ld8285.i = load i32, ptr inttoptr (i64 4576953913 to ptr), align 1
  %ld8289.i = load i32, ptr inttoptr (i64 4576953362 to ptr), align 2
  %cmp8292.i = icmp ult i32 %ld8285.i, %ld8289.i
  %t8295.i = zext i1 %cmp8292.i to i8
  store i8 %t8295.i, ptr inttoptr (i64 4576953921 to ptr), align 1
  store i8 %t8295.i, ptr inttoptr (i64 4576953922 to ptr), align 2
  %ld8311.i = load i32, ptr inttoptr (i64 4576953913 to ptr), align 1
  %ld8315.i = load i32, ptr inttoptr (i64 4576953362 to ptr), align 2
  %cmp8322.i = icmp slt i32 %ld8311.i, %ld8315.i
  %t8325.i = zext i1 %cmp8322.i to i8
  store i8 %t8325.i, ptr inttoptr (i64 4576953923 to ptr), align 1
  store i8 %t8325.i, ptr inttoptr (i64 4576953924 to ptr), align 4
  %ld8341.i = load i8, ptr inttoptr (i64 4576953106 to ptr), align 2
  %285 = and i8 %ld8341.i, 1
  %cmp8347.i = icmp eq i8 %285, 0
  %.val3209 = load i8, ptr inttoptr (i64 4576953923 to ptr), align 1
  %.val3210 = load i8, ptr inttoptr (i64 4576953921 to ptr), align 1
  %cnd8363.i.in.in = select i1 %cmp8347.i, i8 %.val3209, i8 %.val3210
  %cnd8363.i.in = and i8 %cnd8363.i.in.in, 1
  store i8 %cnd8363.i.in, ptr inttoptr (i64 4576953925 to ptr), align 1
  store i8 %cnd8363.i.in, ptr inttoptr (i64 4576953926 to ptr), align 2
  %ld8381.i = load i32, ptr inttoptr (i64 4576953913 to ptr), align 1
  %ld8385.i = load i32, ptr inttoptr (i64 4576953362 to ptr), align 2
  %cmp8390.i = icmp eq i32 %ld8381.i, %ld8385.i
  %t8393.i = zext i1 %cmp8390.i to i8
  store i8 %t8393.i, ptr inttoptr (i64 4576953927 to ptr), align 1
  store i8 %t8393.i, ptr inttoptr (i64 4576953928 to ptr), align 8
  %ld8409.i = load i8, ptr inttoptr (i64 4576953108 to ptr), align 4
  %286 = and i8 %ld8409.i, 1
  %cmp8415.i = icmp eq i8 %286, 0
  %.3394 = select i1 %cmp8415.i, i8 1, i8 3
  %.val3397 = load i8, ptr inttoptr (i64 4576953927 to ptr), align 1
  %.val3398 = load i8, ptr inttoptr (i64 4576953925 to ptr), align 1
  %ld8426.i = select i1 %cmp8415.i, i8 %.val3397, i8 %.val3398
  %287 = and i8 %ld8426.i, %.3394
  store i8 %287, ptr inttoptr (i64 4576953929 to ptr), align 1
  store i8 %287, ptr inttoptr (i64 4576953930 to ptr), align 2
  %ld8449.i = load i8, ptr inttoptr (i64 4576953104 to ptr), align 16
  %ld8453.i = load i8, ptr inttoptr (i64 4576953929 to ptr), align 1
  %288 = xor i8 %ld8453.i, %ld8449.i
  %op8458.i3046 = and i8 %288, 1
  store i8 %op8458.i3046, ptr inttoptr (i64 4576953931 to ptr), align 1
  store i8 %op8458.i3046, ptr inttoptr (i64 4576953932 to ptr), align 4
  %ld8477.i = load i8, ptr inttoptr (i64 4576953172 to ptr), align 4
  %289 = and i8 %ld8477.i, 1
  %cmp8480.i.not = icmp eq i8 %289, 0
  br i1 %cmp8480.i.not, label %ifend8565.i, label %then8483.i

then8483.i:                                       ; preds = %ifend8243.i
  %ld8486.i = load i8, ptr inttoptr (i64 4576953931 to ptr), align 1
  %290 = and i8 %ld8486.i, 1
  br i1 %cmp3680.i.not, label %ifend8524.i, label %rhs8497.i

rhs8497.i:                                        ; preds = %then8483.i
  %z8503.i = zext nneg i8 %290 to i64
  %cmp8507.i.not = icmp eq i64 %vid1614.i.03378, %z8503.i
  br i1 %cmp8507.i.not, label %ifend8524.i, label %then8513.i

then8513.i:                                       ; preds = %rhs8497.i
  store i64 %component_id_id1614.i.03379, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 116, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id1614.i.03380, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 7929191248966111108, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 150, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %vid1614.i.03378, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z8503.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend8524.i

ifend8524.i:                                      ; preds = %rhs8497.i, %then8483.i, %then8513.i
  store i8 %290, ptr inttoptr (i64 4576953934 to ptr), align 2
  store i8 %290, ptr inttoptr (i64 4576953938 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953933 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953937 to ptr), align 1
  br label %ifend8565.i

ifend8565.i:                                      ; preds = %ifend8243.i, %ifend8524.i
  %ld8567.i = load i8, ptr inttoptr (i64 4576953934 to ptr), align 2
  %291 = and i8 %ld8567.i, 1
  store i8 %291, ptr inttoptr (i64 4576953939 to ptr), align 1
  store i8 %291, ptr inttoptr (i64 4576953940 to ptr), align 4
  %ld8587.i = load i8, ptr inttoptr (i64 4576953939 to ptr), align 1
  %292 = and i8 %ld8587.i, 1
  %cmp8593.i = icmp eq i8 %292, 0
  %.3152 = select i1 %cmp8593.i, ptr inttoptr (i64 4576952808 to ptr), ptr inttoptr (i64 4576953905 to ptr)
  %cnd8609.i.in = load i32, ptr %.3152, align 1
  store i32 %cnd8609.i.in, ptr inttoptr (i64 4576953941 to ptr), align 1
  store i32 %cnd8609.i.in, ptr inttoptr (i64 4576953945 to ptr), align 1
  %ld8627.i = load i32, ptr inttoptr (i64 4576953403 to ptr), align 1
  store i32 %ld8627.i, ptr inttoptr (i64 4576953949 to ptr), align 1
  store i32 %ld8627.i, ptr inttoptr (i64 4576953953 to ptr), align 1
  %ld8647.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld8652.i = load i8, ptr inttoptr (i64 4576953056 to ptr), align 32
  %293 = and i8 %ld8652.i, 31
  %m8654.i = zext nneg i8 %293 to i32
  %asr.i = ashr i32 %ld8647.i, %m8654.i
  store i32 %asr.i, ptr inttoptr (i64 4576953957 to ptr), align 1
  store i32 %asr.i, ptr inttoptr (i64 4576953961 to ptr), align 1
  %ld8676.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld8680.i = load i8, ptr inttoptr (i64 4576953056 to ptr), align 32
  %294 = and i8 %ld8680.i, 31
  %m8682.i = zext nneg i8 %294 to i32
  %shr8686.i = lshr i32 %ld8676.i, %m8682.i
  store i32 %shr8686.i, ptr inttoptr (i64 4576953965 to ptr), align 1
  store i32 %shr8686.i, ptr inttoptr (i64 4576953969 to ptr), align 1
  %ld8705.i = load i8, ptr inttoptr (i64 4576953068 to ptr), align 4
  %295 = and i8 %ld8705.i, 1
  %cmp8711.i = icmp eq i8 %295, 0
  %.val3211 = load i32, ptr inttoptr (i64 4576953965 to ptr), align 1
  %.val3212 = load i32, ptr inttoptr (i64 4576953957 to ptr), align 1
  %cnd8727.i.in = select i1 %cmp8711.i, i32 %.val3211, i32 %.val3212
  store i32 %cnd8727.i.in, ptr inttoptr (i64 4576953973 to ptr), align 1
  store i32 %cnd8727.i.in, ptr inttoptr (i64 4576953977 to ptr), align 1
  %ld8745.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld8749.i = load i8, ptr inttoptr (i64 4576953056 to ptr), align 32
  %296 = and i8 %ld8749.i, 31
  %m8751.i = zext nneg i8 %296 to i32
  %shl8755.i = shl i32 %ld8745.i, %m8751.i
  store i32 %shl8755.i, ptr inttoptr (i64 4576953981 to ptr), align 1
  store i32 %shl8755.i, ptr inttoptr (i64 4576953985 to ptr), align 1
  %ld8774.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld8778.i = load i32, ptr inttoptr (i64 4576953048 to ptr), align 8
  %op8783.i3047 = and i32 %ld8778.i, %ld8774.i
  store i32 %op8783.i3047, ptr inttoptr (i64 4576953989 to ptr), align 1
  store i32 %op8783.i3047, ptr inttoptr (i64 4576953993 to ptr), align 1
  %ld8802.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld8806.i = load i32, ptr inttoptr (i64 4576953048 to ptr), align 8
  %op8811.i3048 = or i32 %ld8806.i, %ld8802.i
  store i32 %op8811.i3048, ptr inttoptr (i64 4576953997 to ptr), align 1
  store i32 %op8811.i3048, ptr inttoptr (i64 4576954001 to ptr), align 1
  %ld8830.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %297 = and i8 %ld8830.i, 1
  %cmp8836.i = icmp eq i8 %297, 0
  %.val3213 = load i32, ptr inttoptr (i64 4576953997 to ptr), align 1
  %.val3214 = load i32, ptr inttoptr (i64 4576953989 to ptr), align 1
  %cnd8852.i.in = select i1 %cmp8836.i, i32 %.val3213, i32 %.val3214
  store i32 %cnd8852.i.in, ptr inttoptr (i64 4576954005 to ptr), align 1
  store i32 %cnd8852.i.in, ptr inttoptr (i64 4576954009 to ptr), align 1
  %ld8870.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld8874.i = load i32, ptr inttoptr (i64 4576953048 to ptr), align 8
  %op8879.i3049 = xor i32 %ld8874.i, %ld8870.i
  store i32 %op8879.i3049, ptr inttoptr (i64 4576954013 to ptr), align 1
  store i32 %op8879.i3049, ptr inttoptr (i64 4576954017 to ptr), align 1
  %ld8898.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %298 = and i8 %ld8898.i, 1
  %cmp8904.i = icmp eq i8 %298, 0
  %.val3215 = load i32, ptr inttoptr (i64 4576954013 to ptr), align 1
  %.val3216 = load i32, ptr inttoptr (i64 4576953973 to ptr), align 1
  %cnd8920.i.in = select i1 %cmp8904.i, i32 %.val3215, i32 %.val3216
  store i32 %cnd8920.i.in, ptr inttoptr (i64 4576954021 to ptr), align 1
  store i32 %cnd8920.i.in, ptr inttoptr (i64 4576954025 to ptr), align 1
  %ld8938.i = load i8, ptr inttoptr (i64 4576953114 to ptr), align 2
  %299 = and i8 %ld8938.i, 1
  %cmp8944.i = icmp eq i8 %299, 0
  %.val3217 = load i32, ptr inttoptr (i64 4576954021 to ptr), align 1
  %.val3218 = load i32, ptr inttoptr (i64 4576954005 to ptr), align 1
  %cnd8960.i.in = select i1 %cmp8944.i, i32 %.val3217, i32 %.val3218
  store i32 %cnd8960.i.in, ptr inttoptr (i64 4576954029 to ptr), align 1
  store i32 %cnd8960.i.in, ptr inttoptr (i64 4576954033 to ptr), align 1
  %ld8978.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld8982.i = load i32, ptr inttoptr (i64 4576953048 to ptr), align 8
  %cmp8985.i = icmp ult i32 %ld8978.i, %ld8982.i
  %t8988.i = zext i1 %cmp8985.i to i8
  store i8 %t8988.i, ptr inttoptr (i64 4576954037 to ptr), align 1
  store i8 %t8988.i, ptr inttoptr (i64 4576954038 to ptr), align 2
  %ld9004.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9008.i = load i32, ptr inttoptr (i64 4576953048 to ptr), align 8
  %cmp9017.i = icmp slt i32 %ld9004.i, %ld9008.i
  %t9020.i = zext i1 %cmp9017.i to i8
  store i8 %t9020.i, ptr inttoptr (i64 4576954039 to ptr), align 1
  store i8 %t9020.i, ptr inttoptr (i64 4576954040 to ptr), align 8
  %ld9036.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %300 = and i8 %ld9036.i, 1
  %cmp9042.i = icmp eq i8 %300, 0
  %.val3219 = load i8, ptr inttoptr (i64 4576954039 to ptr), align 1
  %.val3220 = load i8, ptr inttoptr (i64 4576954037 to ptr), align 1
  %cnd9058.i.in.in = select i1 %cmp9042.i, i8 %.val3219, i8 %.val3220
  %cnd9058.i.in = and i8 %cnd9058.i.in.in, 1
  %t9060.i = zext nneg i8 %cnd9058.i.in to i32
  store i32 %t9060.i, ptr inttoptr (i64 4576954041 to ptr), align 1
  store i32 %t9060.i, ptr inttoptr (i64 4576954045 to ptr), align 1
  %ld9076.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9082.i = load i32, ptr inttoptr (i64 4576953048 to ptr), align 8
  %add.narrowed3050 = add i32 %ld9082.i, %ld9076.i
  %add.narrowed.overflow3051 = icmp ult i32 %add.narrowed3050, %ld9076.i
  store i32 %add.narrowed3050, ptr inttoptr (i64 4576954049 to ptr), align 1
  store i32 %add.narrowed3050, ptr inttoptr (i64 4576954053 to ptr), align 1
  %t9125.i = zext i1 %add.narrowed.overflow3051 to i8
  store i8 %t9125.i, ptr inttoptr (i64 4576954537 to ptr), align 1
  %ld9127.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %301 = and i8 %ld9127.i, 1
  %cmp9133.i = icmp eq i8 %301, 0
  %.val3221 = load i32, ptr inttoptr (i64 4576954049 to ptr), align 1
  %.val3222 = load i32, ptr inttoptr (i64 4576953981 to ptr), align 1
  %cnd9149.i.in = select i1 %cmp9133.i, i32 %.val3221, i32 %.val3222
  store i32 %cnd9149.i.in, ptr inttoptr (i64 4576954057 to ptr), align 1
  store i32 %cnd9149.i.in, ptr inttoptr (i64 4576954061 to ptr), align 1
  %ld9167.i = load i8, ptr inttoptr (i64 4576953114 to ptr), align 2
  %302 = and i8 %ld9167.i, 1
  %cmp9173.i = icmp eq i8 %302, 0
  %.val3223 = load i32, ptr inttoptr (i64 4576954057 to ptr), align 1
  %.val3224 = load i32, ptr inttoptr (i64 4576954041 to ptr), align 1
  %cnd9189.i.in = select i1 %cmp9173.i, i32 %.val3223, i32 %.val3224
  store i32 %cnd9189.i.in, ptr inttoptr (i64 4576954065 to ptr), align 1
  store i32 %cnd9189.i.in, ptr inttoptr (i64 4576954069 to ptr), align 1
  %ld9207.i = load i8, ptr inttoptr (i64 4576953116 to ptr), align 4
  %303 = and i8 %ld9207.i, 1
  %cmp9213.i = icmp eq i8 %303, 0
  %.val3225 = load i32, ptr inttoptr (i64 4576954065 to ptr), align 1
  %.val3226 = load i32, ptr inttoptr (i64 4576954029 to ptr), align 1
  %cnd9229.i.in = select i1 %cmp9213.i, i32 %.val3225, i32 %.val3226
  store i32 %cnd9229.i.in, ptr inttoptr (i64 4576954073 to ptr), align 1
  store i32 %cnd9229.i.in, ptr inttoptr (i64 4576954077 to ptr), align 1
  %ld9247.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9251.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %op9256.i3052 = and i32 %ld9251.i, %ld9247.i
  store i32 %op9256.i3052, ptr inttoptr (i64 4576954081 to ptr), align 1
  store i32 %op9256.i3052, ptr inttoptr (i64 4576954085 to ptr), align 1
  %ld9275.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9279.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %op9284.i3053 = or i32 %ld9279.i, %ld9275.i
  store i32 %op9284.i3053, ptr inttoptr (i64 4576954089 to ptr), align 1
  store i32 %op9284.i3053, ptr inttoptr (i64 4576954093 to ptr), align 1
  %ld9303.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %304 = and i8 %ld9303.i, 1
  %cmp9309.i = icmp eq i8 %304, 0
  %.val3227 = load i32, ptr inttoptr (i64 4576954089 to ptr), align 1
  %.val3228 = load i32, ptr inttoptr (i64 4576954081 to ptr), align 1
  %cnd9325.i.in = select i1 %cmp9309.i, i32 %.val3227, i32 %.val3228
  store i32 %cnd9325.i.in, ptr inttoptr (i64 4576954097 to ptr), align 1
  store i32 %cnd9325.i.in, ptr inttoptr (i64 4576954101 to ptr), align 1
  %ld9343.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9348.i = load i8, ptr inttoptr (i64 4576953378 to ptr), align 2
  %305 = and i8 %ld9348.i, 31
  %m9350.i = zext nneg i8 %305 to i32
  %asr9356.i = ashr i32 %ld9343.i, %m9350.i
  store i32 %asr9356.i, ptr inttoptr (i64 4576954105 to ptr), align 1
  store i32 %asr9356.i, ptr inttoptr (i64 4576954109 to ptr), align 1
  %ld9375.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9379.i = load i8, ptr inttoptr (i64 4576953378 to ptr), align 2
  %306 = and i8 %ld9379.i, 31
  %m9381.i = zext nneg i8 %306 to i32
  %shr9385.i = lshr i32 %ld9375.i, %m9381.i
  store i32 %shr9385.i, ptr inttoptr (i64 4576954113 to ptr), align 1
  store i32 %shr9385.i, ptr inttoptr (i64 4576954117 to ptr), align 1
  %ld9404.i = load i8, ptr inttoptr (i64 4576953068 to ptr), align 4
  %307 = and i8 %ld9404.i, 1
  %cmp9410.i = icmp eq i8 %307, 0
  %.val3229 = load i32, ptr inttoptr (i64 4576954113 to ptr), align 1
  %.val3230 = load i32, ptr inttoptr (i64 4576954105 to ptr), align 1
  %cnd9426.i.in = select i1 %cmp9410.i, i32 %.val3229, i32 %.val3230
  store i32 %cnd9426.i.in, ptr inttoptr (i64 4576954121 to ptr), align 1
  store i32 %cnd9426.i.in, ptr inttoptr (i64 4576954125 to ptr), align 1
  %ld9444.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9448.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %op9453.i3054 = xor i32 %ld9448.i, %ld9444.i
  store i32 %op9453.i3054, ptr inttoptr (i64 4576954129 to ptr), align 1
  store i32 %op9453.i3054, ptr inttoptr (i64 4576954133 to ptr), align 1
  %ld9472.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %308 = and i8 %ld9472.i, 1
  %cmp9478.i = icmp eq i8 %308, 0
  %.val3231 = load i32, ptr inttoptr (i64 4576954129 to ptr), align 1
  %.val3232 = load i32, ptr inttoptr (i64 4576954121 to ptr), align 1
  %cnd9494.i.in = select i1 %cmp9478.i, i32 %.val3231, i32 %.val3232
  store i32 %cnd9494.i.in, ptr inttoptr (i64 4576954137 to ptr), align 1
  store i32 %cnd9494.i.in, ptr inttoptr (i64 4576954141 to ptr), align 1
  %ld9512.i = load i8, ptr inttoptr (i64 4576953114 to ptr), align 2
  %309 = and i8 %ld9512.i, 1
  %cmp9518.i = icmp eq i8 %309, 0
  %.val3233 = load i32, ptr inttoptr (i64 4576954137 to ptr), align 1
  %.val3234 = load i32, ptr inttoptr (i64 4576954097 to ptr), align 1
  %cnd9534.i.in = select i1 %cmp9518.i, i32 %.val3233, i32 %.val3234
  store i32 %cnd9534.i.in, ptr inttoptr (i64 4576954145 to ptr), align 1
  store i32 %cnd9534.i.in, ptr inttoptr (i64 4576954149 to ptr), align 1
  %ld9552.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9556.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %cmp9559.i = icmp ult i32 %ld9552.i, %ld9556.i
  %t9562.i = zext i1 %cmp9559.i to i8
  store i8 %t9562.i, ptr inttoptr (i64 4576954153 to ptr), align 1
  store i8 %t9562.i, ptr inttoptr (i64 4576954154 to ptr), align 2
  %ld9578.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9582.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %cmp9591.i = icmp slt i32 %ld9578.i, %ld9582.i
  %t9594.i = zext i1 %cmp9591.i to i8
  store i8 %t9594.i, ptr inttoptr (i64 4576954155 to ptr), align 1
  store i8 %t9594.i, ptr inttoptr (i64 4576954156 to ptr), align 4
  %ld9610.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %310 = and i8 %ld9610.i, 1
  %cmp9616.i = icmp eq i8 %310, 0
  %.val3235 = load i8, ptr inttoptr (i64 4576954155 to ptr), align 1
  %.val3236 = load i8, ptr inttoptr (i64 4576954153 to ptr), align 1
  %cnd9632.i.in.in = select i1 %cmp9616.i, i8 %.val3235, i8 %.val3236
  %cnd9632.i.in = and i8 %cnd9632.i.in.in, 1
  %t9634.i = zext nneg i8 %cnd9632.i.in to i32
  store i32 %t9634.i, ptr inttoptr (i64 4576954157 to ptr), align 1
  store i32 %t9634.i, ptr inttoptr (i64 4576954161 to ptr), align 1
  %ld9650.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9654.i = load i8, ptr inttoptr (i64 4576953380 to ptr), align 4
  %311 = and i8 %ld9654.i, 31
  %m9656.i = zext nneg i8 %311 to i32
  %shl9660.i = shl i32 %ld9650.i, %m9656.i
  store i32 %shl9660.i, ptr inttoptr (i64 4576954165 to ptr), align 1
  store i32 %shl9660.i, ptr inttoptr (i64 4576954169 to ptr), align 1
  %ld9679.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9685.i = load i32, ptr inttoptr (i64 4576953390 to ptr), align 2
  %add.narrowed3055 = add i32 %ld9685.i, %ld9679.i
  %add.narrowed.overflow3056 = icmp ult i32 %add.narrowed3055, %ld9679.i
  store i32 %add.narrowed3055, ptr inttoptr (i64 4576954173 to ptr), align 1
  store i32 %add.narrowed3055, ptr inttoptr (i64 4576954177 to ptr), align 1
  %t9728.i = zext i1 %add.narrowed.overflow3056 to i8
  store i8 %t9728.i, ptr inttoptr (i64 4576954536 to ptr), align 8
  %ld9730.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %312 = and i8 %ld9730.i, 1
  %cmp9736.i = icmp eq i8 %312, 0
  %.val3237 = load i32, ptr inttoptr (i64 4576954173 to ptr), align 1
  %.val3238 = load i32, ptr inttoptr (i64 4576954165 to ptr), align 1
  %cnd9752.i.in = select i1 %cmp9736.i, i32 %.val3237, i32 %.val3238
  store i32 %cnd9752.i.in, ptr inttoptr (i64 4576954181 to ptr), align 1
  store i32 %cnd9752.i.in, ptr inttoptr (i64 4576954185 to ptr), align 1
  %ld9770.i = load i8, ptr inttoptr (i64 4576953114 to ptr), align 2
  %313 = and i8 %ld9770.i, 1
  %cmp9776.i = icmp eq i8 %313, 0
  %.val3239 = load i32, ptr inttoptr (i64 4576954181 to ptr), align 1
  %.val3240 = load i32, ptr inttoptr (i64 4576954157 to ptr), align 1
  %cnd9792.i.in = select i1 %cmp9776.i, i32 %.val3239, i32 %.val3240
  store i32 %cnd9792.i.in, ptr inttoptr (i64 4576954189 to ptr), align 1
  store i32 %cnd9792.i.in, ptr inttoptr (i64 4576954193 to ptr), align 1
  %ld9810.i = load i8, ptr inttoptr (i64 4576953116 to ptr), align 4
  %314 = and i8 %ld9810.i, 1
  %cmp9816.i = icmp eq i8 %314, 0
  %.val3241 = load i32, ptr inttoptr (i64 4576954189 to ptr), align 1
  %.val3242 = load i32, ptr inttoptr (i64 4576954145 to ptr), align 1
  %cnd9832.i.in = select i1 %cmp9816.i, i32 %.val3241, i32 %.val3242
  store i32 %cnd9832.i.in, ptr inttoptr (i64 4576954197 to ptr), align 1
  store i32 %cnd9832.i.in, ptr inttoptr (i64 4576954201 to ptr), align 1
  %ld9850.i = load i8, ptr inttoptr (i64 4576953180 to ptr), align 4
  %315 = and i8 %ld9850.i, 1
  %cmp9856.i = icmp eq i8 %315, 0
  %.val3243 = load i32, ptr inttoptr (i64 4576954197 to ptr), align 1
  %.val3244 = load i32, ptr inttoptr (i64 4576954073 to ptr), align 1
  %cnd9872.i.in = select i1 %cmp9856.i, i32 %.val3243, i32 %.val3244
  store i32 %cnd9872.i.in, ptr inttoptr (i64 4576954205 to ptr), align 1
  store i32 %cnd9872.i.in, ptr inttoptr (i64 4576954209 to ptr), align 1
  %ld9890.i = load i8, ptr inttoptr (i64 4576953182 to ptr), align 2
  %316 = and i8 %ld9890.i, 1
  %cmp9893.i.not = icmp eq i8 %316, 0
  br i1 %cmp9893.i.not, label %mode_refresh.exit, label %then9896.i

then9896.i:                                       ; preds = %ifend8565.i
  %ld9899.i = load i32, ptr inttoptr (i64 4576954205 to ptr), align 1
  %cmp9907.i.not = icmp eq i64 %component_id_id1894.i.3, 0
  %cmp9920.i.not = icmp eq i32 %vid1894.i.3, %ld9899.i
  %or.cond3153 = select i1 %cmp9907.i.not, i1 true, i1 %cmp9920.i.not
  br i1 %or.cond3153, label %ifend9937.i, label %then9926.i

then9926.i:                                       ; preds = %then9896.i
  %z9916.i = zext i32 %ld9899.i to i64
  %z9913.i = zext i32 %vid1894.i.3 to i64
  store i64 %component_id_id1894.i.3, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 99, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id1894.i.3, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 2255166157509330082, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 118, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %z9913.i, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z9916.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend9937.i

ifend9937.i:                                      ; preds = %then9896.i, %then9926.i
  store i32 %ld9899.i, ptr inttoptr (i64 4576954214 to ptr), align 2
  store i32 %ld9899.i, ptr inttoptr (i64 4576954219 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954213 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954218 to ptr), align 2
  br label %mode_refresh.exit

mode_refresh.exit:                                ; preds = %ifend8565.i, %ifend9937.i
  %ld2.i1023330 = load i64, ptr inttoptr (i64 4466049032 to ptr), align 8
  %cmp3331 = icmp eq i64 %ld2.i1023330, %g.last_command_id.1
  br i1 %cmp3331, label %body20, label %ifend

body20:                                           ; preds = %mode_refresh.exit, %body20
  tail call void @nanosleep(i64 0, i64 1000000)
  %ld2.i102 = load i64, ptr inttoptr (i64 4466049032 to ptr), align 8
  %cmp = icmp eq i64 %ld2.i102, %g.last_command_id.1
  br i1 %cmp, label %body20, label %ifend

ifend:                                            ; preds = %body20, %mode_refresh.exit
  %ld2.i102.lcssa = phi i64 [ %ld2.i1023330, %mode_refresh.exit ], [ %ld2.i102, %body20 ]
  store i64 %ld2.i102.lcssa, ptr inttoptr (i64 4466065424 to ptr), align 16
  %ld2.i88 = load i64, ptr inttoptr (i64 4466049024 to ptr), align 32768
  store i64 1, ptr inttoptr (i64 4466065512 to ptr), align 8
  switch i64 %ld2.i88, label %swend [
    i64 0, label %case
    i64 3, label %case50
    i64 2, label %vector.body
  ]

vector.body:                                      ; preds = %ifend, %vector.body
  %index = phi i64 [ %index.next, %vector.body ], [ 0, %ifend ]
  %317 = shl nuw nsw i64 %index, 3
  %318 = getelementptr i8, ptr inttoptr (i64 4466098176 to ptr), i64 %317
  %319 = getelementptr i8, ptr inttoptr (i64 4468097024 to ptr), i64 %317
  %320 = getelementptr i8, ptr %319, i64 16
  %wide.load = load <2 x i64>, ptr %319, align 32
  %wide.load3403 = load <2 x i64>, ptr %320, align 16
  %321 = getelementptr i8, ptr %318, i64 16
  store <2 x i64> %wide.load, ptr %318, align 32
  store <2 x i64> %wide.load3403, ptr %321, align 16
  %index.next = add nuw i64 %index, 4
  %322 = icmp eq i64 %index.next, 1024
  br i1 %322, label %middle.block, label %vector.body, !llvm.loop !5

middle.block:                                     ; preds = %vector.body
  store i64 0, ptr inttoptr (i64 4466065512 to ptr), align 8
  br label %loop

case:                                             ; preds = %ifend
  %ld2.i81 = load i64, ptr inttoptr (i64 4466049072 to ptr), align 16
  %ld2.i1126 = load i64, ptr inttoptr (i64 4466065416 to ptr), align 8
  switch i64 %ld2.i1126, label %next9.i [
    i64 1, label %swend
    i64 2, label %rhs.i1102
  ]

rhs.i1102:                                        ; preds = %case
  %op.i1104 = add i64 %g.cycle.0, 1
  %cmp4.i = icmp sgt i64 %op.i1104, -1
  br i1 %cmp4.i, label %swend, label %next9.i

next9.i:                                          ; preds = %case, %rhs.i1102
  %ld2.i1112 = load i64, ptr inttoptr (i64 4466065440 to ptr), align 32
  %cmp12.i421.not = icmp eq i64 %ld2.i1112, 0
  br i1 %cmp12.i421.not, label %loop.i425.preheader, label %swend

loop.i425.preheader:                              ; preds = %next9.i
  %ld2.i5126.i3348 = load i64, ptr inttoptr (i64 4466049032 to ptr), align 8
  %cmp22.i3349 = icmp eq i64 %ld2.i5126.i3348, %ld2.i102.lcssa
  %cmp36.i3350 = icmp sgt i64 %ld2.i81, %g.cycle.0
  %or.cond31543351 = select i1 %cmp22.i3349, i1 %cmp36.i3350, i1 false
  br i1 %or.cond31543351, label %body.i428, label %swend

loop.i425.loopexit:                               ; preds = %mode_refresh.exit.i, %rhs5093.i, %exit79.i
  %ld2.i5126.i = load i64, ptr inttoptr (i64 4466049032 to ptr), align 8
  %cmp22.i = icmp eq i64 %ld2.i5126.i, %ld2.i102.lcssa
  %cmp36.i = icmp sgt i64 %ld2.i81, %g.cycle.2.lcssa
  %or.cond3154 = select i1 %cmp22.i, i1 %cmp36.i, i1 false
  br i1 %or.cond3154, label %body.i428, label %swend

body.i428:                                        ; preds = %loop.i425.preheader, %loop.i425.loopexit
  %g.cycle.13361 = phi i64 [ %g.cycle.2.lcssa, %loop.i425.loopexit ], [ %g.cycle.0, %loop.i425.preheader ]
  %g.time_component_last.13360 = phi i64 [ %g.time_component_last.2.lcssa, %loop.i425.loopexit ], [ %g.time_component_last.0, %loop.i425.preheader ]
  %speed.i.03359 = phi i64 [ %speed.i.1, %loop.i425.loopexit ], [ 1, %loop.i425.preheader ]
  %last_target_speed.i.03358 = phi i64 [ %last_target_speed.i.1, %loop.i425.loopexit ], [ 0, %loop.i425.preheader ]
  %nanos_per_cycle.i.03356 = phi i64 [ %qz5067.i, %loop.i425.loopexit ], [ 0, %loop.i425.preheader ]
  %burst_cycles.i.03355 = phi i64 [ %burst_cycles.i.1, %loop.i425.loopexit ], [ 1, %loop.i425.preheader ]
  %last_time.i.03354 = phi i64 [ %328, %loop.i425.loopexit ], [ 1796127300000000000, %loop.i425.preheader ]
  %orig_start_cycle.i.03353 = phi i64 [ %orig_start_cycle.i.1, %loop.i425.loopexit ], [ %g.cycle.0, %loop.i425.preheader ]
  %original_start_time.i.03352 = phi i64 [ %original_start_time.i.1, %loop.i425.loopexit ], [ 1796127300000000000, %loop.i425.preheader ]
  %ld2.i5119.i = load i64, ptr inttoptr (i64 4466049040 to ptr), align 16
  %mmv.i = tail call i64 @llvm.smax.i64(i64 %ld2.i5119.i, i64 1)
  %cmp46.i.not = icmp eq i64 %mmv.i, %last_target_speed.i.03358
  br i1 %cmp46.i.not, label %ifend56.i, label %then49.i

then49.i:                                         ; preds = %body.i428
  %323 = tail call i64 @clock_gettime()
  %ld2.i5112.i = load i64, ptr inttoptr (i64 4466049040 to ptr), align 16
  %mmv54.i = tail call i64 @llvm.umin.i64(i64 %ld2.i5112.i, i64 10000000000000)
  br label %ifend56.i

ifend56.i:                                        ; preds = %body.i428, %then49.i
  %original_start_time.i.1 = phi i64 [ %323, %then49.i ], [ %original_start_time.i.03352, %body.i428 ]
  %orig_start_cycle.i.1 = phi i64 [ %g.cycle.13361, %then49.i ], [ %orig_start_cycle.i.03353, %body.i428 ]
  %last_time.i.1 = phi i64 [ %323, %then49.i ], [ %last_time.i.03354, %body.i428 ]
  %last_target_speed.i.1 = phi i64 [ %mmv.i, %then49.i ], [ %last_target_speed.i.03358, %body.i428 ]
  %speed.i.1 = phi i64 [ %mmv54.i, %then49.i ], [ %speed.i.03359, %body.i428 ]
  %op60.i = add i64 %g.cycle.13361, %burst_cycles.i.03355
  %mmv64.i = tail call i64 @llvm.smin.i64(i64 %ld2.i81, i64 %op60.i)
  %ld65.i = load i16, ptr inttoptr (i64 4576954509 to ptr), align 1
  %ld70.i435 = load i64, ptr inttoptr (i64 4576954517 to ptr), align 1
  %ld72.i = load i32, ptr inttoptr (i64 4576954526 to ptr), align 2
  %cmp82.i3332 = icmp slt i64 %g.cycle.13361, %mmv64.i, !annotation !6
  br i1 %cmp82.i3332, label %body78.i, label %exit79.i, !annotation !6

body78.i:                                         ; preds = %ifend56.i, %ifend5041.i
  %g.cycle.23336 = phi i64 [ %op5043.i, %ifend5041.i ], [ %g.cycle.13361, %ifend56.i ]
  %g.time_component_last.23335 = phi i64 [ %mmv94.i, %ifend5041.i ], [ %g.time_component_last.13360, %ifend56.i ]
  %__stv_2206.i.03334 = phi i32 [ %cnd4160.i.v, %ifend5041.i ], [ %ld72.i, %ifend56.i ]
  %__stv_2189.i.03333 = phi i16 [ %spec.select, %ifend5041.i ], [ %ld65.i, %ifend56.i ]
  %op89.i = sub i64 %g.cycle.23336, %g.cycle.13361, !annotation !6
  %op91.i = mul i64 %op89.i, %nanos_per_cycle.i.03356, !annotation !6
  %op92.i = add i64 %op91.i, %last_time.i.1, !annotation !6
  %mmv94.i = tail call i64 @llvm.umax.i64(i64 %g.time_component_last.23335, i64 %op92.i), !annotation !6
  %op140.i = add i32 %__stv_2206.i.03334, 4
  %324 = and i32 %__stv_2206.i.03334, 536870911, !annotation !6
  %op211.i = zext nneg i32 %324 to i64, !annotation !6
  %pa.i1088 = add nuw nsw i64 %op211.i, 5263640576, !annotation !6
  %p213.i = inttoptr i64 %pa.i1088 to ptr, !annotation !6
  %ld214.i = load i32, ptr %p213.i, align 1, !annotation !6
  %z259.i = zext i32 %ld214.i to i64, !annotation !6
  %cmp280.i = icmp sgt i32 %ld214.i, -1, !annotation !6
  %t288.i = select i1 %cmp280.i, i24 0, i24 1048575, !annotation !6
  %325 = and i32 %ld214.i, 127
  %cmp352.i = icmp ne i32 %325, 103, !annotation !6
  %326 = and i32 %ld214.i, 111, !annotation !6
  %327 = icmp ne i32 %326, 3, !annotation !6
  %op372.i3115.not = and i1 %cmp352.i, %327, !annotation !6
  br i1 %op372.i3115.not, label %then386.i, label %next387.i, !annotation !6

exit79.i:                                         ; preds = %ifend5041.i, %ifend56.i
  %__stv_2189.i.0.lcssa = phi i16 [ %ld65.i, %ifend56.i ], [ %spec.select, %ifend5041.i ]
  %__stv_2197.i.0.lcssa = phi i64 [ %ld70.i435, %ifend56.i ], [ %__stv_2197.i.1, %ifend5041.i ]
  %__stv_2206.i.0.lcssa = phi i32 [ %ld72.i, %ifend56.i ], [ %cnd4160.i.v, %ifend5041.i ]
  %g.time_component_last.2.lcssa = phi i64 [ %g.time_component_last.13360, %ifend56.i ], [ %mmv94.i, %ifend5041.i ]
  %g.cycle.2.lcssa = phi i64 [ %g.cycle.13361, %ifend56.i ], [ %mmv64.i, %ifend5041.i ]
  store i16 %__stv_2189.i.0.lcssa, ptr inttoptr (i64 4576954509 to ptr), align 1
  store i64 %__stv_2197.i.0.lcssa, ptr inttoptr (i64 4576954517 to ptr), align 1
  store i32 %__stv_2206.i.0.lcssa, ptr inttoptr (i64 4576954526 to ptr), align 2
  store i64 %g.cycle.2.lcssa, ptr inttoptr (i64 4466065408 to ptr), align 16384
  %328 = tail call i64 @clock_gettime()
  %op5061.i = sub i64 %328, %last_time.i.1
  %bz5064.i = icmp eq i64 %burst_cycles.i.03355, 0
  %sb5065.i = tail call i64 @llvm.umax.i64(i64 %burst_cycles.i.03355, i64 1)
  %q5066.i = udiv i64 %op5061.i, %sb5065.i
  %qz5067.i = select i1 %bz5064.i, i64 0, i64 %q5066.i
  %cmp5071.i = icmp ugt i64 %op5061.i, 33000000
  %op5077.i = add i64 %burst_cycles.i.03355, -1
  %mmv5079.i = tail call i64 @llvm.smax.i64(i64 %op5077.i, i64 1)
  %op5082.i = add i64 %burst_cycles.i.03355, 1
  %burst_cycles.i.1 = select i1 %cmp5071.i, i64 %mmv5079.i, i64 %op5082.i
  %q.i1144.pn.in3342 = sub i64 %328, %original_start_time.i.1
  %q.i1144.pn3343 = udiv i64 %q.i1144.pn.in3342, 1000000
  %q6.i1148.pn.in3344 = mul i64 %q.i1144.pn3343, %speed.i.1
  %q6.i1148.pn3345 = udiv i64 %q6.i1148.pn.in3344, 1000000
  %run_target_cycle.i.03346 = add i64 %q6.i1148.pn3345, %orig_start_cycle.i.1
  %cmp5090.i3347 = icmp sgt i64 %g.cycle.2.lcssa, %run_target_cycle.i.03346
  br i1 %cmp5090.i3347, label %rhs5093.i, label %loop.i425.loopexit

then386.i:                                        ; preds = %body78.i
  switch i32 %325, label %then436.i [
    i32 99, label %next412.i
    i32 35, label %next437.i
  ]

next387.i:                                        ; preds = %body78.i
  %z839.i499 = zext nneg i24 %t288.i to i32
  %op847.i = tail call i32 @llvm.fshl.i32(i32 %z839.i499, i32 %ld214.i, i32 12)
  br label %ifend824.i, !annotation !6

next412.i:                                        ; preds = %then386.i
  %329 = lshr i32 %ld214.i, 7
  %shl759.i = and i32 %329, 30
  %330 = lshr i32 %ld214.i, 20
  %shl770.i = and i32 %330, 2016
  %op774.i = or disjoint i32 %shl759.i, %shl770.i
  %331 = shl i32 %ld214.i, 4, !annotation !6
  %332 = and i32 %331, 2048, !annotation !6
  %op785.i = or disjoint i32 %op774.i, %332
  %z788.i = zext nneg i24 %t288.i to i32
  %shl792.i = shl nuw i32 %z788.i, 12
  %op796.i = or disjoint i32 %op785.i, %shl792.i
  br label %ifend824.i, !annotation !6

then436.i:                                        ; preds = %then386.i
  %333 = and i32 %ld214.i, 95, !annotation !6
  %op472.i3116.not = icmp eq i32 %333, 23, !annotation !6
  br i1 %op472.i3116.not, label %next487.i, label %then486.i, !annotation !6

next437.i:                                        ; preds = %then386.i
  %shr671.i = lshr i32 %ld214.i, 7
  %t675.i = and i32 %shr671.i, 31
  %334 = lshr i32 %ld214.i, 20
  %shl685.i = and i32 %334, 4064
  %op689.i = or disjoint i32 %t675.i, %shl685.i
  %z695.i = zext nneg i24 %t288.i to i32
  %shl699.i = shl nuw i32 %z695.i, 12
  %op703.i = or disjoint i32 %shl699.i, %op689.i
  br label %ifend824.i, !annotation !6

then486.i:                                        ; preds = %then436.i
  %cmp496.i.not = icmp eq i32 %325, 111, !annotation !6
  br i1 %cmp496.i.not, label %next512.i, label %ifend824.i, !annotation !6

next487.i:                                        ; preds = %then436.i
  %shr620.i = and i32 %ld214.i, -4096
  br label %ifend824.i, !annotation !6

next512.i:                                        ; preds = %then486.i
  %335 = lshr i32 %ld214.i, 20, !annotation !6
  %336 = and i32 %335, 2046, !annotation !6
  %337 = lshr i32 %ld214.i, 9
  %shl561.i = and i32 %337, 2048
  %z568.i = and i32 %ld214.i, 1044480
  %z582.i = select i1 %cmp280.i, i32 0, i32 -1048576
  %op565.i = or disjoint i32 %336, %z568.i
  %op576.i = or disjoint i32 %op565.i, %shl561.i
  %op590.i = or disjoint i32 %op576.i, %z582.i
  br label %ifend824.i, !annotation !6

ifend824.i:                                       ; preds = %next412.i, %next487.i, %then486.i, %next512.i, %next437.i, %next387.i
  %vid664.i.0 = phi i32 [ %op847.i, %next387.i ], [ %op796.i, %next412.i ], [ %op703.i, %next437.i ], [ %shr620.i, %next487.i ], [ %op590.i, %next512.i ], [ 0, %then486.i ]
  %z872.i = zext i32 %vid664.i.0 to i64, !annotation !6
  %op892.i.narrow = add i32 %vid664.i.0, %__stv_2206.i.03334, !annotation !6
  %shr994.i.mask = and i64 %z259.i, 4261412864, !annotation !6
  %cmp1013.i = icmp eq i64 %shr994.i.mask, 33554432, !annotation !6
  %338 = and i64 %z259.i, 1040187392, !annotation !6
  %cmp1028.i = icmp eq i64 %338, 0, !annotation !6
  %shr1046.i = lshr i64 %z259.i, 12, !annotation !6
  %t1050.i = and i64 %shr1046.i, 7
  %shr1098.i = lshr i64 %z259.i, 13, !annotation !6
  %t1104.i = and i64 %shr1098.i, 1
  %cmp1188.i = icmp eq i32 %325, 51, !annotation !6
  %op1201.i3117 = and i1 %cmp1188.i, %cmp1013.i, !annotation !6
  %cmp1231.i = icmp eq i32 %325, 3, !annotation !6
  %op1243.i3118 = or i1 %cmp1231.i, %op1201.i3117, !annotation !6
  %cmp1256.i = icmp eq i32 %325, 35, !annotation !6
  %op1269.i3134 = or i1 %cmp1256.i, %cmp1231.i, !annotation !6
  %op1269.i = zext i1 %op1269.i3134 to i64, !annotation !6
  %339 = and i32 %ld214.i, 95, !annotation !6
  %op1332.i3119 = icmp eq i32 %339, 23, !annotation !6
  %op1343.i3120 = or i1 %op1332.i3119, %op1243.i3118, !annotation !6
  %cmp1378.i = icmp samesign ult i32 %325, 32, !annotation !6
  %t1394.i = select i1 %cmp1378.i, i32 %op892.i.narrow, i32 %vid664.i.0, !annotation !6
  %vid1894.i388.0 = select i1 %op1332.i3119, i32 %t1394.i, i32 0
  %cmp1417.i = icmp eq i32 %325, 111, !annotation !6
  %cmp1430.i = icmp eq i32 %325, 103, !annotation !6
  %op1443.i3121 = or i1 %cmp1430.i, %cmp1417.i, !annotation !6
  %op1454.i3122 = or i1 %op1443.i3121, %op1343.i3120, !annotation !6
  %vid1894.i388.1 = select i1 %op1443.i3121, i32 %op140.i, i32 %vid1894.i388.0
  %cmp1497.i = icmp eq i32 %325, 99, !annotation !6
  %vid1571.i386.0 = select i1 %cmp1497.i, i32 %op892.i.narrow, i32 0
  %op1546.i3123 = and i1 %cmp1188.i, %cmp1028.i, !annotation !6
  %cmp1558.i = icmp eq i32 %325, 19, !annotation !6
  %op1571.i3124 = or i1 %cmp1558.i, %op1546.i3123, !annotation !6
  %op1582.i3125 = or i1 %op1571.i3124, %op1454.i3122, !annotation !6
  %340 = lshr i64 %z259.i, 5, !annotation !6
  %t1605.i = and i64 %340, 124
  %cmp1610.i = icmp ne i64 %t1605.i, 0, !annotation !6
  %op1632.i3126 = and i1 %cmp1610.i, %op1582.i3125, !annotation !6
  %341 = lshr i64 %z259.i, 18, !annotation !6
  %t1663.i = and i64 %341, 124
  %pa1671.i = sub nuw nsw i64 5139990780, %t1663.i, !annotation !6
  %p1672.i = inttoptr i64 %pa1671.i to ptr, !annotation !6
  %ld1673.i1012 = load i32, ptr %p1672.i, align 4, !annotation !6
  %cmp1725.i = icmp eq i64 %t1104.i, 0, !annotation !6
  %342 = and i64 %z259.i, 4096, !annotation !6
  %cmp1757.i = icmp eq i64 %342, 0, !annotation !6
  %cnd1773.i.v.v = select i1 %cmp1757.i, i32 255, i32 65535
  %cnd1773.i.v = select i1 %cmp1725.i, i32 %cnd1773.i.v.v, i32 -1
  %vid1002.i.0 = and i32 %ld1673.i1012, %cnd1773.i.v
  %z1798.i = zext i32 %vid1002.i.0 to i64, !annotation !6
  %shr1807.i = lshr i64 %z1798.i, 31, !annotation !6
  %t1825.i = xor i64 %shr1807.i, -1
  %shr1838.i = lshr i64 %z1798.i, 29, !annotation !6
  %m1847.i = and i32 %vid1002.i.0, 536870911
  %neg.i609 = sub i32 0, %ld1673.i1012
  %343 = and i64 %z259.i, 1073741824, !annotation !6
  %cmp1874.i = icmp eq i64 %343, 0, !annotation !6
  %t1890.i611 = select i1 %cmp1874.i, i32 %ld1673.i1012, i32 %neg.i609, !annotation !6
  %t1918.i = and i64 %shr1098.i, 124
  %pa1926.i = sub nuw nsw i64 5139990780, %t1918.i, !annotation !6
  %p1927.i = inttoptr i64 %pa1926.i to ptr, !annotation !6
  %ld1928.i = load i32, ptr %p1927.i, align 4, !annotation !6
  br i1 %op1201.i3117, label %then1974.i, label %ifend2631.i, !annotation !6

then1974.i:                                       ; preds = %ifend824.i
  %z1860.i = zext i32 %ld1673.i1012 to i64, !annotation !6
  %z1995.i = and i64 %shr1046.i, 1, !annotation !6
  %cmp2001.i = icmp eq i64 %z1995.i, 0, !annotation !6
  %t2047.i = tail call i32 @llvm.abs.i32(i32 %ld1673.i1012, i1 false), !annotation !6
  %vid968.i.0 = select i1 %cmp2001.i, i32 %t2047.i, i32 %ld1673.i1012
  %cnd2114.i.v = tail call i32 @llvm.abs.i32(i32 %ld1928.i, i1 false)
  %vid1206.i.0 = select i1 %cmp2001.i, i32 %cnd2114.i.v, i32 %ld1928.i
  %shr2147.i = lshr i64 %z1860.i, 31, !annotation !6
  %z2153.i = zext i32 %ld1928.i to i64
  %shr2156.i = lshr i64 %z2153.i, 31, !annotation !6
  %344 = and i64 %z259.i, 16384, !annotation !6
  %cmp2304.i = icmp eq i64 %344, 0, !annotation !6
  br i1 %cmp2304.i, label %then2307.i, label %next2308.i, !annotation !6

then2307.i:                                       ; preds = %then1974.i
  %cmp2265.i = icmp eq i64 %z1995.i, %t1104.i, !annotation !6
  %.neg3129 = mul nuw nsw i64 %shr2156.i, -4294967296, !annotation !6
  %op2284.i = select i1 %cmp2265.i, i64 0, i64 %.neg3129
  %vid1134.i.0 = or disjoint i64 %op2284.i, %z2153.i
  %t2169.i = xor i64 %t1104.i, 1
  %op2218.i = and i64 %t2169.i, %shr1046.i, !annotation !6
  %cmp2239.i = icmp eq i64 %op2218.i, 0, !annotation !6
  %.neg = mul nuw nsw i64 %shr2147.i, -4294967296, !annotation !6
  %op2258.i = select i1 %cmp2239.i, i64 0, i64 %.neg
  %vid936.i.0 = or disjoint i64 %op2258.i, %z1860.i
  %op2311.i = mul i64 %vid1134.i.0, %vid936.i.0, !annotation !6
  %op2320.i = or i64 %z1995.i, %t1104.i, !annotation !6
  %shr2329.i976 = lshr i64 %op2311.i, 32, !annotation !6
  %cmp2342.i = icmp eq i64 %op2320.i, 0, !annotation !6
  %cnd2356.i = select i1 %cmp2342.i, i64 %op2311.i, i64 %shr2329.i976
  %t2358.i980 = trunc i64 %cnd2356.i to i32, !annotation !6
  br label %ifend2631.i.thread, !annotation !6

next2308.i:                                       ; preds = %then1974.i
  %345 = trunc nuw nsw i64 %z1995.i to i8, !annotation !6
  %t2384.i = xor i8 %345, 1, !annotation !6
  br i1 %cmp1725.i, label %then2395.i, label %next2396.i, !annotation !6

then2395.i:                                       ; preds = %next2308.i
  %cmp2401.i.not = icmp eq i32 %ld1673.i1012, 0, !annotation !6
  br i1 %cmp2401.i.not, label %ifend2631.i.thread, label %then2416.i, !annotation !6

next2396.i:                                       ; preds = %next2308.i
  %bz2555.i = icmp eq i32 %vid968.i.0, 0, !annotation !6
  %narrow3130 = tail call i32 @llvm.umax.i32(i32 %vid968.i.0, i32 1), !annotation !6
  %346 = urem i32 %vid1206.i.0, %narrow3130, !annotation !6
  %rz.i926.v = select i1 %bz2555.i, i32 %vid1206.i.0, i32 %346, !annotation !6
  %neg2569.i = sub i32 0, %rz.i926.v
  %347 = zext nneg i8 %t2384.i to i64, !annotation !6
  %z2587.i = and i64 %shr2156.i, %347, !annotation !6
  %cmp2593.i = icmp eq i64 %z2587.i, 0, !annotation !6
  %cnd2607.i.v = select i1 %cmp2593.i, i32 %rz.i926.v, i32 %neg2569.i
  br label %ifend2631.i.thread, !annotation !6

then2416.i:                                       ; preds = %then2395.i
  %348 = udiv i32 %vid1206.i.0, %vid968.i.0, !annotation !6
  %op2463.i = xor i64 %shr2156.i, %shr2147.i, !annotation !6
  %neg2471.i = sub i32 0, %348
  %349 = zext nneg i8 %t2384.i to i64, !annotation !6
  %z2489.i = and i64 %op2463.i, %349, !annotation !6
  %cmp2495.i = icmp eq i64 %z2489.i, 0, !annotation !6
  %cnd2509.i.v = select i1 %cmp2495.i, i32 %348, i32 %neg2471.i
  br label %ifend2631.i.thread, !annotation !6

ifend2631.i.thread:                               ; preds = %next2396.i, %then2395.i, %then2416.i, %then2307.i
  %vid1894.i388.2.ph = phi i32 [ -1, %then2395.i ], [ %cnd2509.i.v, %then2416.i ], [ %cnd2607.i.v, %next2396.i ], [ %t2358.i980, %then2307.i ]
  %op2659.i3175 = add nuw nsw i64 %z2153.i, %z872.i, !annotation !6
  br label %ifend2717.i

ifend2631.i:                                      ; preds = %ifend824.i
  %z2639.i614 = zext i32 %ld1928.i to i64, !annotation !6
  %op2659.i = add nuw nsw i64 %z2639.i614, %z872.i, !annotation !6
  switch i32 %325, label %ifend2717.i [
    i32 35, label %then2677.i
    i32 3, label %then2677.i
  ]

then2677.i:                                       ; preds = %ifend2631.i, %ifend2631.i
  %350 = and i64 %op2659.i, 4294967295, !annotation !6
  br label %ifend2717.i, !annotation !6

ifend2717.i:                                      ; preds = %ifend2631.i.thread, %ifend2631.i, %then2677.i
  %op2659.i3177 = phi i64 [ %op2659.i, %then2677.i ], [ %op2659.i, %ifend2631.i ], [ %op2659.i3175, %ifend2631.i.thread ]
  %vid1894.i388.23176 = phi i32 [ %vid1894.i388.1, %then2677.i ], [ %vid1894.i388.1, %ifend2631.i ], [ %vid1894.i388.2.ph, %ifend2631.i.thread ]
  %vid1311.i371.0 = phi i64 [ %350, %then2677.i ], [ 0, %ifend2631.i ], [ 0, %ifend2631.i.thread ]
  %cmp2754.i = icmp eq i64 %vid1311.i371.0, 4294836232, !annotation !6
  %cmp2767.i = icmp eq i64 %vid1311.i371.0, 4294836240, !annotation !6
  %z2782.i = zext i1 %cmp2767.i to i64, !annotation !6
  %op2786.i = and i64 %shr1807.i, %z2782.i, !annotation !6
  %cmp2794.i.not = icmp eq i64 %op2786.i, 0, !annotation !6
  br i1 %cmp2794.i.not, label %ifend2812.i, label %then2797.i, !annotation !6

then2797.i:                                       ; preds = %ifend2717.i
  %z2800.i = shl nuw nsw i64 %shr1838.i, 3, !annotation !6
  %op2805.i = and i64 %z2800.i, 24, !annotation !6
  %pa2806.i = add nuw nsw i64 %op2805.i, 4576954397, !annotation !6
  %p2807.i = inttoptr i64 %pa2806.i to ptr, !annotation !6
  %z2809.i = zext nneg i32 %m1847.i to i64, !annotation !6
  store i64 %z2809.i, ptr %p2807.i, align 1, !annotation !6
  br label %ifend2812.i, !annotation !6

ifend2812.i:                                      ; preds = %ifend2717.i, %then2797.i
  %op2821.i = and i64 %z2782.i, %t1825.i, !annotation !6
  %cmp2829.i.not = icmp eq i64 %op2821.i, 0, !annotation !6
  br i1 %cmp2829.i.not, label %ifend2847.i, label %then2832.i, !annotation !6

then2832.i:                                       ; preds = %ifend2812.i
  %t1842.i605 = shl nuw nsw i64 %shr1838.i, 3, !annotation !6
  %op2840.i = and i64 %t1842.i605, 24, !annotation !6
  %pa2841.i = add nuw nsw i64 %op2840.i, 4576954285, !annotation !6
  %p2842.i = inttoptr i64 %pa2841.i to ptr, !annotation !6
  %z2844.i = zext nneg i32 %m1847.i to i64, !annotation !6
  store i64 %z2844.i, ptr %p2842.i, align 1, !annotation !6
  br label %ifend2847.i, !annotation !6

ifend2847.i:                                      ; preds = %ifend2812.i, %then2832.i
  %cmp2856.i = icmp eq i64 %vid1311.i371.0, 4294836236, !annotation !6
  %t2876.i = trunc i32 %vid1002.i.0 to i16, !annotation !6
  %spec.select = select i1 %cmp2754.i, i16 %t2876.i, i16 %__stv_2189.i.03333
  %ld2881.i633 = load i16, ptr inttoptr (i64 4467560496 to ptr), align 16, !annotation !6
  %351 = and i16 %ld2881.i633, 4095, !annotation !6
  %ld2890.i634 = load i16, ptr inttoptr (i64 4467560498 to ptr), align 2
  %352 = and i16 %ld2890.i634, 4095, !annotation !6
  %z2899.i = zext nneg i16 %351 to i64, !annotation !6
  %z2902.i = zext nneg i16 %352 to i64, !annotation !6
  %cmp2906.i.not = icmp eq i16 %351, %352, !annotation !6
  br i1 %cmp2856.i, label %then2917.i, label %next2918.i, !annotation !6

then2917.i:                                       ; preds = %ifend2847.i
  br i1 %cmp2906.i.not, label %ifend2974.i, label %then2923.i, !annotation !6

next2918.i:                                       ; preds = %ifend2847.i
  %shl3028.i641 = select i1 %cmp2906.i.not, i64 0, i64 1099511627776, !annotation !6
  br label %ifend3009.i, !annotation !6

then2923.i:                                       ; preds = %then2917.i
  %op2930.i = add nuw nsw i64 %z2899.i, 8, !annotation !6
  %t2934.i = trunc nuw nsw i64 %op2930.i to i16, !annotation !6
  store i16 %t2934.i, ptr inttoptr (i64 4467560496 to ptr), align 16, !annotation !6
  %pa2938.i = add nuw nsw i64 %z2899.i, 4467556400, !annotation !6
  %p2939.i = inttoptr i64 %pa2938.i to ptr, !annotation !6
  %ld2940.i = load i8, ptr %p2939.i, align 1, !annotation !6
  %pa2950.i = add nuw nsw i64 %z2899.i, 4467556401, !annotation !6
  %p2951.i = inttoptr i64 %pa2950.i to ptr, !annotation !6
  %ld2952.i = load i32, ptr %p2951.i, align 1, !annotation !6
  %cmp2969.i.not = icmp eq i64 %op2930.i, %z2902.i, !annotation !6
  %353 = zext i8 %ld2940.i to i64, !annotation !6
  %354 = zext i32 %ld2952.i to i64, !annotation !6
  %355 = select i1 %cmp2969.i.not, i64 0, i64 1099511627776, !annotation !6
  br label %ifend2974.i, !annotation !6

ifend2974.i:                                      ; preds = %then2917.i, %then2923.i
  %is_new_value_33.i.0.in = phi i64 [ %355, %then2923.i ], [ 0, %then2917.i ]
  %event_type.i.0 = phi i64 [ %353, %then2923.i ], [ 255, %then2917.i ]
  %event_value.i.0 = phi i64 [ %354, %then2923.i ], [ 4294967295, %then2917.i ]
  %shl3003.i = shl nuw nsw i64 %event_type.i.0, 32, !annotation !6
  %op3004.i = or disjoint i64 %shl3003.i, %is_new_value_33.i.0.in
  %op3008.i = or disjoint i64 %op3004.i, %event_value.i.0
  %356 = and i64 %event_value.i.0, 16777215, !annotation !6
  %357 = shl nuw nsw i64 %event_type.i.0, 24, !annotation !6
  %358 = or disjoint i64 %356, %357
  %359 = trunc nuw i64 %358 to i32, !annotation !6
  br label %ifend3009.i, !annotation !6

ifend3009.i:                                      ; preds = %ifend2974.i, %next2918.i
  %__stv_2197.i.1 = phi i64 [ %op3008.i, %ifend2974.i ], [ %shl3028.i641, %next2918.i ]
  %vid1348.i.0 = phi i32 [ %359, %ifend2974.i ], [ 0, %next2918.i ]
  %360 = and i64 %vid1311.i371.0, 4294901760, !annotation !6
  %op3050.i3133.not = icmp eq i64 %360, 4294836224, !annotation !6
  %t3076.i = and i64 %shr1046.i, 3
  %shl3086.i = select i1 %cmp1256.i, i64 4, i64 0, !annotation !6
  %op3090.i = or disjoint i64 %t3076.i, %shl3086.i
  %shl3105.i = shl nuw nsw i64 %op1269.i, %op3090.i, !annotation !6
  %vid1394.i.0 = select i1 %op3050.i3133.not, i64 0, i64 %shl3105.i
  %361 = and i64 %vid1394.i.0, 4, !annotation !6
  %cmp3143.i.not = icmp eq i64 %361, 0, !annotation !6
  br i1 %cmp3143.i.not, label %ifend3204.i, label %then3146.i, !annotation !6

then3146.i:                                       ; preds = %ifend3009.i
  %cmp3157.i = icmp samesign ult i64 %vid1311.i371.0, 4294901760, !annotation !6
  br i1 %cmp3157.i, label %t_then3160.i, label %t_else3161.i, !annotation !6

t_then3160.i:                                     ; preds = %then3146.i
  %op3152.i = and i64 %vid1311.i371.0, 536870911, !annotation !6
  %pa3164.i = add nuw nsw i64 %op3152.i, 5263640576, !annotation !6
  %p3165.i = inttoptr i64 %pa3164.i to ptr, !annotation !6
  %ld3166.i = load i32, ptr %p3165.i, align 1, !annotation !6
  br label %ifend3204.i, !annotation !6

t_else3161.i:                                     ; preds = %then3146.i
  %362 = tail call i64 @tc_mods_mmio_read(i64 5263640576, i64 536870912, i64 %vid1311.i371.0), !annotation !6
  %363 = trunc i64 %362 to i32, !annotation !6
  br label %ifend3204.i, !annotation !6

ifend3204.i:                                      ; preds = %t_then3160.i, %t_else3161.i, %ifend3009.i
  %vid1409.i369.0 = phi i32 [ 0, %ifend3009.i ], [ %ld3166.i, %t_then3160.i ], [ %363, %t_else3161.i ]
  %t3214.i = and i64 %vid1394.i.0, 1
  %cmp3219.i.not = icmp eq i64 %t3214.i, 0, !annotation !6
  br i1 %cmp3219.i.not, label %ifend3265.i, label %then3222.i, !annotation !6

then3222.i:                                       ; preds = %ifend3204.i
  %op3228.i = and i64 %vid1311.i371.0, 536870911, !annotation !6
  %pa3230.i = add nuw nsw i64 %op3228.i, 5263640576, !annotation !6
  %p3231.i = inttoptr i64 %pa3230.i to ptr, !annotation !6
  %ld3232.i = load i8, ptr %p3231.i, align 1, !annotation !6
  %364 = zext i8 %ld3232.i to i32, !annotation !6
  %op3246.i3135 = or i32 %vid1409.i369.0, %364, !annotation !6
  br label %ifend3265.i, !annotation !6

ifend3265.i:                                      ; preds = %ifend3204.i, %then3222.i
  %vid1409.i369.1 = phi i32 [ %op3246.i3135, %then3222.i ], [ %vid1409.i369.0, %ifend3204.i ]
  %365 = and i64 %vid1394.i.0, 2, !annotation !6
  %cmp3306.i.not = icmp eq i64 %365, 0, !annotation !6
  br i1 %cmp3306.i.not, label %ifend3352.i, label %then3309.i, !annotation !6

then3309.i:                                       ; preds = %ifend3265.i
  %op3315.i = and i64 %vid1311.i371.0, 536870911, !annotation !6
  %pa3317.i = add nuw nsw i64 %op3315.i, 5263640576, !annotation !6
  %p3318.i852 = inttoptr i64 %pa3317.i to ptr, !annotation !6
  %ld3319.i853 = load i16, ptr %p3318.i852, align 1, !annotation !6
  %366 = zext i16 %ld3319.i853 to i32, !annotation !6
  %op3333.i3136 = or i32 %vid1409.i369.1, %366, !annotation !6
  br label %ifend3352.i, !annotation !6

ifend3352.i:                                      ; preds = %ifend3265.i, %then3309.i
  %vid1409.i369.2 = phi i32 [ %op3333.i3136, %then3309.i ], [ %vid1409.i369.1, %ifend3265.i ]
  %367 = and i64 %vid1394.i.0, 16, !annotation !6
  %c3358.i.not = icmp eq i64 %367, 0, !annotation !6
  br i1 %c3358.i.not, label %ifend3374.i, label %then3359.i, !annotation !6

then3359.i:                                       ; preds = %ifend3352.i
  %op3365.i = and i64 %vid1311.i371.0, 536870911, !annotation !6
  %pa3366.i = add nuw nsw i64 %op3365.i, 5263640576, !annotation !6
  %p3367.i = inttoptr i64 %pa3366.i to ptr, !annotation !6
  %t3373.i = trunc i32 %ld1673.i1012 to i8, !annotation !6
  store i8 %t3373.i, ptr %p3367.i, align 1, !annotation !6
  br label %ifend3374.i, !annotation !6

ifend3374.i:                                      ; preds = %ifend3352.i, %then3359.i
  %368 = and i64 %vid1394.i.0, 32, !annotation !6
  %c3380.i.not = icmp eq i64 %368, 0, !annotation !6
  br i1 %c3380.i.not, label %ifend3399.i, label %then3381.i, !annotation !6

then3381.i:                                       ; preds = %ifend3374.i
  %op3387.i = and i64 %vid1311.i371.0, 536870911, !annotation !6
  %pa3388.i = add nuw nsw i64 %op3387.i, 5263640576, !annotation !6
  %p3389.i = inttoptr i64 %pa3388.i to ptr, !annotation !6
  store i16 %t2876.i, ptr %p3389.i, align 1, !annotation !6
  store i16 0, ptr inttoptr (i64 5800511488 to ptr), align 2048, !annotation !6
  br label %ifend3399.i, !annotation !6

ifend3399.i:                                      ; preds = %ifend3374.i, %then3381.i
  %369 = and i64 %vid1394.i.0, 64, !annotation !6
  %c3405.i.not = icmp eq i64 %369, 0, !annotation !6
  br i1 %c3405.i.not, label %ifend3440.i, label %then3406.i, !annotation !6

then3406.i:                                       ; preds = %ifend3399.i
  %cmp3412.i = icmp samesign ult i64 %vid1311.i371.0, 4294901760, !annotation !6
  br i1 %cmp3412.i, label %then3415.i, label %next3416.i, !annotation !6

then3415.i:                                       ; preds = %then3406.i
  %op3421.i = and i64 %vid1311.i371.0, 536870911, !annotation !6
  %pa3422.i = add nuw nsw i64 %op3421.i, 5263640576, !annotation !6
  %p3423.i = inttoptr i64 %pa3422.i to ptr, !annotation !6
  store i32 %vid1002.i.0, ptr %p3423.i, align 1, !annotation !6
  store i32 0, ptr inttoptr (i64 5800511488 to ptr), align 2048, !annotation !6
  br label %ifend3440.i, !annotation !6

next3416.i:                                       ; preds = %then3406.i
  tail call void @tc_mods_mmio_write(i64 5263640576, i64 536870912, i64 %vid1311.i371.0, i64 %z1798.i), !annotation !6
  br label %ifend3440.i, !annotation !6

ifend3440.i:                                      ; preds = %then3415.i, %next3416.i, %ifend3399.i
  br i1 %cmp1231.i, label %then3448.i, label %ifend3855.i674, !annotation !6

then3448.i:                                       ; preds = %ifend3440.i
  %shr3454.i = lshr i64 %t1050.i, 2, !annotation !6
  %t3475.i = xor i64 %shr3454.i, 1
  %370 = lshr i32 %vid1409.i369.2, 15, !annotation !6
  %371 = lshr i32 %vid1409.i369.2, 7
  %372 = and i32 %371, 1, !annotation !6
  %z3507.i = zext nneg i32 %372 to i64, !annotation !6
  %op3514.i = and i64 %t3475.i, %z3507.i, !annotation !6
  %cmp3545.i = icmp eq i64 %op3514.i, 0, !annotation !6
  %cnd3555.i = select i1 %cmp3545.i, i32 0, i32 -256
  br i1 %cmp1725.i, label %then3568.i, label %ifend3701.i, !annotation !6

then3568.i:                                       ; preds = %then3448.i
  br i1 %cmp1757.i, label %then3580.i, label %next3581.i, !annotation !6

then3580.i:                                       ; preds = %then3568.i
  %373 = and i32 %vid1409.i369.2, 255, !annotation !6
  %op3605.i = or disjoint i32 %cnd3555.i, %373
  br label %ifend3701.i, !annotation !6

next3581.i:                                       ; preds = %then3568.i
  %374 = and i32 %vid1409.i369.2, 65535, !annotation !6
  %375 = trunc nuw nsw i64 %t3475.i to i32, !annotation !6
  %376 = and i32 %370, %375, !annotation !6
  %377 = mul nuw nsw i32 %376, -65536, !annotation !6
  %t3645.i = or disjoint i32 %377, %374
  br label %ifend3701.i, !annotation !6

ifend3701.i:                                      ; preds = %then3448.i, %next3581.i, %then3580.i
  %vid1513.i367.0 = phi i32 [ %t3645.i, %next3581.i ], [ %vid1409.i369.2, %then3448.i ], [ %op3605.i, %then3580.i ]
  %378 = xor i1 %op1443.i3121, true
  br i1 %op3050.i3133.not, label %then3727.i, label %ifend4132.i, !annotation !6

then3727.i:                                       ; preds = %ifend3701.i
  %379 = and i64 %vid1311.i371.0, 8, !annotation !6
  %cmp3745.i = icmp eq i64 %379, 0, !annotation !6
  %380 = shl nuw nsw i64 %vid1311.i371.0, 3
  %381 = and i64 %380, 32
  %cnd3791.i = lshr i64 %mmv94.i, %381
  %t3793.i = trunc i64 %cnd3791.i to i32, !annotation !6
  %vid1382.i.0 = select i1 %cmp3745.i, i32 %t3793.i, i32 %vid1348.i.0
  br label %ifend4132.i, !annotation !6

ifend3855.i674:                                   ; preds = %ifend3440.i
  switch i32 %325, label %ifend3957.i [
    i32 111, label %then3901.i
    i32 103, label %then3901.i
  ]

then3901.i:                                       ; preds = %ifend3855.i674, %ifend3855.i674
  %382 = trunc i64 %op2659.i3177 to i32, !annotation !6
  %383 = and i32 %382, -2, !annotation !6
  %t3949.i = select i1 %cmp1417.i, i32 %op892.i.narrow, i32 %383, !annotation !6
  %384 = xor i1 %op1443.i3121, true, !annotation !6
  br label %ifend4132.i, !annotation !6

ifend3957.i:                                      ; preds = %ifend3855.i674
  %385 = xor i1 %op1443.i3121, true, !annotation !6
  br i1 %cmp1497.i, label %then3971.i, label %ifend4132.i, !annotation !6

then3971.i:                                       ; preds = %ifend3957.i
  %386 = and i64 %z259.i, 16384, !annotation !6
  %cmp4022.i = icmp eq i64 %386, 0, !annotation !6
  %387 = trunc i64 %shr1046.i to i1, !annotation !6
  %388 = icmp ne i32 %ld1928.i, %ld1673.i1012, !annotation !6
  %389 = icmp sge i32 %ld1928.i, %ld1673.i1012, !annotation !6
  %390 = icmp uge i32 %ld1928.i, %ld1673.i1012, !annotation !6
  %391 = select i1 %cmp1725.i, i1 %389, i1 %390, !annotation !6
  %392 = select i1 %cmp4022.i, i1 %388, i1 %391, !annotation !6
  %393 = xor i1 %392, %387, !annotation !6
  br label %ifend4132.i, !annotation !6

ifend4132.i:                                      ; preds = %then3727.i, %ifend3701.i, %then3901.i, %ifend3957.i, %then3971.i
  %vid1571.i386.13183 = phi i32 [ %op892.i.narrow, %then3971.i ], [ 0, %ifend3957.i ], [ %t3949.i, %then3901.i ], [ %vid1571.i386.0, %ifend3701.i ], [ %vid1571.i386.0, %then3727.i ]
  %vid1894.i388.331793182 = phi i32 [ %vid1894.i388.23176, %then3971.i ], [ %vid1894.i388.23176, %ifend3957.i ], [ %vid1894.i388.23176, %then3901.i ], [ %vid1513.i367.0, %ifend3701.i ], [ %vid1382.i.0, %then3727.i ]
  %vid1614.i387.1 = phi i1 [ %393, %then3971.i ], [ %385, %ifend3957.i ], [ %384, %then3901.i ], [ %378, %ifend3701.i ], [ %378, %then3727.i ]
  %cnd4160.i.v = select i1 %vid1614.i387.1, i32 %op140.i, i32 %vid1571.i386.13183
  br i1 %op1571.i3124, label %then4247.i, label %ifend5015.i, !annotation !6

then4247.i:                                       ; preds = %ifend4132.i
  %shr4270.i = lshr i64 %t1050.i, 2, !annotation !6
  br i1 %cmp1558.i, label %next4288.i, label %then4287.i, !annotation !6

then4287.i:                                       ; preds = %then4247.i
  %cmp4296.i = icmp eq i64 %shr4270.i, 0, !annotation !6
  br i1 %cmp4296.i, label %then4299.i, label %next4300.i, !annotation !6

next4288.i:                                       ; preds = %then4247.i
  %394 = and i32 %vid664.i.0, 31
  %cmp4671.i = icmp eq i64 %shr4270.i, 0, !annotation !6
  br i1 %cmp4671.i, label %then4674.i, label %next4675.i, !annotation !6

then4299.i:                                       ; preds = %then4287.i
  br i1 %cmp1725.i, label %then4311.i, label %next4312.i, !annotation !6

next4300.i:                                       ; preds = %then4287.i
  br i1 %cmp1725.i, label %then4464.i, label %next4465.i, !annotation !6

then4311.i:                                       ; preds = %then4299.i
  %op4229.i.narrow = add i32 %ld1928.i, %t1890.i611, !annotation !6
  %395 = and i32 %ld1673.i1012, 31
  %shl4358.i = shl i32 %ld1928.i, %395
  %vid1861.i.0 = select i1 %cmp1757.i, i32 %op4229.i.narrow, i32 %shl4358.i
  br label %ifend5015.i, !annotation !6

next4312.i:                                       ; preds = %then4299.i
  %cmp4404.i = icmp slt i32 %ld1928.i, %ld1673.i1012, !annotation !6
  %cmp4426.i = icmp ult i32 %ld1928.i, %ld1673.i1012, !annotation !6
  %vid1837.i.0.in = select i1 %cmp1757.i, i1 %cmp4404.i, i1 %cmp4426.i
  %vid1837.i.0 = zext i1 %vid1837.i.0.in to i32
  br label %ifend5015.i, !annotation !6

then4464.i:                                       ; preds = %next4300.i
  br i1 %cmp1757.i, label %then4489.i, label %next4490.i, !annotation !6

next4465.i:                                       ; preds = %next4300.i
  %op4590.i = and i32 %ld1928.i, %ld1673.i1012
  %op4603.i = or i32 %ld1928.i, %ld1673.i1012
  %cnd4629.i.v = select i1 %cmp1757.i, i32 %op4603.i, i32 %op4590.i
  br label %ifend5015.i, !annotation !6

then4489.i:                                       ; preds = %then4464.i
  %op4474.i = xor i32 %ld1928.i, %ld1673.i1012
  br label %ifend5015.i, !annotation !6

next4490.i:                                       ; preds = %then4464.i
  %396 = and i32 %ld1673.i1012, 31
  %shr4519.i = lshr i32 %ld1928.i, %396
  %asr.i759 = ashr i32 %ld1928.i, %396
  %vid1801.i.0 = select i1 %cmp1874.i, i32 %shr4519.i, i32 %asr.i759
  br label %ifend5015.i, !annotation !6

then4674.i:                                       ; preds = %next4288.i
  br i1 %cmp1725.i, label %then4686.i, label %next4687.i, !annotation !6

next4675.i:                                       ; preds = %next4288.i
  br i1 %cmp1725.i, label %then4826.i, label %next4827.i, !annotation !6

then4686.i:                                       ; preds = %then4674.i
  %shl4698.i = shl i32 %ld1928.i, %394
  %397 = trunc i64 %op2659.i3177 to i32, !annotation !6
  %t4731.i = select i1 %cmp1757.i, i32 %397, i32 %shl4698.i, !annotation !6
  br label %ifend5015.i, !annotation !6

next4687.i:                                       ; preds = %then4674.i
  %cmp4766.i = icmp slt i32 %ld1928.i, %vid664.i.0, !annotation !6
  %cmp4788.i = icmp ult i32 %ld1928.i, %vid664.i.0, !annotation !6
  %vid1721.i.0.in = select i1 %cmp1757.i, i1 %cmp4766.i, i1 %cmp4788.i
  %vid1721.i.0 = zext i1 %vid1721.i.0.in to i32
  br label %ifend5015.i, !annotation !6

then4826.i:                                       ; preds = %next4675.i
  br i1 %cmp1757.i, label %then4851.i, label %next4852.i, !annotation !6

next4827.i:                                       ; preds = %next4675.i
  %op4945.i = and i32 %ld1928.i, %vid664.i.0
  %op4958.i = or i32 %ld1928.i, %vid664.i.0
  %cnd4984.i.v = select i1 %cmp1757.i, i32 %op4958.i, i32 %op4945.i
  br label %ifend5015.i, !annotation !6

then4851.i:                                       ; preds = %then4826.i
  %op4836.i = xor i32 %ld1928.i, %vid664.i.0
  br label %ifend5015.i, !annotation !6

next4852.i:                                       ; preds = %then4826.i
  %shr4871.i = lshr i32 %ld1928.i, %394
  %asr4910.i = ashr i32 %ld1928.i, %394
  %vid1653.i.0.in = select i1 %cmp1874.i, i32 %shr4871.i, i32 %asr4910.i
  br label %ifend5015.i, !annotation !6

ifend5015.i:                                      ; preds = %next4827.i, %next4852.i, %then4851.i, %next4687.i, %then4686.i, %then4311.i, %next4312.i, %then4489.i, %next4490.i, %next4465.i, %ifend4132.i
  %vid1894.i388.4 = phi i32 [ %vid1894.i388.331793182, %ifend4132.i ], [ %vid1801.i.0, %next4490.i ], [ %vid1837.i.0, %next4312.i ], [ %vid1861.i.0, %then4311.i ], [ %cnd4629.i.v, %next4465.i ], [ %op4474.i, %then4489.i ], [ %vid1721.i.0, %next4687.i ], [ %t4731.i, %then4686.i ], [ %cnd4984.i.v, %next4827.i ], [ %op4836.i, %then4851.i ], [ %vid1653.i.0.in, %next4852.i ]
  br i1 %op1632.i3126, label %then5022.i, label %ifend5041.i, !annotation !6

then5022.i:                                       ; preds = %ifend5015.i
  %pa5030.i = sub nuw nsw i64 5139990780, %t1605.i, !annotation !6
  %p5031.i = inttoptr i64 %pa5030.i to ptr, !annotation !6
  store i32 %vid1894.i388.4, ptr %p5031.i, align 4, !annotation !6
  store i32 0, ptr inttoptr (i64 5139990524 to ptr), align 4, !annotation !6
  br label %ifend5041.i, !annotation !6

ifend5041.i:                                      ; preds = %ifend5015.i, %then5022.i
  %op5043.i = add i64 %g.cycle.23336, 1, !annotation !6
  %exitcond.not = icmp eq i64 %op5043.i, %mmv64.i
  br i1 %exitcond.not, label %exit79.i, label %body78.i, !annotation !6

body5086.i:                                       ; preds = %rhs5093.i
  tail call void @nanosleep(i64 0, i64 1000000)
  store i8 0, ptr inttoptr (i64 4576952576 to ptr), align 256
  store i8 0, ptr inttoptr (i64 4576952577 to ptr), align 1
  store i8 19, ptr inttoptr (i64 4576952578 to ptr), align 2
  store i8 19, ptr inttoptr (i64 4576952579 to ptr), align 1
  store i24 1048575, ptr inttoptr (i64 4576952580 to ptr), align 4
  store i24 1048575, ptr inttoptr (i64 4576952584 to ptr), align 8
  store i8 3, ptr inttoptr (i64 4576952588 to ptr), align 4
  store i8 3, ptr inttoptr (i64 4576952589 to ptr), align 1
  store i16 4095, ptr inttoptr (i64 4576952590 to ptr), align 2
  store i16 4095, ptr inttoptr (i64 4576952592 to ptr), align 16
  store i8 0, ptr inttoptr (i64 4576952594 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576952595 to ptr), align 1
  store i8 103, ptr inttoptr (i64 4576952596 to ptr), align 4
  store i8 103, ptr inttoptr (i64 4576952597 to ptr), align 1
  store i8 99, ptr inttoptr (i64 4576952598 to ptr), align 2
  store i8 99, ptr inttoptr (i64 4576952599 to ptr), align 1
  store i8 35, ptr inttoptr (i64 4576952600 to ptr), align 8
  store i8 35, ptr inttoptr (i64 4576952601 to ptr), align 1
  store i16 0, ptr inttoptr (i64 4576952602 to ptr), align 2
  store i16 0, ptr inttoptr (i64 4576952604 to ptr), align 4
  store i8 23, ptr inttoptr (i64 4576952606 to ptr), align 2
  store i8 23, ptr inttoptr (i64 4576952607 to ptr), align 1
  store i8 55, ptr inttoptr (i64 4576952608 to ptr), align 32
  store i8 55, ptr inttoptr (i64 4576952609 to ptr), align 1
  store i8 111, ptr inttoptr (i64 4576952610 to ptr), align 2
  store i8 111, ptr inttoptr (i64 4576952611 to ptr), align 1
  store i32 -1, ptr inttoptr (i64 4576952612 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 4576952616 to ptr), align 8
  store i32 -1, ptr inttoptr (i64 4576952620 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 4576952624 to ptr), align 16
  store i32 -1, ptr inttoptr (i64 4576952628 to ptr), align 4
  store i32 -1, ptr inttoptr (i64 4576952632 to ptr), align 8
  store i8 1, ptr inttoptr (i64 4576952636 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4576952637 to ptr), align 1
  store i8 51, ptr inttoptr (i64 4576952638 to ptr), align 2
  store i8 51, ptr inttoptr (i64 4576952639 to ptr), align 1
  store i16 -1, ptr inttoptr (i64 4576952640 to ptr), align 64
  store i16 -1, ptr inttoptr (i64 4576952642 to ptr), align 2
  store i24 -1, ptr inttoptr (i64 4576952644 to ptr), align 4
  store i24 -1, ptr inttoptr (i64 4576952648 to ptr), align 8
  store i8 3, ptr inttoptr (i64 4576952652 to ptr), align 4
  store i8 3, ptr inttoptr (i64 4576952653 to ptr), align 1
  store i8 35, ptr inttoptr (i64 4576952654 to ptr), align 2
  store i8 35, ptr inttoptr (i64 4576952655 to ptr), align 1
  store i32 -65536, ptr inttoptr (i64 4576952656 to ptr), align 16
  store i32 -65536, ptr inttoptr (i64 4576952660 to ptr), align 4
  store i8 3, ptr inttoptr (i64 4576952664 to ptr), align 8
  store i8 3, ptr inttoptr (i64 4576952665 to ptr), align 1
  store i32 -131064, ptr inttoptr (i64 4576952666 to ptr), align 2
  store i32 -131064, ptr inttoptr (i64 4576952670 to ptr), align 2
  store i32 -131056, ptr inttoptr (i64 4576952674 to ptr), align 2
  store i32 -131056, ptr inttoptr (i64 4576952678 to ptr), align 2
  store i32 -131060, ptr inttoptr (i64 4576952682 to ptr), align 2
  store i32 -131060, ptr inttoptr (i64 4576952686 to ptr), align 2
  store i32 -131072, ptr inttoptr (i64 4576952690 to ptr), align 2
  store i32 -131072, ptr inttoptr (i64 4576952694 to ptr), align 2
  store i64 %g.time_component_last.2.lcssa, ptr inttoptr (i64 4576952698 to ptr), align 2
  store i64 %g.time_component_last.2.lcssa, ptr inttoptr (i64 4576952706 to ptr), align 2
  %ld61.i.i = load i64, ptr inttoptr (i64 4576952698 to ptr), align 2
  %t.i.i = trunc i64 %ld61.i.i to i32
  store i32 %t.i.i, ptr inttoptr (i64 4576952714 to ptr), align 2
  store i32 %t.i.i, ptr inttoptr (i64 4576952718 to ptr), align 2
  %ld77.i.i = load i64, ptr inttoptr (i64 4576952698 to ptr), align 2
  %shr.i.i = lshr i64 %ld77.i.i, 32
  %t81.i.i = trunc nuw i64 %shr.i.i to i32
  store i32 %t81.i.i, ptr inttoptr (i64 4576952722 to ptr), align 2
  store i32 %t81.i.i, ptr inttoptr (i64 4576952726 to ptr), align 2
  store i8 55, ptr inttoptr (i64 4576952730 to ptr), align 2
  store i8 55, ptr inttoptr (i64 4576952731 to ptr), align 1
  store i8 23, ptr inttoptr (i64 4576952732 to ptr), align 4
  store i8 23, ptr inttoptr (i64 4576952733 to ptr), align 1
  store i32 -2, ptr inttoptr (i64 4576952734 to ptr), align 2
  store i32 -2, ptr inttoptr (i64 4576952738 to ptr), align 2
  store i32 4, ptr inttoptr (i64 4576952742 to ptr), align 2
  store i32 4, ptr inttoptr (i64 4576952746 to ptr), align 2
  store i8 111, ptr inttoptr (i64 4576952750 to ptr), align 2
  store i8 111, ptr inttoptr (i64 4576952751 to ptr), align 1
  store i8 103, ptr inttoptr (i64 4576952752 to ptr), align 16
  store i8 103, ptr inttoptr (i64 4576952753 to ptr), align 1
  store i8 99, ptr inttoptr (i64 4576952754 to ptr), align 2
  store i8 99, ptr inttoptr (i64 4576952755 to ptr), align 1
  store i8 51, ptr inttoptr (i64 4576952756 to ptr), align 4
  store i8 51, ptr inttoptr (i64 4576952757 to ptr), align 1
  store i8 19, ptr inttoptr (i64 4576952758 to ptr), align 2
  store i8 19, ptr inttoptr (i64 4576952759 to ptr), align 1
  store i32 4, ptr inttoptr (i64 4576952760 to ptr), align 8
  store i32 4, ptr inttoptr (i64 4576952764 to ptr), align 4
  %ld117.i.i = load i32, ptr inttoptr (i64 4576954530 to ptr), align 2
  store i32 %ld117.i.i, ptr inttoptr (i64 4576952768 to ptr), align 64
  store i32 %ld117.i.i, ptr inttoptr (i64 4576952772 to ptr), align 4
  %ld137.i.i = load i32, ptr inttoptr (i64 4576952768 to ptr), align 64
  store i32 %ld137.i.i, ptr inttoptr (i64 4576952776 to ptr), align 8
  store i32 %ld137.i.i, ptr inttoptr (i64 4576952780 to ptr), align 4
  %ld157.i.i = load i32, ptr inttoptr (i64 4576952768 to ptr), align 64
  store i32 %ld157.i.i, ptr inttoptr (i64 4576952784 to ptr), align 16
  store i32 %ld157.i.i, ptr inttoptr (i64 4576952788 to ptr), align 4
  %ld177.i.i = load i32, ptr inttoptr (i64 4576952742 to ptr), align 2
  %ld183.i.i = load i32, ptr inttoptr (i64 4576952784 to ptr), align 16
  %add.narrowed3057 = add i32 %ld183.i.i, %ld177.i.i
  %add.narrowed.overflow3058 = icmp ult i32 %add.narrowed3057, %ld177.i.i
  store i32 %add.narrowed3057, ptr inttoptr (i64 4576952792 to ptr), align 8
  store i32 %add.narrowed3057, ptr inttoptr (i64 4576952796 to ptr), align 4
  %t226.i.i = zext i1 %add.narrowed.overflow3058 to i8
  store i8 %t226.i.i, ptr inttoptr (i64 4576954540 to ptr), align 4
  %ld228.i.i = load i32, ptr inttoptr (i64 4576952768 to ptr), align 64
  store i32 %ld228.i.i, ptr inttoptr (i64 4576952800 to ptr), align 32
  store i32 %ld228.i.i, ptr inttoptr (i64 4576952804 to ptr), align 4
  %ld248.i.i = load i32, ptr inttoptr (i64 4576952760 to ptr), align 8
  %ld254.i.i = load i32, ptr inttoptr (i64 4576952768 to ptr), align 64
  %add.narrowed3059 = add i32 %ld254.i.i, %ld248.i.i
  %add.narrowed.overflow3060 = icmp ult i32 %add.narrowed3059, %ld248.i.i
  store i32 %add.narrowed3059, ptr inttoptr (i64 4576952808 to ptr), align 8
  store i32 %add.narrowed3059, ptr inttoptr (i64 4576952812 to ptr), align 4
  %t297.i.i = zext i1 %add.narrowed.overflow3060 to i8
  store i8 %t297.i.i, ptr inttoptr (i64 4576954534 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576952816 to ptr), align 16
  store i8 1, ptr inttoptr (i64 4576952817 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576952818 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576952819 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4576952821 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576952820 to ptr), align 4
  store i8 0, ptr inttoptr (i64 4576952825 to ptr), align 1
  %ld317.i.i = load i8, ptr inttoptr (i64 4576952818 to ptr), align 2
  %398 = and i8 %ld317.i.i, 1
  %cmp.i.i.not = icmp eq i8 %398, 0
  br i1 %cmp.i.i.not, label %ifend394.i.i, label %ifend.i.i

ifend.i.i:                                        ; preds = %body5086.i
  %ld321.i.i = load i32, ptr inttoptr (i64 4576954247 to ptr), align 1
  store i32 %ld321.i.i, ptr inttoptr (i64 4576952821 to ptr), align 1
  store i32 %ld321.i.i, ptr inttoptr (i64 4576952826 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576952820 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4576952825 to ptr), align 1
  br label %ifend394.i.i

ifend394.i.i:                                     ; preds = %body5086.i, %ifend.i.i
  %ld396.i.i = load i32, ptr inttoptr (i64 4576952821 to ptr), align 1
  store i32 %ld396.i.i, ptr inttoptr (i64 4576952830 to ptr), align 2
  store i32 %ld396.i.i, ptr inttoptr (i64 4576952834 to ptr), align 2
  %ld416.i.i = load i32, ptr inttoptr (i64 4576952830 to ptr), align 2
  store i32 %ld416.i.i, ptr inttoptr (i64 4576952838 to ptr), align 2
  store i32 %ld416.i.i, ptr inttoptr (i64 4576952842 to ptr), align 2
  %ld436.i.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %399 = lshr i32 %ld436.i.i, 20
  %t444.i.i = trunc nuw nsw i32 %399 to i16
  store i16 %t444.i.i, ptr inttoptr (i64 4576952846 to ptr), align 2
  store i16 %t444.i.i, ptr inttoptr (i64 4576952848 to ptr), align 16
  %ld460.i.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %400 = trunc i32 %ld460.i.i to i8
  %401 = lshr i8 %400, 7
  store i8 %401, ptr inttoptr (i64 4576952850 to ptr), align 2
  store i8 %401, ptr inttoptr (i64 4576952851 to ptr), align 1
  %ld484.i.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %402 = lshr i32 %ld484.i.i, 25
  %403 = trunc nuw nsw i32 %402 to i8
  %t492.i.i = and i8 %403, 63
  store i8 %t492.i.i, ptr inttoptr (i64 4576952852 to ptr), align 4
  store i8 %t492.i.i, ptr inttoptr (i64 4576952853 to ptr), align 1
  %ld508.i.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %404 = lshr i32 %ld508.i.i, 8
  %405 = trunc i32 %404 to i8
  %t516.i.i = and i8 %405, 15
  store i8 %t516.i.i, ptr inttoptr (i64 4576952854 to ptr), align 2
  store i8 %t516.i.i, ptr inttoptr (i64 4576952855 to ptr), align 1
  %ld532.i.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %406 = lshr i32 %ld532.i.i, 25
  %t540.i.i = trunc nuw nsw i32 %406 to i8
  store i8 %t540.i.i, ptr inttoptr (i64 4576952856 to ptr), align 8
  store i8 %t540.i.i, ptr inttoptr (i64 4576952857 to ptr), align 1
  %ld556.i.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %407 = lshr i32 %ld556.i.i, 7
  %408 = trunc i32 %407 to i8
  %t564.i.i = and i8 %408, 31
  store i8 %t564.i.i, ptr inttoptr (i64 4576952858 to ptr), align 2
  store i8 %t564.i.i, ptr inttoptr (i64 4576952859 to ptr), align 1
  %ld580.i.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %409 = lshr i32 %ld580.i.i, 12
  %t588.i.i = trunc nuw nsw i32 %409 to i24
  store i24 %t588.i.i, ptr inttoptr (i64 4576952860 to ptr), align 4
  store i24 %t588.i.i, ptr inttoptr (i64 4576952864 to ptr), align 32
  %ld604.i.i = load i16, ptr inttoptr (i64 4576952602 to ptr), align 2
  %410 = and i16 %ld604.i.i, 4095
  %m606.i.i = zext nneg i16 %410 to i32
  %ld608.i.i = load i24, ptr inttoptr (i64 4576952860 to ptr), align 4
  %m610.i.i = zext i24 %ld608.i.i to i32
  %shl.i.i = shl i32 %m610.i.i, 12
  %op615.i.i = or disjoint i32 %shl.i.i, %m606.i.i
  store i32 %op615.i.i, ptr inttoptr (i64 4576952868 to ptr), align 4
  store i32 %op615.i.i, ptr inttoptr (i64 4576952872 to ptr), align 8
  %ld634.i.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %411 = lshr i32 %ld634.i.i, 31
  %t642.i.i = trunc nuw nsw i32 %411 to i8
  store i8 %t642.i.i, ptr inttoptr (i64 4576952876 to ptr), align 4
  store i8 %t642.i.i, ptr inttoptr (i64 4576952877 to ptr), align 1
  %ld658.i.i = load i8, ptr inttoptr (i64 4576952876 to ptr), align 4
  %412 = and i8 %ld658.i.i, 1
  %cmp664.i.i = icmp eq i8 %412, 0
  br i1 %cmp664.i.i, label %t_end.i.i, label %t_else.i.i

t_else.i.i:                                       ; preds = %ifend394.i.i
  %ld668.i.i = load i24, ptr inttoptr (i64 4576952580 to ptr), align 4
  %413 = and i24 %ld668.i.i, 1048575
  %m670.i.i = zext nneg i24 %413 to i64
  br label %t_end.i.i

t_end.i.i:                                        ; preds = %ifend394.i.i, %t_else.i.i
  %cnd.i.i = phi i64 [ %m670.i.i, %t_else.i.i ], [ 0, %ifend394.i.i ]
  %t673.i.i = trunc nuw nsw i64 %cnd.i.i to i24
  store i24 %t673.i.i, ptr inttoptr (i64 4576952878 to ptr), align 2
  store i24 %t673.i.i, ptr inttoptr (i64 4576952882 to ptr), align 2
  %ld689.i.i = load i16, ptr inttoptr (i64 4576952846 to ptr), align 2
  %414 = and i16 %ld689.i.i, 4095
  %m691.i.i = zext nneg i16 %414 to i32
  %ld693.i.i = load i24, ptr inttoptr (i64 4576952878 to ptr), align 2
  %m695.i.i = zext i24 %ld693.i.i to i32
  %shl697.i.i = shl i32 %m695.i.i, 12
  %op701.i.i = or disjoint i32 %shl697.i.i, %m691.i.i
  store i32 %op701.i.i, ptr inttoptr (i64 4576952886 to ptr), align 2
  store i32 %op701.i.i, ptr inttoptr (i64 4576952890 to ptr), align 2
  %ld720.i.i = load i8, ptr inttoptr (i64 4576952594 to ptr), align 2
  %415 = and i8 %ld720.i.i, 1
  %ld724.i.i = load i8, ptr inttoptr (i64 4576952854 to ptr), align 2
  %416 = shl i8 %ld724.i.i, 1
  %417 = and i8 %416, 30
  %op732.i.i3061 = or disjoint i8 %417, %415
  %op732.i.i = zext nneg i8 %op732.i.i3061 to i32
  %ld735.i.i = load i8, ptr inttoptr (i64 4576952852 to ptr), align 4
  %418 = and i8 %ld735.i.i, 63
  %m737.i.i = zext nneg i8 %418 to i32
  %shl739.i.i = shl nuw nsw i32 %m737.i.i, 5
  %op743.i.i = or disjoint i32 %shl739.i.i, %op732.i.i
  %ld746.i.i = load i8, ptr inttoptr (i64 4576952850 to ptr), align 2
  %419 = and i8 %ld746.i.i, 1
  %m748.i.i = zext nneg i8 %419 to i32
  %shl750.i.i = shl nuw nsw i32 %m748.i.i, 11
  %op754.i.i = or disjoint i32 %op743.i.i, %shl750.i.i
  %ld757.i.i = load i24, ptr inttoptr (i64 4576952878 to ptr), align 2
  %m759.i.i = zext i24 %ld757.i.i to i32
  %shl761.i.i = shl i32 %m759.i.i, 12
  %op765.i.i = or disjoint i32 %op754.i.i, %shl761.i.i
  store i32 %op765.i.i, ptr inttoptr (i64 4576952894 to ptr), align 2
  store i32 %op765.i.i, ptr inttoptr (i64 4576952898 to ptr), align 2
  %ld793.i.i = load i8, ptr inttoptr (i64 4576952858 to ptr), align 2
  %420 = and i8 %ld793.i.i, 31
  %m795.i.i = zext nneg i8 %420 to i32
  %ld797.i.i = load i8, ptr inttoptr (i64 4576952856 to ptr), align 8
  %421 = and i8 %ld797.i.i, 127
  %m799.i.i = zext nneg i8 %421 to i32
  %shl801.i.i = shl nuw nsw i32 %m799.i.i, 5
  %op805.i.i = or disjoint i32 %shl801.i.i, %m795.i.i
  %ld811.i.i = load i24, ptr inttoptr (i64 4576952878 to ptr), align 2
  %m813.i.i = zext i24 %ld811.i.i to i32
  %shl815.i.i = shl i32 %m813.i.i, 12
  %op819.i.i = or disjoint i32 %op805.i.i, %shl815.i.i
  store i32 %op819.i.i, ptr inttoptr (i64 4576952902 to ptr), align 2
  store i32 %op819.i.i, ptr inttoptr (i64 4576952906 to ptr), align 2
  %ld838.i.i = load i8, ptr inttoptr (i64 4576952876 to ptr), align 4
  %422 = and i8 %ld838.i.i, 1
  %cmp844.i.i = icmp eq i8 %422, 0
  br i1 %cmp844.i.i, label %t_end849.i.i, label %t_else848.i.i

t_else848.i.i:                                    ; preds = %t_end.i.i
  %ld851.i.i = load i16, ptr inttoptr (i64 4576952590 to ptr), align 2
  %423 = and i16 %ld851.i.i, 4095
  br label %t_end849.i.i

t_end849.i.i:                                     ; preds = %t_end.i.i, %t_else848.i.i
  %cnd855.i.i = phi i16 [ %423, %t_else848.i.i ], [ 0, %t_end.i.i ]
  store i16 %cnd855.i.i, ptr inttoptr (i64 4576952910 to ptr), align 2
  store i16 %cnd855.i.i, ptr inttoptr (i64 4576952912 to ptr), align 16
  %ld873.i.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %424 = lshr i32 %ld873.i.i, 12
  %t881.i.i = trunc i32 %424 to i8
  store i8 %t881.i.i, ptr inttoptr (i64 4576952914 to ptr), align 2
  store i8 %t881.i.i, ptr inttoptr (i64 4576952915 to ptr), align 1
  %ld897.i.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %425 = lshr i32 %ld897.i.i, 20
  %426 = trunc i32 %425 to i8
  %t905.i.i = and i8 %426, 1
  store i8 %t905.i.i, ptr inttoptr (i64 4576952916 to ptr), align 4
  store i8 %t905.i.i, ptr inttoptr (i64 4576952917 to ptr), align 1
  %ld921.i.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %427 = lshr i32 %ld921.i.i, 21
  %428 = trunc nuw nsw i32 %427 to i16
  %t929.i.i = and i16 %428, 1023
  store i16 %t929.i.i, ptr inttoptr (i64 4576952918 to ptr), align 2
  store i16 %t929.i.i, ptr inttoptr (i64 4576952920 to ptr), align 8
  %ld945.i.i = load i8, ptr inttoptr (i64 4576952576 to ptr), align 256
  %429 = and i8 %ld945.i.i, 1
  %ld949.i.i = load i16, ptr inttoptr (i64 4576952918 to ptr), align 2
  %430 = shl i16 %ld949.i.i, 1
  %431 = and i16 %430, 2046
  %432 = zext nneg i8 %429 to i16
  %op957.i.i3062 = or disjoint i16 %431, %432
  %op957.i.i = zext nneg i16 %op957.i.i3062 to i32
  %ld960.i.i = load i8, ptr inttoptr (i64 4576952916 to ptr), align 4
  %433 = and i8 %ld960.i.i, 1
  %m962.i.i = zext nneg i8 %433 to i32
  %shl964.i.i = shl nuw nsw i32 %m962.i.i, 11
  %op968.i.i = or disjoint i32 %shl964.i.i, %op957.i.i
  %ld971.i.i = load i8, ptr inttoptr (i64 4576952914 to ptr), align 2
  %z972.i.i = zext i8 %ld971.i.i to i32
  %shl975.i.i = shl nuw nsw i32 %z972.i.i, 12
  %op979.i.i = or disjoint i32 %op968.i.i, %shl975.i.i
  %ld985.i.i = load i16, ptr inttoptr (i64 4576952910 to ptr), align 2
  %m987.i.i = zext i16 %ld985.i.i to i32
  %shl989.i.i = shl i32 %m987.i.i, 20
  %op993.i.i = or disjoint i32 %op979.i.i, %shl989.i.i
  store i32 %op993.i.i, ptr inttoptr (i64 4576952922 to ptr), align 2
  store i32 %op993.i.i, ptr inttoptr (i64 4576952926 to ptr), align 2
  %ld1018.i.i = load i32, ptr inttoptr (i64 4576952838 to ptr), align 2
  %434 = trunc i32 %ld1018.i.i to i8
  %t1025.i.i = and i8 %434, 127
  store i8 %t1025.i.i, ptr inttoptr (i64 4576952930 to ptr), align 2
  store i8 %t1025.i.i, ptr inttoptr (i64 4576952931 to ptr), align 1
  %ld1041.i.i = load i8, ptr inttoptr (i64 4576952578 to ptr), align 2
  %ld1045.i.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %435 = xor i8 %ld1045.i.i, %ld1041.i.i
  %436 = and i8 %435, 127
  %cmp1050.i.i = icmp eq i8 %436, 0
  %t1053.i.i = zext i1 %cmp1050.i.i to i8
  store i8 %t1053.i.i, ptr inttoptr (i64 4576952932 to ptr), align 4
  store i8 %t1053.i.i, ptr inttoptr (i64 4576952933 to ptr), align 1
  %ld1069.i.i = load i8, ptr inttoptr (i64 4576952588 to ptr), align 4
  %ld1073.i.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %437 = xor i8 %ld1073.i.i, %ld1069.i.i
  %438 = and i8 %437, 127
  %cmp1078.i.i = icmp eq i8 %438, 0
  %t1081.i.i = zext i1 %cmp1078.i.i to i8
  store i8 %t1081.i.i, ptr inttoptr (i64 4576952934 to ptr), align 2
  store i8 %t1081.i.i, ptr inttoptr (i64 4576952935 to ptr), align 1
  %ld1097.i.i = load i8, ptr inttoptr (i64 4576952596 to ptr), align 4
  %ld1101.i.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %439 = xor i8 %ld1101.i.i, %ld1097.i.i
  %440 = and i8 %439, 127
  %cmp1106.i.i = icmp eq i8 %440, 0
  %t1109.i.i = zext i1 %cmp1106.i.i to i8
  store i8 %t1109.i.i, ptr inttoptr (i64 4576952936 to ptr), align 8
  store i8 %t1109.i.i, ptr inttoptr (i64 4576952937 to ptr), align 1
  %ld1125.i.i = load i8, ptr inttoptr (i64 4576952936 to ptr), align 8
  %ld1129.i.i = load i8, ptr inttoptr (i64 4576952934 to ptr), align 2
  %441 = or i8 %ld1129.i.i, %ld1125.i.i
  %ld1137.i.i = load i8, ptr inttoptr (i64 4576952932 to ptr), align 4
  %op1134.i.i30633065 = or i8 %441, %ld1137.i.i
  %op1142.i.i3064 = and i8 %op1134.i.i30633065, 1
  store i8 %op1142.i.i3064, ptr inttoptr (i64 4576952938 to ptr), align 2
  store i8 %op1142.i.i3064, ptr inttoptr (i64 4576952939 to ptr), align 1
  %ld1161.i.i = load i8, ptr inttoptr (i64 4576952598 to ptr), align 2
  %ld1165.i.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %442 = xor i8 %ld1165.i.i, %ld1161.i.i
  %443 = and i8 %442, 127
  %cmp1170.i.i = icmp eq i8 %443, 0
  %t1173.i.i = zext i1 %cmp1170.i.i to i8
  store i8 %t1173.i.i, ptr inttoptr (i64 4576952940 to ptr), align 4
  store i8 %t1173.i.i, ptr inttoptr (i64 4576952941 to ptr), align 1
  %ld1189.i.i = load i8, ptr inttoptr (i64 4576952600 to ptr), align 8
  %ld1193.i.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %444 = xor i8 %ld1193.i.i, %ld1189.i.i
  %445 = and i8 %444, 127
  %cmp1198.i.i = icmp eq i8 %445, 0
  %t1201.i.i = zext i1 %cmp1198.i.i to i8
  store i8 %t1201.i.i, ptr inttoptr (i64 4576952942 to ptr), align 2
  store i8 %t1201.i.i, ptr inttoptr (i64 4576952943 to ptr), align 1
  %ld1217.i.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %ld1221.i.i = load i8, ptr inttoptr (i64 4576952606 to ptr), align 2
  %446 = xor i8 %ld1221.i.i, %ld1217.i.i
  %447 = and i8 %446, 127
  %cmp1226.i.i = icmp eq i8 %447, 0
  %t1229.i.i = zext i1 %cmp1226.i.i to i8
  store i8 %t1229.i.i, ptr inttoptr (i64 4576952944 to ptr), align 16
  store i8 %t1229.i.i, ptr inttoptr (i64 4576952945 to ptr), align 1
  %ld1245.i.i = load i8, ptr inttoptr (i64 4576952608 to ptr), align 32
  %ld1249.i.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %448 = xor i8 %ld1249.i.i, %ld1245.i.i
  %449 = and i8 %448, 127
  %cmp1254.i.i = icmp eq i8 %449, 0
  %t1257.i.i = zext i1 %cmp1254.i.i to i8
  store i8 %t1257.i.i, ptr inttoptr (i64 4576952946 to ptr), align 2
  store i8 %t1257.i.i, ptr inttoptr (i64 4576952947 to ptr), align 1
  %ld1273.i.i = load i8, ptr inttoptr (i64 4576952946 to ptr), align 2
  %ld1277.i.i = load i8, ptr inttoptr (i64 4576952944 to ptr), align 16
  %450 = or i8 %ld1277.i.i, %ld1273.i.i
  %op1282.i.i3066 = and i8 %450, 1
  store i8 %op1282.i.i3066, ptr inttoptr (i64 4576952948 to ptr), align 4
  store i8 %op1282.i.i3066, ptr inttoptr (i64 4576952949 to ptr), align 1
  %ld1301.i.i = load i8, ptr inttoptr (i64 4576952610 to ptr), align 2
  %ld1305.i.i = load i8, ptr inttoptr (i64 4576952930 to ptr), align 2
  %451 = xor i8 %ld1305.i.i, %ld1301.i.i
  %452 = and i8 %451, 127
  %cmp1310.i.i = icmp eq i8 %452, 0
  %t1313.i.i = zext i1 %cmp1310.i.i to i8
  store i8 %t1313.i.i, ptr inttoptr (i64 4576952950 to ptr), align 2
  store i8 %t1313.i.i, ptr inttoptr (i64 4576952951 to ptr), align 1
  %ld1329.i.i = load i8, ptr inttoptr (i64 4576952950 to ptr), align 2
  %453 = and i8 %ld1329.i.i, 1
  %cmp1335.i.i = icmp eq i8 %453, 0
  br i1 %cmp1335.i.i, label %t_end1340.i.i, label %t_else1339.i.i

t_else1339.i.i:                                   ; preds = %t_end849.i.i
  %ld1342.i.i = load i32, ptr inttoptr (i64 4576952922 to ptr), align 2
  br label %t_end1340.i.i

t_end1340.i.i:                                    ; preds = %t_end849.i.i, %t_else1339.i.i
  %cnd1346.i.i = phi i32 [ %ld1342.i.i, %t_else1339.i.i ], [ 0, %t_end849.i.i ]
  store i32 %cnd1346.i.i, ptr inttoptr (i64 4576952952 to ptr), align 8
  store i32 %cnd1346.i.i, ptr inttoptr (i64 4576952956 to ptr), align 4
  %ld1364.i.i = load i8, ptr inttoptr (i64 4576952948 to ptr), align 4
  %454 = and i8 %ld1364.i.i, 1
  %cmp1370.i.i = icmp eq i8 %454, 0
  %.3155 = select i1 %cmp1370.i.i, ptr inttoptr (i64 4576952952 to ptr), ptr inttoptr (i64 4576952868 to ptr)
  %cnd1386.i.i.in = load i32, ptr %.3155, align 4
  store i32 %cnd1386.i.i.in, ptr inttoptr (i64 4576952960 to ptr), align 128
  store i32 %cnd1386.i.i.in, ptr inttoptr (i64 4576952964 to ptr), align 4
  %ld1404.i.i = load i8, ptr inttoptr (i64 4576952942 to ptr), align 2
  %455 = and i8 %ld1404.i.i, 1
  %cmp1410.i.i = icmp eq i8 %455, 0
  %cnd1426.i.i.in.in = select i1 %cmp1410.i.i, ptr inttoptr (i64 4576952960 to ptr), ptr inttoptr (i64 4576952902 to ptr)
  %cnd1426.i.i.in = load i32, ptr %cnd1426.i.i.in.in, align 2
  store i32 %cnd1426.i.i.in, ptr inttoptr (i64 4576952968 to ptr), align 8
  store i32 %cnd1426.i.i.in, ptr inttoptr (i64 4576952972 to ptr), align 4
  %ld1444.i.i = load i8, ptr inttoptr (i64 4576952940 to ptr), align 4
  %456 = and i8 %ld1444.i.i, 1
  %cmp1450.i.i = icmp eq i8 %456, 0
  %cnd1466.i.i.in.in = select i1 %cmp1450.i.i, ptr inttoptr (i64 4576952968 to ptr), ptr inttoptr (i64 4576952894 to ptr)
  %cnd1466.i.i.in = load i32, ptr %cnd1466.i.i.in.in, align 2
  store i32 %cnd1466.i.i.in, ptr inttoptr (i64 4576952976 to ptr), align 16
  store i32 %cnd1466.i.i.in, ptr inttoptr (i64 4576952980 to ptr), align 4
  %ld1484.i.i = load i8, ptr inttoptr (i64 4576952938 to ptr), align 2
  %457 = and i8 %ld1484.i.i, 1
  %cmp1490.i.i = icmp eq i8 %457, 0
  %cnd1506.i.i.in.in = select i1 %cmp1490.i.i, ptr inttoptr (i64 4576952976 to ptr), ptr inttoptr (i64 4576952886 to ptr)
  %cnd1506.i.i.in = load i32, ptr %cnd1506.i.i.in.in, align 2
  store i32 %cnd1506.i.i.in, ptr inttoptr (i64 4576952984 to ptr), align 8
  store i32 %cnd1506.i.i.in, ptr inttoptr (i64 4576952988 to ptr), align 4
  %ld1524.i.i = load i32, ptr inttoptr (i64 4576952984 to ptr), align 8
  store i32 %ld1524.i.i, ptr inttoptr (i64 4576952992 to ptr), align 32
  store i32 %ld1524.i.i, ptr inttoptr (i64 4576952996 to ptr), align 4
  %ld1544.i.i = load i32, ptr inttoptr (i64 4576952984 to ptr), align 8
  store i32 %ld1544.i.i, ptr inttoptr (i64 4576953000 to ptr), align 8
  store i32 %ld1544.i.i, ptr inttoptr (i64 4576953004 to ptr), align 4
  %ld1564.i.i = load i32, ptr inttoptr (i64 4576953000 to ptr), align 8
  %ld1570.i.i = load i32, ptr inttoptr (i64 4576952776 to ptr), align 8
  %add.narrowed3067 = add i32 %ld1570.i.i, %ld1564.i.i
  %add.narrowed.overflow3068 = icmp ult i32 %add.narrowed3067, %ld1564.i.i
  store i32 %add.narrowed3067, ptr inttoptr (i64 4576953008 to ptr), align 16
  store i32 %add.narrowed3067, ptr inttoptr (i64 4576953012 to ptr), align 4
  %t1613.i.i = zext i1 %add.narrowed.overflow3068 to i8
  store i8 %t1613.i.i, ptr inttoptr (i64 4576954543 to ptr), align 1
  %ld1615.i.i = load i32, ptr inttoptr (i64 4576952984 to ptr), align 8
  store i32 %ld1615.i.i, ptr inttoptr (i64 4576953016 to ptr), align 8
  store i32 %ld1615.i.i, ptr inttoptr (i64 4576953020 to ptr), align 4
  %ld1635.i.i = load i32, ptr inttoptr (i64 4576953016 to ptr), align 8
  %ld1641.i.i = load i32, ptr inttoptr (i64 4576952784 to ptr), align 16
  %add.narrowed3069 = add i32 %ld1641.i.i, %ld1635.i.i
  %add.narrowed.overflow3070 = icmp ult i32 %add.narrowed3069, %ld1635.i.i
  store i32 %add.narrowed3069, ptr inttoptr (i64 4576953024 to ptr), align 64
  store i32 %add.narrowed3069, ptr inttoptr (i64 4576953028 to ptr), align 4
  %t1684.i.i = zext i1 %add.narrowed.overflow3070 to i8
  store i8 %t1684.i.i, ptr inttoptr (i64 4576954542 to ptr), align 2
  %ld1686.i.i = load i32, ptr inttoptr (i64 4576952984 to ptr), align 8
  store i32 %ld1686.i.i, ptr inttoptr (i64 4576953032 to ptr), align 8
  store i32 %ld1686.i.i, ptr inttoptr (i64 4576953036 to ptr), align 4
  %ld1706.i.i = load i32, ptr inttoptr (i64 4576952800 to ptr), align 32
  %ld1712.i.i = load i32, ptr inttoptr (i64 4576953032 to ptr), align 8
  %add.narrowed3071 = add i32 %ld1712.i.i, %ld1706.i.i
  %add.narrowed.overflow3072 = icmp ult i32 %add.narrowed3071, %ld1706.i.i
  store i32 %add.narrowed3071, ptr inttoptr (i64 4576953040 to ptr), align 16
  store i32 %add.narrowed3071, ptr inttoptr (i64 4576953044 to ptr), align 4
  %t1755.i.i = zext i1 %add.narrowed.overflow3072 to i8
  store i8 %t1755.i.i, ptr inttoptr (i64 4576954539 to ptr), align 1
  %ld1757.i.i = load i32, ptr inttoptr (i64 4576952984 to ptr), align 8
  store i32 %ld1757.i.i, ptr inttoptr (i64 4576953048 to ptr), align 8
  store i32 %ld1757.i.i, ptr inttoptr (i64 4576953052 to ptr), align 4
  %ld1777.i.i = load i32, ptr inttoptr (i64 4576953048 to ptr), align 8
  %458 = trunc i32 %ld1777.i.i to i8
  %t1784.i.i = and i8 %458, 31
  store i8 %t1784.i.i, ptr inttoptr (i64 4576953056 to ptr), align 32
  store i8 %t1784.i.i, ptr inttoptr (i64 4576953057 to ptr), align 1
  %ld1800.i.i = load i32, ptr inttoptr (i64 4576952830 to ptr), align 2
  %459 = lshr i32 %ld1800.i.i, 25
  %t1808.i.i = trunc nuw nsw i32 %459 to i8
  store i8 %t1808.i.i, ptr inttoptr (i64 4576953058 to ptr), align 2
  store i8 %t1808.i.i, ptr inttoptr (i64 4576953059 to ptr), align 1
  %ld1824.i.i = load i8, ptr inttoptr (i64 4576953058 to ptr), align 2
  %460 = and i8 %ld1824.i.i, 127
  store i8 %460, ptr inttoptr (i64 4576953060 to ptr), align 4
  store i8 %460, ptr inttoptr (i64 4576953061 to ptr), align 1
  %ld1844.i.i = load i8, ptr inttoptr (i64 4576952636 to ptr), align 4
  %ld1848.i.i = load i8, ptr inttoptr (i64 4576953060 to ptr), align 4
  %461 = xor i8 %ld1848.i.i, %ld1844.i.i
  %462 = and i8 %461, 127
  %cmp1853.i.i = icmp eq i8 %462, 0
  %t1856.i.i = zext i1 %cmp1853.i.i to i8
  store i8 %t1856.i.i, ptr inttoptr (i64 4576953062 to ptr), align 2
  store i8 %t1856.i.i, ptr inttoptr (i64 4576953063 to ptr), align 1
  %ld1872.i.i = load i8, ptr inttoptr (i64 4576953058 to ptr), align 2
  %463 = and i8 %ld1872.i.i, 127
  store i8 %463, ptr inttoptr (i64 4576953064 to ptr), align 8
  store i8 %463, ptr inttoptr (i64 4576953065 to ptr), align 1
  %ld1892.i.i = load i8, ptr inttoptr (i64 4576953064 to ptr), align 8
  %464 = and i8 %ld1892.i.i, 31
  %cmp1896.i.i = icmp eq i8 %464, 0
  %t1899.i.i = zext i1 %cmp1896.i.i to i8
  store i8 %t1899.i.i, ptr inttoptr (i64 4576953066 to ptr), align 2
  store i8 %t1899.i.i, ptr inttoptr (i64 4576953067 to ptr), align 1
  %ld1915.i.i = load i8, ptr inttoptr (i64 4576953064 to ptr), align 8
  %465 = lshr i8 %ld1915.i.i, 5
  %466 = and i8 %465, 1
  store i8 %466, ptr inttoptr (i64 4576953068 to ptr), align 4
  store i8 %466, ptr inttoptr (i64 4576953069 to ptr), align 1
  %ld1939.i.i = load i32, ptr inttoptr (i64 4576952830 to ptr), align 2
  %467 = lshr i32 %ld1939.i.i, 12
  %468 = trunc i32 %467 to i8
  %t1947.i.i = and i8 %468, 7
  store i8 %t1947.i.i, ptr inttoptr (i64 4576953070 to ptr), align 2
  store i8 %t1947.i.i, ptr inttoptr (i64 4576953071 to ptr), align 1
  %ld1963.i.i = load i8, ptr inttoptr (i64 4576953070 to ptr), align 2
  %469 = and i8 %ld1963.i.i, 7
  store i8 %469, ptr inttoptr (i64 4576953072 to ptr), align 16
  store i8 %469, ptr inttoptr (i64 4576953073 to ptr), align 1
  %ld1983.i.i = load i8, ptr inttoptr (i64 4576953072 to ptr), align 16
  %470 = and i8 %ld1983.i.i, 1
  store i8 %470, ptr inttoptr (i64 4576953074 to ptr), align 2
  store i8 %470, ptr inttoptr (i64 4576953075 to ptr), align 1
  %shr2012.i.i = lshr i8 %ld1983.i.i, 1
  %op2015.i.i = and i8 %shr2012.i.i, 1
  store i8 %op2015.i.i, ptr inttoptr (i64 4576953076 to ptr), align 4
  store i8 %op2015.i.i, ptr inttoptr (i64 4576953077 to ptr), align 1
  %471 = lshr i8 %ld1983.i.i, 2
  %472 = and i8 %471, 1
  store i8 %472, ptr inttoptr (i64 4576953078 to ptr), align 2
  store i8 %472, ptr inttoptr (i64 4576953079 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576954562 to ptr), align 2
  %ld2077.i.i = load i8, ptr inttoptr (i64 4576953076 to ptr), align 4
  %473 = and i8 %ld2077.i.i, 1
  %474 = xor i8 %473, 1
  store i8 %474, ptr inttoptr (i64 4576953080 to ptr), align 8
  store i8 %474, ptr inttoptr (i64 4576953081 to ptr), align 1
  %ld2100.i.i = load i8, ptr inttoptr (i64 4576953074 to ptr), align 2
  %ld2104.i.i = load i8, ptr inttoptr (i64 4576953080 to ptr), align 8
  %475 = and i8 %ld2100.i.i, 1
  %op2109.i.i3073 = and i8 %475, %ld2104.i.i
  store i8 %op2109.i.i3073, ptr inttoptr (i64 4576953082 to ptr), align 2
  store i8 %op2109.i.i3073, ptr inttoptr (i64 4576953083 to ptr), align 1
  %ld2128.i.i = load i8, ptr inttoptr (i64 4576953074 to ptr), align 2
  %ld2132.i.i = load i8, ptr inttoptr (i64 4576953076 to ptr), align 4
  %476 = xor i8 %ld2132.i.i, %ld2128.i.i
  %op2137.i.i3074 = and i8 %476, 1
  store i8 %op2137.i.i3074, ptr inttoptr (i64 4576953084 to ptr), align 4
  store i8 %op2137.i.i3074, ptr inttoptr (i64 4576953085 to ptr), align 1
  %ld2156.i.i = load i8, ptr inttoptr (i64 4576953074 to ptr), align 2
  %ld2160.i.i = load i8, ptr inttoptr (i64 4576953076 to ptr), align 4
  %477 = or i8 %ld2160.i.i, %ld2156.i.i
  %op2165.i.i3075 = and i8 %477, 1
  store i8 %op2165.i.i3075, ptr inttoptr (i64 4576953086 to ptr), align 2
  store i8 %op2165.i.i3075, ptr inttoptr (i64 4576953087 to ptr), align 1
  %ld2184.i.i = load i8, ptr inttoptr (i64 4576953074 to ptr), align 2
  %478 = and i8 %ld2184.i.i, 1
  %479 = xor i8 %478, 1
  store i8 %479, ptr inttoptr (i64 4576953088 to ptr), align 256
  store i8 %479, ptr inttoptr (i64 4576953089 to ptr), align 1
  %ld2207.i.i = load i8, ptr inttoptr (i64 4576953070 to ptr), align 2
  %480 = and i8 %ld2207.i.i, 7
  store i8 %480, ptr inttoptr (i64 4576953090 to ptr), align 2
  store i8 %480, ptr inttoptr (i64 4576953091 to ptr), align 1
  %ld2227.i.i = load i8, ptr inttoptr (i64 4576953090 to ptr), align 2
  %481 = and i8 %ld2227.i.i, 3
  store i8 %481, ptr inttoptr (i64 4576953092 to ptr), align 4
  store i8 %481, ptr inttoptr (i64 4576953093 to ptr), align 1
  %ld2250.i.i = load i8, ptr inttoptr (i64 4576953090 to ptr), align 2
  %482 = and i8 %ld2250.i.i, 1
  store i8 %482, ptr inttoptr (i64 4576953094 to ptr), align 2
  store i8 %482, ptr inttoptr (i64 4576953095 to ptr), align 1
  %shr2279.i.i = lshr i8 %ld2250.i.i, 1
  %op2282.i.i = and i8 %shr2279.i.i, 1
  store i8 %op2282.i.i, ptr inttoptr (i64 4576953096 to ptr), align 8
  store i8 %op2282.i.i, ptr inttoptr (i64 4576953097 to ptr), align 1
  %483 = lshr i8 %ld2250.i.i, 2
  %484 = and i8 %483, 1
  store i8 %484, ptr inttoptr (i64 4576953098 to ptr), align 2
  store i8 %484, ptr inttoptr (i64 4576953099 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576954561 to ptr), align 1
  %ld2344.i.i = load i8, ptr inttoptr (i64 4576953098 to ptr), align 2
  %485 = and i8 %ld2344.i.i, 1
  %486 = xor i8 %485, 1
  store i8 %486, ptr inttoptr (i64 4576953100 to ptr), align 4
  store i8 %486, ptr inttoptr (i64 4576953101 to ptr), align 1
  %ld2367.i.i = load i8, ptr inttoptr (i64 4576953070 to ptr), align 2
  %487 = and i8 %ld2367.i.i, 7
  store i8 %487, ptr inttoptr (i64 4576953102 to ptr), align 2
  store i8 %487, ptr inttoptr (i64 4576953103 to ptr), align 1
  %ld2387.i.i = load i8, ptr inttoptr (i64 4576953102 to ptr), align 2
  %488 = and i8 %ld2387.i.i, 1
  store i8 %488, ptr inttoptr (i64 4576953104 to ptr), align 16
  store i8 %488, ptr inttoptr (i64 4576953105 to ptr), align 1
  %shr2416.i.i = lshr i8 %ld2387.i.i, 1
  %op2419.i.i = and i8 %shr2416.i.i, 1
  store i8 %op2419.i.i, ptr inttoptr (i64 4576953106 to ptr), align 2
  store i8 %op2419.i.i, ptr inttoptr (i64 4576953107 to ptr), align 1
  %489 = lshr i8 %ld2387.i.i, 2
  %490 = and i8 %489, 1
  store i8 %490, ptr inttoptr (i64 4576953108 to ptr), align 4
  store i8 %490, ptr inttoptr (i64 4576953109 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576954538 to ptr), align 2
  %ld2481.i.i = load i8, ptr inttoptr (i64 4576953070 to ptr), align 2
  %491 = and i8 %ld2481.i.i, 7
  store i8 %491, ptr inttoptr (i64 4576953110 to ptr), align 2
  store i8 %491, ptr inttoptr (i64 4576953111 to ptr), align 1
  %ld2501.i.i = load i8, ptr inttoptr (i64 4576953110 to ptr), align 2
  %492 = and i8 %ld2501.i.i, 1
  store i8 %492, ptr inttoptr (i64 4576953112 to ptr), align 8
  store i8 %492, ptr inttoptr (i64 4576953113 to ptr), align 1
  %shr2530.i.i = lshr i8 %ld2501.i.i, 1
  %op2533.i.i = and i8 %shr2530.i.i, 1
  store i8 %op2533.i.i, ptr inttoptr (i64 4576953114 to ptr), align 2
  store i8 %op2533.i.i, ptr inttoptr (i64 4576953115 to ptr), align 1
  %493 = lshr i8 %ld2501.i.i, 2
  %494 = and i8 %493, 1
  store i8 %494, ptr inttoptr (i64 4576953116 to ptr), align 4
  store i8 %494, ptr inttoptr (i64 4576953117 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576954535 to ptr), align 1
  %ld2595.i.i = load i32, ptr inttoptr (i64 4576952830 to ptr), align 2
  %495 = trunc i32 %ld2595.i.i to i8
  %t2602.i.i = and i8 %495, 127
  store i8 %t2602.i.i, ptr inttoptr (i64 4576953118 to ptr), align 2
  store i8 %t2602.i.i, ptr inttoptr (i64 4576953119 to ptr), align 1
  %ld2618.i.i = load i8, ptr inttoptr (i64 4576953118 to ptr), align 2
  %496 = and i8 %ld2618.i.i, 127
  store i8 %496, ptr inttoptr (i64 4576953120 to ptr), align 32
  store i8 %496, ptr inttoptr (i64 4576953121 to ptr), align 1
  %ld2638.i.i = load i8, ptr inttoptr (i64 4576952638 to ptr), align 2
  %ld2642.i.i = load i8, ptr inttoptr (i64 4576953120 to ptr), align 32
  %497 = xor i8 %ld2642.i.i, %ld2638.i.i
  %498 = and i8 %497, 127
  %cmp2647.i.i = icmp eq i8 %498, 0
  %t2650.i.i = zext i1 %cmp2647.i.i to i8
  store i8 %t2650.i.i, ptr inttoptr (i64 4576953122 to ptr), align 2
  store i8 %t2650.i.i, ptr inttoptr (i64 4576953123 to ptr), align 1
  %ld2666.i.i = load i8, ptr inttoptr (i64 4576953122 to ptr), align 2
  %ld2670.i.i = load i8, ptr inttoptr (i64 4576953062 to ptr), align 2
  %499 = and i8 %ld2666.i.i, 1
  %op2675.i.i3076 = and i8 %499, %ld2670.i.i
  store i8 %op2675.i.i3076, ptr inttoptr (i64 4576953124 to ptr), align 4
  store i8 %op2675.i.i3076, ptr inttoptr (i64 4576953125 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953185 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953184 to ptr), align 32
  store i8 0, ptr inttoptr (i64 4576953190 to ptr), align 2
  %ld2704.i.i = load i8, ptr inttoptr (i64 4576953124 to ptr), align 4
  %500 = and i8 %ld2704.i.i, 1
  %cmp2707.i.i.not = icmp eq i8 %500, 0
  br i1 %cmp2707.i.i.not, label %ifend2792.i.i, label %ifend2751.i.i

ifend2751.i.i:                                    ; preds = %t_end1340.i.i
  store i8 1, ptr inttoptr (i64 4576953185 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953191 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953184 to ptr), align 32
  store i8 1, ptr inttoptr (i64 4576953190 to ptr), align 2
  br label %ifend2792.i.i

ifend2792.i.i:                                    ; preds = %t_end1340.i.i, %ifend2751.i.i
  %vid865.i.i.0 = phi i8 [ 1, %ifend2751.i.i ], [ 0, %t_end1340.i.i ]
  %component_id_id865.i.i.0 = phi i64 [ 281, %ifend2751.i.i ], [ 0, %t_end1340.i.i ]
  %component_top_id_id865.i.i.0 = phi i64 [ 627222406679762529, %ifend2751.i.i ], [ 0, %t_end1340.i.i ]
  %ld2794.i.i = load i8, ptr inttoptr (i64 4576953118 to ptr), align 2
  %501 = and i8 %ld2794.i.i, 127
  store i8 %501, ptr inttoptr (i64 4576953126 to ptr), align 2
  store i8 %501, ptr inttoptr (i64 4576953127 to ptr), align 1
  %ld2814.i.i = load i8, ptr inttoptr (i64 4576953126 to ptr), align 2
  %ld2818.i.i = load i8, ptr inttoptr (i64 4576952652 to ptr), align 4
  %502 = xor i8 %ld2818.i.i, %ld2814.i.i
  %503 = and i8 %502, 127
  %cmp2823.i.i = icmp eq i8 %503, 0
  %t2826.i.i = zext i1 %cmp2823.i.i to i8
  store i8 %t2826.i.i, ptr inttoptr (i64 4576953128 to ptr), align 8
  store i8 %t2826.i.i, ptr inttoptr (i64 4576953129 to ptr), align 1
  %ld2842.i.i = load i8, ptr inttoptr (i64 4576953128 to ptr), align 8
  %504 = and i8 %ld2842.i.i, 1
  %cmp2845.i.i.not = icmp eq i8 %504, 0
  br i1 %cmp2845.i.i.not, label %ifend2930.i.i, label %then2848.i.i

then2848.i.i:                                     ; preds = %ifend2792.i.i
  store i8 1, ptr inttoptr (i64 4576953185 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953195 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953184 to ptr), align 32
  store i8 1, ptr inttoptr (i64 4576953194 to ptr), align 2
  br label %ifend2930.i.i

ifend2930.i.i:                                    ; preds = %ifend2792.i.i, %then2848.i.i
  %vid865.i.i.1 = phi i8 [ 1, %then2848.i.i ], [ %vid865.i.i.0, %ifend2792.i.i ]
  %component_id_id865.i.i.1 = phi i64 [ 226, %then2848.i.i ], [ %component_id_id865.i.i.0, %ifend2792.i.i ]
  %component_top_id_id865.i.i.1 = phi i64 [ 4543289715153183163, %then2848.i.i ], [ %component_top_id_id865.i.i.0, %ifend2792.i.i ]
  %ld2932.i.i = load i8, ptr inttoptr (i64 4576952654 to ptr), align 2
  %ld2936.i.i = load i8, ptr inttoptr (i64 4576953126 to ptr), align 2
  %505 = xor i8 %ld2936.i.i, %ld2932.i.i
  %506 = and i8 %505, 127
  %cmp2941.i.i = icmp eq i8 %506, 0
  %t2944.i.i = zext i1 %cmp2941.i.i to i8
  store i8 %t2944.i.i, ptr inttoptr (i64 4576953130 to ptr), align 2
  store i8 %t2944.i.i, ptr inttoptr (i64 4576953131 to ptr), align 1
  %ld2960.i.i = load i8, ptr inttoptr (i64 4576953092 to ptr), align 4
  %507 = and i8 %ld2960.i.i, 3
  %ld2964.i.i = load i8, ptr inttoptr (i64 4576953130 to ptr), align 2
  %508 = shl i8 %ld2964.i.i, 2
  %509 = and i8 %508, 4
  %op2972.i.i3077 = or disjoint i8 %509, %507
  store i8 %op2972.i.i3077, ptr inttoptr (i64 4576953132 to ptr), align 4
  store i8 %op2972.i.i3077, ptr inttoptr (i64 4576953133 to ptr), align 1
  %ld2991.i.i = load i8, ptr inttoptr (i64 4576953130 to ptr), align 2
  %ld2995.i.i = load i8, ptr inttoptr (i64 4576953128 to ptr), align 8
  %510 = or i8 %ld2995.i.i, %ld2991.i.i
  %op3000.i.i3078 = and i8 %510, 1
  store i8 %op3000.i.i3078, ptr inttoptr (i64 4576953134 to ptr), align 2
  store i8 %op3000.i.i3078, ptr inttoptr (i64 4576953135 to ptr), align 1
  %ld3019.i.i = load i8, ptr inttoptr (i64 4576953134 to ptr), align 2
  %511 = and i8 %ld3019.i.i, 1
  %ld3023.i.i = load i8, ptr inttoptr (i64 4576953132 to ptr), align 4
  %512 = and i8 %ld3023.i.i, 7
  %shl3028.i.i = shl nuw i8 %511, %512
  store i8 %shl3028.i.i, ptr inttoptr (i64 4576953136 to ptr), align 16
  store i8 %shl3028.i.i, ptr inttoptr (i64 4576953137 to ptr), align 1
  %ld3047.i.i = load i8, ptr inttoptr (i64 4576953136 to ptr), align 16
  store i8 %ld3047.i.i, ptr inttoptr (i64 4576953138 to ptr), align 2
  store i8 %ld3047.i.i, ptr inttoptr (i64 4576953139 to ptr), align 1
  %ld3067.i.i = load i8, ptr inttoptr (i64 4576953118 to ptr), align 2
  %513 = and i8 %ld3067.i.i, 127
  store i8 %513, ptr inttoptr (i64 4576953140 to ptr), align 4
  store i8 %513, ptr inttoptr (i64 4576953141 to ptr), align 1
  %ld3087.i.i = load i8, ptr inttoptr (i64 4576953140 to ptr), align 4
  %ld3091.i.i = load i8, ptr inttoptr (i64 4576952664 to ptr), align 8
  %514 = xor i8 %ld3091.i.i, %ld3087.i.i
  %515 = and i8 %514, 127
  %cmp3096.i.i = icmp eq i8 %515, 0
  %t3099.i.i = zext i1 %cmp3096.i.i to i8
  store i8 %t3099.i.i, ptr inttoptr (i64 4576953142 to ptr), align 2
  store i8 %t3099.i.i, ptr inttoptr (i64 4576953143 to ptr), align 1
  %ld3115.i.i = load i8, ptr inttoptr (i64 4576953118 to ptr), align 2
  %516 = and i8 %ld3115.i.i, 127
  store i8 %516, ptr inttoptr (i64 4576953144 to ptr), align 8
  store i8 %516, ptr inttoptr (i64 4576953145 to ptr), align 1
  %ld3135.i.i = load i8, ptr inttoptr (i64 4576952730 to ptr), align 2
  %ld3139.i.i = load i8, ptr inttoptr (i64 4576953144 to ptr), align 8
  %517 = xor i8 %ld3139.i.i, %ld3135.i.i
  %518 = and i8 %517, 127
  %cmp3144.i.i = icmp eq i8 %518, 0
  %t3147.i.i = zext i1 %cmp3144.i.i to i8
  store i8 %t3147.i.i, ptr inttoptr (i64 4576953146 to ptr), align 2
  store i8 %t3147.i.i, ptr inttoptr (i64 4576953147 to ptr), align 1
  %ld3163.i.i = load i8, ptr inttoptr (i64 4576953144 to ptr), align 8
  %ld3167.i.i = load i8, ptr inttoptr (i64 4576952732 to ptr), align 4
  %519 = xor i8 %ld3167.i.i, %ld3163.i.i
  %520 = and i8 %519, 127
  %cmp3172.i.i = icmp eq i8 %520, 0
  %t3175.i.i = zext i1 %cmp3172.i.i to i8
  store i8 %t3175.i.i, ptr inttoptr (i64 4576953148 to ptr), align 4
  store i8 %t3175.i.i, ptr inttoptr (i64 4576953149 to ptr), align 1
  %ld3191.i.i = load i8, ptr inttoptr (i64 4576953146 to ptr), align 2
  %ld3195.i.i = load i8, ptr inttoptr (i64 4576953148 to ptr), align 4
  %521 = or i8 %ld3195.i.i, %ld3191.i.i
  %op3200.i.i3079 = and i8 %521, 1
  store i8 %op3200.i.i3079, ptr inttoptr (i64 4576953150 to ptr), align 2
  store i8 %op3200.i.i3079, ptr inttoptr (i64 4576953151 to ptr), align 1
  %ld3219.i.i = load i8, ptr inttoptr (i64 4576953150 to ptr), align 2
  %522 = and i8 %ld3219.i.i, 1
  %cmp3222.i.i.not = icmp eq i8 %522, 0
  br i1 %cmp3222.i.i.not, label %ifend3307.i.i, label %then3225.i.i

then3225.i.i:                                     ; preds = %ifend2930.i.i
  %cmp3236.i.i.not = icmp eq i64 %component_id_id865.i.i.1, 0
  %cmp3249.i.i.not = icmp eq i8 %vid865.i.i.1, 1
  %or.cond3156 = or i1 %cmp3249.i.i.not, %cmp3236.i.i.not
  br i1 %or.cond3156, label %ifend3266.i.i, label %then3255.i.i

then3255.i.i:                                     ; preds = %then3225.i.i
  store i64 %component_id_id865.i.i.1, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 159, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id865.i.i.1, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 2315099362905850646, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 164, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 0, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 1, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend3266.i.i

ifend3266.i.i:                                    ; preds = %then3225.i.i, %then3255.i.i
  store i8 1, ptr inttoptr (i64 4576953185 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953187 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953184 to ptr), align 32
  store i8 1, ptr inttoptr (i64 4576953186 to ptr), align 2
  br label %ifend3307.i.i

ifend3307.i.i:                                    ; preds = %ifend2930.i.i, %ifend3266.i.i
  %vid865.i.i.2 = phi i8 [ 1, %ifend3266.i.i ], [ %vid865.i.i.1, %ifend2930.i.i ]
  %component_id_id865.i.i.2 = phi i64 [ 159, %ifend3266.i.i ], [ %component_id_id865.i.i.1, %ifend2930.i.i ]
  %component_top_id_id865.i.i.2 = phi i64 [ 2315099362905850646, %ifend3266.i.i ], [ %component_top_id_id865.i.i.1, %ifend2930.i.i ]
  %ld3309.i.i = load i8, ptr inttoptr (i64 4576953144 to ptr), align 8
  %523 = lshr i8 %ld3309.i.i, 5
  %524 = and i8 %523, 1
  store i8 %524, ptr inttoptr (i64 4576953152 to ptr), align 64
  store i8 %524, ptr inttoptr (i64 4576953153 to ptr), align 1
  %ld3333.i.i = load i8, ptr inttoptr (i64 4576953152 to ptr), align 64
  %525 = and i8 %ld3333.i.i, 1
  %cmp3339.i.i = icmp eq i8 %525, 0
  %.3157 = select i1 %cmp3339.i.i, ptr inttoptr (i64 4576953008 to ptr), ptr inttoptr (i64 4576953000 to ptr)
  %cnd3355.i.i.in = load i32, ptr %.3157, align 8
  store i32 %cnd3355.i.i.in, ptr inttoptr (i64 4576953154 to ptr), align 2
  store i32 %cnd3355.i.i.in, ptr inttoptr (i64 4576953158 to ptr), align 2
  store i32 0, ptr inttoptr (i64 4576954214 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576954213 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576954223 to ptr), align 1
  %ld3383.i.i = load i8, ptr inttoptr (i64 4576953150 to ptr), align 2
  %526 = and i8 %ld3383.i.i, 1
  %cmp3386.i.i.not = icmp eq i8 %526, 0
  br i1 %cmp3386.i.i.not, label %ifend3471.i.i, label %ifend3430.i.i

ifend3430.i.i:                                    ; preds = %ifend3307.i.i
  %ld3392.i.i = load i32, ptr inttoptr (i64 4576953154 to ptr), align 2
  store i32 %ld3392.i.i, ptr inttoptr (i64 4576954214 to ptr), align 2
  store i32 %ld3392.i.i, ptr inttoptr (i64 4576954224 to ptr), align 16
  store i8 1, ptr inttoptr (i64 4576954213 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954223 to ptr), align 1
  br label %ifend3471.i.i

ifend3471.i.i:                                    ; preds = %ifend3307.i.i, %ifend3430.i.i
  %vid1894.i.i.0 = phi i32 [ %ld3392.i.i, %ifend3430.i.i ], [ 0, %ifend3307.i.i ]
  %component_id_id1894.i.i.0 = phi i64 [ 158, %ifend3430.i.i ], [ 0, %ifend3307.i.i ]
  %component_top_id_id1894.i.i.0 = phi i64 [ 2315099362905850646, %ifend3430.i.i ], [ 0, %ifend3307.i.i ]
  %ld3473.i.i = load i8, ptr inttoptr (i64 4576953118 to ptr), align 2
  %527 = and i8 %ld3473.i.i, 127
  store i8 %527, ptr inttoptr (i64 4576953162 to ptr), align 2
  store i8 %527, ptr inttoptr (i64 4576953163 to ptr), align 1
  %ld3493.i.i = load i8, ptr inttoptr (i64 4576953162 to ptr), align 2
  %ld3497.i.i = load i8, ptr inttoptr (i64 4576952750 to ptr), align 2
  %528 = xor i8 %ld3497.i.i, %ld3493.i.i
  %529 = and i8 %528, 127
  %cmp3502.i.i = icmp eq i8 %529, 0
  %t3505.i.i = zext i1 %cmp3502.i.i to i8
  store i8 %t3505.i.i, ptr inttoptr (i64 4576953164 to ptr), align 4
  store i8 %t3505.i.i, ptr inttoptr (i64 4576953165 to ptr), align 1
  %ld3521.i.i = load i8, ptr inttoptr (i64 4576952752 to ptr), align 16
  %ld3525.i.i = load i8, ptr inttoptr (i64 4576953162 to ptr), align 2
  %530 = xor i8 %ld3525.i.i, %ld3521.i.i
  %531 = and i8 %530, 127
  %cmp3530.i.i = icmp eq i8 %531, 0
  %t3533.i.i = zext i1 %cmp3530.i.i to i8
  store i8 %t3533.i.i, ptr inttoptr (i64 4576953166 to ptr), align 2
  store i8 %t3533.i.i, ptr inttoptr (i64 4576953167 to ptr), align 1
  %ld3549.i.i = load i8, ptr inttoptr (i64 4576953166 to ptr), align 2
  %ld3553.i.i = load i8, ptr inttoptr (i64 4576953164 to ptr), align 4
  %532 = or i8 %ld3553.i.i, %ld3549.i.i
  %op3558.i.i3080 = and i8 %532, 1
  store i8 %op3558.i.i3080, ptr inttoptr (i64 4576953168 to ptr), align 16
  store i8 %op3558.i.i3080, ptr inttoptr (i64 4576953169 to ptr), align 1
  %ld3577.i.i = load i8, ptr inttoptr (i64 4576953168 to ptr), align 16
  %533 = and i8 %ld3577.i.i, 1
  %cmp3580.i.i.not = icmp eq i8 %533, 0
  br i1 %cmp3580.i.i.not, label %ifend3665.i.i, label %then3583.i.i

then3583.i.i:                                     ; preds = %ifend3471.i.i
  %cmp3594.i.i.not = icmp eq i64 %component_id_id865.i.i.2, 0
  %cmp3607.i.i.not = icmp eq i8 %vid865.i.i.2, 1
  %or.cond3158 = or i1 %cmp3607.i.i.not, %cmp3594.i.i.not
  br i1 %or.cond3158, label %ifend3624.i.i, label %then3613.i.i

then3613.i.i:                                     ; preds = %then3583.i.i
  store i64 %component_id_id865.i.i.2, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 138, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id865.i.i.2, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 3150318956804994448, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 164, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 0, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 1, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend3624.i.i

ifend3624.i.i:                                    ; preds = %then3583.i.i, %then3613.i.i
  store i8 1, ptr inttoptr (i64 4576953185 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953193 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953184 to ptr), align 32
  store i8 1, ptr inttoptr (i64 4576953192 to ptr), align 8
  br label %ifend3665.i.i

ifend3665.i.i:                                    ; preds = %ifend3471.i.i, %ifend3624.i.i
  %vid865.i.i.3 = phi i8 [ 1, %ifend3624.i.i ], [ %vid865.i.i.2, %ifend3471.i.i ]
  %component_id_id865.i.i.3 = phi i64 [ 138, %ifend3624.i.i ], [ %component_id_id865.i.i.2, %ifend3471.i.i ]
  %component_top_id_id865.i.i.3 = phi i64 [ 3150318956804994448, %ifend3624.i.i ], [ %component_top_id_id865.i.i.2, %ifend3471.i.i ]
  store i8 0, ptr inttoptr (i64 4576953934 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576953933 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953935 to ptr), align 1
  %ld3677.i.i = load i8, ptr inttoptr (i64 4576953168 to ptr), align 16
  %534 = and i8 %ld3677.i.i, 1
  %cmp3680.i.i.not = icmp eq i8 %534, 0
  br i1 %cmp3680.i.i.not, label %ifend3855.i.i, label %ifend3765.i.i

ifend3765.i.i:                                    ; preds = %ifend3665.i.i
  store i8 1, ptr inttoptr (i64 4576953934 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953936 to ptr), align 16
  store i8 1, ptr inttoptr (i64 4576953933 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953935 to ptr), align 1
  %ld3767.i.i.pre = load i8, ptr inttoptr (i64 4576953168 to ptr), align 16
  %.pre3370 = and i8 %ld3767.i.i.pre, 1
  %535 = icmp eq i8 %.pre3370, 0
  br i1 %535, label %ifend3855.i.i, label %then3773.i.i

then3773.i.i:                                     ; preds = %ifend3765.i.i
  %ld3776.i.i = load i32, ptr inttoptr (i64 4576952792 to ptr), align 8
  %cmp3797.i.i.not = icmp eq i32 %vid1894.i.i.0, %ld3776.i.i
  %or.cond3159 = select i1 %cmp3386.i.i.not, i1 true, i1 %cmp3797.i.i.not
  br i1 %or.cond3159, label %ifend3814.i.i, label %then3803.i.i

then3803.i.i:                                     ; preds = %then3773.i.i
  %z3793.i.i = zext i32 %ld3776.i.i to i64
  %z3790.i.i = zext i32 %vid1894.i.i.0 to i64
  store i64 %component_id_id1894.i.i.0, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 135, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id1894.i.i.0, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 3150318956804994448, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 118, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %z3790.i.i, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z3793.i.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend3814.i.i

ifend3814.i.i:                                    ; preds = %then3773.i.i, %then3803.i.i
  %op3823.i.i3081 = or i32 %ld3776.i.i, %vid1894.i.i.0
  store i32 %ld3776.i.i, ptr inttoptr (i64 4576954214 to ptr), align 2
  store i32 %ld3776.i.i, ptr inttoptr (i64 4576954234 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576954213 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954233 to ptr), align 1
  br label %ifend3855.i.i

ifend3855.i.i:                                    ; preds = %ifend3665.i.i, %ifend3765.i.i, %ifend3814.i.i
  %component_top_id_id1614.i.i.03387 = phi i64 [ 3150318956804994448, %ifend3814.i.i ], [ 3150318956804994448, %ifend3765.i.i ], [ 0, %ifend3665.i.i ]
  %component_id_id1614.i.i.03386 = phi i64 [ 137, %ifend3814.i.i ], [ 137, %ifend3765.i.i ], [ 0, %ifend3665.i.i ]
  %vid1614.i.i.03385 = phi i64 [ 1, %ifend3814.i.i ], [ 1, %ifend3765.i.i ], [ 0, %ifend3665.i.i ]
  %vid1894.i.i.1 = phi i32 [ %op3823.i.i3081, %ifend3814.i.i ], [ %vid1894.i.i.0, %ifend3765.i.i ], [ %vid1894.i.i.0, %ifend3665.i.i ]
  %component_id_id1894.i.i.1 = phi i64 [ 135, %ifend3814.i.i ], [ %component_id_id1894.i.i.0, %ifend3765.i.i ], [ %component_id_id1894.i.i.0, %ifend3665.i.i ]
  %component_top_id_id1894.i.i.1 = phi i64 [ 3150318956804994448, %ifend3814.i.i ], [ %component_top_id_id1894.i.i.0, %ifend3765.i.i ], [ %component_top_id_id1894.i.i.0, %ifend3665.i.i ]
  %ld3857.i.i = load i8, ptr inttoptr (i64 4576953118 to ptr), align 2
  %536 = and i8 %ld3857.i.i, 127
  store i8 %536, ptr inttoptr (i64 4576953170 to ptr), align 2
  store i8 %536, ptr inttoptr (i64 4576953171 to ptr), align 1
  %ld3877.i.i = load i8, ptr inttoptr (i64 4576952754 to ptr), align 2
  %ld3881.i.i = load i8, ptr inttoptr (i64 4576953170 to ptr), align 2
  %537 = xor i8 %ld3881.i.i, %ld3877.i.i
  %538 = and i8 %537, 127
  %cmp3886.i.i = icmp eq i8 %538, 0
  %t3889.i.i = zext i1 %cmp3886.i.i to i8
  store i8 %t3889.i.i, ptr inttoptr (i64 4576953172 to ptr), align 4
  store i8 %t3889.i.i, ptr inttoptr (i64 4576953173 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4576953891 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953890 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576953900 to ptr), align 4
  %ld3915.i.i = load i8, ptr inttoptr (i64 4576953172 to ptr), align 4
  %539 = and i8 %ld3915.i.i, 1
  %cmp3918.i.i.not = icmp eq i8 %539, 0
  br i1 %cmp3918.i.i.not, label %ifend4003.i.i, label %ifend3962.i.i

ifend3962.i.i:                                    ; preds = %ifend3855.i.i
  %ld3924.i.i = load i32, ptr inttoptr (i64 4576953040 to ptr), align 16
  store i32 %ld3924.i.i, ptr inttoptr (i64 4576953891 to ptr), align 1
  store i32 %ld3924.i.i, ptr inttoptr (i64 4576953901 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953890 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953900 to ptr), align 4
  %540 = zext i32 %ld3924.i.i to i64
  br label %ifend4003.i.i

ifend4003.i.i:                                    ; preds = %ifend3855.i.i, %ifend3962.i.i
  %vid1571.i.i.0 = phi i64 [ %540, %ifend3962.i.i ], [ 0, %ifend3855.i.i ]
  %component_id_id1571.i.i.0 = phi i64 [ 118, %ifend3962.i.i ], [ 0, %ifend3855.i.i ]
  %component_top_id_id1571.i.i.0 = phi i64 [ 7929191248966111108, %ifend3962.i.i ], [ 0, %ifend3855.i.i ]
  %ld4005.i.i = load i8, ptr inttoptr (i64 4576953118 to ptr), align 2
  %541 = and i8 %ld4005.i.i, 127
  store i8 %541, ptr inttoptr (i64 4576953174 to ptr), align 2
  store i8 %541, ptr inttoptr (i64 4576953175 to ptr), align 1
  %ld4025.i.i = load i8, ptr inttoptr (i64 4576952756 to ptr), align 4
  %ld4029.i.i = load i8, ptr inttoptr (i64 4576953174 to ptr), align 2
  %542 = xor i8 %ld4029.i.i, %ld4025.i.i
  %543 = and i8 %542, 127
  %cmp4034.i.i = icmp eq i8 %543, 0
  %t4037.i.i = zext i1 %cmp4034.i.i to i8
  store i8 %t4037.i.i, ptr inttoptr (i64 4576953176 to ptr), align 8
  store i8 %t4037.i.i, ptr inttoptr (i64 4576953177 to ptr), align 1
  %ld4053.i.i = load i8, ptr inttoptr (i64 4576953176 to ptr), align 8
  %ld4057.i.i = load i8, ptr inttoptr (i64 4576953066 to ptr), align 2
  %544 = and i8 %ld4053.i.i, 1
  %op4062.i.i3082 = and i8 %544, %ld4057.i.i
  store i8 %op4062.i.i3082, ptr inttoptr (i64 4576953178 to ptr), align 2
  store i8 %op4062.i.i3082, ptr inttoptr (i64 4576953179 to ptr), align 1
  %ld4081.i.i = load i8, ptr inttoptr (i64 4576953174 to ptr), align 2
  %ld4085.i.i = load i8, ptr inttoptr (i64 4576952758 to ptr), align 2
  %545 = xor i8 %ld4085.i.i, %ld4081.i.i
  %546 = and i8 %545, 127
  %cmp4090.i.i = icmp eq i8 %546, 0
  %t4093.i.i = zext i1 %cmp4090.i.i to i8
  store i8 %t4093.i.i, ptr inttoptr (i64 4576953180 to ptr), align 4
  store i8 %t4093.i.i, ptr inttoptr (i64 4576953181 to ptr), align 1
  %ld4109.i.i = load i8, ptr inttoptr (i64 4576953178 to ptr), align 2
  %ld4113.i.i = load i8, ptr inttoptr (i64 4576953180 to ptr), align 4
  %547 = or i8 %ld4113.i.i, %ld4109.i.i
  %op4118.i.i3083 = and i8 %547, 1
  store i8 %op4118.i.i3083, ptr inttoptr (i64 4576953182 to ptr), align 2
  store i8 %op4118.i.i3083, ptr inttoptr (i64 4576953183 to ptr), align 1
  %ld4137.i.i = load i8, ptr inttoptr (i64 4576953182 to ptr), align 2
  %548 = and i8 %ld4137.i.i, 1
  %cmp4140.i.i.not = icmp eq i8 %548, 0
  br i1 %cmp4140.i.i.not, label %ifend4225.i.i, label %then4143.i.i

then4143.i.i:                                     ; preds = %ifend4003.i.i
  %cmp4154.i.i.not = icmp eq i64 %component_id_id865.i.i.3, 0
  %cmp4167.i.i.not = icmp eq i8 %vid865.i.i.3, 1
  %or.cond3160 = or i1 %cmp4167.i.i.not, %cmp4154.i.i.not
  br i1 %or.cond3160, label %ifend4184.i.i, label %then4173.i.i

then4173.i.i:                                     ; preds = %then4143.i.i
  store i64 %component_id_id865.i.i.3, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 100, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id865.i.i.3, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 2255166157509330082, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 164, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 0, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 1, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend4184.i.i

ifend4184.i.i:                                    ; preds = %then4143.i.i, %then4173.i.i
  store i8 1, ptr inttoptr (i64 4576953185 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953189 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953184 to ptr), align 32
  store i8 1, ptr inttoptr (i64 4576953188 to ptr), align 4
  br label %ifend4225.i.i

ifend4225.i.i:                                    ; preds = %ifend4003.i.i, %ifend4184.i.i
  %ld4227.i.i = load i32, ptr inttoptr (i64 4576952830 to ptr), align 2
  %549 = lshr i32 %ld4227.i.i, 7
  %550 = trunc i32 %549 to i8
  %t4235.i.i = and i8 %550, 31
  store i8 %t4235.i.i, ptr inttoptr (i64 4576953196 to ptr), align 4
  store i8 %t4235.i.i, ptr inttoptr (i64 4576953197 to ptr), align 1
  %ld4251.i.i = load i8, ptr inttoptr (i64 4576953196 to ptr), align 4
  %551 = shl i8 %ld4251.i.i, 2
  %552 = and i8 %551, 124
  store i8 %552, ptr inttoptr (i64 4576953198 to ptr), align 2
  store i8 %552, ptr inttoptr (i64 4576953199 to ptr), align 1
  %ld4274.i.i = load i8, ptr inttoptr (i64 4576953198 to ptr), align 2
  %553 = and i8 %ld4274.i.i, 127
  %cmp4278.i.i = icmp eq i8 %553, 0
  %t4281.i.i = zext i1 %cmp4278.i.i to i8
  store i8 %t4281.i.i, ptr inttoptr (i64 4576953200 to ptr), align 16
  store i8 %t4281.i.i, ptr inttoptr (i64 4576953201 to ptr), align 1
  %ld4297.i.i = load i8, ptr inttoptr (i64 4576953200 to ptr), align 16
  %554 = and i8 %ld4297.i.i, 1
  %555 = xor i8 %554, 1
  store i8 %555, ptr inttoptr (i64 4576953202 to ptr), align 2
  store i8 %555, ptr inttoptr (i64 4576953203 to ptr), align 1
  %ld4320.i.i = load i8, ptr inttoptr (i64 4576953185 to ptr), align 1
  %ld4324.i.i = load i8, ptr inttoptr (i64 4576953202 to ptr), align 2
  %556 = and i8 %ld4320.i.i, 1
  %op4329.i.i3084 = and i8 %556, %ld4324.i.i
  store i8 %op4329.i.i3084, ptr inttoptr (i64 4576953204 to ptr), align 4
  store i8 %op4329.i.i3084, ptr inttoptr (i64 4576953205 to ptr), align 1
  %ld4348.i.i = load i32, ptr inttoptr (i64 4576952830 to ptr), align 2
  %557 = lshr i32 %ld4348.i.i, 20
  %558 = trunc i32 %557 to i8
  %t4356.i.i = and i8 %558, 31
  store i8 %t4356.i.i, ptr inttoptr (i64 4576953206 to ptr), align 2
  store i8 %t4356.i.i, ptr inttoptr (i64 4576953207 to ptr), align 1
  %ld4372.i.i = load i8, ptr inttoptr (i64 4576953206 to ptr), align 2
  %559 = shl i8 %ld4372.i.i, 2
  %560 = and i8 %559, 124
  store i8 %560, ptr inttoptr (i64 4576953208 to ptr), align 8
  store i8 %560, ptr inttoptr (i64 4576953209 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4576953211 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953210 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576953215 to ptr), align 1
  %ld4411.i.i = load i8, ptr inttoptr (i64 4576952816 to ptr), align 16
  %561 = and i8 %ld4411.i.i, 1
  %cmp4414.i.i.not = icmp eq i8 %561, 0
  br i1 %cmp4414.i.i.not, label %ifend4499.i.i, label %ifend4458.i.i

ifend4458.i.i:                                    ; preds = %ifend4225.i.i
  %ld4420.i.i = load i32, ptr inttoptr (i64 4576954273 to ptr), align 1
  store i32 %ld4420.i.i, ptr inttoptr (i64 4576953211 to ptr), align 1
  store i32 %ld4420.i.i, ptr inttoptr (i64 4576953216 to ptr), align 128
  store i8 1, ptr inttoptr (i64 4576953210 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953215 to ptr), align 1
  br label %ifend4499.i.i

ifend4499.i.i:                                    ; preds = %ifend4225.i.i, %ifend4458.i.i
  %ld4501.i.i = load i32, ptr inttoptr (i64 4576953211 to ptr), align 1
  store i32 %ld4501.i.i, ptr inttoptr (i64 4576953220 to ptr), align 4
  store i32 %ld4501.i.i, ptr inttoptr (i64 4576953224 to ptr), align 8
  %ld4521.i.i = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %562 = lshr i32 %ld4521.i.i, 31
  %t4529.i.i = trunc nuw nsw i32 %562 to i8
  store i8 %t4529.i.i, ptr inttoptr (i64 4576953228 to ptr), align 4
  store i8 %t4529.i.i, ptr inttoptr (i64 4576953229 to ptr), align 1
  %ld4545.i.i = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %563 = lshr i32 %ld4545.i.i, 31
  %t4553.i.i = trunc nuw nsw i32 %563 to i8
  store i8 %t4553.i.i, ptr inttoptr (i64 4576953230 to ptr), align 2
  store i8 %t4553.i.i, ptr inttoptr (i64 4576953231 to ptr), align 1
  %ld4569.i.i = load i8, ptr inttoptr (i64 4576953230 to ptr), align 2
  %564 = and i8 %ld4569.i.i, 1
  %cmp4575.i.i = icmp eq i8 %564, 0
  br i1 %cmp4575.i.i, label %t_end4580.i.i, label %t_else4579.i.i

t_else4579.i.i:                                   ; preds = %ifend4499.i.i
  %ld4582.i.i = load i32, ptr inttoptr (i64 4576952612 to ptr), align 4
  br label %t_end4580.i.i

t_end4580.i.i:                                    ; preds = %ifend4499.i.i, %t_else4579.i.i
  %cnd4586.i.i = phi i32 [ %ld4582.i.i, %t_else4579.i.i ], [ 0, %ifend4499.i.i ]
  store i32 %cnd4586.i.i, ptr inttoptr (i64 4576953232 to ptr), align 16
  store i32 %cnd4586.i.i, ptr inttoptr (i64 4576953236 to ptr), align 4
  %ld4604.i.i = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %z4605.i.i = zext i32 %ld4604.i.i to i64
  %ld4608.i.i = load i32, ptr inttoptr (i64 4576953232 to ptr), align 16
  %z4609.i.i = zext i32 %ld4608.i.i to i64
  %shl4611.i.i = shl nuw i64 %z4609.i.i, 32
  %op4612.i.i = or disjoint i64 %shl4611.i.i, %z4605.i.i
  store i64 %op4612.i.i, ptr inttoptr (i64 4576953240 to ptr), align 8
  store i64 %op4612.i.i, ptr inttoptr (i64 4576953248 to ptr), align 32
  %ld4618.i.i = load i8, ptr inttoptr (i64 4576953082 to ptr), align 2
  %565 = and i8 %ld4618.i.i, 1
  %cmp4624.i.i = icmp eq i8 %565, 0
  br i1 %cmp4624.i.i, label %t_then4627.i.i, label %t_else4628.i.i

t_then4627.i.i:                                   ; preds = %t_end4580.i.i
  %ld4631.i.i = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %z4632.i.i = zext i32 %ld4631.i.i to i64
  br label %t_end4629.i.i

t_else4628.i.i:                                   ; preds = %t_end4580.i.i
  %ld4635.i.i = load i64, ptr inttoptr (i64 4576953240 to ptr), align 8
  br label %t_end4629.i.i

t_end4629.i.i:                                    ; preds = %t_else4628.i.i, %t_then4627.i.i
  %cnd4636.i.i = phi i64 [ %z4632.i.i, %t_then4627.i.i ], [ %ld4635.i.i, %t_else4628.i.i ]
  store i64 %cnd4636.i.i, ptr inttoptr (i64 4576953256 to ptr), align 8
  store i64 %cnd4636.i.i, ptr inttoptr (i64 4576953264 to ptr), align 16
  %ld4642.i.i = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %566 = sub i32 0, %ld4642.i.i
  store i32 %566, ptr inttoptr (i64 4576953272 to ptr), align 8
  store i32 %566, ptr inttoptr (i64 4576953276 to ptr), align 4
  %ld4663.i.i = load i8, ptr inttoptr (i64 4576953228 to ptr), align 4
  %567 = and i8 %ld4663.i.i, 1
  %cmp4669.i.i = icmp eq i8 %567, 0
  %.val3245 = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %.val3246 = load i32, ptr inttoptr (i64 4576953272 to ptr), align 8
  %cnd4685.i.i.in = select i1 %cmp4669.i.i, i32 %.val3245, i32 %.val3246
  store i32 %cnd4685.i.i.in, ptr inttoptr (i64 4576953280 to ptr), align 64
  store i32 %cnd4685.i.i.in, ptr inttoptr (i64 4576953284 to ptr), align 4
  %ld4703.i.i = load i8, ptr inttoptr (i64 4576953074 to ptr), align 2
  %568 = and i8 %ld4703.i.i, 1
  %cmp4709.i.i = icmp eq i8 %568, 0
  %.val3247 = load i32, ptr inttoptr (i64 4576953280 to ptr), align 64
  %.val3248 = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %cnd4725.i.i.in = select i1 %cmp4709.i.i, i32 %.val3247, i32 %.val3248
  store i32 %cnd4725.i.i.in, ptr inttoptr (i64 4576953288 to ptr), align 8
  store i32 %cnd4725.i.i.in, ptr inttoptr (i64 4576953292 to ptr), align 4
  %ld4743.i.i = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %cmp4747.i.i = icmp eq i32 %ld4743.i.i, 0
  %t4750.i.i = zext i1 %cmp4747.i.i to i8
  store i8 %t4750.i.i, ptr inttoptr (i64 4576953296 to ptr), align 16
  store i8 %t4750.i.i, ptr inttoptr (i64 4576953297 to ptr), align 1
  %ld4766.i.i = load i32, ptr inttoptr (i64 4576953220 to ptr), align 4
  %569 = lshr i32 %ld4766.i.i, 31
  %t4774.i.i = trunc nuw nsw i32 %569 to i8
  store i8 %t4774.i.i, ptr inttoptr (i64 4576953298 to ptr), align 2
  store i8 %t4774.i.i, ptr inttoptr (i64 4576953299 to ptr), align 1
  %ld4790.i.i = load i32, ptr inttoptr (i64 4576953211 to ptr), align 1
  store i32 %ld4790.i.i, ptr inttoptr (i64 4576953300 to ptr), align 4
  store i32 %ld4790.i.i, ptr inttoptr (i64 4576953304 to ptr), align 8
  %ld4810.i.i = load i32, ptr inttoptr (i64 4576953300 to ptr), align 4
  %t4817.i.i = trunc i32 %ld4810.i.i to i8
  store i8 %t4817.i.i, ptr inttoptr (i64 4576953308 to ptr), align 4
  store i8 %t4817.i.i, ptr inttoptr (i64 4576953309 to ptr), align 1
  %ld4833.i.i = load i32, ptr inttoptr (i64 4576953300 to ptr), align 4
  %t4840.i.i = trunc i32 %ld4833.i.i to i16
  store i16 %t4840.i.i, ptr inttoptr (i64 4576953310 to ptr), align 2
  store i16 %t4840.i.i, ptr inttoptr (i64 4576953312 to ptr), align 32
  %ld4856.i.i = load i8, ptr inttoptr (i64 4576953094 to ptr), align 2
  %570 = and i8 %ld4856.i.i, 1
  %cmp4862.i.i = icmp eq i8 %570, 0
  br i1 %cmp4862.i.i, label %t_then4865.i.i, label %t_else4866.i.i

t_then4865.i.i:                                   ; preds = %t_end4629.i.i
  %ld4869.i.i = load i8, ptr inttoptr (i64 4576953308 to ptr), align 4
  %z4870.i.i = zext i8 %ld4869.i.i to i32
  br label %t_end4867.i.i

t_else4866.i.i:                                   ; preds = %t_end4629.i.i
  %ld4873.i.i = load i16, ptr inttoptr (i64 4576953310 to ptr), align 2
  %z4874.i.i = zext i16 %ld4873.i.i to i32
  br label %t_end4867.i.i

t_end4867.i.i:                                    ; preds = %t_else4866.i.i, %t_then4865.i.i
  %cnd4878.i.i = phi i32 [ %z4870.i.i, %t_then4865.i.i ], [ %z4874.i.i, %t_else4866.i.i ]
  store i32 %cnd4878.i.i, ptr inttoptr (i64 4576953314 to ptr), align 2
  store i32 %cnd4878.i.i, ptr inttoptr (i64 4576953318 to ptr), align 2
  %ld4896.i.i = load i8, ptr inttoptr (i64 4576953096 to ptr), align 8
  %571 = and i8 %ld4896.i.i, 1
  %cmp4902.i.i = icmp eq i8 %571, 0
  %.3162 = select i1 %cmp4902.i.i, ptr inttoptr (i64 4576953314 to ptr), ptr inttoptr (i64 4576953300 to ptr)
  %cnd4918.i.i.in = load i32, ptr %.3162, align 2
  store i32 %cnd4918.i.i.in, ptr inttoptr (i64 4576953322 to ptr), align 2
  store i32 %cnd4918.i.i.in, ptr inttoptr (i64 4576953326 to ptr), align 2
  %ld4936.i.i = load i32, ptr inttoptr (i64 4576953322 to ptr), align 2
  store i32 %ld4936.i.i, ptr inttoptr (i64 4576953330 to ptr), align 2
  store i32 %ld4936.i.i, ptr inttoptr (i64 4576953334 to ptr), align 2
  %ld4956.i.i = load i32, ptr inttoptr (i64 4576953330 to ptr), align 2
  store i32 %ld4956.i.i, ptr inttoptr (i64 4576953338 to ptr), align 2
  store i32 %ld4956.i.i, ptr inttoptr (i64 4576953342 to ptr), align 2
  %ld4976.i.i = load i32, ptr inttoptr (i64 4576953338 to ptr), align 2
  %572 = lshr i32 %ld4976.i.i, 31
  %t4984.i.i = trunc nuw nsw i32 %572 to i8
  store i8 %t4984.i.i, ptr inttoptr (i64 4576953346 to ptr), align 2
  store i8 %t4984.i.i, ptr inttoptr (i64 4576953347 to ptr), align 1
  %ld5000.i.i = load i8, ptr inttoptr (i64 4576953346 to ptr), align 2
  %573 = and i8 %ld5000.i.i, 1
  %t5014.i.i = xor i8 %573, 1
  store i8 %t5014.i.i, ptr inttoptr (i64 4576953348 to ptr), align 4
  store i8 %t5014.i.i, ptr inttoptr (i64 4576953349 to ptr), align 1
  store i8 %573, ptr inttoptr (i64 4576953350 to ptr), align 2
  store i8 %573, ptr inttoptr (i64 4576953351 to ptr), align 1
  %ld5036.i.i = load i32, ptr inttoptr (i64 4576953338 to ptr), align 2
  %574 = lshr i32 %ld5036.i.i, 29
  %575 = trunc nuw nsw i32 %574 to i8
  %t5044.i.i = and i8 %575, 3
  store i8 %t5044.i.i, ptr inttoptr (i64 4576953352 to ptr), align 8
  store i8 %t5044.i.i, ptr inttoptr (i64 4576953353 to ptr), align 1
  %ld5060.i.i = load i32, ptr inttoptr (i64 4576953338 to ptr), align 2
  %576 = and i32 %ld5060.i.i, 536870911
  store i32 %576, ptr inttoptr (i64 4576953354 to ptr), align 2
  store i32 %576, ptr inttoptr (i64 4576953358 to ptr), align 2
  %ld5083.i.i = load i32, ptr inttoptr (i64 4576953211 to ptr), align 1
  store i32 %ld5083.i.i, ptr inttoptr (i64 4576953362 to ptr), align 2
  store i32 %ld5083.i.i, ptr inttoptr (i64 4576953366 to ptr), align 2
  %ld5103.i.i = load i32, ptr inttoptr (i64 4576953211 to ptr), align 1
  store i32 %ld5103.i.i, ptr inttoptr (i64 4576953370 to ptr), align 2
  store i32 %ld5103.i.i, ptr inttoptr (i64 4576953374 to ptr), align 2
  %ld5123.i.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %577 = trunc i32 %ld5123.i.i to i8
  %t5130.i.i = and i8 %577, 31
  store i8 %t5130.i.i, ptr inttoptr (i64 4576953378 to ptr), align 2
  store i8 %t5130.i.i, ptr inttoptr (i64 4576953379 to ptr), align 1
  %ld5146.i.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %578 = trunc i32 %ld5146.i.i to i8
  %t5153.i.i = and i8 %578, 31
  store i8 %t5153.i.i, ptr inttoptr (i64 4576953380 to ptr), align 4
  store i8 %t5153.i.i, ptr inttoptr (i64 4576953381 to ptr), align 1
  %ld5169.i.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %579 = sub i32 0, %ld5169.i.i
  store i32 %579, ptr inttoptr (i64 4576953382 to ptr), align 2
  store i32 %579, ptr inttoptr (i64 4576953386 to ptr), align 2
  %ld5191.i.i = load i8, ptr inttoptr (i64 4576953068 to ptr), align 4
  %580 = and i8 %ld5191.i.i, 1
  %cmp5197.i.i = icmp eq i8 %580, 0
  %.val3249 = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %.val3250 = load i32, ptr inttoptr (i64 4576953382 to ptr), align 2
  %cnd5213.i.i.in = select i1 %cmp5197.i.i, i32 %.val3249, i32 %.val3250
  store i32 %cnd5213.i.i.in, ptr inttoptr (i64 4576953390 to ptr), align 2
  store i32 %cnd5213.i.i.in, ptr inttoptr (i64 4576953394 to ptr), align 2
  %ld5231.i.i = load i32, ptr inttoptr (i64 4576952830 to ptr), align 2
  %581 = lshr i32 %ld5231.i.i, 15
  %582 = trunc i32 %581 to i8
  %t5239.i.i = and i8 %582, 31
  store i8 %t5239.i.i, ptr inttoptr (i64 4576953398 to ptr), align 2
  store i8 %t5239.i.i, ptr inttoptr (i64 4576953399 to ptr), align 1
  %ld5255.i.i = load i8, ptr inttoptr (i64 4576953398 to ptr), align 2
  %583 = shl i8 %ld5255.i.i, 2
  %584 = and i8 %583, 124
  store i8 %584, ptr inttoptr (i64 4576953400 to ptr), align 8
  store i8 %584, ptr inttoptr (i64 4576953401 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4576953403 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953402 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576953407 to ptr), align 1
  %ld5294.i.i = load i8, ptr inttoptr (i64 4576952816 to ptr), align 16
  %585 = and i8 %ld5294.i.i, 1
  %cmp5297.i.i.not = icmp eq i8 %585, 0
  br i1 %cmp5297.i.i.not, label %ifend5382.i.i, label %ifend5341.i.i

ifend5341.i.i:                                    ; preds = %t_end4867.i.i
  %ld5303.i.i = load i32, ptr inttoptr (i64 4576954281 to ptr), align 1
  store i32 %ld5303.i.i, ptr inttoptr (i64 4576953403 to ptr), align 1
  store i32 %ld5303.i.i, ptr inttoptr (i64 4576953408 to ptr), align 64
  store i8 1, ptr inttoptr (i64 4576953402 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953407 to ptr), align 1
  br label %ifend5382.i.i

ifend5382.i.i:                                    ; preds = %t_end4867.i.i, %ifend5341.i.i
  %ld5384.i.i = load i32, ptr inttoptr (i64 4576953403 to ptr), align 1
  store i32 %ld5384.i.i, ptr inttoptr (i64 4576953418 to ptr), align 2
  store i32 %ld5384.i.i, ptr inttoptr (i64 4576953422 to ptr), align 2
  %ld5404.i.i = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %586 = lshr i32 %ld5404.i.i, 31
  %t5412.i.i = trunc nuw nsw i32 %586 to i8
  store i8 %t5412.i.i, ptr inttoptr (i64 4576953426 to ptr), align 2
  store i8 %t5412.i.i, ptr inttoptr (i64 4576953427 to ptr), align 1
  %ld5428.i.i = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %587 = lshr i32 %ld5428.i.i, 31
  %t5436.i.i = trunc nuw nsw i32 %587 to i8
  store i8 %t5436.i.i, ptr inttoptr (i64 4576953428 to ptr), align 4
  store i8 %t5436.i.i, ptr inttoptr (i64 4576953429 to ptr), align 1
  %ld5452.i.i = load i8, ptr inttoptr (i64 4576953428 to ptr), align 4
  %588 = and i8 %ld5452.i.i, 1
  %cmp5458.i.i = icmp eq i8 %588, 0
  br i1 %cmp5458.i.i, label %t_end5463.i.i, label %t_else5462.i.i

t_else5462.i.i:                                   ; preds = %ifend5382.i.i
  %ld5465.i.i = load i32, ptr inttoptr (i64 4576952628 to ptr), align 4
  br label %t_end5463.i.i

t_end5463.i.i:                                    ; preds = %ifend5382.i.i, %t_else5462.i.i
  %cnd5469.i.i = phi i32 [ %ld5465.i.i, %t_else5462.i.i ], [ 0, %ifend5382.i.i ]
  store i32 %cnd5469.i.i, ptr inttoptr (i64 4576953430 to ptr), align 2
  store i32 %cnd5469.i.i, ptr inttoptr (i64 4576953434 to ptr), align 2
  %ld5487.i.i = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %z5488.i.i = zext i32 %ld5487.i.i to i64
  %ld5491.i.i = load i32, ptr inttoptr (i64 4576953430 to ptr), align 2
  %z5492.i.i = zext i32 %ld5491.i.i to i64
  %shl5494.i.i = shl nuw i64 %z5492.i.i, 32
  %op5495.i.i = or disjoint i64 %shl5494.i.i, %z5488.i.i
  store i64 %op5495.i.i, ptr inttoptr (i64 4576953438 to ptr), align 2
  store i64 %op5495.i.i, ptr inttoptr (i64 4576953446 to ptr), align 2
  %ld5501.i.i = load i8, ptr inttoptr (i64 4576953084 to ptr), align 4
  %589 = and i8 %ld5501.i.i, 1
  %cmp5507.i.i = icmp eq i8 %589, 0
  br i1 %cmp5507.i.i, label %t_then5510.i.i, label %t_else5511.i.i

t_then5510.i.i:                                   ; preds = %t_end5463.i.i
  %ld5514.i.i = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %z5515.i.i = zext i32 %ld5514.i.i to i64
  br label %t_end5512.i.i

t_else5511.i.i:                                   ; preds = %t_end5463.i.i
  %ld5518.i.i = load i64, ptr inttoptr (i64 4576953438 to ptr), align 2
  br label %t_end5512.i.i

t_end5512.i.i:                                    ; preds = %t_else5511.i.i, %t_then5510.i.i
  %cnd5519.i.i = phi i64 [ %z5515.i.i, %t_then5510.i.i ], [ %ld5518.i.i, %t_else5511.i.i ]
  store i64 %cnd5519.i.i, ptr inttoptr (i64 4576953454 to ptr), align 2
  store i64 %cnd5519.i.i, ptr inttoptr (i64 4576953462 to ptr), align 2
  %ld5525.i.i = load i64, ptr inttoptr (i64 4576953454 to ptr), align 2
  %ld5527.i.i = load i64, ptr inttoptr (i64 4576953256 to ptr), align 8
  %op5528.i.i = mul i64 %ld5527.i.i, %ld5525.i.i
  store i64 %op5528.i.i, ptr inttoptr (i64 4576953470 to ptr), align 2
  store i64 %op5528.i.i, ptr inttoptr (i64 4576953478 to ptr), align 2
  %ld5534.i.i = load i64, ptr inttoptr (i64 4576953470 to ptr), align 2
  %t5537.i.i = trunc i64 %ld5534.i.i to i32
  store i32 %t5537.i.i, ptr inttoptr (i64 4576953486 to ptr), align 2
  store i32 %t5537.i.i, ptr inttoptr (i64 4576953490 to ptr), align 2
  %ld5553.i.i = load i64, ptr inttoptr (i64 4576953470 to ptr), align 2
  %shr5554.i.i = lshr i64 %ld5553.i.i, 32
  %t5559.i.i = trunc nuw i64 %shr5554.i.i to i32
  store i32 %t5559.i.i, ptr inttoptr (i64 4576953494 to ptr), align 2
  store i32 %t5559.i.i, ptr inttoptr (i64 4576953498 to ptr), align 2
  %ld5575.i.i = load i8, ptr inttoptr (i64 4576953086 to ptr), align 2
  %590 = and i8 %ld5575.i.i, 1
  %cmp5581.i.i = icmp eq i8 %590, 0
  %.val3251 = load i32, ptr inttoptr (i64 4576953486 to ptr), align 2
  %.val3252 = load i32, ptr inttoptr (i64 4576953494 to ptr), align 2
  %cnd5597.i.i.in = select i1 %cmp5581.i.i, i32 %.val3251, i32 %.val3252
  store i32 %cnd5597.i.i.in, ptr inttoptr (i64 4576953502 to ptr), align 2
  store i32 %cnd5597.i.i.in, ptr inttoptr (i64 4576953506 to ptr), align 2
  %ld5615.i.i = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %591 = sub i32 0, %ld5615.i.i
  store i32 %591, ptr inttoptr (i64 4576953510 to ptr), align 2
  store i32 %591, ptr inttoptr (i64 4576953514 to ptr), align 2
  %ld5637.i.i = load i8, ptr inttoptr (i64 4576953426 to ptr), align 2
  %592 = and i8 %ld5637.i.i, 1
  %cmp5643.i.i = icmp eq i8 %592, 0
  %.val3253 = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %.val3254 = load i32, ptr inttoptr (i64 4576953510 to ptr), align 2
  %cnd5659.i.i.in = select i1 %cmp5643.i.i, i32 %.val3253, i32 %.val3254
  store i32 %cnd5659.i.i.in, ptr inttoptr (i64 4576953518 to ptr), align 2
  store i32 %cnd5659.i.i.in, ptr inttoptr (i64 4576953522 to ptr), align 2
  %ld5677.i.i = load i8, ptr inttoptr (i64 4576953074 to ptr), align 2
  %593 = and i8 %ld5677.i.i, 1
  %cmp5683.i.i = icmp eq i8 %593, 0
  %.val3255 = load i32, ptr inttoptr (i64 4576953518 to ptr), align 2
  %.val3256 = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %cnd5699.i.i.in = select i1 %cmp5683.i.i, i32 %.val3255, i32 %.val3256
  store i32 %cnd5699.i.i.in, ptr inttoptr (i64 4576953526 to ptr), align 2
  store i32 %cnd5699.i.i.in, ptr inttoptr (i64 4576953530 to ptr), align 2
  %ld5717.i.i = load i32, ptr inttoptr (i64 4576953526 to ptr), align 2
  %ld5723.i.i = load i32, ptr inttoptr (i64 4576953288 to ptr), align 8
  %bz.i.i = icmp eq i32 %ld5723.i.i, 0
  %narrow3085 = tail call i32 @llvm.umax.i32(i32 %ld5723.i.i, i32 1)
  %594 = udiv i32 %ld5717.i.i, %narrow3085
  %narrow3086 = select i1 %bz.i.i, i32 0, i32 %594
  store i32 %narrow3086, ptr inttoptr (i64 4576953534 to ptr), align 2
  store i32 %narrow3086, ptr inttoptr (i64 4576953538 to ptr), align 2
  %ld5758.i.i = load i32, ptr inttoptr (i64 4576953534 to ptr), align 2
  %595 = sub i32 0, %ld5758.i.i
  store i32 %595, ptr inttoptr (i64 4576953542 to ptr), align 2
  store i32 %595, ptr inttoptr (i64 4576953546 to ptr), align 2
  %ld5780.i.i = load i32, ptr inttoptr (i64 4576953526 to ptr), align 2
  %ld5786.i.i = load i32, ptr inttoptr (i64 4576953288 to ptr), align 8
  %bz5799.i.i = icmp eq i32 %ld5786.i.i, 0
  %narrow3087 = tail call i32 @llvm.umax.i32(i32 %ld5786.i.i, i32 1)
  %596 = urem i32 %ld5780.i.i, %narrow3087
  %rz.i.i.v = select i1 %bz5799.i.i, i32 %ld5780.i.i, i32 %596
  store i32 %rz.i.i.v, ptr inttoptr (i64 4576953550 to ptr), align 2
  store i32 %rz.i.i.v, ptr inttoptr (i64 4576953554 to ptr), align 2
  %ld5823.i.i = load i32, ptr inttoptr (i64 4576953550 to ptr), align 2
  %597 = sub i32 0, %ld5823.i.i
  store i32 %597, ptr inttoptr (i64 4576953558 to ptr), align 2
  store i32 %597, ptr inttoptr (i64 4576953562 to ptr), align 2
  %ld5845.i.i = load i32, ptr inttoptr (i64 4576953418 to ptr), align 2
  %598 = lshr i32 %ld5845.i.i, 31
  %t5853.i.i = trunc nuw nsw i32 %598 to i8
  store i8 %t5853.i.i, ptr inttoptr (i64 4576953566 to ptr), align 2
  store i8 %t5853.i.i, ptr inttoptr (i64 4576953567 to ptr), align 1
  %ld5869.i.i = load i8, ptr inttoptr (i64 4576953566 to ptr), align 2
  %ld5873.i.i = load i8, ptr inttoptr (i64 4576953088 to ptr), align 256
  %599 = and i8 %ld5869.i.i, 1
  %op5878.i.i3088 = and i8 %599, %ld5873.i.i
  store i8 %op5878.i.i3088, ptr inttoptr (i64 4576953568 to ptr), align 32
  store i8 %op5878.i.i3088, ptr inttoptr (i64 4576953569 to ptr), align 1
  %ld5897.i.i = load i8, ptr inttoptr (i64 4576953568 to ptr), align 32
  %600 = and i8 %ld5897.i.i, 1
  %cmp5903.i.i = icmp eq i8 %600, 0
  %.val3257 = load i32, ptr inttoptr (i64 4576953550 to ptr), align 2
  %.val3258 = load i32, ptr inttoptr (i64 4576953558 to ptr), align 2
  %cnd5919.i.i.in = select i1 %cmp5903.i.i, i32 %.val3257, i32 %.val3258
  store i32 %cnd5919.i.i.in, ptr inttoptr (i64 4576953570 to ptr), align 2
  store i32 %cnd5919.i.i.in, ptr inttoptr (i64 4576953574 to ptr), align 2
  %ld5937.i.i = load i8, ptr inttoptr (i64 4576953298 to ptr), align 2
  %ld5941.i.i = load i8, ptr inttoptr (i64 4576953566 to ptr), align 2
  %601 = xor i8 %ld5941.i.i, %ld5937.i.i
  %op5946.i.i3089 = and i8 %601, 1
  store i8 %op5946.i.i3089, ptr inttoptr (i64 4576953578 to ptr), align 2
  store i8 %op5946.i.i3089, ptr inttoptr (i64 4576953579 to ptr), align 1
  %ld5965.i.i = load i8, ptr inttoptr (i64 4576953088 to ptr), align 256
  %ld5969.i.i = load i8, ptr inttoptr (i64 4576953578 to ptr), align 2
  %602 = and i8 %ld5965.i.i, 1
  %op5974.i.i3090 = and i8 %602, %ld5969.i.i
  store i8 %op5974.i.i3090, ptr inttoptr (i64 4576953580 to ptr), align 4
  store i8 %op5974.i.i3090, ptr inttoptr (i64 4576953581 to ptr), align 1
  %ld5993.i.i = load i8, ptr inttoptr (i64 4576953580 to ptr), align 4
  %603 = and i8 %ld5993.i.i, 1
  %cmp5999.i.i = icmp eq i8 %603, 0
  %.val3259 = load i32, ptr inttoptr (i64 4576953534 to ptr), align 2
  %.val3260 = load i32, ptr inttoptr (i64 4576953542 to ptr), align 2
  %cnd6015.i.i.in = select i1 %cmp5999.i.i, i32 %.val3259, i32 %.val3260
  store i32 %cnd6015.i.i.in, ptr inttoptr (i64 4576953582 to ptr), align 2
  store i32 %cnd6015.i.i.in, ptr inttoptr (i64 4576953586 to ptr), align 2
  %ld6033.i.i = load i8, ptr inttoptr (i64 4576953296 to ptr), align 16
  %604 = and i8 %ld6033.i.i, 1
  %cmp6039.i.i = icmp eq i8 %604, 0
  %cnd6055.i.i.in.in = select i1 %cmp6039.i.i, ptr inttoptr (i64 4576953582 to ptr), ptr inttoptr (i64 4576952620 to ptr)
  %cnd6055.i.i.in = load i32, ptr %cnd6055.i.i.in.in, align 2
  store i32 %cnd6055.i.i.in, ptr inttoptr (i64 4576953590 to ptr), align 2
  store i32 %cnd6055.i.i.in, ptr inttoptr (i64 4576953594 to ptr), align 2
  %ld6073.i.i = load i8, ptr inttoptr (i64 4576953076 to ptr), align 4
  %605 = and i8 %ld6073.i.i, 1
  %cmp6079.i.i = icmp eq i8 %605, 0
  %.val3261 = load i32, ptr inttoptr (i64 4576953590 to ptr), align 2
  %.val3262 = load i32, ptr inttoptr (i64 4576953570 to ptr), align 2
  %cnd6095.i.i.in = select i1 %cmp6079.i.i, i32 %.val3261, i32 %.val3262
  store i32 %cnd6095.i.i.in, ptr inttoptr (i64 4576953598 to ptr), align 2
  store i32 %cnd6095.i.i.in, ptr inttoptr (i64 4576953602 to ptr), align 2
  %ld6113.i.i = load i8, ptr inttoptr (i64 4576953078 to ptr), align 2
  %606 = and i8 %ld6113.i.i, 1
  %cmp6119.i.i = icmp eq i8 %606, 0
  %.val3263 = load i32, ptr inttoptr (i64 4576953502 to ptr), align 2
  %.val3264 = load i32, ptr inttoptr (i64 4576953598 to ptr), align 2
  %cnd6135.i.i.in = select i1 %cmp6119.i.i, i32 %.val3263, i32 %.val3264
  store i32 %cnd6135.i.i.in, ptr inttoptr (i64 4576953606 to ptr), align 2
  store i32 %cnd6135.i.i.in, ptr inttoptr (i64 4576953610 to ptr), align 2
  %ld6153.i.i = load i8, ptr inttoptr (i64 4576953124 to ptr), align 4
  %607 = and i8 %ld6153.i.i, 1
  %cmp6156.i.i.not = icmp eq i8 %607, 0
  br i1 %cmp6156.i.i.not, label %ifend6241.i.i, label %then6159.i.i

then6159.i.i:                                     ; preds = %t_end5512.i.i
  %ld6162.i.i = load i32, ptr inttoptr (i64 4576953606 to ptr), align 2
  %cmp6170.i.i.not = icmp eq i64 %component_id_id1894.i.i.1, 0
  %cmp6183.i.i.not = icmp eq i32 %vid1894.i.i.1, %ld6162.i.i
  %or.cond3164 = select i1 %cmp6170.i.i.not, i1 true, i1 %cmp6183.i.i.not
  br i1 %or.cond3164, label %ifend6200.i.i, label %then6189.i.i

then6189.i.i:                                     ; preds = %then6159.i.i
  %z6179.i.i = zext i32 %ld6162.i.i to i64
  %z6176.i.i = zext i32 %vid1894.i.i.1 to i64
  store i64 %component_id_id1894.i.i.1, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 280, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id1894.i.i.1, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 627222406679762529, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 118, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %z6176.i.i, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z6179.i.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend6200.i.i

ifend6200.i.i:                                    ; preds = %then6159.i.i, %then6189.i.i
  %op6209.i.i3091 = or i32 %ld6162.i.i, %vid1894.i.i.1
  store i32 %ld6162.i.i, ptr inttoptr (i64 4576954214 to ptr), align 2
  store i32 %ld6162.i.i, ptr inttoptr (i64 4576954229 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954213 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954228 to ptr), align 4
  br label %ifend6241.i.i

ifend6241.i.i:                                    ; preds = %t_end5512.i.i, %ifend6200.i.i
  %vid1894.i.i.2 = phi i32 [ %op6209.i.i3091, %ifend6200.i.i ], [ %vid1894.i.i.1, %t_end5512.i.i ]
  %component_id_id1894.i.i.2 = phi i64 [ 280, %ifend6200.i.i ], [ %component_id_id1894.i.i.1, %t_end5512.i.i ]
  %component_top_id_id1894.i.i.2 = phi i64 [ 627222406679762529, %ifend6200.i.i ], [ %component_top_id_id1894.i.i.1, %t_end5512.i.i ]
  %ld6243.i.i = load i32, ptr inttoptr (i64 4576953403 to ptr), align 1
  store i32 %ld6243.i.i, ptr inttoptr (i64 4576953614 to ptr), align 2
  store i32 %ld6243.i.i, ptr inttoptr (i64 4576953618 to ptr), align 2
  %ld6263.i.i = load i32, ptr inttoptr (i64 4576953614 to ptr), align 2
  %ld6269.i.i = load i32, ptr inttoptr (i64 4576952992 to ptr), align 32
  %add.narrowed3092 = add i32 %ld6269.i.i, %ld6263.i.i
  %add.narrowed.overflow3093 = icmp ult i32 %add.narrowed3092, %ld6263.i.i
  store i32 %add.narrowed3092, ptr inttoptr (i64 4576953622 to ptr), align 2
  store i32 %add.narrowed3092, ptr inttoptr (i64 4576953626 to ptr), align 2
  %t6312.i.i = zext i1 %add.narrowed.overflow3093 to i8
  store i8 %t6312.i.i, ptr inttoptr (i64 4576954560 to ptr), align 64
  store i32 0, ptr inttoptr (i64 4576953631 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953630 to ptr), align 2
  store i8 0, ptr inttoptr (i64 4576953635 to ptr), align 1
  %ld6324.i.i = load i8, ptr inttoptr (i64 4576953134 to ptr), align 2
  %608 = and i8 %ld6324.i.i, 1
  %cmp6327.i.i.not = icmp eq i8 %608, 0
  br i1 %cmp6327.i.i.not, label %ifend6412.i.i, label %ifend6371.i.i

ifend6371.i.i:                                    ; preds = %ifend6241.i.i
  %ld6333.i.i = load i32, ptr inttoptr (i64 4576953622 to ptr), align 2
  store i32 %ld6333.i.i, ptr inttoptr (i64 4576953631 to ptr), align 1
  store i32 %ld6333.i.i, ptr inttoptr (i64 4576953636 to ptr), align 4
  store i8 1, ptr inttoptr (i64 4576953630 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953635 to ptr), align 1
  br label %ifend6412.i.i

ifend6412.i.i:                                    ; preds = %ifend6241.i.i, %ifend6371.i.i
  %ld6414.i.i = load i32, ptr inttoptr (i64 4576953631 to ptr), align 1
  store i32 %ld6414.i.i, ptr inttoptr (i64 4576953640 to ptr), align 8
  store i32 %ld6414.i.i, ptr inttoptr (i64 4576953644 to ptr), align 4
  %ld6434.i.i = load i32, ptr inttoptr (i64 4576953640 to ptr), align 8
  %ld6438.i.i = load i32, ptr inttoptr (i64 4576952656 to ptr), align 16
  %cmp6441.i.i = icmp ult i32 %ld6434.i.i, %ld6438.i.i
  %t6444.i.i = zext i1 %cmp6441.i.i to i8
  store i8 %t6444.i.i, ptr inttoptr (i64 4576953648 to ptr), align 16
  store i8 %t6444.i.i, ptr inttoptr (i64 4576953649 to ptr), align 1
  %ld6460.i.i = load i8, ptr inttoptr (i64 4576953648 to ptr), align 16
  %609 = and i8 %ld6460.i.i, 1
  %610 = xor i8 %609, 1
  store i8 %610, ptr inttoptr (i64 4576953650 to ptr), align 2
  store i8 %610, ptr inttoptr (i64 4576953651 to ptr), align 1
  %ld6483.i.i = load i32, ptr inttoptr (i64 4576952666 to ptr), align 2
  %ld6487.i.i = load i32, ptr inttoptr (i64 4576953640 to ptr), align 8
  %cmp6492.i.i = icmp eq i32 %ld6483.i.i, %ld6487.i.i
  %t6495.i.i = zext i1 %cmp6492.i.i to i8
  store i8 %t6495.i.i, ptr inttoptr (i64 4576953652 to ptr), align 4
  store i8 %t6495.i.i, ptr inttoptr (i64 4576953653 to ptr), align 1
  %ld6511.i.i = load i32, ptr inttoptr (i64 4576952674 to ptr), align 2
  %ld6515.i.i = load i32, ptr inttoptr (i64 4576953640 to ptr), align 8
  %cmp6520.i.i = icmp eq i32 %ld6511.i.i, %ld6515.i.i
  %t6523.i.i = zext i1 %cmp6520.i.i to i8
  store i8 %t6523.i.i, ptr inttoptr (i64 4576953654 to ptr), align 2
  store i8 %t6523.i.i, ptr inttoptr (i64 4576953655 to ptr), align 1
  %ld6539.i.i = load i8, ptr inttoptr (i64 4576953654 to ptr), align 2
  %611 = and i8 %ld6539.i.i, 1
  store i8 %611, ptr inttoptr (i64 4576953656 to ptr), align 8
  store i8 %611, ptr inttoptr (i64 4576953657 to ptr), align 1
  %ld6559.i.i = load i8, ptr inttoptr (i64 4576953350 to ptr), align 2
  %ld6563.i.i = load i8, ptr inttoptr (i64 4576953656 to ptr), align 8
  %612 = and i8 %ld6559.i.i, 1
  %op6568.i.i3094 = and i8 %612, %ld6563.i.i
  store i8 %op6568.i.i3094, ptr inttoptr (i64 4576953658 to ptr), align 2
  store i8 %op6568.i.i3094, ptr inttoptr (i64 4576953659 to ptr), align 1
  %ld6587.i.i = load i8, ptr inttoptr (i64 4576953348 to ptr), align 4
  %ld6591.i.i = load i8, ptr inttoptr (i64 4576953656 to ptr), align 8
  %613 = and i8 %ld6587.i.i, 1
  %op6596.i.i3095 = and i8 %613, %ld6591.i.i
  store i8 %op6596.i.i3095, ptr inttoptr (i64 4576953660 to ptr), align 4
  store i8 %op6596.i.i3095, ptr inttoptr (i64 4576953661 to ptr), align 1
  %ld6615.i.i = load i32, ptr inttoptr (i64 4576953640 to ptr), align 8
  %614 = trunc i32 %ld6615.i.i to i8
  %615 = lshr i8 %614, 3
  %t6623.i.i = and i8 %615, 1
  store i8 %t6623.i.i, ptr inttoptr (i64 4576953662 to ptr), align 2
  store i8 %t6623.i.i, ptr inttoptr (i64 4576953663 to ptr), align 1
  %ld6639.i.i = load i32, ptr inttoptr (i64 4576952682 to ptr), align 2
  %ld6643.i.i = load i32, ptr inttoptr (i64 4576953640 to ptr), align 8
  %cmp6648.i.i = icmp eq i32 %ld6639.i.i, %ld6643.i.i
  %t6651.i.i = zext i1 %cmp6648.i.i to i8
  store i8 %t6651.i.i, ptr inttoptr (i64 4576953664 to ptr), align 64
  store i8 %t6651.i.i, ptr inttoptr (i64 4576953665 to ptr), align 1
  %ld6667.i.i = load i64, ptr inttoptr (i64 4576954517 to ptr), align 1
  %shr6668.i.i = lshr i64 %ld6667.i.i, 40
  %616 = trunc i64 %shr6668.i.i to i8
  %t6673.i.i = and i8 %616, 1
  store i8 %t6673.i.i, ptr inttoptr (i64 4576954525 to ptr), align 1
  %ld6675.i.i = load i64, ptr inttoptr (i64 4576954517 to ptr), align 1
  %shr6676.i.i = lshr i64 %ld6675.i.i, 32
  %t6681.i.i = trunc i64 %shr6676.i.i to i8
  store i8 %t6681.i.i, ptr inttoptr (i64 4576953666 to ptr), align 2
  store i8 %t6681.i.i, ptr inttoptr (i64 4576953667 to ptr), align 1
  %ld6688.i.i = load i64, ptr inttoptr (i64 4576954517 to ptr), align 1
  %t6693.i.i = trunc i64 %ld6688.i.i to i24
  store i24 %t6693.i.i, ptr inttoptr (i64 4576953668 to ptr), align 4
  store i24 %t6693.i.i, ptr inttoptr (i64 4576953672 to ptr), align 8
  %ld6700.i.i = load i24, ptr inttoptr (i64 4576953668 to ptr), align 4
  %z6701.i.i = zext i24 %ld6700.i.i to i32
  %ld6704.i.i = load i8, ptr inttoptr (i64 4576953666 to ptr), align 2
  %z6705.i.i = zext i8 %ld6704.i.i to i32
  %shl6708.i.i = shl nuw i32 %z6705.i.i, 24
  %op6712.i.i = or disjoint i32 %shl6708.i.i, %z6701.i.i
  store i32 %op6712.i.i, ptr inttoptr (i64 4576953676 to ptr), align 4
  store i32 %op6712.i.i, ptr inttoptr (i64 4576953680 to ptr), align 16
  %ld6731.i.i = load i32, ptr inttoptr (i64 4576953676 to ptr), align 4
  store i32 %ld6731.i.i, ptr inttoptr (i64 4576953684 to ptr), align 4
  store i32 %ld6731.i.i, ptr inttoptr (i64 4576953688 to ptr), align 8
  %ld6751.i.i = load i32, ptr inttoptr (i64 4576953640 to ptr), align 8
  %617 = trunc i32 %ld6751.i.i to i8
  %618 = lshr i8 %617, 2
  %t6759.i.i = and i8 %618, 1
  store i8 %t6759.i.i, ptr inttoptr (i64 4576953692 to ptr), align 4
  store i8 %t6759.i.i, ptr inttoptr (i64 4576953693 to ptr), align 1
  %ld6775.i.i = load i8, ptr inttoptr (i64 4576953692 to ptr), align 4
  %619 = and i8 %ld6775.i.i, 1
  %cmp6781.i.i = icmp eq i8 %619, 0
  %.3165 = select i1 %cmp6781.i.i, ptr inttoptr (i64 4576952714 to ptr), ptr inttoptr (i64 4576952722 to ptr)
  %cnd6797.i.i.in = load i32, ptr %.3165, align 2
  store i32 %cnd6797.i.i.in, ptr inttoptr (i64 4576953694 to ptr), align 2
  store i32 %cnd6797.i.i.in, ptr inttoptr (i64 4576953698 to ptr), align 2
  %ld6815.i.i = load i8, ptr inttoptr (i64 4576953662 to ptr), align 2
  %620 = and i8 %ld6815.i.i, 1
  %cmp6821.i.i = icmp eq i8 %620, 0
  %.val3265 = load i32, ptr inttoptr (i64 4576953694 to ptr), align 2
  %.val3266 = load i32, ptr inttoptr (i64 4576953684 to ptr), align 4
  %cnd6837.i.i.in = select i1 %cmp6821.i.i, i32 %.val3265, i32 %.val3266
  store i32 %cnd6837.i.i.in, ptr inttoptr (i64 4576953702 to ptr), align 2
  store i32 %cnd6837.i.i.in, ptr inttoptr (i64 4576953706 to ptr), align 2
  %ld6855.i.i = load i32, ptr inttoptr (i64 4576953640 to ptr), align 8
  %ld6859.i.i = load i32, ptr inttoptr (i64 4576952690 to ptr), align 2
  %cmp6862.i.i = icmp ult i32 %ld6855.i.i, %ld6859.i.i
  %t6865.i.i = zext i1 %cmp6862.i.i to i8
  store i8 %t6865.i.i, ptr inttoptr (i64 4576953710 to ptr), align 2
  store i8 %t6865.i.i, ptr inttoptr (i64 4576953711 to ptr), align 1
  %ld6881.i.i = load i8, ptr inttoptr (i64 4576953650 to ptr), align 2
  %ld6885.i.i = load i8, ptr inttoptr (i64 4576953710 to ptr), align 2
  %621 = or i8 %ld6885.i.i, %ld6881.i.i
  %op6890.i.i3096 = and i8 %621, 1
  store i8 %op6890.i.i3096, ptr inttoptr (i64 4576953712 to ptr), align 16
  store i8 %op6890.i.i3096, ptr inttoptr (i64 4576953713 to ptr), align 1
  %ld6909.i.i = load i8, ptr inttoptr (i64 4576953712 to ptr), align 16
  %622 = and i8 %ld6909.i.i, 1
  %cmp6915.i.i = icmp eq i8 %622, 0
  br i1 %cmp6915.i.i, label %t_end6920.i.i, label %t_else6919.i.i

t_else6919.i.i:                                   ; preds = %ifend6412.i.i
  %ld6922.i.i = load i8, ptr inttoptr (i64 4576953138 to ptr), align 2
  br label %t_end6920.i.i

t_end6920.i.i:                                    ; preds = %ifend6412.i.i, %t_else6919.i.i
  %cnd6926.i.i = phi i8 [ %ld6922.i.i, %t_else6919.i.i ], [ 0, %ifend6412.i.i ]
  store i8 %cnd6926.i.i, ptr inttoptr (i64 4576953714 to ptr), align 2
  store i8 %cnd6926.i.i, ptr inttoptr (i64 4576953715 to ptr), align 1
  %ld6944.i.i = load i8, ptr inttoptr (i64 4576953714 to ptr), align 2
  %623 = lshr i8 %ld6944.i.i, 2
  %624 = and i8 %623, 1
  store i8 %624, ptr inttoptr (i64 4576953716 to ptr), align 4
  store i8 %624, ptr inttoptr (i64 4576953717 to ptr), align 1
  store i32 0, ptr inttoptr (i64 4576953729 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953728 to ptr), align 128
  store i8 0, ptr inttoptr (i64 4576953743 to ptr), align 1
  %ld6983.i.i = load i8, ptr inttoptr (i64 4576953716 to ptr), align 4
  %625 = and i8 %ld6983.i.i, 1
  %cmp6986.i.i.not = icmp eq i8 %625, 0
  br i1 %cmp6986.i.i.not, label %ifend7071.i.i, label %ifend7030.i.i

ifend7030.i.i:                                    ; preds = %t_end6920.i.i
  %ld6992.i.i = load i32, ptr inttoptr (i64 4576954261 to ptr), align 1
  store i32 %ld6992.i.i, ptr inttoptr (i64 4576953729 to ptr), align 1
  store i32 %ld6992.i.i, ptr inttoptr (i64 4576953744 to ptr), align 16
  store i8 1, ptr inttoptr (i64 4576953728 to ptr), align 128
  store i8 1, ptr inttoptr (i64 4576953743 to ptr), align 1
  br label %ifend7071.i.i

ifend7071.i.i:                                    ; preds = %t_end6920.i.i, %ifend7030.i.i
  %vid1409.i.i.0 = phi i32 [ %ld6992.i.i, %ifend7030.i.i ], [ 0, %t_end6920.i.i ]
  %component_id_id1409.i.i.0 = phi i64 [ 6, %ifend7030.i.i ], [ 0, %t_end6920.i.i ]
  %ld7073.i.i = load i8, ptr inttoptr (i64 4576953714 to ptr), align 2
  %626 = and i8 %ld7073.i.i, 1
  store i8 %626, ptr inttoptr (i64 4576953718 to ptr), align 2
  store i8 %626, ptr inttoptr (i64 4576953719 to ptr), align 1
  %ld7101.i.i = load i8, ptr inttoptr (i64 4576953718 to ptr), align 2
  %627 = and i8 %ld7101.i.i, 1
  %cmp7104.i.i.not = icmp eq i8 %627, 0
  br i1 %cmp7104.i.i.not, label %ifend7190.i.i, label %then7107.i.i

then7107.i.i:                                     ; preds = %ifend7071.i.i
  %ld7110.i.i = load i8, ptr inttoptr (i64 4576954252 to ptr), align 4
  br i1 %cmp6986.i.i.not, label %ifend7149.i.i, label %rhs7122.i.i

rhs7122.i.i:                                      ; preds = %then7107.i.i
  %z7125.i.i = zext i32 %vid1409.i.i.0 to i64
  %z7128.i.i = zext i8 %ld7110.i.i to i64
  %cmp7132.i.i.not = icmp eq i64 %z7125.i.i, %z7128.i.i
  br i1 %cmp7132.i.i.not, label %ifend7149.i.i, label %then7138.i.i

then7138.i.i:                                     ; preds = %rhs7122.i.i
  store i64 %component_id_id1409.i.i.0, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 4, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 0, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 131, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %z7125.i.i, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z7128.i.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend7149.i.i

ifend7149.i.i:                                    ; preds = %rhs7122.i.i, %then7107.i.i, %then7138.i.i
  %628 = zext i8 %ld7110.i.i to i32
  %t7162.i.i = or i32 %vid1409.i.i.0, %628
  store i32 %628, ptr inttoptr (i64 4576953729 to ptr), align 1
  store i32 %628, ptr inttoptr (i64 4576953734 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953728 to ptr), align 128
  store i8 1, ptr inttoptr (i64 4576953733 to ptr), align 1
  br label %ifend7190.i.i

ifend7190.i.i:                                    ; preds = %ifend7071.i.i, %ifend7149.i.i
  %vid1409.i.i.1 = phi i32 [ %t7162.i.i, %ifend7149.i.i ], [ %vid1409.i.i.0, %ifend7071.i.i ]
  %component_id_id1409.i.i.1 = phi i64 [ 4, %ifend7149.i.i ], [ %component_id_id1409.i.i.0, %ifend7071.i.i ]
  %ld7192.i.i = load i8, ptr inttoptr (i64 4576953714 to ptr), align 2
  %629 = lshr i8 %ld7192.i.i, 6
  %630 = and i8 %629, 1
  store i8 %630, ptr inttoptr (i64 4576953720 to ptr), align 8
  store i8 %630, ptr inttoptr (i64 4576953721 to ptr), align 1
  %ld7216.i.i = load i8, ptr inttoptr (i64 4576953714 to ptr), align 2
  %631 = lshr i8 %ld7216.i.i, 5
  %632 = and i8 %631, 1
  store i8 %632, ptr inttoptr (i64 4576953722 to ptr), align 2
  store i8 %632, ptr inttoptr (i64 4576953723 to ptr), align 1
  %ld7240.i.i = load i8, ptr inttoptr (i64 4576953714 to ptr), align 2
  %633 = lshr i8 %ld7240.i.i, 4
  %634 = and i8 %633, 1
  store i8 %634, ptr inttoptr (i64 4576953724 to ptr), align 4
  store i8 %634, ptr inttoptr (i64 4576953725 to ptr), align 1
  %ld7264.i.i = load i8, ptr inttoptr (i64 4576953714 to ptr), align 2
  %635 = lshr i8 %ld7264.i.i, 1
  %636 = and i8 %635, 1
  store i8 %636, ptr inttoptr (i64 4576953726 to ptr), align 2
  store i8 %636, ptr inttoptr (i64 4576953727 to ptr), align 1
  %ld7293.i.i = load i8, ptr inttoptr (i64 4576953726 to ptr), align 2
  %637 = and i8 %ld7293.i.i, 1
  %cmp7296.i.i.not = icmp eq i8 %637, 0
  br i1 %cmp7296.i.i.not, label %ifend7382.i.i, label %then7299.i.i

then7299.i.i:                                     ; preds = %ifend7190.i.i
  %ld7302.i.i = load i16, ptr inttoptr (i64 4576954255 to ptr), align 1
  %t7309.i.i = zext i16 %ld7302.i.i to i32
  %cmp7311.i.i.not = icmp eq i64 %component_id_id1409.i.i.1, 0
  br i1 %cmp7311.i.i.not, label %ifend7341.i.i, label %rhs7314.i.i

rhs7314.i.i:                                      ; preds = %then7299.i.i
  %z7317.i.i = zext i32 %vid1409.i.i.1 to i64
  %z7320.i.i = zext i16 %ld7302.i.i to i64
  %cmp7324.i.i.not = icmp eq i64 %z7317.i.i, %z7320.i.i
  br i1 %cmp7324.i.i.not, label %ifend7341.i.i, label %then7330.i.i

then7330.i.i:                                     ; preds = %rhs7314.i.i
  store i64 %component_id_id1409.i.i.1, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 5, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 0, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 131, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %z7317.i.i, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z7320.i.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend7341.i.i

ifend7341.i.i:                                    ; preds = %rhs7314.i.i, %then7299.i.i, %then7330.i.i
  store i32 %t7309.i.i, ptr inttoptr (i64 4576953729 to ptr), align 1
  store i32 %t7309.i.i, ptr inttoptr (i64 4576953739 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953728 to ptr), align 128
  store i8 1, ptr inttoptr (i64 4576953738 to ptr), align 2
  br label %ifend7382.i.i

ifend7382.i.i:                                    ; preds = %ifend7190.i.i, %ifend7341.i.i
  %ld7384.i.i = load i32, ptr inttoptr (i64 4576953729 to ptr), align 1
  store i32 %ld7384.i.i, ptr inttoptr (i64 4576953766 to ptr), align 2
  store i32 %ld7384.i.i, ptr inttoptr (i64 4576953770 to ptr), align 2
  %ld7404.i.i = load i32, ptr inttoptr (i64 4576953766 to ptr), align 2
  %638 = lshr i32 %ld7404.i.i, 15
  %639 = trunc i32 %638 to i8
  %t7412.i.i = and i8 %639, 1
  store i8 %t7412.i.i, ptr inttoptr (i64 4576953774 to ptr), align 2
  store i8 %t7412.i.i, ptr inttoptr (i64 4576953775 to ptr), align 1
  %ld7428.i.i = load i8, ptr inttoptr (i64 4576953100 to ptr), align 4
  %ld7432.i.i = load i8, ptr inttoptr (i64 4576953774 to ptr), align 2
  %640 = and i8 %ld7428.i.i, 1
  %op7437.i.i3097 = and i8 %640, %ld7432.i.i
  store i8 %op7437.i.i3097, ptr inttoptr (i64 4576953776 to ptr), align 16
  store i8 %op7437.i.i3097, ptr inttoptr (i64 4576953777 to ptr), align 1
  %ld7456.i.i = load i8, ptr inttoptr (i64 4576953776 to ptr), align 16
  %641 = and i8 %ld7456.i.i, 1
  %cmp7462.i.i = icmp eq i8 %641, 0
  br i1 %cmp7462.i.i, label %t_end7467.i.i, label %t_else7466.i.i

t_else7466.i.i:                                   ; preds = %ifend7382.i.i
  %ld7469.i.i = load i16, ptr inttoptr (i64 4576952640 to ptr), align 64
  br label %t_end7467.i.i

t_end7467.i.i:                                    ; preds = %ifend7382.i.i, %t_else7466.i.i
  %cnd7473.i.i = phi i16 [ %ld7469.i.i, %t_else7466.i.i ], [ 0, %ifend7382.i.i ]
  store i16 %cnd7473.i.i, ptr inttoptr (i64 4576953778 to ptr), align 2
  store i16 %cnd7473.i.i, ptr inttoptr (i64 4576953780 to ptr), align 4
  %ld7491.i.i = load i32, ptr inttoptr (i64 4576953766 to ptr), align 2
  %642 = trunc i32 %ld7491.i.i to i8
  %643 = lshr i8 %642, 7
  store i8 %643, ptr inttoptr (i64 4576953782 to ptr), align 2
  store i8 %643, ptr inttoptr (i64 4576953783 to ptr), align 1
  %ld7515.i.i = load i8, ptr inttoptr (i64 4576953782 to ptr), align 2
  %ld7519.i.i = load i8, ptr inttoptr (i64 4576953100 to ptr), align 4
  %644 = and i8 %ld7515.i.i, 1
  %op7524.i.i3098 = and i8 %644, %ld7519.i.i
  store i8 %op7524.i.i3098, ptr inttoptr (i64 4576953784 to ptr), align 8
  store i8 %op7524.i.i3098, ptr inttoptr (i64 4576953785 to ptr), align 1
  %ld7543.i.i = load i8, ptr inttoptr (i64 4576953784 to ptr), align 8
  %645 = and i8 %ld7543.i.i, 1
  %cmp7549.i.i = icmp eq i8 %645, 0
  br i1 %cmp7549.i.i, label %t_end7554.i.i, label %t_else7553.i.i

t_else7553.i.i:                                   ; preds = %t_end7467.i.i
  %ld7556.i.i = load i24, ptr inttoptr (i64 4576952644 to ptr), align 4
  %z7557.i.i = zext i24 %ld7556.i.i to i64
  br label %t_end7554.i.i

t_end7554.i.i:                                    ; preds = %t_end7467.i.i, %t_else7553.i.i
  %cnd7560.i.i = phi i64 [ %z7557.i.i, %t_else7553.i.i ], [ 0, %t_end7467.i.i ]
  %t7562.i.i = trunc nuw i64 %cnd7560.i.i to i24
  store i24 %t7562.i.i, ptr inttoptr (i64 4576953786 to ptr), align 2
  store i24 %t7562.i.i, ptr inttoptr (i64 4576953790 to ptr), align 2
  %ld7578.i.i = load i32, ptr inttoptr (i64 4576953766 to ptr), align 2
  %t7585.i.i = trunc i32 %ld7578.i.i to i8
  store i8 %t7585.i.i, ptr inttoptr (i64 4576953794 to ptr), align 2
  store i8 %t7585.i.i, ptr inttoptr (i64 4576953795 to ptr), align 1
  %ld7601.i.i = load i8, ptr inttoptr (i64 4576953794 to ptr), align 2
  %z7602.i.i = zext i8 %ld7601.i.i to i32
  %ld7605.i.i = load i24, ptr inttoptr (i64 4576953786 to ptr), align 2
  %z7606.i.i = zext i24 %ld7605.i.i to i32
  %shl7609.i.i = shl nuw i32 %z7606.i.i, 8
  %op7613.i.i = or disjoint i32 %shl7609.i.i, %z7602.i.i
  store i32 %op7613.i.i, ptr inttoptr (i64 4576953796 to ptr), align 4
  store i32 %op7613.i.i, ptr inttoptr (i64 4576953800 to ptr), align 8
  %ld7632.i.i = load i32, ptr inttoptr (i64 4576953766 to ptr), align 2
  %t7639.i.i = trunc i32 %ld7632.i.i to i16
  store i16 %t7639.i.i, ptr inttoptr (i64 4576953804 to ptr), align 4
  store i16 %t7639.i.i, ptr inttoptr (i64 4576953806 to ptr), align 2
  %ld7655.i.i = load i16, ptr inttoptr (i64 4576953804 to ptr), align 4
  %z7656.i.i = zext i16 %ld7655.i.i to i32
  %ld7659.i.i = load i16, ptr inttoptr (i64 4576953778 to ptr), align 2
  %z7660.i.i = zext i16 %ld7659.i.i to i32
  %shl7663.i.i = shl nuw i32 %z7660.i.i, 16
  %op7667.i.i = or disjoint i32 %shl7663.i.i, %z7656.i.i
  store i32 %op7667.i.i, ptr inttoptr (i64 4576953808 to ptr), align 16
  store i32 %op7667.i.i, ptr inttoptr (i64 4576953812 to ptr), align 4
  %ld7686.i.i = load i8, ptr inttoptr (i64 4576953094 to ptr), align 2
  %646 = and i8 %ld7686.i.i, 1
  %cmp7692.i.i = icmp eq i8 %646, 0
  %.val3267 = load i32, ptr inttoptr (i64 4576953796 to ptr), align 4
  %.val3268 = load i32, ptr inttoptr (i64 4576953808 to ptr), align 16
  %cnd7708.i.i.in = select i1 %cmp7692.i.i, i32 %.val3267, i32 %.val3268
  store i32 %cnd7708.i.i.in, ptr inttoptr (i64 4576953816 to ptr), align 8
  store i32 %cnd7708.i.i.in, ptr inttoptr (i64 4576953820 to ptr), align 4
  %ld7726.i.i = load i8, ptr inttoptr (i64 4576953096 to ptr), align 8
  %647 = and i8 %ld7726.i.i, 1
  %cmp7732.i.i = icmp eq i8 %647, 0
  %.val3269 = load i32, ptr inttoptr (i64 4576953816 to ptr), align 8
  %.val3270 = load i32, ptr inttoptr (i64 4576953766 to ptr), align 2
  %cnd7748.i.i.in = select i1 %cmp7732.i.i, i32 %.val3269, i32 %.val3270
  store i32 %cnd7748.i.i.in, ptr inttoptr (i64 4576953824 to ptr), align 32
  store i32 %cnd7748.i.i.in, ptr inttoptr (i64 4576953828 to ptr), align 4
  store i32 0, ptr inttoptr (i64 4576953833 to ptr), align 1
  store i8 0, ptr inttoptr (i64 4576953832 to ptr), align 8
  store i8 0, ptr inttoptr (i64 4576953837 to ptr), align 1
  %ld7776.i.i = load i8, ptr inttoptr (i64 4576953128 to ptr), align 8
  %648 = and i8 %ld7776.i.i, 1
  %cmp7779.i.i.not = icmp eq i8 %648, 0
  br i1 %cmp7779.i.i.not, label %ifend7864.i.i, label %ifend7823.i.i

ifend7823.i.i:                                    ; preds = %t_end7554.i.i
  %ld7785.i.i = load i32, ptr inttoptr (i64 4576953824 to ptr), align 32
  store i32 %ld7785.i.i, ptr inttoptr (i64 4576953833 to ptr), align 1
  store i32 %ld7785.i.i, ptr inttoptr (i64 4576953838 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953832 to ptr), align 8
  store i8 1, ptr inttoptr (i64 4576953837 to ptr), align 1
  br label %ifend7864.i.i

ifend7864.i.i:                                    ; preds = %t_end7554.i.i, %ifend7823.i.i
  %ld7866.i.i = load i32, ptr inttoptr (i64 4576953833 to ptr), align 1
  store i32 %ld7866.i.i, ptr inttoptr (i64 4576953842 to ptr), align 2
  store i32 %ld7866.i.i, ptr inttoptr (i64 4576953846 to ptr), align 2
  %ld7886.i.i = load i8, ptr inttoptr (i64 4576953712 to ptr), align 16
  %649 = and i8 %ld7886.i.i, 1
  %cmp7892.i.i = icmp eq i8 %649, 0
  %.3167 = select i1 %cmp7892.i.i, ptr inttoptr (i64 4576953702 to ptr), ptr inttoptr (i64 4576953842 to ptr)
  %cnd7908.i.i.in = load i32, ptr %.3167, align 2
  store i32 %cnd7908.i.i.in, ptr inttoptr (i64 4576953850 to ptr), align 2
  store i32 %cnd7908.i.i.in, ptr inttoptr (i64 4576953854 to ptr), align 2
  %ld7926.i.i = load i8, ptr inttoptr (i64 4576953142 to ptr), align 2
  %650 = and i8 %ld7926.i.i, 1
  %cmp7929.i.i.not = icmp eq i8 %650, 0
  br i1 %cmp7929.i.i.not, label %ifend8014.i.i, label %then7932.i.i

then7932.i.i:                                     ; preds = %ifend7864.i.i
  %ld7935.i.i = load i32, ptr inttoptr (i64 4576953850 to ptr), align 2
  %cmp7943.i.i.not = icmp eq i64 %component_id_id1894.i.i.2, 0
  %cmp7956.i.i.not = icmp eq i32 %vid1894.i.i.2, %ld7935.i.i
  %or.cond3168 = select i1 %cmp7943.i.i.not, i1 true, i1 %cmp7956.i.i.not
  br i1 %or.cond3168, label %ifend7973.i.i, label %then7962.i.i

then7962.i.i:                                     ; preds = %then7932.i.i
  %z7952.i.i = zext i32 %ld7935.i.i to i64
  %z7949.i.i = zext i32 %vid1894.i.i.2 to i64
  store i64 %component_id_id1894.i.i.2, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 184, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id1894.i.i.2, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 4811601840093037108, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 118, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %z7949.i.i, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z7952.i.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend7973.i.i

ifend7973.i.i:                                    ; preds = %then7932.i.i, %then7962.i.i
  %op7982.i.i3099 = or i32 %ld7935.i.i, %vid1894.i.i.2
  store i32 %ld7935.i.i, ptr inttoptr (i64 4576954214 to ptr), align 2
  store i32 %ld7935.i.i, ptr inttoptr (i64 4576954239 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954213 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954238 to ptr), align 2
  br label %ifend8014.i.i

ifend8014.i.i:                                    ; preds = %ifend7864.i.i, %ifend7973.i.i
  %vid1894.i.i.3 = phi i32 [ %op7982.i.i3099, %ifend7973.i.i ], [ %vid1894.i.i.2, %ifend7864.i.i ]
  %component_id_id1894.i.i.3 = phi i64 [ 184, %ifend7973.i.i ], [ %component_id_id1894.i.i.2, %ifend7864.i.i ]
  %component_top_id_id1894.i.i.3 = phi i64 [ 4811601840093037108, %ifend7973.i.i ], [ %component_top_id_id1894.i.i.2, %ifend7864.i.i ]
  %ld8016.i.i = load i32, ptr inttoptr (i64 4576953403 to ptr), align 1
  store i32 %ld8016.i.i, ptr inttoptr (i64 4576953858 to ptr), align 2
  store i32 %ld8016.i.i, ptr inttoptr (i64 4576953862 to ptr), align 2
  %ld8036.i.i = load i32, ptr inttoptr (i64 4576953858 to ptr), align 2
  %ld8042.i.i = load i32, ptr inttoptr (i64 4576953016 to ptr), align 8
  %add.narrowed3100 = add i32 %ld8042.i.i, %ld8036.i.i
  %add.narrowed.overflow3101 = icmp ult i32 %add.narrowed3100, %ld8036.i.i
  store i32 %add.narrowed3100, ptr inttoptr (i64 4576953866 to ptr), align 2
  store i32 %add.narrowed3100, ptr inttoptr (i64 4576953870 to ptr), align 2
  %t8085.i.i = zext i1 %add.narrowed.overflow3101 to i8
  store i8 %t8085.i.i, ptr inttoptr (i64 4576954541 to ptr), align 1
  %ld8087.i.i = load i32, ptr inttoptr (i64 4576952734 to ptr), align 2
  %ld8091.i.i = load i32, ptr inttoptr (i64 4576953866 to ptr), align 2
  %op8096.i.i3102 = and i32 %ld8091.i.i, %ld8087.i.i
  store i32 %op8096.i.i3102, ptr inttoptr (i64 4576953874 to ptr), align 2
  store i32 %op8096.i.i3102, ptr inttoptr (i64 4576953878 to ptr), align 2
  %ld8115.i.i = load i8, ptr inttoptr (i64 4576953164 to ptr), align 4
  %651 = and i8 %ld8115.i.i, 1
  %cmp8121.i.i = icmp eq i8 %651, 0
  %.3169 = select i1 %cmp8121.i.i, ptr inttoptr (i64 4576953874 to ptr), ptr inttoptr (i64 4576953024 to ptr)
  %cnd8137.i.i.in = load i32, ptr %.3169, align 2
  store i32 %cnd8137.i.i.in, ptr inttoptr (i64 4576953882 to ptr), align 2
  store i32 %cnd8137.i.i.in, ptr inttoptr (i64 4576953886 to ptr), align 2
  %ld8155.i.i = load i8, ptr inttoptr (i64 4576953168 to ptr), align 16
  %652 = and i8 %ld8155.i.i, 1
  %cmp8158.i.i.not = icmp eq i8 %652, 0
  br i1 %cmp8158.i.i.not, label %ifend8243.i.i, label %then8161.i.i

then8161.i.i:                                     ; preds = %ifend8014.i.i
  %ld8164.i.i = load i32, ptr inttoptr (i64 4576953882 to ptr), align 2
  br i1 %cmp3918.i.i.not, label %ifend8202.i.i, label %rhs8175.i.i

rhs8175.i.i:                                      ; preds = %then8161.i.i
  %z8181.i.i = zext i32 %ld8164.i.i to i64
  %cmp8185.i.i.not = icmp eq i64 %vid1571.i.i.0, %z8181.i.i
  br i1 %cmp8185.i.i.not, label %ifend8202.i.i, label %then8191.i.i

then8191.i.i:                                     ; preds = %rhs8175.i.i
  store i64 %component_id_id1571.i.i.0, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 136, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id1571.i.i.0, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 3150318956804994448, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 87, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %vid1571.i.i.0, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z8181.i.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend8202.i.i

ifend8202.i.i:                                    ; preds = %rhs8175.i.i, %then8161.i.i, %then8191.i.i
  store i32 %ld8164.i.i, ptr inttoptr (i64 4576953891 to ptr), align 1
  store i32 %ld8164.i.i, ptr inttoptr (i64 4576953896 to ptr), align 8
  store i8 1, ptr inttoptr (i64 4576953890 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953895 to ptr), align 1
  br label %ifend8243.i.i

ifend8243.i.i:                                    ; preds = %ifend8014.i.i, %ifend8202.i.i
  %ld8245.i.i = load i32, ptr inttoptr (i64 4576953891 to ptr), align 1
  store i32 %ld8245.i.i, ptr inttoptr (i64 4576953905 to ptr), align 1
  store i32 %ld8245.i.i, ptr inttoptr (i64 4576953909 to ptr), align 1
  %ld8265.i.i = load i32, ptr inttoptr (i64 4576953403 to ptr), align 1
  store i32 %ld8265.i.i, ptr inttoptr (i64 4576953913 to ptr), align 1
  store i32 %ld8265.i.i, ptr inttoptr (i64 4576953917 to ptr), align 1
  %ld8285.i.i = load i32, ptr inttoptr (i64 4576953913 to ptr), align 1
  %ld8289.i.i = load i32, ptr inttoptr (i64 4576953362 to ptr), align 2
  %cmp8292.i.i = icmp ult i32 %ld8285.i.i, %ld8289.i.i
  %t8295.i.i = zext i1 %cmp8292.i.i to i8
  store i8 %t8295.i.i, ptr inttoptr (i64 4576953921 to ptr), align 1
  store i8 %t8295.i.i, ptr inttoptr (i64 4576953922 to ptr), align 2
  %ld8311.i.i = load i32, ptr inttoptr (i64 4576953913 to ptr), align 1
  %ld8315.i.i = load i32, ptr inttoptr (i64 4576953362 to ptr), align 2
  %cmp8322.i.i = icmp slt i32 %ld8311.i.i, %ld8315.i.i
  %t8325.i.i = zext i1 %cmp8322.i.i to i8
  store i8 %t8325.i.i, ptr inttoptr (i64 4576953923 to ptr), align 1
  store i8 %t8325.i.i, ptr inttoptr (i64 4576953924 to ptr), align 4
  %ld8341.i.i = load i8, ptr inttoptr (i64 4576953106 to ptr), align 2
  %653 = and i8 %ld8341.i.i, 1
  %cmp8347.i.i = icmp eq i8 %653, 0
  %.val3271 = load i8, ptr inttoptr (i64 4576953923 to ptr), align 1
  %.val3272 = load i8, ptr inttoptr (i64 4576953921 to ptr), align 1
  %cnd8363.i.i.in.in = select i1 %cmp8347.i.i, i8 %.val3271, i8 %.val3272
  %cnd8363.i.i.in = and i8 %cnd8363.i.i.in.in, 1
  store i8 %cnd8363.i.i.in, ptr inttoptr (i64 4576953925 to ptr), align 1
  store i8 %cnd8363.i.i.in, ptr inttoptr (i64 4576953926 to ptr), align 2
  %ld8381.i.i = load i32, ptr inttoptr (i64 4576953913 to ptr), align 1
  %ld8385.i.i = load i32, ptr inttoptr (i64 4576953362 to ptr), align 2
  %cmp8390.i.i = icmp eq i32 %ld8381.i.i, %ld8385.i.i
  %t8393.i.i = zext i1 %cmp8390.i.i to i8
  store i8 %t8393.i.i, ptr inttoptr (i64 4576953927 to ptr), align 1
  store i8 %t8393.i.i, ptr inttoptr (i64 4576953928 to ptr), align 8
  %ld8409.i.i = load i8, ptr inttoptr (i64 4576953108 to ptr), align 4
  %654 = and i8 %ld8409.i.i, 1
  %cmp8415.i.i = icmp eq i8 %654, 0
  %.3396 = select i1 %cmp8415.i.i, i8 1, i8 3
  %.val3399 = load i8, ptr inttoptr (i64 4576953927 to ptr), align 1
  %.val3400 = load i8, ptr inttoptr (i64 4576953925 to ptr), align 1
  %ld8426.i.i = select i1 %cmp8415.i.i, i8 %.val3399, i8 %.val3400
  %655 = and i8 %ld8426.i.i, %.3396
  store i8 %655, ptr inttoptr (i64 4576953929 to ptr), align 1
  store i8 %655, ptr inttoptr (i64 4576953930 to ptr), align 2
  %ld8449.i.i = load i8, ptr inttoptr (i64 4576953104 to ptr), align 16
  %ld8453.i.i = load i8, ptr inttoptr (i64 4576953929 to ptr), align 1
  %656 = xor i8 %ld8453.i.i, %ld8449.i.i
  %op8458.i.i3103 = and i8 %656, 1
  store i8 %op8458.i.i3103, ptr inttoptr (i64 4576953931 to ptr), align 1
  store i8 %op8458.i.i3103, ptr inttoptr (i64 4576953932 to ptr), align 4
  %ld8477.i.i = load i8, ptr inttoptr (i64 4576953172 to ptr), align 4
  %657 = and i8 %ld8477.i.i, 1
  %cmp8480.i.i.not = icmp eq i8 %657, 0
  br i1 %cmp8480.i.i.not, label %ifend8565.i.i, label %then8483.i.i

then8483.i.i:                                     ; preds = %ifend8243.i.i
  %ld8486.i.i = load i8, ptr inttoptr (i64 4576953931 to ptr), align 1
  %658 = and i8 %ld8486.i.i, 1
  br i1 %cmp3680.i.i.not, label %ifend8524.i.i, label %rhs8497.i.i

rhs8497.i.i:                                      ; preds = %then8483.i.i
  %z8503.i.i = zext nneg i8 %658 to i64
  %cmp8507.i.i.not = icmp eq i64 %vid1614.i.i.03385, %z8503.i.i
  br i1 %cmp8507.i.i.not, label %ifend8524.i.i, label %then8513.i.i

then8513.i.i:                                     ; preds = %rhs8497.i.i
  store i64 %component_id_id1614.i.i.03386, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 116, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id1614.i.i.03387, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 7929191248966111108, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 150, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %vid1614.i.i.03385, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z8503.i.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend8524.i.i

ifend8524.i.i:                                    ; preds = %rhs8497.i.i, %then8483.i.i, %then8513.i.i
  store i8 %658, ptr inttoptr (i64 4576953934 to ptr), align 2
  store i8 %658, ptr inttoptr (i64 4576953938 to ptr), align 2
  store i8 1, ptr inttoptr (i64 4576953933 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576953937 to ptr), align 1
  br label %ifend8565.i.i

ifend8565.i.i:                                    ; preds = %ifend8243.i.i, %ifend8524.i.i
  %ld8567.i.i = load i8, ptr inttoptr (i64 4576953934 to ptr), align 2
  %659 = and i8 %ld8567.i.i, 1
  store i8 %659, ptr inttoptr (i64 4576953939 to ptr), align 1
  store i8 %659, ptr inttoptr (i64 4576953940 to ptr), align 4
  %ld8587.i.i = load i8, ptr inttoptr (i64 4576953939 to ptr), align 1
  %660 = and i8 %ld8587.i.i, 1
  %cmp8593.i.i = icmp eq i8 %660, 0
  %.3171 = select i1 %cmp8593.i.i, ptr inttoptr (i64 4576952808 to ptr), ptr inttoptr (i64 4576953905 to ptr)
  %cnd8609.i.i.in = load i32, ptr %.3171, align 1
  store i32 %cnd8609.i.i.in, ptr inttoptr (i64 4576953941 to ptr), align 1
  store i32 %cnd8609.i.i.in, ptr inttoptr (i64 4576953945 to ptr), align 1
  %ld8627.i.i = load i32, ptr inttoptr (i64 4576953403 to ptr), align 1
  store i32 %ld8627.i.i, ptr inttoptr (i64 4576953949 to ptr), align 1
  store i32 %ld8627.i.i, ptr inttoptr (i64 4576953953 to ptr), align 1
  %ld8647.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld8652.i.i = load i8, ptr inttoptr (i64 4576953056 to ptr), align 32
  %661 = and i8 %ld8652.i.i, 31
  %m8654.i.i = zext nneg i8 %661 to i32
  %asr.i.i = ashr i32 %ld8647.i.i, %m8654.i.i
  store i32 %asr.i.i, ptr inttoptr (i64 4576953957 to ptr), align 1
  store i32 %asr.i.i, ptr inttoptr (i64 4576953961 to ptr), align 1
  %ld8676.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld8680.i.i = load i8, ptr inttoptr (i64 4576953056 to ptr), align 32
  %662 = and i8 %ld8680.i.i, 31
  %m8682.i.i = zext nneg i8 %662 to i32
  %shr8686.i.i = lshr i32 %ld8676.i.i, %m8682.i.i
  store i32 %shr8686.i.i, ptr inttoptr (i64 4576953965 to ptr), align 1
  store i32 %shr8686.i.i, ptr inttoptr (i64 4576953969 to ptr), align 1
  %ld8705.i.i = load i8, ptr inttoptr (i64 4576953068 to ptr), align 4
  %663 = and i8 %ld8705.i.i, 1
  %cmp8711.i.i = icmp eq i8 %663, 0
  %.val3273 = load i32, ptr inttoptr (i64 4576953965 to ptr), align 1
  %.val3274 = load i32, ptr inttoptr (i64 4576953957 to ptr), align 1
  %cnd8727.i.i.in = select i1 %cmp8711.i.i, i32 %.val3273, i32 %.val3274
  store i32 %cnd8727.i.i.in, ptr inttoptr (i64 4576953973 to ptr), align 1
  store i32 %cnd8727.i.i.in, ptr inttoptr (i64 4576953977 to ptr), align 1
  %ld8745.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld8749.i.i = load i8, ptr inttoptr (i64 4576953056 to ptr), align 32
  %664 = and i8 %ld8749.i.i, 31
  %m8751.i.i = zext nneg i8 %664 to i32
  %shl8755.i.i = shl i32 %ld8745.i.i, %m8751.i.i
  store i32 %shl8755.i.i, ptr inttoptr (i64 4576953981 to ptr), align 1
  store i32 %shl8755.i.i, ptr inttoptr (i64 4576953985 to ptr), align 1
  %ld8774.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld8778.i.i = load i32, ptr inttoptr (i64 4576953048 to ptr), align 8
  %op8783.i.i3104 = and i32 %ld8778.i.i, %ld8774.i.i
  store i32 %op8783.i.i3104, ptr inttoptr (i64 4576953989 to ptr), align 1
  store i32 %op8783.i.i3104, ptr inttoptr (i64 4576953993 to ptr), align 1
  %ld8802.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld8806.i.i = load i32, ptr inttoptr (i64 4576953048 to ptr), align 8
  %op8811.i.i3105 = or i32 %ld8806.i.i, %ld8802.i.i
  store i32 %op8811.i.i3105, ptr inttoptr (i64 4576953997 to ptr), align 1
  store i32 %op8811.i.i3105, ptr inttoptr (i64 4576954001 to ptr), align 1
  %ld8830.i.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %665 = and i8 %ld8830.i.i, 1
  %cmp8836.i.i = icmp eq i8 %665, 0
  %.val3275 = load i32, ptr inttoptr (i64 4576953997 to ptr), align 1
  %.val3276 = load i32, ptr inttoptr (i64 4576953989 to ptr), align 1
  %cnd8852.i.i.in = select i1 %cmp8836.i.i, i32 %.val3275, i32 %.val3276
  store i32 %cnd8852.i.i.in, ptr inttoptr (i64 4576954005 to ptr), align 1
  store i32 %cnd8852.i.i.in, ptr inttoptr (i64 4576954009 to ptr), align 1
  %ld8870.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld8874.i.i = load i32, ptr inttoptr (i64 4576953048 to ptr), align 8
  %op8879.i.i3106 = xor i32 %ld8874.i.i, %ld8870.i.i
  store i32 %op8879.i.i3106, ptr inttoptr (i64 4576954013 to ptr), align 1
  store i32 %op8879.i.i3106, ptr inttoptr (i64 4576954017 to ptr), align 1
  %ld8898.i.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %666 = and i8 %ld8898.i.i, 1
  %cmp8904.i.i = icmp eq i8 %666, 0
  %.val3277 = load i32, ptr inttoptr (i64 4576954013 to ptr), align 1
  %.val3278 = load i32, ptr inttoptr (i64 4576953973 to ptr), align 1
  %cnd8920.i.i.in = select i1 %cmp8904.i.i, i32 %.val3277, i32 %.val3278
  store i32 %cnd8920.i.i.in, ptr inttoptr (i64 4576954021 to ptr), align 1
  store i32 %cnd8920.i.i.in, ptr inttoptr (i64 4576954025 to ptr), align 1
  %ld8938.i.i = load i8, ptr inttoptr (i64 4576953114 to ptr), align 2
  %667 = and i8 %ld8938.i.i, 1
  %cmp8944.i.i = icmp eq i8 %667, 0
  %.val3279 = load i32, ptr inttoptr (i64 4576954021 to ptr), align 1
  %.val3280 = load i32, ptr inttoptr (i64 4576954005 to ptr), align 1
  %cnd8960.i.i.in = select i1 %cmp8944.i.i, i32 %.val3279, i32 %.val3280
  store i32 %cnd8960.i.i.in, ptr inttoptr (i64 4576954029 to ptr), align 1
  store i32 %cnd8960.i.i.in, ptr inttoptr (i64 4576954033 to ptr), align 1
  %ld8978.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld8982.i.i = load i32, ptr inttoptr (i64 4576953048 to ptr), align 8
  %cmp8985.i.i = icmp ult i32 %ld8978.i.i, %ld8982.i.i
  %t8988.i.i = zext i1 %cmp8985.i.i to i8
  store i8 %t8988.i.i, ptr inttoptr (i64 4576954037 to ptr), align 1
  store i8 %t8988.i.i, ptr inttoptr (i64 4576954038 to ptr), align 2
  %ld9004.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9008.i.i = load i32, ptr inttoptr (i64 4576953048 to ptr), align 8
  %cmp9017.i.i = icmp slt i32 %ld9004.i.i, %ld9008.i.i
  %t9020.i.i = zext i1 %cmp9017.i.i to i8
  store i8 %t9020.i.i, ptr inttoptr (i64 4576954039 to ptr), align 1
  store i8 %t9020.i.i, ptr inttoptr (i64 4576954040 to ptr), align 8
  %ld9036.i.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %668 = and i8 %ld9036.i.i, 1
  %cmp9042.i.i = icmp eq i8 %668, 0
  %.val3281 = load i8, ptr inttoptr (i64 4576954039 to ptr), align 1
  %.val3282 = load i8, ptr inttoptr (i64 4576954037 to ptr), align 1
  %cnd9058.i.i.in.in = select i1 %cmp9042.i.i, i8 %.val3281, i8 %.val3282
  %cnd9058.i.i.in = and i8 %cnd9058.i.i.in.in, 1
  %t9060.i.i = zext nneg i8 %cnd9058.i.i.in to i32
  store i32 %t9060.i.i, ptr inttoptr (i64 4576954041 to ptr), align 1
  store i32 %t9060.i.i, ptr inttoptr (i64 4576954045 to ptr), align 1
  %ld9076.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9082.i.i = load i32, ptr inttoptr (i64 4576953048 to ptr), align 8
  %add.narrowed3107 = add i32 %ld9082.i.i, %ld9076.i.i
  %add.narrowed.overflow3108 = icmp ult i32 %add.narrowed3107, %ld9076.i.i
  store i32 %add.narrowed3107, ptr inttoptr (i64 4576954049 to ptr), align 1
  store i32 %add.narrowed3107, ptr inttoptr (i64 4576954053 to ptr), align 1
  %t9125.i.i = zext i1 %add.narrowed.overflow3108 to i8
  store i8 %t9125.i.i, ptr inttoptr (i64 4576954537 to ptr), align 1
  %ld9127.i.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %669 = and i8 %ld9127.i.i, 1
  %cmp9133.i.i = icmp eq i8 %669, 0
  %.val3283 = load i32, ptr inttoptr (i64 4576954049 to ptr), align 1
  %.val3284 = load i32, ptr inttoptr (i64 4576953981 to ptr), align 1
  %cnd9149.i.i.in = select i1 %cmp9133.i.i, i32 %.val3283, i32 %.val3284
  store i32 %cnd9149.i.i.in, ptr inttoptr (i64 4576954057 to ptr), align 1
  store i32 %cnd9149.i.i.in, ptr inttoptr (i64 4576954061 to ptr), align 1
  %ld9167.i.i = load i8, ptr inttoptr (i64 4576953114 to ptr), align 2
  %670 = and i8 %ld9167.i.i, 1
  %cmp9173.i.i = icmp eq i8 %670, 0
  %.val3285 = load i32, ptr inttoptr (i64 4576954057 to ptr), align 1
  %.val3286 = load i32, ptr inttoptr (i64 4576954041 to ptr), align 1
  %cnd9189.i.i.in = select i1 %cmp9173.i.i, i32 %.val3285, i32 %.val3286
  store i32 %cnd9189.i.i.in, ptr inttoptr (i64 4576954065 to ptr), align 1
  store i32 %cnd9189.i.i.in, ptr inttoptr (i64 4576954069 to ptr), align 1
  %ld9207.i.i = load i8, ptr inttoptr (i64 4576953116 to ptr), align 4
  %671 = and i8 %ld9207.i.i, 1
  %cmp9213.i.i = icmp eq i8 %671, 0
  %.val3287 = load i32, ptr inttoptr (i64 4576954065 to ptr), align 1
  %.val3288 = load i32, ptr inttoptr (i64 4576954029 to ptr), align 1
  %cnd9229.i.i.in = select i1 %cmp9213.i.i, i32 %.val3287, i32 %.val3288
  store i32 %cnd9229.i.i.in, ptr inttoptr (i64 4576954073 to ptr), align 1
  store i32 %cnd9229.i.i.in, ptr inttoptr (i64 4576954077 to ptr), align 1
  %ld9247.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9251.i.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %op9256.i.i3109 = and i32 %ld9251.i.i, %ld9247.i.i
  store i32 %op9256.i.i3109, ptr inttoptr (i64 4576954081 to ptr), align 1
  store i32 %op9256.i.i3109, ptr inttoptr (i64 4576954085 to ptr), align 1
  %ld9275.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9279.i.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %op9284.i.i3110 = or i32 %ld9279.i.i, %ld9275.i.i
  store i32 %op9284.i.i3110, ptr inttoptr (i64 4576954089 to ptr), align 1
  store i32 %op9284.i.i3110, ptr inttoptr (i64 4576954093 to ptr), align 1
  %ld9303.i.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %672 = and i8 %ld9303.i.i, 1
  %cmp9309.i.i = icmp eq i8 %672, 0
  %.val3289 = load i32, ptr inttoptr (i64 4576954089 to ptr), align 1
  %.val3290 = load i32, ptr inttoptr (i64 4576954081 to ptr), align 1
  %cnd9325.i.i.in = select i1 %cmp9309.i.i, i32 %.val3289, i32 %.val3290
  store i32 %cnd9325.i.i.in, ptr inttoptr (i64 4576954097 to ptr), align 1
  store i32 %cnd9325.i.i.in, ptr inttoptr (i64 4576954101 to ptr), align 1
  %ld9343.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9348.i.i = load i8, ptr inttoptr (i64 4576953378 to ptr), align 2
  %673 = and i8 %ld9348.i.i, 31
  %m9350.i.i = zext nneg i8 %673 to i32
  %asr9356.i.i = ashr i32 %ld9343.i.i, %m9350.i.i
  store i32 %asr9356.i.i, ptr inttoptr (i64 4576954105 to ptr), align 1
  store i32 %asr9356.i.i, ptr inttoptr (i64 4576954109 to ptr), align 1
  %ld9375.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9379.i.i = load i8, ptr inttoptr (i64 4576953378 to ptr), align 2
  %674 = and i8 %ld9379.i.i, 31
  %m9381.i.i = zext nneg i8 %674 to i32
  %shr9385.i.i = lshr i32 %ld9375.i.i, %m9381.i.i
  store i32 %shr9385.i.i, ptr inttoptr (i64 4576954113 to ptr), align 1
  store i32 %shr9385.i.i, ptr inttoptr (i64 4576954117 to ptr), align 1
  %ld9404.i.i = load i8, ptr inttoptr (i64 4576953068 to ptr), align 4
  %675 = and i8 %ld9404.i.i, 1
  %cmp9410.i.i = icmp eq i8 %675, 0
  %.val3291 = load i32, ptr inttoptr (i64 4576954113 to ptr), align 1
  %.val3292 = load i32, ptr inttoptr (i64 4576954105 to ptr), align 1
  %cnd9426.i.i.in = select i1 %cmp9410.i.i, i32 %.val3291, i32 %.val3292
  store i32 %cnd9426.i.i.in, ptr inttoptr (i64 4576954121 to ptr), align 1
  store i32 %cnd9426.i.i.in, ptr inttoptr (i64 4576954125 to ptr), align 1
  %ld9444.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9448.i.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %op9453.i.i3111 = xor i32 %ld9448.i.i, %ld9444.i.i
  store i32 %op9453.i.i3111, ptr inttoptr (i64 4576954129 to ptr), align 1
  store i32 %op9453.i.i3111, ptr inttoptr (i64 4576954133 to ptr), align 1
  %ld9472.i.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %676 = and i8 %ld9472.i.i, 1
  %cmp9478.i.i = icmp eq i8 %676, 0
  %.val3293 = load i32, ptr inttoptr (i64 4576954129 to ptr), align 1
  %.val3294 = load i32, ptr inttoptr (i64 4576954121 to ptr), align 1
  %cnd9494.i.i.in = select i1 %cmp9478.i.i, i32 %.val3293, i32 %.val3294
  store i32 %cnd9494.i.i.in, ptr inttoptr (i64 4576954137 to ptr), align 1
  store i32 %cnd9494.i.i.in, ptr inttoptr (i64 4576954141 to ptr), align 1
  %ld9512.i.i = load i8, ptr inttoptr (i64 4576953114 to ptr), align 2
  %677 = and i8 %ld9512.i.i, 1
  %cmp9518.i.i = icmp eq i8 %677, 0
  %.val3295 = load i32, ptr inttoptr (i64 4576954137 to ptr), align 1
  %.val3296 = load i32, ptr inttoptr (i64 4576954097 to ptr), align 1
  %cnd9534.i.i.in = select i1 %cmp9518.i.i, i32 %.val3295, i32 %.val3296
  store i32 %cnd9534.i.i.in, ptr inttoptr (i64 4576954145 to ptr), align 1
  store i32 %cnd9534.i.i.in, ptr inttoptr (i64 4576954149 to ptr), align 1
  %ld9552.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9556.i.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %cmp9559.i.i = icmp ult i32 %ld9552.i.i, %ld9556.i.i
  %t9562.i.i = zext i1 %cmp9559.i.i to i8
  store i8 %t9562.i.i, ptr inttoptr (i64 4576954153 to ptr), align 1
  store i8 %t9562.i.i, ptr inttoptr (i64 4576954154 to ptr), align 2
  %ld9578.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9582.i.i = load i32, ptr inttoptr (i64 4576953370 to ptr), align 2
  %cmp9591.i.i = icmp slt i32 %ld9578.i.i, %ld9582.i.i
  %t9594.i.i = zext i1 %cmp9591.i.i to i8
  store i8 %t9594.i.i, ptr inttoptr (i64 4576954155 to ptr), align 1
  store i8 %t9594.i.i, ptr inttoptr (i64 4576954156 to ptr), align 4
  %ld9610.i.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %678 = and i8 %ld9610.i.i, 1
  %cmp9616.i.i = icmp eq i8 %678, 0
  %.val3297 = load i8, ptr inttoptr (i64 4576954155 to ptr), align 1
  %.val3298 = load i8, ptr inttoptr (i64 4576954153 to ptr), align 1
  %cnd9632.i.i.in.in = select i1 %cmp9616.i.i, i8 %.val3297, i8 %.val3298
  %cnd9632.i.i.in = and i8 %cnd9632.i.i.in.in, 1
  %t9634.i.i = zext nneg i8 %cnd9632.i.i.in to i32
  store i32 %t9634.i.i, ptr inttoptr (i64 4576954157 to ptr), align 1
  store i32 %t9634.i.i, ptr inttoptr (i64 4576954161 to ptr), align 1
  %ld9650.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9654.i.i = load i8, ptr inttoptr (i64 4576953380 to ptr), align 4
  %679 = and i8 %ld9654.i.i, 31
  %m9656.i.i = zext nneg i8 %679 to i32
  %shl9660.i.i = shl i32 %ld9650.i.i, %m9656.i.i
  store i32 %shl9660.i.i, ptr inttoptr (i64 4576954165 to ptr), align 1
  store i32 %shl9660.i.i, ptr inttoptr (i64 4576954169 to ptr), align 1
  %ld9679.i.i = load i32, ptr inttoptr (i64 4576953949 to ptr), align 1
  %ld9685.i.i = load i32, ptr inttoptr (i64 4576953390 to ptr), align 2
  %add.narrowed3112 = add i32 %ld9685.i.i, %ld9679.i.i
  %add.narrowed.overflow3113 = icmp ult i32 %add.narrowed3112, %ld9679.i.i
  store i32 %add.narrowed3112, ptr inttoptr (i64 4576954173 to ptr), align 1
  store i32 %add.narrowed3112, ptr inttoptr (i64 4576954177 to ptr), align 1
  %t9728.i.i = zext i1 %add.narrowed.overflow3113 to i8
  store i8 %t9728.i.i, ptr inttoptr (i64 4576954536 to ptr), align 8
  %ld9730.i.i = load i8, ptr inttoptr (i64 4576953112 to ptr), align 8
  %680 = and i8 %ld9730.i.i, 1
  %cmp9736.i.i = icmp eq i8 %680, 0
  %.val3299 = load i32, ptr inttoptr (i64 4576954173 to ptr), align 1
  %.val3300 = load i32, ptr inttoptr (i64 4576954165 to ptr), align 1
  %cnd9752.i.i.in = select i1 %cmp9736.i.i, i32 %.val3299, i32 %.val3300
  store i32 %cnd9752.i.i.in, ptr inttoptr (i64 4576954181 to ptr), align 1
  store i32 %cnd9752.i.i.in, ptr inttoptr (i64 4576954185 to ptr), align 1
  %ld9770.i.i = load i8, ptr inttoptr (i64 4576953114 to ptr), align 2
  %681 = and i8 %ld9770.i.i, 1
  %cmp9776.i.i = icmp eq i8 %681, 0
  %.val3301 = load i32, ptr inttoptr (i64 4576954181 to ptr), align 1
  %.val3302 = load i32, ptr inttoptr (i64 4576954157 to ptr), align 1
  %cnd9792.i.i.in = select i1 %cmp9776.i.i, i32 %.val3301, i32 %.val3302
  store i32 %cnd9792.i.i.in, ptr inttoptr (i64 4576954189 to ptr), align 1
  store i32 %cnd9792.i.i.in, ptr inttoptr (i64 4576954193 to ptr), align 1
  %ld9810.i.i = load i8, ptr inttoptr (i64 4576953116 to ptr), align 4
  %682 = and i8 %ld9810.i.i, 1
  %cmp9816.i.i = icmp eq i8 %682, 0
  %.val3303 = load i32, ptr inttoptr (i64 4576954189 to ptr), align 1
  %.val3304 = load i32, ptr inttoptr (i64 4576954145 to ptr), align 1
  %cnd9832.i.i.in = select i1 %cmp9816.i.i, i32 %.val3303, i32 %.val3304
  store i32 %cnd9832.i.i.in, ptr inttoptr (i64 4576954197 to ptr), align 1
  store i32 %cnd9832.i.i.in, ptr inttoptr (i64 4576954201 to ptr), align 1
  %ld9850.i.i = load i8, ptr inttoptr (i64 4576953180 to ptr), align 4
  %683 = and i8 %ld9850.i.i, 1
  %cmp9856.i.i = icmp eq i8 %683, 0
  %.val3305 = load i32, ptr inttoptr (i64 4576954197 to ptr), align 1
  %.val3306 = load i32, ptr inttoptr (i64 4576954073 to ptr), align 1
  %cnd9872.i.i.in = select i1 %cmp9856.i.i, i32 %.val3305, i32 %.val3306
  store i32 %cnd9872.i.i.in, ptr inttoptr (i64 4576954205 to ptr), align 1
  store i32 %cnd9872.i.i.in, ptr inttoptr (i64 4576954209 to ptr), align 1
  %ld9890.i.i = load i8, ptr inttoptr (i64 4576953182 to ptr), align 2
  %684 = and i8 %ld9890.i.i, 1
  %cmp9893.i.i.not = icmp eq i8 %684, 0
  br i1 %cmp9893.i.i.not, label %mode_refresh.exit.i, label %then9896.i.i

then9896.i.i:                                     ; preds = %ifend8565.i.i
  %ld9899.i.i = load i32, ptr inttoptr (i64 4576954205 to ptr), align 1
  %cmp9907.i.i.not = icmp eq i64 %component_id_id1894.i.i.3, 0
  %cmp9920.i.i.not = icmp eq i32 %vid1894.i.i.3, %ld9899.i.i
  %or.cond3172 = select i1 %cmp9907.i.i.not, i1 true, i1 %cmp9920.i.i.not
  br i1 %or.cond3172, label %ifend9937.i.i, label %then9926.i.i

then9926.i.i:                                     ; preds = %then9896.i.i
  %z9916.i.i = zext i32 %ld9899.i.i to i64
  %z9913.i.i = zext i32 %vid1894.i.i.3 to i64
  store i64 %component_id_id1894.i.i.3, ptr inttoptr (i64 4466065440 to ptr), align 32
  store i64 99, ptr inttoptr (i64 4466065448 to ptr), align 8
  store i64 0, ptr inttoptr (i64 4466065456 to ptr), align 16
  store i64 0, ptr inttoptr (i64 4466065464 to ptr), align 8
  store i64 %component_top_id_id1894.i.i.3, ptr inttoptr (i64 4466065472 to ptr), align 64
  store i64 2255166157509330082, ptr inttoptr (i64 4466065480 to ptr), align 8
  store i64 118, ptr inttoptr (i64 4466065504 to ptr), align 32
  store i64 %z9913.i.i, ptr inttoptr (i64 4466065488 to ptr), align 16
  store i64 %z9916.i.i, ptr inttoptr (i64 4466065496 to ptr), align 8
  br label %ifend9937.i.i

ifend9937.i.i:                                    ; preds = %then9896.i.i, %then9926.i.i
  store i32 %ld9899.i.i, ptr inttoptr (i64 4576954214 to ptr), align 2
  store i32 %ld9899.i.i, ptr inttoptr (i64 4576954219 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954213 to ptr), align 1
  store i8 1, ptr inttoptr (i64 4576954218 to ptr), align 2
  br label %mode_refresh.exit.i

mode_refresh.exit.i:                              ; preds = %ifend8565.i.i, %ifend9937.i.i
  %685 = tail call i64 @clock_gettime()
  %q.i1144.pn.in = sub i64 %685, %original_start_time.i.1
  %q.i1144.pn = udiv i64 %q.i1144.pn.in, 1000000
  %q6.i1148.pn.in = mul i64 %q.i1144.pn, %speed.i.1
  %q6.i1148.pn = udiv i64 %q6.i1148.pn.in, 1000000
  %run_target_cycle.i.0 = add i64 %q6.i1148.pn, %orig_start_cycle.i.1
  %cmp5090.i = icmp sgt i64 %g.cycle.2.lcssa, %run_target_cycle.i.0
  br i1 %cmp5090.i, label %rhs5093.i, label %loop.i425.loopexit

rhs5093.i:                                        ; preds = %exit79.i, %mode_refresh.exit.i
  %ld2.i.i450 = load i64, ptr inttoptr (i64 4466049032 to ptr), align 8
  %cmp5096.i = icmp eq i64 %ld2.i.i450, %ld2.i102.lcssa
  br i1 %cmp5096.i, label %body5086.i, label %loop.i425.loopexit

swend:                                            ; preds = %loop.i425.loopexit, %loop.i425.preheader, %next9.i, %rhs.i1102, %case, %ifend
  %g.time_component_last.3 = phi i64 [ %g.time_component_last.0, %ifend ], [ %g.time_component_last.0, %next9.i ], [ %g.time_component_last.0, %case ], [ %g.time_component_last.0, %rhs.i1102 ], [ %g.time_component_last.0, %loop.i425.preheader ], [ %g.time_component_last.2.lcssa, %loop.i425.loopexit ]
  %g.cycle.4 = phi i64 [ %g.cycle.0, %ifend ], [ %g.cycle.0, %next9.i ], [ %g.cycle.0, %case ], [ %g.cycle.0, %rhs.i1102 ], [ %g.cycle.0, %loop.i425.preheader ], [ %g.cycle.2.lcssa, %loop.i425.loopexit ]
  store i64 0, ptr inttoptr (i64 4466065512 to ptr), align 8
  br label %loop16

case50:                                           ; preds = %ifend
  store i64 %ld2.i102.lcssa, ptr @last_command_id, align 8
  tail call void @thread_exit()
  ret void
}

declare void @nanosleep(i64, i64) local_unnamed_addr

declare i64 @clock_gettime() local_unnamed_addr

declare i64 @tc_mods_mmio_read(i64, i64, i64) local_unnamed_addr

declare void @tc_mods_mmio_write(i64, i64, i64, i64) local_unnamed_addr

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

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #2

attributes #0 = { nobuiltin }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!0 = distinct !{!0, !1, !2}
!1 = !{!"llvm.loop.isvectorized", i32 1}
!2 = !{!"llvm.loop.unroll.runtime.disable"}
!3 = distinct !{!3, !1, !2}
!4 = distinct !{!4, !1, !2}
!5 = distinct !{!5, !1, !2}
!6 = !{!"tc.hotcycle"}
