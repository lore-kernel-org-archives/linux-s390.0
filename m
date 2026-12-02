Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237445;
	b=3YPi1iMkqFubVN8o1k0lLDYVTa5Ia7dJpaWFbeMwGNq2JrAmeAJT4a+fnu9MAGm3JPhB
	 eLH0KxT+8JH+xKl0/BWabTW/r//l4cx94kiEH7S6TvEgT17e8YgyG0KXed06o87WEYPt4
	 ke409BLx+p7lhnYg5aOZgJ9jSrjvdMUiMOTXfO581gBIBiwMRLpI5AOxBXUYMgwTuNzga
	 KmaBZdbbuNRC04nawZpc6F9741U645gobCkPrEfOz2pNmy3kHJI0620n54NQzB0a5mK4J
	 qrMPSyB1R73ary2hesZPRaO4He16w9/tgtZEuYqjascpDwWZhOIHTm4tZ9wCdxYuHiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OY5s7R6W53xjGpRcPYuOZoMEHQyKos+peyHOcc/ZA7w=;
	b=t9KQx5/ZdmDRe7UeCZXTCGu9zOI8RmfSmDd2eF+h5GpUnpNRwvJvL0R4AFAJT91w2RTo
	 4ntyIhZrOJb5wJWs7t0mLJfwBsRvZznRiOVsi474jgUjXCogFhvzpdQ3csRQIDQKgBO1H
	 3l1ZnrrIeuY5T78HkNYMbkBCcD1L6AIbLsR7vE8MwG1xj4CtY+hPnJ161dcAt7u6psllN
	 jKGwQeG3AZmnMwBWS8NlClRB5vLQsZz+vofUwoUXHkV1Uq2mEORqbRsP9dkdyeXL502Gx
	 AAtqR5xJ6X3pTAUTZmDpq0EWpMN/zqA8lF5XsojAXtoJuFQwfJo7Bir18BjKI8hx5Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="IV496/tl";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BEE606A690;
	Wed,  2 Dec 2026 18:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BEE606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IV496/tl
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I4hJW1333709;
	Wed, 2 Dec 2026 18:50:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=OY5s7R6W53xjGpRcP
	YuOZoMEHQyKos+peyHOcc/ZA7w=; b=IV496/tlAGmr00Q9UvjdnGTxUdI8GChg6
	T23ow0IkRSbRUHhxBQdEZbeYEnWddCz/DzxbZ20Vozdl3gv4+JODYvMYh0+79RTz
	sTfmYrImcCV7jxJ5KhtX+hOeMRsKB0jNzyWizGdJMXI+JcoYAKe3qKoYbSBK1s0x
	4zFsr4e+VdkkxaQYRz0QL3ealN9zFTP/sywgy9ICAlULHNRGNP4Fceg48sDieoZd
	u3IZoDJxrttBAg4EwGnUePBiXsY3+sEnwX9zADMbJ4zzuDcQsnOjW+GZX5+dpQyb
	UQQI6sRU69pHvE0vanGIX2vQ2KE+tDb2iKeEz7kF1dcXjHm4X1ZTg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf43h6c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:27 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I7PCf416887;
	Wed, 2 Dec 2026 18:50:26 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv4sfq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:26 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2IoMMj51904998
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 18:50:22 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7798820040;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 560B92004B;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v2 08/12] KVM: s390: Fix *_test_and_clear_softdirty() functions
Date: Wed,  2 Dec 2026 19:50:16 +0100
Message-ID: <20261202185020.241132-9-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX6mcEBKTiQwIL
 z+SRBJTQCIbwHsDqken5wbQXklwNAtdJVBuK1E2tGnuXhe8fTu8cIUL9X+b0i8kgkXWnbu53ECk
 fdbFscHX1gJJd3FlvUmIDOi8YS38scE=
