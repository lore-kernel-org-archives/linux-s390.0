Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655733;
	b=Zk4rGwFn8/SgeKd+3XBASxkQU17SxvY1645tzEGRjSOzShCXcHkJUtSaLLkuOr95H3Cf
	 h70Z/VoJXaVCdO/oRaaoeHXeTbtGDFGATP/rlur+y9Ms5ymcwvquQWNVpt38j251VoB+y
	 Af6Rfm+x9RZxNxoZxVdVNLdvxwOGA3glxqJ63pYy9138QF/MMUV/0JO2cwyIR8GdVL3JE
	 TslzEndw0fk+/Otp6u2z0BT7VjpcepyyYYlfNbusjEkSoyeMFTJXdZIuu3BahqkvV275S
	 mu2RornffM06b3U4OORx84YXeZ8Jgaio9c1QBX0mFgGEUkyLAJqPBD6rgYoPS4lTCDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FSP72Kp45+yhB87JTyNyC831R8eK0LN3ilYcyA26hs8=;
	b=ixRL9OwuM9WE6w2Vq94ZpUerwW9lZl7smxTanGP/DRJH51fmkRa+twOfqOAs66MAiGJL
	 pTyai6LbPUE/5v6JHsvJ5zu9AyqJmq8GW03jktuvV8qhFkf1ZqpTup2FoixmiD6/uDi6W
	 hcoqDAOagHptyR1Gr0IJjYMS8NMLzqs2idNjTCgOtboiTkRls9QwOGcgjp2riL+KvHvxW
	 R++TVZxiDfD5j18zKiXVYGKmVyGJPj2UbfEElbFOOtwszTO6RsG8SPzdTrYereZd6HPzx
	 UEmpT6qjjmAr+EEHxsszeYEvEwdWGs59KYlgxXTAUa/syLYHSXDs+/iTgj2ngdCzUYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RSvqMHCo;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25C360A260B;
	Mon,  7 Dec 2026 15:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D25C360A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RSvqMHCo
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUsbI1925589;
	Mon, 7 Dec 2026 15:01:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=FSP72Kp45+yhB87JT
	yNyC831R8eK0LN3ilYcyA26hs8=; b=RSvqMHCoVGeAN3XOXGzgFceL8YAweQgS6
	jvQXxBGfobxeMXaSl+xTN9JO31sJniTWJ5PfNji99Zzuz1GkQb8HFR9CSifl7e7q
	RQ8nMyMjD+wjZxOOoO9jw91nVTgwCZ6SkYB6W4Wt6JpZ2hFSLUKol4v+JSerba/v
	Ikf4nbES8A6VD7VHER0zLjXVvAFQxugB8cjfnL4XaYZzutWPhAOQbN8qUVvinlGg
	9bU7bKsuca2vVryzQbrfgiDzrbror2QmpYM+a8F0NRis1P0Nnml7I+/Nm9mxkUMN
	7i5z5i5H+ICWfipBS0JVE7Cb91RpRwIWXWZ+RFD6X69f3HErChdFA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3sdcp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:53 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EPv001641985;
	Mon, 7 Dec 2026 15:01:53 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavntc2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:52 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F0waQ63832358
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:00:58 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 24AD058065;
	Mon,  7 Dec 2026 15:01:51 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CA1E158069;
	Mon,  7 Dec 2026 15:01:49 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:49 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 13/19] s390/pageattr: Avoid splitting direct map alias
Date: Mon,  7 Dec 2026 16:01:21 +0100
Message-ID: <20261207150127.1701117-14-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX9OMV8iEDjG7y
 B26dmYW1iFBxWt47JutwgCJPPm3djIEKur3dKC2Pscp2Zj5ssevom1/2KREsD75c4Ph6zxzAUiB
 4qv2xG58tduqrdDgj9mr6st3KQpd6br4ccjznD8NHFrMGhDpYtWRhOv9Xtqn6uCIVh2zW52egPk
 BYeLMebetIEx2d7opUmvcTBYBjY+H9oeyg7E0gZlusQ1BI29G0eWnZbn00y6H8trOsHMnYZZq4K
 bzGvS/MYtK1Q/VPZQF53IZdRMK4ampTtTPbKDYOOcYfU84939GF09mw9DS7a8m+BntUXuQztXLr
 jR6H99hItOWDl5BmNFBWPXzMkw4jtY34QS9I7T4f2PLJWU3l5VMfTWwnK8Seg2xUkl23WE6KA2c
 xwwkkAqU6UeecYs37veqkBqwbc/RvbopoScrlPKXugNCOD23VynaglvJxQ8A31qyCJs0HYaGQke
 VbIw5WZH3WrMPdRN/qw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX8HeDb6OgERe9
 CVU9v719kpH7OwLBlhL5wfsc7sXGJc3idOPMvAi5yHLq9D3v9NlnzqzBhKlXsdeECRxS3dGK80q
 wGJJCPjBzfPS6Ykank3EHpALGp3btx0=
X-Proofpoint-GUID: xi0s7accsiObTg0-ru_erJA_LFS2Ja40
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b16ca61 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=VHyitLAJ4qXgnORGsxwA:9
X-Proofpoint-ORIG-GUID: xi0s7accsiObTg0-ru_erJA_LFS2Ja40
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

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

