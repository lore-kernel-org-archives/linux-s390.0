Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430093;
	b=zhnKmnA6CGnaCMnvFIHcnQWIbkfW84v1V1MLezOP9Q1PEtQGLlRbhnP0PnFfQBtRT6Vu
	 +jOGMnLlRHCdCbESMHW7NjoE9yDcj29D0z3n94o1n5i+G06cjSJOyCWF8Oc2vcO4psf2e
	 1OQmqrGkkKvNBQRz8V4dLwaOXsE/wngnTCywdA1jfWNzIhFGGo4A2E3KTq9GXs0QAt2e+
	 TV1Ptdghd+DGg4Xj2hrtcO1G4hYOSAXLTXKSDuFP3EZcUrgNAiLtOHXG08TJ97exgynNr
	 fAXxGI1pMW03FLE5D5br6b2Zp39NB7OdHNKyMw5M6aUpVkjyT333JKSKgY1YmxwOAfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fnYDfyFUpegmoAV+FTMTjy8DfInsDcdroW/y8r6QAP8=;
	b=asAkfPUL1/QPcasM1sri7j3tDcmyvz8rIBkXV+6U+AR0rtbT8wmRqxpXn1UEE/WX/VEd
	 lKoRMO50sv7tnC0SDoIrfYe9htwG5P7La9iM96b24lXPP5DB/H+20Nk5M5jhAGlqV8a+Q
	 ZtEClI5RREmXnWDHFx+Mz3+3gN+uY2NT+CrG2rgJfEa5KLAVqoGBnON2zvZgepQ5K4yeF
	 7k6HLSM+FvmUMYXt5mrvTRkDE0ZPnu1BicJSRt9YmRBCEb9zjekpfJ5fpt6WunNxhuRqC
	 ahc+QCGFd/+9YkdFbxYWuRF5wDuKnjnd2QMQcDQIh3fOvwXB3/0mcmhe4cVldIooeww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U0sZchyA;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFE8606A31D;
	Wed, 16 Dec 2026 14:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EFE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U0sZchyA
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGC0OVT1949812;
	Wed, 16 Dec 2026 14:08:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:message-id:mime-version:subject:to; s=
	pp1; bh=fnYDfyFUpegmoAV+FTMTjy8DfInsDcdroW/y8r6QAP8=; b=U0sZchyA
	pW33JgW3K863C+QvRsxJ549c8Q0ci6/DNaYYpVBVyFPhJ18cRLe2nxup7hsmJqXD
	nbhVz8ezk51wBQtdko1bZbLzFsspkvskApD7Ytow8mO70iyxVVSVF8XpIlI9+c58
	kLrYe9tR0cfB6t7m5MxGSM/8giMrRdM57LeCat+XkXNUnNa33xQT3q9MQ3R0PPvm
	XIc/KopIYTEV8kaMy9fcYkCZcox5a90s6qo4WxXQqxtY4UKS4E820GUzzqmo7NFA
	VqvcVtsGzKNR7cPMh3iAEKeVzczt3ONOT+hkUFrN10wvhjEA+wJsurEqY4ziWBCA
	efpiKLKnx1nmTA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemp2uu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 14:08:11 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBnmM13911446;
	Wed, 16 Dec 2026 14:08:10 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptdhc2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 14:08:10 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGE89qe60424580
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 14:08:09 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 129845804B;
	Wed, 16 Dec 2026 14:08:09 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CBEED58063;
	Wed, 16 Dec 2026 14:08:07 +0000 (GMT)
Received: from tuxmaker (unknown [9.87.85.9])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Wed, 16 Dec 2026 14:08:07 +0000 (GMT)
Date: Wed, 16 Dec 2026 15:07:48 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Vasily Gorbik <gor@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] s390 fixes for final 7.4
Message-ID: <20261216140748.2807646A09-agordeev@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfXxLC5Vjqtd/eb
 9iQeGN5V9Mf3mwdmCHlfaARUHeDB2Q2z4LPBx0nu3w7ukINHAxWUPkpoLxZBkd7QPPPv+YULwHj
 HSEfZIebDkKiAptKRewgiMDc+wyw6ng=
