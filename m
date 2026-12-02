Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214334;
	b=01sn9EHYBdg+ya1cxaxbpx255ZcqBs+a/yVrmXxMvA0TXr8wukVQBc/GMOMkmXuJNnRT
	 luD9jnbnmf8vph5XG9HBKNi3Fcqk8OeekH7I8Yn2r2iux4PNcRIdUgcvf19AVt1Vugl4X
	 itbzgH2UM/uA+aHZBHcTwfNEAO2ktA2rJjgz/zEm6dsY1LZ97jfLqJZztG1Zp4sCmayf6
	 v+bPmI3SUbbMxGgUFHaVsonH6iuLzmi0vEVB+dB3QBbMLPiOFpZb9cwGBNL/At3Yq9kfC
	 R1xALH0AUu67zTM+dip5ZeKWGy6pNOY7DcOT4CsxPaG8BsP3l0jQc0LQ14joEb2gCqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zyeiUEwA1bFs6rRywAaHsnKGrBFkT9Rxogz08gkrh5A=;
	b=sSWC/tcvyaWgcDeIiRueIESrROsw0T4Gk3B770z26Xn4R9cP9icUovpQDs50z6YQb5ii
	 fLavVouhSAuYEPi+KzKd7X0BDuREEPQUULplS6uIVon+kwzzet6219JvRxX+AepsWQXQX
	 ZjpbWq1a7glCJoasakXUTSIfRgzZnvZ7Vemb8vxFWbECU61Agg2Xj7q+ekdAOcaf/Gu/Z
	 sAOb7DBZZDw2mVDsNHEtF33ygQSj1HcCCBwyTcVZMRVRvMC/1nlBr06GJ8wkxvBwZkeHi
	 9zCyG01mu0UheNSCML3X/Aje8UdNJ6I7+r3Mni0gB4fcnBeF2Q5LQJs0Nx4T+Oy5egg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PvKvY9es;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F589606A333;
	Wed,  2 Dec 2026 12:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F589606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PvKvY9es
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AM61S233328;
	Wed, 2 Dec 2026 12:25:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=zyeiUEwA1bFs6rRyw
	AaHsnKGrBFkT9Rxogz08gkrh5A=; b=PvKvY9esKxKFjHuXGVSbfTtVQFqmGLf2/
	l0sngW/fN1etLhzpXoG17RZVtxMSkeHCIkcDiuMTFftmji6jSvqC1waqi7Nl8C4r
	IFRkvwUZTZrim5gSeQdbHfCKzcoaMpBtRkHr2eiTyx88AlRhihkwmqAStN+AL20q
	ZtIjduSb+YxCyb8SiKz1FIQsB4dcAO2TZF6PQO4O+8u9uOdLM3bIcklAuM3Fh/T/
	gy7K8YNDTVa8VnhZuK+D5JmtoALXmJ3Er0avvf9yBjtkzguSWWGnnFhNFh9ges0N
	OwsLNpIDE/JS819ozW90CjQqmJnkfo9Umqo/XszfO4lu9XvKIG5HA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pku9gpd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:25:20 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Be1uN4173534;
	Wed, 2 Dec 2026 12:25:19 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5fw664-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:25:19 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2CPIF15898958
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 12:25:18 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1194A5804E;
	Wed,  2 Dec 2026 12:25:18 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 11BC95803F;
	Wed,  2 Dec 2026 12:25:16 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com.com (unknown [9.111.87.152])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 12:25:15 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com,
        Gautam Gala <ggala@linux.ibm.com>
