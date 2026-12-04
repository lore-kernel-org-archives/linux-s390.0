Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375502;
	b=wLJHf9Zc7kfLPRKcXVzgjyEY38XcGIca+F1bod9wxAPmdUq669FnnFAWwYtcdHQFKVWW
	 e9v2VqeTnDhQpS5GToEog7heZa1nwKfQzzhi0VBnk2Th4QQAoYCce2lUSALKFh8fdOiAT
	 PLYpap+owqOB1p9iSMWH1aSfmYuv9GVeplnzyH3N8A+h5IlunqxHIl4B8TxBxPMFwGbEH
	 Hv/tnDRHD/WZxcS41abR2WmQrIohnR5WbUcC0/fMKDh0Fs+JZJy59IgfDA0/gTC0kzOov
	 Z/Zd0N9sOBsCQEBDuPzG9lQD+dON7IDckA9q3humvJneN/H5ck0kiVg1/mSf7hMP9pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cnwzYDTUjx5g7LS5dzDcOTn88nm0VEW4Imh3gehW24U=;
	b=qFWt5TKqtiFCqJ8mY1Kc9/8jeux1mugXBIjhQa5Fs3paWcKxkVQSiQJka55c+LnI1qfH
	 uYrW5ORLqAa/SBk3lqANnIsJqlDwDiSNNgwemZ6vK2SQWk3MWf+JJhrx77yRYP9ubUMRE
	 WSIdOvmo6kKlzWBW1BDkXT2d5lkFqd+RdEdX/nmVMsJfdFv9Aq2k1quqvqwHI7E6N1d1Z
	 vpS6AD7p7K2FQ15eC62pdQdfKjmnEKODfSFKc0jWaVNbyJFd6uVFbp4bZD/nbEHwCxr7D
	 KVEPCQqOUsxFjz+gZAGsqI38E28tJ9qIhxl/N461tFsWmGO/m+cOCsx7785z3rmdhrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OVVTkw4r;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358EB606A322;
	Fri,  4 Dec 2026 09:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 358EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OVVTkw4r
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45ZS65002567;
	Fri, 4 Dec 2026 09:11:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=cnwzYDTUjx5g7LS5d
	zDcOTn88nm0VEW4Imh3gehW24U=; b=OVVTkw4rB4CQFui1zY85zgya5oB1tFuFN
	WBZPEyqSrWZV2e/npcPYzxoMyanVvRZAhPr7hQ2khwVIx8Mn4XrdPV1w5JFoRQNE
	IQlKM97Z0IipMuNG1T5aM2eHvK1rpkQ55yvIpNW3AdEG0WxCoNsqaOsLGvXJgj3E
	Xz+eotg0CVXrTGrjLTMPX6IJWY0gCLt+4tAvWOh8WCju1m6Pbt/kzvkWBDfogXVk
	w6jDhYUE93irzBBqsGboRnS802Gw10K+M4u8NCmKZaKcRnkKGwl6JRI/vcCVqXGg
	AALIPPduPON2D+Od1LpJI+gGkXjYNLp/BVwSD+nKrN0lkvisyUevA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghrn8w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 09:11:39 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4698ce2746326;
	Fri, 4 Dec 2026 09:11:39 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa52jh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 09:11:39 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B49BbI227591394
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 09:11:37 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B5C695803F;
	Fri,  4 Dec 2026 09:11:37 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 549B358054;
	Fri,  4 Dec 2026 09:11:35 +0000 (GMT)
Received: from b35lp69.lnxne.boe (unknown [9.87.84.240])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 09:11:35 +0000 (GMT)
From: Christian Borntraeger <borntraeger@linux.ibm.com>
To: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>, Marc Zyngier <maz@kernel.org>
Subject: [PATCH 1/2] KVM: s390: Use a unique s390dbf name per VM
Date: Fri,  4 Dec 2026 10:11:30 +0100
Message-ID: <20261204091131.150681-2-borntraeger@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204091131.150681-1-borntraeger@linux.ibm.com>
References: <20261204091131.150681-1-borntraeger@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYyo7LEH c=1 sm=1 tr=0 ts=6b1283cb cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=MJ-S25dCAD53waUbxhwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNiBTYWx0ZWRfX1/hsMdCAhXWo
 vWgRl3h2/gZrcPY4VJyaCNPITdKZPJ4KNPRFLtzW7BXnk71ulHFXby9tZI0UJ+AU002i4Kia5L7
 +ES2aXMzh0F74c7CLvPvsJTnscHNRBY=
X-Proofpoint-ORIG-GUID: nuk53gTkGxsMaRREXhEvVu8QcGIoL_KS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNiBTYWx0ZWRfX+X+/VOz6WN8e
 YAdynKEUDyuRx2KwHi1lrYK/wvrQwdRhKnrDGabJLXT5PlaxFbwIHJdFGJ7t4BKH3Rh5LaqIyD+
 cyt/gVutaCmMk9+7xHj4V0cd0gtzg3K9b2kahZOi2Ul2Hc91Kxro3uSqDgs4VT+08TVFvcPNmew
 DlL9HKr6CUD+IG9+OawmwK9XRXRvAvFcj2qAu9aiNtU+ucpXwYEXg+ZyFM0o6IxxcAzMA2W3eIN
 sRxyPqKMdfmc4mvfB75MlKW0xZmEWUelEc6wcKdXXIvV8VgQVJn8oYZBPt0ksVMDBOwXFaenibD
 n+8UsU9E5BqLKyglDVM3UPiBlentASXP/6UXfnngdIXnvQ1C7o9d7OnOI7BJJqbEM0xxRTDKF5J
 NpWlmdK9t5teO6/ePM21PDbg1ZeswFRiE3rAY1K6c8xD1yH9M+MF1Bv/NApQ06M4Ya5qw7JGq/3
 Pp5lLqiZ29yfqTQUrsw==
X-Proofpoint-GUID: nuk53gTkGxsMaRREXhEvVu8QcGIoL_KS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040036

The per-VM s390dbf area is named "kvm-<pid>". When one process creates
more than one VM, the second debug_register() will fail with

  debugfs: 'kvm-<pid>' already exists in 's390dbf'

The VM is still created, but no debugging can be done.

Append a sequence number that goes up by one for each VM created, so
every VM gets its own directory: "kvm-<pid>-<n>".

Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 arch/s390/kvm/s390/s390.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index ee8e61a828bb8..60521c58cfdc8 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -3239,7 +3239,8 @@ void kvm_arch_free_vm(struct kvm *kvm)
 int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 {
 	gfp_t alloc_flags = GFP_KERNEL_ACCOUNT | __GFP_ZERO;
-	char debug_name[16];
+	static atomic_t vm_seq = ATOMIC_INIT(0);
+	char debug_name[32];
 	int i, rc;
 
 	mutex_init(&kvm->arch.pv.import_lock);
@@ -3265,7 +3266,8 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 	if (!kvm->arch.sca)
 		goto out_err;
 
-	snprintf(debug_name, sizeof(debug_name), "kvm-%u", current->pid);
+	snprintf(debug_name, sizeof(debug_name), "kvm-%u-%u", current->pid,
+		 atomic_inc_return(&vm_seq));
 
 	kvm->arch.dbf = debug_register(debug_name, 32, 1, 7 * sizeof(long));
 	if (!kvm->arch.dbf)
-- 
2.53.0

