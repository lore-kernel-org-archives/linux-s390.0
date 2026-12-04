Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386264;
	b=VaFFSEgdjYrPaEenQlcByv9PHyYGZHhU9S2PByhe+tiIxLCcchvPtRKKmQy3LApTHC4I
	 uFapWaoAjU3IrKbuLv/bUpGs+l/L+6hsIAL09r0AACMW/324tdca1pnHumzw3cUEq/0UU
	 5d7PFgoDhCB9iYqWZD3IE4oTi2/nqraiSFq4yN0TG1lI7/esermHji3CuICspHe8qZ36z
	 sWQz6HFyRLXDAkXmPHfI+Kv/0D6mebQogvLz4eh+9whqHbZKPDM2oibCyzpyIdiSS9BUE
	 N8sVN2G7iA2cJn/D+2Odws4m3/kKcMD25SIqiWemhuYkzW4cYNQyxNu9T+igLLMI8XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UHGDchc9D1qJzzDAtF3ishRQoeFuCCusHc92lK+7uUY=;
	b=b16bGR8GJhOCww1T8XlUTKP6ryl3ruAFibp8YUqCLzBva3k5Vi+v0u+RdWz0b7d9uB+f
	 9kbWHwYZdXakiwNZAAoTpg4R3IIp9kxfytzKI4kGHlr+NAOVElv7eZcio5sTX7mdDbxYy
	 P4GJ3SEXUvVe/O4MyatlyfqmlzZMNSxRaDGOaPDO5qHQVB8YMkB6sRaDYYy0j+SZdIfwM
	 OuQC9UVTkZfNSLvOg4ijp6+XqVwstUvKGaMhBeXjPgAaf7/ICrh33CjocrWDs0MzG7I95
	 T2IyPgpIB+FqjQHTqQsWb6Nf2aLc5Cab9mwc5H7ZR5p+ilNI+Os5zV5AtuI3ibzMIPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=epNNqBaQ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3293F606A330;
	Fri,  4 Dec 2026 12:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3293F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=epNNqBaQ
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BZ6mx367764;
	Fri, 4 Dec 2026 12:10:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=UHGDch
	c9D1qJzzDAtF3ishRQoeFuCCusHc92lK+7uUY=; b=epNNqBaQbMHLxqzNjmQfBK
	bxNVLTiFmedaVfoGrQnwM28i8TUxIuOlRzQmZdCLTECr5BmeND4C/58kmsx8iGdm
	fGp6mArKrNT1INvdJrXduuu5KeUL5MXbC8LLq9pO+mnr5fEKUYU7AE6NjIhHR8yX
	HOProRsyCyd8q09EIcvPH67k7NRQVWywrfrJlCTrjM8rtav/fxeCGyfCcIQukMUD
	8henQ5ezOCWSlKvd9WExwhkZHas6H5ztAj41VuLL2DJHL1cWDEFpLGxVyx4ejYlr
	F7bDNerhM9GAC1RmSbfBTOa2xJ6Hn5htWLXpaVToEAyaSaGOgRC/BQ+9gWxjq0Fg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgcsfx3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:25 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJLQs3436015;
	Fri, 4 Dec 2026 12:10:25 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa5t6u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:25 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4C9V6I17302152
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:09:31 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AF33B58056;
	Fri,  4 Dec 2026 12:10:23 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3EF1858050;
	Fri,  4 Dec 2026 12:10:19 +0000 (GMT)
