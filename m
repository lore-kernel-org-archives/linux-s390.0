Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655706;
	b=cf4WRRZHLL1XEu9MeRt2jok2icVgKKbtMMsyI6jgZVft/7M6vcbCNOdyqwoK16H1XSnJ
	 UDj8qKd5b2snf1jxZ5OnAy2XjGmitCtSuuUSatCz1ALpF8XLGz9qcl1nxQPbeYMU/HxkN
	 VisWFilE+v5JCpPehTG0gTdz7wY+/Pkqhh4LQZCTFvRYLP0yzHvG9MK8uYWxTjDIiOizk
	 8Um9+QMAvoDzH9OYFM9MFXv1gC8GIqueeXlcHUThp2ew+TnKmRldd+wVGG9k41Wv7Zjfj
	 C7x2cJ4WQLkO4wV8fNyfF6N0BM/tv0v7dL51WZCphwHYQ0VhMGSbTVwLputdYnZffGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W1Au4EIR5FTigH2fS0C3r9m0y+AojGcB24BBhCGII1g=;
	b=yJUC2rgN7lLHQEr9vMJptzb14hikHmUTFnzy7ZzBaLBUw33l7BK8Nvjc4RrrGFDIYp5f
	 OrawNFg4T8rbc4XCB66Inh2wTXCW6txO4WNgpfvB3B2TIBSbrAPnE2ZNaT105A91IQT1v
	 AOC5gQXOQDgYK0EELvhLdyphobrflWjJnIyNNGWKfnaf7G6Q0XBI4ErbvtiLVw4D3Mivx
	 zsCC9sZkppNaDmTpOg24jo/CDmFd4OIAYLyuiFx9MhRA6ebdRHzjGKwzNKSnUeqyyvgE0
	 ap1lOHrvdhErWJRLF3K46mWueRlrGM+uuxZdFeDVupjpXKArZxpRJrmolVUg3/Hg7ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Z4lh24P1;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F089F606A690;
	Mon,  7 Dec 2026 15:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F089F606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Z4lh24P1
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUFia266173;
	Mon, 7 Dec 2026 15:01:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=W1Au4EIR5FTigH2fS
	0C3r9m0y+AojGcB24BBhCGII1g=; b=Z4lh24P1gBEwshDYDIpHeFS+17eZ5PTvJ
	m65LK/xFMBh3lAevcbL65jmbzMFUlzxM2N9TZaZbEkMPEytT5+cWlHWrX7pgg4UK
	0EwLsdkm6kawQPLskMD/2ol95HPsJd7CzFW5mKNR6Oznlar3Mb/Oz7kEgkadUnxf
	bK5XZd0tfBDqTQ+RCIlRHfcrsOiRY+nzFQLqkn5xDWXqvQa4Xk3rTAUvUpxuLbJL
	5uH2v/ig2RnQRQsl+igErvIp5g3SdDzojZoG2q61lG9qwKG8l00gRDtdzviD463o
	GS//SYGtxt1MJgsMPEQqd6UKFfv5ffQv56tGsNFhjb9VIKIBkXlkQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qhesm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:33 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EGI153798857;
	Mon, 7 Dec 2026 15:01:32 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk5qx9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:32 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1VJV36569522
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:31 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E857358061;
	Mon,  7 Dec 2026 15:01:30 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 871735805D;
	Mon,  7 Dec 2026 15:01:29 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:29 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 01/19] s390/module: Skip ftrace trampolines allocation for empty section
Date: Mon,  7 Dec 2026 16:01:09 +0100
Message-ID: <20261207150127.1701117-2-hca@linux.ibm.com>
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
X-Proofpoint-GUID: CHGUoYE9KUlRCp25G_tMoNPE8RRM4liZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfXyEpM6QZBkpFM
 +1nw/U98VYjs8lIDJ5/8BbhvcqThROUHUFX9p8++ZV3ATamAB76oEjMtXrs4wkE0NZqFoh4C0Tl
 WEOSUrUqZr71VH34G7yRBo3OgFBBWEDUpXi94/ShQZvIyF3iRBKt6IvywBodTSGCJluLewcayZj
 Nj0+F/qgIU5yaaImSYcdI9OezG94bncKfIIRvGrJFG1HZfde8TKkGchZVP02mAoeDo8bqgScnD7
 hnuZrkcnoap9ZjTvdNy8tGwH5caBHtwWZ16eCmbgrBiNDk+7LMNJk4Pq4eDlESvWbqBoat3/Th0
 sLoi/LldSRwzIR7MAXktfVx7aEp5Wqu2MdIQxy7f66+MXQ2CyH+aTomqyAnF17NvHiA1OuWrSaK
 fOVSqg7enUTHvHBFUggLoxXwX4nEhQSevOVbR4UdtGT4pTm2cLVTziy/cjUzU8ZMCGLy5gYfJvK
 mfjfnN0uTWx4U7ocDKQ==
X-Proofpoint-ORIG-GUID: CHGUoYE9KUlRCp25G_tMoNPE8RRM4liZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX6ihIQzmsgnqa
 sA9cfnZgzizyNX0s5oPa4G7/DGvToZGtGzad/unjKaqeIvbDDpkQ2rVYnEK6v9N9vkKXsX31VKl
 mQjp4uOnuEYUauhcnfeiMYSEAm4m4K4=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b16ca4d cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=YPNaTPzTKm1wNnLRySUA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

If a module contains an empty __mcount_loc section,
module_alloc_ftrace_hotpatch_trampolines() calculates tries to
allocate zero pages via execmem_alloc(EXECMEM_FTRACE, 0).

Since allocating zero bytes fails and returns NULL, module loading
unnecessarily fails with -ENOMEM.

Skip the allocation and return 0 if size is 0.

Fixes: de5012b41e5c ("s390/ftrace: implement hotpatching")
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

