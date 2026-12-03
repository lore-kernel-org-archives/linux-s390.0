Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314537;
	b=jG5Ax/shCwkNs0jMaIy2Kd0oz2rBjqUo2xOHBFS1YfIRQp56O4KpxHvQ3NuUYuvCMyYi
	 +ipsb6NMp4wIqEHP2SLj8gafgXMovvdE4yjykIiez0XHvUa07DYKnxPHje+NSrg1zuVnp
	 wlTThPsG1Z/Cm+8Fc0Yf8BzOGJnS1EYyR64qBH575vd1ekz3ubWzcSr6PG6QcS8EkA9uF
	 wigKigsNNJlNGF1ZYh5LVQZL/Km60TuL0qlMPW0Y18iGHrDA8nSvu5C0eATctVpjO6aSJ
	 PJ3M1J9J+kB7ApzwZiWXZrfntYzRgNjyveG8vhS7qW1QLvM+9TCa1DpiDhg3us5FqDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=liJ3eDWr+kCUIPAUlI/OpICDSCLLRi0dYrHXxCxQGV8=;
	b=RS2mSYzVAYzk6NnZosfYMhYaOs/sNzLNVurqrgGFO9wJ7IoI6BG47SAS3A0uPAsNTTTT
	 iis8XQTRzvPFUV7XVk37WJXcZmqrx0FI8eE60PjGhVLDZkY7dXm54cSV36dIqDJJcqGZ6
	 rZho82MOlYPjNsGglQe4pAul5DYuC0wQAL+P0Fv1hNtK+0fbAOt7/Yt87LhmdjAdceRGk
	 5FJSIqu8LhNoSss6B9wx7+2Fxt9JMsxFL+PZKa1bYlv13CDubTTzIi4CtL1Rq5gTRiUwE
	 qHROwxIywlQlj7MPGQU4RJTF7O0YrkszIOyDkHchSMwLPKDspBOqP7Pg11/pbB/ff0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pcvOuMge;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE71B606A68F;
	Thu,  3 Dec 2026 16:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE71B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pcvOuMge
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3G4Thq3847721;
	Thu, 3 Dec 2026 16:15:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=liJ3eDWr+kCUIPAUl
	I/OpICDSCLLRi0dYrHXxCxQGV8=; b=pcvOuMgeFpshnF66uS8OA+RdKwoKMalS8
	esmgIOGX1zSQWWauP5G6Xig+e9mv2yK3m8j1pjRVjYNermn20dNLyCQjJjLAWboW
	0MPbQaCHDFFlWYub2O9SN270YlglmvIunbYCLRTpGQfqPDKvrygdBpG1kfNjO7q+
	IVIVsMFc23CQLzQX5MYmRTGOZ3BCgwuTJIjHe3cZCBoSfkjhsfjSvu6/H1SCw9zG
	alMqVIieX4ySGCQRcfUH1ObM2jlYvGRX4XjIOPOM9PtyNDLZWF0BAdsz807mi0xM
	S3lA2+qNGR5YA0HvVOm1467gnyIcSitv7nfoDRy0oPZ4Ya2UWRTnA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp67u6s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:33 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fp4en654793;
	Thu, 3 Dec 2026 16:15:33 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1hfty-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:32 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3GFSWo39584110
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 16:15:29 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 588352004E;
	Thu,  3 Dec 2026 16:15:28 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3767F2004F;
	Thu,  3 Dec 2026 16:15:28 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 16:15:28 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v3 06/12] KVM: s390: Fix race in gmap_clear_young_pte()
Date: Thu,  3 Dec 2026 17:15:21 +0100
Message-ID: <20261203161527.188235-7-imbrenda@linux.ibm.com>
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
X-Proofpoint-GUID: ilvdm5H40ShYb4WXfNgf_kpG0s-UGIav
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX+uvEIXhYTjU7
 vF/PuaXpwF2+y5vo3Fufk4tM2vdCWCT1KcKvqCv2HUwhSl6mZIgAtEBIHiqtcNH2HNkHl5hB7O2
 WhtJfjOHNgCW1ND29lIVRxCo5ACQ1dU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX7YOVKyWW7y7T
 y/I2J4F3oAo+t7jbSnBVfFC15xNBR/8kfw946iTV/mpvDSH/8a8dM7tUp6ATDPocOMZWMjd0Yuv
 xKgvUDFhZYG/DiCikYXmugwHWN+mYPNJWgmq+aqvwHM2MQKUhF/cg99fQPwaGMr50U3Yg6VZnsY
 HoOmG89Dxjlt1a5MZUl9OVUzrrd9aGfxqDQBx9APVER6X4r8+ykYQozqgT+tws7HI3GSJz23ByO
 JaxDBKH+XR2ciNNX/8Edq0uHiapZ8qHVBXuuN/+oR5bG4s05eTWOEE8qFleA6YauVbiZOdczspV
 tH4SmtMyh+Ssg6PkhlaCTSptXWlug8LX+5jjmB7lJ3VseC5jumrw07A5qte9+Jp2MWrJqegpOtK
 Um7w3oasoBYULedqQWU0vb1VGttFi6i+TabUQ5SkAx8RmDIHTaFz0ybizIFSrq8LZ8p1zlqezmC
 Sqg3ZplVomBzDE/qkWw==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b1195a5 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=nOR91-uie9e_eXNfdBwA:9
X-Proofpoint-ORIG-GUID: ilvdm5H40ShYb4WXfNgf_kpG0s-UGIav
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030064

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

