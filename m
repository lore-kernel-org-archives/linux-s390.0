Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666089;
	b=hqftHIc56ZSp6N8+NVMnI0QXjUVcEuEqDjDfB94WYTWuX7We6dbbQhgqKdDHgaj28WxR
	 xx2lkmnake9i7IIRd1J/snwyTEg2TsqetxI3yWEdkArDIy1+vISg+Ah8Avd3LildZcS4C
	 I0pWJGFsYTdm5LOtCNdzciYhvJU4pu31aW+2wSttj5ECNeetlMBXZiGQvVKoZNpOfLZyQ
	 fjJ96THFSIWKOqFg69uarpij6mT9JnkmDYVSX8kCbx62t9T5JhBHa0nSkSrg5204dQ41n
	 k6k80G2qPNLl6GFt00y3JQjoudn4usJ8izlutH/eRvgiQ/TzQdW4rZRIxAUewC3/rKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L6z3/q7pqBLKYqK8Nbz46rXCc76zdFtdgEfBHBdjxUI=;
	b=YDXNseLYvzJ4MuaT+EfDsdFrKktyFfkduLurv+cx1jzAMiOFdG1OLlaRK24H4d9Mp24m
	 RbSfF8+KwghvI1Fx1THb4grXDAG6ptKmI26EfEoWS/vJRUYVeUVbMK8rxDu6QfF1tNV8o
	 bWEdef1+nWp+kICwLI7UzfIWWw/YCB5zxXD6qMy1b5XgBwq8dwxifV3o2Z9NcdB41Yw0M
	 sRbCrsfSGKVN3xtGo9xrKf5SDI9ZqAZ/6JmTVXgV3a0Ujx4fi9//QkCLgdmuLmC062FeU
	 Ff6h4mp/afuwvPSbYtgjfg+BGEqdxMTZ5NYjO6EKzdpf50r+GOWl4paamjYX9bWaf9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=s5PUXBC5;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5746B606A31D;
	Mon,  7 Dec 2026 17:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5746B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=s5PUXBC5
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUbBQ1012932;
	Mon, 7 Dec 2026 17:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=L6z3/q7pqBLKYqK8N
	bz46rXCc76zdFtdgEfBHBdjxUI=; b=s5PUXBC59P4+SAshYgUX58+8vXyDaHvMR
	u0GUl2/sml4Crz3C9HISWPwUzChT80CFBDKczsKJrcNWwpe/ez7nAyoJ7C0SgUex
	02ssCPMhHcaxzRqu3VVOYyoydXledeuiBcSAuj9VVeTDehIAPyMUWlf1brIOvzT0
	U8P6vU03PTR9MJMT67uwnqhs64mEyjiRMjL0CAEGpt12oygloFsN7o5RmkDnHP2K
	AiGD9orOa5YXj1OaGAonAY7VjqLrofGkMNHJ2Dr5rzpTyNRp96cKJ6CLdxoAIHQb
	jaeKuk/8VGDNDo6HBrsV7PQaorL98MvfW5O3uZndUZAjGzR+kO85A==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qj5cx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:34 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYKXi1649572;
	Mon, 7 Dec 2026 17:54:33 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gx5rq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:33 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7HsW1C31130350
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:54:32 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0343B5805D;
	Mon,  7 Dec 2026 17:54:32 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E83035805F;
	Mon,  7 Dec 2026 17:54:28 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:54:28 +0000 (GMT)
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
Subject: [PATCH v2 1/8] s390/kdump: Enable crashkernel CMA infrastructure
Date: Mon,  7 Dec 2026 18:54:17 +0100
Message-ID: <20261207175424.3406224-2-zaslonko@linux.ibm.com>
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
X-Proofpoint-GUID: 83N04K69OLZej5kswmnYkXuMov6rUYvs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX2ZYlIfKNv54A
 7QO9/ZXpLz0kMN4GrUUlbo4fzCKSznTwA1+1u6e2WtTdBr/Xegkj6uEXizUK7n+m1/KEfRGLCqA
 HVsP8XSLoJrnABkScuym2g/4H3IWQnWlfQx8s9QiUAspPHgYFeapbvPpQdOFZ/Z/BiMskRVFRpc
 S8BCt9t4RwQ5LaxswjTiWsmUdxoR1eJd2uvCH4E/840N7mGkOKBmCEDHKKVUSONoch20NKpDmWr
 ZNiK3kZwWEvv1B7BgxarHVC50htfldQYyiw7bXcyU/U4JQBNdsBBA89GGcGxxZYbjsKTxfARUgq
 f1ugngW7455Vv/lH9D3gohzb1hoyXsokzZjsjWPv4PvNCJzItlilWFXFOKIEB8bqQkT+UduDRlW
 w+gll1FQ5Htabk1wSfyr5h1h7XL5b8xSiiqMtcY0p2afuVIQsWl1Z38bcw+PPJ5rXSm2fj51VpK
 1FwM1jv9yJc2MBz0Chg==
