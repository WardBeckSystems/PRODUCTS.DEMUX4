#include "AESAudio.h"


/******************************************************************************/
/* Name: aesAudioLockStatus
/* Desc: 
/*
/*
/*
/*
/*
/******************************************************************************/
unsigned char aesReadLockStatus(void)
{
 		
		return alteraRead(AESLOCKADDRESS);

}