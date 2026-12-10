Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921571;
	b=UWdfY8k64Gc1vT4Twe9nVx5Mjwxz7JkonDrWNX+/Xn+fvLOWSRa7n/+39HHxtmy4yGtf
	 5HlPTpriWzMwQjrW5ypzAM5ANiCIhL/Fesn5o5FGYJaByZN8Pe3f3UXZao+ogj0bqjxOT
	 lt2yyM1V/xyudw8ou5SK//HuKmI1tVGVubi92cmN0QltKbU1wHRfFIMEz0Dt4Q4BLmUmg
	 q2LI1S56yQOsmwpsXGDPlHxbq29ZIADO+G2qkFy6JETq5lKUXwyB0aZS+4aPuCoYhzz2I
	 jWuT8QLPc/VeTk/wt+x/eQnB0QfSESq+BUPxIGzxxileXB4+0xtKXAAuWMJa97MAnOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P8yDHfKD6A1aitAek/DTYS+Qa1jZh0n5TEZVUokNHPA=;
	b=M1QzdwbOFb2v6wGzr8ZPV05R2d5O0CINfhwG6VrMgpkP/tw1wYsn2KEOk6YZI+dpmas8
	 1fc0J4OmGIXzmLyPIb1CUKa7FRD25DukLlP/ldfU5he0Sku+s1PYL/apGg/3NHvL1iuhJ
	 CFRVjTxBS+sxpVsfZli5oSY/Htv5KLPnEiOzDoy3JDInMQOWZZrPLjDrkK0bbGuFNoeTr
	 xyFwCl4xrArlQ+XfGDymYsPYWFsIG1mWno6BP4pa/b2wMSWVepcH0uShkhd4dwzjXegqp
	 4kjlStNa1N+BEIAgUlkSy2wYe84BNpS/7H6MWEnMZvImgEFhPO+kn+l3bbb/s7noLgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lEUyklKR;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A5E606A685;
	Thu, 10 Dec 2026 16:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A5E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lEUyklKR
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAE2uW02219604;
	Thu, 10 Dec 2026 16:52:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=P8yDHfKD6A1aitAek
	/DTYS+Qa1jZh0n5TEZVUokNHPA=; b=lEUyklKRD6l1xeb/4QTBoF00vtR7PZRBi
	hpUy2Y63AOhYAoz15ShEDF+9NF2ElLgS23JBVhCYbu51EncStqigbJigBtwTcsku
	1eb5+rbroQR8axo+ONzlypZTYRzZf+oKjja3eslqA7taCxNawRrV6DOhpwduN3p7
	gT+0YOlZz6jfb2Ekiw0TwlLO79nY/QqJXLRfUUFlkqYn42Xz4sGznqd7X3JiYo/z
	p4ZQm02uVRr6PrO9fY9vt690nQf2MjIDN+YKyBdJRRj98T1+5MYePar4pNggfvWv
	LgpNzivwIjy1xBY0lkmkRoM+2vaJHmhQREb6A+iodFaWM7H2xbxIg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7y6ch-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:52:47 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGWtax1052784;
	Thu, 10 Dec 2026 16:52:47 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6ep9f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:52:47 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGqjlk19989228
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:52:45 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 73D105803F;
	Thu, 10 Dec 2026 16:52:45 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7EE5058060;
	Thu, 10 Dec 2026 16:52:43 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:52:43 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v1 4/7] KVM: s390: Properly unmap prefixes when moving or deleting memslots
Date: Thu, 10 Dec 2026 17:52:30 +0100
Message-ID: <20261210165233.277957-5-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX8AtVEpKFTiIi
 ajB/GD8Ov2JFuag98+LkEeiVCHZxcJ+CP59KXCdosVsXZMwn804yXr8Jrsrpsn6A+z7auMYRrjP
 A7cWoD0MoBnJSOpQJ06sh9pezs9hgqFYT4zrJ6U5j+O86J4H5oKcSTzqPmQFiNy7kCAv4ewVZOU
 pJc9yMbdV7PIbsOikaLR9eHG0hg722P4QUnMoaL/GJlT2iv+E5MsHc+SEAaYZzTNYcrQfpI4Oj8
 FcnG5V7ATwqgcVfkBfplYaCMzS2dwn69aJFGHF9N+RiI0WFLmoSyeCU/76/5YjQW6EZrHwe070p
 9cNfdaHY+5TUu6SNenpdzr0IlAZExgqlOgVMreVkQcVYzINmVX0omdheGCwaPru0AB2D/TV1TTA
 JB1nGL2aN8RWEl0CopSuUQwL5Rw9l++qoA+jcbrg7A8DBDb80N3vbP9wq7jMdNRwCeuoB46+Ss+
 vVRKG3u00ARiBu58WhA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX+AZ/SiqnWGR5
 kvWzVR87yYhXrunbu43ib1SqBFWmJoLS9L+CEHZREU8JjGrvvFQdxK2ZBoOhT7mJGtD4FubrT6E
 aULxfvkW+5VLM/SSlik+XkYW5dLpN5E=
X-Proofpoint-GUID: 5sE-pnMwLha947EjOyMiioORQCYBPgQv
X-Proofpoint-ORIG-GUID: 5sE-pnMwLha947EjOyMiioORQCYBPgQv
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1ad8df cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=SVUiTFEv5BDafWjqclcA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

When deleting or moving a memslot, stop all vCPUs whose prefixes are in
the memslot being removed and force a prefix refresh. The refresh will
only happen after the new memslot is in place (for move), due to
kvm->mmu_lock being held in write mode.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org # arch/s390/kvm/kvm-s390.c before 7.3
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/kvm_mmu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/s390/kvm/gmap/kvm_mmu.c b/arch/s390/kvm/gmap/kvm_mmu.c
index 0abddebdec39..c54c492b2c15 100644
--- a/arch/s390/kvm/gmap/kvm_mmu.c
+++ b/arch/s390/kvm/gmap/kvm_mmu.c
@@ -131,6 +131,8 @@ int s390_kvm_mmu_prepare_memory_region(struct kvm *kvm,
 	scoped_guard(write_lock, &kvm->mmu_lock) {
 		kvm_s390_update_cmma_dirty(kvm, old);
 		if (change == KVM_MR_DELETE || change == KVM_MR_MOVE) {
+			gmap_unmap_prefix(kvm->arch.gmap, old->base_gfn,
+					  old->base_gfn + old->npages);
 			rc = dat_delete_slot(kvm->arch.gmap->asce, old->base_gfn, old->npages);
 			/*
 			 * The parent entries were removed without vsie unshadow
-- 
2.56.1

