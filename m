Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639604;
	b=DxV8YRn6zdlwMsl8fXi6CAVTUMn8Trd2UN7I1ZR7rbmTzAwntNCTY4OlVGUUif3C/QjH
	 66MUSq7rbOoYdDpEKWCuNKjk5Fs1iRyhUe0lCXxKcOxVA6P/NkJmpReSEtTeYDcxcrviw
	 VfKDKdEuUGgLeQacNaTyqkaIPeg4Vai2ryAXld92bJfCfTynKJP/M3/hsJK8hN6b3aPGX
	 JnTJyYl4+/xtsckh0RExlEsMscJo5u65jroXzTsQ7HOoJY3twTuno3wd3p16Cj/HukUsi
	 MXxsnNuow/9XnIosXYAFBOPJ4KpM8z33sLMnuyBAJQt7uer+fs/MIWDbuRpb3xISxwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Olan4v3nimhSjAS7Q4KgrvqAjbihVMsxCt7esAbbRk=;
	b=JT/U5+9KZsXeVkuCrafHlmGqaOh13fA8n6hG1UHs2r6v3CQuLZfdhVKF1zaTEWIlxToS
	 0IhgIPGDa5ZSGxbkCMDLNfytsNn09JOzVP4hrS6btpcfOMsn5iI7ijC8GkTcoRiX/5sXR
	 11hgEGkft0FoMbG8Vx6OUmqvLHpZe8eYu6cjxsXFAvnO7U2B3JUz9KR+75Q9IiQl0hHMb
	 tOvMC/6155gEXra1SMqBZ/AqCACfCCRJDKyKiXiVb3pCAoEXd6tcKtzsT+PjfISW0LX3U
	 RAfUSLKD5TXDLtBhU6FzJRgZ/ORrUip+3Q0j3Z9TI5fBhSYL2EX7up1FLf0Ftss3LuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tue938hK;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59316606A31D;
	Mon,  7 Dec 2026 10:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59316606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tue938hK
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AULXE1898668;
	Mon, 7 Dec 2026 10:33:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=5Olan4v3nimhSjAS7Q4KgrvqAjbihVMsxCt7esAbb
	Rk=; b=tue938hKQe+o8PdiljUu2OdtHOindv30mYDoPvouE+jVkFndlp2Lz6dPI
	E6QFj2EGk75ZBox38WnVzPt7VtrNGRkXvQyZ9nTCnqPcTcpUTb3F+3TyaMYmRx3+
	WchusCojcbPRccdjfcKNJlbK0nlXjYuBQS4UGoOEXBCf4ymSyKg9hykn8Pt13L/H
	rDwdQNtFId9PSbcyNCZJ25FmpoMwgUM94p865d1wZFtijOVPuiMARpUbspYiaK14
	PqdyzMI+x34/g1Qnj0R9rjn8/ruo4EqR05kaM4lqtBFeMZ5hpl/pBAw3wjqf0zaT
	eCOCddB1U94lhq52YAGmLH7A2aZAA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c89ee-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:33:15 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nRl02150037;
	Mon, 7 Dec 2026 10:33:15 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxmdty-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:33:15 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7AXEiX6226556
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:33:14 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5208858062;
	Mon,  7 Dec 2026 10:33:14 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 85DC558052;
	Mon,  7 Dec 2026 10:33:12 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:33:12 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        Uladzislau Rezki <urezki@gmail.com>, Mike Rapoport <rppt@kernel.org>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH] mm/vmalloc: Acquire init_mm write lock in vread_iter()
