Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294040;
	b=xQEYmIQBTqCoLGSOyC3uOzWp29OBZ56V38lLzFb5CQOAp785oKxXoaxWMlT/umriT+8I
	 1oVjRe29O3iVlRfjR2b0e1o8MGwzOWT6mOCJfzzgwjJorCkpV+EC5OtIAdYyaDB5mDuiw
	 Yy+PasZFFhnS7UVUmOIxZTolcemQvbcyRysUslc4WllfKTFtXjZChC9qO0HyKHf5dj1Z9
	 CCWEDYzeS/YkGWS+ZFQkA6IqJxQYAe3PuPy6dfIbOo2RIF02f1MPKceooCxbfIUV2m/60
	 erktYEeFPZt7b+nwHqf6ObvARqxK8375i8P5i4+OcGA9G8RtgXyC54q+at9mSHIGD8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gK7AzzYN688GSAOeT5GJ6r9p4ZlMftyJ11UeRvNa8IE=;
	b=z8+9Di9fg6NIicmze86gzTAzOYxXEcc70YLttAa9UWnxhwoha5XoCxHHy5GjmMYchEMx
	 M7yQwv5zru1TJbVhuZt7BFiDjGvokyiZsLcNGCJaI69r0fI38IxCotgBnvMtfQMcrvfcj
	 n+nz9LS96+FYT8YJXgZxSunroruopF49D0GEN4KiR8JWviyXnGQocyixucLYwyoyDgbsc
	 xv54ZfYFTeOro6oTK/Ee8eG7DRjO/ZOJXuPkxtPDO4gsKIa3qzxomsBIXi4x0Cn7Ejb/u
	 31q75Z65na1z+XAtlbFaA5kq95WMsV6mkaV1hJhwVyM372HLC0G5OvPTMwvNr53HNeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="bAR/Yis4";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367EB606A6A4;
	Thu,  3 Dec 2026 10:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367EB606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bAR/Yis4
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374ewK2737134;
	Thu, 3 Dec 2026 10:33:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=gK7AzzYN688GSAOeT
	5GJ6r9p4ZlMftyJ11UeRvNa8IE=; b=bAR/Yis4eU16OJ0PFZTUiVSSdIfIItzMl
	k6YJiUaS8MbGoQD15TcahsDvEIFJyh1kiXu+2nQh+PNpXC/ryuG8X68KCZtWDcUO
	OmnVKcVt5uV6PckGrJ+Cb6xwo2RbsfjtO/60H1OcYdQaOK4ZBnVquHKXqrLafk+g
	kd0fky6Zclhl4P66JOiqwOLOe9654lSBR2oT/mTByW3hkr6JifufMdqysy9FrXFn
	dWkx3HXwcIEl7+gb1p4GYMUexvdg1oK6jKhS8aAoO16qrs2IJfkR70sRT1WEsoit
	vfj+0GqAUnGZmlB4KbycI6CNCEUq1JTPrf0lmvjKIas7Oz8cXcq6w==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pkuefs5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:53 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJK0G289308;
	Thu, 3 Dec 2026 10:33:52 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1gc0e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:52 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXm5015925612
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:48 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BB2302004B;
	Thu,  3 Dec 2026 10:33:48 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9D5DD20063;
	Thu,  3 Dec 2026 10:33:48 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 10:33:48 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH 17/17] s390/execmem: Enable EXECMEM_ARCH_ROX
Date: Thu,  3 Dec 2026 11:33:45 +0100
Message-ID: <20261203103345.1206548-18-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203103345.1206548-1-hca@linux.ibm.com>
References: <20261203103345.1206548-1-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b114591 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=Cc9lAAbCpZYkKRCogA0A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX1o1IJoBmQMt/
 oXme7LZgowBHt+LCSlWthyEeG2VA3ZscJ1yERx8YBkQmoRE1iSRcrFk1qyX35C2IanTajbSLmQp
 AeMmYXb+4YeBkFx4g0IUHn+5eiVBlPS1AQGG/c7fV8cnw/YCd53lCw/PZLCEq0UfpEUpr0oljBX
 PKTdAIaFDjwXCo7zYDDr0dpInFAgGSru7Rr1ClugTkD+klg+8Hai+z3rlzeMCW4pPx8lO6cHDLv
 tcwcTCFzTu6OY9tYZ4/6LPI6sIieyeB1PMzu6E9tebTHCAcTVA5iEWrnLo+9kYOQTj9cSHR7yzi
 X6iDRhj+zGZoGDQBqklcNXtjnKOkhdg+hYgnD9nUruBs3VHvNy00MDTzJU/x8V57vCm8f2M6sY9
 cIjCYAXRFn47HdvrT2pW2poWmEAs5cAwSQEQJmpotNqAwDPqqPbmqYug40uO5OVPyoW4GMfglzA
 dQfaF8JeUSKV5n8nBjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX9LwueVX5qCg2
 F/ctYyGx5Mmj+vHCj9+ud9EMf1l9FgKo9S350t9R+aqYM8f5ignwj7WDb6fCVII/68p7uZX240+
 aQ3gtD42+/qeyCBr302Z3t4e3HJKqSc=
X-Proofpoint-ORIG-GUID: b5ZbUHsqeZdNzx6lxy9l7joWUf3Z100e
X-Proofpoint-GUID: b5ZbUHsqeZdNzx6lxy9l7joWUf3Z100e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030040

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

