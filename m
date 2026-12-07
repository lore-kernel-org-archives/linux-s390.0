Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655730;
	b=FXsZ+mu7fcenXHEn6hQOofT2UwJqfOt9CQW6nWwzFIusAx6g+OjH8z5GMs7xCD+Fb3pi
	 6Dt/I43UYaCzAAwRSSm3wy5d/qdDf9T1wN4jEKeaGKD2A1hqMShTKfLZk8mhggI8ra55t
	 X780dUFtNnZPlQk0Su6lP3MOJg9ht0RKrZnfpr9pqwm4+vtvDMPsgJkKtK/nnbCPTbzbm
	 GcVVYtug6mYSAdMNobHATCGbLpE1gMPu8zE3W4GfdukbuYYph/8qLyG6cbKv/k/SNyoq2
	 +rcLjt4XFgZAYHFaN+50q1rIxf7kkQm1MPZnOS0hfNxQKsUhS1s707UlsFQZlnWQMWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655730;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gK7AzzYN688GSAOeT5GJ6r9p4ZlMftyJ11UeRvNa8IE=;
	b=X/5kxJq4UjGFaFwr3wq6NqvARs7HeXgJlgoTiQ3f82K9YV6x9k8JLXBiqrkCXVyxpVs+
	 djfW+rdRZ+yMMxRBV080DZjYDlRI7hUqicn8zHL5jp1dwdH2Ta0wMOeOddRhtZumhLse7
	 bcfkkKZiRk53wuCNS2vzOUMH3BHSfwHxi0c20M4t8Vszh3yBZr3XoCehnVdYEaa9cLxR6
	 /tY4PrnBXQv39uUYgjs1UobG/G2cPtPiIdEuJAcfKeSpob1lldBZUlSRm0IjXrPLX9oBc
	 zvLdh7+zDKR3d+6zfPUtU/pKwQPEu5VuHIFBVw5CRY0AysdkQX2h2YQEmj4MBclMrpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K6E1LNw6;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B0B606A33D;
	Mon,  7 Dec 2026 15:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B0B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K6E1LNw6
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUQLD1898769;
	Mon, 7 Dec 2026 15:02:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=gK7AzzYN688GSAOeT
	5GJ6r9p4ZlMftyJ11UeRvNa8IE=; b=K6E1LNw6TqLtW4VEhXy+K7EPWKCmzy8+Z
	SPaAZdaNhcyJU+eHNPVbomsDrf+GCx3BGcNHZ7bptK4cTCL0NFx0O00HmwPhTwyX
	vPZtee5cELfXp6jpwMYeu6JVty74OaDrpf9nvzbf/9BCK7+qTlwJ8Mpdq6g4xYdI
	cNyVm9BBzTqPENzpoenFhmECzMsu22jnvT2UNXn8fY2fhHYexcgSmCPdC1VT2emK
	LCpdqLUoEX/HUBfIWpwKwZ6uRc1zrBSnRzozE5/rDprBbjL62zdWSBdFOHjcnU/d
	OQFNEwr5GF460iOfoJXQ8j5pc2DbByumDCU4qBaTVBWgaKfwu4jfg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c9erv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:02:03 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EGCwM2278211;
	Mon, 7 Dec 2026 15:02:02 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpnvq6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:02:02 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F21Jf7865276
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:02:01 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ECE7058065;
	Mon,  7 Dec 2026 15:02:00 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 954795805D;
	Mon,  7 Dec 2026 15:01:59 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:59 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 19/19] s390/execmem: Select ARCH_HAS_EXECMEM_ROX
Date: Mon,  7 Dec 2026 16:01:27 +0100
Message-ID: <20261207150127.1701117-20-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207150127.1701117-1-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b16ca6b cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=Cc9lAAbCpZYkKRCogA0A:9
X-Proofpoint-ORIG-GUID: Krgp3WDGF7kbz-JC2ILfCTd9mH5exwlG
X-Proofpoint-GUID: Krgp3WDGF7kbz-JC2ILfCTd9mH5exwlG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX5dAWI2ZRB1PM
 ix6srmF8XNfYKapSPxeLRag308KpQs92u4Rrhdsug9OlSAtPwClwmuFTwZkf0Kxu4Rs+qORni+2
 FjqES1AekNgsRjCjJNqKhQa/PxZqNAE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX5mIYLxt0mkBt
 fVWX+FQpshHhX1qIkJJ5gMWg0+xfHimqtjr8pGPcx5L6W2Exl/6NDG6zDizovtWbyVg2SphcdX0
 hOH9YCg2ZXBEqaZSTEcyRRESascdppnqSMmk6RFWMaxZWJ/+WQbsKiY8JaZGvEd0TNaq39NILmI
 1sYizzFM/mvgjYBWGKLUfJSUn9V6/pLlHrkBELqNf7AfZYdBl+Q+ODZDH/KROrajFZtJ9sAj0ed
 dFrsHMC/xs4dtdA+SSfyGeC4P/qyhXRqbFPd0gaXsfLWDIQOTuQ7CRUkGwrS2p9unFTSPFfopvF
 zayD/1RIBdtaz+Q+XgVOApa5qUmmsqVPCGo1h9zHR7Uno0wh9np1IVgXM1kscB9F9pTOBX/D2ti
 4sW6R5dUQa623LsZM5GnYgGuRwIsCLgZah5kX2LxOL0p8ZC9PeXsg05YkrRNe/eeuwXwwkxS37c
 r8VATOi45f31YBLDYwg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

