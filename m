Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921568;
	b=oAFd/pviqWQ3IJse0Rl+BKZM9UvOZXM77MIs+9OhuZIMctMlHQlx3tcBKIyvqfO5ncEY
	 sAvY8VnOynU9Mz2+CgeYD5Xm5+xgPN6Lv5Z+HYnnNg9dBWgue/HdQG0SqVLMrtSZIyao2
	 Lv0bpvirH6bryBnlDWN38d/sLquRiYwvLIn3hrvJw00UvnyxQBHIzg26vYbqQLjATLfgv
	 EbbRTKAybawJfTZjg5inUDk7aHWhj/COeuydryjERhNCl75nGdQ/E/+hft91ioto/dgii
	 KJcvGD26A3wPYziPtVDqMxYjaEu3rEiT8sNevzgwAhZT2pAhkvSdL0gZysNLdCsurkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921568;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vjO/QcDWsbfw+cA1AURnPeq9v3WtE/J6fbh06AdoiEI=;
	b=c48ExVXiyTm+rcgZxVYeLoH1CKjBWcmUzmmRu0Ni8P0my3bMj5cH/8AHfwvKs6hd65TN
	 lv+c0pXqvoXo7FPbI+359MJ3pvK7Dhw0uRdM8VLaZExSHzoGNpSIyqaMeHE3I20rziQIE
	 ImxGHtEDl8Uyu+iRJ1+/3vkR4GshEhISTn+sB3+zSwiebm+jsetbIWDtSZhIN3VeK4Nj9
	 TOnMBBw8VP1jRAaM4kn3Kezokx6kZ7PFNC/mCbqbJyXgFp6m8adptDPIoln5P1wo3rh7E
	 I2ozJ3U7XvOJPv+gh90kNlS7UqI3V+rTCS/GnOgWvlwUYnb4amLCDWu7fHes7cp7wrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=f8vkKssj;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83720606A33E;
	Thu, 10 Dec 2026 16:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83720606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=f8vkKssj
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABnaVD3495272;
	Thu, 10 Dec 2026 16:52:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=vjO/QcDWsbfw+cA1A
	URnPeq9v3WtE/J6fbh06AdoiEI=; b=f8vkKssj7PEfm2KDnRRat8B9Zj8JmzBV5
	27PBZOhd1JtCEX03I9ZAdE1Auw8PSxks1GEs5ydAbTQc8lT/trDf0V/QQPj43yz0
	ukQKDlOdrNi9BTZ0ITftP3vt4ydTfNIgr/7IO5Y6MLkuMqAjpSjbOT+AWNA5YQcO
	klkkwhoj2pmalb6V1obwsc0pXO9ocJkwE8i6R2NxEh7kOZl6jzJBEanPB6kABzSE
	nhe4KSNWfS/uYsn6rtysKK16CcTuf7+xGLE/cYS7iwmjMKRo/9v0CFaXAkiWOSfM
	UW6QFVolH4VOXfBF7jsQvdV9VZSjgGGmkxtr4e86pw7NVHbag1vEQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qpsd7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:52:43 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAG494P656065;
	Thu, 10 Dec 2026 16:52:43 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84r1mj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:52:43 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGqeSo48169398
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:52:41 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D1D845803F;
	Thu, 10 Dec 2026 16:52:40 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C56CE58056;
	Thu, 10 Dec 2026 16:52:38 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:52:38 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v1 2/7] KVM: s390: Prevent removing memslots containing prefixes
