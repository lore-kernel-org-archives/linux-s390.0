Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666100;
	b=ca7/Kwbpq2BKD4YlaSBGPQtQiLw1F0wMgdx4GWUQHeoX/hlJ5ytQumEtsobVL7Sf2juB
	 eOfiGNNmGgNzZrr8NRPQDNWNkYUUNWiY4okJwqhKixBUkI3QdKwfa+du2wh2ma8h1GcRE
	 iW5CHEn89Ak2WRhk0DFOTk6cTWKLJjwyjQdTFTOH+MzBRtTSlObh1HTIf9LSbpK5hSHVb
	 w1GXZtsHqDWau+14RK4figfLCkgEvC8M7lTGgEeQTSjF59sOK/yL2qql6IeQzZ1kwpqJK
	 wZBoiJn6zQX6a8HXtOHBrMdNup4lYxtGtatYP+r5jVcm21x21Lujzvibtva/vRc2HEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=91CFpMWMBA4/8tWbPxhLIPvsZRpAE5WpMswc3q8ZfFQ=;
	b=HpRtyjU+RlKSwvs698h+i92LzlXn5HdiIIT5S0+9XaLVSbLQWazCuJVHTKUP3aV+TvyZ
	 hIOHos7bDBgLvFdusQ0MRr6IT4s/ldvFOwsyBNucIUGrCmQ4MCthC7TABSpyKLHpKySjR
	 eqFS6ozF3cFBIBZHSiYqw1fWxMy1482Ga87LmylwOyrB12XFHHvQcId1JNwWA9Gajqe8G
	 1RPRsh1lQ2+aIDV8sis5LnCqJ+iSvFXYjC+0eJOJIVtEEUUAeaZdG1aD3BfgSNJdV1BBi
	 2qmafPGcHpa6PCdBx/XRUmY9MEflEYBIG6MWXm8IsdhY4c9dzcr5NcBF2KXpsF4J3nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=B3XjEyOE;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC9C606A6B1;
	Mon,  7 Dec 2026 17:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC9C606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=B3XjEyOE
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUrVs2647440;
	Mon, 7 Dec 2026 17:54:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=91CFpMWMBA4/8tWbP
	xhLIPvsZRpAE5WpMswc3q8ZfFQ=; b=B3XjEyOE5cGSgnrBvpexb4/yJMTuWDQ63
	baplWPn2vANQ2thDeM2shotvA9FA6/ySPS+KbTGlLC3Hyy3E1jg/j6i6Ua49lBZn
	tVDM+9jYuXhLSGq7en0V+3WbAym63P/TRtqwHyDDz4koA1Dq16u7uCYVmzGvHM/I
	uTAOOVPHuJd8Q7skqeMK8Lpsom0LWmNzGOoZnToh3+CFPfw/sg3dAW2xDNZbh3rq
	TmHXm5Yusf3oUIOeJ89wD7CE+yl7gTguTzTtW5lIy3a0rnoD0IffVW7LUT7KsuSV
	sSGYAJYpymZnyDybeOwihcczDY7mPwvPM/5DJcnKq12fn6WJhBWTg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92ca57m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:40 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYHvX2684338;
	Mon, 7 Dec 2026 17:54:40 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxppga7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:40 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7HscUp60621166
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:54:39 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A42F85805D;
	Mon,  7 Dec 2026 17:54:38 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A66E05806D;
	Mon,  7 Dec 2026 17:54:35 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:54:35 +0000 (GMT)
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
Subject: [PATCH v2 3/8] s390/kexec: Pass crashkernel CMA ranges to the kdump kernel
Date: Mon,  7 Dec 2026 18:54:19 +0100
Message-ID: <20261207175424.3406224-4-zaslonko@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b16f2e0 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=XvEJYhg04x5BklFTpm8A:9
X-Proofpoint-ORIG-GUID: s2yimuZZxeeLduG88tooa1Nv-AdF5Ntr
X-Proofpoint-GUID: s2yimuZZxeeLduG88tooa1Nv-AdF5Ntr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX5hcjRu2hd/Rq
 b2EDnzKBSleA8FIdTpjucUKKvufPWv5lfBepW6s8+K7P3Cvto5CZZag6dLVsIf0Ygf+6eP7NOJA
 BCHieLqEZmcBoUs4KeRwzyGetvtt6iM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfXx7j1OYZrY8F/
 lpW3MtS6GQBzrMcc67mlYieUg8MqW5hue1Rn1WCYADQrLfKrI4jF83T2qynI0rfwXxOAlI25egM
 d7/BbhFnqLRNaj5JaxYqFWb7PesUfkfrs1nUPC3yKSBAlWE36rLnhdN4ZIAT2mYFR9Xz/MoyUIq
 5CRTnWXA6LF9GW5iJFfj1bE5LYUxiA66ZpN4Q4BKlK5BqUltsfHv0AaI6l9+vWNrCha+ZN9CeFu
 EfgjKrgI0gY27IvZY2aM0JV+crj2827dBnGXKsIYmPKuJcx56cWpYmOxQoMmIP+Yg59hEFDGMjE
 uwm7RTdFcDc0SMAccnImD0TBeaAN28g9vDTgmdzG4VxJ0WaL2LRt10bQ5qRofdGFzc+waTxLRU2
 VlJnTHUpEzEc2EaTFV4j8DwlBPcz/87q+DFH88bePLPk52DEvs3px9pBIBbxg7oPl2vZhiJNldm
 GS2rGLqWspkwiQSeWwA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070059

