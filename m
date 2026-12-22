Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925134;
	b=DZ/YKCy6IH5vq+vrlYVnN97Oa2aH83HR30ZUTg+CWDeX9OP+TjY6h3oUxsm5n2iB3V7y
	 1gDPRavANb+TW0EddWPAtC04lseELv2ewgiPjTdszDh29wprVzVLU3+IVz/J0FkrRgQVx
	 b6by/btnaSnl5vRbvSgImRS6+h4ApvzqbddiddL1EZa1sEXqoAETU0YVVSyHR4nKyGMFJ
	 zyEYFkKDaRU96AAcY9pD5yNOtGmmEhe5yodDx/Bvt1qJiHAmIKq6sEO3XZxEigIVYQ1I8
	 L46LHvSLe5Nz6RfTYf5JppHON1yx9b71cV7DolJ6X/9XfDKW2JhlBK32WyuMve8jWFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0B6XyFalnj9ApbJ7LqFYTZz9DfT8QmcFTsLRvi73Ftc=;
	b=IPZXfs4rRjdeUQsSzeIaJomedLTDzz7R9QyOEYU1z2pKEAc5xgyCgto3VC8NO9R9YFji
	 pDAMTOVged6kWkb5ZRxpGs1cfCFhlDNb6TaJt9muCj/y1umdFqEXUeGG4RU5KeZfOipWD
	 OsJIRoNUxuD6R0yLV6qXIG3g+GaX3eUpzkfmBAfPHh/53pxwePvVlKBuZi69aBZpkqZUz
	 1wTbCkP7kiBWTd2PbeLWMe7FWs8HUOyzf8OO6NGl5Md5u8/EZyXiqqwhtDUlI5zIuvp2K
	 eRKOvG2zEHRQ1zGTcR5lDjyZTvzwom251mbfRqgTFSL61Sgr2ifZADHm4Bn043hS+9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kIeJ7Wtn;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449F6606A31A
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 07:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 449F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kIeJ7Wtn
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5ULMM3731910
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 07:38:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=0B6XyFalnj9ApbJ7LqFYTZz9DfT8QmcFTsLRvi73F
	tc=; b=kIeJ7Wtn7V9ne+9REH1HcfEmcezcvhnw7S+bqKiClc0+HkOuWuNl/Xdpx
	pRQZa9x1yycG7t5oaDa0YwVT4nkfeaRmld1F9s52iGj/B6Zeqr4EZID+ulPfOBPL
	TAnwOber5UPPCKmOmVw9zShdwt6pEcX3dIOXepWImvRY+WutI8W3x8uwErLPVsqC
	bobHbzfyFJQWsnGfNrRVKUNcLJN97BLVKrbBfuZeFZ9BOTiJPTJSeKdXwsBI4/ir
	AUKTUkcYG41noT1WE0+U2MBk6qkqVgb1LsYaD/U/TytraRvyx72Tppk0HuHRfVZe
	BFxvf2UD6ocSzttCIT4dae2Mpf/CQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkcr1n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 07:38:52 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5YQJY3387019
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 07:38:51 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffyq0b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 07:38:51 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BM7cpgq29688536
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 07:38:51 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F3AAC58043;
	Tue, 22 Dec 2026 07:38:50 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 09FB35805D;
	Tue, 22 Dec 2026 07:38:50 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 07:38:49 +0000 (GMT)
From: Jens Remus <jremus@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: Jens Remus <jremus@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH v2] s390: Get rid of Makefile.postlink
Date: Tue, 22 Dec 2026 08:38:37 +0100
Message-ID: <20261222073836.4104818-2-jremus@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: Be_Q35A5BUbUqFR97EwvzS5WDwe3zT8W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX4saiHoLOwl3K
 eXV8Cm08IDh0wyT/Kf9bik6peU+mwpQB/9zarFtO6rAfsf0amTBM0Nn3AyPKNwpjgf5oFy4Sln7
 SZyyuKx6QAsKvIqDRlo4BEACzYSMj34=
X-Proofpoint-ORIG-GUID: Be_Q35A5BUbUqFR97EwvzS5WDwe3zT8W
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2a290c cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=5mRRDRkqudb152zmihcA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX3qwq2bdHT8kT
 sUBx2hHqZ5GB5x0zBBzX1m3pxC+qZCXkU3xymBGavMo+B0bV4A3Fkl2Fzzd4QUYzzAaHR5LLHSY
 1H4VZlP+Ex3bc9NqN4uICWtQPYvgyFwTVD2RCU07KAslIAmHRMeRlxfYvMFfY+A7o/Kajl1JjlZ
 MSxNqXbXU4B6q07ebA6y/OiZBeqJV/+7OvB4ha38wdS/wwOQa6GUCWSzw0KI8V2/s0x76QW2K4v
 b0XpYezn+TEP6nWFy+O7LUOKu0XGmsUqp5tBdbaoHnMwrrhoxJuaC2xBCjHFGCVtm6N5Y5yZM1t
 tA0Ll6eVX1udNG8inTUJECvNcxkrueZ/iQTmz/0/2NBQU21RPwweUwjSXld5FxSC0WH8A0+C0Xh
 IeGPuJh0w+Yy3mnGq/ddJcRj2wIn+stjS8TI9ycSkxVGSH8PRd6uB7dcLl1vhdje82N9UGgE2YO
 HCt9u7iprbWRRiCTutg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

