Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237443;
	b=X8irGZO88E5bsUd4Qqu0d+/ZyV21L9ylzc92VP2sm3wZXfbc/NWw3KisWoi5gnl2rZfz
	 /o84Qib77uSFimqSxHvRb6U7dHCdHyJAewFTirYFTnaXuN6n5FHNjjRAB3MjeEaQwBLkk
	 kXHaAvXFX4S9WNkUU0ZOATGjwn5H0zljE1SgyY30TY8D175hvwx3uZ9r3OdbS7Wo/CX7Q
	 /V2gf9xJq/bbyX5FoP52sD8oCBp/ud8wolrZ2rpT2SEi79PbhBU6hKSQqb5cS39NOZRmt
	 ikopfiofFkfChAzGueJwg2Qt/AxZqLH4quW1O8S9VY5Bu5/J5ciXxUNQ8FPHeviqoxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aVnxt86cEXXgqrjA5GEqH0EoGaNYiB+I+dzAuES7PaU=;
	b=EnvDULrb1VWCwESDLV57BzzaltYNVBEUHYC02iNEFH3zsTzsHtwphss2WdCij5ybvGNO
	 wsP3hzSiYeSKdGWUG+dPqInWSIxznqwPH10bR/24xsTz6+xCDv8dNdN2L9tqIwjA33COB
	 3ZB3m/K0AVcpQVpmMysGrbEk9oWYWvB6XAooEGfBy580kwd8ZkLC1NrrgS+7cpaYibV8z
	 ovFHsiLkEEkWbLnbPVW4bZHtNLcKEhdQWgJgPDi3iQ1GekOZYB9+uY9vHklWm5fnWqdYQ
	 74hujO09m/zKLijAQ1vL38Vf/rQPGhk5QU+LhppNsQdyYC36JgpPoUMV5REdQ2GGtPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fL5X9duy;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA44606A6A8;
	Wed,  2 Dec 2026 18:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA44606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fL5X9duy
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I4rPS3755120;
	Wed, 2 Dec 2026 18:50:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=aVnxt86cEXXgqrjA5
	GEqH0EoGaNYiB+I+dzAuES7PaU=; b=fL5X9duyjG32yI0jwmHnAr+4tIKZ+35M/
	AlEZNt7npQHBeq045VYwnXJpF2bF5Rnfzwr7w8QagnbkYDtjlmk6TBKOP1vOh0Na
	9W4AxIX+jSw0OojWJNviolHj1AnA99szXTwz62Ob/wlkB0XXbpL1NDeVp0d378Xr
	UIGweFhNgwQ3/qRtgWP09A3/uCgIrMK/ogCkwddD2nXdcIk5YDTTuwu0FE/5lhkD
	CK9adozpV77NaaLpxiuJPaMCyKQqsgR1YaMQNIEym45FXS6p3x/Na3Fa/c1d8PSR
	6XnRO56uXDN7/3mA+OEAfhhQFIft7BTwz2xXXuFlsnZgC1bBBKi4w==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtbf87-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:27 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I7PCg416887;
	Wed, 2 Dec 2026 18:50:26 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv4sfr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:26 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2IoMOi51905002
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 18:50:22 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CC26F20040;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A23E92004B;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v2 10/12] KVM: s390: Disallow 2G pages for guests up to 2G
Date: Wed,  2 Dec 2026 19:50:18 +0100
Message-ID: <20261202185020.241132-11-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202185020.241132-1-imbrenda@linux.ibm.com>
References: <20261202185020.241132-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: QNfwXlaBYR96phwnaJ3IXI3ClQktgR4m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX4FSb/AzlCxV9
 YJJI2hBGFDWtzJl4vcvzNuJjYU/hNER6E+2P2ZSI/L4APAkb6chDrwIOUgXuOg67nvwbI6KnCSz
 ucMSRxnH03DNXIsqxf/Bs9S5/5DfhCpZp0KyumBCaS8CrhSddAP6NtmJnH0RQQzbx2DfuZY/IL9
 KdOKlbVtHq//vS0b662OQJlqMPHCFJSkZF2VsmWKsL+x4x7gahU3743DfkSsBsZSCuoT/Gus2ny
 /zIkddZMUyQTgmx2qLxjGAC7mry7tD9v135fn3Zhn237BhzGLqnPsGPbZdl4wtg+DjhKBHkN39N
 1DKbyMcn2GczX27F1GaMg5ndwJfUL449yvxK9IMpC4iPb+XTOH8XMPAaW/nTN2VXMDzjkwj5nE9
 S7+Yo1z846fNm1wHXmavWFcr/BLlBIqzkckqLVmdJ71iQCvE9sTvASRUBZKSMPTgiBOf55a7Tql
 zI2503y/yO/9fXO2/vQ==
X-Proofpoint-GUID: QNfwXlaBYR96phwnaJ3IXI3ClQktgR4m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX28DfgcqdvK0V
 8xBYKkwK3UQ71K6bkJ4UnycrlNddzkGBkV36rA5z5Pm20kNUlLVFBSIb+QRRfYDqjM8T5R9J97+
 q3+K4x6uDd+ElLj3FPLdXLOKUeZLz1g=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b106873 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=0wzihvzkjKV-SC02:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=cSz8bIq6rPpAfU98cMMA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020074

If a guest of size exactly 2G is being backed with a 2G page by
userspace, gmap will try to use a 2G page (large pud).
But due to the address space being <= 2G, a segment-type ASCE is used,
which means that there are no puds. This causes some checks to fail and
ultimately kill the VM.

Fix by disallowing 2G large pages for guests with a segment-type ASCE.

Fixes: 46756c086310 ("KVM: s390: Allow for 2G hugepages")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/gmap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
index e54f911aa841..437abb32d2c7 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -802,7 +802,8 @@ static inline bool gmap_2g_allowed(struct gmap *gmap, struct guest_fault *f,
 	return test_bit(GMAP_FLAG_ALLOW_HPAGE_2G, &gmap->flags) &&
 	       !((f->gfn ^ f->pfn) & ~_REGION3_FR_MASK) &&
 	       slot->base_gfn <= ALIGN_DOWN(f->gfn, _PAGES_PER_REGION3) &&
-	       slot->base_gfn + slot->npages >= ALIGN(f->gfn + 1, _PAGES_PER_REGION3);
+	       slot->base_gfn + slot->npages >= ALIGN(f->gfn + 1, _PAGES_PER_REGION3) &&
+	       gmap->asce.dt > ASCE_TYPE_SEGMENT;
 }
 
 /**
-- 
2.56.1

