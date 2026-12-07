Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644768;
	b=RBxBPHc2wVzXhmbW2Q0fBtuLuSmLnrwe9n/fXwBvSfSXdygq4rkYhuiw2kI6M1+LNzHu
	 T7qyetjLmfdJ7m/vyYOggdaIVycHOsx58LQfIK+SRBxJLL5i5mHxg094d9WuAQEO+OfB8
	 67AVQMmZq2XAEkWrQYBb3FsJTvNqYXMHUm3CcmaOtgC5g9V82RCl3UdoajKnhIXvi9nZm
	 i77zOcmOckN0HAr/mCbGs89BvAi0arla3Alk/8YKdHBKm9qP5+17Uc1zv6rTvSxzD6wtO
	 OTLRRAfFq7undBn/9hBI2qKTVhIkrNIyCQEn0M5ypPkPP/j4dyB7G/5Vukcmr7lrUpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I2gLGuRpIsyAU5DiKaRpf7VjRUo/dwhIjNqNwKXCdOI=;
	b=DPWB2FY5Urbv00Oaz8DR0yjP0a0AU+qtBKKTE4F4jb0TS+ivRTCiBoU1L0srvqf6iiPX
	 ND60GH50I8FjFi4ONns30yYDuoY407lFQrbl04lkIt6m7Sm21u28DgqJv695jqUU7RPc0
	 lfxfvNR81jCCngeNaUAklI/FCAhbsfyqn4a5AAU+h1vls3TD7Ic4NaDkAp0v1GAV52ToN
	 Ofrp64ZCPMV5hTaWNtzz6/aWj35pcdDYL+Y+hlE4WXaIWP50UG+93N7C09ni0SItkbJQP
	 noEJa80a00VmUq70pTPabHMyPjuqnTvsElqr71k2ZvLLRxFW53249+VpGInihExGj5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hnpMI1A+;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528C8606C676;
	Mon,  7 Dec 2026 11:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528C8606C676
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hnpMI1A+
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUOTw1898757;
	Mon, 7 Dec 2026 11:59:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=I2gLGuRpIsyAU5DiK
	aRpf7VjRUo/dwhIjNqNwKXCdOI=; b=hnpMI1A+6VY6Ju/vewplMd+AWcs4zpkTR
	alChI/UEEriwtrwIHMxGIsVvpVpAjl4GtLU4BE/ZHP9DraMvhlXGGtY/VXVlCHcJ
	Lu4Q8gfSrS1hL4RQee06/ZG0e1qCXoJqw+CnkIXxPv5ARoOv4N4DmCsjgWqo86qy
	05L1q4wmi4ETyn0JfYYvGj4x0j4xipc4zIXUOu9wNUnXBd1V/6zjg/5PIyyJOoCM
	Fr5XtE+NRdhKCrsvFEI3sK80O3N77M48/PYvOjrP9ZrdeROf5ENHnAIUN6KrWywX
	x32lrlJq9RCiUlSJCv6+liNPzn+THEmFajS+WNkLMOhQAlZsC/pEA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c8j14-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:59:24 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYEmS1242978;
	Mon, 7 Dec 2026 11:59:23 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gvs13-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:59:23 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7BxMs025494080
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 11:59:22 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 65B8658056;
	Mon,  7 Dec 2026 11:59:22 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8CB175805A;
	Mon,  7 Dec 2026 11:59:20 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 11:59:20 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v2 4/5] KVM: s390: Fix _crste_fc1()
Date: Mon,  7 Dec 2026 12:59:10 +0100
Message-ID: <20261207115911.155224-5-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207115911.155224-1-imbrenda@linux.ibm.com>
References: <20261207115911.155224-1-imbrenda@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b169f9c cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=gzfbrQ9XVValjTpP_lQA:9
X-Proofpoint-ORIG-GUID: cUDwQ3Wfj7pAqlB5zL16igGvlwkZflFJ
X-Proofpoint-GUID: cUDwQ3Wfj7pAqlB5zL16igGvlwkZflFJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX3jRlsvb1FZaB
 nxtlJdaRsW+fP5mB1mOxJVuw5bdroS0pTNMwBpETdYDJCO6NA8D3ryxjPx8QnS4Xd6iByb3c0bF
 AQA7aANCKgCZTuALM9mKGBZ3dqeUrS0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX/T1TbF9cjk5Y
 6eJ9IlaBSWAc0OUfp2PEp3n+jaWBEeSJV9oIcZCAwUKcg3rfgE4FK0BBWCVOMPi1mE9M4VFi9a0
 uomDY5XSPkWq+PhnpQTs+CNiXHvQYvmGCsm8zZYfmGhng/mV8AlbX04h5rMQOIMYY9ZtjnJBL1b
 zY+Yz0Kj3MQ/nJUBq4NhZUrvbxiZPbEgUJBW4+rznlo7LhS7RiZAlDMZKiPPdHog5BXv9/t3OYB
 Cnun1kzS4t3bNRYiuPfl0CFGpYiJUulE6bZGl1erCqnD0HNIp6nUkTMmZzvH2vaNHHoeU3DjaLs
 i4qrX7qSEYpV1wBz/CfWC1QM1fwblSN2Rn3IQCbOSeEfOZ85EzAmKegReOOOBx9+xlYHUui8nQe
 b5iNebd7F3QcDnytjxwLcdKTTDMQCPvFUJttNXslICYTE2+q95UMQugU7ajt9rfwRqJcAC4fj7h
 2rgZEq8TvTyuyFAcmMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070035

Use the appropriate mask when creating a large region-3 entry (pud).

This avoids having stray bits in the lower part of the address, which
can be picked up by other functions and cause wrong addresses to be
mapped.

Fixes: 5a74e3d93417 ("KVM: s390: KVM-specific bitfields and helper functions")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/dat.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/s390/kvm/gmap/dat.h b/arch/s390/kvm/gmap/dat.h
index d273956b3eb7..02645ae79ec0 100644
--- a/arch/s390/kvm/gmap/dat.h
+++ b/arch/s390/kvm/gmap/dat.h
@@ -456,7 +456,9 @@ static inline union crste _crste_ucas(kvm_pfn_t pfn)
  */
 static inline union crste _crste_fc1(kvm_pfn_t pfn, int tt, bool writable, bool dirty)
 {
-	union crste res = { .val = PFN_PHYS(pfn) & _SEGMENT_MASK };
+	union crste res = {
+		.val = PFN_PHYS(pfn) & (tt == TABLE_TYPE_REGION3 ? _REGION3_MASK : _SEGMENT_MASK),
+	};
 
 	res.h.tt = tt;
 	res.h.p = !dirty;
-- 
2.56.1

