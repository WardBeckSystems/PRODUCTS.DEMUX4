                Core name: Xilinx LogiCORE v_triple_sdi_spartan_6
                Version: 1.0
                Release Date: June 22, 2011


================================================================================

This document contains the following sections:

1. Introduction
2. New Features
3. Supported Devices
4. Resolved Issues
5. Known Issues
6. Technical Support
7. Other Information (optional)
8. Core Release History
9. Legal Disclaimer

================================================================================


1. INTRODUCTION

For installation instructions for this release, please go to:

  http://www.xilinx.com/ipcenter/coregen/ip_update_install_instructions.htm

For system requirements:

   http://www.xilinx.com/ipcenter/coregen/ip_update_system_requirements.htm

This file contains release notes for the Xilinx LogiCORE IP v_triple_sdi_spartan_6 v1.0
solution. For the latest core updates, see the product page at:

   http://www.xilinx.com/esp/broadcast/index.htm


2. NEW FEATURES

  - ISE 13.2 software support
  - First release of this core in CORE Generator


3. SUPPORTED DEVICES
 
The following device families are supported by the core for this release.


Spartan-6 XC LXT 


4. RESOLVED ISSUES

-none


5. KNOWN ISSUES

-none

The most recent information, including known issues, workarounds, and
resolutions for this version is provided in the IP Release Notes Guide
located at

   www.xilinx.com/support/documentation/user_guides/xtp025.pdf


6. TECHNICAL SUPPORT

To obtain technical support, create a WebCase at www.xilinx.com/support.
Questions are routed to a team with expertise using this product.

Xilinx provides technical support for use of this product when used
according to the guidelines described in the core documentation, and
cannot guarantee timing, functionality, or support of this product for
designs that do not follow specified guidelines.


7. OTHER INFORMATION

This is the initial release of the Spartan-6 FPGA Triple-Rate SDI interface in
CORE Generator. 

This core was previously releaed as a reference design in ZAPP1076.  The 
differences between this version and the XAPP1075 version include:

- This version has a single top-level wrapper module incorporating the SDI RX,
  SDI TX, and the control module for the GTP transceivers.  These were all 
  separate modules in the XAPP1076 version. 

- Ports and control logic have been added to the top level module to support 
  the sharing of a single DRP interface for a pair of transceivers.  Also, the
  pipe clocks are inputs to the module to facilitate clock sharing between
  multiple channels..

- The video format detection function in the RX section of the XAPP1076 version
  has been replaced with a new video transport detection module.  The outputs
  from this function are different than the previous video format detector.This
  new module supports the new SMPTE 2048-2 2K video production formats.

- Port names of the top-level module have been changed.  They are now prefixed
  with rx_ or tx_ depending on whether they are associated with the RX or
  TX sections, or gtp_ if they connect to the GTP transceiver.  Some port names
  have changed to make the naming scheme more consistent.
  
8. CORE RELEASE HISTORY

Date        By            Version      Description
================================================================================
06/22/2011  Xilinx, Inc.  1.0          Initial Release
================================================================================

9. LEGAL DISCLAIMER

(c) Copyright 2002 - 2011 Xilinx, Inc. All rights reserved.

This file contains confidential and proprietary information
of Xilinx, Inc. and is protected under U.S. and 
international copyright and other intellectual property
laws.

DISCLAIMER
This disclaimer is not a license and does not grant any
rights to the materials distributed herewith. Except as
otherwise provided in a valid license issued to you by
Xilinx, and to the maximum extent permitted by applicable
law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
(2) Xilinx shall not be liable (whether in contract or tort,
including negligence, or under any other theory of
liability) for any loss or damage of any kind or nature
related to, arising under or in connection with these
materials, including for any direct, or any indirect,
special, incidental, or consequential loss or damage
(including loss of data, profits, goodwill, or any type of
loss or damage suffered as a result of any action brought
by a third party) even if such damage or loss was
reasonably foreseeable or Xilinx had been advised of the
possibility of the same.

CRITICAL APPLICATIONS
Xilinx products are not designed or intended to be fail-
safe, or for use in any application requiring fail-safe
performance, such as life-support or safety devices or
systems, Class III medical devices, nuclear facilities,
applications related to the deployment of airbags, or any
other applications that could lead to death, personal
injury, or severe property or environmental damage
(individually and collectively, "Critical
Applications"). Customer assumes the sole risk and
liability of any use of Xilinx products in Critical
Applications, subject only to applicable laws and
regulations governing limitations on product liability.

THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
PART OF THIS FILE AT ALL TIMES.


