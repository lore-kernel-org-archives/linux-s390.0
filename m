Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294035;
	b=LC+u6fYu8fL/YUE5BKJ/v9HjDQc1QXV8lwBNuka96/k5Cju1fH60rg/NKv5lGwhJtBid
	 1d8pWNN3jf/fmDC44rYe/fggok5GXPJp4fe1ee5ixefTrnOPz7CYSYiIOH+fUy4xr0YmM
	 v8Cxq5ia1PUhXK/UWZaXaLkztW/GlbIqUYTRr7tyKC1OyYdWPprGzHZ6jSbAbD4oS0EuW
	 ofiLSrlzJ8GrssaTnvAj9P5eyDSM/bYc0WuicMz53UOEW3WjqeV/XXO6nZdSZkPooA5KF
	 ZQorjcPJ20TJJXzz5mXCpvqQjQCl79k42gAqk3Z/KqSI6/tklHXEvLv2tdGKN7fkVQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yFqOa6+5SOmnR1oJC5lyxz8DtAuWX3jqLicwJ+yvaGs=;
	b=cMSqMdYZlTexfJg/W/RCH53Zuv+0byaK2XT3DQ9JZV5vgTVV1gFFt09zXZ98eZD/2q+H
	 AOuFEKZmuvkMv5GOn1rAwJP963KQCheYpJVGY/42MIaDif0ygeEdQfGS/EZDgWLRWK5IS
	 CMP5KLHvaPNHCnSSGTA3I+yZPFgPx0PX0hEEGX44rQvqukgiT/nSqREQd7hbogvjzBuj8
	 CZLuTvqnPrgVTdrfFL0HinkGdm+pv7BZo+Q8ESoSC3riEdbeVh87zUGBtxP351eZ2QbeV
	 kSgR7CAFTduEkfUHbw5kajGZR3Qr49WK2hlqj92swvdY47KO3NfXclq69jWh0h6KYPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R4RImRZz;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADB9606A684;
	Thu,  3 Dec 2026 10:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ADB9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R4RImRZz
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374VPT2872226;
	Thu, 3 Dec 2026 10:33:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=yFqOa6+5SOmnR1oJC
	5lyxz8DtAuWX3jqLicwJ+yvaGs=; b=R4RImRZzfHL+2TjU5P3/ALUnvW4lYeSsv
	dKfWS9WB/y5+IjplZt4wHPpvHGxv7AJ/gfOeFYKfqPYqb2v/phdxXXIX7GwSXz9H
	8eWyEAxYhWOTqGPyt848LiQ1+Uy3hBgICgpz5e6KtSutjzvQUdBZax0PxIQJr73q
	M+dpwISHV6ZMJbwq6jpJcOu/JV4sfM636UhD98TCQUDZFjSwCmSA7NazZa8OJwYT
	ZFQGl+CGjUWdenCx5ngdXJ9x+yO8/FCL/RQxYm7BuQwcfkDJ2Yf53fq+Rwc1nk2t
	dcfJBwzxMElsFNWpRGUp4GdOhVDRm0i/ajO0pPPw9GclqbFvifS1Q==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf46g1c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:52 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJQil289334;
	Thu, 3 Dec 2026 10:33:51 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1gc0c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:51 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AXlCZ49545688
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:33:47 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9B9F62005A;
	Thu,  3 Dec 2026 10:33:47 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 73FBE2004E;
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
Subject: [PATCH 09/17] s390/mm: Add _SEGMENT_ENTRY_TYPE
Date: Thu,  3 Dec 2026 11:33:37 +0100
Message-ID: <20261203103345.1206548-10-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX0s7276RAfXho
 EVfaSkZOKUxP6nESpyZ2em3G0dxm66LuKlWWwQcygwTfXamUBpem6PGCmiXJV0MReWgbRSWcREP
 2+0ASnfyiHCsX4a1qx4TeAncEzpRr6A=
X-Proofpoint-ORIG-GUID: buDCn1VPJT0TjrMJBBion7399IAUE3EG
X-Proofpoint-GUID: buDCn1VPJT0TjrMJBBion7399IAUE3EG
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b114590 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=h8olrO6yWBtVrc2aQ-8A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX3NYE1mpGARkD
 XMnFUY8D6WDa7LrHvOxJpsOGAa7c/hlLEOFNcnXqWG+3IxVuV4t0qYbAlL83ptAm0P1JDh/jgNe
 vEptxVHBSam9E8yiKVby4+rLyIW9vnJl0IU2CXHIPa5BN3rzDHzfdkPCm/CE6yjIwAGy5A2s+Md
 cT0kuDrpfREnhHK8HXam/WcXiFQ5EV0bZPt1dF2f28NG8q+1EzeAlBqZVWJDWqrDmUJtywFRA5B
 +BJLNnPuLwL/7PlMuHfAMemif59PWw5PXF3Hesz3Y497Rsiq3b6oW5fgG4tEJ4GrG0W67mduFPp
 Nho80xoNG2NmsdMhzTviw3hTKyys6g5tB7d27nvyM0b0sold8WTklvbehTYCZHUplnuBAEvMWn6
 qAjgiEXFb6ZM7Hij5rNprDgicKh8oFaUzeq87kATg/T93mKEGGmDpYXbzNd16K5AaNN1cxVOxrc
 F4pJemDLaoUd3bjtYtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030040

Add missing _SEGMENT_ENTRY_TYPE to page table definitions.
Required by subsequent code changes, but completes the existing
definitions in any case.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/pgtable.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index a4ad6eb361d3..a09055f3eb58 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -310,6 +310,7 @@ void setup_protection_map(void);
 #define _SEGMENT_ENTRY_NOEXEC	0x100	/* segment no-execute bit	    */
 #define _SEGMENT_ENTRY_INVALID	0x20	/* invalid segment table entry	    */
 #define _SEGMENT_ENTRY_TYPE_MASK 0x0c	/* segment table type mask	    */
+#define _SEGMENT_ENTRY_TYPE	0x00	/* segment table type		    */
 
 #define _SEGMENT_ENTRY		(_SEGMENT_ENTRY_PRESENT)
 #define _SEGMENT_ENTRY_EMPTY	(_SEGMENT_ENTRY_INVALID)
-- 
2.53.0

