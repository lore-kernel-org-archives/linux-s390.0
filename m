Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853433;
	b=BvtQWOUMRip47rUhcI0SpMws7tIcrObGpuqvZypg4DsdwJU1Zh9fALCK327NW4nNZ1ah
	 FSG9fr4yPBGl2g8muI5mOMsCnSHEzT8EgEFr21pye4JLZurfLeNUwDjoTzkoWbZaXXqB7
	 iZrCrbvEHoCtnpUHvHvWaaizY1wLgosY3YWW9/19pjRmz/7xY0K0frlO6Xc+gLFB6ut7a
	 F+LQtatOv7BZGO3GsXkibjuzZjZ8yGbO3jj/HwUqGIRNnv6nKUJbSjBD1JIIZziqyc3aK
	 9XWGN1eXzOaL7lwb632bmWOqBHgSh2VIKAXyyavtb6UwuN6fJhJmhr28kW2lEZhcO5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853433;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cdnHlXCqvKhS4GP13FLZ/ewIDircBDn7uc1NJaKnFOE=;
	b=VZVS6OI/SdDNulbQ0Hh7BCY+lh7UFwicHeJLThEz9+/CS5L5Psogt63NWLnc59atyEWD
	 ah1VZ1dbjNdXO9qlwqhDbWbzVh/JnlR6u9w5juI6LxctmekR6J80+XAYn9wIDDswiUXDb
	 z0Sk1NOhO7avt0+lZ7EkytPahbSlLDjxURT1leDQoWY2CadxfjTjqKFhaO3wHGWcJ8wFc
	 j8GLOTTrzBL+bSblEwZ5OMAIcZh/IKhJ2fwWl4NO24IrPOZIM592p7rKYeqldvJhO0Gwc
	 hjWeGSd6hmirr7g9srEWo+PRjr+szJlA6lIAzKGhlceG8Y084UtILxjfjPF1d8N8GeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hUD3OnWL;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D40F606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 11:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D40F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hUD3OnWL
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUJJu174220
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 11:43:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=cdnHlXCqvKhS4GP13FLZ/ewIDircBDn7uc1NJaKnF
	OE=; b=hUD3OnWLm9LwM/ITQj5nNasndmCPuEe7yNP6vgkD7dgcA+dvWyhPY7rxd
	GNIazQmuIYqTu8x4aBuIqV77a8S/uYjz0J8SyPPaz26+iAsi+cOVS/gDJft2Q2VX
	SV7j0xDKvAY8rN3FpGVvex3JYbjyTnv1C98zKB+NdvSJXVQ4feu1fXZab7JOhUN5
	pGZkcxFV+G4I2jEKbZtdzSjnuBdjYm33MlsC44YzcEuHRoDOje4Ct4uiZoabwQBF
	A82zVqnaB8NF4WKU9Nrev86x6TsI1cECuy1yew6UKZ7fBiqe60JX34/3aREAO8r0
	uBjYY+vOOGCZTizZWm4YeX12T5j+g==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfnjfk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 11:43:52 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYChg638980
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 11:43:51 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jvhr6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 11:43:51 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLBhoHv25821946
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 11:43:50 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5AC325805D;
	Mon, 21 Dec 2026 11:43:50 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2176A5805C;
	Mon, 21 Dec 2026 11:43:49 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 11:43:48 +0000 (GMT)
From: Jens Remus <jremus@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: Jens Remus <jremus@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH] s390: Get rid of Makefile.postlink
Date: Mon, 21 Dec 2026 12:43:33 +0100
Message-ID: <20261221114332.1628735-2-jremus@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: uhPmxjzwfJ9KzhQRozRSO3ytPK-ghjMc
X-Proofpoint-GUID: uhPmxjzwfJ9KzhQRozRSO3ytPK-ghjMc
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2910f8 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=5mRRDRkqudb152zmihcA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX3fxmPzraN04e
 YpQch3U+qMxirTjdouwOz2Nb36Mey4bQJ4cilU/cNxwxPUYhn1oVFj91Tn8ConQpUXPK6HHWR2G
 kcOD91V0MIpwlFcSapSbMhvrA5/7pDA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXzFJWiJDvxFuT
 05AYuqQOCse21ngq9znyHdEgfdVUwymzlForQFskV7QDOYXAv5oYC+1gZvpF/ALH9gB5yYr+ESh
 FKpNNsnfsWLzIIr0E2TSQbOWpfJlvU8V1YBM2wusJ5To4xqCxj8Bhvtg4re01MWi+iYjz8VDYxg
 pN+m+Nh+ceGA4t+S/8EByNIb0fXKcGdsTyIQRd45s4OC+Kgc5xusnSmfHri0e8vWb60hK05BiOL
 nhwOIU80Oo/jbYjvJAYVStca+0IuTVKy6Pkkg+Hn6JL+crOps11allXFMCM8NOXX+s4/QooHjZQ
 D2u/5nIPqifPnI/fRD0WXocA8paDaPY0cSNFMT856PryUseAaDAiL/a28GR1OdfKlpQw+PD1GDA
 nm2GXh3LyLyZnvOwg3fMjsu8SQkmGr4tuthYxBzPRoPMiS2OVV75zRKcRDE+Li2geyHdEevDDnD
 0PfBYbgK6yBGlon86RA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210029

Port and adapt Ard Biesheuvel's x86 commit e6a03a666995 ("x86: Get rid
of Makefile.postlink") to s390.  Following is his original commit
message with minor adjustments for s390:

Instead of generating the vmlinux.S file (needed by the decompressor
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

