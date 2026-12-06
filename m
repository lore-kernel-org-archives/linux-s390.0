Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581782;
	b=xqRcIzP6QG94gmteHa/mB3GoXfcHYSZIRjpoduIjDd9Y7i+Zb21SUm4pDsgBy1P1fEf2
	 i+8R1ze9uw6xOBLTrpl+PG1UTnXHOE9IAAQ/haFqUd/LUxV1ZzW5nebK/VwQw9VFF6gYh
	 P+oE74Mt8CS5cIC0CLfA8BnOnmPvc+TJyjz+YL5uuF665RXg1WyVUQtlwcK6vUCTp66Vc
	 df4+vvn4xIZVF1yZ5JOCY+5vp+IPrXB1ydTwQ71FRRMJDya958M6ENP/D3amxTFPafk4h
	 RHvdSgBPrLyju7inPMGZFoGbXDtbs6/TSEdR8CxbsIyRIkwhE1U5oAUeQvKPAuU4ByQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581782;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FSP72Kp45+yhB87JTyNyC831R8eK0LN3ilYcyA26hs8=;
	b=Tq+K8kgmaIApJcgIQSdg+Y4Rn2QCBSBzPC0T5Ve1N/CnRNjSc76oXnx+9gP/wEbU8fna
	 icYYZXYW/GI+QscUyKbfw4EcfaXOzqGByIaaNio4qYmgNz6TUEg+Na8kVU+S2BucHV9YT
	 GsSYU/cpgwJ6qp4vkGD6+9F4oF/zPi7gHIsZj0lvS+pKx4AiV898PNZFJhiQmiCU7bYxT
	 k9k1uZXqMrQ+fnKzGS1CZComvOv60UUhEuSwvOkVdnK3chT9Zea3ijzxoWYY1gS/dfz9Q
	 lxzY2JGSt2wO2FtFeuXX951zI//wJ63rCPRphY76XxtDWMRRFUrW46p6cXU/IBc/Z3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V0TD84nB;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB909606A6BC;
	Sun,  6 Dec 2026 18:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB909606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V0TD84nB
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0Oll2793664;
	Sun, 6 Dec 2026 18:29:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=FSP72Kp45+yhB87JT
	yNyC831R8eK0LN3ilYcyA26hs8=; b=V0TD84nBNi0pFDl0P2d4ly3+OMk8dUrYu
	TMQ7li90qWexO9ZjyG+RjJgSS9y+n2nIVJIuT/naxEb3rB4NMpwB23foCWbO9ku9
	HHLaczwVI++/JNyN4C8A087bfusBG/TMwVtu/+HFXVg+yo0B6yqr0rXFDF+1Cv9q
	gv1l2VoxFnQerjteQ8silv4POzlsr6BU269GVD8oPZ7YOAQzPfzt22LLIYZr/qfz
	PB2f3bx1OfdwX3KxXEuuaVW6aWC6wCEZFhA77V/EZBLhdq95RhQYn2w9esxWA3or
	r43oQwO+bVNSrBxZyb/mkhpNOOoXCoVS6jjEfetFINnKHdcRxaYZg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7am05-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:38 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GnHsk2678442;
	Sun, 6 Dec 2026 18:29:38 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk2brp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:38 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITaoL21824178
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:37 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BD74E58052;
	Sun,  6 Dec 2026 18:29:36 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5B7EC58056;
	Sun,  6 Dec 2026 18:29:35 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:35 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 14/20] s390/pageattr: Avoid splitting direct map alias
Date: Sun,  6 Dec 2026 19:28:44 +0100
Message-ID: <20261206182850.1758673-15-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX+nvV9PxQ0LEo
 zcYGqwLQ//gFX1pDS5UrF7TJg3ow9E854meWX1BpJwg1aIA7cjp7VNSPAf/AEQ/HxOIOnJT354k
 taDUAHqw+FtIeRrcXhAcnf/U8leoXWMn1LuhZs1PaUongkM5JXvjkfteoIHIKt3QDwq7Jdb8Omi
 tY4mZwM/vfbybsHk77MjSwAyzizP5MdIK7wsOrVm0ETRqWR6RpAFdesX+nIHea8uUhi1Ij+gEuw
 td0M2QIoCZl0t1ZEeEP/EBo8oJgIaW6asbVlFQr62g7sg3Dulc9VkAqJSGqU5fhnIiDKIcFeN7i
 DCnt/8AtagNAqZ1ObTVRFRkp9PGurm7CghCtx+dKCGGoCxk7M+80xoO8cT6Qe6uYhqVOiTrHoxR
 daAAaN1+G1ans2AravD49+z63xgdx3vf8bF1Bb8Wd0y5y54EtJbaeAEstlebUVFFQ6MuLCnHlIx
 qz1eXgiO98g7eOG1ttQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX38jTtPnhLt77
 EC8eEOUddOc4YaYC+LfjlSjejR/UR6HY6kKrznAQepI2yCJuju47RfI3qmNHIUOCYLfsHycmHcl
 AaCr6M9PIVn6JR6VbX326+Tp5rIw6aM=
X-Proofpoint-GUID: kLMvLMMWZEQzd1_taVNQLSpkeEq4_SKH
X-Proofpoint-ORIG-GUID: kLMvLMMWZEQzd1_taVNQLSpkeEq4_SKH
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b15a992 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=VHyitLAJ4qXgnORGsxwA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060051

change_page_attr_alias() updates permissions on the kernel direct
mapping one 4KB page at a time. This unnecessarily splits large
direct-map PMDs into 4KB PTEs when contiguous pages are mapped.

Detect contiguous pages in area->pages and update them in a single
change_page_attr() call to avoid splitting large pages.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/mm/pageattr.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
index 550b8bad60cc..14defce602da 100644
--- a/arch/s390/mm/pageattr.c
+++ b/arch/s390/mm/pageattr.c
@@ -387,8 +387,9 @@ static int change_page_attr(unsigned long addr, unsigned long end,
 static int change_page_attr_alias(unsigned long addr, unsigned long end,
 				  unsigned long flags)
 {
-	unsigned long alias, offset, va_start, va_end;
+	unsigned long alias, offset, va_start, va_end, size;
 	struct vm_struct *area;
+	struct page *page;
 	int rc = 0;
 
 	/*
@@ -410,10 +411,17 @@ static int change_page_attr_alias(unsigned long addr, unsigned long end,
 		va_end = va_start + area->nr_pages * PAGE_SIZE;
 		offset = (addr - va_start) >> PAGE_SHIFT;
 		alias = (unsigned long)page_address(area->pages[offset]);
-		rc = change_page_attr(alias, alias + PAGE_SIZE, flags);
+		size = PAGE_SIZE;
+		while (addr + size < min(end, va_end)) {
+			page = area->pages[offset + (size >> PAGE_SHIFT)];
+			if ((unsigned long)page_address(page) != alias + size)
+				break;
+			size += PAGE_SIZE;
+		}
+		rc = change_page_attr(alias, alias + size, flags);
 		if (rc)
 			break;
-		addr += PAGE_SIZE;
+		addr += size;
 		if (addr >= va_end)
 			area = NULL;
 	}
-- 
2.53.0

