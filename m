Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581786;
	b=jldw4JeGZkp3yXumQLwW8n+HFM6OfApYa7t9tUzsG2Ke6T0gSsYi7nRCcdrfGzEm7+0S
	 JzZZCwyVg5SlA1N9IketYiDJhtAZ9SFvMWsUhpKEz9If1oRQ1DIixtg5/GTEJyrbg/wiV
	 hTLpU69sFD+AePGbOym35daOiAys/m2nz9ffWcKcyOp84NzKIakW6YnH5ZOzzhfH8ZrUf
	 EUqZjgfQsYcl/NCOHDnw3dnC8EFW8BhIAErTKBk+6lnD1jZZ4vd5i4Y8g9mZvhhBMvTPd
	 DkgL9LNtGkPW7kGcLpLuBfmwpTffvLcXzf1Pm1UnSDmJ8w/npAGknmglwBAM5lo4+ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yrdZz57+lUUO1HmP3kg3s02ulgaM6qtFoZEAAXjJxNE=;
	b=w/kDxLOVyBeFoOtLGDIPnwo6lEe2MZY/steSq9Qxcaxj5elCGiTLTy88NF5vwOV+7jDV
	 pgQbTV44+RtI/VOGulfOBICTZIvYmtYmTW9gqEANGMxFqKm98pPbsE0/YEDiH78pJ8zlP
	 bePXtK6zuwdKRL0zQ83HqZGC2HqrOD7E75fb7vc7RdSCvTGed42Kbyf8UMinrKzS+tJ5J
	 oYm513Vug0cTjdAoxlngupyBRt7Ic4j5IHQxm/0qvOev/f/MK0Ggey6QiCnByOrEeDJV3
	 Z/ObO01mt4hL9qaRDPeVucYNCr+3+/5sUAyvEt+9pWX5BFWb9KHxfEl8Wr7ho+lqT/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=loMqzTCL;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF4660A261D;
	Sun,  6 Dec 2026 18:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF4660A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=loMqzTCL
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0BlO4088356;
	Sun, 6 Dec 2026 18:29:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=yrdZz57+lUUO1HmP3
	kg3s02ulgaM6qtFoZEAAXjJxNE=; b=loMqzTCLMrryj8F2XpYp7xfUzQhUvRrzN
	4PRnPjNqIjIfcyQq4jzJ/l0MLDCUu8pXcDRwhXsEaJwxr+RRd4vtXQLlauAp6CRR
	BLEyNl5tpEySqWg/tYkLVuAZ4EdcirL7kPDObqeo/Zi3SWmit6+3Eu7uYOjNYtBG
	iWH6Ud8dJ4hkQK3zSBg0R0MC8oEQ2uEemwiZwwhdXayXMdvKKFMIfbMDJ7OSu43v
	zrofzxSl0dtNzojC/mXzPB9BeTQjek0uIndifxLUY2N0g9TgfTFYbhGU5uCmCcUq
	Ooy6gIEdSZSHfzgEWJdXdbBCQyapQ3lDMA73GefcPjdDKQtfFU4vQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3nc66-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:44 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnJpf1157346;
	Sun, 6 Dec 2026 18:29:43 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpjg7x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:43 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITfao47186270
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:42 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C2B8058052;
	Sun,  6 Dec 2026 18:29:41 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 60F5758056;
	Sun,  6 Dec 2026 18:29:40 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:40 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 17/20] s390/mm: Add PAGE_KERNEL_ROX
Date: Sun,  6 Dec 2026 19:28:47 +0100
Message-ID: <20261206182850.1758673-18-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX61DK4LtRPyc0
 FDxJw1tyQARJrlwWthv+2hUyJqvOcOGlxbACWjbMUmTpXUIb2ruqmk3VXyJS5lwVnvWL54TkdZ5
 3toO4O/h029oTOXdOlqAc2t8jkYnB2bUJ69Z0GENTDm+JXmZxmKcBXTUrEAMxlhZa7Dx3woPzTi
 L64P2vlupS+Cl7X6AdciN0exr9Ev9k4bcoZgrI2+y9KA29YJVRnW/VLuOjgeFpExubUei/zrZCO
 cdLZFKac2+ORkkcMVjFg2ishhTiek4BjRGsW6vGe7YhkdmTr5Wx8/DJBFiSH1pYw/WekHBCUpnA
 vMNc/gmzTdcX2Y0dYFEEIaqCBVi2uQknWTEMeLk3KCzSn7M3j7+DfX6ELq0nOs63fguiTH+/WvP
 9OCO+Wq7wiiL7D/fT3MWuWg5VRY2lblNIcX9Z3nyyELUxMAJmHVQBKDlZPLnGaHBpOyaASVz4eL
 +MPpcSstfbT1qGaVCEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX9tFETVlZDvHI
 9ANSnQxYd9wPj29NYgSZekNzIoVT7KMW/d8wQbhcYCAVEL/Px6eRFtNzh/6Ub1gcmw0NW/ddLDx
 5qQHbqNM+VLj8qfJteuED6ZHeMrcqCg=
X-Proofpoint-GUID: MZheTGt2HlV24wnb2D8J4WF-9xJ-nXi1
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b15a998 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=2QPXFEUW8o2LLzz8VZUA:9
X-Proofpoint-ORIG-GUID: MZheTGt2HlV24wnb2D8J4WF-9xJ-nXi1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060051

Add PAGE_KERNEL_ROX, which is PAGE_KERNEL_RO without the no-execute
bit, i.e. the read-only and executable kernel mapping that
set_memory_rox() creates. This allows to allocate read-only and
executable kernel mappings directly, without the need to change the
permissions afterwards.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgtable.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index ac7e84c8515d..c19c83978a82 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -432,6 +432,8 @@ void setup_protection_map(void);
 				 _PAGE_YOUNG | _PAGE_DIRTY | _PAGE_NOEXEC)
 #define __PAGE_KERNEL_RO	(_PAGE_PRESENT | _PAGE_READ | _PAGE_YOUNG | \
 				 _PAGE_PROTECT | _PAGE_NOEXEC)
+#define __PAGE_KERNEL_ROX	(_PAGE_PRESENT | _PAGE_READ | _PAGE_YOUNG | \
+				 _PAGE_PROTECT)
 
 extern unsigned long page_noexec_mask;
 
@@ -445,6 +447,7 @@ extern unsigned long page_noexec_mask;
 #define PAGE_SHARED		__pgprot_page_mask(__PAGE_SHARED)
 #define PAGE_KERNEL		__pgprot_page_mask(__PAGE_KERNEL)
 #define PAGE_KERNEL_RO		__pgprot_page_mask(__PAGE_KERNEL_RO)
+#define PAGE_KERNEL_ROX		__pgprot_page_mask(__PAGE_KERNEL_ROX)
 
 /*
  * Segment entry (large page) protection definitions.
-- 
2.53.0

