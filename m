Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581765;
	b=HgQmNQitEtN8HmcjCLlYsehsmG42jomdfBnDpRD/KKUB3rlwDVyIWT/NYwsRaXT1XDzR
	 ypJSU997pkYaqlwAW52IL+me/2qM0EEpdipF5XKysNVqajl2Xe9dnT8eieYXkGzA2lMxF
	 n2hBkVm4vHkgQgAualQM7v/YbVF/CtD5BJJtM6JnqQhNYTlN6JK7knOCcZH6GHIhZFETt
	 QwaswYkj5Lr2FMzkaX2eWh/7+549x2ABY9s3GInbUXjEoH3aAAgyhc9bI78uYzDi6n1nI
	 TpnTupCCVLlanbXv3fklXQ8ZabuOdwThQzJMmEzonxlysaROTVNE9A7GvREqvtqjFfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581765;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gj9PJoZzcMrxBf8RpiWn8Kobh+w2pGOsenYy4Cli7rw=;
	b=Z0yFZ0oPB71gA4z20Y88EQP9uf/KadIjTzulTWb5A1L0R3yeB//Vlw4Mx+KL03QaaxSp
	 pRZBnOBKRMN7Qm0BKak+sRKKtWQf9sTueVYZIARSw3ZNwondg0MrdC0Nb4nZtYuSiz27o
	 HvWhqQ4JqXxaBmnUNqTVJNZzXNr5pF9WVUsvdaaQhDuV/hgbyhrvjolKOmT8mHa8b2uvX
	 pmH/t4mhvhk3l+YYQuxIwjTz2a30E1TT9sxBJhDb5+4LXT46Nc0ToZechbx3mK8iTKLQL
	 dqFkPUfSQXxzayvv9R1GxedrzNGpg/+Rj/6xaMeOKXh2ujSGFS5HGqUbIRaGHMWL4Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U5V3jhZ4;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDB3606A333;
	Sun,  6 Dec 2026 18:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFDB3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U5V3jhZ4
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0jHC2432465;
	Sun, 6 Dec 2026 18:29:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=gj9PJoZzcMrxBf8Rp
	iWn8Kobh+w2pGOsenYy4Cli7rw=; b=U5V3jhZ4uQA+jyaNecI39m70M5wI+706U
	p6ahY2vZ6uB6z7S484oBbFIdX41IZH4ZgNJhYndJEKesL6nBHEQQSovX+Ah64Nt2
	kBmkD9kb3MM1v8NPFvrBgi4P53XXaRv0ToQAd/mcFHCzfGes30gB4iQ/MmrMaMGZ
	dJg3zHv1CDMKZCfwld1TOJG8rFWCCMfWfmlpEi1pxce0yEu2nmmd6o2hbLpUz9Uh
	0oc7+UH++xWpp7Awh4opsLM/YUaN/kTRekdc6vk8GQJfl+6YB2/SvXsLrTOIUUUV
	MUFJ1UjEHz4OeTQ3p3WIJ7/+aVO3Pg8FwOoHv/M1HSTL424ZFv4oQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qddxw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:16 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnEZ21157298;
	Sun, 6 Dec 2026 18:29:15 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpjg61-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:15 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITEHw28181238
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:14 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CE1D358056;
	Sun,  6 Dec 2026 18:29:14 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 622F65805A;
	Sun,  6 Dec 2026 18:29:13 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:13 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 01/20] s390/module: Skip ftrace trampolines allocation for empty section
Date: Sun,  6 Dec 2026 19:28:31 +0100
Message-ID: <20261206182850.1758673-2-hca@linux.ibm.com>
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
X-Proofpoint-GUID: 3UPILuCxv51sKAMilR_dFVezTddCPTCf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfXzImLq8S3dx0E
 GClhyJXH00nQG2g8fJcvD1gCaBSPo35xu95zJFao6gQNw89/GtGIFqN43r7CC7n/qzfKcD21McD
 km+ZiO/pHRxoovsVnO9MTEUiPbjbLZA51T4Hd/XysImywO1keNO49p1uNCZKVjDPCcs+CPxFKXU
 yRPhh8jQvMiGIFLk1FwzHd5G6UzxgtK6ndcl1Q/utWCI+1RN1/u3AQjg0c9H+ihFIMzF3iEzUM6
 YGL5iMhyOi3DOD4EYWaMKTZ1yosY5cseDCnTkmppPQX1WqCqixr0m7j3JfGwPKEf2yFT4FYXNzV
 JxTa8yca1iXqbjHwGc3kZXnUzChPeAwuoEyo9PrdTqF98ApafwutmUgSuT0bXeROR4hvUKo79Zl
 rWMPDZ9Vcffs+8Ssr3bAQHwa+2HboJPvK0LySmOG1UFVD3eWTDnRiaQzHYAgibH8BqTrKXwSV6E
 DGNPmuck9ALxqnwNYPA==
X-Proofpoint-ORIG-GUID: 3UPILuCxv51sKAMilR_dFVezTddCPTCf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX4WfffxqetVPv
 zQPlpIzQDBGftu/+V+Ty8TWxL/z9nC7MiXRJJHKFJM+xGBqGwNCiWrUaoBMrhZSf2FnGovzIKGq
 VxouY3uDyXulYEoeq6XIc3EJ+NKvmeM=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b15a97c cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=YPNaTPzTKm1wNnLRySUA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060051

If a module contains an empty __mcount_loc section,
module_alloc_ftrace_hotpatch_trampolines() calculates tries to
allocate zero pages via execmem_alloc(EXECMEM_FTRACE, 0).

Since allocating zero bytes fails and returns NULL, module loading
unnecessarily fails with -ENOMEM.

Skip the allocation and return 0 if size is 0.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/kernel/module.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/s390/kernel/module.c b/arch/s390/kernel/module.c
index 8538d8b53a32..9ca7203aba5f 100644
--- a/arch/s390/kernel/module.c
+++ b/arch/s390/kernel/module.c
@@ -478,6 +478,8 @@ static int module_alloc_ftrace_hotpatch_trampolines(struct module *me,
 	int rc;
 
 	size = FTRACE_HOTPATCH_TRAMPOLINES_SIZE(s->sh_size);
+	if (!size)
+		return 0;
 	numpages = DIV_ROUND_UP(size, PAGE_SIZE);
 	start = execmem_alloc(EXECMEM_FTRACE, numpages * PAGE_SIZE);
 	if (!start)
-- 
2.53.0

