Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903814;
	b=QifUSxRHMJKvurYpQ/JxY60WVWTN+NxAhKSCSy/R9HDEhMYpZwjrYjtAjy0NSBEeyRpf
	 ZLr3ZMO/u3M7ySq8ofYKsh/ER8ZsuS/iYOADTa01CM1no0TdRC3Bv709Q+6fO64z5cGdV
	 x1WdZP6HgL716hdv2/Aw7dF3kYKwXowtP+5S7JfdHsXSxBYVEAxOYOtKTHdVaie3Qta5p
	 eNbUTiNdJWSAFfuQjGvFLvpiod3GIpFIVPZr3RTV6ymR3ZDQCnLtb3zpbWxMyLq883Z9B
	 KDKExgACSPecvgLxtSWUvyPVDr5oxh9c6AFRZVNPR9q2EQ0PjV6wwt+A+kHMvkbmp5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TJyEOOBZMW+B/XMg6WK6BI9l8cLEYFLaaevm8XsbNwA=;
	b=uUO2Q3elpNa1GaehaZiSgAB22w5i++abNqOvc03qo1uO0U0OWlyMI6XD2o8z/lwR6fNJ
	 rz2AdN/PT99vbxccRapP9/bsCANpoZQChksUSTOwZAfPqZjhuyCFDbmRlvTiio+64dwWV
	 ucy5dr4brhDV6D55Ngb194fiGpXVxsr+LZJ258BOqKThXjwV36nUJ5nz9k3iL//AmGkKT
	 hD6hpMkhbSQXTTq277z6ciEFVztD4fGDDpnJx1Cps0eRgM7XFxE7AhNt3okXroTO6LLsY
	 frg3AdFMW6dZBkH+ynIyLbvM9LUwg5H+2vlYAJuho9D41sC1+EO52h1lfWPQLwNqUgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DyIOF87q;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22348606A31D;
	Thu, 10 Dec 2026 11:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22348606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DyIOF87q
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABE9kH3495348;
	Thu, 10 Dec 2026 11:56:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=TJyEOOBZMW+B/XMg6
	WK6BI9l8cLEYFLaaevm8XsbNwA=; b=DyIOF87q0Ro92wfRDUbD2MdcEhm5cq5VH
	x0LkshhHAFt8doiGdqP62dIlsrz3bNkUMTka4ji4nohU22sDRsFnpZWJVvKtQrJ8
	2+gdPAaTJD+m12f6YfwTsKspNWnuLQG2iH946gxfZdWW0CLQeRuitgi9C4jdFww6
	1IUpvsS4SP7DbkwgzhJ8zW9w87xDi7YCrW6asWuN3IONcJ3d3JFkSxJmmPS3UWCk
	mu+XuFbo9hrMCPl1bVBPqSs40/QphCteWTme/8zG4OkpH5S4yNlyY7dEprir/m4+
	9YKg2uFMYoQuB3xzw+O5KYhAOQP2wgyJ34xdjDf3WBoTZl4hCMbxA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78un0qa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:28 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7Lold3523606;
	Thu, 10 Dec 2026 11:56:28 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuspj5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:28 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABuQ7r62980452
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:56:26 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AF8ED5805F;
	Thu, 10 Dec 2026 11:56:26 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DC8125805E;
	Thu, 10 Dec 2026 11:56:23 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:56:23 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Andrew Morton <akpm@linux-foundation.org>,
        Muchun Song <muchun.song@linux.dev>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
        kasan-dev@googlegroups.com, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/7] mm/kasan: honor page-table allocation orders