Port and adapt Ard Biesheuvel's x86 commit e6a03a666995 ("x86: Get rid
of Makefile.postlink") to s390.  Following is his original commit
message with minor adjustments for s390:

Instead of generating the relocs.S file (needed by the decompressor
build to construct the KASLR relocation tables) as a vmlinux postlink
step, which is dubious because it depends on data that is stripped
from vmlinux before the build completes, generate it from
vmlinux.unstripped, which has been introduced specifically for this
purpose [with commit ac4f06789b4f ("kbuild: Create intermediate vmlinux
build with relocations preserved")].

This ensures that each artifact is rebuilt as needed, rather than as a
side effect of another build rule.

This reverts the build rule changes of commit 57216cc985b3 ("s390/build:
Avoid relocation information in final vmlinux") while retaining its goal
of stripping relocations from vmlinux, which is now handled by
vmlinux.unstripped -> vmlinux.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
---

Notes (jremus):
    Changes in v2:
    - s/vmlinux.S/relocs.S/ in commit message. (Sashiko AI)
    
    Without this patch:
    
    $ make bzImage
    $ rm arch/s390/boot/relocs.S
    $ make bzImage
      AS      arch/s390/boot/relocs.o
    cc1: fatal error: arch/s390/boot/relocs.S: No such file or directory
    compilation terminated.
    
    With this patch:
    
    $ make bzImage
    $ rm arch/s390/boot/relocs.S
    $ make bzImage
      RELOCS  arch/s390/boot/relocs.S
      AS      arch/s390/boot/relocs.o
      ...

 arch/s390/Makefile.postlink | 32 --------------------------------
 arch/s390/boot/Makefile     |  9 ++++++---
 2 files changed, 6 insertions(+), 35 deletions(-)
 delete mode 100644 arch/s390/Makefile.postlink

diff --git a/arch/s390/Makefile.postlink b/arch/s390/Makefile.postlink
deleted file mode 100644
index c2b737500a91..000000000000
--- a/arch/s390/Makefile.postlink
+++ /dev/null
@@ -1,32 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0
-# ===========================================================================
-# Post-link s390 pass
-# ===========================================================================
-#
-# 1. Separate relocations from vmlinux into relocs.S.
-# 2. Strip relocations from vmlinux.
-
-PHONY := __archpost
-__archpost:
-
--include include/config/auto.conf
-include $(srctree)/scripts/Kbuild.include
-
-CMD_RELOCS=arch/s390/tools/relocs
-OUT_RELOCS = arch/s390/boot
-quiet_cmd_relocs = RELOCS  $(OUT_RELOCS)/relocs.S
-      cmd_relocs = \
-	mkdir -p $(OUT_RELOCS); \
-	$(CMD_RELOCS) $@ > $(OUT_RELOCS)/relocs.S
-
-vmlinux.unstripped: FORCE
-	$(call cmd,relocs)
-
-clean:
-	@rm -f $(OUT_RELOCS)/relocs.S
-
-PHONY += FORCE clean
-
-FORCE:
-
-.PHONY: $(PHONY)
diff --git a/arch/s390/boot/Makefile b/arch/s390/boot/Makefile
index e8e43ae80dd5..52f0c0281651 100644
--- a/arch/s390/boot/Makefile
+++ b/arch/s390/boot/Makefile
@@ -104,9 +104,12 @@ OBJCOPYFLAGS_vmlinux.bin := -O binary --remove-section=.comment --remove-section
 $(obj)/vmlinux.bin: vmlinux FORCE
 	$(call if_changed,objcopy)
 
-# relocs.S is created by the vmlinux postlink step.
-$(obj)/relocs.S: vmlinux
-	@true
+CMD_RELOCS=arch/s390/tools/relocs
+quiet_cmd_relocs = RELOCS  $@
+      cmd_relocs = $(CMD_RELOCS) $< > $@
+
+$(obj)/relocs.S: vmlinux.unstripped FORCE
+	$(call if_changed,relocs)
 
 suffix-$(CONFIG_KERNEL_GZIP)  := .gz
 suffix-$(CONFIG_KERNEL_BZIP2) := .bz2

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.55.0

