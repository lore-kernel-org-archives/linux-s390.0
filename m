Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655701;
	b=fu2sPDj5y8U07Yzjgm4vVZNgSncNvQLr9Hu0ZGHKM4tXqdTSzMvDuLTbYaQ3hH1smBbe
	 ED8k8Vs5d32Bp5ZETmD+0Z/vVH+0Pg1qIljr7zNHJ0tie7DlFMIBWSvm7dSmhcCo6MG1T
	 Z7FltphCQ9iU21zZ4UFjeUYA9/T96U4UYVN/wjynPlt0AdBGxvcYcuw37aitEMJ/HFnhK
	 bbBHn6xAfjuQzHQO1iAenI6JMDacJhHhFNhGM0dyaZp3C7irUTryDxxTzM+ox6wd49i5t
	 AZeSFUvpafEWK3Tfw9Mj3eNklAUPE5ebgc5IzSiRFfeVOwBcNaGQY/jFHbiLewhi4ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655701;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2PdAtQu4tumbMhihZIHcpxykjw7yuYJFxX0+fS041jA=;
	b=u3zMi21B5Lj9j7T+bzCr5qMeYsQqLZAsFq5R7WUnJ0LwkPCWGaCxGCeNoec7+3brG2br
	 rDznoYHYPLvr4qdSOAHLq7QX6d/sBL7oGGmCcG6voyywdmMIInyHyucaNI5XVeLsuwCc7
	 YQtrwmT4VD7jKUZaJLdHLP4pQ//aBRx2zXsaJMgOTaSothyK+88bLP6P4IP9EtE0A9NPL
	 c/0WDX3ikWoyoHETHZF4n4PqMkooQdkuRhOfBgND9QHE0Gap/hoXG39KUM8oHO+J74Hdr
	 8CgMmxrH+thVwxbEn7KinxymA6ms9RIqlBJkWma083CTYh0SiQd1Q9o6t+fAtKEO6Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PAe0oVga;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846A7606A324;
	Mon,  7 Dec 2026 15:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 846A7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PAe0oVga
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUGsb2048861;
	Mon, 7 Dec 2026 15:01:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=2PdAtQu4tumbMhihZ
	IHcpxykjw7yuYJFxX0+fS041jA=; b=PAe0oVga1JW4h4bf/fJzG0HXfPL78twUp
	42NltMY30jR5+4X5aPRVrypO0/f5CBv6d9msHe53LtMuYNy0U3Y8ci2rCcWcAyJz
	FueWzFB6FvctMdlSP3OATPB9CGO7L4u3zsxNMfEsoDlDH9XpGbruxBYZmIug2Lrf
	zN593Pz+bGQ3o933js/VY00RHPIS6WAgFVpEr1G6BcrlNh8CL85U4PVX3+K4JjOa
	pNKLFuA0hL1SYZpGQAp1qfcjsF+A0VM/odvseBiUhsI8szTtdoBR8yuT+hQ/0y1z
	Lm8Mxl77Np1vFMEwYg2dFgLD7+R6EjU6941s+CowVu0qYNtKikAfQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca431ge2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:36 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EQXYC1242977;
	Mon, 7 Dec 2026 15:01:35 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gwj12-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:35 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1Yrl23069352
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:34 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3BFCE58062;
	Mon,  7 Dec 2026 15:01:34 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CE1C758057;
	Mon,  7 Dec 2026 15:01:32 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:32 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 03/19] s390/boot: Initialize asce_limit for init_mm properly
Date: Mon,  7 Dec 2026 16:01:11 +0100
Message-ID: <20261207150127.1701117-4-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207150127.1701117-1-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX9ZYQFwrenufe
 s7SBEkn5ELFcGHRIohn+0iq6CZ0/k9xSZF5jh/M3kDtaIVJEw9fEvsHI9Xl9kkkyAXgS90InvxR
 KKPGdiLQZ2sUJ7kezseIGozaViKqHP5ZBWKWiDKU2msAfjHLN+i332ByOREuJl5z5R+H2383f32
 /GP5JZI7ASvHmyB70GUQU0iYvBwM+KeTX8TI7n8T73PN+w1OyCf91XX83n6Zxy4NJRar39QrokR
 dsvCP+DpgU0AX0n9cpC2OzX0z7fWTVdHRazPHv8ntpBhgHlHL6CH1kE6a8LXG9Lg61OUFJkmGJE
 A977WZoJNYt2FaSoPd9MjkIv78/B6WV9ocuMCnvGFrPQH9w0b2+/6FbTCwPIqxDopt4Ec5khvdd
 xHkdNSNzFQ4SSUUpVmbbHvCfbV7XBh5qphYNYzN58bt93hMFmLGdmZoJ2SOiknsdeDXlaIUEROG
 yltvSC61S6ewd5We0jw==
X-Proofpoint-GUID: X4vjySkn94ZHHsEsVQUR-pl71oE4zcUx
X-Proofpoint-ORIG-GUID: X4vjySkn94ZHHsEsVQUR-pl71oE4zcUx
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b16ca50 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=U_SMJKujlClj_6FCki8A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX2kgnNvG754d7
 DDX7lO8+4TDTLvaVbLdR1b6kb2fDkycbwWPz1WZ9yGFewUxeJixd0SiQSYKUGoO0KDVE9id8n8t
 +LFIZvEmWhIhik+XCcDT6w3wr1CkREE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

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

