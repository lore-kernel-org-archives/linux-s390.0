Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882817;
	b=xSN1TEWHPUbqIawlDlP64jvrYmZX9c6gCQfOuSiWEHfxXtOjBn/ywprTHh4JHbiC3rzL
	 V389VP3cO+M3gHCsVKcLPmzlOZoedv67CkINGv+crx3O4EysQ77f0kidxY+QTpBlfkC0i
	 aLyJ3SYdrwtqPoSsPawHzHMhHNcLTmFfp4Sq4ycOYfxwhTOKlv68GQEvITcUxAPgaWRih
	 d9ITRqYmln4946e7enonRz3HQRhydgWfCR70mTN/cR5WXZ3gnzFr22tJ2a19BOYcem91L
	 pqxxpzIeUWIvvILuqMg/8FB9HGY4Au7RF+gTOFUcYj/t6G/xSaurtrDDJeDNpvaRWEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kOQf9+jXJj7JRhblR9x3sla+l8cm8mc6U0hJN01KSYs=;
	b=K7zv+919unH92bhaiEZJGhgdh7poUqpMCwV9IZ5WdZg3oXZhVmFpN/bkb0hXoY8h9YF3
	 1fcI5lXcRVbDnZfE9rX4iYwTCj68FCkfB5I0QDXjABsdr9e8+h4C0rpq+RM2BVV+D2/Be
	 n8zojlACEjsE6lyQL+tIcXWcq+qyeF/X+YbX/927nv365xu6EMokH3mdvsBKrdFqd4DRH
	 RvCSUYsrJz9fLf0cv0OcF+YFV3/hvkz8Xyk1pa/XWZ3UZZMC/2ZwcAHvhoLoZ1nU9ps3O
	 6yn+PXyW4mwlPym88+iAp/aSEcPjVKcNkZtUu68UeKiKvDVtnunLv39DtqjJP4w2syA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="RZkNcTr/";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBCE606A682;
	Mon, 21 Dec 2026 19:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DBCE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RZkNcTr/
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFULBe1952799;
	Mon, 21 Dec 2026 19:53:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=kOQf9+jXJj7JRhblR
	9x3sla+l8cm8mc6U0hJN01KSYs=; b=RZkNcTr/MJSEz5wzsTrBYVKpGP7vdBE4o
	kDDVZ0vTcRfVDIzzKmUcDX6vn7gpZPcaaYB/SZ9JpRiaaPsYTOtU71PhAr+Vm14t
	ElVcfE9krshv93WalGU7fO8Djo5EoWjQVKYVxdMIwZ003wGOkh5+v6OefCO4WnUU
	MuuBcClHxbUc7eS2pq+Dus02KUC+UVpzNYEenWwSWtmXOe6lxZJU4gfpg0ZY+FeW
	O38B5GV0mfJJKX7yGV8DPRqaf+TMD38T8BqqCHVO0XNlwbP+1PgUN55V5eGSvpLO
	OBOyVjwmH4vVqP6nCUnOslhoEeeqdMnEe6ZcQWrJWERgtwBoshxoQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkustdar-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:53:36 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJnIYc1189821;
	Mon, 21 Dec 2026 19:53:35 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jx5n1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:53:35 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLJrX5f2621958
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 19:53:34 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B5BE258056;
	Mon, 21 Dec 2026 19:53:33 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E5C4358052;
	Mon, 21 Dec 2026 19:53:32 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.137.152])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 19:53:32 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v5 2/7] s390/vfio-ap: Re-filter the shadow APCB when a guest is attached
Date: Mon, 21 Dec 2026 14:53:25 -0500
Message-ID: <20261221195330.160808-3-jjherne@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221195330.160808-1-jjherne@linux.ibm.com>
References: <20261221195330.160808-1-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfXyT8I0hBIcxtL
 JngWrmKp9FZrera5G+qHKaRiwtwo/anQwIAaUNjqjmL7HPxZPRtGIOEc/CI8vKlNn/jTDVf/VAW
 JwIEBbqotoLB+PJ5cgrKsYqLi8OtGXnjRfFSi06fJQ76Ru4ttOPwIMe3tgQFw/feqPah1yp3rwR
 5f/QGmMNyhrQrSv4rZd8n1YLxnmTNsaIwHOUHM2Ni3RgoX6uTKa7o0ZfNrAzZ2eDCVcHpLZtMZl
 1g9LThwQa68U1QtJzPa57C8CRKI2/W4fYFqY/rZT0GhsSNCt3URaRjaxawJCepCDORA25qXbZw+
 B6v9O81TDqsQd2RT8UTte+nvIjB9TIunLYN6PcejyuPjMNKc0oW7T+9oJNsZvcqWslNs/E/yJp9
 UFSzERYy/AKFyUd613WfZze1aU50bPEHZoXFmisUgKCbEdsq8W7dGtFxMS/57eMbV+pRVEgeYhl
 35j6eUbk7TTJAWgsccQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfX91Tt1iH6o/hZ
 L026Bfss6yW4Y3uGtWOLp0/4FKVilMYdhwydGDzsxumy/hixhHC75XN341b9I/bKdLZSm7ZfGbx
 UnNhWlkBPkeWJsDmc9OKgt52ziJH0ec=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b2983c0 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=_zktLtGPTbP3E2KA:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=9tWGyWiT0-qefquZCL0A:9
X-Proofpoint-ORIG-GUID: OiIz294cEURl9ptas3upOQVuOBNjR8rd
X-Proofpoint-GUID: OiIz294cEURl9ptas3upOQVuOBNjR8rd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210045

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

