Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348436;
	b=p2D1hz2dkiDR2JIGGystZ6YLlFd79CRym/gmHakqEsdC+PzFAqRc/pOqTUvWiA1x4YBd
	 jMZI2hDi4a4jtr56NAoLseZcUJZLny1ZWBFOQ2MCwx1hiE4ieKEsFeviVRSiDIZLhYYNr
	 yOsdZGcLVffW3zyGkTDpGOsjHXH7C5Ji0DDgtaqmkK3McZAF3RQdtw00/HpTHBdswKDLH
	 vZfWkMx1fwWacRXt3qp/Wg2ZmmdnIr4ck9bjhh1MQOetRcgDvC3w/zITiDfjh829+OBLa
	 RBEfjCGhh+STtbEEQqad9XV0jmfok2tFw3c7xcYq0u76WY/ydnjTdiRj3nkYR61UKlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kw4C8h2DMC1s87QiUSH0JMkS9LljN0cBmXO+tq0rD1U=;
	b=P2w8cssuGkXX+CXvtq3b0EQyeMANU+Tkdhsvjogv+EGDflfdNFIpFdMSpRJ1CSYe3OPk
	 6u+ipfl2IVn9zX1bQOChScppQpMMm8ibz3mqqn03M4Tqrw9v9BARciXQppO4Kn8Up1wwG
	 ryuGZ1urMlFeoBEEaPp3cKjo8tKF3Fe/06Xo1577gFBCOOupxXpDbffVPEjI2kqPbucPu
	 4J4sMmENiwwq/YW2TlPVzjsSSzsNBX47UrRpMis0FZ0mFNsxrJgJf/SRLXUy2/XuRwgRi
	 Uc/z9MaElO9qTXnI8wz6hFaysU6CtBzsUSACHSPx1IK1akD5WyOJ/VIbqw+kIX8gMfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=POlMQH9W;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E97F606A682;
	Tue, 15 Dec 2026 15:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E97F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=POlMQH9W
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0Bve3134688;
	Tue, 15 Dec 2026 15:27:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Kw4C8h2DMC1s87QiU
	SH0JMkS9LljN0cBmXO+tq0rD1U=; b=POlMQH9WAN11oEiNPGPDcHNDgXTNbzDQ7
	S2nuMFf6GaruUGKD+P0ShV3gxy5tew3XfK0+jciNA+mcNodn78gh8HjffTrIsuSI
	cJoxZxfPpYPB62f5fByUNqDLHgw/isSEbLetJRum+tczLNZiVctTsjC6HnFU8zyF
	DHcyOG84yhEASAyECXvWfJcS6ldHsFRof1WLLs8eGU8JKwJFsjTzVNgd3wL0hqnx
	1/CKpI+T/YmpQKRVoNudsrjFMjGA4Ag/lD2WZ4XEYlEBQ13AcYCeCffmJrhL8Ihz
	accLkZiZ1CzuFpG53dLTkuKPmSwJy8PtqEKTriMaiSBxsC6P0Zl9w==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemg6ph-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:06 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFE8SkJ2581781;
	Tue, 15 Dec 2026 15:27:05 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725r9tm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:05 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFR4at33096268
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:27:04 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1D2D358045;
	Tue, 15 Dec 2026 15:27:04 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0CA9C58056;
	Tue, 15 Dec 2026 15:27:03 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com (unknown [9.87.128.15])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:27:02 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com
Subject: [GIT PULL 06/10] KVM: s390: Fix dat_split_crste()
Date: Tue, 15 Dec 2026 16:21:45 +0100
Message-ID: <20261215152630.555303-7-frankja@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXxbG6QWjWGaMX
 rdiow5b7SCxo0IRasSPWV8ZC/YGU9ZjnaEIsIrSC3sFDHY2xlXpB7V0FqtrrTXAvJjD7cES01AI
 2NpD5a24Z0Tt5kPLr9tg15rGKNy9DP4=
X-Proofpoint-GUID: zfm2B_DNN_YMuAN6KjAh0cEtpYV_hRTB
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b215c4a cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=vrwSpWrq_QCKnBXoLO4A:9
X-Proofpoint-ORIG-GUID: zfm2B_DNN_YMuAN6KjAh0cEtpYV_hRTB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX3X7A0Qn8QWsF
 jho0w4ppF9I08D2B/KCnv9tqv743pbTe8he8JC9bIuJX3lsGHVBK1NOVR69XOHdo88Msvr9MdqQ
 TlmzTlsonzgqXYVzsdhnLWBGgAPWvE0RVhxQ9jK6A9ZCGFyk2f6P8A+beN4VsoGWHVINyA81sHE
 MmacFjJ/p/K63k1io5UmTozWNNhQ8oOPivrXO74hrRQn8tRQaHSv8eihZ8S3/arBSGRwFHzQZTE
 rO6PHgcdjQmlBrkNzuobS2MYSpZxS5P+nInF10P4r425CebsE/HWauSTIgcZWy9dGo3/bf4NMPD
 7QKHLVAjOXZKxbiiKp9iRr2Y+YxJRw6I+nT2qTH2tloU50sX4XRYgXO72pas6fio2ZhNjweEoCR
 CqcA2qdUxTrWLGoyyno7A81RYpOr7ZkIsAhFkkYqMFg/HKYE8oOAKLKFbuhRbPlXywJ1d4bjOW2
 FMdFV1oiJRz4b824msw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

A large region-3 entry (pud) might have stray bits where the segment
index is located, which is not a problem by itself, since hardware
ignores them.

The problem arises in dat_split_crste(), which assumes that there are
no stray bits. The stray bits were not cleared and could have ended up
overlapping the actual segment index of the split table.

Fix by clearing the segment index in dat_split_crste().

Fixes: 2db149a0a6c5 ("KVM: s390: KVM page table management functions: walks")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 arch/s390/kvm/gmap/dat.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
index aee22867309c..02bc874d004f 100644
--- a/arch/s390/kvm/gmap/dat.c
+++ b/arch/s390/kvm/gmap/dat.c
@@ -302,6 +302,7 @@ static int dat_split_crste(struct kvm_s390_mmu_cache *mc, union crste *crstep,
 		init = old;
 		init.h.tt--;
 		if (old.h.fc) {
+			init.val &= ~_SEGMENT_INDEX;
 			for (i = 0; i < _CRST_ENTRIES; i++)
 				table->crstes[i].val = init.val | i * HPAGE_SIZE;
 		} else {
-- 
2.56.1

