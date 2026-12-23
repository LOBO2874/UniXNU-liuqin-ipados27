target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v28-apple-macosx26.0.0"

; p = {dw, dh, srcStridePx, dstStridePx}
; rot == 1 (90 deg): sx = (dh - 1) - y, sy = x
define void @rotate_bgra_90(ptr addrspace(1) noundef readonly "air-buffer-no-alias" %src, ptr addrspace(1) noundef "air-buffer-no-alias" %dst, ptr addrspace(2) noundef readonly align 16 dereferenceable(16) "air-buffer-no-alias" %p, <2 x i32> noundef %gid) local_unnamed_addr #0 {
entry:
  %dw = load i32, ptr addrspace(2) %p, align 16
  %pdh = getelementptr inbounds i32, ptr addrspace(2) %p, i64 1
  %dh = load i32, ptr addrspace(2) %pdh, align 4
  %pss = getelementptr inbounds i32, ptr addrspace(2) %p, i64 2
  %ss = load i32, ptr addrspace(2) %pss, align 8
  %pds = getelementptr inbounds i32, ptr addrspace(2) %p, i64 3
  %ds = load i32, ptr addrspace(2) %pds, align 4
  %x = extractelement <2 x i32> %gid, i64 0
  %y = extractelement <2 x i32> %gid, i64 1
  %inx = icmp ult i32 %x, %dw
  %iny = icmp ult i32 %y, %dh
  %in = and i1 %inx, %iny
  br i1 %in, label %body, label %done

body:
  %dhm1 = sub i32 %dh, 1
  %sx = sub i32 %dhm1, %y
  %sx64 = zext i32 %sx to i64
  %sy64 = zext i32 %x to i64
  %ss64 = zext i32 %ss to i64
  %srow = mul i64 %sy64, %ss64
  %si = add i64 %srow, %sx64
  %sp = getelementptr inbounds i32, ptr addrspace(1) %src, i64 %si
  %v = load i32, ptr addrspace(1) %sp, align 4
  %x64 = zext i32 %x to i64
  %y64 = zext i32 %y to i64
  %ds64 = zext i32 %ds to i64
  %drow = mul i64 %y64, %ds64
  %di = add i64 %drow, %x64
  %dp = getelementptr inbounds i32, ptr addrspace(1) %dst, i64 %di
  store i32 %v, ptr addrspace(1) %dp, align 4
  br label %done

done:
  ret void
}

; rot == 2 (180 deg): sx = (dw - 1) - x, sy = (dh - 1) - y
define void @rotate_bgra_180(ptr addrspace(1) noundef readonly "air-buffer-no-alias" %src, ptr addrspace(1) noundef "air-buffer-no-alias" %dst, ptr addrspace(2) noundef readonly align 16 dereferenceable(16) "air-buffer-no-alias" %p, <2 x i32> noundef %gid) local_unnamed_addr #0 {
entry:
  %dw = load i32, ptr addrspace(2) %p, align 16
  %pdh = getelementptr inbounds i32, ptr addrspace(2) %p, i64 1
  %dh = load i32, ptr addrspace(2) %pdh, align 4
  %pss = getelementptr inbounds i32, ptr addrspace(2) %p, i64 2
  %ss = load i32, ptr addrspace(2) %pss, align 8
  %pds = getelementptr inbounds i32, ptr addrspace(2) %p, i64 3
  %ds = load i32, ptr addrspace(2) %pds, align 4
  %x = extractelement <2 x i32> %gid, i64 0
  %y = extractelement <2 x i32> %gid, i64 1
  %inx = icmp ult i32 %x, %dw
  %iny = icmp ult i32 %y, %dh
  %in = and i1 %inx, %iny
  br i1 %in, label %body, label %done

body:
  %dwm1 = sub i32 %dw, 1
  %dhm1 = sub i32 %dh, 1
  %sx = sub i32 %dwm1, %x
  %sy = sub i32 %dhm1, %y
  %sx64 = zext i32 %sx to i64
  %sy64 = zext i32 %sy to i64
  %ss64 = zext i32 %ss to i64
  %srow = mul i64 %sy64, %ss64
  %si = add i64 %srow, %sx64
  %sp = getelementptr inbounds i32, ptr addrspace(1) %src, i64 %si
  %v = load i32, ptr addrspace(1) %sp, align 4
  %x64 = zext i32 %x to i64
  %y64 = zext i32 %y to i64
  %ds64 = zext i32 %ds to i64
  %drow = mul i64 %y64, %ds64
  %di = add i64 %drow, %x64
  %dp = getelementptr inbounds i32, ptr addrspace(1) %dst, i64 %di
  store i32 %v, ptr addrspace(1) %dp, align 4
  br label %done

