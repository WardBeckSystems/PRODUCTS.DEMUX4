#ifndef __SI5335_H
#define __SI5335_H

#include <iom128v.h>
#include <macros.h>

#include "common.h"
#include "xspi.h"

/** Reset Si5335 */
void si5335Reset(void);

/** Set the Frequency Plan for Si5335 */
void si5335SetFsPlan(uint8 fs);

/** Enable or Disable CLK0 = 135MHz */
void si5335SetAudioClock(uint8 enable);

/** Enable or Disable CLK2 = RX_REF_CLK_2 = 148.5MHz */
void si5335SetRxRefClk2(uint8 enable);

/** Enable or Disable CLK3 = RX_REF_CLK_1 = 148.5MHz or 148.35 */
void si5335SetRxRefClk1(uint8 enable);

/** Initialize Si5335 */
void initSi5335(void);

#endif