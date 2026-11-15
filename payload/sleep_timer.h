/* SPDX-License-Identifier: GPL-3.0-only */

#pragma once

#include <stdint.h>

void cfw_sleep_timer_show(void *controller);
void cfw_sleep_timer_sync(void);
/* Replacement resource while the sleep selector is open, or 0. */
const void *cfw_sleep_timer_resource(void *service, uint32_t type, uint32_t id);
