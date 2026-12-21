Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862444;
	b=UuCghS7TNlDf6jshh1riPBPFggPUPEwHJziAfoSZ6Gaf6KScOIbkc3/KR2Y+8iPUs+kw
	 5gyRCidHqkcae1dPr8u2hl/XOb6/wBjRCNwTc6SBk5cTtyUxTOOdQPDKY4tw6e4zCe09S
	 /ITuGezHM+tptx8tPEvzUA5pkP/JEiY5OFmq/0a0RvchsQOlsYCAbpP9Wfwiw9JmES9Xg
	 zW5lPkpLRGmfEWLH91zqHOVJsX3hDXOWptZxC2zESxuMYTX3FPXhvBTpwVLdMV6oFNsxV
	 mzaOaJGSWELRDH/vUAJEtcU0iVBRnM0ikpgK7dkiTMuEqMkbY4pUKNoyCwaRaG6hBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kOQf9+jXJj7JRhblR9x3sla+l8cm8mc6U0hJN01KSYs=;
	b=F93lxvNPLItuAzBHJtbZ8jjIyp5W4P+qIkTbsAvh1/1NxqOsLnC1crYe2U9AmeYkZE9P
	 WTrO4a1k5NdP9h5CPsi57J2i+Klzwf1TOG2lSKwEXYiuMHT6fR9iQ0GmE43NzFiJPL/Nq
	 0bNd3IL+j26QEgOCiy9TyCp4cs7kRSfNbMJsT3wHD3Nd9SgxRuDyx0o9sxgwYjH/y+gxH
	 IJ2wPmo1LosSM7ARmgNUgU66tbJhFJrakjaQJFTanbLunl41djYcWZmSDrLRMQFyQkZmi
	 CjHZPSGJKYcppKwl/lmz9DkmLyz5ut6SsceY81ZR04gPQy/UAe2DkwXS2rAdfCXpH/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=caNewXKc;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D919606A685;
	Mon, 21 Dec 2026 14:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D919606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=caNewXKc
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUR1V4005044;
	Mon, 21 Dec 2026 14:14:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=kOQf9+jXJj7JRhblR
	9x3sla+l8cm8mc6U0hJN01KSYs=; b=caNewXKc0pEl86VvuiAio4MYDlXquWCSW
	sS3nD3taeZDywn7NqmdUp+KjsDRsF12EJ8+Dyxa34ZKr6vAFAp+o1fbEosfs4KEy
	a+fmuXeCE7NP4O3sfd7ZH9z9jf2EIXXuzJYM5sTCKU751Hbu8M2wRNUD2RruolT2
	8D479mbTEKP/FdUWU33rZIDzY5yFVecPYQ5PObqqVKx8BUambuVzVcK0hVcaJqUp
	jnusMKDXa4WMDHgNDI0M2nzG2bUwBHMKj287NSCiaqWaMEIXAD86VFYqsBkf2H0N
	rSO7jv4dIUUWCXmFFp3UK7wnNUeL+f7KVnisP8zc746NpWwrp8s0A==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm131f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:14:03 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYPfv639396;
	Mon, 21 Dec 2026 14:14:02 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jw4p5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:14:02 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEE1k22818694
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:14:01 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4565E58052;
	Mon, 21 Dec 2026 14:14:01 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6CF0258068;
	Mon, 21 Dec 2026 14:14:00 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.137.152])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:14:00 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v4 2/7] s390/vfio-ap: Re-filter the shadow APCB when a guest is attached
Date: Mon, 21 Dec 2026 09:13:53 -0500
Message-ID: <20261221141358.48320-3-jjherne@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221141358.48320-1-jjherne@linux.ibm.com>
References: <20261221141358.48320-1-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX4h9ORdyQXZIu
 4z9UPQhtNHKc8i4Y65LxGgXwVvJAa4tWy+jXCrOkL5Ak385oUqALVVjQGZOOTOThmktH/CypzSI
 zODxt6POi68EuBpVAmBsrQVHI/d+d8o0nkR047OoJaZxsuM3VfiolrM0Yy4JbLd5OMLQxmgTvBt
 /O+8gQPnmINSEnlRkGJ7uPwqTLkt1ZxfhlsYpEftVldkzCaukHVTD0pFYa8fde2bGiDQoAzQ+WT
 Ey0sUs4w+gaJk8vv+VqB5RKAWCQgotwViKKc4TnTbggJllTEuvn+SXkIsj2UhJ6oty0lCKKI/3M
 xQ5Tv6qxXj4w7dbseaX+YatpDLsIgbVCJY6V+oD3VOA/tNtFeuAg+i5kHvLv0YeweRdrxw6abIv
 Upmz9pwCxCuOWZACCBBf2+PBfVwvNIi/XiZZTMef+6XZGzbXAbYvJiBBT2qksi6E1+e7e807nTi
 61vGu6ZUQSy2YXir2Mw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX7j2l6t17rybO
 WTg8Ynd+ahnRs/4zLAw3dNRqxP0uBmxTyQ8BAfwTHAMRL+OObLOAECaOc9EkjjsGaFlmE/BibN6
 qoUxHu4s+BUQxcILkAHr4tiNK92UEME=
X-Proofpoint-GUID: XsrpM7-jOXV8snAIIpL-SrqxMjEVYilC
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b29342b cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=_zktLtGPTbP3E2KA:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=9tWGyWiT0-qefquZCL0A:9
X-Proofpoint-ORIG-GUID: XsrpM7-jOXV8snAIIpL-SrqxMjEVYilC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033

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

Fixes: 48cae940c31d ("s390/vfio-ap: refresh guest's APCB by filtering AP resources assigned to mdev")
Fixes: 51dc562af09d ("s390/vfio-ap: allow hot plug/unplug of AP devices when assigned/unassigned")
Cc: stable@vger.kernel.org
Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Reviewed-by: Matthew Rosato <mjrosato@linux.ibm.com>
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

