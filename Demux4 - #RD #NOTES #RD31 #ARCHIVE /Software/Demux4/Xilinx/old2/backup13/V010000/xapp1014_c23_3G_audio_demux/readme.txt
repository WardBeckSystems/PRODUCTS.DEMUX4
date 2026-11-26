*******************************************************************************
** © Copyright 2009 Xilinx, Inc. All rights reserved.
** This file contains confidential and proprietary information of Xilinx, Inc. and 
** is protected under U.S. and international copyright and other intellectual property laws.
*******************************************************************************
**   ____  ____ 
**  /   /\/   / 
** /___/  \  /   Vendor: Xilinx 
** \   \   \/    
**  \   \        readme.txt Version: 1.0  
**  /   /        Date Last Modified: April 15, 2009 
** /___/   /\    Date Created: 	April 15, 2009
** \   \  /  \   Associated Filename: xapp1014_c23_3G_audio_demux.zip
**  \___\/\___\ 
** 
**  Device: V5
**  Purpose: To demultiplex audio from SDI video.
**  Reference: XAPP1014 chapter 23, Audio Demultiplexer for 3G-SDI, Dual-Link HD-SDI, and HD-SDI Video
**  Revision History: 4/15/09 initial release
**   
*******************************************************************************
**
**  Disclaimer: 
**
**		This disclaimer is not a license and does not grant any rights to the materials 
**              distributed herewith. Except as otherwise provided in a valid license issued to you 
**              by Xilinx, and to the maximum extent permitted by applicable law: 
**              (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND WITH ALL FAULTS, 
**              AND XILINX HEREBY DISCLAIMS ALL WARRANTIES AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, 
**              INCLUDING BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-INFRINGEMENT, OR 
**              FITNESS FOR ANY PARTICULAR PURPOSE; and (2) Xilinx shall not be liable (whether in contract 
**              or tort, including negligence, or under any other theory of liability) for any loss or damage 
**              of any kind or nature related to, arising under or in connection with these materials, 
**              including for any direct, or any indirect, special, incidental, or consequential loss 
**              or damage (including loss of data, profits, goodwill, or any type of loss or damage suffered 
**              as a result of any action brought by a third party) even if such damage or loss was 
**              reasonably foreseeable or Xilinx had been advised of the possibility of the same.

*******************************************************************************

This readme describes how to use the files that come with XAPP1014 Chapter 23.

*******************************************************************************
The top level entity/module to be instantiated into the target design is hd_audio_demux_top.

This .zip file contains the reference design of the audio demultiplexer for 3G-SDI and HD-SDI.  The reference
design has been hardware verified on Virtex 5.   The source files are in Verilog and VHDL.

Description of the included files:
					Includes pin and module descriptions and block diagrams

Reference Design Source Code
	3G_audio_demux.ucf 	Constraints file for the reference design

  Verilog
	hd_audio_demux_top.v	Top level wrapper for audio demultiplexer reference design
	hd_audio_demux_data.v	Demultiplexes audio data packets from the Cb,Cr video stream
	hd_audio_demux_contr.v	Demultiplexes audio control packets from the Y video stream
	audio_det.v	Detects the presence and type and location of ancillary data packets.   
	data_extr.v	Extracts information from the audio data and control packets.
	demux_tim.v	Creates the timing for the de-multiplexed samples based on the clock phase information.
	aud_fifos.v	Wrapper for the audio FIFOs that store incoming audio samples prior to embedding
	fifo_28x16.v	FIFO element built from fabric LUTs. 28 bits wide x 16 locations deep
	sync_one_shot.v	Detects rising edge of strobes, and outputs a one-clock-wide pulse for each rising edge.
	format96_demux.v  Top level file for formatting 96 KHz sample data from the demultiplexer.
	split96_ser.v	Converts 4 parallel samples to 2 pairs of sequential samples at 2X the rate.


  VHDL
	hd_audio_demux_top.vhd	Top level wrapper for audio demultiplexer reference design
	hd_audio_demux_data.vhd	Demultiplexes audio data packets from the Cb,Cr video stream
	hd_audio_demux_contr.vhd	Demultiplexes audio control packets from the Y video stream
	audio_det.vhd	   Detects the presence and type and location of ancillary data packets.   
	data_extr.vhd	   Extracts information from the audio data and control packets.
	demux_tim.vhd	   Creates the timing for the de-multiplexed samples based on the clock phase information.
	aud_fifos.vhd	   Wrapper for the audio FIFOs that store incoming audio samples prior to embedding
	fifo_28x16.vhd	   FIFO element built from fabric LUTs. 28 bits wide x 16 locations deep
	sync_one_shot.vhd  Detects rising edge of strobes, and outputs a one-clock-wide pulse for each rising edge.
	format96_demux.vhd Top level file for formatting 96 KHz sample data from the demultiplexer.
	split96_ser.vhd    Converts 4 parallel samples to 2 pairs of sequential samples at 2X the rate.



