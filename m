Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314537;
	b=nsZXTLI18hGxY4kyJzzdPn75nlkX2biMV6+X92EvFUfQTXNlEztJgUBJvFPBVHDNLPAv
	 x1Y1UG+uaZJt2OwCcOB9qnUi5s2IcmZYqufC+nbFJCxpTmDSojO+CTwDVIaakgk6vnlXn
	 C+FEq+EObY1kAYGr0b0A03ADtXabsfxcd7rvobxl0oZMRsMKCNwZYH0fOxIDNWL+6rz3H
	 vd4KAc2pJg2JtqHXvWsXW/oLK4FD74NOqtRLnrCBhqavHQQLKHpYgEOKCmFvTpoG1WF7F
	 Gp02LPb8zGJBIlvZFu3QWm2kYqfRyJRN2rDL+5wxZOvy5kfmk8qQPJpiiBENG4Nf4YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v5ME7dhVlMnVvYOVNdtBxdxbFZgsm4PbczX3UKkRHyE=;
	b=0kKILryaBCjtALwZJyZX8ZWG2OOIV0+elORUoxTayfTGWfbu95J71beSlDl80Zw0AGlk
	 t6nRcjcVB+4ZHKIT4yWhywtj78rVUpnTjhFhC6H/fxAPFGj+y5hCpZQyvV2zGUonRFKDO
	 oI03O+XHQc/HYZrdEqP3gDspq5NIkAu7WmHxEdQ6Cr7gsOozGgmYe0Q84SIrP4NuMnPHv
	 MtwrDjZcx4ih35VQN2njXspCjxR8WQK7tUtXw1w9OysFt4LFhDoRV4gNt0o7gPmx/9f96
	 5+RPsNj6apLeshFNen+uO0IvQ43leFRJdmlrtSZ3PCqIH33dK5+GHOuO9z6hcmVXS2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K76s+VuE;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BC6606A339;
	Thu,  3 Dec 2026 16:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BC6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K76s+VuE
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3G4YjO3981929;
	Thu, 3 Dec 2026 16:15:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=v5ME7dhVlMnVvYOVN
	dtBxdxbFZgsm4PbczX3UKkRHyE=; b=K76s+VuECbypnwOn2nf7APGr+l2MvQJXN
	ZfthBaJ3lY4/eEXMdp0194W26KxZXqe7wl7IDfKWle0Few4RLUCfZWAT3RAI68wi
	tns0d4+q+9i+zNsLUKtxvV/gDbwsopDNq1ZxydP58R5aef4Vp3NGqiz3VVmWZbbK
	UF9uqn15gQaFMdqGePiMkhWWgieam6J7eTKPNx/EHGWB/4RC6ady92cRpik8Z8CJ
	hXX1LVUxEpXhe5F0RAnFpICM1x732AOMPjoLyf35ikkBCdPIETEQB/2j3P1T8nhS
	kwVTtg8TV/pLb9IAGc1enpIZ1lFGXQvErjVOUk0wh6zZWpazo4WbA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf47w35-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:33 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FoxBY771269;
	Thu, 3 Dec 2026 16:15:33 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h98xud-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:33 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3GFTus48693694
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 16:15:29 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 332C42006A;
	Thu,  3 Dec 2026 16:15:29 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0986A20065;
	Thu,  3 Dec 2026 16:15:29 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 16:15:28 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v3 11/12] KVM: s390: vsie: Fix improper shadowing of non-present host ptes
Date: Thu,  3 Dec 2026 17:15:26 +0100
Message-ID: <20261203161527.188235-12-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203161527.188235-1-imbrenda@linux.ibm.com>
References: <20261203161527.188235-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXzreNSilGSXah
 PX6mmW56Shl2btDRUa7Hu2RKrHFo7kqmzhfMiwAcCAk9rhhkX5NzTxJQrxYxAjK1q3y4ig6DsfX
 ESepGPM+4xsRrykClJB0UJDn4+21Agw=
X-Proofpoint-ORIG-GUID: q3t0qGr530PW0_VGzk4UvBQGnSeGBBZa
X-Proofpoint-GUID: q3t0qGr530PW0_VGzk4UvBQGnSeGBBZa
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b1195a6 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=z8gcGgh87O6MxCmE1DIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX3z2x9FggyE5m
 Gv6Xuf6DVA+6rrcWQV48xIZUQAE643RbRACdU9PwRQ9qKGPKHtXCYAyT7oUC047ym68F/StE/+9
 jJg1bXeNxib7gqQfU9izKVmaYYRXjkyAkWVsau+8VyyYFKhs+lPT4dFEJ14wir004bo1NG5vk7p
 pXNOYWDtiw7rMAauZRnLv+GcMjWZoB8wUDhfullVBX1m5nMXvnKaYzueExsrNC7qMjmltfY9R8e
 9lIMmm964DxEv2vflm6TrlPg9CTdS/kb/xlrSfcfG2XYPjyyQGt6qRpZzUKqDPF2ymsDwg8y1hC
 +g5Jpfzzee5lf6FeaGaXPhNPEyVkIyKLOw/hdWzMJ1sWIl7rN1sz6+lEChJl7LhSPZ/t1T4ICkq
 jN7q1VUqb15cj+ApRh7wjFf/xbfY5RLyGe0t2ogeyozbbTDbWpbtZ9uyhDnNEu/l18cTnHzt6IE
 ubGQ3ZBz1JIyziAn0jw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030064

If a host pte that is being shadowed was empty in the old mapping, the
new mapping might end up not write-protected, even if it should have
been, because empty ptes do not have the p bit set.

Fix by only and-ing the old host p bit if the old entry was present.

Fixes: fd7bc612cf27 ("KVM: s390: vsie: Fix nested guest memory shadowing")
Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/s390/gaccess.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/s390/kvm/s390/gaccess.c b/arch/s390/kvm/s390/gaccess.c
index 2d27dcb68002..158af3415e2d 100644
--- a/arch/s390/kvm/s390/gaccess.c
+++ b/arch/s390/kvm/s390/gaccess.c
@@ -1434,7 +1434,8 @@ static int _do_shadow_pte(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gpa_t
 	newpte = _pte(f->pfn, f->writable, !p, ptep_h->s.s);
 	newpte.s.d |= ptep_h->s.d;
 	newpte.s.sd |= ptep_h->s.sd;
-	newpte.h.p &= ptep_h->h.p;
+	if (ptep_h->s.pr)
+		newpte.h.p &= ptep_h->h.p;
 	if (!newpte.h.p && !f->writable) {
 		rc = -EOPNOTSUPP;
 	} else {
-- 
2.56.1

