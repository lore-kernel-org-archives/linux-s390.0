Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921564;
	b=lqBAoltUm2+MJ3Ju08L5LGHJ43OuOYRY8ZtlRhyyAgy0Ex6e0Td6UTZ0oyFcSyFnLu2/
	 h65hVE5KeprFD3K8bGJt8Mb0yeu2ydcHL7DFMC0QIpMcgpUT1vEnosxF/pzeS+eqapC1v
	 upxLRaFwFfLK0H4F3RQfEzQ1qc5jxJval0fjK2uqogbl8ITbwnrlpqKFwhgqMlcQfwe69
	 Y0jtA2P3KjfXnO+iX0rrpBcHrRKT7Xl1VfaPV/8c0T1GdRGUbWw/T869pqRQPRfLsMKUr
	 yrRRpdyLGJrYdeihIoEsfHoJR6YX4pdEe9skKwVq/kHl4f3aUUs905LV4Hl+wol6r+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z1GSXdtjBNTVBkdXPABRUj5L6yxahN5Eoi/g/JScec8=;
	b=ZVyAtJ77yDvjgdh0EY9xFCzcZnxgMZmM0kUzABkEj4S2pLl76FJ7lE/+2jEhRqKttxdl
	 WMub3rPxQ4WP4duAWb9MkcaUOzRViTdizDma7HUg5huzvt1S3+OwpKwEqJyftak9FbZem
	 FprMwCaMCATbAJwtpOoEQfp/Dd0zFZmi1Sm9N/ituWGAZgHs1JiwWvP2Ler2D8LB/Vpk4
	 cDGN2XDmZl6Nv+V7dgvZNXT84elTHHFTJTrrQtEH0EsRSsMefAUtyaeIasqswunikiXZm
	 G4o2Gde2jheaNwZV6Gbl5Gpc5zhnUtyK46K46Pnw24kTQdnBhFjEDxQVDrYqsSUiHYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="WayjL90/";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8216606A325;
	Thu, 10 Dec 2026 16:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8216606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WayjL90/
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAChs3Y3495521;
	Thu, 10 Dec 2026 16:52:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Z1GSXdtjBNTVBkdXP
	ABRUj5L6yxahN5Eoi/g/JScec8=; b=WayjL90/vfGufQbV1hLxRfkJhQTOBwpl2
	6JecSZUZCk94FAICbPSiw0MiEBc7K4c0GQG02g22Dh+k7xzgLFbp8ly9QGbmRhFM
	26dVwhg63m9Q85ciuzAypF/AfD8EfqpykGvw4ZCwfUmdvtKI038t4TvR92nrsHVb
	gShpb3m0sFK9aymsMmMumBG7szXnlBvYFHsrmJxi45srCv2uyIepVqkgDe/foe6v
	2s6DCqKpv6+FCjNJkG0b/Idhlx9pfs3h/csxzwAiJK8wrRhp9luQBTPX1+GwwVU9
	1zq/w01JWGBBA2UeCIubiXxzMkLTiOrDWiPzB7MU6BDBepyF9Ugxw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78upbdw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:52:40 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGFZb13523609;
	Thu, 10 Dec 2026 16:52:40 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxutsm5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:52:40 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGqc5F19071654
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:52:38 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7B2F358060;
	Thu, 10 Dec 2026 16:52:38 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7021E58056;
	Thu, 10 Dec 2026 16:52:36 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:52:36 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v1 1/7] KVM: s390: Fix minor UB issue
Date: Thu, 10 Dec 2026 17:52:27 +0100
Message-ID: <20261210165233.277957-2-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165233.277957-1-imbrenda@linux.ibm.com>
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX2zqhUIZ7Wej0
 1dbxMdtg9A+OaArvMgX2rTJjRK3kth9euL+CuVneskA/WhaiKgRKkPqK9sMtOkDO1qGdkk1S2R3
 28DfugM0IWWyzbt2vj3IXIcT43rJpFR9i6IWSdhaUjwqJ83o0rewfAMaK5V7DscM7ohHvqcZeLM
 2MQMbqxsIutpZJHL4wSGgGlJIuCNugfwbr2QU0sZImyOtpThbMReOfX6e8+oNZpjySH79Hp8wix
 xJ3eDWIcHOdhbsDf2CqQUCFNxpbbmlVpAcFrQP3vs6RY/WRWbVu5jAUPqcW1EsnTdbGa7bp6AtH
 QTNnvUhVKLM+MtwgCwy/ef1ISMRr9A8SuPIokjOADsGQDVKyJZJkKbUaoIBffH15kvzPM+JajLR
 FjRLXSNMaQprF6x9YfNGLMoI7hACYoRjaau1ZAGXXfJT1+alQcPQ8TZReWbq+Z25lO1fmpk9hWL
 zuIR6v8njskTEctT/zg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1ad8d8 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=pEybhg4q-Ij9yWHYBN8A:9
X-Proofpoint-GUID: D4VimDhu8LsIKCtA_wQs8f3ue-CeGTBe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX4mj4WjC2A0aT
 PnT3mal7vmHubw6eSJ3R+YRqdPqSTQJ90JYtVh1WJB+HQXwcNe6xgNkqPRegVRAwH/lL1DkuARy
 3IklwEA8SnyAAjLYoM7r7lAGisYKhhw=
X-Proofpoint-ORIG-GUID: D4VimDhu8LsIKCtA_wQs8f3ue-CeGTBe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

Since state->bits is an array of u8, the value gets promoted to
(signed) int when performing the shift, which might shift things into
the sign bit, which in turn is UB.

Fix by casting to unsigned long.

Fixes: 7b368470e1a4 ("KVM: s390: KVM page table management functions: CMMA")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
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