X-Proofpoint-GUID: 8kOGFAPL5GqTxitmD-BDm7lD5dMQdABm
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b229b4b cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=6KPl9jPXdFvItjBVCv8A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: 8kOGFAPL5GqTxitmD-BDm7lD5dMQdABm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX6F9SKeQyEOCo
 vH9L95aAMmKnSIdl2AUDkJwYGAyZd36a8eYEuh94nz2c+yby9HckjULUq0Dwx7HJRpQiVgG37yx
 nE4aLNPNS2LIM3Lq0j1jFvJBO5EeqYkmuoHKiH5nCuQ9is096hEd8gLvsOB5X3vKXg4CTpdtvOd
 f5ped47bynT4keCNtW2mziRhA/3dTJYAY7a+S7FiYk7MfnYKv6xq/e5uoeCw7RqAkN6f5Izqbb1
 AZOJQKWnX5l6JJvYJ10/cRo/NsDVfMXGhY0zF5F97GJ3poajeMdNPbDQ/c4r5Gr9We6sdr0jAst
 X1M1FcBhfr+800CT+1knpfl533IYk241XByCXfJvuclgD5X5L6SoEl2Ijz4/8HXVXMFhxN6RFar
 6k4PpAsa5/QZ4YGe11xiOViX7eTQXdqVpqC7e71WK2f7Ajt51ANAVLqUT4xKwoDfO6vSsW/utVp
 neuNxHOXO6DpX0XlOWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

Hi Linus,

please pull s390 fixes for final 7.4

Thanks,
Alexander Gordeev

The following changes since commit 7c102427a00a2521b5a43bd4c9024de6d90b53c5:

  s390/sclp_ocf: Fix calculation GDS values length (2026-12-08 14:38:41 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git tags/s390-7.4-5

for you to fetch changes up to 1624c4127d3a9e846cd1fbf5afcfc48b90453461:

  s390/zcrypt: Put the opened zcdn device in zcrypt_release() (2026-12-14 18:15:44 +0100)

----------------------------------------------------------------
s390 fixes for final 7.4

- If user space executes opcode 0x0002 at an address that matches
  a kernel kprobe, the kprobe exception handler wrongly assumes a
  kernel kprobe caused the exception. Add the missing check

- SSM, LPSW, LPSWE and LPSWEY instructions can modify PER bit and
  confuse kprobe handling. Disable probing for these instructions

- Blacklist probe_get_fixup_type() and probe_is_insn_relative_long()
  functions to avoid recursion, as they are called by kprobes itself

- Function insn_length() is used on kprobes single stepping. Mark it
  __always_inline to avoid recursion

- Function tape_generic_remove() drops the tape device reference
  without cancelling a pending delayed work in the removal path.
  Cancel the work synchronously before the device is released

- Fix zcrypt reference counting on the device release

----------------------------------------------------------------
Sven Schnelle (4):
      s390/kprobes: Ignore exceptions from user space
      s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey
      s390/probes: Blacklist functions to avoid recursion
      s390/dis: Mark insn_length() __always_inline

Tristan Madani (1):
      s390/tape: Cancel delayed work on device removal

Yige Jiang (1):
      s390/zcrypt: Put the opened zcdn device in zcrypt_release()

 arch/s390/include/asm/dis.h      |  2 +-
 arch/s390/include/asm/kprobes.h  |  7 +++----
 arch/s390/kernel/kprobes.c       |  3 +++
 arch/s390/lib/probes.c           | 21 +++++++++++++--------
 drivers/s390/char/tape_core.c    |  1 +
 drivers/s390/crypto/zcrypt_api.c | 17 +++++++----------
 6 files changed, 28 insertions(+), 23 deletions(-)
