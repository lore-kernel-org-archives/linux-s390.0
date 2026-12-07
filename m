Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666097;
	b=D+0oO7wYQqeb7tUr39GRrdGagJh9EyCVGrQqoEyTuv0+KjQ/+u+GtR3nAO5mpGtUWiQ0
	 gJu/14YWwDzm0+tD8ildhQdTVMwfXFxP9Cf2HOyAhZPLgON19BXM9X37eR1lx4H2DNXbT
	 AdMMQzf7apIyMAcXPUc5gGWeQr6KEVK3CEhTjdRf+ZJgNxR15kdjDX59Z+kUIJHmvaQI/
	 R0W+5lp7u1lmCMDJ6qMj73n6V1vQPCTChpOvkbuF7gAeeHLl0N76i9kFaj2//WLS/ZPpV
	 ldDnI/V4KGoYRxAeBTCrx/whpPd0INWoX1coTGOukn4/zbRyt1PESqMx+GjLewDM2PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dsiAV3VDCNMXqVUqIWOqqoQJgGwIQ2tXAytZMtMLVXs=;
	b=nbyoqOHfU5dWHUlZDmWOrC9i/vS0vGxmRvjYBMstR5mlYlXKeXBNsURfAK/riEIj+dHJ
	 OE527/Q3qWF4BhBwG3YEgEZp1gwLTufIax6/dWdqqeddX0ViEI60aZ6WsdrQ5ShaIjDHs
	 AAa0/D+zz6Vei72spGixyjc4YT7d+VneYQfnA+b2uSGOHkco9wol+6vPRz6t+ZFvPN00g
	 QTxuHgSPhlAI2XdvcZkKsEWiYWKWIlfpCeBTJ3DSv9gYPhxWqejdXfO2s3VskAQnzmWX1
	 a02iRT0ynrriGGylS3dfY5p4PTC9maHTkPME1wtmUiYMDkAoZzvSW4uW4VrrK+2zoLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MNyRsWcR;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1D2606A33C;
	Mon,  7 Dec 2026 17:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B1D2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MNyRsWcR
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUmVs1381544;
	Mon, 7 Dec 2026 17:54:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=dsiAV3VDCNMXqVUqI
	WOqqoQJgGwIQ2tXAytZMtMLVXs=; b=MNyRsWcRFoCBIDGFm9hWiuieF8b7za+Qi
	UEuepVtg7qUB6vszzyc4U5WliNLAVHEfQ4KxFqlw67mB3tF2RWpKmpbOvzhh9IDh
	83tDl0OPkhW8929EpP69xJ9tzshrXUaNzV8OsJUg3x8EISHrBjcC/xIqVMCtFllq
	WoPMhD20KvOKNWxB94RWUoorTaoNM52J9gtFIFk7CUuf2JNng6lE2FXOD/SkHDF4
	2FgPUgw9XPl6j26biYKD2BYgeeOVSKV8Aybi4Qz697RvhSnm5SmoyusxHOsmdS1I
	QsWuYqRxhpMPgwUTz0RVAM936hYddMLvA3iECm5BjNCBbdKo1wyaQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7f9rd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:37 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYTkr3880355;
	Mon, 7 Dec 2026 17:54:36 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh68wd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:36 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7HsZGY30343764
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:54:35 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4F35358066;
	Mon,  7 Dec 2026 17:54:35 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 50D555805D;
	Mon,  7 Dec 2026 17:54:32 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:54:32 +0000 (GMT)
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
Subject: [PATCH v2 2/8] s390/kdump: Reserve crashkernel CMA memory
Date: Mon,  7 Dec 2026 18:54:18 +0100
Message-ID: <20261207175424.3406224-3-zaslonko@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfXx6R+cuJje2Cu
 687quou79Fc3SstEyPthk9wMF88MuBDZjJt9zcHFBuMpXYfMxiQs7Df33pOX2D8/Z7CCcJII/MQ
 BdgTmHUeeExtAjDf9XQC6Dg2y6eOiYG9mJgmJYSFv2yKfXICH81YdQO4Tyi6KpSUGbmGIiIClnn
 nhhCgD2rjCqaqcW8Hs9ejTR+wHJQ4GPYpCo7bBiNz1rJBoSZYcpuasbmMuW6KboWHruLf34smb7
 B+TszK1yoVbXqURAf1PRrx/duUosDkHmn0tYk8KLY1hL7RgrJqQ5Y9oUlB8QFnFi3A25Q9NyTCH
 OALRYtAdxrafL64LhWeNm0sKNi0BeUWOGFXWaDzxyUZHKxEb+/X+kwFA6qcSAEZ8/I33u3Wa7YH
 evjOdNs0KFl3I/BUfGpAZ87uNSMKDFat68SZQbG57MD5vfjEzki6LiFX7B/oPO2GLTImbNRFHpm
 doaVa6WRKH2aO57idvQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX3We1wMH/rtyJ
 n2rLhuJhc2G2K2+9k0Ii2r0IJ8M3d3tbrxp8HBhbBcZnfKMft8YpTdctiqlezdPG7ZQ/7JvmFbo
 S/t1YmeSumpF2GKrRK+j9hYnzYkitoY=
X-Proofpoint-GUID: 1-lquPf_RyXa5E7ITDS7MS4QsEh_5nqB
X-Proofpoint-ORIG-GUID: 1-lquPf_RyXa5E7ITDS7MS4QsEh_5nqB
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b16f2dd cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=J6rJnp0CUSF8FWxXyooA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070059

Parse the ",cma" suffix of crashkernel= and hand the size to the generic
code with crashkernel_cma_set_size(). The CMA areas are then reserved
by reserve_crashkernel_cma() in mm_core_init_early(), reusing hugetlb
CMA memory where available. A kdump kernel does not reserve any, it uses
the CMA memory of the crashed kernel instead.

Signed-off-by: Mikhail Zaslonko <zaslonko@linux.ibm.com>
---
 arch/s390/kernel/setup.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/s390/kernel/setup.c b/arch/s390/kernel/setup.c
index b60284328fe3..b330facc01f3 100644
--- a/arch/s390/kernel/setup.c
+++ b/arch/s390/kernel/setup.c
@@ -598,12 +598,12 @@ static void __init reserve_pgtables(void)
 static void __init reserve_crashkernel(void)
 {
 #ifdef CONFIG_CRASH_DUMP
-	unsigned long long crash_base, crash_size;
+	unsigned long long crash_base, crash_size, cma_size = 0;
 	phys_addr_t low, high;
 	int rc;
 
 	rc = parse_crashkernel(boot_command_line, ident_map_size,
-			       &crash_size, &crash_base, NULL, NULL, NULL);
+			       &crash_size, &crash_base, NULL, &cma_size, NULL);
 
 	crash_base = ALIGN(crash_base, KEXEC_CRASH_MEM_ALIGN);
 	crash_size = ALIGN(crash_size, KEXEC_CRASH_MEM_ALIGN);
@@ -658,6 +658,13 @@ static void __init reserve_crashkernel(void)
 		crash_size >> 20, crash_base >> 20,
 		(unsigned long)memblock.memory.total_size >> 20);
 	os_info_crashkernel_add(crash_base, crash_size);
+
+	/*
+	 * A kdump kernel is handed the CMA ranges of the crashed kernel
+	 * instead of reserving its own.
+	 */
+	if (!oldmem_data.start)
+		crashkernel_cma_set_size(cma_size);
 #endif
 }
 
-- 
2.55.0