Received: from a46lp21.lnxne.boe (unknown [9.87.84.240])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 12:10:19 +0000 (GMT)
From: Andreas Grapentin <gra@linux.ibm.com>
Date: Fri, 04 Dec 2026 13:09:18 +0100
Subject: [PATCH 06/10] s390: Rename CIF_MCCK_GUEST to CIF_MCCK_SIE
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-host-irq-v1-6-a8387ee8a380@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
In-Reply-To: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
To: Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
        Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        James Clark <james.clark@linaro.org>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
        Andreas Grapentin <gra@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4305; i=gra@linux.ibm.com;
 h=from:subject:message-id; bh=OaPivHKvfzF/1VyVQLi9Z3NX6oAvYgPLYqmEdrU0coM=;
 b=owEBbQKS/ZANAwAKAXUg1t0k8konAcsmYgBrEq2E7jwLPGgSUEWU608B1jfAVLkFewjSQr+6y
 AvhtwHfC42JAjMEAAEKAB0WIQRrKkreGscL2VvlPix1INbdJPJKJwUCaxKthAAKCRB1INbdJPJK
 J4AMD/9IeOgxY40yA4IVBnD90vyE1QcZaRha9lG7uDDgQbX6t45HTjC9e3Tffk1C0itFRxaUasO
 G8r4YpWZ/db+/xditrvthgerqHfZJ8vmQBKPBIChK+TZsdQ3nhgosq1DBl45xlb2OhNNR0O1w21
 ujWKWcr5oVsv8XtXKZeY4N85hNrkwClFG4ngqIX7ubZAnIIH8S1VD6rp31kRCulY8830QWEEC0D
 Nxu2WiywWZxiDH98f0DD5tyQJ8AE24feo3F2x2sz2Clnnk5flpOYqqP6cOknegKrMrQF+DxzcqR
 fOn1aGQ2eYQQXGwEm84k3I9nodSG9Zt1Bg1eXR8ntSy0eEPSmYGS6O9W/e4LqIHYUzVO/RWc4zB
 PZbo81AJOSPWx5TGlpXP9fWf38+kTkmYODnpvyWjZ5BvTHHwleMXfKn8Au8MScdciEDHz8MtLJy
 +F1+3jI65o+couNUOKwpIBXCWsiSQ2Fb8HCTa1sJcP2sEHEtyl5i/cGLWsihrBV4HXFRtCVDODR
 8D+wA20CyTbBMmswYqjYaM7bnfr2/TbmYijIHsXZl2s+2aKq5wUgTqV4Lpm5kpvW56bUzySmbnO
 2oeIJ/4mzAvfKVn1KitTZoiHUU+RoiEvZ8i4AZAB5qCtuwx4t7BfxChD7kWfSdZwW2PddHiA42h
 5v8Bm+HSXr/QE8g==
X-Developer-Key: i=gra@linux.ibm.com; a=openpgp;
 fpr=3B910193D094AA78FD974A04D8BFC37DD553D93F
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: _uZxuQi_Cw8-3ErB7m31CewGFLUHaiFY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX6Oud1BMSsP/L
 M64j/fKIQlxZdzwtwN/tTcQUjJ8J93gAXbChU/s22+nZyA5MQThNEl/rVfYREPYW4a2oIgt1iuC
 X8NuPPn0kjOW4fB8lX7BSNa+eoQJYaR2U1W2sRCuPQgNlL7jgZjdEuUKgQKXB4PebUcNZZjLbPc
 amGufiM+woL065k7B+ouc3S2f2KE9ejTmnZOJd7ll1treFsSrNQWP6UBj3mtXGfOsKwtKgmHy78
 wCbuESGVly8vAmY+9S2kvnJmy+Ga/Oqqz4j8DXb0za6UaGCkiRLlb6DI7S/BUD/Mslb2roXBw2G
 XqAlI6zIZeM1OgZAcplSmIwwCIqDfSR3yX1QsKSDYVBQL3KRhVOtW5DQaAL1urrDMegwn3nhe5p
 tMJaroKqOKiD+ZduvRcpehr1yCyVSOZflk+ohKkhdIU0RoxVzH62o3fy10f65WhEhgptE0WwAjO
 EZcLvSh/WJWG9hfz1yQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX5QJh8Xxqjcxs
 fxs5c1f2qLwx1iLqBXFl9dz4fkDNyyOm3r702Tdwf9HMa+pOXh7pPdTE4q7qSv374c4dIuZFTTi
 yjM9XNpqSMHpySN0JgN6qGzAtZ5QOz0=
X-Authority-Analysis: v=2.4 cv=AdkkjHXG c=1 sm=1 tr=0 ts=6b12adb2 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=SPo7wEOmtw6_fhzL3a0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: YGsgXfhRIi-vUacQ1ylUGlTSgpciJEOt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 suspectscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040048

From: Steffen Eiden <seiden@linux.ibm.com>

This change is a preparation for introducing CIF_MCCK_SAE as a new type
of guest for which MCCKs can be forwarded, so specify the guest type
explicitly in the name.

Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
Acked-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/processor.h |  4 ++--
 arch/s390/kernel/entry.S          |  2 +-
 arch/s390/kernel/nmi.c            | 14 +++++++-------
 3 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/arch/s390/include/asm/processor.h b/arch/s390/include/asm/processor.h
index 9434c76c25b8..757b0b56d50c 100644
--- a/arch/s390/include/asm/processor.h
+++ b/arch/s390/include/asm/processor.h
@@ -15,11 +15,11 @@
 #include <linux/bits.h>
 
 #define CIF_ENABLED_WAIT	5	/* in enabled wait state */
-#define CIF_MCCK_GUEST		6	/* machine check happening in guest */
+#define CIF_MCCK_SIE		6	/* machine check happening in SIE guest */
 #define CIF_DEDICATED_CPU	7	/* this CPU is dedicated */
 
 #define _CIF_ENABLED_WAIT	BIT(CIF_ENABLED_WAIT)
