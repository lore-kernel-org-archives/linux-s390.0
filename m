Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736769;
	b=Gz3SuFdsPha4UNO0ZtwwHMhgv/cahL+L49nPwj4N2jdcBhhMXt5TNajDZAqJ1ZKlsMZW
	 m+5FEGupiQEDeozyHVtbEKDqAfaXY7YkG374K6yjd6wcTkth7vZAWG90NhdvGR2jHsEBL
	 uUy/G85APzxAs10N38dLAvsJs24z/HxOZr0lQLb/Rzx/HEGHky7ekOe1Ep+44xHSSKyyq
	 v3D7BESxPIuANL0iNSBKRPDvxmFjrRZASecuFbtiyWQaaJXVcPMsGjhWm0+7oP1nwo+el
	 GpPT37lUBlvFj+9VI1dK9lQNiMPv8uEgXvobE/L0Sv4x4jzGsfsG1X5AIxb3H3Xlhzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Vr1SNbszfPjnMqtZtaAjve4JsNcigYYU1a6qXlaFSf8=;
	b=mkxHzIJaGVZ2JKD5vU2aiR1oI2yZrOHI17sL/fLPJL1N/tcljA8fFBTf8sORxiSFX7FQ
	 Aud7a6dTNZFXsJ1Mfn1E6oXmzP7zq+g9Ioa7UHiv+XZCiTe3RTSF/LBIrubVvUVzLihpn
	 jZq8VdLGuxa4Ly4cPflRUVFNwxIbB/0AG8n10NoDXzfQzmy+kl/0A5BKAdZ1n8y/qUBD7
	 DumbenxRyyq8EkVqn0JqsVq9RcGxiEjoBV0148uAAsEBelqCxUmmUJUOH4VEPK4uifUWP
	 fQwNV1cy1yJw8F8qNBAGwhEiKpNoLwvyEu9VZ+xTGCiOiZSUo91CHsPz42SjeOThNBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cnA3rMKb;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E37E606A32D;
	Tue,  8 Dec 2026 13:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E37E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cnA3rMKb
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUCnb996611;
	Tue, 8 Dec 2026 13:32:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=Vr1SNbszfPjnMqtZtaAjve4JsNcigYYU1a6qXlaFS
	f8=; b=cnA3rMKb6++Q9SF1wBzSceu/nMLigo2sAOshsvODGSYWy3dCZKMgrdrQh
	vKuCj04+gO8Xb4/UDPUJpx4n1rCwwlHt9uohH+ANutDphBLQF/TWj/dJGYyXtQQj
	bBjsRDwi/8ZEjk11S5sTNM+COfQg90yISCno/H7n9dmYo9fOslHxGHsBRiW42I4X
	fYC6+ss0BCDloDEfw4Vf0q04UFz6qleLEQISx+vs6jDb79eUoRpCMVU0yJqfSQs3
	lhR9zIDg7ClairnNX1dcWZUAb2FR4yLFWlVqg0QTKYCkK0iXjRFMmmc+TnPraomL
	rca5+jfY93tn+4NSYBwnNAwfFAS+g==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca436bxn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:32:24 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYKO13008353;
	Tue, 8 Dec 2026 13:32:23 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5h2avx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:32:23 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8DWMQB26214982
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 13:32:22 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A69315805A;
	Tue,  8 Dec 2026 13:32:22 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 15F3D58056;
	Tue,  8 Dec 2026 13:32:20 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 13:32:19 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Andrew Morton <akpm@linux-foundation.org>,
        Muchun Song <muchun.song@linux.dev>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
        "Liam R . Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] mm/hugetlb_vmemmap: page table replacement hooks / re-enable HVO on s390
Date: Tue,  8 Dec 2026 14:32:16 +0100
Message-ID: <20261208133219.1559914-1-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX/GFoL4dWkEwo
 lIvyeTDfXjAaWDocBKRIwYKkXPeWS6aWuNXtvoH+tdy26d9ayyshuNTFE6k1b2DHmSPwgdoLUvM
 SW+620elThRVu0XK/QL/JXEKX6+4tHIw4YfGWX6jp5jgYQmVuMD8w71yFynUtilcz7Y3UVRHgms
 U459df2ULg/zeKCceCavHzQmQxll1R36lK+3KLkw1R0dGFnRwj7RMbP9Krszl0+7Q3c4R/RAya1
 /BUsv3xvNU3BtF2yzg+Wil+UcZbxFe/+WRm1GXTrrFpvJ5Lzr8HnKY4KBIf8C9cojw5hIqpwJXH
 Ie+8NYbHN/Wwbk9Sh6BK6KLeXdlNq6WyOX3PY2GvnZH+XmL9asgHqBzwPxdKIatS9F2WLz5LR59
 p2CXYNmXMijlJRf4eVzI5TFkltkOSD/8dXwCT8dLYg5m1ZL9YT2d54N4vp8rJYS0oOcakHQeanv
 ZC/NPl6Dw5sBYrRsTvw==
X-Proofpoint-GUID: w4cF2o71v9tDsV38-rtTz8BI1OXv1bRI
X-Proofpoint-ORIG-GUID: w4cF2o71v9tDsV38-rtTz8BI1OXv1bRI
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1806e8 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=BryWUQZQVuIa8PQzEaEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfXw0ux54QbkPXA
 f/nS78z4KHSIxG3/QFYTG8ZDA4fGWy62SSRCXBauJl3dzfGBggaaedyOESraASWMUiqUWbSsunj
 3MdAH7b6BL6bOzhDVKcHhzZ2En/UoMY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1011 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046

Commit 64e2f60f355e ("s390: Disable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP")
disabled HugeTLB Vmemmap Optimization (HVO) on s390 because the generic
HVO code performs live valid-to-valid kernel page table entry replacements
using plain stores via pmd_populate_kernel() and set_pte_at().

On s390, modifying a live valid translation entry directly into another
valid entry via plain stores violates architecture rules and leads to
stale TLB entries, translation errors, and crashes.

This series introduces overridable architecture hooks for live page table
replacements in the generic HVO code, reuses the existing set_memory()
primitives for s390 kernel page table updates, and re-enables HVO.

Side note: the second patch is identical (except for context diff) to
[1], since it is also required for other page table updates in kernel
address space.

[1] https://lore.kernel.org/linux-s390/20261207150127.1701117-11-hca@linux.ibm.com/

Thanks,
Heiko

Heiko Carstens (3):
  mm/hugetlb_vmemmap: add arch hooks for live kernel page table replacements
  s390/pageattr: Add helpers to replace kernel page table entries
  s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP

 arch/s390/Kconfig               |  1 +
 arch/s390/include/asm/pgtable.h | 40 +++++++++++++++++++++++++++++++++
 arch/s390/mm/pageattr.c         | 34 ++++++++++++++++++----------
 include/linux/pgtable.h         | 16 +++++++++++++
 mm/hugetlb_vmemmap.c            |  6 ++---
 5 files changed, 82 insertions(+), 15 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
--
2.53.0
