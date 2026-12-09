Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823662;
	b=zK5FAm8/XR+1NJIXOwAfXiZOQN5mM47YusnMAQW81luff40vhJop4N1Qo4NPjYfOib8k
	 xaRDJoNlsR8d6vnIu5wjDD8tGXXGMSVBEe1q2aKUhJBhpMT4lTc9tnYJO14js4FEjNzlR
	 tpo55aYEJs+H9bgzgQIXraNuUkzxhDXnE3pXIB8lDgn0mG2tRvyGyzgMYBCGuCNhe3GTX
	 Pks0iv3gP2R+SdZcnJgtBm3KR+s6KYK2v/PYZUY63g0f1eqK5JKDNS81xAWv1N0XM98uT
	 rnhVjPoxR7ExMb1E2KZNeabB0bJwKHIoMfnq/8ToLB/LbVi4I/k9BQrhKNMuVlqU65A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823662;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6jkdRIS2/OH+na7q2M56M/qVCvFywbKIAhUx+7mqDqw=;
	b=NFLA+Pv9eHDQfDjAhrdvleW9ScewlzCkb1pg/iwr77wGrN/fA5lbt3VYnjwtm+sZk6eS
	 +byNwatsA0TfIf6Hlx2+gCC9ypU2GtAgktfHap6+XARbqxtHuvmx8i6G3vuT/kHV/oUuM
	 hY5sTd1wanFrhsK4g/Y3a84qjEBOmNwjo824nkdwIEsHT7JBHI2DMAKIXtNKzyPKFNFyU
	 vAEalDN8Zh1+fxJVKqpKI6ufTMHDetf1jxVsAeIpI9NWVHngXWASOga1UowM5krt89j+j
	 qMWXBNGxmjCDix+zXHdntKCTNFJVDaBQ2ibpX3Rs9VnFfWr1NF2c5e3e15cNIES1N6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OsyoHZ4n;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0C2606A33B;
	Wed,  9 Dec 2026 13:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0C2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OsyoHZ4n
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUmRw1845407;
	Wed, 9 Dec 2026 13:40:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=6jkdRIS2/OH+na7q2M56M/qVCvFywbKIAhUx+7mqD
	qw=; b=OsyoHZ4ngRxwipTx5qzp1aCxTJErzgKBWf6Fsd/0dWfV+61WQKqU7JG+J
	s2CXJ6wFqJJeA/ZN3KWqwefEpc9Gv+nx/LqKTjcX8JuyZ6/jkaF8nDWfAiPnq2uO
	oOdIam7UN91anh5FB/wV+O0c0JdCt41uUtPzaXvv8nNVOawPN8sqkoG0laWNR5Cl
	l3fPF4EUaHcdgI94eZBLMadSUnMddapsGRb16wIkO1oWqSsVhvNUDtcXnDzWp1CL
	o2NRr2bUb/hVJu9t2r9PTvyO6fpQODxcD2mlo44zI+nLdz9vIZbCT7iTcBqJDCfC
	RDCq8KLuElmMNHDQVhNge704unc0g==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9quuy5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 13:40:59 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYYrN2820380;
	Wed, 9 Dec 2026 13:40:58 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee285fr5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 13:40:58 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9Devg223331442
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 13:40:57 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3B57358050;
	Wed,  9 Dec 2026 13:40:57 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B34C758045;
	Wed,  9 Dec 2026 13:40:54 +0000 (GMT)
Received: from b35lp69.lnxne.boe (unknown [9.87.84.240])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 13:40:54 +0000 (GMT)
From: Christian Borntraeger <borntraeger@linux.ibm.com>
To: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>
Subject: [PATCH v2 1/1] s390/perf: Do not dereference cpum_sf sample register
Date: Wed,  9 Dec 2026 14:40:53 +0100
Message-ID: <20261209134053.231684-1-borntraeger@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-GUID: jeaiwJtDa--zOWrUbmcJrTyTO65_eN19
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX7EswF3ZDrbt1
 nSEcDNrZydOAIYY3qAIArQEpqn2OeovcSdqvFAEAK3WGCVdDJtBcHy1fmKsY3VOIs5h0UH15res
 7szIYAkSyaeQAkwQ8+gbRvU4nlXWP7XO1jrB53hyDC616BMgVlDfA5OHqeI2RUN07Zw/MmZe1Pb
 m5zXFyVgcWKBSB6XEVlp+wGp8TGEN9toXG4YGJrL6UplFECsNXu2t+jHQ8KnBaGhCQcWYpccmqV
 SUrALRZ7s/MSoram50JxV8qxcsEmIIibtkNKeMbH6vjfQkWQuKNe282mHXcmSeHA8GfNB5qOSrG
 R+4/hEa6+4wiJCRZAdNAFNhlrMFqd985kA+rx3P20gb+lB0dZd0cCU6ULurwzzpARQ4W6J+7Tes
 ypgVZkrRxSfzVpV9WclsWwD0LIGKEfxvC3gz+H4aa4hKqz9zwE4gRI7IHc+ENBN2rlCa25/+xRT
 RIt+6sJ6o1xSPMy0Zrg==
