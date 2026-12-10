Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903838;
	b=vo0n6dW0TgBJm4C9x/JkiZFGSKsDFwZdCsFWYh1KtPt/Bs+gZBqlDn4Fb/QW7xGmupOk
	 sSZEGoNeEEpAf6lBAC5bbz0ygJK1G01jQ67CvzzMqgOEahYY/Nd3Z/8hI/y26qas1Gslz
	 vbOd1qkCXVA53Vz2WODAeV2Nbn3Ch2DpIEZmW6AlVjnzfMXfV4LZulOCtNQNGCx0oQzpv
	 wfC9Q5YZMeuQu1gw6f9xVezM5gQmUSMmkbi8JQUxgwbUizIA0yuCPFuJcjsOqvg4bPeE/
	 CoHFPVi+/vdY/BgBzJg+ZW7BtdQfA5vGWcJCg8B8d9ozCrgNqa4CDHfBxeQUkudDvDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aabLx5ggP3n+XT4WWq5xzIc4/T0taOyG0C2ZxzcGfzE=;
	b=qtKowGv5mqN5CN7ybKAQsg7LZqPE+YCcOgTWYFBJOlDVSpsjPrw37+LLBhHPokxwUF3H
	 gMffFcnCRmdCv27meJJq0Hutcz3U1hB6J0sV/gMJecQre1YIticGxVAthw2HhQsj1Vo+7
	 9DMCMHjxHGFKLe0fLtcpHCt/hb+dpEieaDVEMyjqKUaGH3Pdhjn0c/1W1aYcu6tbEi4Ry
	 VI9cf7O3YxhiIVr8JBQ6mqHJAJ3B+Tr3ZfUbwntJ6KDHWPJLKklFQ5djAdtLMzYM1yovS
	 VLLNo5yMfEJIPYi3RkCP9pOr3NJVbD6sucpPxajBIb6bDOuBd0zLNoZr0upQitcMeYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Xm9yRzWP;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D15606A6A6;
	Thu, 10 Dec 2026 11:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D15606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Xm9yRzWP
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LpeAh3495366;
	Thu, 10 Dec 2026 11:56:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=aabLx5ggP3n+XT4WW
	q5xzIc4/T0taOyG0C2ZxzcGfzE=; b=Xm9yRzWPbFnIhfIvt07rkSY55IJ/Ab5C0
	cL22AS6qOZ6iyvbth5QHuIe1HhBeJaHPhrRrAalqAB3aRlSAKTSVoFX8TjQdReWt
	IMTz0XRG+rbYHfof+k7J87THLxB+Y+FPOZHreED28Ygf92zMxUGTgoZ5pNlLDz4j
	O2/00tLJk0gTY/JmgsJC21bH91mkZ23tiG5j6DBOQZHDKMJuVtNTCQcNOjVnAvT6
	UIhS0iOD+tiCvGC2Wk9LA5i/K10CM1qR00pQOofzNvhuzpG3KSn6zHsRfKgwNH5B
	ePx8kRSG1SCKftOeeX7RsfAd5XmRXlLU+Eh4WLaAX1w839RtKEJbw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qnefv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:41 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7ABV31052789;
	Thu, 10 Dec 2026 11:56:40 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6dkeg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:56:40 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABudOH45089046
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:56:39 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0C1B15805C;
	Thu, 10 Dec 2026 11:56:39 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 381E75805A;
	Thu, 10 Dec 2026 11:56:36 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:56:36 +0000 (GMT)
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
Subject: [PATCH v2 7/7] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
Date: Thu, 10 Dec 2026 12:56:13 +0100
Message-ID: <20261210115613.2684136-8-hca@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: AxO_3KWMYaPU0IrX8L6z7sl7gZAic5gi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX0EfCcypdF4/7
 ZCPLsfv/xMQDunWJYclj7ado/4RYLLL2WjuukeUbqPXdkPFfyTWNvIb6N5MEjvLLLKB2ylbL+40
 CzICB0Ga0EaLpcOWvkr2mJSGQCqQblURf9QIi7Q2I/rFLocZ6vtli86PHTB2fNO9uzOELXc3gh0
 NzvOPzVwpJjYtHPAJVdwC8G/udlIg4D3soj/bpUAC8/CODiZyovYkUEcmmMIack2S9gGduFxEDk
 KzZRmnoE89RT88lUvnZBNhMfS7J6fhcHTaqkRsyyP1Fu95XURV5l28964Lmzcsk1oGlGFZoF2DE
 Le8e6Gf7CbU1FIooEAdxinpu7QMC4wOa3G+wjzl62bz4TgMfgpNCmToGqPU+FfWiz8vxt3WkK6V
 d9X0n05fHFAQiMIWvLqfh4mdPztH2UGg1bOYivnvcZq6SzJ0ccG4OuxRyYKI2U0zukcc2I7o5Sx
 2csGX1mByqqCrdf4tZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXwYdUQHYOhsuQ
 QDuU7JKMgvTfiuqx7MHXzxC5/fpxoA8Yaf29kjNdsUexfTwKoKCznwK+10IwlMKqh3s75IjCXFQ
 AxkPZw5MhrqkyWqMZOFcfEGn4NCGr0k=
X-Proofpoint-GUID: AxO_3KWMYaPU0IrX8L6z7sl7gZAic5gi
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1a9379 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=qpQjZc4ZBBN4QVRS-0kA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100045

Commit 64e2f60f355e ("s390: Disable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP")
disabled HVO on s390 because the HVO code performed direct valid-to-valid
kernel page table updates via plain stores, violating s390 architecture
rules.

Now that generic HVO provides vmemmap_update_pte() and
vmemmap_update_pmd(), implement them using the existing
ptep_replace_kernel() and pmdp_replace_kernel() helpers.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/Kconfig               |  1 +
 arch/s390/include/asm/pgtable.h | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
index 7138d923d86f..50969070609d 100644
--- a/arch/s390/Kconfig
+++ b/arch/s390/Kconfig
@@ -167,6 +167,7 @@ config S390
 	select ARCH_WANT_IRQS_OFF_ACTIVATE_MM
 	select ARCH_WANT_KERNEL_PMD_MKWRITE
 	select ARCH_WANT_LD_ORPHAN_WARN
+	select ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
 	select ARCH_WANTS_THP_SWAP
 	select BUILDTIME_TABLE_SORT
 	select CLONE_BACKWARDS2
diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index f7ebe667b9c6..e16be3c55a6a 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -2059,4 +2059,18 @@ extern pte_t *vmem_get_alloc_pte(unsigned long addr, bool alloc);
 #define pmd_pgtable(pmd) \
 	((pgtable_t)__va(pmd_val(pmd) & -sizeof(pte_t)*PTRS_PER_PTE))
 
+#define vmemmap_update_pte vmemmap_update_pte
+static inline void vmemmap_update_pte(unsigned long addr, pte_t *ptep, pte_t pte)
+{
+	ptep_replace_kernel(ptep, pte, addr);
+}
+
+#define vmemmap_update_pmd vmemmap_update_pmd
+static inline void vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp, pte_t *ptep)
+{
+	pmd_t pmd = __pmd(_SEGMENT_ENTRY | __pa(ptep));
+
+	pmdp_replace_kernel(pmdp, pmd, addr);
+}
+
 #endif /* _S390_PAGE_H */
-- 
2.53.0

