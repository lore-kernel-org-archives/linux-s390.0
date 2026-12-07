Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666100;
	b=ob1LvO0vsAmeL/ukYQ0PszDUqr6UwjskZK5BRrrbBilgEQxNF1wn4ZBZpQPSosrrdo7l
	 z8mPMBCWAywr5f8eevF96k/coLEKhnsfkXuKIJAjtVDl7xdj0JNlYol5XXEN80xm+Hz+d
	 XRwDApAxmnmSCAyjcTpeC2W09LNXWo2itKKsBF8/hAOCBYuD8slA7D6QKJoUHpmlLfp4U
	 bg/K/IP2ge6zeqMsBV9bemC0lQ/AGXUcCqMRjU/zsQClAe/1XlzchAi4bQSHk6ewZF+8D
	 kZuJieltSWbsGq3pYetKTOeECatn8vcODAFdTHeVGLtDt6EPaAX9GZgyAbHPbQeoM9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RXAoPZKTH2cIEg6i8CVK/F4mSV8C1DBgFc4X5nb8J1Y=;
	b=KEJqVHZ6wPhquSLydwo8tlVOgCmYzq/xloC67SoWe9fBldAspZZZPu81z96m9F7cWAgf
	 m1phpPYQSNp7BKtJNDj7u/ZlSSvKcGdJuRDCCKFhmzQ6eHgPo0mtkdKzS56OozoS1caP+
	 DtTNyDyd0kcbco7px6UB1ysFZjzm4dw+TKggWWXy5sB6lP3OB+q1R9DLvAVXefJKrHV8b
	 ALySRbpgXSBiU5+2dZR2HsZJLTgCabU1fTT6zo3sVNWRFW6vjpCgVsc4bz0IA5Tfj5wwP
	 fRQKSaxFUY1iQaw2G6tPgYAo87nS8pr0KYcdNd0EsSPZ25OZHiUt4//6ohWbB7659Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b3pZ8InF;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8381F606A6B6;
	Mon,  7 Dec 2026 17:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8381F606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b3pZ8InF
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUgjj2799042;
	Mon, 7 Dec 2026 17:54:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=RXAoPZKTH2cIEg6i8
	CVK/F4mSV8C1DBgFc4X5nb8J1Y=; b=b3pZ8InFb0SgW+yALytxgfFRg7en1K0EU
	oAzFXkG3Fgc4ePcNDdMApLhRH+1aX/aMzF2PZ47ti7bJDmTdEVG/rTNS3kZcD2yv
	N8PrqtpvPa3fghxE9e2KtTrpt18KWJXMWdGrWrkbhVVWBIrKQ6eeTj+caqyoDqUD
	HM0zDvLSBJmBmP3SveH7kxTAc9vku5i0JKMNde5hWdTd/7hZrV7XXtr69+z5uL5X
	cQUBBpTLTQrz7BTiCCSAMIHsZoDVCSM+7nNejy7oTqL8e2OhSl6OmnjmHxXBC3br
	bavHoSzMv50dF/QgPeAIRR/i+i0tMGITZ3Dw0ZwJesufOm06Y+qjQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43276w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:51 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYINl2805528;
	Mon, 7 Dec 2026 17:54:50 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxp2xk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:50 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7HsmlH56099258
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:54:49 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BEE8D5806D;
	Mon,  7 Dec 2026 17:54:48 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BE70E58062;
	Mon,  7 Dec 2026 17:54:45 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:54:45 +0000 (GMT)
From: Mikhail Zaslonko <zaslonko@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Ilya Leoshkevich <iii@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>, Jiri Bohac <jbohac@suse.cz>,
        Jonathan Corbet <corbet@lwn.net>, Usama Arif <usama.arif@linux.dev>,
        linux-s390@vger.kernel.org, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 6/8] s390/kdump: Use crashkernel CMA memory in the kdump kernel
Date: Mon,  7 Dec 2026 18:54:22 +0100
Message-ID: <20261207175424.3406224-7-zaslonko@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX64ZYKdTNTFoo
 EXIDJ2DTXW9Yu3ynMIjggDuNhHUMeNKWlGVWFULbXyUMbQ0CZQm3lXNwV5EWIHL54n0JYHp4xv3
 8mrQK3jIE1MlF1Flq4K69xW9qFvYoBlB/AFcyBLDjyDeYiEV/LEFbOishvxF8bFOjbiJCkVDtsS
 OJHKwpHx72hIM4AceK+1c6f7AuU9tKv4g4O+ZlY296ZpwyTPERe+h/pEO88tk26UHidererQ7XB
 WK1TpAymY+dZe9NV3i5suO6TqxZopd7gTn7drgi6rUfMaQIfJOkB6Uq9DnrwHBkSfE3BZwPa29V
 GZYYP5QFm9/cufRfaQ/0VyLnGWZBc5T5ccwA2Yyogxi0XF0PNzFxUEIajSk5DQ+7cNovTp/L2t2
 7kQLcTFAtprJoJFQD+1YDHOPcQ5j4/acu8tMPTaHmeJ2Sy9MA/tFPSl8BHTQk3oV0cLUkhR+Tux
 HlsDZMszrK3C6jh5NMA==
X-Proofpoint-GUID: ICzm4zvfqEq_IoKdr2VNWWXCA2gIK4i4
X-Proofpoint-ORIG-GUID: ICzm4zvfqEq_IoKdr2VNWWXCA2gIK4i4
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b16f2eb cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=5hpF0e2snCNyji1aR44A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX4qKLZxCsjzqb
 GXDe5X2sKPCZN38xjEMHJUl2XoQZ6Y8yQKb/NAeewmX/CtLLZIgozO25uD+DNVGak8ZrvIqGQ2R
 gb/Uyb7ij0YM326OTFmNbg1REUpVuiQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070059

