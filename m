Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237443;
	b=z0np1f/OkhGDsdfJjYHaBbDZK1p8LP2BfLKXCeBtTbtBeOU8+I1RIRdc63WzwsXQQVu5
	 nRhdLqOioQtbuLd3Id6t5x2c6H0NpHTwtlvwseLbbqebjGXamzf5XAhmM6QuwhdBHT4KL
	 jO1FPc+svt0cbhRnfVJCI3cGAl6H2R3kT6BQJDxhCFrMAdAoeTHqNSaRnQ3BmuKGhO+8l
	 fzd1DqIBZYVKs8wUPQhn/472PK4Om4S/IC9ejis0XMJ3JYVvJOH2np5ECr/e2u+V6TaVs
	 xrGpgzTlrzTpya5fGknCU9MrZTQhJYknSetTMQDXidtW7kAC+Tp/PJfyRdrn7VbDi4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FjDcmPybxeepBp3rtY+XINTVPxqy4PVkSP7thJnF4d4=;
	b=bcRUE9EodgtQax130ChCTqlOYh6jEK2KkAbZZFA7Qso/pX3AtCk6Zh+Oct1VHhEiunBI
	 cPZviuwYZFqwgr5X+670YwL3wQeujh/URuRTmjsoo+LUSbri8O5oeBYPzpspDipP7H2ah
	 Lh3XBGx9MN6/QSd6CodPxMJ111NUFiJXGZFKt3erzMqHv/Uiwz2nv8fyQ7AsTQr/Ya0x8
	 vJdb/pM+MXVM6hek2z22ZfDGVqm8PGy475RoAi79xvnzmfmEO/23cWNIKnYsGqHTX4WYz
	 zt+oXps4M+yh16DseWSobJpYYj4hP5HslA1Az0eLHWk9gBM3KUyhaeh1U4cukfjLrWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JZyAvNut;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C375606A6A7;
	Wed,  2 Dec 2026 18:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C375606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JZyAvNut
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I4tAN1156873;
	Wed, 2 Dec 2026 18:50:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=FjDcmPybxeepBp3rt
	Y+XINTVPxqy4PVkSP7thJnF4d4=; b=JZyAvNutFJi2OJc6ZuQFfo5FWg08BRt6g
	+1pfx9jaKPH3FWCHeR8otwrmT5jaRlatZDeUj2AbsoSOvWcmM3gxGJoH+WspTx+x
	Tmhanf5XTdonC5HWwDFEKv2TWYyikdKiiyZ32Mr3PJeBvgLgbKHP0XHhlXbK7uP+
	I5Ag6TC/omKmSwMO+5NcqEnzHR7wu01mnFzEoghx6gMKU6joPNIBZTv4x4Hmy7tB
	jROOPFjAwiq5Cs/0RAypW77JscBHRqXwi8EeiERQzCgra0B1tL9wwEnLUDVmmQNY
	ZhIKc5lF1Nf4JvsG23wftJPUShDGlRKsgyQfBz9UR0TbfT3G0QvVA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jan7us5xn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:26 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I7SRK2383288;
	Wed, 2 Dec 2026 18:50:26 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq5avc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:25 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2IoMAa51904996
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 18:50:22 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5125320043;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 30F9B2004E;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v2 07/12] KVM: s390: Properly adjust page size before calling _gmap_link()
Date: Wed,  2 Dec 2026 19:50:15 +0100
Message-ID: <20261202185020.241132-8-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202185020.241132-1-imbrenda@linux.ibm.com>
References: <20261202185020.241132-1-imbrenda@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Vvy2kO2n c=1 sm=1 tr=0 ts=6b106872 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=nfh56TxcyHWkIauMi1EA:9
X-Proofpoint-GUID: VvtIB9JAHOQ3L7Beey5_93AXRRHDCtW9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX0JwJ+6nGyEhd
 +yWwt60tyqFJWw/l1QBILFMdnGR6gOLI0K8ZjSrqB4wov+ILhbOdHDiHH/Dt2e/vI3+wy1560fn
 CnqfYbTP8Xn0f01yoH2XTGvZYWn1720=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX51NtouO1IQsP
 PwqzeMEmbKl/BFjVLcK+1Jm9sM89x7Uw5Fei5CHBmcewlt7L30isrYQsQUyD4W/BB0R+S+rjUMU
 XFC15qkYbQIK2ND+quJzeEt2F4tQh9Uk0g6TY9loxbIlJIz5NgUKtKpoVs/NBDJSXExDJEEoxwf
 lq4h2ZY0xrXjzKyqpEqUUYN9pLJSWKMofHfduaZUKwa69OBjzkxWeStea4fXxV4s/jzdlZDM0SJ
 hoPyFHQC/cDS4QujQeXwUptKR4uSdaBcmt4PiGeN+f7h6Da+RbiPBS4uJCGuRM67St1GtqeFK4S
 ivqjmCM0AgZrhH5Of4hWs0dbR0wUdCsViKOLN3KgHONj+1mwA6hxiDIC1GeS+rjOarcF+ovRXI8
 F6MWNLzm3SxvyELWr8yGINNxHVyGMFPwKvsnfs94I1992aufqzmYd6DqRM3I1b++2uTmhXrau4x
 owNNN9U2wwo1AqaNfIw==
