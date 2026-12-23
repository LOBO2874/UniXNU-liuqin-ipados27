// SPDX-License-Identifier: BSD-2-Clause-Patent
// Shared ABI between kernel SlpiProbe/SlpiSysctl and userspace LiuqinSensorsHID.dylib.
#ifndef LIUQIN_SENSORS_ABI_H
#define LIUQIN_SENSORS_ABI_H

#include <stdint.h>

#define LIUQIN_SLPI_SAMPLE_SYSCTL "kern.liuqin_slpi_sample"
#define LIUQIN_SLPI_DIAG_SYSCTL   "kern.liuqin_slpi_hid_diag"

struct liuqin_slpi_sample {
    uint64_t accel_time;  /* mach_absolute_time() when accel updated */
    uint64_t als_time;    /* mach_absolute_time() when ALS updated */
    uint32_t accel_seq;   /* increments on every SLPI accel sample */
    uint32_t als_seq;     /* increments on every SLPI ALS sample */
    int32_t  ax;          /* milli-m/s^2 (Android +X right) */
    int32_t  ay;          /* milli-m/s^2 (Android +Y up) */
    int32_t  az;          /* milli-m/s^2 (Android +Z out of screen) */
    int32_t  als_mlux;    /* milli-lux */
    int32_t  stage;       /* SLPI stage (33 = live streaming) */
    int32_t  err;         /* SLPI error code */
};

struct liuqin_slpi_hid_diag {
    int32_t  stage;       /* 1=ctor, 2=thread, 3=symbols, 4=client, 5=opened, 6=running */
    int32_t  opened_mask; /* bit0=orient, bit1=accel, bit2=als */
    int32_t  last_orient; /* 0..6: 1=portrait, 2=upside-down, 3=landL, 4=landR, 5=faceUp, 6=faceDown */
    int32_t  orient_sent; /* orientation events dispatched */
    int32_t  accel_sent;  /* accelerometer events dispatched */
    int32_t  als_sent;    /* ambient light events dispatched */
    int32_t  refused;     /* dispatch failures */
    int32_t  last_err;    /* last errno or failure code */
};

#endif /* LIUQIN_SENSORS_ABI_H */