-#define _CIF_MCCK_GUEST		BIT(CIF_MCCK_GUEST)
+#define _CIF_MCCK_SIE		BIT(CIF_MCCK_SIE)
 #define _CIF_DEDICATED_CPU	BIT(CIF_DEDICATED_CPU)
 
 #define RESTART_FLAG_CTLREGS	_AC(1 << 0, U)
diff --git a/arch/s390/kernel/entry.S b/arch/s390/kernel/entry.S
index bee1083ff214..b53193deff93 100644
--- a/arch/s390/kernel/entry.S
+++ b/arch/s390/kernel/entry.S
@@ -545,7 +545,7 @@ SYM_CODE_START(mcck_int_handler)
 	larl	%r14,.Lsie_leave
 	clgrjhe	%r9,%r14, 4f
 	lg	%r10,__LC_PCPU(%r13)
-	oi	__PCPU_FLAGS+7(%r10), _CIF_MCCK_GUEST
+	oi	__PCPU_FLAGS+7(%r10),_CIF_MCCK_SIE
 4:	BPENTER	__SF_SIE_FLAGS(%r15),_TIF_ISOLATE_BP_GUEST
 	SIEEXIT __SF_SIE_CONTROL(%r15),%r13
 #endif
diff --git a/arch/s390/kernel/nmi.c b/arch/s390/kernel/nmi.c
index 56a15edc65d7..5ff85bb01d94 100644
--- a/arch/s390/kernel/nmi.c
+++ b/arch/s390/kernel/nmi.c
@@ -302,7 +302,7 @@ static bool notrace nmi_registers_valid(union mci mci)
 	 * appropriate actions. The host vector or FPU values have been
 	 * saved by KVM and will be restored by KVM.
 	 */
-	if (!mci.vr && !test_cpu_flag(CIF_MCCK_GUEST))
+	if (!mci.vr && !test_cpu_flag(CIF_MCCK_SIE))
 		return false;
 	if (!mci.ar)
 		return false;
@@ -319,7 +319,7 @@ static bool notrace nmi_registers_valid(union mci mci)
 	 * KVM and are not affected.
 	 */
 	cr2.reg = get_lowcore()->cregs_save_area[2];
-	if (cr2.gse && !mci.gs && !test_cpu_flag(CIF_MCCK_GUEST))
+	if (cr2.gse && !mci.gs && !test_cpu_flag(CIF_MCCK_SIE))
 		return false;
 	if (!mci.ms || !mci.pm || !mci.ia)
 		return false;
@@ -386,7 +386,7 @@ void notrace s390_do_machine_check(struct pt_regs *regs)
 	 * including Delayed Access Exception into the guest
 	 * instead of damaging the host if they happen in the guest.
 	 */
-	if (mci.pd && !test_cpu_flag(CIF_MCCK_GUEST)) {
+	if (mci.pd && !test_cpu_flag(CIF_MCCK_SIE)) {
 		if (mci.b) {
 			/* Processing backup -> verify if we can survive this */
 			u64 z_mcic, o_mcic, t_mcic;
@@ -437,7 +437,7 @@ void notrace s390_do_machine_check(struct pt_regs *regs)
 	 * Backup the machine check's info if it happens when the guest
 	 * is running.
 	 */
-	if (test_cpu_flag(CIF_MCCK_GUEST))
+	if (test_cpu_flag(CIF_MCCK_SIE))
 		s390_backup_mcck_info(regs);
 
 	if (mci.cd) {
@@ -456,7 +456,7 @@ void notrace s390_do_machine_check(struct pt_regs *regs)
 	 * Reinject storage related machine checks into the guest if they
 	 * happen when the guest is running.
 	 */
-	if (!test_cpu_flag(CIF_MCCK_GUEST)) {
+	if (!test_cpu_flag(CIF_MCCK_SIE)) {
 		/* Storage error uncorrected */
 		if (mci.se)
 			s390_handle_damage();
@@ -484,12 +484,12 @@ void notrace s390_do_machine_check(struct pt_regs *regs)
 	 * because they refer to host conditions only.
 	 */
 	mcck_dam_code = (mci.val & MCIC_SUBCLASS_MASK);
-	if (test_cpu_flag(CIF_MCCK_GUEST) &&
+	if (test_cpu_flag(CIF_MCCK_SIE) &&
 	(mcck_dam_code & MCCK_CODE_NO_GUEST) != mcck_dam_code) {
 		/* Set sie return code for host's later handling */
 		((struct stack_frame *)regs->gprs[15])->sie_return = SIE64_RETURN_MCCK;
 	}
-	clear_cpu_flag(CIF_MCCK_GUEST);
+	clear_cpu_flag(CIF_MCCK_SIE);
 
 	if (mcck_pending)
 		schedule_mcck_handler();

-- 
2.55.0

