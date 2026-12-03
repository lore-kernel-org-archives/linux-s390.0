Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314539;
	b=KoYoBSSSnp6G36meTpNTJnWFhbeLpqrYPmZ2mJfM79dCXuJM3gyPgmjPyArzPcxEcS0m
	 TIiyYe4nb+1RDjMUK2GadezROIF099fgYH1nCbcTM5Z3SN2lt5dVOk8mR+740RtOK4BPp
	 nIPOu+imeG1g9T2Mfwr9Zwg4+S0rK7ddIky+GI1WEPpABpABCRUxsMoUKXxYl2aptpfoV
	 w+riGvrKBSXgkNb9u6VQlYF/8DFX1gXDvGlmTLaaIw9BrmdJ+0Foas2pl4j9ogX2zwbT+
	 xoanGYviO/fHQr00ioYwE1MNB3jHlBf2p5YmEEu4mmIgUUEWD9+Ee6pxKPFnvNa3idA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Jwhq6D6qAkz5J+6yy/DadVaLomImqc/K8XgzJgOzxAc=;
	b=0hkXkKPgxQbrrb0ljWoQervG5YhdA376cDtK5wcvBvHSA9pMXUhU0Os3EyhwGmDSwRcT
	 Q4iKaatMLpJSEQPit+ROZIBP0CJ/mccZk12b37ST9I/Pf4DIrNaVmj9LeYGTQ10/9vXhk
	 SqO05/5Lrwohx8fLu8+CYUoJk8/Zd7/yfcYiqkzuix+hurC0m7HMzlETbf6GY5e/QqUvM
	 CG+HQ+YyLZkCCnFVQtFmS2j3N6i/jnC9e2SJfTsL9mubG9Qb7mtoN/EocHwvVvmYqvMWL
	 W6TwUKcBO2vdoBineTMx7eF8PyZuZTx8TugUFCwewuWIeQBo2OBIJtoqSwsqdof/68A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZGkNnfbv;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B90606A69A;
	Thu,  3 Dec 2026 16:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B90606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZGkNnfbv
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3G4iOT2575094;
	Thu, 3 Dec 2026 16:15:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Jwhq6D6qAkz5J+6yy
	/DadVaLomImqc/K8XgzJgOzxAc=; b=ZGkNnfbvTJoCzfC03I3kJJaZlWG6CmxVv
	HULl9U5DtM8Ca30bkqVReG11rWu09+nCZLovmGnyXoeNVU4Y97PcD11UjziXkQ6s
	57OPqaQ8Iy3BJKpGPa3SSVeaQbiqsbVdwgZSyr8/OGvQrENqdGjqYG9D5zKfDj0m
	46XfIWjUTqDiu+GKpP8akGN1qCe7XteQb5iM+oPXGrjtsCCYQhlFqaMXpeCzeqxL
	vHe0cV8AAY28iKDpVxJsriZnAaYrAptbbrpaB2hloubbqd/LYA/N6IfgKFGS+SZY
	6YMFX0duduMTYZSUtW0rzW3xiQGZZ7u/tv/+XWMWvCxUWxua1JnjA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchyvjm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:33 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fp5ZG3800124;
	Thu, 3 Dec 2026 16:15:32 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq94wp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:32 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3GFSNI42795412
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 16:15:29 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3302D2004B;
	Thu,  3 Dec 2026 16:15:28 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 11EED2004E;
	Thu,  3 Dec 2026 16:15:28 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 16:15:28 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v3 05/12] KVM: s390: Fix soft-dirty handling in _gmap_link()
