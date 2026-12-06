Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581764;
	b=BU9glp8zgc2Bf4cdrtRXWNrk/yKv1AriyYpyA5W3HJ6HEe8fK5kyGb0I7Je3EeTQmyO7
	 2OoffAlY0rVfxcz+M6sWBg8HkWl3i+y1A0qLQhBS/EcjYQof5P1CD32EZ7B8fVdAQB84e
	 TzxKpr7vsKiRzbB+Nkn4/V5ZxotZDyKVGkEU6s+HL7Tlx+ln5ko9lQTOKThd5ZGNx50qj
	 sryHf4oYWCEn6kLiNyKsDxbThUNg8UMjdVaU+aL2VFgwY7CNk7Owk4nO/3QNJRZNP5Xa7
	 a3cGV8oZlWI9BpcuZV/V9XumXNGJiLRZNxJKrKr8C/DErVtyqIEA5T9bd1bMHP3wiOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581764;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2PdAtQu4tumbMhihZIHcpxykjw7yuYJFxX0+fS041jA=;
	b=1lqTsRUgDewfaolsxAgG2xX9T7WesSvqgINoZ5VtH/OZ3XjOlxSmwCxhh3ho2SgszQZB
	 v7fONbhh26yq9BPBI6I6x7Na10QmztaEr5C/1KJO3AOPN49W8jzrk+bsuObgKjmgcvY2J
	 TM8PGFQ4Uf/fRWaj4i8B2FtwckLZxGZY7iC5GrzF1+Mz1EPct3ahhfZi7CRqnKVp61h9s
	 FYg8I+bj2UgV1dnumGbt9Tz1vS38n2MaCO4ORdLLxC5xfohOgBbWc6bdaj+r2O3WKRG6T
	 wU97qWijVkCGNS8xOCK1Y1pWo0SrIyu5zsf2DuciRKSCSDMjv1u54y56R73Mijs72IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cGn1lS75;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2163C606A321;
	Sun,  6 Dec 2026 18:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2163C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cGn1lS75
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0kPE2794405;
	Sun, 6 Dec 2026 18:29:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=2PdAtQu4tumbMhihZ
	IHcpxykjw7yuYJFxX0+fS041jA=; b=cGn1lS75RE0Gt9qGjuAgQLe5u/DAniCtZ
	Q6ld+T6QxVwkS95Rl0kfhJwoGxHD9xdnmsXppr5Fj/QLvQWMCJpq7ifeZ/7d/axO
	EAjXnktzqcHf0cto9V1n4pXkzVvFd0fmNb2VkkAd26cHFruC1AUHsZOoigSS11NW
	PJGTz67O5ht9ZaMwYVgjvus1XPnQI4EAO7DCr59P3TQTgGbCu71k2qt3vkFBXQut
	vxX+ZpTT53czY6cyrBHS7IpsgSrSAQWXI7P73WD/uBHbl3UoHMig5FZAaaGh9YM5
	CbxPNHKl8gS5kZ2o6tyzIvJVjPzI2aA5/rHB9EToWEpds//3OjYWQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7akyv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:21 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnFav2345926;
	Sun, 6 Dec 2026 18:29:21 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh294c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:21 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITKhq30540500
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:20 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F00D758056;
	Sun,  6 Dec 2026 18:29:19 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8361D58052;
	Sun,  6 Dec 2026 18:29:18 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:18 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 04/20] s390/boot: Initialize asce_limit for init_mm properly
Date: Sun,  6 Dec 2026 19:28:34 +0100
Message-ID: <20261206182850.1758673-5-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206182850.1758673-1-hca@linux.ibm.com>
References: <20261206182850.1758673-1-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX9pMiVhGSzuEm
 sbyoFNGTQLry53sdL2kjXSnw/jK0MgziruK/r8AkICWre84m9xC+W9RK45kCbxY1S4W47jkqOLi
 AUoXKJtWmghFiUrZdXsT5c/Yg8j8E5/GzYlTYbVnougbWUMYynm6e7Slm8NIZYM7nBc2TaK/GNY
 5P3nHnfdaNl2AW6RoOXX9RxoAJuHuo7lTAQmhtkBJrkD8lCaKhJ4wYcHbVHfdyOrWMOOkgBSGi4
 i6egLuJ2DQiqG70U/baEfr8AROo2aiYaTurhlhyzAmOqOBhVhZ7NLeVhrD7ELILstRD4t6VwM9j
 aK0ljFzM2rzhTm5sMi/7R8QFqf8RLa//YID63vD8Mk1WW/M/Tqr+nLCVnOgcBzXsjcYss77Oyj9
 xeDU+tqozhGqqQD09W7OlsQhMTqLcH/RDK+M/LZjHSZepNHe6fLeevWv2soG4yA64Sg697ea8EQ
 NnVkxDhmE0uTCVXEAdw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX1K6eBy7QO/Bc
 e4pN+6sGE7o1mCMrVsaM7dyI1l2fb0pFKbK3wAclx2evkZkXpMGgqJtb9mhnAC6C5/RIUdQIDaZ
 GesSPltJaelNMcb3teAy9zSsLNVYDGo=
X-Proofpoint-GUID: 4UWTyUavQ-dbK3D5anp9SMIj0YhinFG6
X-Proofpoint-ORIG-GUID: 4UWTyUavQ-dbK3D5anp9SMIj0YhinFG6
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b15a981 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=U_SMJKujlClj_6FCki8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060051

asce_limit of init_mm is always zero instead of reflecting the
address space size.

The mm_pxd_folded() helpers used in pxd_free() require a proper
asce_limit to work correctly. With asce_limit of init_mm being
zero the pxd_free() functions never free page tables, since
mm_pxd_folded(&init_mm) evaluates to true.

As of now there are only a few corner cases where this matters,
e.g. during concurrent vmalloc allocation races or KASAN shadow
unmapping, leading to memory leaks.

Fix this and initialize asce_limit of init_mm.

Fixes: 2416cefc504b ("s390/mm: add mm_pxd_folded() checks to pxd_free()")
Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/boot/vmem.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/s390/boot/vmem.c b/arch/s390/boot/vmem.c
index ff6d58a476ba..3111a96e68e9 100644
--- a/arch/s390/boot/vmem.c
+++ b/arch/s390/boot/vmem.c
@@ -554,5 +554,6 @@ void setup_vmem(unsigned long kernel_start, unsigned long kernel_end, unsigned l
 	local_ctl_load(13, &get_lowcore()->kernel_asce);
 
 	init_mm.context.asce = get_lowcore()->kernel_asce.val;
+	init_mm.context.asce_limit = asce_limit;
 	init_mm.pgd = init_mm_pgd;
 }
-- 
2.53.0

