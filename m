Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663404;
	b=2AxiAIBfSOXPwU6sj35mX/2M9qGGTqNgorNuxc5kfYKC+5dBtYa1HeKfaQKe99m8eqAv
	 8i+/tADu+EVsCjOZJ+6DU+GMLFOhjbcSFgzDichSES1GBgdm4jrv/2NS/HrfjaH7bA/ov
	 a4Day+Vdqg6mSRKGv795zQhOKy2wxfVxWeT1hi9mWhHLoGCLWKhU6SrUw5hGChmuJk5wQ
	 0N2j61uwVSQ0ljIASAV9TS1tYsaJgOSilnFQCiPUOTZjXIupcHpjaCVIlz83QEnt2ZZpR
	 CgifQHXWSSbnNp92yjRFlCia76Z6VsGiCi6amdKKI3T0Uq54vzokIIcCWRDDED9tmVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I2gLGuRpIsyAU5DiKaRpf7VjRUo/dwhIjNqNwKXCdOI=;
	b=k3eMZcJ3kNjy1gIQNvx63qW8k7KtUd5hsP2dWOhFmBGtGcUoSvng7AJ/XUlpYycCuyx+
	 TxEebo14VmF+rVDgsWtzIsUnpCAencV9DvXazOVaKbFdv6TwpN9+9YTiEqElgOl3F7NG/
	 sFfqzDkd6I9/m/rya6vdLmYb0kIjrUtC2wCTTsDXZkJ7g3oOcHhjxXVwimOJJksfdiwqY
	 mby/dvx3iDPRPJZ1OZhG6fFEAmsRDA2RJI3c0ca+picKzSa62vhrG5Js/llV1ltZEH46U
	 Emk7l+7SxR8pwAouFQqNRFvhX9nsBNs6HSJn/EZFfkjb31jC2BNsQ9ZfDTHWm1ry7ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=saRyP8f4;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD097606A31D;
	Mon,  7 Dec 2026 17:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD097606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=saRyP8f4
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUj7n2647075;
	Mon, 7 Dec 2026 17:10:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=I2gLGuRpIsyAU5DiK
	aRpf7VjRUo/dwhIjNqNwKXCdOI=; b=saRyP8f4h5pVfyBWx4mgtlScWqQzETmK6
	SUn4GVSp8Pn1SrMSzA566dEbGjESlna5wrlSQUZ6Up+T/Qwx6+1CDgRgzQZRZFg5
	AvxYXH7ODb2486LB2ULN7p7TjC4tWbCdu5vL8/r2+qrZP1EvRTnyc0244IeVcY9T
	kuoMa8WqHNs9rG2iAGET0lPo7xXy1CrJQUkI2/JumasIswDI0Uut1TeOWUjemjyA
	ROqSfy1JanaIvjvGpfggL/QxUIz45nzC5uM/nj6d2cdL2L+ImKmtQ+9w9N7YSVq9
	AtUaE19A95duvsSaUj9w0L8WlF9kdMfmD32BzP2xz1Q9sfcdjoSmw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92ca0d7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:10:00 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYGFb011925;
	Mon, 7 Dec 2026 17:09:59 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk65q3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:09:59 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7H9wOX11272908
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:09:58 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0871158057;
	Mon,  7 Dec 2026 17:09:58 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3311858058;
	Mon,  7 Dec 2026 17:09:56 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:09:55 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v3 4/5] KVM: s390: Fix _crste_fc1()
Date: Mon,  7 Dec 2026 18:09:45 +0100
Message-ID: <20261207170946.56593-5-imbrenda@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b16e868 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=gzfbrQ9XVValjTpP_lQA:9
X-Proofpoint-ORIG-GUID: EmXYan9K5y68Y70zRWuaLliL0-Ph8nij
X-Proofpoint-GUID: EmXYan9K5y68Y70zRWuaLliL0-Ph8nij
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX0bVHp+eqFRrp
 E2AqxUWX2Ew8CP/Emhw21eDFf3gbXt++cAVrlf30bFXopxBo5RZxj1bztBNFwpLtRoOTyOyjtRx
 7wW6n4c7LSn+oI733KypzJ+f+GoiIlU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX5Fc/ONCq9zV6
 i7LBli9ZHZprc10DB0+GmfyI1RFlOJ3Ew6avwdIcVW86P41oG2IyOxGbGcLmDn/TrFgnkl5pIfd
 jAnC6dZK/eA1T/yZf/l7lGeYomPmFM0lSHWIFCMe27rxt0y3h1iawUzxNLv1/cWlgtXgaRIdXbI
 cPUtbMU2Ec8tIzAY4Z6frrBBI9hWpZwfkISdSD/Xm6bxP79rsOxJjhAuDk+Mq1GNILafimO1vY+
 wgBJ2+E0KqdENiI7e21o7OoUwSfTsB0M1eabTETll6eMT5cOUy4bpNXfXp8p8/A9NuGwODGBhMe
 x6Gv6Hn0iW+xdBVcC3BjHfj4tzf6W9Jybds8Iar6ox/N862VC90nulGu+/Mv+/gi9QV0AAKKCiV
 +jERIK5VK5xvKn5w4U/WPIfqEBSTNxDHu9H5lZBP5r9aejZgWByM3Cki6BvszgnM6EETsLA0Q15
 99VHVPYIAl5bjtsUVjw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070057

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