Date: Thu,  3 Dec 2026 17:15:20 +0100
Message-ID: <20261203161527.188235-6-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203161527.188235-1-imbrenda@linux.ibm.com>
References: <20261203161527.188235-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX8M5W0gMni/Hf
 YT+HaniOvFUSUw4hzXIvjswfxwQmKUn3QutUsrQZK2wJpr92bPoHPHRVWjoqJtKsepj9Js1FXYY
 w74lCtS3Jzyi5pyJJ8FHH4avEgq3VAQdzL8K3ujJ06vncZ9aD730HS/5qevgcaU4Rkpd7qQbQjV
 k7V+7OiUFLPQG7ubbekbZRq+FmEPI52e+nrF77SZDMs7TP5c+esIIrbWL+TlQ32+RjsGZnSiZtN
 /Wz/R13pSNp/OMaREMonLBPkaoiSMer/gJt/vW7SDLGue+bgvzyPR/TgsCGmy1SQsJlWNpHCKpi
 aL2mIrXQx9tHYqIjY+iSVVfIhyWCOddidZkPEnosnEHz1B75ShomvyNsCY/mebFKlj30B3WmSzs
 uFACBuvKIXGWdAsh1oxd49+d14m7Fl5AhYMoL2mbQEINcDZoaVe9o5EQ7cR1UnnxTIoKDMkpO9t
 ndmahq3orcZGOTMvcZg==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b1195a5 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=o6lQO03veSDV3w01_vIA:9
X-Proofpoint-ORIG-GUID: 2qZcPtMYw9WajE2-FO048ebXS59ggr_w
X-Proofpoint-GUID: 2qZcPtMYw9WajE2-FO048ebXS59ggr_w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXwWiRrG7tbh+m
 cXvqoFm3nYCKsyrzZ7/SCF26k210OLSAOI0+x0L4b7B3gJ7YA1xcs5Rp1KadQ2nMHWZcmEG/QsK
 xt33cCLTRUvQSb09Xc7FNcGlqgHV7bk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030064

When resolving a fault in the slow path, via _gmap_link(), the
soft-dirty bit of the old entry is used for the new entry, overwriting
whatever value it had.

If the new entry would have set the soft-dirty bit, it is overwritten
with the old value, potentially losing the soft-dirty status.

Fix by ORing the soft-dirty bit in the new entries with the old one. This
way a soft-dirty entry stays soft-dirty, but a previously clean page
can become soft-dirty.

Also fix improper check of the old crste. Use crste_none() instead of
the improper open coded comparison to _CRSTE_EMPTY(oldval.h.tt).

Fixes: 94fd9b16cc67 ("KVM: s390: KVM page table management functions: lifecycle management")
Fixes: 45921d0212d4 ("KVM: s390: Fix gmap_link()")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Janosch Frank <frankja@linux.ibm.com>
---
 arch/s390/kvm/gmap/gmap.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
index ef1243ad4e54..790f44a4c803 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -825,7 +825,7 @@ static int _gmap_link(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, int leve
 		pgste = pgste_get_lock(f->ptep);
 		oldpte = *f->ptep;
 		newpte = _pte(f->pfn, f->writable, f->write_attempt | oldpte.s.d, !f->page);
-		newpte.s.sd = oldpte.s.sd;
+		newpte.s.sd |= oldpte.s.sd;
 		oldpte.s.sd = 0;
 		if (oldpte.val == _PTE_EMPTY.val || oldpte.h.pfra == f->pfn) {
 			pgste = gmap_ptep_xchg(gmap, f->ptep, newpte, pgste, f->gfn);
@@ -841,8 +841,8 @@ static int _gmap_link(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, int leve
 			newval = _crste_fc1(f->pfn, oldval.h.tt, f->writable,
 					    f->write_attempt | oldval.s.fc1.d);
 			newval.s.fc1.s = !f->page;
-			newval.s.fc1.sd = oldval.s.fc1.sd;
-			if (oldval.val != _CRSTE_EMPTY(oldval.h.tt).val &&
+			newval.s.fc1.sd |= oldval.s.fc1.sd;
+			if (!crste_none(oldval) &&
 			    crste_origin_large(oldval) != crste_origin_large(newval))
 				return -EAGAIN;
 			f->crste_region3 = is_pud(newval);
-- 
2.56.1

