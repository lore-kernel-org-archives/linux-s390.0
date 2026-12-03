Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314542;
	b=k7OeToyBy9pQOR5IJ9yn1jKJr+lXp6fhOxFnWNeF9esPXl/sK1J2tL09ZQyonBX+s2bY
	 IMiKD4gtCwnD9rlysuRBIA3BxA+VhJalIYZL+/HsgulaVlmiYeDVTZaZtDwScaRyJ9Kfq
	 oSaiJhhKv0fD5Bvp7kTfZGkpstGzY9lca36bKvmP4x3QHupFHITbm7o8lASoG73VEDmkN
	 Sb0j7CX3j4E3c94iWXcYVUng+uCetebgoxdQIyWDa/RfOP2Plnz4QUvuYhsuhErYNMRHo
	 xQxvD3thDwDekZYvDmtjfGEOAxMtYPiKI49mKEWNLisAQI8eDUjDMtzXh+aABo1kaGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314542;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JWaftYeG1tG9HimvxR+ydAYRwh4k6SYFYiMl3doj6a4=;
	b=Y0y3mf8HhRGkIvcvqG3VSxzvYE3+V+Cr536ucSrIzoDijMqD6RYpMp1KmlmcXc5EQhDu
	 RXUMKjifEysH097Pek8M4qyTHZV9F5TJeJw/P6S90EupL1/0E7PgmvxRCAP3Y7BYI5ekt
	 AlNaWuQYcSwSjAj7n3eB0zYcdimXQl5ZcJDa281uM7LtyF5TP1KL++/75U9GELSqB/b2K
	 By7iKZsVfkJaMZzki5pV74O2BpENXi0vPWxHBCL16/TmWQvlD/xZFzldiNQA1RXFCodlA
	 C/aCY/Gyg0Ahd3sWQlaeiomY0MeDPD8m+KNz+K8GMor4kH3kQsj5h/iUwHT6B62poaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oPPqoKvI;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BD9606A681;
	Thu,  3 Dec 2026 16:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0BD9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oPPqoKvI
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3G4eqv3816014;
	Thu, 3 Dec 2026 16:15:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=JWaftYeG1tG9Himvx
	R+ydAYRwh4k6SYFYiMl3doj6a4=; b=oPPqoKvIgfUUtHRKxbZ1lefc1oBe4Dv2h
	uMWf+vUlvKYC6huN5Z1TafLpFHzGrgJmlTAG3+fqsXiXVXpq4yLWvvLAaVGXMjWP
	jtpbgRm63n+EYwUHALN9+fw7835kL/Eial8PaoSEkBOAPV4Ef78nE5mN2Hz3c449
	G6w6S6EuGqOpZrn6OsbYEqx/bfYiSzoS4f+ZKQjm/KRRH3qidrCvzq5vND4l9hx0
	pBW214XSEzk8xUwZzzlpgWU6HyZLOUwxutrDjdijhSooqJA/KvKBAD2u5mnFYqxz
	q3bUCxTu9L3QI0nBQ0l4d/JrlOEyLii8q0yVHCLLKPFASI43/KRqw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jan7uwt10-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:33 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FpJvI1835996;
	Thu, 3 Dec 2026 16:15:33 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv8kkw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:33 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3GFTmv48693692
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 16:15:29 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0446E20049;
	Thu,  3 Dec 2026 16:15:29 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CE0392006A;
	Thu,  3 Dec 2026 16:15:28 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 16:15:28 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v3 10/12] KVM: s390: Disallow 2G pages for guests up to 2G
Date: Thu,  3 Dec 2026 17:15:25 +0100
Message-ID: <20261203161527.188235-11-imbrenda@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Vvy2kO2n c=1 sm=1 tr=0 ts=6b1195a5 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=0wzihvzkjKV-SC02:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=cSz8bIq6rPpAfU98cMMA:9
X-Proofpoint-GUID: gBqxaSV1JLNizQHbSnRP3Z3w5eSe3YQD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX8YNl5kJifFVw
 dzPJSH0fVTPSJacLSKd8N1Uk8QHwW8Cg4rl3TcINhlRqZTgsYPAOolbuZNQafYFt31viaKzhA7x
 +V4LghOYGXvJ1d/0n2zm4Mal08jBnH8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX3zNMFnGlzV6A
 lEOKgEkA8YI1xcrpmHcIbD0Mc20B6VQfmfZfK9b5kM7aNlE+jVwhVZ/+tILqSfAV80feLxYkfBa
 cLPVHaoDeekbrXOPMP9mecKGAJf5xryotiUaF+P3uSn8PbDwouOIQ/CDe7hGAN9TQjbCV/YuNB/
 GduOGYsTe/5Kc1Qn2uxD6Hg+yPlRqxa1PlcWpKzcE7DY/vcgwLQFvKL0r3XPc73KOUXTb7d3rfn
 JZm97/4HjCHm89g1aq1OswkxWOsTs+2qr9HCnEyymWxqG6qbgavRvPR33suc8VQ/JZpk2R2XzOl
 AA4dhir2L7mwmBObl2oQiRoAphF8zHV1CPTIZN6bsqCVRM99qSxUmsm7or06//s+KTCYqrmfgHv
 OL40FRnuuyh3JZW5yqf6YMisMFURsNmvCa8fipQIgo6N5GUShNBWOEs9O4M6N0Qm2mX7QzaUDIe
 9d+m3jI9KyiwLI1MRLw==
X-Proofpoint-ORIG-GUID: gBqxaSV1JLNizQHbSnRP3Z3w5eSe3YQD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030064

If a guest of size exactly 2G is being backed with a 2G page by
userspace, gmap will try to use a 2G page (large pud).
But due to the address space being <= 2G, a segment-type ASCE is used,
which means that there are no puds. This causes some checks to fail and
ultimately kill the VM.

Fix by disallowing 2G large pages for guests with a segment-type ASCE.

Fixes: 46756c086310 ("KVM: s390: Allow for 2G hugepages")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/gmap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
index 304646990c67..79eae7e4dac6 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -800,7 +800,8 @@ static inline bool gmap_2g_allowed(struct gmap *gmap, struct guest_fault *f,
 	return test_bit(GMAP_FLAG_ALLOW_HPAGE_2G, &gmap->flags) &&
 	       !((f->gfn ^ f->pfn) & ~_REGION3_FR_MASK) &&
 	       slot->base_gfn <= ALIGN_DOWN(f->gfn, _PAGES_PER_REGION3) &&
-	       slot->base_gfn + slot->npages >= ALIGN(f->gfn + 1, _PAGES_PER_REGION3);
+	       slot->base_gfn + slot->npages >= ALIGN(f->gfn + 1, _PAGES_PER_REGION3) &&
+	       gmap->asce.dt > ASCE_TYPE_SEGMENT;
 }
 
 /**
-- 
2.56.1

