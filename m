Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638030;
	b=RCWiGr1Z1ZDeHd1DofYIbOL55AmKR2sL/5SI/HTwunSkX4/mHOBwkqsMGAAVb9+1wIWx
	 90w6lDEzQZskLisHQdIYagTj7qeph9s6XyBHFSHVdspmcjgAfladADYHuHu1oA6t+421a
	 D1jhBpdZsIREnTW3PMFpKn6otvA4YgwYKOF1QAZMj+/QNYdeDugMVlxVo6BqegzC8Sdnv
	 UG+8sWn7WL0M4Zusz6d67bBXb/fj25y6BAiaE3NQBDFAJ1VlalnBJakLFKrc9u0k7Hlj4
	 q68ms0Zkfaxb8CoJDbM2RiiKOBsP8/H7wpuIea7lVTaElGxKXle7+J65aiZ/rRB6l5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638030;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K7//u8t5EeP8ZhB0DmFpF6SUoiIpzJlUpBp/oz8N6RI=;
	b=k+1KM3pc8Myi5go7GMViUtVNZK5ayN79ZCThaLVFr1mhEnt9+RoVe8u61DtREOEXlmut
	 slCXnOaWSig/b+eXmfaDEyNmWs0kCa2j/6dmjAXHvDbKVlef7eYYHBqI7XwBhMYFfG14S
	 FTxm4TrEsGPOLYEwoXlHwwk3rJvnZf4Qettd0dU/ISQ1bAKzS6olEcvGis8CDsPGLs0zw
	 SUSCTbjpspEcMzIHVC5RRa0RA8K41tvWz1T16oPceIx1xnjGfgIf1DV4bHPxDqm072fmT
	 aEnzROktYpUQG/osSy72TvaJODbR7oL0GYnPKUGeUS6x/bpTNIcbuojgfevoiFBGF0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SWCmXtvT;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B150A606A334;
	Mon,  7 Dec 2026 10:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B150A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SWCmXtvT
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770WMs1488721;
	Mon, 7 Dec 2026 10:07:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=K7//u8t5EeP8ZhB0D
	mFpF6SUoiIpzJlUpBp/oz8N6RI=; b=SWCmXtvT8r/0aPqJYp4JLZA2BxS6e6uOt
	Lt2QBmxK+vDPW2bOHiDexRzkjGFyN8i3cjcuTWYRiEdaQNLLZU9+ridviSYwjGTI
	XeR8MFAVsx5R+n5Hrplv451JD7IjQXhnMw0QzW9rZa0j9KLPmoOvKcudNHt2S9T7
	zHQeOUHF8mmPHD/TGPESc/gDKb4OxxggVCHVH5u2R/Mv+AtrCKD2QU64zkua7LkV
	AZyrzCgTqx6BQkPUX/KU7V+8V1xBLS0VU3K2vTFUvzOGbXLkyorJvF7BzH1sRxNd
	ErsSk/mYjcp+ExdHBQY7QkllggJ443QleLxRoPBNsJ4kYTzmXUmEw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s01da-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:07:07 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nRa6997411;
	Mon, 7 Dec 2026 10:07:06 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gvext-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:07:06 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7A75An61800782
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:07:05 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6DE345806A;
	Mon,  7 Dec 2026 10:07:05 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EC08D5804B;
	Mon,  7 Dec 2026 10:07:03 +0000 (GMT)
Received: from b46lp25.lnxne.boe (unknown [9.87.84.240])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:07:03 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, imbrenda@linux.ibm.com, thuth@redhat.com,
        nrb@linux.ibm.com, marc@linux.ibm.com
Subject: [kvm-unit-tests PATCH 4/4] s390x: Move snippets into arch specific directory
Date: Mon,  7 Dec 2026 10:06:12 +0000
Message-ID: <20261207100640.826596-5-frankja@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207100640.826596-1-frankja@linux.ibm.com>
References: <20261207100640.826596-1-frankja@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16854b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=pqPCAAXbopaQ-3THWgkA:9
X-Proofpoint-GUID: -hbbsfc6sAL9MIAWQIv08p8_Pzqye4S5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX77HwMBq5dXr3
 pypttj2ieV5v2Goah/va4Q+S1+2vbMDynqATx4GCz9D+QdI3pzChoRMtNduKRChdlcJjXZzBzm1
 XJkNkCt/Lcah3hKK7UISknzU4VGb8/cmMukM4AuKElLeXD7hpf3v0PbQjvVkyrC4krfNW3QhcSr
 RcqHMInaIAeGRrwlsYrLPdqskWF85Ae/MfCyRctpKcZ7qseyRmq/DwxrJiDF+FuQKFH2iFIlDKZ
 hRumLG9pl42qq7ZqUl2+lBajfJUzo5p/iRs2q/uD4xDm/MLB1YBaiZhkxJKxc8jbDQymaFPEQ9/
 eTj+wAD8oEbHVZWwyXTmMdIwSZo6pEJBQLwe+LYy75JaYO3OTtvE9RK3Bfcbx7AUs2pf00Csb//
 uZuWZqEmxvlyAnZVrDhXfuXWE1/wuzKWbvJltuUwv0fguxxJDFQBYoyNLEnA3+/4D9sAgfF6+OO
 sHZyQ0gLGPsHprzW4SQ==
X-Proofpoint-ORIG-GUID: -hbbsfc6sAL9MIAWQIv08p8_Pzqye4S5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX7kGj+/UX9p8u
 cJI8Kfx0pX3UFClqFDeKuuTP9eP10JkkQLIB9hl4PbPwh8+amiAyivOUcbvSRiMLsWZ9SwPBah5
 sfguSYJmHcRm4SQuMZNMF+r3c2bV9kY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070029

