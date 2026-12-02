Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237447;
	b=yUSvhAAuHfnbkvI2WjfX/fUA8EIrRBwLQzUKwPFGmDKL+mSEpHMTrtM3vrb81CsMcsSl
	 JKh6pMtj8Ew+KyE96nKA7F48hZsCb3hfteP57ug5f0gT2p5xhMiejdCC7XQ1l3zRXIIKf
	 F1nFncDUqeiDyaUjOscmlGRBEvYqi4d9hAz5BH00KdAkVfsKxhBMQ/XvxP5pKtNreTp4Q
	 AwwyjoVv9+k4p0MIcx7bEkuO6s7dCEY7g8CJSUnRzVdQxKmuGgcm486CY7Jbj8GRCq2gJ
	 q3nyXmKsVCuttiow1acw3fh508klew8Hl6KIfvoPfGU0hRvPjNCEcBM2UgQDD2yixUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237447;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=liJ3eDWr+kCUIPAUlI/OpICDSCLLRi0dYrHXxCxQGV8=;
	b=CkXQDTy9ONga2RFME9tiz4+D63GPVx7XuBOtVwzBvYS3f/KYK52blLKmtM+BNXcC/nQv
	 bCizWGDBECFW1a5CKdpuEIYxiBSur2VE41AlE8wV0pQeIzj4YiEIlYwd/9OJlTdbuHFHX
	 KwXsP4ZRJMHFeLRIFQ6hXNtivRc4gnbTdwd37G86JcUDVggz0mxcbTYBCjCP0UMBsGlGs
	 kObZFwYJsu6MFGR/zorGwOGgrO9eIx2GzEG8xfIcjOtjwNjTNnBM6+hJUbvR8BCkFebjx
	 hedD58/dO+mlrjOtQxU5dMtQw6VODiU2uLFga4kv6dDPtfpqXTXr80HLe6BDWL1O6TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R8auFPMC;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A58606A6A3;
	Wed,  2 Dec 2026 18:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A58606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R8auFPMC
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I4qeh1195538;
	Wed, 2 Dec 2026 18:50:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=liJ3eDWr+kCUIPAUl
	I/OpICDSCLLRi0dYrHXxCxQGV8=; b=R8auFPMCZZX8CvnDHrOaSXpa4ytnFu4WI
	hGhLdV6XxpHjhP4wrgmjxtVUEH4vlH35yspdETDiFjHo61sRKAa8FU/7Afwqpkws
	DaP15Ab5F9FGfX+pXKghBlg0jDtjP5IS7P7Qnrib7ZNC7qF9H5C+M6KTErxLXyxB
	kbHXGZYec3xu7jiAmkicZVVSt720d9F2sYsClyCnyi4q6Da6RMjzZRsRy9PXfRpi
	VuIO0u22Fp3g02Pj0HQ61O1YydmbiXKeqJFV7PplIGG4UgISJzAVNK85jckX85Rx
	vUKl1brL7y2SfVvw/8lOfHXv8ANYW35wQFPRmmEbcYejiyPWUHzlA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp63ety-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:27 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I7PLO416881;
	Wed, 2 Dec 2026 18:50:26 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv4sfp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:26 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2IoMbD27918802
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 18:50:22 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2C37320040;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0B1502004B;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v2 06/12] KVM: s390: Fix race in gmap_clear_young_pte()
Date: Wed,  2 Dec 2026 19:50:14 +0100
Message-ID: <20261202185020.241132-7-imbrenda@linux.ibm.com>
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
X-Proofpoint-GUID: uD2Tjq6l5NLJgZ5wauyEDGsZhPVA3bnD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX62EJnvvyrSvu
 i2vMyoTgGlclTfujyZymqnWWwh9ayxeHN3g5i5GfJlAumjUr8gtRRpRSLMbzWc6L/wc0RA3whd+
 xcPktbt+K4piG/Kmlh10iuqULPAWuco=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX9XWpwW1V3HEH
 QkoggcC5ck35wfG9VHBMfDWWg3Lfj2ZMZf4gDir0WImkUj0XL5esyMM2q5dZbmcHmRFD7iBY0tS
 7i/N82DXRl+JzePztyP68/mv3BvUo+Q5mJ/6frscIcZE9stcwjnza50e8BcvAfaTsTUUlU1OYcJ
 h1pB5UyqjGKPHSuAjGacnlZ9Kr6vYIBTrLOJGkr8W618Lj77oechXLNw23K7ewP+b5mK3T1c451
 EI9topKPV25RNW7XyNpf71dAdOGmK9sD+3B2ZxQ4VidYRCM2kQFa61ANSqxQqiGL5IcrqgUyCGz
 I1LtyquhAwnr/sWwcUAJyE6xsb7QrfT8Qg7f+hFaB6gxWSlqXChE1S076UuOANxhfXOMPBb7sYa
 hNe3vcqzCC9m4wGakoHbrJrDAIpr1A5FsO3YOW0+gtqE8MwfXKHCEF5O9KrLApYd3+m6KkPFaZp
 vxiwVcmJpjssKhE5WHQ==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b106873 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=nOR91-uie9e_eXNfdBwA:9
X-Proofpoint-ORIG-GUID: uD2Tjq6l5NLJgZ5wauyEDGsZhPVA3bnD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020074

In gmap_clear_young_pte(), pte is being READ_ONCE() outside of the lock
for an opportunistic check, and then the same value is reused inside
the lock without checking again.

If the actual value of the pte has changed between the opportunistic
check and the lock, a stale value for pte is used and written to the
pte.

Fix by reading the value of the pte again inside the lock, and
performing the check again.

Fixes: a2c17f9270cc ("KVM: s390: New gmap code")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Janosch Frank <frankja@linux.ibm.com>
---
 arch/s390/kvm/gmap/gmap.c | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
index 790f44a4c803..5e6db36b6b0d 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -302,19 +302,23 @@ static long gmap_clear_young_pte(union pte *ptep, gfn_t gfn, gfn_t end, struct d
 		return 0;
 
 	pgste = pgste_get_lock(ptep);
-	if (!pgste.prefix_notif || gmap_mkold_prefix(p->gmap, gfn, end)) {
-		new = pte;
-		new.h.i = 1;
-		new.s.y = 0;
-		if ((new.s.d || !new.h.p) && !new.s.s)
-			folio_set_dirty(pfn_folio(pte.h.pfra));
-		new.s.d = 0;
-		new.h.p = 1;
-
-		pgste.prefix_notif = 0;
-		pgste = __dat_ptep_xchg(ptep, pgste, new, gfn, walk->asce, uses_skeys(p->gmap));
+	pte = READ_ONCE(*ptep);
+	if (pte.s.pr && (pte.s.y || !pte.h.i)) {
+		if (!pgste.prefix_notif || gmap_mkold_prefix(p->gmap, gfn, end)) {
+			new = pte;
+			new.h.i = 1;
+			new.s.y = 0;
+			if ((new.s.d || !new.h.p) && !new.s.s)
+				folio_set_dirty(pfn_folio(pte.h.pfra));
+			new.s.d = 0;
+			new.h.p = 1;
+
+			pgste.prefix_notif = 0;
+			pgste = __dat_ptep_xchg(ptep, pgste, new, gfn, walk->asce,
+						uses_skeys(p->gmap));
+		}
+		p->young = 1;
 	}
-	p->young = 1;
 	pgste_set_unlock(ptep, pgste);
 	return 0;
 }
-- 
2.56.1