Date: Thu, 10 Dec 2026 17:52:28 +0100
Message-ID: <20261210165233.277957-3-imbrenda@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: G_qbQxKi3hF4J2xebIirC80WKiFZuI5s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfXz0GbPw5TqVui
 64EDGVUrVfKJQ66tY1VYOHl9+59qWupW9qmZbsoSdnIIIo999XYkD24bVwnRy98KeHpLoTJiFrM
 iHB7JmzBjQTN5nxwnr5GpSynH3mlWtu+9ia5CKNJ9wFoxs/AstXFQquz6HZZJRXg6/lxIa0wbq9
 4LqeyiVkZDvs5xPO8YZ0385LQuothk+BeJ8VnRND5nYyJhaHi3NIRZOQt/8Bn8VzHmPsMQSbArW
 n5b3lDsM1QSYnadg6IaP0luL0YgjpiYCG8qJom7+fcQbcSxNaGmMxbZQKnzw6qpVZlB8VrGEPHJ
 isjyDZkuV4rMcikI7hh8VW2NRvnSnL7KNZTnbw/OQMrjs7fcOpAK6xKvyFI2sxlU8dJ1V0OOdIY
 4J9voUuy45HESYgdrD/SwZtVjP2hnV0Pg267o0rBlri+ftxEqg6G/jXAdwquh1dKrZheZQJ/aio
 FbGobV8k78HxGysGb1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX7m7lmKkFNd+2
 WStKZ/sr1Ao36ImHCaBtKR1ky0RyD6VQzvMY3F59r51BzPOolhu6GKV6H5cTbbs8/YvNukLZRQm
 11J8Yw7OOJsl7s0XQDMotlO4z0MwKXw=
X-Proofpoint-GUID: G_qbQxKi3hF4J2xebIirC80WKiFZuI5s
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1ad8db cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=lOSa6bBHoJtb7GPk_U0A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100065

If a memslot contains the prefix of a vCPU, it should not be removed,
as the vCPU won't be able to run anymore, and the VM will crash.

Since most guests will set the prefix only once during the lifetime of
a vCPU, this check is enough to catch most erroneous attempts at
removing memslots containing prefixes.

The check is not perfect, and races are still possible, but extremely
unlikely. A memslot containing a prefix can only be removed if either
the guest or userspace do questionable things; any guest crashes or
hangs in those cases are deserved.

Fixes: b0c632db637d ("KVM: s390: arch backend for the kvm kernel module")
Cc: stable@vger.kernel.org # arch/s390/kvm/kvm-s390.c before 7.3
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/kvm_mmu.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/arch/s390/kvm/gmap/kvm_mmu.c b/arch/s390/kvm/gmap/kvm_mmu.c
index cea38de7dcb1..0abddebdec39 100644
--- a/arch/s390/kvm/gmap/kvm_mmu.c
+++ b/arch/s390/kvm/gmap/kvm_mmu.c
@@ -46,6 +46,14 @@ int s390_kvm_mmu_get_dirty_log(struct kvm *kvm, struct kvm_dirty_log *log)
 	return r;
 }
 
+static inline bool is_gfn_still_in_memslot(const struct kvm_memory_slot *oldslot,
+					   struct kvm_memory_slot *newslot, gfn_t gfn)
+{
+	if (!is_gfn_in_memslot(oldslot, gfn))
+		return true;
+	return newslot ? is_gfn_in_memslot(newslot, gfn) : false;
+}
+
 int s390_kvm_mmu_prepare_memory_region(struct kvm *kvm,
 				       const struct kvm_memory_slot *old,
 				       struct kvm_memory_slot *new,
@@ -61,6 +69,23 @@ int s390_kvm_mmu_prepare_memory_region(struct kvm *kvm,
 	if (kvm_s390_pv_get_handle(kvm))
 		return -EINVAL;
 
+#if KVM_S390_MANAGES_S390_GUEST
+	if (change == KVM_MR_DELETE || change == KVM_MR_MOVE) {
+		struct kvm_vcpu *vcpu;
+		gfn_t prefix_gfn;
+		unsigned long i;
+
+		kvm_for_each_vcpu(i, vcpu, kvm) {
+			prefix_gfn = gpa_to_gfn(kvm_s390_get_prefix(vcpu));
+
+			if (!is_gfn_still_in_memslot(old, new, prefix_gfn))
+				return -EINVAL;
+			if (!is_gfn_still_in_memslot(old, new, prefix_gfn + 1))
+				return -EINVAL;
+		}
+	}
+#endif /* KVM_S390_MANAGES_S390_GUEST */
+
 	if (change != KVM_MR_DELETE && change != KVM_MR_FLAGS_ONLY) {
 		/*
 		 * A few sanity checks. The memory in userland is ok to be
-- 
2.56.1