Since we'll be adding SAE support let's move all SIE snippets into a
s390x snippet directory. This lets us do the same with the SAE
snippets in the future.

Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
---
 .gitignore                                    |   6 +-
 configure                                     |   2 +-
 lib/s390x/{snippet.h => snippet-s390x.h}      |  87 ++++-----
 lib/s390x/snippet.h                           | 183 ++----------------
 lib/s390x/uv.c                                |   2 +-
 s390x/Makefile                                |  38 ++--
 s390x/mvpg-sie.c                              |  12 +-
 s390x/pv-diags.c                              |   6 +-
 s390x/pv-icptcode.c                           |   8 +-
 s390x/pv-ipl.c                                |   6 +-
 s390x/sie-dat.c                               |  14 +-
 s390x/snippets/Makefile                       |  35 ----
 s390x/snippets/s390x/Makefile                 |  35 ++++
 s390x/snippets/{ => s390x}/asm/flat.lds.S     |   0
 s390x/snippets/{ => s390x}/asm/icpt-loop.S    |   0
 s390x/snippets/{ => s390x}/asm/loop.S         |   0
 s390x/snippets/{ => s390x}/asm/macros.S       |   0
 s390x/snippets/{ => s390x}/asm/pv-diag-288.S  |   0
 s390x/snippets/{ => s390x}/asm/pv-diag-308.S  |   0
 s390x/snippets/{ => s390x}/asm/pv-diag-500.S  |   0
 .../snippets/{ => s390x}/asm/pv-diag-yield.S  |   0
 s390x/snippets/{ => s390x}/asm/pv-icpt-112.S  |   0
 .../{ => s390x}/asm/pv-icpt-vir-timing.S      |   0
 s390x/snippets/{ => s390x}/c/cstart.S         |   0
 s390x/snippets/{ => s390x}/c/flat.lds.S       |   0
 s390x/snippets/{ => s390x}/c/mvpg-snippet.c   |   0
 s390x/snippets/{ => s390x}/c/sie-dat.c        |   0
 s390x/snippets/{ => s390x}/c/sie-dat.h        |   0
 s390x/snippets/{ => s390x}/c/spec_ex.c        |   0
 s390x/snippets/{ => s390x}/c/stfle.c          |   0
 s390x/snippets/{ => s390x}/lib/snippet-exit.h |   0
 s390x/spec_ex-sie.c                           |  12 +-
 s390x/stfle-sie.c                             |  12 +-
 s390x/uv-host.c                               |   2 +-
 34 files changed, 144 insertions(+), 316 deletions(-)
 copy lib/s390x/{snippet.h => snippet-s390x.h} (62%)
 delete mode 100644 s390x/snippets/Makefile
 create mode 100644 s390x/snippets/s390x/Makefile
 rename s390x/snippets/{ => s390x}/asm/flat.lds.S (100%)
 rename s390x/snippets/{ => s390x}/asm/icpt-loop.S (100%)
 rename s390x/snippets/{ => s390x}/asm/loop.S (100%)
 rename s390x/snippets/{ => s390x}/asm/macros.S (100%)
 rename s390x/snippets/{ => s390x}/asm/pv-diag-288.S (100%)
 rename s390x/snippets/{ => s390x}/asm/pv-diag-308.S (100%)
 rename s390x/snippets/{ => s390x}/asm/pv-diag-500.S (100%)
 rename s390x/snippets/{ => s390x}/asm/pv-diag-yield.S (100%)
 rename s390x/snippets/{ => s390x}/asm/pv-icpt-112.S (100%)
 rename s390x/snippets/{ => s390x}/asm/pv-icpt-vir-timing.S (100%)
 rename s390x/snippets/{ => s390x}/c/cstart.S (100%)
 rename s390x/snippets/{ => s390x}/c/flat.lds.S (100%)
 rename s390x/snippets/{ => s390x}/c/mvpg-snippet.c (100%)
 rename s390x/snippets/{ => s390x}/c/sie-dat.c (100%)
 rename s390x/snippets/{ => s390x}/c/sie-dat.h (100%)
 rename s390x/snippets/{ => s390x}/c/spec_ex.c (100%)
 rename s390x/snippets/{ => s390x}/c/stfle.c (100%)
 rename s390x/snippets/{ => s390x}/lib/snippet-exit.h (100%)

diff --git a/.gitignore b/.gitignore
index 2168e013..209da04f 100644
--- a/.gitignore
+++ b/.gitignore
@@ -27,9 +27,9 @@ cscope.*
 /api/dirty-log
 /api/dirty-log-perf
 /s390x/*.bin
-/s390x/snippets/*/*.gbin
+/s390x/snippets/*/*/*.gbin
 /efi-tests/*
 /s390x/comm.key
-/s390x/snippets/*/*.hdr
-/s390x/snippets/*/*.*obj
+/s390x/snippets/*/*/*.hdr
+/s390x/snippets/*/*/*.*obj
 /s390x/**/*.lds
diff --git a/configure b/configure
index c54ec3b1..fee1dcf4 100755
--- a/configure
+++ b/configure
@@ -449,7 +449,7 @@ if test ! -e Makefile; then
     ln -sf "$srcdir/run_tests.sh"
 
     if [ -d "$srcdir/$testdir/snippets" ]; then
-        mkdir -p "$testdir/snippets/c" "$testdir/snippets/asm"
+        mkdir -p "$testdir/snippets/s390x/c" "$testdir/snippets/s390x/asm"
     fi
 
     echo "linking scripts..."
diff --git a/lib/s390x/snippet.h b/lib/s390x/snippet-s390x.h
similarity index 62%
copy from lib/s390x/snippet.h
copy to lib/s390x/snippet-s390x.h
index daea3274..634382b7 100644
--- a/lib/s390x/snippet.h
+++ b/lib/s390x/snippet-s390x.h
@@ -6,55 +6,36 @@
  * Author: Janosch Frank <frankja@linux.ibm.com>
  */
 
-#ifndef _S390X_SNIPPET_H_
-#define _S390X_SNIPPET_H_
+#ifndef _S390X_SNIPPET_S390X_H_
+#define _S390X_SNIPPET_S390X_H_
 
+#include <snippet.h>
 #include <sie.h>
 #include <uv.h>
 #include <asm/uv.h>
 
-/* This macro cuts down the length of the pointers to snippets */
-#define SNIPPET_NAME_START(type, file) \
-	_binary_s390x_snippets_##type##_##file##_gbin_start
-#define SNIPPET_NAME_END(type, file) \
-	_binary_s390x_snippets_##type##_##file##_gbin_end
+/* Secure execution is s390x only */
 #define SNIPPET_HDR_START(type, file) \
-	_binary_s390x_snippets_##type##_##file##_hdr_start
+	_binary_s390x_snippets_s390x_##type##_##file##_hdr_start
 #define SNIPPET_HDR_END(type, file) \
-	_binary_s390x_snippets_##type##_##file##_hdr_end
-
-
-/* Returns the length of the snippet */
-#define SNIPPET_LEN(type, file) \
-	((uintptr_t)SNIPPET_NAME_END(type, file) - (uintptr_t)SNIPPET_NAME_START(type, file))
+	_binary_s390x_snippets_s390x_##type##_##file##_hdr_end
 #define SNIPPET_HDR_LEN(type, file) \
 	((uintptr_t)SNIPPET_HDR_END(type, file) - (uintptr_t)SNIPPET_HDR_START(type, file))
 
-#define SNIPPET_DECLARE(type, file)				\
-	extern const char SNIPPET_NAME_START(type, file)[];	\
-	extern const char SNIPPET_NAME_END(type, file)[]
-
 #define SNIPPET_DECLARE_PV(type, file)				\
-	SNIPPET_DECLARE(type, file);				\
+	SNIPPET_DECLARE(s390x, type, file);			\
 	extern const char SNIPPET_HDR_START(type, file)[];	\
 	extern const char SNIPPET_HDR_END(type, file)[]
 
