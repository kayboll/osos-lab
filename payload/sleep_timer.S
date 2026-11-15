/* SPDX-License-Identifier: GPL-3.0-only */

#include "native/bindings.h"

.syntax unified
.cpu arm926ej-s
.arm
.text
.balign 4

/* Runs the displaced prologue of the resource service lookup, then resumes it. */
.global cfw_resource_service_get_original
.type cfw_resource_service_get_original,%function
cfw_resource_service_get_original:
    push {r3, r4, r5, r6, r7, lr}
    mov r5, r1
    ldr pc, =OSOS_RESOURCE_SERVICE_GET + 8
.ltorg
