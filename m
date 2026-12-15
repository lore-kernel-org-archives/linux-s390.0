Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348432;
	b=xL5AJdDJy6rXoqXxEcek/m7mcFBFAcqLS/Zhgz3MIxM2RIRRxnL9jDySKAIJFmEF1lPO
	 Ili3YAkBwxBBosB6E8A8nDwVKgcyCVA29LkD3rtHoYsBu6Ht3uvP4P/lObtv4FxEG4AFq
	 sqiJpsVfBjroA6bcvzIdWfNkfcP8SLx5XJZ2Jlbr1XkalJeeuIk5WHDp/VasuxoUC3DUB
	 sHXlT5XoA0aT1aiLSvQ/4ylX7OewmxStLgzmngVtbH90Tt+W8w8qIZSSHiJ6XY6ys7ETx
	 Su5Z8ukrAC8TD+xGGg70SDsfCBD3UeejSq/bH6+ayltbZntKS2fQZZZIcjeLomJGy3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Z7sfLJ97sTwyWHP6cHvaAKRHwxRCRTAeqLSL5SztLA=;
	b=xB/iLv4ubvBanOdqpw5hVjtg35NE5YTelO0vGCDW6XVcaLcWxKDJenUqmgFBAmRUn5ek
	 mOcZszMDb+KjcmzoAMT6dmUfsawKPuuZ4p46RxUoh09JsGLB0/wKNdumDG1o4VxUa3VYv
	 r7ybijFRxkYJCOvK+sMd3ZN+pxTXow+LTiWwgGLZ9QgispDmkJ4A79fn0WGBgRN7QX1fD
	 sscoYb5/GVRJ0+eacwfbCkx/7iw9C4XvpxK/kuZi/4UC2Fe33zJmDhVQES0679CL7lWkv
	 xf8gIPhccRIHW2fDTkiVfQLVMmV/ErYkVCdEMHDX4/LhvSqADd4O/78vVjj3EFpwGhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=M83Dpwja;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05D5606A31F;
	Tue, 15 Dec 2026 15:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=M83Dpwja
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0apZ605535;
	Tue, 15 Dec 2026 15:27:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=5Z7sfLJ97sTwyWHP6
	cHvaAKRHwxRCRTAeqLSL5SztLA=; b=M83Dpwjamo3bsZAUaUpxRhoQvDrnw4BoG
	jGLMqbpuE6rO3vballn8FRBap4SqNWoAfCx1KezMj/A5Hz4IX722GC1nKQ5uWw5Y
	M8mRGXKWAVNHNxLWiVVa3ohhtVgKUN7HB6MdQp+SOmuWYgHJjI1E5Ob7wxYJAqOO
	OFOprWxWUSzZrBOOqB3DYbqhqdEBc27aCRNFe6FVEJPl3KuU0T2eNEhrDkpLytyH
	SmeQIi7HdY3Ts4gpWMgOWYgyM2TSF7IgRH3Qw5MZo2X12Y8ZQnopSb1kBgysCtUK
	ZaVlB6gJyqoMj/Xmph+kTx3cJx5fRTHz0TGzgQTCJGAXzo5K2iPDQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw868y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:08 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4Rso1780499;
	Tue, 15 Dec 2026 15:27:07 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvj35f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:07 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFR5YQ5046972
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:27:05 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4831558045;
	Tue, 15 Dec 2026 15:27:05 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 40E2C58052;
	Tue, 15 Dec 2026 15:27:04 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com (unknown [9.87.128.15])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:27:04 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com
Subject: [GIT PULL 07/10] KVM: s390: Fix minor UB issue
Date: Tue, 15 Dec 2026 16:21:46 +0100
Message-ID: <20261215152630.555303-8-frankja@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152630.555303-1-frankja@linux.ibm.com>
References: <20261215152630.555303-1-frankja@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b215c4c cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=o3KynULE2SnECRxBojMA:9
X-Proofpoint-ORIG-GUID: 2wGtxCJlZz-8QuGOO8gBpDCw0mpDJhpC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX/ZC4zvsS3VoD
 MAfj6CMAJzvumLYTklCxKUSOnw3SrysPFtLWW++NV1C1adwk9G6Kd3s8bszWXRlecYk7+uabRhU
 jtSMjsxpHWr24qyCiJbT0DFtBjP9PN8=
X-Proofpoint-GUID: 2wGtxCJlZz-8QuGOO8gBpDCw0mpDJhpC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXyrni5/qxGTiU
 2sh4d5Qb74kgB48/VNIBv1ga+b6ztG/jn2avwXQFfuti3F4toH+7jeetxcTSVNUmsE1rElrfr9E
 yCur3uQsOLyOEnzfIgLlt2Yg9toWPik9gTDNyMTBWMT33SRakPdYklCf/FfavCxrHR0VKpJK3mU
 vFg+53vJeCP3lbnJoiOJCodxtf/tNp5DRt/OdRQZhecQL7RPdORH+yu+XTFk305GynO2m16pbZe
 BMeQWKgWRfcRxiEtZjokWMsPs9RCOKB4DsXsjj++61rqOCCxCHQV6Jg9URibFeu1cngFjVr7Y+V
 +wLtc7+qFa5o5LdtdRpGmogFryg7eghOl/Nj8U2awOs177/hjndeAtCKnIWlBXujLFGLR2+NN76
 XF+PTnCKL8Fwj6jn2OycSVk8E3YQ5yzlEzsoUSlksqOBEAJJIu3DCMYohvLWWMxiHR4F7ip3lwg
 Mcv9aLm85xY0wAT3ltw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

Since state->bits is an array of u8, the value gets promoted to
(signed) int when performing the shift, which might shift things into
the sign bit, which in turn is UB.

Fix by casting to unsigned long.

Fixes: 7b368470e1a4 ("KVM: s390: KVM page table management functions: CMMA")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
---
 arch/s390/kvm/gmap/dat.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
index 02bc874d004f..c3cef509a7dc 100644
--- a/arch/s390/kvm/gmap/dat.c
+++ b/arch/s390/kvm/gmap/dat.c
@@ -1279,7 +1279,7 @@ static long __dat_set_cmma_pte(union pte *ptep, gfn_t gfn, gfn_t next, struct da
 	struct dat_set_cmma_state *state = walk->priv;
 	union pgste pgste, tmp;
 
-	tmp.val = (state->bits[gfn - walk->start] << 24) & state->mask;
+	tmp.val = ((unsigned long)state->bits[gfn - walk->start] << 24) & state->mask;
 
 	pgste = pgste_get_lock(ptep);
 	pgste.usage = tmp.usage;
-- 
2.56.1