Date: Thu, 10 Dec 2026 12:56:09 +0100
Message-ID: <20261210115613.2684136-4-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX/QGzqM4YHzJe
 aEj6YpxwYmFqCJZ9FfI1CFH6g3e5yY9EswkJ8oWYuX0tvHWVOrQc7dOwEesqlpqr3LdTAodG/MV
 kN9+fkH2p9/F10V880e6EseuBYFsI60TZeRbjsG3bDhiLYpDGnX2POtGyjtdWBHjfHe0DXAArtV
 byx1U5z58+kdAzbLtJxOTEQWkQYlqHSTeeBhnyV/4LDUQ6/Kv2+X3rqzH8DgCcEix40ZRfyV4c5
 7IBb/TRiYlvMOjX9bs2GPcT/qouCzEpQYv5ky4mXHjpQ3qMGVW/lIOoHF0KZRMsm2IuzdfNA+Y3
 uV9KUG9lr8SkmV3bCiCfno9dvpaRS+BKR+tmCqkLPOHsv1i64uwlySJUC0l1dPQWLdGddLsNzPC
 oiFl44zXY3qex/uzyJrtuh6ozhxphrZ0BYDW8NIsX8Aj4GuDg6B0Mu7yuVOeLxeD1QnHANmymnD
 XTUDTEbKc5a5v5x/atg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1a936c cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=968KyxNXAAAA:8 a=VnNF1IyMAAAA:8
 a=_QCHqvK317LLhYri-0gA:9
X-Proofpoint-GUID: CDSoqIzdkDBJvijU6XJ-oYohLl_j1MWY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX166UCjLXIpqF
 RnLJbZpW/JZsZ7G64PUQq0judIVYdv/VGAdDQh28ObFopBlhORAw/+mT2li9OBPgLQ+rEt8RYJb
 Bkiaoks8Wjcmy4dfLoJPWpvS/BXoQ4U=
X-Proofpoint-ORIG-GUID: CDSoqIzdkDBJvijU6XJ-oYohLl_j1MWY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

From: Muchun Song <songmuchun@bytedance.com>

The pre-slab KASAN shadow population path allocates one base page for
every intermediate page table. This does not follow the generic
page-table contract for architectures whose tables occupy a
higher-order allocation.

Allocate PMD, PUD and P4D tables using their respective orders and
initialize new P4D tables like the lower levels. Architectures with
order-zero tables retain the existing behavior.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Tested-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 mm/kasan/init.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/kasan/init.c b/mm/kasan/init.c
index 66a883887987..20eb8797455b 100644
--- a/mm/kasan/init.c
+++ b/mm/kasan/init.c
@@ -168,7 +168,8 @@ static int __ref zero_pud_populate(p4d_t *p4d, unsigned long addr,
 				if (!p)
 					return -ENOMEM;
 			} else {
-				p = early_alloc(PAGE_SIZE, NUMA_NO_NODE);
+				p = early_alloc(PAGE_SIZE << PMD_TABLE_ORDER,
+						NUMA_NO_NODE);
 				pmd_init(p);
 				pud_populate(&init_mm, pud, p);
 			}
@@ -210,7 +211,8 @@ static int __ref zero_p4d_populate(pgd_t *pgd, unsigned long addr,
 				if (!p)
 					return -ENOMEM;
 			} else {
-				p = early_alloc(PAGE_SIZE, NUMA_NO_NODE);
+				p = early_alloc(PAGE_SIZE << PUD_TABLE_ORDER,
+						NUMA_NO_NODE);
 				pud_init(p);
 				p4d_populate_kernel(addr, p4d, p);
 			}
@@ -271,8 +273,11 @@ int __ref kasan_populate_early_shadow(const void *shadow_start,
 				if (!p4d_alloc(&init_mm, pgd, addr))
 					return -ENOMEM;
 			} else {
-				pgd_populate_kernel(addr, pgd,
-					early_alloc(PAGE_SIZE, NUMA_NO_NODE));
+				p4d_t *p4d = early_alloc(PAGE_SIZE << P4D_TABLE_ORDER,
+							 NUMA_NO_NODE);
+
+				p4d_init(p4d);
+				pgd_populate_kernel(addr, pgd, p4d);
 			}
 		}
 		zero_p4d_populate(pgd, addr, next);
-- 
2.53.0

