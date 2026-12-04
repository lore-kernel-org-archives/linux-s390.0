Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402283;
	b=XPNo1svogiAN4P1w7KSKjBdKBEhv0F/Xa2d0whJmscebQpeGdtrKzQzoVc2pJ2KbstM2
	 G/Xt+ZMMXHhPlkt8gCdqt9i3dsY6VqBKGXSoBIkvUZjP6oBqP33huLKScrIclTLB7Xh7g
	 6R+7cOSFtkyhWhqw8qOT7s/iAMzM0FZwxvcS8l/9I1Hf0fC2X9M64bChs5ylEVpWv0Loh
	 JU5D+bzoZA2S32ATAIcPqZjKrEmVb1YnoPdICYjrbQ18+j0v2KGLRG5RXfpXG33K7jwPq
	 Lg97M2xNECuTwH+oNtHRaWRRD6mT73SIlRZy2z+RZpsUepMDcIx29vPRL10VX2FLRnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MXoOv9NMDQAEM0OdIgpRS/OuHtQe3GzB6uecgBCCe6o=;
	b=Eq33dywboHubLD62ilhy+VUjWA8rMiCakgcX6XabsQe7+4sXL/Fo5XmOtvIXQunT0eVS
	 74ni4ov6WKknPme4clpOjevXAt1qULUtMLW+rscvXxWNcGlGETN14qh/skBQkYmGirPsi
	 s5+pm2B2J12vfi2B1N8kRNK4P1FX2GG1l4Tv14AqbUDOAdi7LVeoKe9T8vjzudEmlrTCC
	 gobdGSLFISRZ8kFSFzgFpr0TsKh1NRm93spe1kWwJtIJ7zLr9IlX15pkJ4f67ZxjNxpr2
	 v1FdYBoO6hFaTQbi9etG/ad0+rcDNTANaOORaM4v2RXafM4zUPJoDc+b6f3R7oUYJ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EmNpfLxD;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C93606A333;
	Fri,  4 Dec 2026 16:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C93606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EmNpfLxD
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EZ3Bn743781;
	Fri, 4 Dec 2026 16:37:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=MXoOv9NMDQAEM0OdI
	gpRS/OuHtQe3GzB6uecgBCCe6o=; b=EmNpfLxDluyWJ5Um16pWEKXzpsHaairAj
	SBh/vryENcs8l8rFZNG4EutPWSzNqaR8f3sewafGrQT2hk0koAQQJ0zCwjVVAoQ0
	YBC0l8SK/czKqMfSXqUip3HhWua5gd+vFsmXWnMHt0zBd4z94kj207jQUMQaWVKi
	EkrppIS3w0TrBzOxDdoA/pukRC4PMXK0ooStaCe1o9B1d7luJwmA2zzDuKPK9/Mc
	i9jKiBZTuyfqD1M/ffyOZfAOKNTjCaGyvI3PsE8imHKv+0Nm6FihWy6G5fv1eZSw
	iWOJtBfHygTX3KelNC7046LS3RrVxs8S+nyV/iIcaufb3c07Ginhw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgctu2m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:37:50 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYHgi2168933;
	Fri, 4 Dec 2026 16:37:49 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1pb9b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:37:49 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4GbmK331785488
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 16:37:48 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 29DD458054;
	Fri,  4 Dec 2026 16:37:48 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1D7075805A;
	Fri,  4 Dec 2026 16:37:46 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 16:37:45 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v1 4/5] KVM: s390: Fix _crste_fc1()
Date: Fri,  4 Dec 2026 17:37:34 +0100
Message-ID: <20261204163735.237528-5-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204163735.237528-1-imbrenda@linux.ibm.com>
References: <20261204163735.237528-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: ApjNqPr7ZdJlOf28vnejb8ze4G1HlKLo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX59qdyAj6zzf/
 KcBD9Xn4oTT1EAj7a5HdxRhE2AyGqaNPJ0QUmoKM0D+aqusXKauB0WOjg1VHetA2wx6D46Az4mM
 6BkwaaVy0GnhZsqwAeilsV7iLaInsGVwvHFnOrx8LPgZ1PWMDplpM1kq9YuN7d0Cw3C4+AmpZMa
 lIqD6QvScPeAn6LwAwhN/rD+S58Jmp0ioKV5CujoeEPPZQrInkSpOcKNuEL5MblRPld9jzLC+N3
 IFp677zGK6ZaHCiJ9Hv7+Fc8eGjJOpP1HfICe9JCCYeKMbMG/Qb1dWOXq4Ds39EXkcS9E9gfOao
 uo5zBDOxHMPfJt+65gJ8SjPzBYkpFAA30Py4WjovIlao00UVRQ2S8toSBANp3+QlxQZ9eAJpncV
 +c0YiNTcRRlMZPLmO+0gtmcxqARaiUyRvsMDDvOpz82Y/FDwh0YpwKu07DDmcGZSINSJi2Bmpdz
 3uFs6H0yyWDb/4zeGWQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX8lTV3GgqHxpB
 0iR+bJXUUOVp/+gsx1HR/GE8g+bPWBXW+vSK0/pnokqDaOTjdrJrhI9DNNapWNN+iioumDH4zkF
 Sqh6/u9QaXr7mauW4mvA9jiXYmZQyk0=
X-Authority-Analysis: v=2.4 cv=AdkkjHXG c=1 sm=1 tr=0 ts=6b12ec5e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=fR9nYCwDFJ9avxx3xdUA:9
X-Proofpoint-GUID: ApjNqPr7ZdJlOf28vnejb8ze4G1HlKLo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 suspectscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040066

Use the appropriate mask when creating a large region-3 entry (pud).

This avoids having stray bits in the lower part of the address, which
can be picked up by other functions and cause wrong addresses to be
mapped.

Fixes: 5a74e3d93417 ("KVM: s390: KVM-specific bitfields and helper functions")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/dat.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kvm/gmap/dat.h b/arch/s390/kvm/gmap/dat.h
index d273956b3eb7..488fa6bbbcaf 100644
--- a/arch/s390/kvm/gmap/dat.h
+++ b/arch/s390/kvm/gmap/dat.h
@@ -456,7 +456,7 @@ static inline union crste _crste_ucas(kvm_pfn_t pfn)
  */
 static inline union crste _crste_fc1(kvm_pfn_t pfn, int tt, bool writable, bool dirty)
 {
-	union crste res = { .val = PFN_PHYS(pfn) & _SEGMENT_MASK };
+	union crste res = { .val = PFN_PHYS(pfn) & (tt ? _REGION3_MASK : _SEGMENT_MASK) };
 
 	res.h.tt = tt;
 	res.h.p = !dirty;
-- 
2.56.1

