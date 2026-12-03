Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314536;
	b=ep+aD/fjNWfR4hbGxXliK9dS57oX5GuGRyzkHs9I3TrQdoT7yjI2g5eV4aL6LoEGvChA
	 fQtSNy/joZjbri0ongBQy8A1N4SeV5d6hiOXTWycXERs2jTmLjnYGejSj1szOZBFQD2gm
	 SPvm20/adFxkEbTMlqM9eOOORgkkIJKSfY+F5IhCHTS0stedQyoxLvtxJ1DQBldP5Bj4P
	 nC/HGKIA5sGtqwX9YyKzhc5L7erVhR8b7Khurfpaji4I/9qTZ5tCGf6xb2HLxqvwbcw8r
	 hYUTY/BiUD2BHNbg1jkHudi0ditfPOTM+856R7/6Ot09Ul8o6AcWwTwhEX55ITOOvpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314536;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CCwGMfQ5Unj/aIkR9Zx2KOdnl+lyR7X9kj7PhVDp95E=;
	b=0AsyW96W7eYkKSTIYXtNxzLyVm0/0cFjf+rbpO2JQBPvZEjH+Q75R6YEFcHDHqggDkG5
	 XBLk8eAIF26Pmft0vM7eZmD6vUhNd5TKMYve4GCirICXqfhYCxFl1KTTKC/tsXBXx9nzM
	 SwnUZpuCywyvgClJdPV4y4fybN17UKiHjQnJ3l4XsJZmaJtEvbY51ifg1jxyaNw82r189
	 VXwlMgjO3BxxdDVKE97SQCPz1ij3SmEGfzFU+PtFUpa3W3M2sghkg4c11LGJ3SEFwv6yM
	 5ArMvzfhPYs/ebrkIwDRsK2wq/4egu9RE9bRDNey9vXi9gjzA3q2yMYvCz/ATEA/yOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tDrqueyd;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740EC606A332;
	Thu,  3 Dec 2026 16:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 740EC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tDrqueyd
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3G4kGs2575129;
	Thu, 3 Dec 2026 16:15:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=CCwGMfQ5Unj/aIkR9
	Zx2KOdnl+lyR7X9kj7PhVDp95E=; b=tDrqueydd5I6T+q6PtyULlUuHiKz4e4IF
	pgNPIXEPTXa6EkCJd45Bb0YGOAEvmAPZIIr+KSApCVxHLR5rERKafKDgagLxsJ/5
	Dto1glq2kv0qHVfiSbrMmq+Nb6RUwOhh7foGsITI+tV82HmGSlRlWXMFYrdOSorX
	rPOtAz2OgM46NMVSCjqE7hEsw5MhSYoLFee6OumtaPYK5OvlvPbzvRbeA/Wxo9ly
	oWbD8AMfoPk30ytQuhE23RodTBuTAyN9OATaaHm2kpQEagZfzzV4Azwqp1ze+MOq
	CDlGneOtGeLxSgMdzTLh6g8yZhGuakuSBE3/FNnwfXBp9Am6a5GNQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchyvjg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:32 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fp7C0771790;
	Thu, 3 Dec 2026 16:15:31 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h98xu9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:31 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3GFRVX47186370
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 16:15:27 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B4D482004D;
	Thu,  3 Dec 2026 16:15:27 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 93CA72004B;
	Thu,  3 Dec 2026 16:15:27 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 16:15:27 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v3 02/12] KVM: s390: Fix potential leak in kvm_s390_get_io_int()
Date: Thu,  3 Dec 2026 17:15:17 +0100
Message-ID: <20261203161527.188235-3-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX2Oa5fSev1FWu
 fztBhbMCpv02tJgLT5n38n0giKUFWUUN7bIUgR8XxqcUVeWmBaVyOfOtil1BnhnZbqzsefDqJby
 SFK0jUj/nG4/JXzpUpQ5yN3js8YjH9aKfzvXZ3bVjik+VBi8/vtKm8aYKnd4UK4wifqrsAT7mAG
 QNZSovFRKkv6WGV3NlSojd3SIjqG/cfl3cTkWxjqT3YFbQdkOHhh0h3Myi+BIHFhro3RKsulEgE
 QasA8APAk65wlzZBkbbLAl4qMQCP8G4dyy5LpiTub/hK+f6mu1BLyqoZvqffdwiEW89ZYnHjN5q
 hK/qaKictRH7O5knkvUCsqSRzgzxFsK/vqMpOi3tEkYv1lvptXOLr/k5xNMPk+ipjTEWL14kL+q
 FcIq0z5gax7xgCZT+PH7oSEMYdypyEx/p7zm3wyZdI/CC1rrFTqOonmsVPTWopjwlSgoSgw4ogq
 ropPUzngW14K24tpZTA==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b1195a4 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=qVwGWHX9UI8Ynp3XYQ8A:9
X-Proofpoint-ORIG-GUID: CfT9B-13itdi6uTrf4yge0hrpGBzdVzq
X-Proofpoint-GUID: CfT9B-13itdi6uTrf4yge0hrpGBzdVzq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX6RMt4TqP8oq5
 RX5lfKBvA7grU0SBp5txkifPFDtBsZWK0+p1b6HL2lCjImEgt/eK+GOGnfYrSlhueDW0dmG+KOY
 MoQaaPi6bF+AZN40kexd/b6V2NiGYsE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030064

In case all of the following apply at the same time:

* a higher priority GISA interrupt is pending
* a lower priority classic interrupt is also pending
* the pending interrupt queue is full

then kvm_s390_reinject_io_int() will fail, the classic interrupt is
dropped and its memory is leaked.

Fix by checking whether the reinjection of the interrupt succeeded, and
in case of failure, inject the lower priority interrupt and keep the
higher priority GISA interrupt pending.
While this is technically a violation of the architecture, it's a
smaller violation than dropping an interrupt completely.

This is not expected to happen during normal guest operation, due to
the large maximum size of the pending interrupt queue.

Fixes: 4b35f65e67ee ("KVM: s390: make kvm_s390_get_io_int() aware of GISA")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/s390/interrupt.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/arch/s390/kvm/s390/interrupt.c b/arch/s390/kvm/s390/interrupt.c
index 31a6074feffc..8612d2e96205 100644
--- a/arch/s390/kvm/s390/interrupt.c
+++ b/arch/s390/kvm/s390/interrupt.c
@@ -1775,8 +1775,21 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
 	if (tmp_inti) {
 		tmp_inti->type = KVM_S390_INT_IO(1, 0, 0, 0);
 		tmp_inti->io.io_int_word = isc_to_int_word(isc);
-		if (inti)
-			kvm_s390_reinject_io_int(kvm, inti);
+		if (inti && kvm_s390_reinject_io_int(kvm, inti)) {
+			/*
+			 * The maximum number of pending interrupts is so
+			 * high that this is impossible in practice during
+			 * normal guest operation.
+			 * If this happens anyway, deliver the lower
+			 * priority interrupt, instead of discarding it. It
+			 * is still technically a violation of the
+			 * architecture, but it's not as bad as dropping an
+			 * interrupt entirely.
+			 */
+			kfree(tmp_inti);
+			gisa_set_ipm_gisc(gi->origin, isc);
+			goto out;
+		}
 		inti = tmp_inti;
 	} else
 		gisa_set_ipm_gisc(gi->origin, isc);
-- 
2.56.1