Date: Mon,  7 Dec 2026 11:33:11 +0100
Message-ID: <20261207103311.3071224-1-hca@linux.ibm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b168b6c cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=839VB1pthDUE9vMImDQA:9
X-Proofpoint-ORIG-GUID: ZoifXJz8lYMzL0DlbbrF1TfGEv3DjTGi
X-Proofpoint-GUID: 0b6CEzLfBicLVHqsp1tOozksdlCfarkc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXxlco5hK6ekL2
 jtVtLnmmivZvESKTlzeW6K23ToNad77qgDZPX1GIq5s8b+1C87QokPO3XuQ8FqCFDOkOmdzGlq/
 Y0PsEfjiT+BlJBYImdJG4PhZchQGz9M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX2yZRSD1QIjId
 Ahw74XJgpb+2Hzvy6/zPkK3ZvbxxvavY3syMJSHXJYqaSJdaXjoeOii12e0PShUG7fOPbeY7G/o
 VCIoTO9d+PxIE2sHFpaqlpevQ0n+9HsotqHW7I4h0n3kh83fKQgoG4h9ZbUInKmAeB19nNFoIdG
 VtKfZZAu4Ji0AGUQZ3e669wZBh6a1VYgy1DMiCTxoWWbyuyptItj7a06aCAx0AmyHrVip3BSqwS
 FnlXAbfEQd8oXzUIr5tH3e1hGa9/kj3K27L41Av2m3mw6M6zHLViuF8okwqQWcpqIOZcXac3dG6
 0uJXrdlah7dEF/4mpW7aCPUIfg8Y412+VvYit7U1P+QmkrGjallIlmdMWS68V899lHtfze5BVFc
 bPO54L8SxrlMrudDkb7P/xCCWcsNw9TiE1Pp4fdz9+kf9QcqeK3eRmkVlzQNEjgPGg4IGqIa2bo
 +laB83IVtf/v1HSGVaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031

Reading /proc/kcore calls vread_iter(), which walks kernel page tables
via vmalloc_to_page() -> __vmalloc_to_page() without holding any lock.

Concurrent page table modifications, e.g. via set_memory(), can lead to
use-after-free races when page tables are collapsed / freed.

This was reported by Sashiko [1] on a patch series which enables large
vmalloc mappings for s390:

"
__set_memory() holds only init_mm.mmap_lock, while /proc/kcore reads
live vmalloc and module areas through read_kcore_iter() -> vread_iter()
-> aligned_vread_iter() -> vmalloc_to_page() without taking
init_mm.mmap_lock.  Live initialized areas such as BPF program packs
(alloc_new_pack()) call set_memory_rox() while visible to vread_iter().

CPU0 (set_memory_rox)              CPU1 (/proc/kcore)
__set_memory()                     read_kcore_iter() -> vread_iter()
  mmap_write_lock(&init_mm)          aligned_vread_iter()
  ...                                  __vmalloc_to_page()
  collapse_pmd_page()                    pmd = pmd_offset(pud, addr)
                                         ptep = pte_offset_kernel(pmd, addr)
    pmdp_replace_kernel(pmdp, ...)
    vmem_pte_free(pmd_deref(old))
                                         pte = ptep_get(ptep)
                                           <-- use-after-free
"

Address this by acquiring a write mm_lock of init_mm in vread_iter().
This is similar to a recent fix in mm/ptdump [2].

The "Fixes" commit introduced acquiring init_mm lock on huge vmap.
Therefore select that commit to make it more complete.

[1] https://lore.kernel.org/all/sashiko-outbox-252751@kernel.org/
[2] commit 27c32e553834 ("mm/ptdump: always stabilise against page table freeing using init_mm")

Fixes: 26444eb71465 ("mm/vmalloc: acquire init_mm lock on huge vmap to avoid ptdump UAF")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---

Based on linux-next 20261204.
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9

 mm/vmalloc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index aeb1cd4a5385..873ca016bd79 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4917,7 +4917,12 @@ long vread_iter(struct iov_iter *iter, const char *addr, size_t count)
 	if ((unsigned long) addr + count < count)
 		count = -(unsigned long) addr;
 
+	/*
+	 * Avoid use-after-free by concurrent kernel page table
+	 * modifications, e.g. page table collapsing.
+	 */
+	guard(mmap_write_lock)(&init_mm);
 	remains = count;
 
 	vn = find_vmap_area_exceed_addr_lock((unsigned long) addr, &va);

-- 
2.53.0