X-Proofpoint-ORIG-GUID: P4XTCogztWmLxCZSsrnPXtlFtGe7_zPl
X-Proofpoint-GUID: P4XTCogztWmLxCZSsrnPXtlFtGe7_zPl
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b106873 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=976DjLjq2lOgM8JfavkA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX8kyuF6rqCctI
 Iffsy6DxunODu8OoGfC0nNFrV3ISCQ+g0/TroAJBUQCUyEZXpbCqLAjekGqZoDz0dGTKkkINTmO
 qJWeSjDlaUrA2g7CUFhRMxLccuA/BtnHENn70oUmONRBhO62UMh614KjrDsNihs+49d+nkT5VRU
 a0WXSMKfMDujqZujt08zk0EHX7+8uIXpSJ0l2ry4nDBbMRs8h4wQ5g9MMzTEa7iLpMs+KKXbyto
 c0esBsUXd82IZGTRHo9ZEvSKakNg0meIFdH8+BY13uzftswZmBwndS3B1uIG1CoIzwOkELbZMye
 T96FE7xBsRrRgtFGhLJhQejMOTa0he4a6I11yh9fH3ErXBxu2jyiL2iW/FaB5VGjeSR5fntpzuG
 uo7PQxzTO1ht/8HFAIxV9s6t+62JoxIvxSyHUOCReFNGnfwnGXJiR+oKAtdDMxp1yDZlw1HrIjK
 rNgf1dOz189Pu5Vk+TA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020074

Do not skip non-present entries, as they can be soft-dirty, and need to
be accounted as such.

Check for the invalid bit together with the protected bit when
determining whether to skip an entry.

Do not set the protected bit if the invalid bit is still set; the
invalid bit is enough.

Do not mark dirty a page that has the zero bit set; it can safely be
discarded when migrating.

Fixes: a2c17f9270cc ("KVM: s390: New gmap code")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/gmap.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
index ca196a474f83..2ba3d8e4e23d 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -584,8 +584,9 @@ static union pgste __pte_test_and_clear_softdirty(union pte *ptep, union pgste p
 						  struct gmap *gmap)
 {
 	union pte pte = READ_ONCE(*ptep);
+	bool zero = pgste.zero;
 
-	if (!pte.s.pr || (pte.h.p && !pte.s.sd))
+	if ((pte.h.p || pte.h.i) && !pte.s.sd)
 		return pgste;
 
 	/*
@@ -593,12 +594,16 @@ static union pgste __pte_test_and_clear_softdirty(union pte *ptep, union pgste p
 	 * running, do not reset the protection, leave it marked as dirty.
 	 */
 	if (!pgste.prefix_notif || gmap_mkold_prefix(gmap, gfn, gfn + 1)) {
-		pte.h.p = 1;
+		if (!pte.h.i)
+			pte.h.p = 1;
 		pte.s.sd = 0;
 		pgste = gmap_ptep_xchg(gmap, ptep, pte, pgste, gfn);
+		pgste.zero = zero;
 	}
 
-	mark_page_dirty(gmap->kvm, gfn);
+	/* dirty but unused, does not need to be migrated */
+	if (!zero)
+		mark_page_dirty(gmap->kvm, gfn);
 
 	return pgste;
 }
@@ -625,9 +630,9 @@ static long _crste_test_and_clear_softdirty(union crste *table, gfn_t gfn, gfn_t
 		return 1;
 	do {
 		crste = READ_ONCE(*table);
-		if (!crste.h.fc)
+		if (!crste.h.fc && !crste.h.i)
 			return 0;
-		if (crste.h.p && !crste.s.fc1.sd)
+		if ((crste.h.p || crste.h.i) && !crste.s.fc1.sd)
 			return 0;
 
 		/*
@@ -635,10 +640,11 @@ static long _crste_test_and_clear_softdirty(union crste *table, gfn_t gfn, gfn_t
 		 * currently running, do not reset the protection, leave it marked as
 		 * dirty.
 		 */
-		if (crste.s.fc1.prefix_notif && !gmap_mkold_prefix(gmap, gfn, end))
+		if (crste.h.fc && crste.s.fc1.prefix_notif && !gmap_mkold_prefix(gmap, gfn, end))
 			break;
 		new = crste;
-		new.h.p = 1;
+		if (!crste.h.i)
+			new.h.p = 1;
 		new.s.fc1.sd = 0;
 	} while (!gmap_crstep_xchg_atomic(gmap, table, crste, new, gfn));
 
-- 
2.56.1