X-Proofpoint-ORIG-GUID: VvtIB9JAHOQ3L7Beey5_93AXRRHDCtW9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020074

Checking the size of the folio alone is not enough to determine the
maximum allowed page size for a mapping. Multiple vmas with different
permissions could be sharing a single large folio.

Fix by checking the actual size of the userspace mapping if the folio
was large enough, and adjust the size accordingly before attempting to
use large pmds or puds.

This reflects the behaviour on other architectures.

Fixes: 4204067f9982 ("KVM: s390: Add alignment checks for hugepages")
Fixes: a2c17f9270cc ("KVM: s390: New gmap code")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Acked-by: Janosch Frank <frankja@linux.ibm.com>
---
 arch/s390/kvm/gmap/gmap.c | 88 +++++++++++++++++++++++++++++++++++----
 1 file changed, 79 insertions(+), 9 deletions(-)

diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
index 5e6db36b6b0d..ca196a474f83 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -858,22 +858,92 @@ static int _gmap_link(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, int leve
 	return rc;
 }
 
+/**
+ * gmap_get_userspace_page_size() - Check the actual page size of the mapping
+ * @kvm: the guest
+ * @gfn: the guest address whose page size is to be checked
+ * @slot: the KVM memslot containing @gfn
+ *
+ * Manually walk the userspace page tables to find out the page size.
+ *
+ * This is safe because kvm->mmu_lock is being held; being a (r/w) spinlock,
+ * preemption is disabled while it is being held.
+ * Due to RCU-deferred freeing of page tables, that is enough to guarantee
+ * that the userspace tables won't disappear while being walked.
+ *
+ * Context: kvm->mmu_lock must be held.
+ * Return:
+ * * TABLE_TYPE_REGION3 if userspace is mapping with a large pud,
+ * * TABLE_TYPE_SEGMENT if userspace is mapping with a large pmd,
+ * * TABLE_TYPE_PAGE_TABLE otherwise, including missing mappings.
+ */
+static int gmap_get_userspace_page_size(struct kvm *kvm, gfn_t gfn, struct kvm_memory_slot *slot)
+{
+	hva_t hva;
+	pgd_t pgd;
+	p4d_t p4d;
+	pud_t pud;
+	pmd_t pmd;
+
+	lockdep_assert_held(&kvm->mmu_lock);
+
+	hva = __gfn_to_hva_memslot(slot, gfn);
+
+	pgd = READ_ONCE(*pgd_offset(kvm->mm, hva));
+	if (pgd_none(pgd))
+		return TABLE_TYPE_PAGE_TABLE;
+
+	p4d = READ_ONCE(*p4d_offset(&pgd, hva));
+	if (p4d_none(p4d) || !p4d_present(p4d))
+		return TABLE_TYPE_PAGE_TABLE;
+
+	pud = READ_ONCE(*pud_offset(&p4d, hva));
+	if (pud_none(pud) || !pud_present(pud))
+		return TABLE_TYPE_PAGE_TABLE;
+	if (pud_leaf(pud))
+		return TABLE_TYPE_REGION3;
+
+	pmd = READ_ONCE(*pmd_offset(&pud, hva));
+	if (pmd_none(pmd) || !pmd_present(pmd))
+		return TABLE_TYPE_PAGE_TABLE;
+	if (pmd_leaf(pmd))
+		return TABLE_TYPE_SEGMENT;
+
+	return TABLE_TYPE_PAGE_TABLE;
+}
+
+static int gmap_determine_fault_page_size(struct gmap *gmap, struct guest_fault *f,
+					  struct kvm_memory_slot *slot)
+{
+	unsigned int order;
+	int level;
+
+	if (!f->page)
+		return TABLE_TYPE_PAGE_TABLE;
+
+	order = folio_order(page_folio(f->page));
+	level = TABLE_TYPE_PAGE_TABLE;
+
+	if (order >= get_order(_REGION3_SIZE) && gmap_2g_allowed(gmap, f, slot))
+		level = TABLE_TYPE_REGION3;
+	else if (order >= get_order(_SEGMENT_SIZE) && gmap_1m_allowed(gmap, f, slot))
+		level = TABLE_TYPE_SEGMENT;
+
+	if (level == TABLE_TYPE_PAGE_TABLE)
+		return level;
+
+	return min(level, gmap_get_userspace_page_size(gmap->kvm, f->gfn, slot));
+}
+
 int gmap_link(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, struct guest_fault *f,
 	      struct kvm_memory_slot *slot)
 {
-	unsigned int order;
 	int level;
 
 	lockdep_assert_held(&gmap->kvm->mmu_lock);
 
-	level = TABLE_TYPE_PAGE_TABLE;
-	if (f->page) {
-		order = folio_order(page_folio(f->page));
-		if (order >= get_order(_REGION3_SIZE) && gmap_2g_allowed(gmap, f, slot))
-			level = TABLE_TYPE_REGION3;
-		else if (order >= get_order(_SEGMENT_SIZE) && gmap_1m_allowed(gmap, f, slot))
-			level = TABLE_TYPE_SEGMENT;
-	}
+	level = gmap_determine_fault_page_size(gmap, f, slot);
+
 	return _gmap_link(mc, gmap, level, f);
 }
 
-- 
2.56.1

