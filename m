Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726158;
	b=p2k8JX3MMGnSe7JbKn1ZXON2J4nnzmLiyIlm6PZOYqzqpxiuQ//5bzbgTctnL/LjhrCw
	 rprSCqEggu9RVm/3vrPanNuu3pmWJnLzpQw+aJtAZNhEisA/biW51cBDH54IY8R7JDSld
	 6/riSSvYnvb+lwgDMyckk0AMF2/lV4QEqwePm3YQEh3YCp68doiHuOQyE9ljc3UK41UFr
	 s842K4adG8lXpy9ObNp000DVOnIX8OPzjP05ZvA2aihkqNerwX8OB4C8JKABW/z2J481C
	 B8xCAnsEv02fZTdh8ZjGycNICNo0BYpVbke55gGmkmiM74gV/3dBIucLsTE45D2//sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MuTffbev3Dqd5B781+9TMUSEelgSr5mj8mMtR3w35Gg=;
	b=nbRFMd9/ZvZJHqi7NWgmaczc+iw1QAqpbgglpvJ19TwpGV3Uh4C/kMOJ2ViX8KolYVxE
	 4e5vQnowQph1p0VUtNxTzT9JZH5HlLTMGeiIvdbRVSlzZvFfj6jP+Od97nI0bP7e0mkhJ
	 +DaYKwv6BMyKa6JP0cNjen/w4LVdVhKnmMuPhMv/CqeKLHZYNbNOz5pOcAKYxwATLtX64
	 eG4rBnLqA042c/DCdBMYUvN32WXKAArqShRzkzrywQl8hE71HZpNjCaDjLGqyISNHu3lA
	 P555Sq8CSC3xIGIgReVlRvPIQvXbjS+RGGJdbAjK6BJZsmbtlCTIlF+yF+JhMor1WCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pWnAV++a;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4788606A338;
	Tue,  8 Dec 2026 10:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4788606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pWnAV++a
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B805gig3556360;
	Tue, 8 Dec 2026 10:35:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=MuTffbev3Dqd5B781
	+9TMUSEelgSr5mj8mMtR3w35Gg=; b=pWnAV++apd/8pqgvbTAO8tX/yc+rxcOvY
	LJf8E+3Am5ZCQS1/S5fqBGX3e1tC88QMWQcpxHMf6JRNiVNnqHKhBCzFPG9aVhcR
	Y7oAWfa0opdJckwucn3w0uT3t3hQC1jz7nP4MxuMve0BZ1K1lEk/sUAckfHYbr6w
	aMlh1HPWUjboa8MOhTcRMgVWA2wy/C3AW8gioVotBgwrFoNezoUt13YFBt9uVQty
	jlxY0o6yfmvDNutAEaNhodqGKZ+HcNRathYIpboxp2PCmTp+3E086C0ErZ0XnKIX
	ghHZZsVIysGTxKaJ0rXmq6KgbwSAqJtN3jZUp9GSnug6ItJXDLDzQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qabuu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:35:56 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88f3Nn3029639;
	Tue, 8 Dec 2026 10:35:56 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxsr29-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:35:55 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8AZsSn29557414
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 10:35:54 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 206CE58063;
	Tue,  8 Dec 2026 10:35:54 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4397F5806D;
	Tue,  8 Dec 2026 10:35:53 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.155.85])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 10:35:53 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v2 2/7] s390/vfio-ap: Re-filter the shadow APCB when a guest is attached
Date: Tue,  8 Dec 2026 05:35:45 -0500
Message-ID: <20261208103550.408508-3-jjherne@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208103550.408508-1-jjherne@linux.ibm.com>
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: b7XUW2X37Y_-eoap6oDif7KQiho_xmd1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXzkvePyl8nPCg
 MhRSkhVXlW9lhHEqVsjQzUG/8mgVwnNMdseJbd1b6V4/G+7kwU+CtlvO1T0Nws1faCPMyNUURFL
 O1D+a2p7JdicenG3XRjy+ezoNmUiF+92xUhzGQPNpKLJ7sfX26y+XILELXjGWAJ8O3jm3pMMVUV
 LJG6cYDUlIHg2VI+QrdKWo3rAIk9aqzxPkBzZR6yvmXNHl7wqXgKeL+FpiY2w86sUqd5evxrq+I
 xUwlv1n4CqCcpcY4eE0Jdynm3ToAcgcMMPN/4d+OmO1K4CcYvG5xvzZ3a1rMPsWZK6Ue2qM+zvR
 kdz8z6sbUFYhH0AsWeJn9KWKtxexGwaPHufTBhpZGi3s5S4CjNVCGvMny2RZYm2N+Zt3xAjAPz+
 71sNW7TJc279UCV8sBuLOhHTEbQ8PF5ZFHvRm/hRRez6B4bIlMmXmPj9xoYgV5I4JDrxbCjjzSW
 kf1qrRVvYfH80UkfrHg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX7m7w3oPbGDP9
 l5J60pp652f8nNkkxdsz3Z88c2vJrYsJm1H8ukqbWIqRuCQ2FP8V3yE6/dhrIUmCgQOe8ivXJc+
 7Qig0hIftylI0gB1jaJOGV69KTTj8Is=
X-Proofpoint-GUID: b7XUW2X37Y_-eoap6oDif7KQiho_xmd1
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b17dd8c cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=_zktLtGPTbP3E2KA:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=Pr9vHktN8GzIIk728AUA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080034

vfio_ap_mdev_set_kvm() pushes matrix_mdev->shadow_apcb to the guest
without recomputing it. The shadow APCB is only updated by
vfio_ap_mdev_filter_matrix(), which runs when the configuration
changes, not when a guest is attached. A queue whose reset was not
confirmed during the previous guest's teardown (reset_status is not
AP_RESPONSE_NORMAL) can therefore remain in shadow_apcb and be handed,
unreset, to the next guest that opens the mdev, breaking guest-to-guest
isolation.

Re-run vfio_ap_mdev_filter_matrix() before updating the guest's APCB so
a queue that is not passable is never made available to the new guest.

Fixes: a681226c675c ("s390/vfio-ap: handle hardware checkstop state on queue reset operation")
Cc: stable@vger.kernel.org
Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
---
 drivers/s390/crypto/vfio_ap_ops.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index 10430b9446db..dfb3928d4dc2 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -1832,6 +1832,7 @@ static const struct attribute_group *vfio_ap_mdev_attr_groups[] = {
 static int vfio_ap_mdev_set_kvm(struct ap_matrix_mdev *matrix_mdev,
 				struct file *kvm_file)
 {
+	DECLARE_BITMAP(apm_filtered, AP_DEVICES);
 	struct kvm *kvm;
 
 	if (!kvm_file)
@@ -1850,6 +1851,13 @@ static int vfio_ap_mdev_set_kvm(struct ap_matrix_mdev *matrix_mdev,
 		kvm->arch.crypto.pqap_hook = &matrix_mdev->pqap_hook;
 
 		matrix_mdev->kvm = kvm;
+		/*
+		 * The queue state may have changed since shadow_apcb was last
+		 * computed (e.g., a reset that was not confirmed when the
+		 * previous guest was torn down). Re-filter so a queue that is
+		 * not passable is never handed to this guest.
+		 */
+		vfio_ap_mdev_filter_matrix(matrix_mdev, apm_filtered);
 		vfio_ap_mdev_update_guest_apcb(matrix_mdev);
 		release_update_locks_for_kvm(kvm);
 	}
-- 
2.56.1