A kdump kernel limits ident_map_size to the crashkernel size, so it
can't use the crashkernel CMA memory above it.

Don't limit ident_map_size when CMA ranges are passed. Instead, add the
crashkernel memory and the CMA ranges as usable memory ranges. All
other memory is treated as a memory hole. Memory below the crashkernel
size holds the swapped crashkernel memory, so add only the part of a
CMA range above it.

The CMA memory is then mapped, added to memblock and freed to the buddy
allocator like any other memory. As the boot allocator starts at
ident_map_size, decompressor allocations such as page tables, the KASAN
shadow and the initrd moved by rescue_initrd() come from the CMA memory
first.

parse_crashkernel() sizes crashkernel= against ident_map_size, which now
spans all memory in the kdump kernel. Pass at most the crashkernel size
there, so that crashkernel= on the kdump command line is handled as
before.

Like oldmem_base and oldmem_size, the ranges are used as passed by the
crashed kernel.

Co-developed-by: Vasily Gorbik <gor@linux.ibm.com>
Signed-off-by: Vasily Gorbik <gor@linux.ibm.com>
Signed-off-by: Mikhail Zaslonko <zaslonko@linux.ibm.com>
---
 arch/s390/boot/startup.c | 30 +++++++++++++++++++++++++-----
 arch/s390/kernel/setup.c |  6 +++++-
 2 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/arch/s390/boot/startup.c b/arch/s390/boot/startup.c
index 111b146a3332..0d6817aef4e1 100644
--- a/arch/s390/boot/startup.c
+++ b/arch/s390/boot/startup.c
@@ -197,6 +197,24 @@ static void deploy_kernel(void *output)
 }
 #endif
 
+static void setup_usable_memory(void)
+{
+	unsigned long start, end;
+	int i;
+
+	if (!IS_ENABLED(CONFIG_CRASH_DUMP) || !oldmem_data.start) {
+		physmem_add_usable_range(0, ident_map_size);
+		return;
+	}
+	physmem_add_usable_range(0, oldmem_data.size);
+	for (i = 0; i < ARRAY_SIZE(oldmem_data.crashk_cma) && oldmem_data.crashk_cma[i].size; i++) {
+		start = oldmem_data.crashk_cma[i].start;
+		end = start + oldmem_data.crashk_cma[i].size;
+		/* [0, oldmem_data.size) holds the swapped crashkernel memory */
+		physmem_add_usable_range(max(start, oldmem_data.size), end);
+	}
+}
+
 static void rescue_initrd(unsigned long min, unsigned long max)
 {
 	unsigned long old_addr, addr, size;
@@ -270,8 +288,9 @@ static void kaslr_adjust_got(unsigned long offset)
  * 2. CONFIG_MAX_PHYSMEM_BITS - the maximum size of physical memory the
  *    kernel is able to support.
  * 3. "mem=" kernel command line option which limits physical memory usage.
- * 4. OLDMEM_BASE which is a kdump memory limit when the kernel is executed as
- *    crash kernel.
+ * 4. OLDMEM_SIZE limits the identity map to primary crashkernel memory
+ *    when OLDMEM_BASE is set and no crashkernel CMA ranges are passed.
+ *    With CMA ranges, setup_usable_memory() selects the usable ranges.
  * 5. "hsa" size which is a memory limit when the kernel is executed during
  *    zfcp/nvme dump.
  */
@@ -287,7 +306,9 @@ static void setup_ident_map_size(unsigned long max_physmem_end)
 #ifdef CONFIG_CRASH_DUMP
 	if (oldmem_data.start) {
 		__kaslr_enabled = 0;
-		ident_map_size = min(ident_map_size, oldmem_data.size);
+		/* no CMA ranges handed over to the crashkernel */
+		if (!oldmem_data.crashk_cma[0].size)
+			ident_map_size = min(ident_map_size, oldmem_data.size);
 		boot_debug("kdump memory limit:  0x%016lx\n", oldmem_data.size);
 	} else if (ipl_block_valid && is_ipl_block_dump()) {
 		__kaslr_enabled = 0;
@@ -545,8 +566,7 @@ void startup_kernel(void)
 	setup_ident_map_size(max_physmem_end);
 	setup_vmalloc_size();
 	asce_limit = setup_kernel_memory_layout(kernel_size);
-	/* got final ident_map_size, physmem allocations could be performed now */
-	physmem_add_usable_range(0, ident_map_size);
+	setup_usable_memory();
 	physmem_set_alloc_limit(ident_map_size);
 	detect_physmem_online_ranges(max_physmem_end);
 	save_ipl_cert_comp_list();
diff --git a/arch/s390/kernel/setup.c b/arch/s390/kernel/setup.c
index dfa02758e573..035e518af0e6 100644
--- a/arch/s390/kernel/setup.c
+++ b/arch/s390/kernel/setup.c
@@ -599,10 +599,14 @@ static void __init reserve_crashkernel(void)
 {
 #ifdef CONFIG_CRASH_DUMP
 	unsigned long long crash_base, crash_size, cma_size = 0;
+	unsigned long system_ram = ident_map_size;
 	phys_addr_t low, high;
 	int rc;
 
-	rc = parse_crashkernel(boot_command_line, ident_map_size,
+	/* in a kdump kernel, ident_map_size can include the CMA memory */
+	if (oldmem_data.start)
+		system_ram = min(system_ram, oldmem_data.size);
+	rc = parse_crashkernel(boot_command_line, system_ram,
 			       &crash_size, &crash_base, NULL, &cma_size, NULL);
 
 	crash_base = ALIGN(crash_base, KEXEC_CRASH_MEM_ALIGN);
-- 
2.55.0