Subject: [GIT PULL 1/4] KVM: s390: reserve mmu cache before stopping migration mode
Date: Wed,  2 Dec 2026 13:14:07 +0100
Message-ID: <20261202122437.289764-2-frankja@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202122437.289764-1-frankja@linux.ibm.com>
References: <20261202122437.289764-1-frankja@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b100e30 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=AlrIGapwclO0HmhTc2IA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX6yI5s1HOxcRi
 HrwmSJ9wc7baPfBS4Q/vSt652n0O6huFmy0BplLf8uI0WfjenuPf3H94QC6FCDHW+m8F8G+kFXQ
 w2q8UqCuaJcCDSHngCDI/X8990uepoGlNOVAUu8FamgVzgM/+ug9o+wiDeqJsObBLDAUbYCf4X6
 PZeHROdt4ogmwRgvl/SNpHBTgB9CeL8dFHG5B6jPIizN1qBxLvrgaSeY42gLqB+wwR/3VtbbINE
 Vk8eB990XIBG/4mG+TX0ZdYm65EkbopPyONjHETODICNxQ+JzD11k2X2u+ECpf3gG/OL8sEYEd+
 EIfxoV5QC+VWUbbimrLIeemzmFk2NPfGCEhDrFVphWqgz4r7lKHKtzOdGDSYzvmtgz6hAP80DOc
 XPDlIwZd59hdgcdgT253uiLuhePqB8U3UwGrOTGQQ2HT33AwRumtZx3v+Kf1zcJ7ClJRYQsFTDY
 G4dzyiVD+p9673ucXTQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfXzUGwlTL6m0kL
 o820pfk078EX4biAVhK82kQIJmw3XIsZk8AvZuIJ63xLOhecSONzbwbKR998hzQGIXwp8V81Qn3
 xmqWF4wPkQGjwPS4J1Am8PvxlOt/awk=
X-Proofpoint-ORIG-GUID: CYb22nQcHeEj-06R8wpn8vm_HPitSc7z
X-Proofpoint-GUID: CYb22nQcHeEj-06R8wpn8vm_HPitSc7z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020048

From: Gautam Gala <ggala@linux.ibm.com>

Creating or moving a memslot without KVM_MEM_LOG_DIRTY_PAGES stops
migration mode in s390_kvm_mmu_prepare_memory_region(). If the mmu
cache reservation fails afterwards, the ioctl returns -ENOMEM with
the memslots unchanged, but migration mode stays stopped: the CMMA
state cleared by kvm_s390_vm_stop_migration() cannot be restored,
so an in-flight migration aborts over an unrelated allocation
failure.

Reserve the mmu cache before tearing down migration mode so the
error path leaves both memslots and migration state untouched.

Fixes: 19192a404327 ("KVM: s390: Move all code into s390_kvm_mmu_prepare_memory_region()")
Reported-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Gautam Gala <ggala@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Reviewed-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 arch/s390/kvm/gmap/kvm_mmu.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/arch/s390/kvm/gmap/kvm_mmu.c b/arch/s390/kvm/gmap/kvm_mmu.c
index 4e2da60b9859..b9b56390ae6d 100644
--- a/arch/s390/kvm/gmap/kvm_mmu.c
+++ b/arch/s390/kvm/gmap/kvm_mmu.c
@@ -78,6 +78,14 @@ int s390_kvm_mmu_prepare_memory_region(struct kvm *kvm,
 			return -EINVAL;
 		if (!asce_contains_gfn(kvm->arch.gmap->asce, new->base_gfn + new->npages - 1))
 			return -EINVAL;
+
+		/*
+		 * Must be allocated before migration mode is stopped below:
+		 * kvm_s390_vm_stop_migration() is not rolled back on failure.
+		 */
+		mc = kvm_s390_new_mmu_cache();
+		if (!mc)
+			return -ENOMEM;
 	}
 
 	if (kvm_s390_is_migration_mode(kvm)) {
@@ -97,12 +105,7 @@ int s390_kvm_mmu_prepare_memory_region(struct kvm *kvm,
 
 	if (change == KVM_MR_FLAGS_ONLY)
 		return 0;
-	if (change != KVM_MR_DELETE) {
-		/* Enough capacity to add a new memslot */
-		mc = kvm_s390_new_mmu_cache();
-		if (!mc)
-			return -ENOMEM;
-	}
+
 	scoped_guard(write_lock, &kvm->mmu_lock) {
 		kvm_s390_update_cmma_dirty(kvm, old);
 		if (change == KVM_MR_DELETE || change == KVM_MR_MOVE)
-- 
2.56.1

