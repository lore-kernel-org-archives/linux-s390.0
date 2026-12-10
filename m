Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921568;
	b=gW2uVEAOpULkZ6iiMfAN37TVIi+lsdu/L49ydlwd8meBFoAANHOoyAYQkiU7ZobZl5Mw
	 Ywf4uXgzL4QuqcToIIkcaB+zNqrZuHcg5YwlM0lmKNOtij0W6PYPJNZD7pdcbPsLPP1FE
	 GHdKzgU/t12a9ZY9Y6gLB+5q7r8lWECj+ZkG6CXk35JjDvZxa18PaxdJbZC6vItxRh7K2
	 urgS9O6MaQ/CnUdXmLOQpWYYByV4HkAhP5aLK2gSV45oIvg54ccDEa8IoopfdhQe6iIVC
	 rneZqVLuZiPMSNhjQwv5uKDwnK5DAhXzyw+p/dlydsyNXWnM2R6K8VSyytqXPGnoALQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921568;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mMgLsORmM9EKXUmp3EdelrrBxW8nGHZVj6mNXwbuToI=;
	b=zc/WtbLGaklsdcNEKp7edIvphxTLuICdIkK0C2ffp9gCb/BdDVUwJr+4PdGyfjfmawUk
	 hdUzq4KC4oLPDEpzcRKT0Qwic8gLc7nW1MAfCr8iL9RszsLGsGf3cDzcKffyplERDlGAR
	 Y33z1q4lUpg2HrW9yI/79NWLNTfroeMpF3Uzz4tVA1uUb08hd0Tdg/ebvxkDnNFsoL6R7
	 ZhAX5j5mKNJ5ydsQFO+KD6RKtLD2TbKratffrUgr68czy7ayq7KRGuB8P2Ud+DoBGiPrG
	 7MBcxbhsJKD2mmEPbX48XvC3574VHdKqDUJd6NLidJfid5909DaSbT3GrPLaQ9d0GNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=O+h+sCHp;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4703A606A68D;
	Thu, 10 Dec 2026 16:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4703A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=O+h+sCHp
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAC6qW51845185;
	Thu, 10 Dec 2026 16:52:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=mMgLsORmM9EKXUmp3
	EdelrrBxW8nGHZVj6mNXwbuToI=; b=O+h+sCHpcIxB8OA6VJcikRROtb+5uPUlK
	y2mDT/pEpP4SPcJeKzY2hZ6e/NBPGMzELKZ2kyGxJrT0/nJ8x9mcy8Io2+rv0oJ7
	pmiJZaXcprZfC0JGyLAB25Uvw2HRLbOwCUiGAMY2dVJsxS9KE0uFfYzWwD+UFEj9
	8SMezCb/j+9pb1fnSlEdVqvbg+23d0UbXbmw3s8mgofNLjC5OhYGBJVo3SXkiKZk
	RnnnPqejqt3MaJML/ee+JSrda9lbi8D1FKEZzq5lyOjLKxdEMHuAzwgAxI2QCixy
	Vqhq1mOG0CfXf/stWMQ2XYAoLFYuqmCnr/2kMnoRoekZiGroNKcww==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r2brt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:52:46 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAF4jVV2876946;
	Thu, 10 Dec 2026 16:52:45 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxh8qf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:52:45 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGpo7l48038162
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:51:50 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 360C858063;
	Thu, 10 Dec 2026 16:52:43 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4143458060;
	Thu, 10 Dec 2026 16:52:41 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:52:41 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, david@kernel.org, frankja@linux.ibm.com,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: [PATCH v1 3/7] KVM: s390: Return proper error if kvm_s390_fixup_prefix() fails
Date: Thu, 10 Dec 2026 17:52:29 +0100
Message-ID: <20261210165233.277957-4-imbrenda@linux.ibm.com>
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
X-Proofpoint-GUID: Y243yCh9wPndCkmibEjNTA3UO6tHtLU0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfXxaQsDCzFIMq7
 GhXMAelVL08io1IrG5hoqKAOVlvp0b+U05z2H9xihR0Tw+PKolZGuqRcDfoc3r5X4WBWYgcZBG6
 690hQnpMnf46mGHjhsUprE5C6xPGB0KY1Jb5pxY6MwSjrYdmnqpjBnJwDLTDBbIhRshCLsSISw3
 hWNyuDHjUB01mRMzVzIXK1qSevHm7/seFodqEjqKWq1+cjP++TMWwSq2dvEZLmjX63WUFEXxm1R
 83NDjmgWv8V9WoCpgEYr60jf2sk09ZZQbvmC46ut5tvSNQJnhcnCVSu0dUJYQfezu9ar17NFbnK
 /XelH4YjG7bA6gdYb9BduN2gcYWWkPyh3Td+b0LPzEEaeZ3GqONFgN0IM/s6MvTpz0bV6QA6+n6
 vM1dkjO3FzrlrysOAEZQFJg87Il2ACTmSw0DajrG+j/gRzRucD7UJ5RQPesWlty1t5aLC2ig8JF
 HjU4KtpcHrjBhcQ4B1Q==
X-Proofpoint-ORIG-GUID: Y243yCh9wPndCkmibEjNTA3UO6tHtLU0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX3RCDxmvJAjWb
 oFNnYNPvyq1q1xH1uWpOdY3YERKnVpKvGyc7SjFWy1FREwwLuioScG4QA9DMquVxCzYNts6XODu
 gklRRCC4KuIvyS9vh7dhsZ9+lW55O2A=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1ad8de cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=Y-w8PQXEj7W5pIDz7D8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

If kvm_s390_fixup_prefix() fails with a PIC code (positive value), do
not leak it to userspace. Instead, return -EFAULT.

This will probably kill the guest, but it's the only reasonable thing
to do if the prefix cannot be mapped, since the CPU can't run anymore.

Such an error is only possible if userspace does unwise things with its
memory mappings and/or memslots.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/s390/s390.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index dcb4446301a2..a18a40631a8f 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4349,7 +4349,7 @@ static int kvm_s390_handle_requests(struct kvm_vcpu *vcpu)
 		rc = kvm_s390_fixup_prefix(vcpu);
 		if (rc) {
 			kvm_make_request(KVM_REQ_REFRESH_GUEST_PREFIX, vcpu);
-			return rc;
+			return rc > 0 ? -EFAULT : rc;
 		}
 		goto retry;
 	}
-- 
2.56.1