X-Proofpoint-ORIG-GUID: 83N04K69OLZej5kswmnYkXuMov6rUYvs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX9gINhmS6JQJ0
 o+i/0gQAnpJt1x6zgwF2LSRAeTij4tkxAjiYMhGCGOOCHSxHQXKiMBVoVbYplOvfab0Fn5ROdhd
 N9cv2rGGWtVpr3qOsa9Xhe++CCueHwo=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b16f2da cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=SCa88stCgWRd7v6xzU4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070059

Select ARCH_HAS_GENERIC_CRASHKERNEL_RESERVATION to build the generic
crashkernel CMA code: reserve_crashkernel_cma() and crashk_cma_ranges[].

s390 keeps its own reserve_crashkernel(), the CRASH_* definitions in the
new asm/crash_reserve.h are only there to satisfy the generic header.
arch_add_crash_res_to_iomem() returns false because setup_resources()
already inserts the crashkernel resource.

Signed-off-by: Mikhail Zaslonko <zaslonko@linux.ibm.com>
---
 arch/s390/Kconfig                     |  1 +
 arch/s390/include/asm/crash_reserve.h | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 arch/s390/include/asm/crash_reserve.h

diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
index 3a4ad71b8364..2594d53c25e9 100644
--- a/arch/s390/Kconfig
+++ b/arch/s390/Kconfig
@@ -100,6 +100,7 @@ config S390
 	select ARCH_HAS_FORCE_DMA_UNENCRYPTED
 	select ARCH_HAS_FORTIFY_SOURCE
 	select ARCH_HAS_GCOV_PROFILE_ALL
+	select ARCH_HAS_GENERIC_CRASHKERNEL_RESERVATION if CRASH_RESERVE
 	select ARCH_HAS_GIGANTIC_PAGE
 	select ARCH_HAS_KCOV
 	select ARCH_HAS_MEMBARRIER_SYNC_CORE
diff --git a/arch/s390/include/asm/crash_reserve.h b/arch/s390/include/asm/crash_reserve.h
new file mode 100644
index 000000000000..7e04db630bc6
--- /dev/null
+++ b/arch/s390/include/asm/crash_reserve.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_S390_CRASH_RESERVE_H
+#define _ASM_S390_CRASH_RESERVE_H
+/*
+ * s390 crashkernel alignment and address limits.
+ */
+
+#define CRASH_ALIGN		HPAGE_SIZE	/* matches KEXEC_CRASH_MEM_ALIGN */
+
+#define CRASH_ADDR_LOW_MAX	(4UL << 30)	/* 4 GB */
+#define CRASH_ADDR_HIGH_MAX	ULONG_MAX
+
+/*
+ * s390 keeps its own reserve_crashkernel() and manages its own
+ * iomem resources via setup_resources(). Prevent the generic
+ * insert_crashkernel_resources() from inserting duplicates.
+ */
+#define arch_add_crash_res_to_iomem arch_add_crash_res_to_iomem
+static inline bool arch_add_crash_res_to_iomem(void)
+{
+	return false;
+}
+
+#endif /* _ASM_S390_CRASH_RESERVE_H */
-- 
2.55.0