X-Proofpoint-ORIG-GUID: jeaiwJtDa--zOWrUbmcJrTyTO65_eN19
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXwoaNyiGXaebX
 cwTY6pINW9EP19+xYa6GNC4ovG7BSht5oyg7mjqjKw2LAomu2Dlh9MO6Estz1kiXeazRfTW+bay
 HYmWx9M5T0a1EpDVOvxRWaDAR1OMYwQ=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b195a6b cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=aeZmZVR4ij56KnJn8rwA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050

Hardware sampling creates a fake pt_regs structure for hardware samples.
Those samples only contain the PSW and interrupt information, registers
like r15 are 0. The code does not use the sde_regs->in_guest information
and, therefore, a host sample at sie_exit is considered a guest sample
and perf_arch_instruction_pointer uses r15 to find the sie_block, which
is now a NULL pointer. This will either dereference lowcore memory or
for debug kernels crash.

Reuse the perf_arch_misc_flags() detection logic of hardware samples
to detect that case.

Fixes: 8c069ff4bd60 ("s390/perf: add support for the CPU-Measurement Sampling Facility")
Reviewed-by: Hendrik Brueckner <brueckner@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 arch/s390/kernel/perf_event.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/arch/s390/kernel/perf_event.c b/arch/s390/kernel/perf_event.c
index 606750bae508d..afe3cf5f1ebed 100644
--- a/arch/s390/kernel/perf_event.c
+++ b/arch/s390/kernel/perf_event.c
@@ -23,6 +23,17 @@
 #include <asm/sysinfo.h>
 #include <asm/unwind.h>
 
+/*
+ * The cpum_sf PMU passes pt_regs built from a sample-data entry, see
+ * perf_push_sample(). Only the PSW is valid, gprs[15] is zero.
+ */
+static bool is_cpum_sf_sample(struct pt_regs *regs)
+{
+	if (regs->int_code != 0x1407 || regs->int_parm != CPU_MF_INT_SF_PRA)
+		return false;
+	return !regs->gprs[15];
+}
+
 static struct kvm_s390_sie_block *sie_block(struct pt_regs *regs)
 {
 	struct stack_frame *stack = (struct stack_frame *) regs->gprs[15];
@@ -35,7 +46,7 @@ static struct kvm_s390_sie_block *sie_block(struct pt_regs *regs)
 
 static bool is_in_guest(struct pt_regs *regs)
 {
-	if (user_mode(regs))
+	if (user_mode(regs) || is_cpum_sf_sample(regs))
 		return false;
 #if IS_ENABLED(CONFIG_KVM)
 	return instruction_pointer(regs) == (unsigned long) &sie_exit;
@@ -83,13 +94,8 @@ static unsigned long perf_misc_flags_sf(struct pt_regs *regs)
 
 unsigned long perf_arch_misc_flags(struct pt_regs *regs)
 {
-	/* Check if the cpum_sf PMU has created the pt_regs structure.
-	 * In this case, perf misc flags can be easily extracted.  Otherwise,
-	 * do regular checks on the pt_regs content.
-	 */
-	if (regs->int_code == 0x1407 && regs->int_parm == CPU_MF_INT_SF_PRA)
-		if (!regs->gprs[15])
-			return perf_misc_flags_sf(regs);
+	if (is_cpum_sf_sample(regs))
+		return perf_misc_flags_sf(regs);
 
 	if (is_in_guest(regs))
 		return perf_misc_guest_flags(regs);
-- 
2.53.0