Store the crashkernel CMA ranges in the parmarea of the kdump kernel,
next to oldmem_base and oldmem_size, when it is loaded with
kexec_file_load().

The ranges use 64 of the 72 bytes of pad1, which is enough for the four
ranges the generic code provides at most. Unused entries are zero. Older
kernels ignore pad1 and kernel images have it zeroed, so old and new
kernels still work together.

The kdump kernel expects the ranges in ascending order. The generic code
does not guarantee that, as reused hugetlb CMA ranges are added before
dedicated ones. Sort a copy of the ranges, so the order in
/sys/kernel/kexec_crash_cma_ranges does not change.

For kexec_load(), kexec-tools would have to fill in the ranges. It can
read them from /sys/kernel/kexec_crash_cma_ranges and has to sort them.

Co-developed-by: Vasily Gorbik <gor@linux.ibm.com>
Signed-off-by: Vasily Gorbik <gor@linux.ibm.com>
Signed-off-by: Mikhail Zaslonko <zaslonko@linux.ibm.com>
---
 arch/s390/include/asm/setup.h         |  9 ++++++++-
 arch/s390/kernel/machine_kexec_file.c | 10 ++++++++++
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/arch/s390/include/asm/setup.h b/arch/s390/include/asm/setup.h
index cbf60ade741d..7e992f3953b1 100644
--- a/arch/s390/include/asm/setup.h
+++ b/arch/s390/include/asm/setup.h
@@ -23,12 +23,18 @@
 #define STARTUP_KDUMP_OFFSET	0x10010
 
 #define LEGACY_COMMAND_LINE_SIZE	896
+#define CRASHK_CMA_ENTRIES	4
 
 #ifndef __ASSEMBLER__
 
 #include <asm/lowcore.h>
 #include <asm/types.h>
 
+struct crashk_cma_range {
+	unsigned long start;
+	unsigned long size;
+};
+
 struct parmarea {
 	unsigned long ipl_device;			/* 0x10400 */
 	unsigned long initrd_start;			/* 0x10408 */
@@ -37,7 +43,8 @@ struct parmarea {
 	unsigned long oldmem_size;			/* 0x10420 */
 	unsigned long kernel_version;			/* 0x10428 */
 	unsigned long max_command_line_size;		/* 0x10430 */
-	char pad1[0x10480-0x10438];			/* 0x10438 - 0x10480 */
+	struct crashk_cma_range crashk_cma[CRASHK_CMA_ENTRIES]; /* 0x10438 - 0x10478 */
+	char pad1[0x10480-0x10478];			/* 0x10478 - 0x10480 */
 	char command_line[COMMAND_LINE_SIZE];		/* 0x10480 */
 };
 
diff --git a/arch/s390/kernel/machine_kexec_file.c b/arch/s390/kernel/machine_kexec_file.c
index 6f0852d5a3a9..f071fe3238b8 100644
--- a/arch/s390/kernel/machine_kexec_file.c
+++ b/arch/s390/kernel/machine_kexec_file.c
@@ -280,8 +280,18 @@ void *kexec_file_add_components(struct kimage *image,
 
 #ifdef CONFIG_CRASH_DUMP
 	if (image->type == KEXEC_TYPE_CRASH) {
+		struct range cma[CRASHK_CMA_RANGES_MAX];
+
 		data.parm->oldmem_base = crashk_res.start;
 		data.parm->oldmem_size = crashk_res.end - crashk_res.start + 1;
+		BUILD_BUG_ON(ARRAY_SIZE(data.parm->crashk_cma) < CRASHK_CMA_RANGES_MAX);
+		/* the kdump kernel expects the ranges in ascending order */
+		memcpy(cma, crashk_cma_ranges, crashk_cma_cnt * sizeof(cma[0]));
+		sort_range(cma, crashk_cma_cnt);
+		for (int i = 0; i < crashk_cma_cnt; i++) {
+			data.parm->crashk_cma[i].start = cma[i].start;
+			data.parm->crashk_cma[i].size = range_len(&cma[i]);
+		}
 	}
 #endif
 
-- 
2.55.0

