Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581790;
	b=tXPWtgotiL4fOoC9bDYYOKwVk5g9FsR3w7Pb8rr9heRELlVzEGgijaJWMeHKyiL5TSA5
	 NVlZPzaMa4mka3oPLiqGtegex4j51v8pkyqhkOR1rtg/8ZHpayyrZseuqP5R4vBYqa7Ql
	 4dLNIia9ufShAsUUHzUWihvFAmFpDRREjz46P0cYXi4Lao+k8226rP5vScbhDaVGUHAXE
	 q8B1QDD+hUvh7AlbHEjTFJH7ZaTAyzcAEI0H/hmrFBvwE3m9akRjvEyb83mAf5Il5/mt9
	 Ll/PoknSPwMD+XZh/9fzM9DCcB7+0jKGMkDfIyRyF+4cGfiD6Q6lTjZ4L1Ei8TvRGIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gK7AzzYN688GSAOeT5GJ6r9p4ZlMftyJ11UeRvNa8IE=;
	b=W0OvSzc1j8HpgMpOntH2dM3rHhq4TjgwOGr4Hg3jh1alJz15+eVH3DykN6ra87rGJrWl
	 bPWvgQ9x2UMFZWThfcMfd3IWc24P2cC5r7bdeLAMAd8obAcmMIloP05NIxzXlVy9fpOyE
	 1t/7HH4N7EdrK2W5JbZbNHAMKgvFxcUCXgmKAl5VOhwhGeXcce1M/22kFx7tSSQLX+wZO
	 6vJ7+GmpAiPl6lQQxMmkuIF3w20x6zbZK/sMM0eTsck/T/qCxZdNzx5rkCWPHrK9Xq5dO
	 zVdrSJ5Bpbni2K/npMpSowzvUhRryZuj7KTf2ogR8V+IJILW719GjHw8mT/wDR1WOuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E6aRM40S;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A57B606A68A;
	Sun,  6 Dec 2026 18:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A57B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E6aRM40S
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H09eq015898;
	Sun, 6 Dec 2026 18:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=gK7AzzYN688GSAOeT
	5GJ6r9p4ZlMftyJ11UeRvNa8IE=; b=E6aRM40STniuqbCa5k/94L4hngJhhPph2
	U5FWmOStvVvwkRbw6VZSt2bgCZf761h07GsT3h7JSVu1GCS2nzIJkOkZogmGsQ5k
	Y8rXChRiR8ykSc6UZAQsLcE0ykIsTh6Rne/jlZCS9oYlk/BDdZaH36EnuS6uk0q2
	jKaBADAA9CsQo1oZHzizEQk0DGGpK6XLeYpmwXJaFtkDNgXE7hgTk9LUkfbz+Wrs
	pLyCUv1rMBksoMYBrlmwgUlX7hAY7O9MuNtoPK617HYJPT2b38c/o3xnY/lR4w6C
	Y+I5kVhTZaGnSf86BMIZSrKVeuwSRvtZfTlu9u9qwP18UnZhO/r2w==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca42webb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:48 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnYSt120768;
	Sun, 6 Dec 2026 18:29:47 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gt678-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:47 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITkBV32834196
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:46 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C98755805E;
	Sun,  6 Dec 2026 18:29:46 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 66C3058052;
	Sun,  6 Dec 2026 18:29:45 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:45 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 20/20] s390/execmem: Select ARCH_HAS_EXECMEM_ROX
Date: Sun,  6 Dec 2026 19:28:50 +0100
Message-ID: <20261206182850.1758673-21-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206182850.1758673-1-hca@linux.ibm.com>
References: <20261206182850.1758673-1-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX6fBv54iVetJP
 LoVh3fh7VT5ILTb5xhxejR80rpAw45pDyc6PXFnFk/Y4sTSj2E65GKf2ozo92VKqXlivMra1k5q
 b4i26H9+ZEVNlgo4IQ/2ntky2xBmp4+HFL6ruitidJU9KBdSP/y8JDEIvNMk2r9/6iOKjXvWXCb
 Ttdou2rAmX3zABDFCaZj2abN91GUidJKUmOo8OYjIFAjM1LVzEuvLtnq8Wlqheo/Jx1JAUK5Lmj
 AxAytC63cb5Yn1CuRsiZST/Mhp5ZUfCMffFis4GJqDMOho1+XeEZKcMj1gG6rAw7FpCoB28H/Jy
 7M9vn+3eDqupzdVhVKUq6QqqYe+i+BNaZItWDD32z/CP85wbNSeF15doCTWOG0oN7UEZvHejqXJ
 /ZJusMXtntV/dXHVy6uXsLcpdTBad3wg0G80DXq4s+co7ua8wRQms0OGeYx+Q4u8S3SdvTXg9T8
 V54gFNFvPakqhmYFDgQ==
X-Proofpoint-GUID: 8W06W0_sJ_-BT8ok699zXPydAo8M9Qj_
X-Proofpoint-ORIG-GUID: 8W06W0_sJ_-BT8ok699zXPydAo8M9Qj_
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b15a99c cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=Cc9lAAbCpZYkKRCogA0A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX6wAz1xPkhvyu
 vVDxSJHlI0UkFmJ36F80iUn/Jcwfvwbz7VweKMUImyrD5wmErIYm3dyrwZJBy8bvfc/BXPXyDOH
 /x2ms+ZVyQzav32fkQW5KkAn3n4PTPs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060051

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