-#define SNIPPET_SETUP_PV(vm, type, file)			\
-do {								\
-	snippet_setup_guest(vm, true);				\
-	snippet_pv_init(vm,					\
-			SNIPPET_NAME_START(type, file),		\
-			SNIPPET_HDR_START(type, file),		\
-			SNIPPET_LEN(type, file),		\
-			SNIPPET_HDR_LEN(type, file),		\
-			0);					\
-} while (0)
-
-#define SNIPPET_SETUP(vm, type, file)				\
-do {								\
-	snippet_setup_guest(vm, false);				\
-	snippet_init(vm, SNIPPET_NAME_START(type, file),	\
-		     SNIPPET_LEN(type, file), 0);		\
+#define SNIPPET_SETUP_PV(vm, type, file)				\
+do {									\
+	snippet_s390x_setup_guest(vm, true);				\
+	snippet_s390x_pv_init(vm,					\
+			      SNIPPET_NAME_START(s390x, type, file),	\
+			      SNIPPET_HDR_START(type, file),		\
+			      SNIPPET_LEN(s390x, type, file),		\
+			      SNIPPET_HDR_LEN(type, file),		\
+			      0);					\
 } while (0)
 
 /*
@@ -64,22 +45,21 @@ do {								\
  */
 #define SNIPPET_PV_MIN_MEM_SIZE	(SZ_1M * 2200UL)
 
-#define SNIPPET_PV_TWEAK0	0x42UL
-#define SNIPPET_PV_TWEAK1	0UL
-#define SNIPPET_UNPACK_OFF	0
-
+#define SNIPPET_PV_TWEAK0		0x42UL
+#define SNIPPET_PV_TWEAK1		0UL
+#define SNIPPET_S390X_UNPACK_OFF	0
 
 /*
  * C snippet instructions start at 0x4000 due to the prefix and the
  * stack being before that. ASM snippets don't strictly need a stack
  * but keeping the starting address the same means less code.
  */
-#define SNIPPET_ENTRY_ADDR 0x4000
+#define SNIPPET_S390X_ENTRY_ADDR 0x4000
 
 /* Standard entry PSWs for snippets which can simply be copied into the guest PSW */
 static const struct psw snippet_psw = {
 	.mask = PSW_MASK_64,
-	.addr = SNIPPET_ENTRY_ADDR,
+	.addr = SNIPPET_S390X_ENTRY_ADDR,
 };
 
 /*
@@ -92,8 +72,8 @@ static const struct psw snippet_psw = {
  * @gbin_len: Length of the gbin data
  * @off: Offset from guest absolute 0x0 where snippet is copied to
  */
-static inline void snippet_init(struct vm_sie *vm, const char *gbin,
-				uint64_t gbin_len, uint64_t off)
+static inline void snippet_s390x_init(struct vm_sie *vm, const char *gbin,
+				      uint64_t gbin_len, uint64_t off)
 {
 	uint64_t mso = vm->sblk->mso;
 
@@ -110,7 +90,7 @@ static inline void snippet_init(struct vm_sie *vm, const char *gbin,
 	vm->sblk->ictl = ICTL_OPEREXC | ICTL_PINT;
 }
 
-static inline void reset_guest(struct vm_sie *vm)
+static inline void reset_guest_s390x(struct vm_sie *vm)
 {
 	vm->sblk->gpsw = snippet_psw;
 	vm->sblk->icptcode = 0;
@@ -128,15 +108,15 @@ static inline void reset_guest(struct vm_sie *vm)
  * @hdr_len: Length of the hdr data
  * @off: Offset from guest absolute 0x0 where snippet is copied to
  */
-static inline void snippet_pv_init(struct vm_sie *vm, const char *gbin,
-				   const char *hdr, uint64_t gbin_len,
-				   uint64_t hdr_len, uint64_t off)
+static inline void snippet_s390x_pv_init(struct vm_sie *vm, const char *gbin,
+					 const char *hdr, uint64_t gbin_len,
+					 uint64_t hdr_len, uint64_t off)
 {
 	uint64_t tweak[2] = {SNIPPET_PV_TWEAK0, SNIPPET_PV_TWEAK1};
 	uint64_t mso = vm->sblk->mso;
 	int i;
 
-	snippet_init(vm, gbin, gbin_len, off);
+	snippet_s390x_init(vm, gbin, gbin_len, off);
 
 	uv_create_guest(vm);
 	uv_set_se_hdr(vm->uv.vm_handle, (void *)hdr, hdr_len);
@@ -156,8 +136,8 @@ static inline void snippet_pv_init(struct vm_sie *vm, const char *gbin,
 }
 
 /* Allocates and sets up a snippet based guest */
-static inline void snippet_setup_guest_len(struct vm_sie *vm, bool is_pv,
-					   unsigned long len)
+static inline void snippet_s390x_setup_guest_len(struct vm_sie *vm, bool is_pv,
+						 unsigned long len)
 {
 	/* Guest sizes are specified in megabyte chunks */
 	assert(!(len & ~HPAGE_MASK));
@@ -179,13 +159,14 @@ static inline void snippet_setup_guest_len(struct vm_sie *vm, bool is_pv,
 }
 
 /* Allocates and sets up a snippet based guest */
-static inline void snippet_setup_guest(struct vm_sie *vm, bool is_pv)
+static inline void snippet_s390x_setup_guest(struct vm_sie *vm, bool is_pv)
 {
-	snippet_setup_guest_len(vm, is_pv, SZ_1M);
+	snippet_s390x_setup_guest_len(vm, is_pv, SZ_1M);
 }
 
-static inline void snippet_destroy_guest(struct vm_sie *vm)
+static inline void snippet_s390x_destroy_guest(struct vm_sie *vm)
 {
 	sie_guest_destroy(vm);
 }
+
 #endif
diff --git a/lib/s390x/snippet.h b/lib/s390x/snippet.h
index daea3274..07cd61ac 100644
--- a/lib/s390x/snippet.h
+++ b/lib/s390x/snippet.h
@@ -14,178 +14,23 @@
 #include <asm/uv.h>
 
 /* This macro cuts down the length of the pointers to snippets */
-#define SNIPPET_NAME_START(type, file) \
-	_binary_s390x_snippets_##type##_##file##_gbin_start
-#define SNIPPET_NAME_END(type, file) \
-	_binary_s390x_snippets_##type##_##file##_gbin_end
-#define SNIPPET_HDR_START(type, file) \
-	_binary_s390x_snippets_##type##_##file##_hdr_start
-#define SNIPPET_HDR_END(type, file) \
-	_binary_s390x_snippets_##type##_##file##_hdr_end
+#define SNIPPET_NAME_START(arch, type, file) \
+	_binary_s390x_snippets_##arch##_##type##_##file##_gbin_start
+#define SNIPPET_NAME_END(arch, type, file) \
+	_binary_s390x_snippets_##arch##_##type##_##file##_gbin_end
 
+#define SNIPPET_DECLARE(arch, type, file)				\
+	extern const char SNIPPET_NAME_START(arch, type, file)[];	\
+	extern const char SNIPPET_NAME_END(arch, type, file)[]
 
 /* Returns the length of the snippet */
-#define SNIPPET_LEN(type, file) \
-	((uintptr_t)SNIPPET_NAME_END(type, file) - (uintptr_t)SNIPPET_NAME_START(type, file))
-#define SNIPPET_HDR_LEN(type, file) \
-	((uintptr_t)SNIPPET_HDR_END(type, file) - (uintptr_t)SNIPPET_HDR_START(type, file))
+#define SNIPPET_LEN(arch, type, file) \
+	((uintptr_t)SNIPPET_NAME_END(arch, type, file) - (uintptr_t)SNIPPET_NAME_START(arch, type, file))
 
-#define SNIPPET_DECLARE(type, file)				\
-	extern const char SNIPPET_NAME_START(type, file)[];	\
-	extern const char SNIPPET_NAME_END(type, file)[]
-
-#define SNIPPET_DECLARE_PV(type, file)				\
-	SNIPPET_DECLARE(type, file);				\
-	extern const char SNIPPET_HDR_START(type, file)[];	\
-	extern const char SNIPPET_HDR_END(type, file)[]
-
-#define SNIPPET_SETUP_PV(vm, type, file)			\
-do {								\
-	snippet_setup_guest(vm, true);				\
-	snippet_pv_init(vm,					\
-			SNIPPET_NAME_START(type, file),		\
-			SNIPPET_HDR_START(type, file),		\
-			SNIPPET_LEN(type, file),		\
-			SNIPPET_HDR_LEN(type, file),		\
-			0);					\
+#define SNIPPET_SETUP(vm, arch, type, file)				\
+do {									\
+	snippet_##arch##_setup_guest(vm, false);			\
+	snippet_##arch##_init(vm, SNIPPET_NAME_START(arch, type, file),	\
+			      SNIPPET_LEN(arch, type, file), 0);	\
 } while (0)
-
-#define SNIPPET_SETUP(vm, type, file)				\
-do {								\
-	snippet_setup_guest(vm, false);				\
-	snippet_init(vm, SNIPPET_NAME_START(type, file),	\
-		     SNIPPET_LEN(type, file), 0);		\
-} while (0)
-
-/*
- * Some of the UV memory needs to be allocated with >31 bit
- * addresses which means we need a lot more memory than other
- * tests.
- */
-#define SNIPPET_PV_MIN_MEM_SIZE	(SZ_1M * 2200UL)
-
-#define SNIPPET_PV_TWEAK0	0x42UL
-#define SNIPPET_PV_TWEAK1	0UL
-#define SNIPPET_UNPACK_OFF	0
-
-
-/*
- * C snippet instructions start at 0x4000 due to the prefix and the
- * stack being before that. ASM snippets don't strictly need a stack
- * but keeping the starting address the same means less code.
- */
-#define SNIPPET_ENTRY_ADDR 0x4000
-
-/* Standard entry PSWs for snippets which can simply be copied into the guest PSW */
-static const struct psw snippet_psw = {
-	.mask = PSW_MASK_64,
-	.addr = SNIPPET_ENTRY_ADDR,
-};
-
-/*
- * Sets up a snippet guest on top of an existing and initialized SIE
- * vm struct.
- * Once this function has finished without errors the guest can be started.
- *
- * @vm: VM that this function will populated, has to be initialized already
- * @gbin: Snippet gbin data pointer
- * @gbin_len: Length of the gbin data
- * @off: Offset from guest absolute 0x0 where snippet is copied to
- */
-static inline void snippet_init(struct vm_sie *vm, const char *gbin,
-				uint64_t gbin_len, uint64_t off)
-{
-	uint64_t mso = vm->sblk->mso;
-
-	/* Copy test image to guest memory */
-	memcpy((void *)mso + off, gbin, gbin_len);
-
-	/* Setup guest PSW */
-	vm->sblk->gpsw = snippet_psw;
-
-	/*
-	 * We want to exit on PGM exceptions so we don't need
-	 * exception handlers in the guest.
-	 */
-	vm->sblk->ictl = ICTL_OPEREXC | ICTL_PINT;
-}
-
-static inline void reset_guest(struct vm_sie *vm)
-{
-	vm->sblk->gpsw = snippet_psw;
-	vm->sblk->icptcode = 0;
-}
-
-/*
- * Sets up a snippet UV/PV guest on top of an existing and initialized
- * SIE vm struct.
- * Once this function has finished without errors the guest can be started.
- *
- * @vm: VM that this function will populated, has to be initialized already
- * @gbin: Snippet gbin data pointer
- * @hdr: Snippet SE header data pointer
- * @gbin_len: Length of the gbin data
- * @hdr_len: Length of the hdr data
- * @off: Offset from guest absolute 0x0 where snippet is copied to
- */
-static inline void snippet_pv_init(struct vm_sie *vm, const char *gbin,
-				   const char *hdr, uint64_t gbin_len,
-				   uint64_t hdr_len, uint64_t off)
-{
-	uint64_t tweak[2] = {SNIPPET_PV_TWEAK0, SNIPPET_PV_TWEAK1};
-	uint64_t mso = vm->sblk->mso;
-	int i;
-
-	snippet_init(vm, gbin, gbin_len, off);
-
-	uv_create_guest(vm);
-	uv_set_se_hdr(vm->uv.vm_handle, (void *)hdr, hdr_len);
-
-	/* Unpack works on guest addresses so we only need off */
-	uv_unpack(vm, off, gbin_len, tweak[0]);
-	uv_verify_load(vm);
-
-	/*
-	 * Manually import:
-	 * - lowcore 0x0 - 0x1000 (asm)
-	 * - stack 0x3000 (C)
-	 */
-	for (i = 0; i < 4; i++) {
-		uv_import(vm->uv.vm_handle, mso + PAGE_SIZE * i);
-	}
-}
-
-/* Allocates and sets up a snippet based guest */
-static inline void snippet_setup_guest_len(struct vm_sie *vm, bool is_pv,
-					   unsigned long len)
-{
-	/* Guest sizes are specified in megabyte chunks */
-	assert(!(len & ~HPAGE_MASK));
-
-	/* Initialize the vm struct and allocate control blocks */
-	sie_guest_create(vm, len);
-
-	if (is_pv) {
-		/* FMT4 needs a ESCA */
-		sie_guest_sca_create(vm);
-
-		/*
-		 * Initialize UV and setup the address spaces needed
-		 * to run a PV guest.
-		 */
-		uv_init();
-		uv_setup_asces();
-	}
-}
-
-/* Allocates and sets up a snippet based guest */
-static inline void snippet_setup_guest(struct vm_sie *vm, bool is_pv)
-{
-	snippet_setup_guest_len(vm, is_pv, SZ_1M);
-}
-
-static inline void snippet_destroy_guest(struct vm_sie *vm)
-{
-	sie_guest_destroy(vm);
-}
 #endif
diff --git a/lib/s390x/uv.c b/lib/s390x/uv.c
index 82a80d65..1801ed85 100644
--- a/lib/s390x/uv.c
+++ b/lib/s390x/uv.c
@@ -18,7 +18,7 @@
 #include <asm/uv.h>
 #include <uv.h>
 #include <sie.h>
-#include <snippet.h>
+#include <snippet-s390x.h>
 
 static struct uv_cb_qui uvcb_qui = {
 	.header.cmd = UVC_CMD_QUI,
diff --git a/s390x/Makefile b/s390x/Makefile
index 97ed0b47..24d8adb9 100644
--- a/s390x/Makefile
+++ b/s390x/Makefile
@@ -129,26 +129,28 @@ FLATLIBS = $(libcflat)
 
 # Snippets
 SNIPPET_DIR = $(TEST_DIR)/snippets
+SNIPPET_DIR_S390X = $(TEST_DIR)/snippets/s390x
 SNIPPET_SRC_DIR = $(SRCDIR)/s390x/snippets
-snippet_asmlib = $(SNIPPET_DIR)/c/cstart.o
+SNIPPET_SRC_DIR_S390X = $(SNIPPET_SRC_DIR)/s390x
+snippet_asmlib = $(SNIPPET_DIR_S390X)/c/cstart.o
 snippet_lib = $(snippet_asmlib) lib/auxinfo.o
-include $(SNIPPET_SRC_DIR)/Makefile
+include $(SNIPPET_SRC_DIR_S390X)/Makefile
 
-# perquisites (=guests) for the snippet hosts.
-# $(TEST_DIR)/<snippet-host>.elf: snippets = $(SNIPPET_DIR)/<c/asm>/<snippet>.gbin
-$(TEST_DIR)/mvpg-sie.elf: snippets = $(SNIPPET_DIR)/c/mvpg-snippet.gbin
-$(TEST_DIR)/sie-dat.elf: snippets = $(SNIPPET_DIR)/c/sie-dat.gbin
-$(TEST_DIR)/spec_ex-sie.elf: snippets = $(SNIPPET_DIR)/c/spec_ex.gbin
-$(TEST_DIR)/stfle-sie.elf: snippets = $(SNIPPET_DIR)/c/stfle.gbin
+# prerequisites (=guests) for the snippet hosts.
+# $(TEST_DIR)/<snippet-host>.elf: snippets = $(SNIPPET_DIR)/s390x/<c/asm>/<snippet>.gbin
+$(TEST_DIR)/mvpg-sie.elf: snippets = $(SNIPPET_DIR_S390X)/c/mvpg-snippet.gbin
+$(TEST_DIR)/sie-dat.elf: snippets = $(SNIPPET_DIR_S390X)/c/sie-dat.gbin
+$(TEST_DIR)/spec_ex-sie.elf: snippets = $(SNIPPET_DIR_S390X)/c/spec_ex.gbin
+$(TEST_DIR)/stfle-sie.elf: snippets = $(SNIPPET_DIR_S390X)/c/stfle.gbin
 
-$(TEST_DIR)/pv-diags.elf: pv-snippets += $(SNIPPET_DIR)/asm/pv-diag-yield.gbin
-$(TEST_DIR)/pv-diags.elf: pv-snippets += $(SNIPPET_DIR)/asm/pv-diag-288.gbin
-$(TEST_DIR)/pv-diags.elf: pv-snippets += $(SNIPPET_DIR)/asm/pv-diag-500.gbin
-$(TEST_DIR)/pv-icptcode.elf: pv-snippets += $(SNIPPET_DIR)/asm/pv-icpt-112.gbin
-$(TEST_DIR)/pv-icptcode.elf: pv-snippets += $(SNIPPET_DIR)/asm/icpt-loop.gbin
-$(TEST_DIR)/pv-icptcode.elf: pv-snippets += $(SNIPPET_DIR)/asm/loop.gbin
-$(TEST_DIR)/pv-icptcode.elf: pv-snippets += $(SNIPPET_DIR)/asm/pv-icpt-vir-timing.gbin
-$(TEST_DIR)/pv-ipl.elf: pv-snippets += $(SNIPPET_DIR)/asm/pv-diag-308.gbin
+$(TEST_DIR)/pv-diags.elf: pv-snippets += $(SNIPPET_DIR_S390X)/asm/pv-diag-yield.gbin
+$(TEST_DIR)/pv-diags.elf: pv-snippets += $(SNIPPET_DIR_S390X)/asm/pv-diag-288.gbin
+$(TEST_DIR)/pv-diags.elf: pv-snippets += $(SNIPPET_DIR_S390X)/asm/pv-diag-500.gbin
+$(TEST_DIR)/pv-icptcode.elf: pv-snippets += $(SNIPPET_DIR_S390X)/asm/pv-icpt-112.gbin
+$(TEST_DIR)/pv-icptcode.elf: pv-snippets += $(SNIPPET_DIR_S390X)/asm/icpt-loop.gbin
+$(TEST_DIR)/pv-icptcode.elf: pv-snippets += $(SNIPPET_DIR_S390X)/asm/loop.gbin
+$(TEST_DIR)/pv-icptcode.elf: pv-snippets += $(SNIPPET_DIR_S390X)/asm/pv-icpt-vir-timing.gbin
+$(TEST_DIR)/pv-ipl.elf: pv-snippets += $(SNIPPET_DIR_S390X)/asm/pv-diag-308.gbin
 
 # Add PV tests and snippets if GEN_SE_HEADER is set
 ifneq ($(GEN_SE_HEADER),)
@@ -213,7 +215,7 @@ else
 	GENPROTIMG_PCF := 0x000000e0
 endif
 
-$(TEST_DIR)/selftest.pv.bin: $(SRCDIR)/s390x/selftest.parmfile
+$(patsubst %.parmfile,%.pv.bin,$(wildcard s390x/*.parmfile)): %.pv.bin: %.parmfile
 %.pv.bin: %.bin $(HOST_KEY_DOCUMENT) $(comm-key)
 	$(eval parmfile_args = $(if $(filter %.parmfile,$^),--parmfile $(filter %.parmfile,$^),))
 	$(GENPROTIMG) $(GENPROTIMG_DEFAULT_ARGS) --host-key-document $(HOST_KEY_DOCUMENT) $(GENPROTIMG_COMM_OPTION) $(comm-key) --x-pcf $(GENPROTIMG_PCF) $(parmfile_args) --image $(filter %.bin,$^) -o $@
@@ -222,7 +224,7 @@ $(snippet_asmlib): $$(patsubst %.o,%.S,$$@) $(asm-offsets)
 	$(CC) $(CFLAGS) -c -nostdlib -o $@ $<
 
 
-arch_clean: asm_offsets_clean snippet_clean
+arch_clean: asm_offsets_clean snippet_clean_s390x
 	$(RM) $(TEST_DIR)/*.{o,elf,bin,lds} $(TEST_DIR)/.*.d lib/s390x/.*.d $(comm-key)
 
 generated-files = $(asm-offsets)
diff --git a/s390x/mvpg-sie.c b/s390x/mvpg-sie.c
index debbea57..420189e8 100644
--- a/s390x/mvpg-sie.c
+++ b/s390x/mvpg-sie.c
@@ -19,7 +19,7 @@
 #include <alloc_page.h>
 #include <sclp.h>
 #include <sie.h>
-#include <snippet.h>
+#include <snippet-s390x.h>
 
 static struct vm_sie vm;
 
@@ -83,15 +83,15 @@ static void test_mvpg(void)
 
 static void setup_guest(void)
 {
-	SNIPPET_DECLARE(c, mvpg_snippet);
+	SNIPPET_DECLARE(s390x, c, mvpg_snippet);
 	pgd_t *root;
 
 	setup_vm();
 	root = get_primary_page_root();
 
-	snippet_setup_guest(&vm, false);
-	snippet_init(&vm, SNIPPET_NAME_START(c, mvpg_snippet),
-		     SNIPPET_LEN(c, mvpg_snippet), SNIPPET_UNPACK_OFF);
+	snippet_s390x_setup_guest(&vm, false);
+	snippet_s390x_init(&vm, SNIPPET_NAME_START(s390x, c, mvpg_snippet),
+			   SNIPPET_LEN(s390x, c, mvpg_snippet), SNIPPET_S390X_UNPACK_OFF);
 
 	/* Enable MVPG interpretation as we want to test KVM and not ourselves */
 	vm.sblk->eca = ECA_MVPGI;
@@ -116,7 +116,7 @@ int main(void)
 	setup_guest();
 	test_mvpg();
 	test_mvpg_pei();
-	snippet_destroy_guest(&vm);
+	snippet_s390x_destroy_guest(&vm);
 
 done:
 	report_prefix_pop();
diff --git a/s390x/pv-diags.c b/s390x/pv-diags.c
index 0e61d07a..800fb30c 100644
--- a/s390x/pv-diags.c
+++ b/s390x/pv-diags.c
@@ -8,7 +8,7 @@
  *  Janosch Frank <frankja@linux.ibm.com>
  */
 #include <libcflat.h>
-#include <snippet.h>
+#include <snippet-s390x.h>
 #include <sie-icpt.h>
 #include <sie.h>
 #include <sclp.h>
@@ -131,11 +131,11 @@ int main(void)
 		goto done;
 
 	uv_setup_asces();
-	snippet_setup_guest(&vm, true);
+	snippet_s390x_setup_guest(&vm, true);
 	test_diag_yield();
 	test_diag_288();
 	test_diag_500();
-	snippet_destroy_guest(&vm);
+	snippet_s390x_destroy_guest(&vm);
 
 done:
 	report_prefix_pop();
diff --git a/s390x/pv-icptcode.c b/s390x/pv-icptcode.c
index 12aabd3a..82e8ee56 100644
--- a/s390x/pv-icptcode.c
+++ b/s390x/pv-icptcode.c
@@ -12,7 +12,7 @@
 #include <sie.h>
 #include <smp.h>
 #include <sclp.h>
-#include <snippet.h>
+#include <snippet-s390x.h>
 #include <sie-icpt.h>
 #include <asm/facility.h>
 #include <asm/barrier.h>
@@ -141,7 +141,7 @@ static void test_validity_handle_not_in_config(void)
 
 	/* Destroy the second vm, since we don't need it for further tests */
 	uv_destroy_guest(&vm2);
-	snippet_destroy_guest(&vm2);
+	snippet_s390x_destroy_guest(&vm2);
 
 	uv_destroy_guest(&vm);
 	report_prefix_pop();
@@ -317,14 +317,14 @@ int main(void)
 	if (!uv_host_requirement_checks())
 		goto done;
 
-	snippet_setup_guest(&vm, true);
+	snippet_s390x_setup_guest(&vm, true);
 	test_icpt_112();
 	test_validity_asce();
 	test_validity_seid();
 	test_validity_handle_not_in_config();
 	test_validity_already_running();
 	test_validity_timing();
-	snippet_destroy_guest(&vm);
+	snippet_s390x_destroy_guest(&vm);
 
 done:
 	report_prefix_pop();
diff --git a/s390x/pv-ipl.c b/s390x/pv-ipl.c
index e53abc04..479173c0 100644
--- a/s390x/pv-ipl.c
+++ b/s390x/pv-ipl.c
@@ -10,7 +10,7 @@
 #include <libcflat.h>
 #include <sie.h>
 #include <sclp.h>
-#include <snippet.h>
+#include <snippet-s390x.h>
 #include <sie-icpt.h>
 #include <asm/facility.h>
 #include <asm/uv.h>
@@ -126,10 +126,10 @@ int main(void)
 	if (!uv_host_requirement_checks())
 		goto done;
 
-	snippet_setup_guest(&vm, true);
+	snippet_s390x_setup_guest(&vm, true);
 	test_diag_308(0);
 	test_diag_308(1);
-	snippet_destroy_guest(&vm);
+	snippet_s390x_destroy_guest(&vm);
 
 done:
 	report_prefix_pop();
diff --git a/s390x/sie-dat.c b/s390x/sie-dat.c
index 4aff4128..3a005cef 100644
--- a/s390x/sie-dat.c
+++ b/s390x/sie-dat.c
@@ -16,9 +16,9 @@
 #include <alloc_page.h>
 #include <sclp.h>
 #include <sie.h>
-#include <snippet.h>
+#include <snippet-s390x.h>
 #include <snippet-exit.h>
-#include "snippets/c/sie-dat.h"
+#include "snippets/s390x/c/sie-dat.h"
 
 static struct vm_sie vm;
 static pgd_t *guest_root;
@@ -63,14 +63,14 @@ static void test_sie_dat(void)
 
 static void setup_guest(void)
 {
-	SNIPPET_DECLARE(c, sie_dat);
+	SNIPPET_DECLARE(s390x, c, sie_dat);
 	uint64_t guest_max_addr;
 	pgd_t *root;
 
 	setup_vm();
 	root = get_primary_page_root();
 
-	snippet_setup_guest(&vm, false);
+	snippet_s390x_setup_guest(&vm, false);
 
 	/* allocate a region-1 table */
 	guest_root = pgd_alloc_one();
@@ -86,8 +86,8 @@ static void setup_guest(void)
 	/* set up the guest asce */
 	vm.save_area.guest.asce = __pa(guest_root) | ASCE_DT_REGION1 | REGION_TABLE_LENGTH;
 
-	snippet_init(&vm, SNIPPET_NAME_START(c, sie_dat),
-		     SNIPPET_LEN(c, sie_dat), SNIPPET_UNPACK_OFF);
+	snippet_s390x_init(&vm, SNIPPET_NAME_START(s390x, c, sie_dat),
+			   SNIPPET_LEN(s390x, c, sie_dat), SNIPPET_S390X_UNPACK_OFF);
 }
 
 int main(void)
@@ -100,7 +100,7 @@ int main(void)
 
 	setup_guest();
 	test_sie_dat();
-	snippet_destroy_guest(&vm);
+	snippet_s390x_destroy_guest(&vm);
 
 done:
 	report_prefix_pop();
diff --git a/s390x/snippets/Makefile b/s390x/snippets/Makefile
deleted file mode 100644
index 5db4ba41..00000000
--- a/s390x/snippets/Makefile
+++ /dev/null
@@ -1,35 +0,0 @@
-# the asm/c snippets %.o have additional generated files as dependencies
-$(SNIPPET_DIR)/asm/%.o: $(SNIPPET_SRC_DIR)/asm/%.S $(asm-offsets)
-	$(CC) $(CFLAGS) -c -nostdlib -o $@ $<
-
-$(SNIPPET_DIR)/c/%.o: SNIPPET_INCLUDE := $(SNIPPET_SRC_DIR)/lib
-$(SNIPPET_DIR)/c/%.o: $(SNIPPET_SRC_DIR)/c/%.c $(asm-offsets)
-	$(CC) $(CFLAGS) -c -nostdlib -o $@ $<
-
-$(SNIPPET_DIR)/asm/%.elf: $(SNIPPET_DIR)/asm/%.o $(SNIPPET_DIR)/asm/flat.lds
-	$(CC) $(LDFLAGS) -o $@ -T $(SNIPPET_DIR)/asm/flat.lds $<
-
-$(SNIPPET_DIR)/asm/%.gbin: $(SNIPPET_DIR)/asm/%.elf
-	$(OBJCOPY) -O binary -j ".rodata" -j ".lowcore" -j ".text" -j ".data" -j ".bss" --set-section-flags .bss=alloc,load,contents $< $@
-	truncate -s '%4096' $@
-
-$(SNIPPET_DIR)/c/%.elf: $(SNIPPET_DIR)/c/%.o $(snippet_lib) $(FLATLIBS) $(SNIPPET_DIR)/c/flat.lds
-	$(CC) $(LDFLAGS) -o $@ -T $(SNIPPET_DIR)/c/flat.lds $< $(snippet_lib) $(FLATLIBS)
-
-$(SNIPPET_DIR)/c/%.gbin: $(SNIPPET_DIR)/c/%.elf
-	$(OBJCOPY) -O binary -j ".rodata" -j ".lowcore" -j ".text" -j ".data" -j ".bss" --set-section-flags .bss=alloc,load,contents $< $@
-	truncate -s '%4096' $@
-
-%.hdr: %.gbin $(HOST_KEY_DOCUMENT)
-	$(GEN_SE_HEADER) -k $(HOST_KEY_DOCUMENT) -c $<,0x0,0x00000000000000420000000000000000 --psw-addr 0x4000 -o $@
-
-.SECONDARY:
-%.gobj: %.gbin
-	$(OBJCOPY) -I binary -O elf64-s390 -B "s390:64-bit" $< $@
-
-.SECONDARY:
-%.hdr.obj: %.hdr
-	$(OBJCOPY) -I binary -O elf64-s390 -B "s390:64-bit" $< $@
-
-snippet_clean:
-	$(RM) $(SNIPPET_DIR)/*/*.{o,elf,*bin,*obj,hdr,lds} $(SNIPPET_DIR)/asm/.*.d
diff --git a/s390x/snippets/s390x/Makefile b/s390x/snippets/s390x/Makefile
new file mode 100644
index 00000000..0a7dbadd
--- /dev/null
+++ b/s390x/snippets/s390x/Makefile
@@ -0,0 +1,35 @@
+# the asm/c snippets %.o have additional generated files as dependencies
+$(SNIPPET_DIR_S390X)/asm/%.o: $(SNIPPET_SRC_DIR_S390X)/asm/%.S $(asm-offsets)
+	$(CC) $(CFLAGS) -c -nostdlib -o $@ $<
+
+$(SNIPPET_DIR_S390X)/c/%.o: SNIPPET_INCLUDE := $(SNIPPET_SRC_DIR_S390X)/lib
+$(SNIPPET_DIR_S390X)/c/%.o: $(SNIPPET_SRC_DIR_S390X)/c/%.c $(asm-offsets)
+	$(CC) $(CFLAGS) -c -nostdlib -o $@ $<
+
+$(SNIPPET_DIR_S390X)/asm/%.elf: $(SNIPPET_DIR_S390X)/asm/%.o $(SNIPPET_DIR_S390X)/asm/flat.lds
+	$(CC) $(LDFLAGS) -o $@ -T $(SNIPPET_DIR_S390X)/asm/flat.lds $<
+
+$(SNIPPET_DIR_S390X)/asm/%.gbin: $(SNIPPET_DIR_S390X)/asm/%.elf
+	$(OBJCOPY) -O binary -j ".rodata" -j ".lowcore" -j ".text" -j ".data" -j ".bss" --set-section-flags .bss=alloc,load,contents $< $@
+	truncate -s '%4096' $@
+
+$(SNIPPET_DIR_S390X)/c/%.elf: $(SNIPPET_DIR_S390X)/c/%.o $(snippet_lib) $(FLATLIBS) $(SNIPPET_DIR_S390X)/c/flat.lds
+	$(CC) $(LDFLAGS) -o $@ -T $(SNIPPET_DIR_S390X)/c/flat.lds $< $(snippet_lib) $(FLATLIBS)
+
+$(SNIPPET_DIR_S390X)/c/%.gbin: $(SNIPPET_DIR_S390X)/c/%.elf
+	$(OBJCOPY) -O binary -j ".rodata" -j ".lowcore" -j ".text" -j ".data" -j ".bss" --set-section-flags .bss=alloc,load,contents $< $@
+	truncate -s '%4096' $@
+
+%.hdr: %.gbin $(HOST_KEY_DOCUMENT)
+	$(GEN_SE_HEADER) -k $(HOST_KEY_DOCUMENT) -c $<,0x0,0x00000000000000420000000000000000 --psw-addr 0x4000 -o $@
+
+.SECONDARY:
+%.gobj: %.gbin
+	$(OBJCOPY) -I binary -O elf64-s390 -B "s390:64-bit" $< $@
+
+.SECONDARY:
+%.hdr.obj: %.hdr
+	$(OBJCOPY) -I binary -O elf64-s390 -B "s390:64-bit" $< $@
+
+snippet_clean_s390x:
+	$(RM) $(SNIPPET_DIR_S390X)/*/*.{o,elf,*bin,*obj,hdr,lds} $(SNIPPET_DIR_S390X)/asm/.*.d
diff --git a/s390x/snippets/asm/flat.lds.S b/s390x/snippets/s390x/asm/flat.lds.S
similarity index 100%
rename from s390x/snippets/asm/flat.lds.S
rename to s390x/snippets/s390x/asm/flat.lds.S
diff --git a/s390x/snippets/asm/icpt-loop.S b/s390x/snippets/s390x/asm/icpt-loop.S
similarity index 100%
rename from s390x/snippets/asm/icpt-loop.S
rename to s390x/snippets/s390x/asm/icpt-loop.S
diff --git a/s390x/snippets/asm/loop.S b/s390x/snippets/s390x/asm/loop.S
similarity index 100%
rename from s390x/snippets/asm/loop.S
rename to s390x/snippets/s390x/asm/loop.S
diff --git a/s390x/snippets/asm/macros.S b/s390x/snippets/s390x/asm/macros.S
similarity index 100%
rename from s390x/snippets/asm/macros.S
rename to s390x/snippets/s390x/asm/macros.S
diff --git a/s390x/snippets/asm/pv-diag-288.S b/s390x/snippets/s390x/asm/pv-diag-288.S
similarity index 100%
rename from s390x/snippets/asm/pv-diag-288.S
rename to s390x/snippets/s390x/asm/pv-diag-288.S
diff --git a/s390x/snippets/asm/pv-diag-308.S b/s390x/snippets/s390x/asm/pv-diag-308.S
similarity index 100%
rename from s390x/snippets/asm/pv-diag-308.S
rename to s390x/snippets/s390x/asm/pv-diag-308.S
diff --git a/s390x/snippets/asm/pv-diag-500.S b/s390x/snippets/s390x/asm/pv-diag-500.S
similarity index 100%
rename from s390x/snippets/asm/pv-diag-500.S
rename to s390x/snippets/s390x/asm/pv-diag-500.S
diff --git a/s390x/snippets/asm/pv-diag-yield.S b/s390x/snippets/s390x/asm/pv-diag-yield.S
similarity index 100%
rename from s390x/snippets/asm/pv-diag-yield.S
rename to s390x/snippets/s390x/asm/pv-diag-yield.S
diff --git a/s390x/snippets/asm/pv-icpt-112.S b/s390x/snippets/s390x/asm/pv-icpt-112.S
similarity index 100%
rename from s390x/snippets/asm/pv-icpt-112.S
rename to s390x/snippets/s390x/asm/pv-icpt-112.S
diff --git a/s390x/snippets/asm/pv-icpt-vir-timing.S b/s390x/snippets/s390x/asm/pv-icpt-vir-timing.S
similarity index 100%
rename from s390x/snippets/asm/pv-icpt-vir-timing.S
rename to s390x/snippets/s390x/asm/pv-icpt-vir-timing.S
diff --git a/s390x/snippets/c/cstart.S b/s390x/snippets/s390x/c/cstart.S
similarity index 100%
rename from s390x/snippets/c/cstart.S
rename to s390x/snippets/s390x/c/cstart.S
diff --git a/s390x/snippets/c/flat.lds.S b/s390x/snippets/s390x/c/flat.lds.S
similarity index 100%
rename from s390x/snippets/c/flat.lds.S
rename to s390x/snippets/s390x/c/flat.lds.S
diff --git a/s390x/snippets/c/mvpg-snippet.c b/s390x/snippets/s390x/c/mvpg-snippet.c
similarity index 100%
rename from s390x/snippets/c/mvpg-snippet.c
rename to s390x/snippets/s390x/c/mvpg-snippet.c
diff --git a/s390x/snippets/c/sie-dat.c b/s390x/snippets/s390x/c/sie-dat.c
similarity index 100%
rename from s390x/snippets/c/sie-dat.c
rename to s390x/snippets/s390x/c/sie-dat.c
diff --git a/s390x/snippets/c/sie-dat.h b/s390x/snippets/s390x/c/sie-dat.h
similarity index 100%
rename from s390x/snippets/c/sie-dat.h
rename to s390x/snippets/s390x/c/sie-dat.h
diff --git a/s390x/snippets/c/spec_ex.c b/s390x/snippets/s390x/c/spec_ex.c
similarity index 100%
rename from s390x/snippets/c/spec_ex.c
rename to s390x/snippets/s390x/c/spec_ex.c
diff --git a/s390x/snippets/c/stfle.c b/s390x/snippets/s390x/c/stfle.c
similarity index 100%
rename from s390x/snippets/c/stfle.c
rename to s390x/snippets/s390x/c/stfle.c
diff --git a/s390x/snippets/lib/snippet-exit.h b/s390x/snippets/s390x/lib/snippet-exit.h
similarity index 100%
rename from s390x/snippets/lib/snippet-exit.h
rename to s390x/snippets/s390x/lib/snippet-exit.h
diff --git a/s390x/spec_ex-sie.c b/s390x/spec_ex-sie.c
index 790f057c..7642342b 100644
--- a/s390x/spec_ex-sie.c
+++ b/s390x/spec_ex-sie.c
@@ -13,7 +13,7 @@
 #include <asm/arch_def.h>
 #include <alloc_page.h>
 #include <sie.h>
-#include <snippet.h>
+#include <snippet-s390x.h>
 #include <hardware.h>
 
 static struct vm_sie vm;
@@ -21,8 +21,8 @@ static bool strict;
 
 static void setup_guest(void)
 {
-	SNIPPET_DECLARE(c, spec_ex);
-	SNIPPET_SETUP(&vm, c, spec_ex);
+	SNIPPET_DECLARE(s390x, c, spec_ex);
+	SNIPPET_SETUP(&vm, s390x, c, spec_ex);
 }
 
 static void test_spec_ex_sie(void)
@@ -33,7 +33,7 @@ static void test_spec_ex_sie(void)
 
 	report_prefix_push("SIE spec ex interpretation");
 	report_prefix_push("off");
-	reset_guest(&vm);
+	reset_guest_s390x(&vm);
 	sie(&vm);
 	/* interpretation off -> initial exception must cause interception */
 	report(vm.sblk->icptcode == ICPT_PROGI
@@ -44,7 +44,7 @@ static void test_spec_ex_sie(void)
 
 	report_prefix_push("on");
 	vm.sblk->ecb |= ECB_SPECI;
-	reset_guest(&vm);
+	reset_guest_s390x(&vm);
 	sie(&vm);
 	/* interpretation on -> configuration dependent if initial exception causes
 	 * interception, but invalid new program PSW must
@@ -60,7 +60,7 @@ static void test_spec_ex_sie(void)
 	else
 		report_info("Did not interpret initial exception");
 
-	snippet_destroy_guest(&vm);
+	snippet_s390x_destroy_guest(&vm);
 	report_prefix_pop();
 	report_prefix_pop();
 }
diff --git a/s390x/stfle-sie.c b/s390x/stfle-sie.c
index 5c6bfbb7..464041f6 100644
--- a/s390x/stfle-sie.c
+++ b/s390x/stfle-sie.c
@@ -8,7 +8,7 @@
 #include <stdlib.h>
 #include <asm/facility.h>
 #include <asm/time.h>
-#include <snippet.h>
+#include <snippet-s390x.h>
 #include <snippet-exit.h>
 #include <alloc_page.h>
 #include <sclp.h>
@@ -20,12 +20,12 @@ static prng_state prng_s;
 
 static void setup_guest(void)
 {
-	SNIPPET_DECLARE(c, stfle);
+	SNIPPET_DECLARE(s390x, c, stfle);
 
 	setup_vm();
 	fac = alloc_pages_flags(0, AREA_DMA31);
 
-	SNIPPET_SETUP(&vm, c, stfle);
+	SNIPPET_SETUP(&vm, s390x, c, stfle);
 }
 
 struct guest_stfle_res {
@@ -39,7 +39,7 @@ static struct guest_stfle_res run_guest(void)
 	uint64_t guest_stfle_addr;
 	uint64_t reg;
 
-	reset_guest(&vm);
+	reset_guest_s390x(&vm);
 	sie(&vm);
 	assert(snippet_is_force_exit_value(&vm));
 	guest_stfle_addr = snippet_get_force_exit_value(&vm);
@@ -97,7 +97,7 @@ static void test_stfle_format_2(void)
 static void test_no_stfle_format(int format)
 {
 	report_prefix_pushf("no-stfle");
-	reset_guest(&vm);
+	reset_guest_s390x(&vm);
 	vm.sblk->fac = (uint32_t)(uint64_t)fac | format;
 	sie_expect_validity(&vm);
 	sie(&vm);
@@ -193,7 +193,7 @@ int main(int argc, char **argv)
 	test_no_stfle_format(3);
 	report_prefix_pop();
 
-	snippet_destroy_guest(&vm);
+	snippet_s390x_destroy_guest(&vm);
 out:
 	return report_summary();
 }
diff --git a/s390x/uv-host.c b/s390x/uv-host.c
index 55b46446..3524277c 100644
--- a/s390x/uv-host.c
+++ b/s390x/uv-host.c
@@ -15,7 +15,7 @@
 #include <sclp.h>
 #include <smp.h>
 #include <uv.h>
-#include <snippet.h>
+#include <snippet-s390x.h>
 #include <mmu.h>
 #include <asm/page.h>
 #include <asm/pgtable.h>
-- 
2.53.0

