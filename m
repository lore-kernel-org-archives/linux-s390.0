Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998769;
	b=4Y1M/S7hI4draOrJxkpR7kxuqfFMt9zEEq4HVRAU/v4WeOytlF6EKe4DIEOw5fEQdYOZ
	 EOBZFgVGv5NaGiRvRQlKBmWDyBXprL7544toeqfrdKaLCkYdrqVFI5xvDRPOkPc6MX88t
	 j6ahoPZdTA31OK5KvNlnZj8WZZ3L1EqGcyhmBi4u5ZLYGaChdIETUP4QeQpGNB7PezAAT
	 d+w5g9LDb4kmzM1Mg45NowfPg6vQjj2aipnP7L4VPu6aPSICDx4bj2X3Bag1eLGXAXi7W
	 hmJ0X7cdOyxF3qeoCJSW5s2ukX8MzVH1i7DFsz11BcOWPG0QQf7yeXjWME298En2ZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4M2sXjqSlFr+IeS5wWFiLHL/TsD+Cjmd8dZka6O77Kw=;
	b=iTBqzaEIKIeTXz2ZLE4/6Iz4ebBGW9c3V3KTLGOgJtg1jOJJe1qUp2wNGL21vwwzDI2w
	 PS44vbSs/tpSerkf5rwVS3YU1oL8i3OtKFdJlO+6UpayeEPhvR1FwPqueZaOlgIjP9JaB
	 2F7vMOepir4HXVOYoTSWP69ROSZMudHjMCUXl1RhwU0LOhc/A+YhKz2f3/OVzfaaTjgjo
	 Qq3k45ubCknA8wrmLx/pG8rxqCu0G9evvcaV/8tw5Roj6YjJKOhvB57hg/SJ3GX/T8LUJ
	 y1yXUeYkmkLuCsIurPtcJO8TClbr8eI1fZ6TQba3qj5wcjMSgu5lUPY0F4jucqOj9Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iPCu3gBJ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1A6606A32D;
	Fri, 11 Dec 2026 14:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1A6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iPCu3gBJ
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90BX01076154;
	Fri, 11 Dec 2026 14:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=4M2sXjqSlFr+IeS5w
	WFiLHL/TsD+Cjmd8dZka6O77Kw=; b=iPCu3gBJFyoQrGg+Ff7DBB8+7Rblzz5qq
	4OavMSiAEmUqbAlQHvKbB0Yp3wV/WCOP+sYbE11t4+fIbNl8WesKAE4DoTRIp3X+
	yBm74lUbPb+f2HWfoP3jRMqtkk6CC+oUay0uirUBqoS1mEU9XS5C+KTHos+ds1Z/
	KpW9dTmZnmiY3U1I68QfRPr2rErAYOLW/M6azHP4fxYR6vw/KtgOyw5eMltrEMOL
	k5z6wjFofGm1g++JO2NbHs4yGYYofspgGdqKhvoRILwKtz2DW+YrWwWHSn8hH1gA
	iwJuv91UlLLXE+BPBVLb/0mAdgJO/ml4nFHu6Hncgj3wFe0s8Ca6Q==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43qh1y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:19:24 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBDxLLi147300;
	Fri, 11 Dec 2026 14:19:23 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxnmsd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:19:23 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBEJMjm28049980
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 14:19:23 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ACEA85805F;
	Fri, 11 Dec 2026 14:19:22 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 545B75805A;
	Fri, 11 Dec 2026 14:19:20 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 14:19:20 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v2 3/6] KVM: s390: Properly unmap prefixes when moving or deleting memslots
Date: Fri, 11 Dec 2026 15:19:08 +0100
Message-ID: <20261211141911.286908-4-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211141911.286908-1-imbrenda@linux.ibm.com>
References: <20261211141911.286908-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXzeUUc98X6+L9
 dxUz6Ro+XfLtXBpDBy2DkFBGeDGEozX4PzL889uDsGst/qnpFrnwYstcQ+zqgTnd+VH/suHSgBH
 NQ20G6mLVw+FEYk46YC6+C+2d9gpOwovr5tqkCEahVV5QNvOzZSIcd9c5Uti/FeNAx59twsjBLz
 doDMmLVnIgXqHVfxba2B/xJoh820pXt5BTk6N+OmUlkQoIiRtDKhF9kVZh5vqwd0LzVWL/TgLUA
 MUKr+UJk1jtJItTyn40zlkff1kalw0EaSLBiCe8f11xbktwpaalGvPYXDNH0qctFXpBcPY/NvwL
 4a7kDd04vGk7QQv/MHR3mAlGlM+dV5cIeSBjPJEa2Tyoi7jtSLSdeMlKswoDfKytmiGCv7nEL5P
 4Ms7nSe235K8OoC8aUgQ07+oj8L020SuIlJneXnq4ArUPlLx4aKM7MIr4hL7CDEFuyVDWk8dKGX
 Du4IHbAS3qDozSFMkoQ==
X-Proofpoint-GUID: k9XBU93W2gqFLuh6cOrIfL7KCkcM9t67
X-Proofpoint-ORIG-GUID: k9XBU93W2gqFLuh6cOrIfL7KCkcM9t67
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1c066c cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=SVUiTFEv5BDafWjqclcA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX61ICOHOCa4KR
 /pRi3+cJI3vDa0/w3mXffLh9YTQUyjDGn/kYES8MBz2JW8fBT72LVudjOfCo/mIALD3OrmtE2i3
 0U9Mdp3rym827mhH33KHbo9V0CzsM28=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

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
index cea38de7dcb1..16eea211b05f 100644
--- a/arch/s390/kvm/gmap/kvm_mmu.c
+++ b/arch/s390/kvm/gmap/kvm_mmu.c
@@ -106,6 +106,8 @@ int s390_kvm_mmu_prepare_memory_region(struct kvm *kvm,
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

