Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294041;
	b=SC17y+F3q9gfXswivUUwVgdhwRW7Ji/Xrlcw60r132sWchlygaByOxdFgbIvDQitW0xD
	 fYAp9Rbu8P6PNq1RM0uDgSYwoOqphSuWTjkGaOD+6uiJQcNiBuKTSH8lmDEKrkSzXhaMX
	 zsHeMNHquYNI0sU52XsNU+7BdouUlLz1wQ/ECHF8MRvLZm9KtjeMLAu/NSPPN4FeMeMoE
	 3IyAJnCQKENe8zialEcyLw9W8FvJi3l9p0QVN7OdlK0lNlkeicoIxfWQAchfO63NHhgUG
	 p1/A1MyPVqxTyn1+i3Bka2mWw272RtPfy0WTN9VBTGMFkXJtleesVbZdC0BkYWFpTsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294041;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dzqezw4nBb1OOTfqERhO1cEaYwinHLkm886ePIzPG4M=;
	b=3XWH5/DyYfWB11X8K4dZ9zQ3qFbwCqeWubhTnd9QtPQADT/YOc7vSLp7UDzuZYAbtz7b
	 3FdUKH0uDTV09kc9CcalMstO37jRSxz6NW9vVJtOnifpUxwgakxUuSHHCObTEl4tjs155
	 FmYcyF1XByf2YMx/yWhonp3Eiu56KPh89M4+CVfJ6fJXgrE9ZZsqNL6fxB9l7hM7kWS8f
	 FEkAqWn9Y8oyTQ2Eb0Yba+Wa+qIvafUIBtKaTg2iObT0gfbqhIJkfH5soHqkKTsRRwEp7
	 94665yYenKD5KL3E1iHUTrLnNnD27sgkEu7Kbp+ENdkMc42NHZ1LEoFOvquQR56p8Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g4bpJArq;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D404606A6B1;
	Thu,  3 Dec 2026 10:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D404606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g4bpJArq
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374pAx2699877;
	Thu, 3 Dec 2026 10:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=dzqezw4nBb1OOTfqE
	RhO1cEaYwinHLkm886ePIzPG4M=; b=g4bpJArqZ5x543tGbb9xhps8bbs3v8iZ5
	wsQSp8uG6Ol+zddSJJe/cUv/pF754aOA5aS0P9YLsI+12KqDlsA4tabsYxGa0UsT
	4xu1FNlGVaNrODQNOoh0wkWOFhyH5sopCI88nxk833DBbNAPcu+HIBhT8c1FeVN8
	2i8Poln+Uxh5x3p09ND3KaxCtApAYn4swWOmpNKY26PlZvQPjXswWHahrZbNzbHA
	OCPAhYWc0MbNNa086llQprwL92bau1JpzGAWNHqDeNojK6zz6uMEzYUV3EXCQmf9
	WS3RkNqiPejYDB4MPpwqa5Z48in2IOecHvAy1NfKKdxHj56LNAuLA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jan7uveat-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:51 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJKil289311;
	Thu, 3 Dec 2026 10:33:51 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1gc0b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:50 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXlV349545684
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:47 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4CBEE2004E;
	Thu,  3 Dec 2026 10:33:47 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2546320063;
	Thu,  3 Dec 2026 10:33:47 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 10:33:47 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH 07/17] s390/mm: Implement HAVE_ARCH_HUGE_VMALLOC
Date: Thu,  3 Dec 2026 11:33:35 +0100
Message-ID: <20261203103345.1206548-8-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203103345.1206548-1-hca@linux.ibm.com>
References: <20261203103345.1206548-1-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Vvy2kO2n c=1 sm=1 tr=0 ts=6b11458f cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=8J6KsVK4yyx43ol2u60A:9
X-Proofpoint-GUID: kCBqsh8S4Hw-IjTG_mvCIMYj2D2i6Ino
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfXxNJFR3Ox7nTZ
 uUgszg90Sb56+XZuHTtPs7QQWke7+U67/d9DOp1XdhOUPdOPFttx4ppg/8fqsjCkF5Qwygyy8My
 aZlohTPfu7rs+KZyiFMtZZO2D1pMga4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfXxF/BtXrk+NBc
 6Fp7IqVzsStXnJzxIPkpkLufj2yR1xwQidTnQx4Restde4hv69wQkDKbZiTfmXO8331y2+PUTTy
 KYZEZ3yX9Fbd9RoubVbgmPD9BUmFoiAu5CMyyI9oMmkJvvcZP9tJhB3BuIMctYfqt0ru9HKCYVa
 RI/LcpFn32W9BrpeJeOKc1LN0PopFTVD57I7Q4KOLMvjV3qDNPfeirwIhZF+vTXANPPwOqk/0l/
 6p7E5AVfWgQBJzNqqFSB8wKem7IN3/DnHUZs1JoGQzSC8FnIGE+KsoFkgOxDB9U0UIy3m0na06E
 PqMpOdhH542GARM0S7wSi8PYiOBK7zsmRySJ6p/4f9316alQFQV2j79P9jHEd9BiZZpdNDNanOl
 Oxl9qvVXal5s3xVYfPn5sEW4kyyspUgH7Am6XnOo9tywx/d4NVRnzzLFcxCeAywKZXWcmq3bmYY
 2na0D4rldEm9+e5C3NQ==
X-Proofpoint-ORIG-GUID: kCBqsh8S4Hw-IjTG_mvCIMYj2D2i6Ino
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030040

Select HAVE_ARCH_HUGE_VMALLOC, so that vmalloc users which pass
VM_ALLOW_HUGE_VMAP (vmalloc_huge(), kvmalloc()) can be backed by 1MB
mappings if EDAT1 is available.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
index 7f51a95e4d71..04b401e9b680 100644
--- a/arch/s390/Kconfig
+++ b/arch/s390/Kconfig
@@ -192,6 +192,7 @@ config S390
 	select HAVE_ALIGNED_STRUCT_PAGE
 	select HAVE_ARCH_AUDITSYSCALL
 	select HAVE_ARCH_GET_SECUREBOOT
+	select HAVE_ARCH_HUGE_VMALLOC
 	select HAVE_ARCH_HUGE_VMAP
 	select HAVE_ARCH_JUMP_LABEL
 	select HAVE_ARCH_JUMP_LABEL_RELATIVE
-- 
2.53.0

