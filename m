Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663402;
	b=wpqjL2a7ROk8/xoEU7xmgG/DNhSt1PCtZKR6aAY0VQUy0qY7+llK2tZvqruy/g8jyRnb
	 hOCMEVCWqlpte+2/ZrTs5UQ2Ksw8xu+YW78pvSo7kzuGql9fp+kleXmN2n68DTIhbFlHN
	 RZjz36O9wPYhzHtqwOi9GRAplVdvm5p95acVs66LZtQdxnWTdXd5n0aHXTnp8qdRn9v+w
	 h5sRqYl0mtnG1LV6Kr1D74Hj0r2A1tGgNI7EsBleafWxEzvogWm30AeBMi6dR3cvUCDeu
	 ruVBj+PjmmPf5YitLRv86bEnB+7pkrF8g9lnbBEzBLBG0ZiIgQTTvplhvRA6Sgfertw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4an4tsO3NR/HzQ1LYpWNTruuxpTZ9RUs/Mi8zho0hq0=;
	b=L0S5ZMzM95GrIhrmAA7MQd5vOKzpVTT7+1y/TUMXMggXlEyEGkNj0HDdNM2UHCfHowPD
	 CgM4pVRFT1QzznmwUHGyZY+qlz7Cce/zU72jbuRz8rndJxa/BLWkt0u70wBF9mHxVW90I
	 jaHJthHeX+/bBQ/D8HXKdhME/NxRlUr83fT+gsUdxwyrjGCrLPInke08Qr3xUi80RgSLv
	 E3gZwbWHAlCMvLXzJIAHIfp2VX91nVfHptAlxFzAPHwCrp8chUuD01R4Y7yRQsKdQPn2d
	 LOW5By2ByCIechYGDBvwA/THlGm/yS69oYUd9R7WL1TIUw3Uyg9cKGqZjBjgH7BGocw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VmsT7YqD;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70891606A31D;
	Mon,  7 Dec 2026 17:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70891606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VmsT7YqD
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUhDI2662762;
	Mon, 7 Dec 2026 17:09:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=4an4tsO3NR/HzQ1LY
	pWNTruuxpTZ9RUs/Mi8zho0hq0=; b=VmsT7YqDOZslFQCe++pQs2jwiCwG7FWoO
	fHX2oW+xHNY8cncNSI3NSlwvCYurDfjqA8pmBhmfbamuIyHvMIfQ/v5kqEUBKy4E
	cIM1c+/abOBhlw/A+mO7wXxxlBFvkP3r7iQbpiyl0gV2d6ZECaVrp1ApMDZzkItj
	nzLpQeW/9Yy0RTjoXkLOHk2d8kBo9aCNvCriwYsVXSf3Bdkr1ffVDjQM9nF8qc2w
	0t28zmQDLrerQzhXVKMWC4KPYfXFuwDImKKSZlVqHAfPgjiEf+FT2q7HEX3XxhxL
	7oL5zFHr9WuPjKDctixKYTbGwMaiH8Wh+uD3hx83z3YEjEjyxq1UQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s1u12-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:09:58 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYRdZ2805652;
	Mon, 7 Dec 2026 17:09:57 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxnvtt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:09:57 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7H9tPN29229714
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:09:56 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A769858058;
	Mon,  7 Dec 2026 17:09:55 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CBF8658059;
	Mon,  7 Dec 2026 17:09:53 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:09:53 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v3 3/5] KVM: s390: Fix race in _do_shadow_crste()
Date: Mon,  7 Dec 2026 18:09:44 +0100
Message-ID: <20261207170946.56593-4-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207170946.56593-1-imbrenda@linux.ibm.com>
References: <20261207170946.56593-1-imbrenda@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16e866 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=s9Kynd8IFcQ5sGu6SdYA:9
X-Proofpoint-GUID: Y5pD8DRg805cfzUdboJk2HMRXwOBhnmw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfXxZOAlyj459rB
 PmTpE2NqVdWi1pB+6EKjMHsUiB6OvVnaUEHoGVa/bwzn2CSZNxS5Mx686LXPO2h6W+nnVHm42FA
 VRNOLSG6X9rex/0K7DyMuTnaHhUJQu5Skg9qyZLfIXxp6AmFr2kbx29YF4RGogwoWJSw3prnXQe
 1zUSJOBtAjgjOe6gkYWtrDNqCv62zkW5MVwWEjyiwbZvY8A/IvqyQbjD0J4xhZKBVqraZO9jUdU
 E4jWmVq1shONzN2tNjwTnd6YLvfRhDTtnU1uq5fShZxnVG+G5krC/bjuEZ/Pus4IvJSnUN77KJq
 w+91y3ac3q62uS1dhDg7LcQpd7gZmbGPGtJHwigijzPLCSKhX3lzeByM2OlZgMh4zHV3L/497dj
 j2KhmyRf9Z0xQsK6X4huRzSliZGc4kqiu18BTigBpvDWZWBjzYt0GE5CHXSEOcSxijRIFkBscLL
 7ZMNS14JiM5+durgCQQ==
X-Proofpoint-ORIG-GUID: Y5pD8DRg805cfzUdboJk2HMRXwOBhnmw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfXz4OfVT3x0TzD
 1GN0o6ilEm1/Lil+R18y/hLFykxAYM1firOVLSzzAy1W+3Q9L1PVdyp1U+Dtu1NeOPAJRmYf/rL
 ldO2tZyhhfhG3dYQLsbD9q9EC7mT//o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070057

The compare-and-swap loop in _do_shadow_crste() does not check whether
the large page being shadowed is still large. This can lead to a stale
entry being installed in the host gmap.

Fix by checking if the entry is large, return -EAGAIN otherwise.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/s390/gaccess.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/s390/kvm/s390/gaccess.c b/arch/s390/kvm/s390/gaccess.c
index 158af3415e2d..505390a80786 100644
--- a/arch/s390/kvm/s390/gaccess.c
+++ b/arch/s390/kvm/s390/gaccess.c
@@ -1481,6 +1481,8 @@ static int _do_shadow_crste(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gpa_
 		if (sg->invalidated)
 			return -EAGAIN;
 		oldcrste = READ_ONCE(*host);
+		if (!crste_leaf(oldcrste))
+			return -EAGAIN;
 		newcrste = _crste_fc1(f->pfn, oldcrste.h.tt, f->writable, !p);
 		newcrste.s.fc1.d |= oldcrste.s.fc1.d;
 		newcrste.s.fc1.sd |= oldcrste.s.fc1.sd;
-- 
2.56.1