Select ARCH_HAS_EXECMEM_ROX and use the execmem ROX cache for module
text, kprobes and ftrace allocations if EDAT1 is available. This allows
executable memory in the module area to be mapped with large read-only
pages.

Add the required execmem_fill_trapping_insns(), which fills memory with
invalid opcodes.

Define the EXECMEM_BPF and EXECMEM_MODULE_DATA ranges explicitly, since
they need writable memory and must not use the ROX cache.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/Kconfig   |  1 +
 arch/s390/mm/init.c | 39 +++++++++++++++++++++++++++++++++++----
 2 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
index 04b401e9b680..da468b01d6b6 100644
--- a/arch/s390/Kconfig
+++ b/arch/s390/Kconfig
@@ -97,6 +97,7 @@ config S390
 	select ARCH_HAS_DEVMEM_IS_ALLOWED
 	select ARCH_HAS_DMA_OPS if PCI
 	select ARCH_HAS_ELF_RANDOMIZE
+	select ARCH_HAS_EXECMEM_ROX if STRICT_MODULE_RWX || STRICT_KERNEL_RWX
 	select ARCH_HAS_FORCE_DMA_UNENCRYPTED
 	select ARCH_HAS_FORTIFY_SOURCE
 	select ARCH_HAS_GCOV_PROFILE_ALL
diff --git a/arch/s390/mm/init.c b/arch/s390/mm/init.c
index 0cac76ddb700..139ca6461fc8 100644
--- a/arch/s390/mm/init.c
+++ b/arch/s390/mm/init.c
@@ -312,39 +312,70 @@ void arch_remove_memory(u64 start, u64 size, struct vmem_altmap *altmap)
 #ifdef CONFIG_EXECMEM
 static struct execmem_info execmem_info __ro_after_init;
 
+#ifdef CONFIG_ARCH_HAS_EXECMEM_ROX
+void execmem_fill_trapping_insns(void *ptr, size_t size)
+{
+	memset(ptr, 0, size);
+}
+#endif
+
 struct execmem_info __init *execmem_arch_setup(void)
 {
 	unsigned long module_load_offset = 0;
+	enum execmem_range_flags flags;
 	unsigned long start;
+	pgprot_t pgprot;
 
 	if (kaslr_enabled())
 		module_load_offset = get_random_u32_inclusive(1, 1024) * PAGE_SIZE;
 
 	start = MODULES_VADDR + module_load_offset;
 
+	if (IS_ENABLED(CONFIG_ARCH_HAS_EXECMEM_ROX) && cpu_has_edat1()) {
+		pgprot = PAGE_KERNEL_ROX;
+		flags = EXECMEM_KASAN_SHADOW | EXECMEM_ROX_CACHE;
+	} else {
+		pgprot = PAGE_KERNEL;
+		flags = EXECMEM_KASAN_SHADOW;
+	}
+
 	execmem_info = (struct execmem_info){
 		.ranges = {
 			[EXECMEM_DEFAULT] = {
-				.flags	= EXECMEM_KASAN_SHADOW,
+				.flags	= flags,
 				.start	= start,
 				.end	= MODULES_END,
-				.pgprot	= PAGE_KERNEL,
+				.pgprot	= pgprot,
 				.alignment = MODULE_ALIGN,
 			},
 			[EXECMEM_KPROBES] = {
-				.flags	= EXECMEM_KASAN_SHADOW,
+				.flags	= flags,
 				.start	= start,
 				.end	= MODULES_END,
 				.pgprot	= PAGE_KERNEL_ROX,
 				.alignment = MODULE_ALIGN,
 			},
 			[EXECMEM_FTRACE] = {
-				.flags	= EXECMEM_KASAN_SHADOW,
+				.flags	= flags,
 				.start	= start,
 				.end	= MODULES_END,
 				.pgprot	= PAGE_KERNEL_ROX,
 				.alignment = MODULE_ALIGN,
 			},
+			[EXECMEM_BPF] = {
+				.flags	= EXECMEM_KASAN_SHADOW,
+				.start	= start,
+				.end	= MODULES_END,
+				.pgprot	= PAGE_KERNEL,
+				.alignment = MODULE_ALIGN,
+			},
+			[EXECMEM_MODULE_DATA] = {
+				.flags	= EXECMEM_KASAN_SHADOW,
+				.start	= start,
+				.end	= MODULES_END,
+				.pgprot	= PAGE_KERNEL,
+				.alignment = MODULE_ALIGN,
+			},
 		},
 	};
 
-- 
2.53.0