done:
  ret void
}

; rot == 3 (270 deg): sx = y, sy = (dw - 1) - x
define void @rotate_bgra_270(ptr addrspace(1) noundef readonly "air-buffer-no-alias" %src, ptr addrspace(1) noundef "air-buffer-no-alias" %dst, ptr addrspace(2) noundef readonly align 16 dereferenceable(16) "air-buffer-no-alias" %p, <2 x i32> noundef %gid) local_unnamed_addr #0 {
entry:
  %dw = load i32, ptr addrspace(2) %p, align 16
  %pdh = getelementptr inbounds i32, ptr addrspace(2) %p, i64 1
  %dh = load i32, ptr addrspace(2) %pdh, align 4
  %pss = getelementptr inbounds i32, ptr addrspace(2) %p, i64 2
  %ss = load i32, ptr addrspace(2) %pss, align 8
  %pds = getelementptr inbounds i32, ptr addrspace(2) %p, i64 3
  %ds = load i32, ptr addrspace(2) %pds, align 4
  %x = extractelement <2 x i32> %gid, i64 0
  %y = extractelement <2 x i32> %gid, i64 1
  %inx = icmp ult i32 %x, %dw
  %iny = icmp ult i32 %y, %dh
  %in = and i1 %inx, %iny
  br i1 %in, label %body, label %done

body:
  %dwm1 = sub i32 %dw, 1
  %sy = sub i32 %dwm1, %x
  %sx64 = zext i32 %y to i64
  %sy64 = zext i32 %sy to i64
  %ss64 = zext i32 %ss to i64
  %srow = mul i64 %sy64, %ss64
  %si = add i64 %srow, %sx64
  %sp = getelementptr inbounds i32, ptr addrspace(1) %src, i64 %si
  %v = load i32, ptr addrspace(1) %sp, align 4
  %x64 = zext i32 %x to i64
  %y64 = zext i32 %y to i64
  %ds64 = zext i32 %ds to i64
  %drow = mul i64 %y64, %ds64
  %di = add i64 %drow, %x64
  %dp = getelementptr inbounds i32, ptr addrspace(1) %dst, i64 %di
  store i32 %v, ptr addrspace(1) %dp, align 4
  br label %done

done:
  ret void
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!air.kernel = !{!9, !10, !11}
!air.compile_options = !{!17, !18}
!llvm.ident = !{!19}
!air.version = !{!20}
!air.language_version = !{!21}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 27, i32 0]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{i32 7, !"air.max_device_buffers", i32 31}
!4 = !{i32 7, !"air.max_constant_buffers", i32 31}
!5 = !{i32 7, !"air.max_threadgroup_buffers", i32 31}
!6 = !{i32 7, !"air.max_textures", i32 128}
!7 = !{i32 7, !"air.max_read_write_textures", i32 8}
!8 = !{i32 7, !"air.max_samplers", i32 16}
!9 = !{ptr @rotate_bgra_90, !12, !13}
!10 = !{ptr @rotate_bgra_180, !12, !13}
!11 = !{ptr @rotate_bgra_270, !12, !13}
!12 = !{}
!13 = !{!14, !15, !16, !22}
!14 = !{i32 0, !"air.buffer", !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 1, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"uint", !"air.arg_name", !"src"}
!15 = !{i32 1, !"air.buffer", !"air.location_index", i32 1, i32 1, !"air.read_write", !"air.address_space", i32 1, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"uint", !"air.arg_name", !"dst"}
!16 = !{i32 2, !"air.buffer", !"air.buffer_size", i32 16, !"air.location_index", i32 3, i32 1, !"air.read", !"air.address_space", i32 2, !"air.arg_type_size", i32 16, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"uint4", !"air.arg_name", !"p"}
!17 = !{!"air.compile.denorms_disable"}
!18 = !{!"air.compile.fast_math_enable"}
!19 = !{!"Apple metal version 32023.921 (metalfe-32023.921.6)"}
!20 = !{i32 2, i32 8, i32 0}
!21 = !{!"Metal", i32 4, i32 0, i32 0}
!22 = !{i32 3, !"air.thread_position_in_grid", !"air.arg_type_name", !"uint2", !"air.arg_name", !"gid"}
